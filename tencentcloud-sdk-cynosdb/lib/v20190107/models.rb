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
  module Cynosdb
    module V20190107
      # AI 优化器状态
      class AIOptimizerStatus < TencentCloud::Common::AbstractModel
        # @param Status: <p>状态。closing-关闭中，closed-关闭，opening-开启中，training-训练中，trained-训练完成，train_failed-训练失败。</p>
        # @type Status: String
        # @param OpenTime: <p>开启时间</p>
        # @type OpenTime: String
        # @param TrainingProgress: <p>训练进度</p>
        # @type TrainingProgress: Integer

        attr_accessor :Status, :OpenTime, :TrainingProgress

        def initialize(status=nil, opentime=nil, trainingprogress=nil)
          @Status = status
          @OpenTime = opentime
          @TrainingProgress = trainingprogress
        end

        def deserialize(params)
          @Status = params['Status']
          @OpenTime = params['OpenTime']
          @TrainingProgress = params['TrainingProgress']
        end
      end

      # AI 优化器任务数据
      class AIOptimizerTaskData < TencentCloud::Common::AbstractModel
        # @param TemplateID: <p>模板id</p>
        # @type TemplateID: String
        # @param TemplateId: <p>模板id</p>
        # @type TemplateId: String

        attr_accessor :TemplateID, :TemplateId
        extend Gem::Deprecate
        deprecate :TemplateID, :none, 2026, 12
        deprecate :TemplateID=, :none, 2026, 12

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # 集群支持的功能
      class Ability < TencentCloud::Common::AbstractModel
        # @param IsSupportSlaveZone: <p>是否支持从可用区</p>
        # @type IsSupportSlaveZone: String
        # @param NonsupportSlaveZoneReason: <p>不支持从可用区的原因</p>
        # @type NonsupportSlaveZoneReason: String
        # @param IsSupportRo: <p>是否支持RO实例</p>
        # @type IsSupportRo: String
        # @param NonsupportRoReason: <p>不支持RO实例的原因</p>
        # @type NonsupportRoReason: String
        # @param IsSupportManualSnapshot: <p>是否支持手动发起快照备份</p>
        # @type IsSupportManualSnapshot: String
        # @param IsSupportTransparentDataEncryption: <p>是否支持透明数据加密</p>
        # @type IsSupportTransparentDataEncryption: String
        # @param NoSupportTransparentDataEncryptionReason: <p>不支持透明数据加密原因</p>
        # @type NoSupportTransparentDataEncryptionReason: String
        # @param IsSupportManualLogic: <p>是否支持手动发起逻辑备份</p>
        # @type IsSupportManualLogic: String
        # @param IsSupportGlobalEncryption: <p>是否支持开启全局加密</p>
        # @type IsSupportGlobalEncryption: String
        # @param NoSupportGlobalEncryptionReason: <p>不支持全局加密的原因</p>
        # @type NoSupportGlobalEncryptionReason: String
        # @param NoSupportTransparentDataEncryptionReasonCode: <p>不支持透明加密原因状态码</p>
        # @type NoSupportTransparentDataEncryptionReasonCode: String
        # @param NoSupportGlobalEncryptionReasonCode: <p>不支持全局加密原因状态码</p>
        # @type NoSupportGlobalEncryptionReasonCode: String

        attr_accessor :IsSupportSlaveZone, :NonsupportSlaveZoneReason, :IsSupportRo, :NonsupportRoReason, :IsSupportManualSnapshot, :IsSupportTransparentDataEncryption, :NoSupportTransparentDataEncryptionReason, :IsSupportManualLogic, :IsSupportGlobalEncryption, :NoSupportGlobalEncryptionReason, :NoSupportTransparentDataEncryptionReasonCode, :NoSupportGlobalEncryptionReasonCode

        def initialize(issupportslavezone=nil, nonsupportslavezonereason=nil, issupportro=nil, nonsupportroreason=nil, issupportmanualsnapshot=nil, issupporttransparentdataencryption=nil, nosupporttransparentdataencryptionreason=nil, issupportmanuallogic=nil, issupportglobalencryption=nil, nosupportglobalencryptionreason=nil, nosupporttransparentdataencryptionreasoncode=nil, nosupportglobalencryptionreasoncode=nil)
          @IsSupportSlaveZone = issupportslavezone
          @NonsupportSlaveZoneReason = nonsupportslavezonereason
          @IsSupportRo = issupportro
          @NonsupportRoReason = nonsupportroreason
          @IsSupportManualSnapshot = issupportmanualsnapshot
          @IsSupportTransparentDataEncryption = issupporttransparentdataencryption
          @NoSupportTransparentDataEncryptionReason = nosupporttransparentdataencryptionreason
          @IsSupportManualLogic = issupportmanuallogic
          @IsSupportGlobalEncryption = issupportglobalencryption
          @NoSupportGlobalEncryptionReason = nosupportglobalencryptionreason
          @NoSupportTransparentDataEncryptionReasonCode = nosupporttransparentdataencryptionreasoncode
          @NoSupportGlobalEncryptionReasonCode = nosupportglobalencryptionreasoncode
        end

        def deserialize(params)
          @IsSupportSlaveZone = params['IsSupportSlaveZone']
          @NonsupportSlaveZoneReason = params['NonsupportSlaveZoneReason']
          @IsSupportRo = params['IsSupportRo']
          @NonsupportRoReason = params['NonsupportRoReason']
          @IsSupportManualSnapshot = params['IsSupportManualSnapshot']
          @IsSupportTransparentDataEncryption = params['IsSupportTransparentDataEncryption']
          @NoSupportTransparentDataEncryptionReason = params['NoSupportTransparentDataEncryptionReason']
          @IsSupportManualLogic = params['IsSupportManualLogic']
          @IsSupportGlobalEncryption = params['IsSupportGlobalEncryption']
          @NoSupportGlobalEncryptionReason = params['NoSupportGlobalEncryptionReason']
          @NoSupportTransparentDataEncryptionReasonCode = params['NoSupportTransparentDataEncryptionReasonCode']
          @NoSupportGlobalEncryptionReasonCode = params['NoSupportGlobalEncryptionReasonCode']
        end
      end

      # 数据库账号信息
      class Account < TencentCloud::Common::AbstractModel
        # @param AccountName: <p>数据库账号名</p>
        # @type AccountName: String
        # @param Host: <p>主机</p>
        # @type Host: String
        # @param Description: <p>数据库账号描述</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param MaxUserConnections: <p>用户最大连接数</p>
        # @type MaxUserConnections: Integer
        # @param PasswordRotation: <p>是否开启密码轮转(0:关闭;1:开启)</p>
        # @type PasswordRotation: Integer

        attr_accessor :AccountName, :Host, :Description, :CreateTime, :UpdateTime, :MaxUserConnections, :PasswordRotation

        def initialize(accountname=nil, host=nil, description=nil, createtime=nil, updatetime=nil, maxuserconnections=nil, passwordrotation=nil)
          @AccountName = accountname
          @Host = host
          @Description = description
          @CreateTime = createtime
          @UpdateTime = updatetime
          @MaxUserConnections = maxuserconnections
          @PasswordRotation = passwordrotation
        end

        def deserialize(params)
          @AccountName = params['AccountName']
          @Host = params['Host']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @MaxUserConnections = params['MaxUserConnections']
          @PasswordRotation = params['PasswordRotation']
        end
      end

      # 账号参数
      class AccountParam < TencentCloud::Common::AbstractModel
        # @param ParamName: 参数名称，当前仅支持参数：max_user_connections
        # @type ParamName: String
        # @param ParamValue: 参数值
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

      # ActivateInstance请求参数结构体
      class ActivateInstanceRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIdList: 实例 ID 列表，单个实例 ID 格式如：cynosdbmysql-ins-n7ocdslw，与TDSQL-C MySQL数据库控制台页面中显示的实例 ID 相同，可使用 查询实例列表 接口获取，其值为输出参数中字段 InstanceId 的值。
        # @type InstanceIdList: Array

        attr_accessor :ClusterId, :InstanceIdList

        def initialize(clusterid=nil, instanceidlist=nil)
          @ClusterId = clusterid
          @InstanceIdList = instanceidlist
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIdList = params['InstanceIdList']
        end
      end

      # ActivateInstance返回参数结构体
      class ActivateInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流id
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # ActivateLibraDBCluster请求参数结构体
      class ActivateLibraDBClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群 ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # ActivateLibraDBCluster返回参数结构体
      class ActivateLibraDBClusterResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: flow id
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # ActivateLibraDBInstance请求参数结构体
      class ActivateLibraDBInstanceRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIdList: 只读分析引擎实例 ID 列表
        # @type InstanceIdList: Array

        attr_accessor :ClusterId, :InstanceIdList

        def initialize(clusterid=nil, instanceidlist=nil)
          @ClusterId = clusterid
          @InstanceIdList = instanceidlist
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIdList = params['InstanceIdList']
        end
      end

      # ActivateLibraDBInstance返回参数结构体
      class ActivateLibraDBInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # AddClusterSlaveZone请求参数结构体
      class AddClusterSlaveZoneRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param SlaveZone: <p>备可用区</p>
        # @type SlaveZone: String
        # @param BinlogSyncWay: <p>binlog同步方式。默认值：async。可选值：sync、semisync、async</p>
        # @type BinlogSyncWay: String
        # @param SemiSyncTimeout: <p>半同步超时时间，单位ms。为保证业务稳定性，半同步复制存在退化逻辑，当主可用区集群在等待备可用区集群确认事务时若超过该超时时间，复制方式将降为异步复制。最低设置为1000ms，最高支持4294967295ms，默认10000ms。</p>
        # @type SemiSyncTimeout: Integer

        attr_accessor :ClusterId, :SlaveZone, :BinlogSyncWay, :SemiSyncTimeout

        def initialize(clusterid=nil, slavezone=nil, binlogsyncway=nil, semisynctimeout=nil)
          @ClusterId = clusterid
          @SlaveZone = slavezone
          @BinlogSyncWay = binlogsyncway
          @SemiSyncTimeout = semisynctimeout
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @SlaveZone = params['SlaveZone']
          @BinlogSyncWay = params['BinlogSyncWay']
          @SemiSyncTimeout = params['SemiSyncTimeout']
        end
      end

      # AddClusterSlaveZone返回参数结构体
      class AddClusterSlaveZoneResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步FlowId</p>
        # @type FlowId: Integer
        # @param BigDealIds: <p>订单ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDealIds: Array
        # @param DealNames: <p>订单名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealNames: Array
        # @param TranId: <p>交易ID</p>
        # @type TranId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :BigDealIds, :DealNames, :TranId, :RequestId

        def initialize(flowid=nil, bigdealids=nil, dealnames=nil, tranid=nil, requestid=nil)
          @FlowId = flowid
          @BigDealIds = bigdealids
          @DealNames = dealnames
          @TranId = tranid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @BigDealIds = params['BigDealIds']
          @DealNames = params['DealNames']
          @TranId = params['TranId']
          @RequestId = params['RequestId']
        end
      end

      # AddInstances请求参数结构体
      class AddInstancesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param Cpu: <p>Cpu核数</p>
        # @type Cpu: Integer
        # @param Memory: <p>内存，单位为GB</p>
        # @type Memory: Integer
        # @param ReadOnlyCount: <p>新增只读实例数，取值范围为(0,15]</p>
        # @type ReadOnlyCount: Integer
        # @param DeviceType: <p>实例机器类型，支持值如下：</p><ul><li>common：表示通用型</li><li>exclusive：表示独享型</li></ul>
        # @type DeviceType: String
        # @param InstanceGrpId: <p>当前字段已废弃。当前版本不再传输该值。</p>
        # @type InstanceGrpId: String
        # @param VpcId: <p>所属VPC网络ID。</p>
        # @type VpcId: String
        # @param SubnetId: <p>所属子网ID，如果设置了VpcId，则SubnetId必填。</p>
        # @type SubnetId: String
        # @param Port: <p>新增RO组时使用的Port，取值范围为[0,65535)</p>
        # @type Port: Integer
        # @param InstanceName: <p>实例名称，字符串长度范围为[0,64)，取值范围为大小写字母，0-9数字，&#39;_&#39;,&#39;-&#39;,&#39;.&#39;</p>
        # @type InstanceName: String
        # @param AutoVoucher: <p>是否自动选择代金券 1是 0否 默认为0</p>
        # @type AutoVoucher: Integer
        # @param DbType: <p>数据库类型，取值范围: </p><li> MYSQL </li>
        # @type DbType: String
        # @param OrderSource: <p>订单来源，字符串长度范围为[0,64)</p>
        # @type OrderSource: String
        # @param DealMode: <p>交易模式 0-下单并支付 1-下单</p>
        # @type DealMode: Integer
        # @param ParamTemplateId: <p>参数模板ID</p>
        # @type ParamTemplateId: Integer
        # @param InstanceParams: <p>参数列表，ParamTemplateId 传入时InstanceParams才有效</p>
        # @type InstanceParams: Array
        # @param SecurityGroupIds: <p>安全组ID，新建只读实例时可以指定安全组。</p>
        # @type SecurityGroupIds: Array
        # @param UpgradeProxy: <p>proxy同步升级</p>
        # @type UpgradeProxy: :class:`Tencentcloud::Cynosdb.v20190107.models.UpgradeProxy`

        attr_accessor :ClusterId, :Cpu, :Memory, :ReadOnlyCount, :DeviceType, :InstanceGrpId, :VpcId, :SubnetId, :Port, :InstanceName, :AutoVoucher, :DbType, :OrderSource, :DealMode, :ParamTemplateId, :InstanceParams, :SecurityGroupIds, :UpgradeProxy
        extend Gem::Deprecate
        deprecate :InstanceGrpId, :none, 2026, 12
        deprecate :InstanceGrpId=, :none, 2026, 12

        def initialize(clusterid=nil, cpu=nil, memory=nil, readonlycount=nil, devicetype=nil, instancegrpid=nil, vpcid=nil, subnetid=nil, port=nil, instancename=nil, autovoucher=nil, dbtype=nil, ordersource=nil, dealmode=nil, paramtemplateid=nil, instanceparams=nil, securitygroupids=nil, upgradeproxy=nil)
          @ClusterId = clusterid
          @Cpu = cpu
          @Memory = memory
          @ReadOnlyCount = readonlycount
          @DeviceType = devicetype
          @InstanceGrpId = instancegrpid
          @VpcId = vpcid
          @SubnetId = subnetid
          @Port = port
          @InstanceName = instancename
          @AutoVoucher = autovoucher
          @DbType = dbtype
          @OrderSource = ordersource
          @DealMode = dealmode
          @ParamTemplateId = paramtemplateid
          @InstanceParams = instanceparams
          @SecurityGroupIds = securitygroupids
          @UpgradeProxy = upgradeproxy
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @ReadOnlyCount = params['ReadOnlyCount']
          @DeviceType = params['DeviceType']
          @InstanceGrpId = params['InstanceGrpId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Port = params['Port']
          @InstanceName = params['InstanceName']
          @AutoVoucher = params['AutoVoucher']
          @DbType = params['DbType']
          @OrderSource = params['OrderSource']
          @DealMode = params['DealMode']
          @ParamTemplateId = params['ParamTemplateId']
          unless params['InstanceParams'].nil?
            @InstanceParams = []
            params['InstanceParams'].each do |i|
              modifyparamitem_tmp = ModifyParamItem.new
              modifyparamitem_tmp.deserialize(i)
              @InstanceParams << modifyparamitem_tmp
            end
          end
          @SecurityGroupIds = params['SecurityGroupIds']
          unless params['UpgradeProxy'].nil?
            @UpgradeProxy = UpgradeProxy.new
            @UpgradeProxy.deserialize(params['UpgradeProxy'])
          end
        end
      end

      # AddInstances返回参数结构体
      class AddInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TranId: <p>冻结流水，一次开通一个冻结流水。</p>
        # @type TranId: String
        # @param DealNames: <p>付费的订单号。说明：建议您使用 <a href="https://cloud.tencent.com/document/product/1003/52131">DescribeResourcesByDealName</a> 接口查询订单关联实例。</p>
        # @type DealNames: Array
        # @param ResourceIds: <p>发货资源id列表。</p>
        # @type ResourceIds: Array
        # @param BigDealIds: <p>大订单号</p>
        # @type BigDealIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TranId, :DealNames, :ResourceIds, :BigDealIds, :RequestId
        extend Gem::Deprecate
        deprecate :ResourceIds, :none, 2026, 12
        deprecate :ResourceIds=, :none, 2026, 12

        def initialize(tranid=nil, dealnames=nil, resourceids=nil, bigdealids=nil, requestid=nil)
          @TranId = tranid
          @DealNames = dealnames
          @ResourceIds = resourceids
          @BigDealIds = bigdealids
          @RequestId = requestid
        end

        def deserialize(params)
          @TranId = params['TranId']
          @DealNames = params['DealNames']
          @ResourceIds = params['ResourceIds']
          @BigDealIds = params['BigDealIds']
          @RequestId = params['RequestId']
        end
      end

      # AddLibraDBInstances请求参数结构体
      class AddLibraDBInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param Cpu: Cpu核数
        # @type Cpu: Integer
        # @param Mem: 内存，单位为GB
        # @type Mem: Integer
        # @param StorageSize: 磁盘大小
        # @type StorageSize: Integer
        # @param PayMode: 付费模式
        # @type PayMode: Integer
        # @param Objects: 同步对象列表
        # @type Objects: :class:`Tencentcloud::Cynosdb.v20190107.models.Objects`
        # @param Port: 新增RO组时使用的Port，取值范围为[0,65535)
        # @type Port: Integer
        # @param GoodsNum: 新增只读实例数，取值范围为(0,15]
        # @type GoodsNum: Integer
        # @param InstanceName: 实例名称，字符串长度范围为[0,64)，取值范围为大小写字母，0-9数字，'_','-','.'
        # @type InstanceName: String
        # @param ReplicasNum: 副本数
        # @type ReplicasNum: Integer
        # @param InstanceType: ReplicasNum>1或者ReplicasNum=1且Cpu>=32核的时候取值为'Exclusive'，其余场景取值'Common'
        # @type InstanceType: String
        # @param StorageType: 磁盘类型
        # @type StorageType: String
        # @param AutoVoucher: 是否自动选择代金券 1是 0否 默认为0
        # @type AutoVoucher: Integer
        # @param OrderSource: 订单来源，字符串长度范围为[0,64)
        # @type OrderSource: String
        # @param DealMode: 交易模式 0-下单并支付 1-下单
        # @type DealMode: Integer
        # @param VpcId: 所属VPC网络ID。
        # @type VpcId: String
        # @param SubnetId: 所属子网ID，如果设置了VpcId，则SubnetId必填。
        # @type SubnetId: String
        # @param SecurityGroupIds: 安全组ID，新建只读实例时可以指定安全组。
        # @type SecurityGroupIds: Array
        # @param LibraDBVersion: 分析引擎版本
        # @type LibraDBVersion: String
        # @param TimeSpan: 购买时长,与TimeUnit组合才能生效
        # @type TimeSpan: Integer
        # @param TimeUnit: 购买时长单位, 与TimeSpan组合生效，可选:日:d,月:m
        # @type TimeUnit: String
        # @param SrcInstanceId: 源端实例id
        # @type SrcInstanceId: String

        attr_accessor :Zone, :ClusterId, :Cpu, :Mem, :StorageSize, :PayMode, :Objects, :Port, :GoodsNum, :InstanceName, :ReplicasNum, :InstanceType, :StorageType, :AutoVoucher, :OrderSource, :DealMode, :VpcId, :SubnetId, :SecurityGroupIds, :LibraDBVersion, :TimeSpan, :TimeUnit, :SrcInstanceId

        def initialize(zone=nil, clusterid=nil, cpu=nil, mem=nil, storagesize=nil, paymode=nil, objects=nil, port=nil, goodsnum=nil, instancename=nil, replicasnum=nil, instancetype=nil, storagetype=nil, autovoucher=nil, ordersource=nil, dealmode=nil, vpcid=nil, subnetid=nil, securitygroupids=nil, libradbversion=nil, timespan=nil, timeunit=nil, srcinstanceid=nil)
          @Zone = zone
          @ClusterId = clusterid
          @Cpu = cpu
          @Mem = mem
          @StorageSize = storagesize
          @PayMode = paymode
          @Objects = objects
          @Port = port
          @GoodsNum = goodsnum
          @InstanceName = instancename
          @ReplicasNum = replicasnum
          @InstanceType = instancetype
          @StorageType = storagetype
          @AutoVoucher = autovoucher
          @OrderSource = ordersource
          @DealMode = dealmode
          @VpcId = vpcid
          @SubnetId = subnetid
          @SecurityGroupIds = securitygroupids
          @LibraDBVersion = libradbversion
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @SrcInstanceId = srcinstanceid
        end

        def deserialize(params)
          @Zone = params['Zone']
          @ClusterId = params['ClusterId']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @StorageSize = params['StorageSize']
          @PayMode = params['PayMode']
          unless params['Objects'].nil?
            @Objects = Objects.new
            @Objects.deserialize(params['Objects'])
          end
          @Port = params['Port']
          @GoodsNum = params['GoodsNum']
          @InstanceName = params['InstanceName']
          @ReplicasNum = params['ReplicasNum']
          @InstanceType = params['InstanceType']
          @StorageType = params['StorageType']
          @AutoVoucher = params['AutoVoucher']
          @OrderSource = params['OrderSource']
          @DealMode = params['DealMode']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @SecurityGroupIds = params['SecurityGroupIds']
          @LibraDBVersion = params['LibraDBVersion']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @SrcInstanceId = params['SrcInstanceId']
        end
      end

      # AddLibraDBInstances返回参数结构体
      class AddLibraDBInstancesResponse < TencentCloud::Common::AbstractModel
        # @param BigDealIds: 大订单号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDealIds: Array
        # @param TranId: 冻结流水，一次开通一个冻结流水。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TranId: String
        # @param DealNames: 后付费订单号。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealNames: Array
        # @param ResourceIds: 发货资源id列表。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigDealIds, :TranId, :DealNames, :ResourceIds, :RequestId

        def initialize(bigdealids=nil, tranid=nil, dealnames=nil, resourceids=nil, requestid=nil)
          @BigDealIds = bigdealids
          @TranId = tranid
          @DealNames = dealnames
          @ResourceIds = resourceids
          @RequestId = requestid
        end

        def deserialize(params)
          @BigDealIds = params['BigDealIds']
          @TranId = params['TranId']
          @DealNames = params['DealNames']
          @ResourceIds = params['ResourceIds']
          @RequestId = params['RequestId']
        end
      end

      # AddServerlessRoInstances请求参数结构体
      class AddServerlessRoInstancesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群Id</p>
        # @type ClusterId: String
        # @param MinCpu: <p>ro实例最小规格</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>ro实例最大规格</p>
        # @type MaxCpu: Float
        # @param InstanceName: <p>ro实例名称</p>
        # @type InstanceName: String
        # @param VpcId: <p>所属VPC网络ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>所属子网ID，如果设置了VpcId，则SubnetId必填</p>
        # @type SubnetId: String
        # @param Port: <p>新增RO组时使用的Port，取值范围为[0,65535)</p>
        # @type Port: Integer
        # @param SecurityGroupIds: <p>安全组ID，新建只读实例时可以指定安全组</p>
        # @type SecurityGroupIds: Array
        # @param AutoPause: <p>是否自动暂停</p><p>枚举值：</p><ul><li>yes： 是</li><li>no： 否</li></ul>
        # @type AutoPause: String
        # @param AutoPauseDelay: <p>自动暂停时间</p><p>单位：秒</p>
        # @type AutoPauseDelay: Integer
        # @param InstanceParams: <p>实例参数</p>
        # @type InstanceParams: Array
        # @param ParamTemplateId: <p>参数模板</p>
        # @type ParamTemplateId: Integer
        # @param RoCount: <p>新增的只读实例数量</p>
        # @type RoCount: Integer

        attr_accessor :ClusterId, :MinCpu, :MaxCpu, :InstanceName, :VpcId, :SubnetId, :Port, :SecurityGroupIds, :AutoPause, :AutoPauseDelay, :InstanceParams, :ParamTemplateId, :RoCount

        def initialize(clusterid=nil, mincpu=nil, maxcpu=nil, instancename=nil, vpcid=nil, subnetid=nil, port=nil, securitygroupids=nil, autopause=nil, autopausedelay=nil, instanceparams=nil, paramtemplateid=nil, rocount=nil)
          @ClusterId = clusterid
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @InstanceName = instancename
          @VpcId = vpcid
          @SubnetId = subnetid
          @Port = port
          @SecurityGroupIds = securitygroupids
          @AutoPause = autopause
          @AutoPauseDelay = autopausedelay
          @InstanceParams = instanceparams
          @ParamTemplateId = paramtemplateid
          @RoCount = rocount
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @InstanceName = params['InstanceName']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Port = params['Port']
          @SecurityGroupIds = params['SecurityGroupIds']
          @AutoPause = params['AutoPause']
          @AutoPauseDelay = params['AutoPauseDelay']
          unless params['InstanceParams'].nil?
            @InstanceParams = []
            params['InstanceParams'].each do |i|
              modifyparamitem_tmp = ModifyParamItem.new
              modifyparamitem_tmp.deserialize(i)
              @InstanceParams << modifyparamitem_tmp
            end
          end
          @ParamTemplateId = params['ParamTemplateId']
          @RoCount = params['RoCount']
        end
      end

      # AddServerlessRoInstances返回参数结构体
      class AddServerlessRoInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TranId: <p>冻结流水，一次开通一个冻结流水</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TranId: String
        # @param DealNames: <p>后付费订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealNames: Array
        # @param ResourceIds: <p>发货资源id列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceIds: Array
        # @param BigDealIds: <p>大订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDealIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TranId, :DealNames, :ResourceIds, :BigDealIds, :RequestId

        def initialize(tranid=nil, dealnames=nil, resourceids=nil, bigdealids=nil, requestid=nil)
          @TranId = tranid
          @DealNames = dealnames
          @ResourceIds = resourceids
          @BigDealIds = bigdealids
          @RequestId = requestid
        end

        def deserialize(params)
          @TranId = params['TranId']
          @DealNames = params['DealNames']
          @ResourceIds = params['ResourceIds']
          @BigDealIds = params['BigDealIds']
          @RequestId = params['RequestId']
        end
      end

      # 数据库地址
      class Addr < TencentCloud::Common::AbstractModel
        # @param IP: IP地址
        # @type IP: String
        # @param Port: 端口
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

      # AssociateSecurityGroups请求参数结构体
      class AssociateSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: 实例组 ID 数组，cynosdbmysql-grp-前缀开头或集群 ID。
        # 说明：要获取集群的实例组 ID，可通过 [查询集群实例组](https://cloud.tencent.com/document/product/1003/103934) 进行。
        # @type InstanceIds: Array
        # @param SecurityGroupIds: 要修改的安全组ID列表，一个或者多个安全组Id组成的数组。
        # @type SecurityGroupIds: Array
        # @param Zone: 可用区
        # @type Zone: String

        attr_accessor :InstanceIds, :SecurityGroupIds, :Zone
        extend Gem::Deprecate
        deprecate :Zone, :none, 2026, 12
        deprecate :Zone=, :none, 2026, 12

        def initialize(instanceids=nil, securitygroupids=nil, zone=nil)
          @InstanceIds = instanceids
          @SecurityGroupIds = securitygroupids
          @Zone = zone
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
          @SecurityGroupIds = params['SecurityGroupIds']
          @Zone = params['Zone']
        end
      end

      # AssociateSecurityGroups返回参数结构体
      class AssociateSecurityGroupsResponse < TencentCloud::Common::AbstractModel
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

      # 查询审计实例的过滤条件
      class AuditInstanceFilters < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤条件值。支持InstanceId-实例ID，InstanceName-实例名称，ProjectId-项目ID，TagKey-标签键，Tag-标签（以竖线分割，例：Tagkey|Tagvalue）。</p>
        # @type Name: String
        # @param ExactMatch: <p>true表示精确查找，false表示模糊匹配。</p>
        # @type ExactMatch: Boolean
        # @param Values: <p>筛选值</p>
        # @type Values: Array

        attr_accessor :Name, :ExactMatch, :Values

        def initialize(name=nil, exactmatch=nil, values=nil)
          @Name = name
          @ExactMatch = exactmatch
          @Values = values
        end

        def deserialize(params)
          @Name = params['Name']
          @ExactMatch = params['ExactMatch']
          @Values = params['Values']
        end
      end

      # 审计实例详情
      class AuditInstanceInfo < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID
        # @type ProjectId: Integer
        # @param TagList: 标签信息
        # @type TagList: Array

        attr_accessor :ProjectId, :TagList

        def initialize(projectid=nil, taglist=nil)
          @ProjectId = projectid
          @TagList = taglist
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagList << tag_tmp
            end
          end
        end
      end

      # 审计日志详细信息
      class AuditLog < TencentCloud::Common::AbstractModel
        # @param AffectRows: 影响行数。
        # @type AffectRows: Integer
        # @param ErrCode: 错误码。
        # @type ErrCode: Integer
        # @param SqlType: SQL类型。
        # @type SqlType: String
        # @param TableName: 表名称。
        # @type TableName: String
        # @param InstanceName: 实例名称。
        # @type InstanceName: String
        # @param PolicyName: 审计策略名称。
        # @type PolicyName: String
        # @param DBName: 数据库名称。
        # @type DBName: String
        # @param Sql: SQL语句。
        # @type Sql: String
        # @param Host: 客户端地址。
        # @type Host: String
        # @param User: 用户名。
        # @type User: String
        # @param ExecTime: 执行时间，微秒。
        # @type ExecTime: Integer
        # @param Timestamp: 时间。
        # @type Timestamp: String
        # @param SentRows: 返回行数。
        # @type SentRows: Integer
        # @param ThreadId: 执行线程ID。
        # @type ThreadId: Integer
        # @param CheckRows: 扫描行数。
        # @type CheckRows: Integer
        # @param CpuTime: cpu执行时间，微秒。
        # @type CpuTime: Float
        # @param IoWaitTime: IO等待时间，微秒。
        # @type IoWaitTime: Integer
        # @param LockWaitTime: 锁等待时间，微秒。
        # @type LockWaitTime: Integer
        # @param TrxLivingTime: 事务持续等待时间，微秒。
        # @type TrxLivingTime: Integer
        # @param NsTime: 开始时间，与timestamp构成一个精确到纳秒的时间。
        # @type NsTime: Integer
        # @param TemplateInfo: 日志命中规则模板的基本信息
        # @type TemplateInfo: Array
        # @param TrxId: 事务ID
        # @type TrxId: Integer
        # @param ClientPort: 客户端端口
        # @type ClientPort: Integer

        attr_accessor :AffectRows, :ErrCode, :SqlType, :TableName, :InstanceName, :PolicyName, :DBName, :Sql, :Host, :User, :ExecTime, :Timestamp, :SentRows, :ThreadId, :CheckRows, :CpuTime, :IoWaitTime, :LockWaitTime, :TrxLivingTime, :NsTime, :TemplateInfo, :TrxId, :ClientPort

        def initialize(affectrows=nil, errcode=nil, sqltype=nil, tablename=nil, instancename=nil, policyname=nil, dbname=nil, sql=nil, host=nil, user=nil, exectime=nil, timestamp=nil, sentrows=nil, threadid=nil, checkrows=nil, cputime=nil, iowaittime=nil, lockwaittime=nil, trxlivingtime=nil, nstime=nil, templateinfo=nil, trxid=nil, clientport=nil)
          @AffectRows = affectrows
          @ErrCode = errcode
          @SqlType = sqltype
          @TableName = tablename
          @InstanceName = instancename
          @PolicyName = policyname
          @DBName = dbname
          @Sql = sql
          @Host = host
          @User = user
          @ExecTime = exectime
          @Timestamp = timestamp
          @SentRows = sentrows
          @ThreadId = threadid
          @CheckRows = checkrows
          @CpuTime = cputime
          @IoWaitTime = iowaittime
          @LockWaitTime = lockwaittime
          @TrxLivingTime = trxlivingtime
          @NsTime = nstime
          @TemplateInfo = templateinfo
          @TrxId = trxid
          @ClientPort = clientport
        end

        def deserialize(params)
          @AffectRows = params['AffectRows']
          @ErrCode = params['ErrCode']
          @SqlType = params['SqlType']
          @TableName = params['TableName']
          @InstanceName = params['InstanceName']
          @PolicyName = params['PolicyName']
          @DBName = params['DBName']
          @Sql = params['Sql']
          @Host = params['Host']
          @User = params['User']
          @ExecTime = params['ExecTime']
          @Timestamp = params['Timestamp']
          @SentRows = params['SentRows']
          @ThreadId = params['ThreadId']
          @CheckRows = params['CheckRows']
          @CpuTime = params['CpuTime']
          @IoWaitTime = params['IoWaitTime']
          @LockWaitTime = params['LockWaitTime']
          @TrxLivingTime = params['TrxLivingTime']
          @NsTime = params['NsTime']
          unless params['TemplateInfo'].nil?
            @TemplateInfo = []
            params['TemplateInfo'].each do |i|
              logruletemplateinfo_tmp = LogRuleTemplateInfo.new
              logruletemplateinfo_tmp.deserialize(i)
              @TemplateInfo << logruletemplateinfo_tmp
            end
          end
          @TrxId = params['TrxId']
          @ClientPort = params['ClientPort']
        end
      end

      # 审计日志文件
      class AuditLogFile < TencentCloud::Common::AbstractModel
        # @param FileName: 审计日志文件名称
        # @type FileName: String
        # @param CreateTime: 审计日志文件创建时间。格式为 : "2019-03-20 17:09:13"。
        # @type CreateTime: String
        # @param Status: 文件状态值。可能返回的值为：
        # "creating" - 生成中;
        # "failed" - 创建失败;
        # "success" - 已生成;
        # @type Status: String
        # @param FileSize: 文件大小，单位为 KB。
        # @type FileSize: Integer
        # @param DownloadUrl: 审计日志下载地址。
        # @type DownloadUrl: String
        # @param ErrMsg: 错误信息。
        # @type ErrMsg: String
        # @param ProgressRate: 日志下载进度。
        # @type ProgressRate: Integer

        attr_accessor :FileName, :CreateTime, :Status, :FileSize, :DownloadUrl, :ErrMsg, :ProgressRate

        def initialize(filename=nil, createtime=nil, status=nil, filesize=nil, downloadurl=nil, errmsg=nil, progressrate=nil)
          @FileName = filename
          @CreateTime = createtime
          @Status = status
          @FileSize = filesize
          @DownloadUrl = downloadurl
          @ErrMsg = errmsg
          @ProgressRate = progressrate
        end

        def deserialize(params)
          @FileName = params['FileName']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          @FileSize = params['FileSize']
          @DownloadUrl = params['DownloadUrl']
          @ErrMsg = params['ErrMsg']
          @ProgressRate = params['ProgressRate']
        end
      end

      # 审计日志过滤条件。查询审计日志时，用户过滤返回的审计日志。
      class AuditLogFilter < TencentCloud::Common::AbstractModel
        # @param Host: <p>客户端地址。</p>
        # @type Host: Array
        # @param User: <p>用户名。</p>
        # @type User: Array
        # @param DBName: <p>数据库名称。</p>
        # @type DBName: Array
        # @param TableName: <p>表名称。</p>
        # @type TableName: Array
        # @param PolicyName: <p>审计策略名称。</p>
        # @type PolicyName: Array
        # @param Sql: <p>SQL 语句。支持模糊匹配。</p>
        # @type Sql: String
        # @param SqlType: <p>SQL 类型。目前支持：&quot;SELECT&quot;, &quot;INSERT&quot;, &quot;UPDATE&quot;, &quot;DELETE&quot;, &quot;CREATE&quot;, &quot;DROP&quot;, &quot;ALTER&quot;, &quot;SET&quot;, &quot;REPLACE&quot;, &quot;EXECUTE&quot;。</p>
        # @type SqlType: String
        # @param ExecTime: <p>执行时间。单位为：ms。表示筛选执行时间大于该值的审计日志。</p>
        # @type ExecTime: Integer
        # @param AffectRows: <p>影响行数。表示筛选影响行数大于该值的审计日志。</p>
        # @type AffectRows: Integer
        # @param SqlTypes: <p>SQL 类型。支持多个类型同时查询。目前支持：&quot;SELECT&quot;, &quot;INSERT&quot;, &quot;UPDATE&quot;, &quot;DELETE&quot;, &quot;CREATE&quot;, &quot;DROP&quot;, &quot;ALTER&quot;, &quot;SET&quot;, &quot;REPLACE&quot;, &quot;EXECUTE&quot;。</p>
        # @type SqlTypes: Array
        # @param Sqls: <p>SQL 语句。支持传递多个sql语句。</p>
        # @type Sqls: Array
        # @param SentRows: <p>返回行数。</p>
        # @type SentRows: Integer
        # @param ThreadId: <p>线程ID。</p>
        # @type ThreadId: Array

        attr_accessor :Host, :User, :DBName, :TableName, :PolicyName, :Sql, :SqlType, :ExecTime, :AffectRows, :SqlTypes, :Sqls, :SentRows, :ThreadId

        def initialize(host=nil, user=nil, dbname=nil, tablename=nil, policyname=nil, sql=nil, sqltype=nil, exectime=nil, affectrows=nil, sqltypes=nil, sqls=nil, sentrows=nil, threadid=nil)
          @Host = host
          @User = user
          @DBName = dbname
          @TableName = tablename
          @PolicyName = policyname
          @Sql = sql
          @SqlType = sqltype
          @ExecTime = exectime
          @AffectRows = affectrows
          @SqlTypes = sqltypes
          @Sqls = sqls
          @SentRows = sentrows
          @ThreadId = threadid
        end

        def deserialize(params)
          @Host = params['Host']
          @User = params['User']
          @DBName = params['DBName']
          @TableName = params['TableName']
          @PolicyName = params['PolicyName']
          @Sql = params['Sql']
          @SqlType = params['SqlType']
          @ExecTime = params['ExecTime']
          @AffectRows = params['AffectRows']
          @SqlTypes = params['SqlTypes']
          @Sqls = params['Sqls']
          @SentRows = params['SentRows']
          @ThreadId = params['ThreadId']
        end
      end

      # 规则审计的过滤条件
      class AuditRuleFilters < TencentCloud::Common::AbstractModel
        # @param RuleFilters: 单条审计规则。
        # @type RuleFilters: Array

        attr_accessor :RuleFilters

        def initialize(rulefilters=nil)
          @RuleFilters = rulefilters
        end

        def deserialize(params)
          unless params['RuleFilters'].nil?
            @RuleFilters = []
            params['RuleFilters'].each do |i|
              rulefilters_tmp = RuleFilters.new
              rulefilters_tmp.deserialize(i)
              @RuleFilters << rulefilters_tmp
            end
          end
        end
      end

      # 审计规则模板的详情
      class AuditRuleTemplateInfo < TencentCloud::Common::AbstractModel
        # @param RuleTemplateId: <p>规则模板ID。</p>
        # @type RuleTemplateId: String
        # @param RuleTemplateName: <p>规则模板名称。</p>
        # @type RuleTemplateName: String
        # @param RuleFilters: <p>规则模板的过滤条件</p>
        # @type RuleFilters: Array
        # @param Description: <p>规则模板描述。</p>
        # @type Description: String
        # @param CreateAt: <p>规则模板创建时间。</p>
        # @type CreateAt: String
        # @param UpdateAt: <p>规则模板修改时间。</p>
        # @type UpdateAt: String
        # @param AlarmLevel: <p>告警等级。1-低风险，2-中风险，3-高风险。</p>
        # @type AlarmLevel: Integer
        # @param AlarmPolicy: <p>告警策略。0-不告警，1-告警。</p>
        # @type AlarmPolicy: Integer
        # @param Status: <p>模板状态。0-无任务 ，1-修改中。</p>
        # @type Status: Integer
        # @param AffectedInstances: <p>规则模板应用在哪些实例。</p>
        # @type AffectedInstances: Array

        attr_accessor :RuleTemplateId, :RuleTemplateName, :RuleFilters, :Description, :CreateAt, :UpdateAt, :AlarmLevel, :AlarmPolicy, :Status, :AffectedInstances

        def initialize(ruletemplateid=nil, ruletemplatename=nil, rulefilters=nil, description=nil, createat=nil, updateat=nil, alarmlevel=nil, alarmpolicy=nil, status=nil, affectedinstances=nil)
          @RuleTemplateId = ruletemplateid
          @RuleTemplateName = ruletemplatename
          @RuleFilters = rulefilters
          @Description = description
          @CreateAt = createat
          @UpdateAt = updateat
          @AlarmLevel = alarmlevel
          @AlarmPolicy = alarmpolicy
          @Status = status
          @AffectedInstances = affectedinstances
        end

        def deserialize(params)
          @RuleTemplateId = params['RuleTemplateId']
          @RuleTemplateName = params['RuleTemplateName']
          unless params['RuleFilters'].nil?
            @RuleFilters = []
            params['RuleFilters'].each do |i|
              rulefilters_tmp = RuleFilters.new
              rulefilters_tmp.deserialize(i)
              @RuleFilters << rulefilters_tmp
            end
          end
          @Description = params['Description']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
          @AlarmLevel = params['AlarmLevel']
          @AlarmPolicy = params['AlarmPolicy']
          @Status = params['Status']
          @AffectedInstances = params['AffectedInstances']
        end
      end

      # 保险箱自动投递关系
      class AutoCopyConfig < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param VaultId: 保险箱ID
        # @type VaultId: String
        # @param VaultRegion: 保险箱地域
        # @type VaultRegion: String
        # @param CopyType: 投递类型：binlog, redolog, snapshot, logic
        # @type CopyType: String

        attr_accessor :ClusterId, :VaultId, :VaultRegion, :CopyType

        def initialize(clusterid=nil, vaultid=nil, vaultregion=nil, copytype=nil)
          @ClusterId = clusterid
          @VaultId = vaultid
          @VaultRegion = vaultregion
          @CopyType = copytype
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @VaultId = params['VaultId']
          @VaultRegion = params['VaultRegion']
          @CopyType = params['CopyType']
        end
      end

      # 高级映射，自动映射规则
      class AutoMapRule < TencentCloud::Common::AbstractModel
        # @param SrcInstanceId: 源端实例Id
        # @type SrcInstanceId: String
        # @param SrcDatabaseRegex: 源端数据库正则
        # @type SrcDatabaseRegex: String
        # @param SrcTableRegex: 源端表正则
        # @type SrcTableRegex: String
        # @param DstDatabaseRegex: 目标端数据库正则
        # @type DstDatabaseRegex: String
        # @param DstTableRegex: 目标端表正则
        # @type DstTableRegex: String

        attr_accessor :SrcInstanceId, :SrcDatabaseRegex, :SrcTableRegex, :DstDatabaseRegex, :DstTableRegex

        def initialize(srcinstanceid=nil, srcdatabaseregex=nil, srctableregex=nil, dstdatabaseregex=nil, dsttableregex=nil)
          @SrcInstanceId = srcinstanceid
          @SrcDatabaseRegex = srcdatabaseregex
          @SrcTableRegex = srctableregex
          @DstDatabaseRegex = dstdatabaseregex
          @DstTableRegex = dsttableregex
        end

        def deserialize(params)
          @SrcInstanceId = params['SrcInstanceId']
          @SrcDatabaseRegex = params['SrcDatabaseRegex']
          @SrcTableRegex = params['SrcTableRegex']
          @DstDatabaseRegex = params['DstDatabaseRegex']
          @DstTableRegex = params['DstTableRegex']
        end
      end

      # 备份设置
      class BackupConfigInfo < TencentCloud::Common::AbstractModel
        # @param BackupCustomAutoTime: <p>系统自动时间</p>
        # @type BackupCustomAutoTime: Boolean
        # @param BackupTimeBeg: <p>表示全备开始时间，[0-24*3600]， 如0:00, 1:00, 2:00 分别为 0，3600， 7200</p>
        # @type BackupTimeBeg: Integer
        # @param BackupTimeEnd: <p>表示全备结束时间，[0-24*3600]， 如0:00, 1:00, 2:00 分别为 0，3600， 7200</p>
        # @type BackupTimeEnd: Integer
        # @param BackupWeekDays: <p>该参数目前不支持修改，无需填写。备份频率，长度为7的数组，分别对应周日到周六的备份方式，full-全量备份，increment-增量备份</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackupWeekDays: Array
        # @param BackupIntervalTime: <p>间隔时间</p>
        # @type BackupIntervalTime: Integer
        # @param ReserveDuration: <p>表示保留备份时长, 单位秒，超过该时间将被清理, 七天表示为3600247=604800，最大为158112000</p>
        # @type ReserveDuration: Integer
        # @param CrossRegionsEnable: <p>跨地域备份开启情况。</p><p>枚举值：</p><ul><li>ON： 开启</li><li>OFF： 关闭</li></ul>
        # @type CrossRegionsEnable: String
        # @param CrossRegions: <p>跨地域备份地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CrossRegions: Array
        # @param CrossRegionSaveDays: <p>跨地域备份保留时间</p><p>单位：天</p>
        # @type CrossRegionSaveDays: Integer
        # @param BackupTriggerStrategy: <p>自动数据备份触发策略，periodically:自动周期备份,frequent:高频备份</p>
        # @type BackupTriggerStrategy: String
        # @param AutoCopyVaults: <p>备份投递关系</p>
        # @type AutoCopyVaults: Array

        attr_accessor :BackupCustomAutoTime, :BackupTimeBeg, :BackupTimeEnd, :BackupWeekDays, :BackupIntervalTime, :ReserveDuration, :CrossRegionsEnable, :CrossRegions, :CrossRegionSaveDays, :BackupTriggerStrategy, :AutoCopyVaults

        def initialize(backupcustomautotime=nil, backuptimebeg=nil, backuptimeend=nil, backupweekdays=nil, backupintervaltime=nil, reserveduration=nil, crossregionsenable=nil, crossregions=nil, crossregionsavedays=nil, backuptriggerstrategy=nil, autocopyvaults=nil)
          @BackupCustomAutoTime = backupcustomautotime
          @BackupTimeBeg = backuptimebeg
          @BackupTimeEnd = backuptimeend
          @BackupWeekDays = backupweekdays
          @BackupIntervalTime = backupintervaltime
          @ReserveDuration = reserveduration
          @CrossRegionsEnable = crossregionsenable
          @CrossRegions = crossregions
          @CrossRegionSaveDays = crossregionsavedays
          @BackupTriggerStrategy = backuptriggerstrategy
          @AutoCopyVaults = autocopyvaults
        end

        def deserialize(params)
          @BackupCustomAutoTime = params['BackupCustomAutoTime']
          @BackupTimeBeg = params['BackupTimeBeg']
          @BackupTimeEnd = params['BackupTimeEnd']
          @BackupWeekDays = params['BackupWeekDays']
          @BackupIntervalTime = params['BackupIntervalTime']
          @ReserveDuration = params['ReserveDuration']
          @CrossRegionsEnable = params['CrossRegionsEnable']
          @CrossRegions = params['CrossRegions']
          @CrossRegionSaveDays = params['CrossRegionSaveDays']
          @BackupTriggerStrategy = params['BackupTriggerStrategy']
          unless params['AutoCopyVaults'].nil?
            @AutoCopyVaults = []
            params['AutoCopyVaults'].each do |i|
              createbackupvaultitem_tmp = CreateBackupVaultItem.new
              createbackupvaultitem_tmp.deserialize(i)
              @AutoCopyVaults << createbackupvaultitem_tmp
            end
          end
        end
      end

      # 备份文件信息
      class BackupFileInfo < TencentCloud::Common::AbstractModel
        # @param SnapshotId: <p>快照文件ID，已废弃，请使用BackupId</p>
        # @type SnapshotId: Integer
        # @param FileName: <p>备份文件名</p>
        # @type FileName: String
        # @param FileSize: <p>备份文件大小</p>
        # @type FileSize: Integer
        # @param StartTime: <p>备份开始时间</p>
        # @type StartTime: String
        # @param FinishTime: <p>备份完成时间</p>
        # @type FinishTime: String
        # @param BackupType: <p>备份类型：snapshot，快照备份；logic，逻辑备份</p>
        # @type BackupType: String
        # @param BackupMethod: <p>备份方式：auto，自动备份；manual，手动备份</p>
        # @type BackupMethod: String
        # @param BackupStatus: <p>备份文件状态：success：备份成功；fail：备份失败；creating：备份文件创建中；deleting：备份文件删除中</p>
        # @type BackupStatus: String
        # @param SnapshotTime: <p>备份文件时间</p>
        # @type SnapshotTime: String
        # @param BackupId: <p>备份ID</p>
        # @type BackupId: Integer
        # @param SnapShotType: <p>快照类型，可选值：full，全量；increment，增量</p>
        # @type SnapShotType: String
        # @param BackupName: <p>备份文件备注</p>
        # @type BackupName: String
        # @param ExistRegions: <p>备份文件所在地域</p>
        # @type ExistRegions: Array
        # @param CopyStatus: <p>投递状态</p>
        # @type CopyStatus: String
        # @param EncryptKeyId: <p>秘钥id</p>
        # @type EncryptKeyId: String
        # @param EncryptRegion: <p>秘钥地域</p>
        # @type EncryptRegion: String
        # @param VaultInfos: <p>保险箱信息</p>
        # @type VaultInfos: Array
        # @param BackupPeriodStrategy: <p>备份周期策略</p>
        # @type BackupPeriodStrategy: String

        attr_accessor :SnapshotId, :FileName, :FileSize, :StartTime, :FinishTime, :BackupType, :BackupMethod, :BackupStatus, :SnapshotTime, :BackupId, :SnapShotType, :BackupName, :ExistRegions, :CopyStatus, :EncryptKeyId, :EncryptRegion, :VaultInfos, :BackupPeriodStrategy

        def initialize(snapshotid=nil, filename=nil, filesize=nil, starttime=nil, finishtime=nil, backuptype=nil, backupmethod=nil, backupstatus=nil, snapshottime=nil, backupid=nil, snapshottype=nil, backupname=nil, existregions=nil, copystatus=nil, encryptkeyid=nil, encryptregion=nil, vaultinfos=nil, backupperiodstrategy=nil)
          @SnapshotId = snapshotid
          @FileName = filename
          @FileSize = filesize
          @StartTime = starttime
          @FinishTime = finishtime
          @BackupType = backuptype
          @BackupMethod = backupmethod
          @BackupStatus = backupstatus
          @SnapshotTime = snapshottime
          @BackupId = backupid
          @SnapShotType = snapshottype
          @BackupName = backupname
          @ExistRegions = existregions
          @CopyStatus = copystatus
          @EncryptKeyId = encryptkeyid
          @EncryptRegion = encryptregion
          @VaultInfos = vaultinfos
          @BackupPeriodStrategy = backupperiodstrategy
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @StartTime = params['StartTime']
          @FinishTime = params['FinishTime']
          @BackupType = params['BackupType']
          @BackupMethod = params['BackupMethod']
          @BackupStatus = params['BackupStatus']
          @SnapshotTime = params['SnapshotTime']
          @BackupId = params['BackupId']
          @SnapShotType = params['SnapShotType']
          @BackupName = params['BackupName']
          unless params['ExistRegions'].nil?
            @ExistRegions = []
            params['ExistRegions'].each do |i|
              backupregionandids_tmp = BackupRegionAndIds.new
              backupregionandids_tmp.deserialize(i)
              @ExistRegions << backupregionandids_tmp
            end
          end
          @CopyStatus = params['CopyStatus']
          @EncryptKeyId = params['EncryptKeyId']
          @EncryptRegion = params['EncryptRegion']
          unless params['VaultInfos'].nil?
            @VaultInfos = []
            params['VaultInfos'].each do |i|
              vaultinfo_tmp = VaultInfo.new
              vaultinfo_tmp.deserialize(i)
              @VaultInfos << vaultinfo_tmp
            end
          end
          @BackupPeriodStrategy = params['BackupPeriodStrategy']
        end
      end

      # 备份下载集群限制参数
      class BackupLimitClusterRestriction < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param BackupLimitRestriction: 下载限制配置
        # @type BackupLimitRestriction: :class:`Tencentcloud::Cynosdb.v20190107.models.BackupLimitRestriction`

        attr_accessor :ClusterId, :BackupLimitRestriction

        def initialize(clusterid=nil, backuplimitrestriction=nil)
          @ClusterId = clusterid
          @BackupLimitRestriction = backuplimitrestriction
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['BackupLimitRestriction'].nil?
            @BackupLimitRestriction = BackupLimitRestriction.new
            @BackupLimitRestriction.deserialize(params['BackupLimitRestriction'])
          end
        end
      end

      # 备份下载限制参数
      class BackupLimitRestriction < TencentCloud::Common::AbstractModel
        # @param LimitType: <p>限制类型</p>
        # @type LimitType: String
        # @param VpcComparisonSymbol: <p>该参数仅支持 In， 表示 LimitVpc 指定的vpc可以下载。默认为In</p>
        # @type VpcComparisonSymbol: String
        # @param IpComparisonSymbol: <p>In: 指定的ip可以下载； NotIn: 指定的ip不可以下载</p>
        # @type IpComparisonSymbol: String
        # @param LimitVpcs: <p>限制下载的vpc设置</p>
        # @type LimitVpcs: Array
        # @param LimitIps: <p>限制下载的ip设置</p>
        # @type LimitIps: Array

        attr_accessor :LimitType, :VpcComparisonSymbol, :IpComparisonSymbol, :LimitVpcs, :LimitIps

        def initialize(limittype=nil, vpccomparisonsymbol=nil, ipcomparisonsymbol=nil, limitvpcs=nil, limitips=nil)
          @LimitType = limittype
          @VpcComparisonSymbol = vpccomparisonsymbol
          @IpComparisonSymbol = ipcomparisonsymbol
          @LimitVpcs = limitvpcs
          @LimitIps = limitips
        end

        def deserialize(params)
          @LimitType = params['LimitType']
          @VpcComparisonSymbol = params['VpcComparisonSymbol']
          @IpComparisonSymbol = params['IpComparisonSymbol']
          unless params['LimitVpcs'].nil?
            @LimitVpcs = []
            params['LimitVpcs'].each do |i|
              backuplimitvpcitem_tmp = BackupLimitVpcItem.new
              backuplimitvpcitem_tmp.deserialize(i)
              @LimitVpcs << backuplimitvpcitem_tmp
            end
          end
          @LimitIps = params['LimitIps']
        end
      end

      # 备份文件限制下载来源VPC设置项
      class BackupLimitVpcItem < TencentCloud::Common::AbstractModel
        # @param Region: 限制下载来源的地域。目前仅支持当前地域
        # @type Region: String
        # @param VpcList: 限制下载的vpc列表
        # @type VpcList: Array

        attr_accessor :Region, :VpcList

        def initialize(region=nil, vpclist=nil)
          @Region = region
          @VpcList = vpclist
        end

        def deserialize(params)
          @Region = params['Region']
          @VpcList = params['VpcList']
        end
      end

      # 备份文件所在地域及ID
      class BackupRegionAndIds < TencentCloud::Common::AbstractModel
        # @param BackupRegion: 备份地域
        # @type BackupRegion: String
        # @param BackupId: 备份ID
        # @type BackupId: Integer

        attr_accessor :BackupRegion, :BackupId

        def initialize(backupregion=nil, backupid=nil)
          @BackupRegion = backupregion
          @BackupId = backupid
        end

        def deserialize(params)
          @BackupRegion = params['BackupRegion']
          @BackupId = params['BackupId']
        end
      end

      # 备份使用量信息
      class BackupVolumeInfo < TencentCloud::Common::AbstractModel
        # @param BackupVolume: 备份使用量
        # @type BackupVolume: Float
        # @param BackupType: 备份类型
        # @type BackupType: String
        # @param BackupMethod: 备份方式
        # @type BackupMethod: String

        attr_accessor :BackupVolume, :BackupType, :BackupMethod

        def initialize(backupvolume=nil, backuptype=nil, backupmethod=nil)
          @BackupVolume = backupvolume
          @BackupType = backuptype
          @BackupMethod = backupmethod
        end

        def deserialize(params)
          @BackupVolume = params['BackupVolume']
          @BackupType = params['BackupType']
          @BackupMethod = params['BackupMethod']
        end
      end

      # 计费资源信息
      class BillingResourceInfo < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIds: 实例ID列表
        # @type InstanceIds: Array
        # @param DealName: 订单ID
        # @type DealName: String

        attr_accessor :ClusterId, :InstanceIds, :DealName

        def initialize(clusterid=nil, instanceids=nil, dealname=nil)
          @ClusterId = clusterid
          @InstanceIds = instanceids
          @DealName = dealname
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIds = params['InstanceIds']
          @DealName = params['DealName']
        end
      end

      # BindClusterResourcePackages请求参数结构体
      class BindClusterResourcePackagesRequest < TencentCloud::Common::AbstractModel
        # @param PackageIds: 资源包唯一ID
        # @type PackageIds: Array
        # @param ClusterId: 集群ID
        # @type ClusterId: String

        attr_accessor :PackageIds, :ClusterId

        def initialize(packageids=nil, clusterid=nil)
          @PackageIds = packageids
          @ClusterId = clusterid
        end

        def deserialize(params)
          @PackageIds = params['PackageIds']
          @ClusterId = params['ClusterId']
        end
      end

      # BindClusterResourcePackages返回参数结构体
      class BindClusterResourcePackagesResponse < TencentCloud::Common::AbstractModel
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

      # 资源包绑定的实例信息
      class BindInstanceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: 绑定的集群ID
        # @type InstanceId: String
        # @param InstanceRegion: 绑定的实例所在的地域
        # @type InstanceRegion: String
        # @param InstanceType: 绑定的实例类型
        # @type InstanceType: String
        # @param ExtendIds: 绑定集群下的实例ID
        # @type ExtendIds: Array

        attr_accessor :InstanceId, :InstanceRegion, :InstanceType, :ExtendIds

        def initialize(instanceid=nil, instanceregion=nil, instancetype=nil, extendids=nil)
          @InstanceId = instanceid
          @InstanceRegion = instanceregion
          @InstanceType = instancetype
          @ExtendIds = extendids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceRegion = params['InstanceRegion']
          @InstanceType = params['InstanceType']
          @ExtendIds = params['ExtendIds']
        end
      end

      # binlog配置信息
      class BinlogConfigInfo < TencentCloud::Common::AbstractModel
        # @param BinlogSaveDays: <p>binlog保留时间</p>
        # @type BinlogSaveDays: Integer
        # @param BinlogCrossRegionsEnable: <p>binlog异地地域备份是否开启</p>
        # @type BinlogCrossRegionsEnable: String
        # @param BinlogCrossRegions: <p>binlog异地地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BinlogCrossRegions: Array
        # @param BinlogCrossRegionSaveDays: <p>跨地域备份保留时间</p><p>单位：天</p>
        # @type BinlogCrossRegionSaveDays: Integer
        # @param AutoCopyVaults: <p>保险箱信息</p>
        # @type AutoCopyVaults: Array

        attr_accessor :BinlogSaveDays, :BinlogCrossRegionsEnable, :BinlogCrossRegions, :BinlogCrossRegionSaveDays, :AutoCopyVaults

        def initialize(binlogsavedays=nil, binlogcrossregionsenable=nil, binlogcrossregions=nil, binlogcrossregionsavedays=nil, autocopyvaults=nil)
          @BinlogSaveDays = binlogsavedays
          @BinlogCrossRegionsEnable = binlogcrossregionsenable
          @BinlogCrossRegions = binlogcrossregions
          @BinlogCrossRegionSaveDays = binlogcrossregionsavedays
          @AutoCopyVaults = autocopyvaults
        end

        def deserialize(params)
          @BinlogSaveDays = params['BinlogSaveDays']
          @BinlogCrossRegionsEnable = params['BinlogCrossRegionsEnable']
          @BinlogCrossRegions = params['BinlogCrossRegions']
          @BinlogCrossRegionSaveDays = params['BinlogCrossRegionSaveDays']
          unless params['AutoCopyVaults'].nil?
            @AutoCopyVaults = []
            params['AutoCopyVaults'].each do |i|
              createbackupvaultitem_tmp = CreateBackupVaultItem.new
              createbackupvaultitem_tmp.deserialize(i)
              @AutoCopyVaults << createbackupvaultitem_tmp
            end
          end
        end
      end

      # Binlog描述
      class BinlogItem < TencentCloud::Common::AbstractModel
        # @param FileName: <p>Binlog文件名称</p>
        # @type FileName: String
        # @param FileSize: <p>文件大小，单位：字节</p>
        # @type FileSize: Integer
        # @param StartTime: <p>事务最早时间</p>
        # @type StartTime: String
        # @param FinishTime: <p>事务最晚时间</p>
        # @type FinishTime: String
        # @param BinlogId: <p>Binlog文件ID</p>
        # @type BinlogId: Integer
        # @param CrossRegions: <p>binlog所跨地域</p>
        # @type CrossRegions: Array
        # @param CopyStatus: <p>备份投递状态</p>
        # @type CopyStatus: String
        # @param VaultInfos: <p>保险箱信息</p>
        # @type VaultInfos: Array
        # @param EncryptKeyId: <p>加密秘钥key</p>
        # @type EncryptKeyId: String
        # @param EncryptRegion: <p>加密秘钥地域</p>
        # @type EncryptRegion: String
        # @param ExistRegions: <p>备份的地域分布信息</p>
        # @type ExistRegions: Array

        attr_accessor :FileName, :FileSize, :StartTime, :FinishTime, :BinlogId, :CrossRegions, :CopyStatus, :VaultInfos, :EncryptKeyId, :EncryptRegion, :ExistRegions

        def initialize(filename=nil, filesize=nil, starttime=nil, finishtime=nil, binlogid=nil, crossregions=nil, copystatus=nil, vaultinfos=nil, encryptkeyid=nil, encryptregion=nil, existregions=nil)
          @FileName = filename
          @FileSize = filesize
          @StartTime = starttime
          @FinishTime = finishtime
          @BinlogId = binlogid
          @CrossRegions = crossregions
          @CopyStatus = copystatus
          @VaultInfos = vaultinfos
          @EncryptKeyId = encryptkeyid
          @EncryptRegion = encryptregion
          @ExistRegions = existregions
        end

        def deserialize(params)
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @StartTime = params['StartTime']
          @FinishTime = params['FinishTime']
          @BinlogId = params['BinlogId']
          @CrossRegions = params['CrossRegions']
          @CopyStatus = params['CopyStatus']
          unless params['VaultInfos'].nil?
            @VaultInfos = []
            params['VaultInfos'].each do |i|
              vaultinfo_tmp = VaultInfo.new
              vaultinfo_tmp.deserialize(i)
              @VaultInfos << vaultinfo_tmp
            end
          end
          @EncryptKeyId = params['EncryptKeyId']
          @EncryptRegion = params['EncryptRegion']
          unless params['ExistRegions'].nil?
            @ExistRegions = []
            params['ExistRegions'].each do |i|
              binlogregioninfo_tmp = BinlogRegionInfo.new
              binlogregioninfo_tmp.deserialize(i)
              @ExistRegions << binlogregioninfo_tmp
            end
          end
        end
      end

      # 各地域binlog保留信息
      class BinlogRegionInfo < TencentCloud::Common::AbstractModel
        # @param BackupRegion: <p>备份地域</p>
        # @type BackupRegion: String
        # @param BackupId: <p>备份ID</p>
        # @type BackupId: Integer

        attr_accessor :BackupRegion, :BackupId

        def initialize(backupregion=nil, backupid=nil)
          @BackupRegion = backupregion
          @BackupId = backupid
        end

        def deserialize(params)
          @BackupRegion = params['BackupRegion']
          @BackupId = params['BackupId']
        end
      end

      # 任务信息
      class BizTaskInfo < TencentCloud::Common::AbstractModel
        # @param ID: <p>任务id</p>
        # @type ID: Integer
        # @param AppId: <p>用户appid</p>
        # @type AppId: Integer
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param CreateTime: <p>任务创建时间</p>
        # @type CreateTime: String
        # @param DelayTime: <p>延迟执行时间</p>
        # @type DelayTime: String
        # @param ErrMsg: <p>任务失败信息</p>
        # @type ErrMsg: String
        # @param FlowId: <p>异步任务流id</p>
        # @type FlowId: Integer
        # @param Input: <p>任务输入信息</p>
        # @type Input: String
        # @param InstanceGrpId: <p>实例组id</p>
        # @type InstanceGrpId: String
        # @param InstanceGroupId: <p>实例组id</p>
        # @type InstanceGroupId: String
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param ObjectId: <p>任务操作对象id</p>
        # @type ObjectId: String
        # @param ObjectType: <p>任务操作对象类型</p>
        # @type ObjectType: String
        # @param Operator: <p>操作者uin</p>
        # @type Operator: String
        # @param Output: <p>任务输出信息</p>
        # @type Output: String
        # @param Status: <p>任务状态</p><p>枚举值：</p><ul><li>waiting： 等待执行</li><li>processing： 执行中</li><li>success： 执行成功</li><li>fail： 任务失败</li><li>paused： 任务暂停（存量任务状态）</li><li>undoing： 回滚中</li><li>undoed： 任务已回滚</li></ul>
        # @type Status: String
        # @param TaskType: <p>任务类型</p>
        # @type TaskType: String
        # @param TriggerTaskId: <p>触发本任务的父任务ID</p>
        # @type TriggerTaskId: Integer
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param StartTime: <p>任务开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>任务结束时间</p>
        # @type EndTime: String
        # @param ClusterName: <p>集群名称</p>
        # @type ClusterName: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param Process: <p>任务进度</p>
        # @type Process: Integer
        # @param ModifyParamsData: <p>修改参数任务信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifyParamsData: Array
        # @param CreateClustersData: <p>创建集群任务信息</p>
        # @type CreateClustersData: :class:`Tencentcloud::Cynosdb.v20190107.models.CreateClustersData`
        # @param RollbackData: <p>集群回档任务信息</p>
        # @type RollbackData: :class:`Tencentcloud::Cynosdb.v20190107.models.RollbackData`
        # @param ModifyInstanceData: <p>实例变配任务信息</p>
        # @type ModifyInstanceData: :class:`Tencentcloud::Cynosdb.v20190107.models.ModifyInstanceData`
        # @param ManualBackupData: <p>手动备份任务信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ManualBackupData: :class:`Tencentcloud::Cynosdb.v20190107.models.ManualBackupData`
        # @param ModifyDbVersionData: <p>修改内核版本任务信息</p>
        # @type ModifyDbVersionData: :class:`Tencentcloud::Cynosdb.v20190107.models.ModifyDbVersionData`
        # @param ClusterSlaveData: <p>集群可用区信息</p>
        # @type ClusterSlaveData: :class:`Tencentcloud::Cynosdb.v20190107.models.ClusterSlaveData`
        # @param SwitchClusterLogBin: <p>转换集群日志</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SwitchClusterLogBin: :class:`Tencentcloud::Cynosdb.v20190107.models.SwitchClusterLogBin`
        # @param ModifyInstanceParamsData: <p>修改实例参数数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifyInstanceParamsData: :class:`Tencentcloud::Cynosdb.v20190107.models.BizTaskModifyParamsData`
        # @param TaskMaintainInfo: <p>维护时间</p>
        # @type TaskMaintainInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.TaskMaintainInfo`
        # @param InstanceCLSDeliveryInfos: <p>实例日志投递信息</p>
        # @type InstanceCLSDeliveryInfos: Array
        # @param TaskProgressInfo: <p>任务进度信息</p>
        # @type TaskProgressInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.TaskProgressInfo`
        # @param GdnTaskInfo: <p>全球数据库网络任务</p>
        # @type GdnTaskInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.GdnTaskInfo`
        # @param VaultId: <p>保险箱id</p>
        # @type VaultId: String
        # @param VaultName: <p>保险箱名称</p>
        # @type VaultName: String
        # @param AIOptimizerTaskData: <p>AI优化器任务信息</p>
        # @type AIOptimizerTaskData: :class:`Tencentcloud::Cynosdb.v20190107.models.AIOptimizerTaskData`

        attr_accessor :ID, :AppId, :ClusterId, :Region, :CreateTime, :DelayTime, :ErrMsg, :FlowId, :Input, :InstanceGrpId, :InstanceGroupId, :InstanceId, :ObjectId, :ObjectType, :Operator, :Output, :Status, :TaskType, :TriggerTaskId, :UpdateTime, :StartTime, :EndTime, :ClusterName, :InstanceName, :Process, :ModifyParamsData, :CreateClustersData, :RollbackData, :ModifyInstanceData, :ManualBackupData, :ModifyDbVersionData, :ClusterSlaveData, :SwitchClusterLogBin, :ModifyInstanceParamsData, :TaskMaintainInfo, :InstanceCLSDeliveryInfos, :TaskProgressInfo, :GdnTaskInfo, :VaultId, :VaultName, :AIOptimizerTaskData
        extend Gem::Deprecate
        deprecate :InstanceGrpId, :none, 2026, 12
        deprecate :InstanceGrpId=, :none, 2026, 12
        deprecate :ModifyParamsData, :none, 2026, 12
        deprecate :ModifyParamsData=, :none, 2026, 12

        def initialize(id=nil, appid=nil, clusterid=nil, region=nil, createtime=nil, delaytime=nil, errmsg=nil, flowid=nil, input=nil, instancegrpid=nil, instancegroupid=nil, instanceid=nil, objectid=nil, objecttype=nil, operator=nil, output=nil, status=nil, tasktype=nil, triggertaskid=nil, updatetime=nil, starttime=nil, endtime=nil, clustername=nil, instancename=nil, process=nil, modifyparamsdata=nil, createclustersdata=nil, rollbackdata=nil, modifyinstancedata=nil, manualbackupdata=nil, modifydbversiondata=nil, clusterslavedata=nil, switchclusterlogbin=nil, modifyinstanceparamsdata=nil, taskmaintaininfo=nil, instanceclsdeliveryinfos=nil, taskprogressinfo=nil, gdntaskinfo=nil, vaultid=nil, vaultname=nil, aioptimizertaskdata=nil)
          @ID = id
          @AppId = appid
          @ClusterId = clusterid
          @Region = region
          @CreateTime = createtime
          @DelayTime = delaytime
          @ErrMsg = errmsg
          @FlowId = flowid
          @Input = input
          @InstanceGrpId = instancegrpid
          @InstanceGroupId = instancegroupid
          @InstanceId = instanceid
          @ObjectId = objectid
          @ObjectType = objecttype
          @Operator = operator
          @Output = output
          @Status = status
          @TaskType = tasktype
          @TriggerTaskId = triggertaskid
          @UpdateTime = updatetime
          @StartTime = starttime
          @EndTime = endtime
          @ClusterName = clustername
          @InstanceName = instancename
          @Process = process
          @ModifyParamsData = modifyparamsdata
          @CreateClustersData = createclustersdata
          @RollbackData = rollbackdata
          @ModifyInstanceData = modifyinstancedata
          @ManualBackupData = manualbackupdata
          @ModifyDbVersionData = modifydbversiondata
          @ClusterSlaveData = clusterslavedata
          @SwitchClusterLogBin = switchclusterlogbin
          @ModifyInstanceParamsData = modifyinstanceparamsdata
          @TaskMaintainInfo = taskmaintaininfo
          @InstanceCLSDeliveryInfos = instanceclsdeliveryinfos
          @TaskProgressInfo = taskprogressinfo
          @GdnTaskInfo = gdntaskinfo
          @VaultId = vaultid
          @VaultName = vaultname
          @AIOptimizerTaskData = aioptimizertaskdata
        end

        def deserialize(params)
          @ID = params['ID']
          @AppId = params['AppId']
          @ClusterId = params['ClusterId']
          @Region = params['Region']
          @CreateTime = params['CreateTime']
          @DelayTime = params['DelayTime']
          @ErrMsg = params['ErrMsg']
          @FlowId = params['FlowId']
          @Input = params['Input']
          @InstanceGrpId = params['InstanceGrpId']
          @InstanceGroupId = params['InstanceGroupId']
          @InstanceId = params['InstanceId']
          @ObjectId = params['ObjectId']
          @ObjectType = params['ObjectType']
          @Operator = params['Operator']
          @Output = params['Output']
          @Status = params['Status']
          @TaskType = params['TaskType']
          @TriggerTaskId = params['TriggerTaskId']
          @UpdateTime = params['UpdateTime']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ClusterName = params['ClusterName']
          @InstanceName = params['InstanceName']
          @Process = params['Process']
          unless params['ModifyParamsData'].nil?
            @ModifyParamsData = []
            params['ModifyParamsData'].each do |i|
              modifyparamsdata_tmp = ModifyParamsData.new
              modifyparamsdata_tmp.deserialize(i)
              @ModifyParamsData << modifyparamsdata_tmp
            end
          end
          unless params['CreateClustersData'].nil?
            @CreateClustersData = CreateClustersData.new
            @CreateClustersData.deserialize(params['CreateClustersData'])
          end
          unless params['RollbackData'].nil?
            @RollbackData = RollbackData.new
            @RollbackData.deserialize(params['RollbackData'])
          end
          unless params['ModifyInstanceData'].nil?
            @ModifyInstanceData = ModifyInstanceData.new
            @ModifyInstanceData.deserialize(params['ModifyInstanceData'])
          end
          unless params['ManualBackupData'].nil?
            @ManualBackupData = ManualBackupData.new
            @ManualBackupData.deserialize(params['ManualBackupData'])
          end
          unless params['ModifyDbVersionData'].nil?
            @ModifyDbVersionData = ModifyDbVersionData.new
            @ModifyDbVersionData.deserialize(params['ModifyDbVersionData'])
          end
          unless params['ClusterSlaveData'].nil?
            @ClusterSlaveData = ClusterSlaveData.new
            @ClusterSlaveData.deserialize(params['ClusterSlaveData'])
          end
          unless params['SwitchClusterLogBin'].nil?
            @SwitchClusterLogBin = SwitchClusterLogBin.new
            @SwitchClusterLogBin.deserialize(params['SwitchClusterLogBin'])
          end
          unless params['ModifyInstanceParamsData'].nil?
            @ModifyInstanceParamsData = BizTaskModifyParamsData.new
            @ModifyInstanceParamsData.deserialize(params['ModifyInstanceParamsData'])
          end
          unless params['TaskMaintainInfo'].nil?
            @TaskMaintainInfo = TaskMaintainInfo.new
            @TaskMaintainInfo.deserialize(params['TaskMaintainInfo'])
          end
          unless params['InstanceCLSDeliveryInfos'].nil?
            @InstanceCLSDeliveryInfos = []
            params['InstanceCLSDeliveryInfos'].each do |i|
              instanceclsdeliveryinfo_tmp = InstanceCLSDeliveryInfo.new
              instanceclsdeliveryinfo_tmp.deserialize(i)
              @InstanceCLSDeliveryInfos << instanceclsdeliveryinfo_tmp
            end
          end
          unless params['TaskProgressInfo'].nil?
            @TaskProgressInfo = TaskProgressInfo.new
            @TaskProgressInfo.deserialize(params['TaskProgressInfo'])
          end
          unless params['GdnTaskInfo'].nil?
            @GdnTaskInfo = GdnTaskInfo.new
            @GdnTaskInfo.deserialize(params['GdnTaskInfo'])
          end
          @VaultId = params['VaultId']
          @VaultName = params['VaultName']
          unless params['AIOptimizerTaskData'].nil?
            @AIOptimizerTaskData = AIOptimizerTaskData.new
            @AIOptimizerTaskData.deserialize(params['AIOptimizerTaskData'])
          end
        end
      end

      # 实例参数修改任务详情
      class BizTaskModifyInstanceParam < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param ModifyInstanceParamList: 实例参数修改任务详情
        # @type ModifyInstanceParamList: Array

        attr_accessor :InstanceId, :ModifyInstanceParamList

        def initialize(instanceid=nil, modifyinstanceparamlist=nil)
          @InstanceId = instanceid
          @ModifyInstanceParamList = modifyinstanceparamlist
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ModifyInstanceParamList'].nil?
            @ModifyInstanceParamList = []
            params['ModifyInstanceParamList'].each do |i|
              modifyparamitem_tmp = ModifyParamItem.new
              modifyparamitem_tmp.deserialize(i)
              @ModifyInstanceParamList << modifyparamitem_tmp
            end
          end
        end
      end

      # 修改参数任务数据
      class BizTaskModifyParamsData < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ClusterParamList: 集群参数修改数据
        # @type ClusterParamList: Array
        # @param ModifyInstanceParams: 实例参数修改数据
        # @type ModifyInstanceParams: Array

        attr_accessor :ClusterId, :ClusterParamList, :ModifyInstanceParams

        def initialize(clusterid=nil, clusterparamlist=nil, modifyinstanceparams=nil)
          @ClusterId = clusterid
          @ClusterParamList = clusterparamlist
          @ModifyInstanceParams = modifyinstanceparams
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['ClusterParamList'].nil?
            @ClusterParamList = []
            params['ClusterParamList'].each do |i|
              modifyparamitem_tmp = ModifyParamItem.new
              modifyparamitem_tmp.deserialize(i)
              @ClusterParamList << modifyparamitem_tmp
            end
          end
          unless params['ModifyInstanceParams'].nil?
            @ModifyInstanceParams = []
            params['ModifyInstanceParams'].each do |i|
              biztaskmodifyinstanceparam_tmp = BizTaskModifyInstanceParam.new
              biztaskmodifyinstanceparam_tmp.deserialize(i)
              @ModifyInstanceParams << biztaskmodifyinstanceparam_tmp
            end
          end
        end
      end

      # CLS日志投递配置
      class CLSInfo < TencentCloud::Common::AbstractModel
        # @param TopicOperation: 日志主题操作：可选create,reuse。
        # create:新增日志主题，使用TopicName创建日志主题。
        # reuse:使用已有日志主题，使用TopicId指定日志主题。
        # 不允许使用已有日志主题且新建日志集的组合。
        # @type TopicOperation: String
        # @param GroupOperation: 日志集操作：可选create,reuse。
        # create:新增日志集，使用GroupName创建日志集。
        # reuse:使用已有日志集，使用GroupId指定日志集。
        # 不允许使用已有日志主题且新建日志集的组合。
        # @type GroupOperation: String
        # @param Region: 日志投递地域
        # @type Region: String
        # @param TopicId: 日志主题id
        # @type TopicId: String
        # @param TopicName: 日志主题name
        # @type TopicName: String
        # @param GroupId: 日志集id
        # @type GroupId: String
        # @param GroupName: 日志集name
        # @type GroupName: String

        attr_accessor :TopicOperation, :GroupOperation, :Region, :TopicId, :TopicName, :GroupId, :GroupName

        def initialize(topicoperation=nil, groupoperation=nil, region=nil, topicid=nil, topicname=nil, groupid=nil, groupname=nil)
          @TopicOperation = topicoperation
          @GroupOperation = groupoperation
          @Region = region
          @TopicId = topicid
          @TopicName = topicname
          @GroupId = groupid
          @GroupName = groupname
        end

        def deserialize(params)
          @TopicOperation = params['TopicOperation']
          @GroupOperation = params['GroupOperation']
          @Region = params['Region']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
        end
      end

      # CalculateBackupSaveSecExpires请求参数结构体
      class CalculateBackupSaveSecExpiresRequest < TencentCloud::Common::AbstractModel
        # @param VaultId: 备份保险箱ID
        # @type VaultId: String
        # @param BackupSaveSeconds: 备份保留时长（秒），必须大于0
        # @type BackupSaveSeconds: Integer
        # @param Limit: 每页数量，范围(0,100]，默认10
        # @type Limit: Integer
        # @param Offset: 偏移量，范围[0,INF)，默认0
        # @type Offset: Integer
        # @param OrderBy: 排序字段，可选值：VaultId,VaultName,BackupSaveSeconds,LockedTime,CreateTime,UpdateTime，默认endTime
        # @type OrderBy: String
        # @param OrderByType: 排序方式，可选值：desc,asc,DESC,ASC，默认desc
        # @type OrderByType: String

        attr_accessor :VaultId, :BackupSaveSeconds, :Limit, :Offset, :OrderBy, :OrderByType

        def initialize(vaultid=nil, backupsaveseconds=nil, limit=nil, offset=nil, orderby=nil, orderbytype=nil)
          @VaultId = vaultid
          @BackupSaveSeconds = backupsaveseconds
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @BackupSaveSeconds = params['BackupSaveSeconds']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
        end
      end

      # CalculateBackupSaveSecExpires返回参数结构体
      class CalculateBackupSaveSecExpiresResponse < TencentCloud::Common::AbstractModel
        # @param WillDeleteBackupFileCount: 将被删除的备份文件总数
        # @type WillDeleteBackupFileCount: Integer
        # @param WillDeleteBackupFiles: 将被删除的备份文件列表
        # @type WillDeleteBackupFiles: Array
        # @param WillDeleteBinlogFileCount: 将被删除的Binlog文件总数
        # @type WillDeleteBinlogFileCount: Integer
        # @param WillDeleteBinlogFiles: 将被删除的Binlog文件列表
        # @type WillDeleteBinlogFiles: Array
        # @param WillDeleteRedoLogFileCount: 将被删除的Redolog文件总数
        # @type WillDeleteRedoLogFileCount: Integer
        # @param WillDeleteRedoLogFiles: 将被删除的Redolog文件列表
        # @type WillDeleteRedoLogFiles: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WillDeleteBackupFileCount, :WillDeleteBackupFiles, :WillDeleteBinlogFileCount, :WillDeleteBinlogFiles, :WillDeleteRedoLogFileCount, :WillDeleteRedoLogFiles, :RequestId

        def initialize(willdeletebackupfilecount=nil, willdeletebackupfiles=nil, willdeletebinlogfilecount=nil, willdeletebinlogfiles=nil, willdeleteredologfilecount=nil, willdeleteredologfiles=nil, requestid=nil)
          @WillDeleteBackupFileCount = willdeletebackupfilecount
          @WillDeleteBackupFiles = willdeletebackupfiles
          @WillDeleteBinlogFileCount = willdeletebinlogfilecount
          @WillDeleteBinlogFiles = willdeletebinlogfiles
          @WillDeleteRedoLogFileCount = willdeleteredologfilecount
          @WillDeleteRedoLogFiles = willdeleteredologfiles
          @RequestId = requestid
        end

        def deserialize(params)
          @WillDeleteBackupFileCount = params['WillDeleteBackupFileCount']
          unless params['WillDeleteBackupFiles'].nil?
            @WillDeleteBackupFiles = []
            params['WillDeleteBackupFiles'].each do |i|
              willdeleteitem_tmp = WillDeleteItem.new
              willdeleteitem_tmp.deserialize(i)
              @WillDeleteBackupFiles << willdeleteitem_tmp
            end
          end
          @WillDeleteBinlogFileCount = params['WillDeleteBinlogFileCount']
          unless params['WillDeleteBinlogFiles'].nil?
            @WillDeleteBinlogFiles = []
            params['WillDeleteBinlogFiles'].each do |i|
              willdeleteitem_tmp = WillDeleteItem.new
              willdeleteitem_tmp.deserialize(i)
              @WillDeleteBinlogFiles << willdeleteitem_tmp
            end
          end
          @WillDeleteRedoLogFileCount = params['WillDeleteRedoLogFileCount']
          unless params['WillDeleteRedoLogFiles'].nil?
            @WillDeleteRedoLogFiles = []
            params['WillDeleteRedoLogFiles'].each do |i|
              willdeleteitem_tmp = WillDeleteItem.new
              willdeleteitem_tmp.deserialize(i)
              @WillDeleteRedoLogFiles << willdeleteitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CancelClusterServerlessScalePlan请求参数结构体
      class CancelClusterServerlessScalePlanRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param PlanId: 计划ID
        # @type PlanId: Integer

        attr_accessor :ClusterId, :PlanId

        def initialize(clusterid=nil, planid=nil)
          @ClusterId = clusterid
          @PlanId = planid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @PlanId = params['PlanId']
        end
      end

      # CancelClusterServerlessScalePlan返回参数结构体
      class CancelClusterServerlessScalePlanResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务id
        # @type TaskId: Integer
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

      # CancelTask请求参数结构体
      class CancelTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: Integer

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # CancelTask返回参数结构体
      class CancelTaskResponse < TencentCloud::Common::AbstractModel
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

      # 证书详情
      class CertDetail < TencentCloud::Common::AbstractModel
        # @param CertId: <p>证书ID</p>
        # @type CertId: String
        # @param Alias: <p>证书备注名</p>
        # @type Alias: String
        # @param Domain: <p>证书绑定的主域名</p>
        # @type Domain: String
        # @param Source: <p>证书来源</p>
        # @type Source: String
        # @param EndTime: <p>有效期结束（秒级时间戳）</p><p>单位：秒</p>
        # @type EndTime: Integer
        # @param RemainDays: <p>证书到期剩余天数</p>
        # @type RemainDays: Integer
        # @param CertStatus: <p>证书状态，1为已通过</p>
        # @type CertStatus: Integer

        attr_accessor :CertId, :Alias, :Domain, :Source, :EndTime, :RemainDays, :CertStatus

        def initialize(certid=nil, _alias=nil, domain=nil, source=nil, endtime=nil, remaindays=nil, certstatus=nil)
          @CertId = certid
          @Alias = _alias
          @Domain = domain
          @Source = source
          @EndTime = endtime
          @RemainDays = remaindays
          @CertStatus = certstatus
        end

        def deserialize(params)
          @CertId = params['CertId']
          @Alias = params['Alias']
          @Domain = params['Domain']
          @Source = params['Source']
          @EndTime = params['EndTime']
          @RemainDays = params['RemainDays']
          @CertStatus = params['CertStatus']
        end
      end

      # CheckCreateLibraDBInstance请求参数结构体
      class CheckCreateLibraDBInstanceRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String

        attr_accessor :ClusterId, :InstanceId

        def initialize(clusterid=nil, instanceid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
        end
      end

      # CheckCreateLibraDBInstance返回参数结构体
      class CheckCreateLibraDBInstanceResponse < TencentCloud::Common::AbstractModel
        # @param Status: 整体校验状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param CheckItem: 校验项
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckItem: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :CheckItem, :RequestId

        def initialize(status=nil, checkitem=nil, requestid=nil)
          @Status = status
          @CheckItem = checkitem
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          unless params['CheckItem'].nil?
            @CheckItem = []
            params['CheckItem'].each do |i|
              checkitem_tmp = CheckItem.new
              checkitem_tmp.deserialize(i)
              @CheckItem << checkitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 校验项
      class CheckItem < TencentCloud::Common::AbstractModel
        # @param Item: 校验项名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Item: String
        # @param Result: 该项的校验结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: String
        # @param CurrentValue: 校验不通过的详细说明和修改建议
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CurrentValue: String
        # @param ExpectedValue: 校验不通过的详细说明和修改建议
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpectedValue: String

        attr_accessor :Item, :Result, :CurrentValue, :ExpectedValue

        def initialize(item=nil, result=nil, currentvalue=nil, expectedvalue=nil)
          @Item = item
          @Result = result
          @CurrentValue = currentvalue
          @ExpectedValue = expectedvalue
        end

        def deserialize(params)
          @Item = params['Item']
          @Result = params['Result']
          @CurrentValue = params['CurrentValue']
          @ExpectedValue = params['ExpectedValue']
        end
      end

      # CheckTransferClusterZone请求参数结构体
      class CheckTransferClusterZoneRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 源集群Id
        # @type ClusterId: String
        # @param DstZone: 目标可用区
        # @type DstZone: String
        # @param ProxyZones: proxy迁移的目标可用区信息
        # @type ProxyZones: Array

        attr_accessor :ClusterId, :DstZone, :ProxyZones

        def initialize(clusterid=nil, dstzone=nil, proxyzones=nil)
          @ClusterId = clusterid
          @DstZone = dstzone
          @ProxyZones = proxyzones
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @DstZone = params['DstZone']
          unless params['ProxyZones'].nil?
            @ProxyZones = []
            params['ProxyZones'].each do |i|
              proxyzone_tmp = ProxyZone.new
              proxyzone_tmp.deserialize(i)
              @ProxyZones << proxyzone_tmp
            end
          end
        end
      end

      # CheckTransferClusterZone返回参数结构体
      class CheckTransferClusterZoneResponse < TencentCloud::Common::AbstractModel
        # @param CheckStatus: 是否check成功
        # @type CheckStatus: Boolean
        # @param CheckMsg: check失败的原因
        # @type CheckMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CheckStatus, :CheckMsg, :RequestId

        def initialize(checkstatus=nil, checkmsg=nil, requestid=nil)
          @CheckStatus = checkstatus
          @CheckMsg = checkmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @CheckStatus = params['CheckStatus']
          @CheckMsg = params['CheckMsg']
          @RequestId = params['RequestId']
        end
      end

      # CloseAuditService请求参数结构体
      class CloseAuditServiceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # CloseAuditService返回参数结构体
      class CloseAuditServiceResponse < TencentCloud::Common::AbstractModel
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

      # CloseClusterPasswordComplexity请求参数结构体
      class CloseClusterPasswordComplexityRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIds: 集群ID数组
        # @type ClusterIds: Array

        attr_accessor :ClusterIds

        def initialize(clusterids=nil)
          @ClusterIds = clusterids
        end

        def deserialize(params)
          @ClusterIds = params['ClusterIds']
        end
      end

      # CloseClusterPasswordComplexity返回参数结构体
      class CloseClusterPasswordComplexityResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # CloseProxyEndPoint请求参数结构体
      class CloseProxyEndPointRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ProxyGroupId: 数据库代理组ID
        # @type ProxyGroupId: String

        attr_accessor :ClusterId, :ProxyGroupId

        def initialize(clusterid=nil, proxygroupid=nil)
          @ClusterId = clusterid
          @ProxyGroupId = proxygroupid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ProxyGroupId = params['ProxyGroupId']
        end
      end

      # CloseProxyEndPoint返回参数结构体
      class CloseProxyEndPointResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步流程ID
        # @type FlowId: Integer
        # @param TaskId: 异步任务ID
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # CloseProxy请求参数结构体
      class CloseProxyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ProxyGroupId: 数据库代理组ID
        # @type ProxyGroupId: String
        # @param OnlyCloseRW: 是否只关闭读写分离，取值：是 "true","false"
        # @type OnlyCloseRW: Boolean

        attr_accessor :ClusterId, :ProxyGroupId, :OnlyCloseRW

        def initialize(clusterid=nil, proxygroupid=nil, onlycloserw=nil)
          @ClusterId = clusterid
          @ProxyGroupId = proxygroupid
          @OnlyCloseRW = onlycloserw
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ProxyGroupId = params['ProxyGroupId']
          @OnlyCloseRW = params['OnlyCloseRW']
        end
      end

      # CloseProxy返回参数结构体
      class CloseProxyResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步流程ID
        # @type FlowId: Integer
        # @param TaskId: 异步任务ID
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # CloseSSL请求参数结构体
      class CloseSSLRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String

        attr_accessor :ClusterId, :InstanceId

        def initialize(clusterid=nil, instanceid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
        end
      end

      # CloseSSL返回参数结构体
      class CloseSSLResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 流程ID
        # @type FlowId: Integer
        # @param TaskId: 任务id
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # CloseWan请求参数结构体
      class CloseWanRequest < TencentCloud::Common::AbstractModel
        # @param InstanceGrpId: 实例组id
        # @type InstanceGrpId: String
        # @param InstanceGroupId: 实例组id
        # @type InstanceGroupId: String
        # @param InstanceId: 实例id
        # @type InstanceId: String

        attr_accessor :InstanceGrpId, :InstanceGroupId, :InstanceId
        extend Gem::Deprecate
        deprecate :InstanceGrpId, :none, 2026, 12
        deprecate :InstanceGrpId=, :none, 2026, 12

        def initialize(instancegrpid=nil, instancegroupid=nil, instanceid=nil)
          @InstanceGrpId = instancegrpid
          @InstanceGroupId = instancegroupid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceGrpId = params['InstanceGrpId']
          @InstanceGroupId = params['InstanceGroupId']
          @InstanceId = params['InstanceId']
        end
      end

      # CloseWan返回参数结构体
      class CloseWanResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # 集群实例信息
      class ClusterInstanceDetail < TencentCloud::Common::AbstractModel
        # @param Uin: <p>用户Uin</p>
        # @type Uin: String
        # @param AppId: <p>用户AppId</p>
        # @type AppId: Integer
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ClusterName: <p>集群名称</p>
        # @type ClusterName: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param InstanceType: <p>引擎类型</p>
        # @type InstanceType: String
        # @param Status: <p>实例状态</p><p>枚举值：</p><ul><li>creating： 创建中</li><li>running： 运行中</li><li>isolating： 隔离中</li><li>isolated： 已隔离</li><li>activating： 恢复中</li><li>offlining： 下线中</li><li>offlined： 已下线</li></ul>
        # @type Status: String
        # @param InstanceStatus: <p>实例状态</p>
        # @type InstanceStatus: String
        # @param StatusDesc: <p>实例状态中文描述</p>
        # @type StatusDesc: String
        # @param InstanceStatusDesc: <p>实例状态描述</p>
        # @type InstanceStatusDesc: String
        # @param Cpu: <p>Cpu</p><p>单位：核</p>
        # @type Cpu: Integer
        # @param InstanceCpu: <p>cpu核数</p>
        # @type InstanceCpu: Integer
        # @param MinCpu: <p>serverless实例cpu下限</p><p>单位：核</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>serverless实例cpu上限</p><p>单位：核</p>
        # @type MaxCpu: Float
        # @param Memory: <p>内存</p><p>单位：GB</p>
        # @type Memory: Integer
        # @param InstanceMemory: <p>内存</p>
        # @type InstanceMemory: Integer
        # @param InstanceStorage: <p>硬盘</p>
        # @type InstanceStorage: Integer
        # @param InstanceRole: <p>实例角色</p>
        # @type InstanceRole: String
        # @param MaintainStartTime: <p>执行开始时间(距离0点的秒数)</p>
        # @type MaintainStartTime: Integer
        # @param MaintainDuration: <p>持续的时间(单位：秒)</p>
        # @type MaintainDuration: Integer
        # @param MaintainWeekDays: <p>可以执行的时间，枚举值：[&quot;Mon&quot;,&quot;Tue&quot;,&quot;Wed&quot;,&quot;Thu&quot;,&quot;Fri&quot;, &quot;Sat&quot;, &quot;Sun&quot;]</p>
        # @type MaintainWeekDays: Array
        # @param InstanceTasks: <p>实例任务信息</p>
        # @type InstanceTasks: Array
        # @param DeviceType: <p>实例机器类型</p><p>枚举值：</p><ul><li>common： 通用型</li><li>exclusive： 独享型</li></ul>
        # @type DeviceType: String
        # @param InstanceDeviceType: <p>实例机器类型</p><ol><li>common，通用型。</li><li>exclusive，独享型。</li></ol>
        # @type InstanceDeviceType: String
        # @param InstanceStorageType: <p>实例存储类型<br>说明：仅当要查询的资源为 LibraDB 时，此参数才会返回值。</p>
        # @type InstanceStorageType: String
        # @param DbMode: <p>数据库类型</p>
        # @type DbMode: String
        # @param NodeList: <p>节点列表<br>说明：仅当要查询的资源为 LibraDB 时，此参数才会返回值。</p>
        # @type NodeList: Array
        # @param ServerlessStatus: <p>serverless实例子状态</p>
        # @type ServerlessStatus: String
        # @param ServerlessQuotaInfo: <p>实例Serverless弹性配置信息</p>
        # @type ServerlessQuotaInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.InstanceServerlessQuotaInfo`
        # @param AIOptimizerStatus: <p>AI优化器状态</p>
        # @type AIOptimizerStatus: :class:`Tencentcloud::Cynosdb.v20190107.models.AIOptimizerStatus`
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: Integer
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param PhysicalZone: <p>实例所在的物理可用区</p>
        # @type PhysicalZone: String
        # @param DbType: <p>数据库类型</p>
        # @type DbType: String
        # @param DbVersion: <p>数据库版本</p>
        # @type DbVersion: String
        # @param Storage: <p>存储量</p><p>单位：GB</p>
        # @type Storage: Integer
        # @param StorageId: <p>预付费存储Id</p>
        # @type StorageId: String
        # @param StoragePayMode: <p>存储付费类型</p><p>枚举值：</p><ul><li>0： 后付费</li><li>1： 预付费</li></ul>
        # @type StoragePayMode: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param IsolateTime: <p>隔离时间</p>
        # @type IsolateTime: String
        # @param DestroyTime: <p>实例销毁时间</p>
        # @type DestroyTime: String
        # @param DestroyDeadlineText: <p>销毁期限</p>
        # @type DestroyDeadlineText: String
        # @param PeriodEndTime: <p>实例过期时间</p>
        # @type PeriodEndTime: String
        # @param VpcId: <p>VPC网络ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # @type SubnetId: String
        # @param Vip: <p>实例内网IP</p>
        # @type Vip: String
        # @param Vport: <p>实例内网端口</p>
        # @type Vport: Integer
        # @param NetType: <p>网络类型</p>
        # @type NetType: Integer
        # @param WanIP: <p>外网IP</p>
        # @type WanIP: String
        # @param WanPort: <p>外网端口</p>
        # @type WanPort: Integer
        # @param WanStatus: <p>外网开启状态</p>
        # @type WanStatus: String
        # @param WanDomain: <p>实例外网域名</p>
        # @type WanDomain: String
        # @param InstanceNetInfo: <p>实例的网络信息</p>
        # @type InstanceNetInfo: Array
        # @param PayMode: <p>付费模式</p><p>枚举值：</p><ul><li>0： 后付费</li><li>1： 预付费</li></ul>
        # @type PayMode: Integer
        # @param ProcessingTask: <p>正在处理的任务</p>
        # @type ProcessingTask: String
        # @param RenewFlag: <p>续费标志</p>
        # @type RenewFlag: Integer
        # @param Tasks: <p>任务</p>
        # @type Tasks: Array
        # @param IsFreeze: <p>是否冻结</p>
        # @type IsFreeze: String
        # @param ResourceTags: <p>资源标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceTags: Array
        # @param InstanceAbility: <p>当前实例支持的能力</p>
        # @type InstanceAbility: :class:`Tencentcloud::Cynosdb.v20190107.models.InstanceAbility`
        # @param GdnId: <p>全球数据库唯一标识</p>
        # @type GdnId: String

        attr_accessor :Uin, :AppId, :ClusterId, :ClusterName, :InstanceId, :InstanceName, :InstanceType, :Status, :InstanceStatus, :StatusDesc, :InstanceStatusDesc, :Cpu, :InstanceCpu, :MinCpu, :MaxCpu, :Memory, :InstanceMemory, :InstanceStorage, :InstanceRole, :MaintainStartTime, :MaintainDuration, :MaintainWeekDays, :InstanceTasks, :DeviceType, :InstanceDeviceType, :InstanceStorageType, :DbMode, :NodeList, :ServerlessStatus, :ServerlessQuotaInfo, :AIOptimizerStatus, :ProjectId, :Region, :Zone, :PhysicalZone, :DbType, :DbVersion, :Storage, :StorageId, :StoragePayMode, :CreateTime, :UpdateTime, :IsolateTime, :DestroyTime, :DestroyDeadlineText, :PeriodEndTime, :VpcId, :SubnetId, :Vip, :Vport, :NetType, :WanIP, :WanPort, :WanStatus, :WanDomain, :InstanceNetInfo, :PayMode, :ProcessingTask, :RenewFlag, :Tasks, :IsFreeze, :ResourceTags, :InstanceAbility, :GdnId
        extend Gem::Deprecate
        deprecate :InstanceStatus, :none, 2026, 12
        deprecate :InstanceStatus=, :none, 2026, 12
        deprecate :InstanceStatusDesc, :none, 2026, 12
        deprecate :InstanceStatusDesc=, :none, 2026, 12
        deprecate :InstanceCpu, :none, 2026, 12
        deprecate :InstanceCpu=, :none, 2026, 12
        deprecate :InstanceMemory, :none, 2026, 12
        deprecate :InstanceMemory=, :none, 2026, 12
        deprecate :InstanceDeviceType, :none, 2026, 12
        deprecate :InstanceDeviceType=, :none, 2026, 12

        def initialize(uin=nil, appid=nil, clusterid=nil, clustername=nil, instanceid=nil, instancename=nil, instancetype=nil, status=nil, instancestatus=nil, statusdesc=nil, instancestatusdesc=nil, cpu=nil, instancecpu=nil, mincpu=nil, maxcpu=nil, memory=nil, instancememory=nil, instancestorage=nil, instancerole=nil, maintainstarttime=nil, maintainduration=nil, maintainweekdays=nil, instancetasks=nil, devicetype=nil, instancedevicetype=nil, instancestoragetype=nil, dbmode=nil, nodelist=nil, serverlessstatus=nil, serverlessquotainfo=nil, aioptimizerstatus=nil, projectid=nil, region=nil, zone=nil, physicalzone=nil, dbtype=nil, dbversion=nil, storage=nil, storageid=nil, storagepaymode=nil, createtime=nil, updatetime=nil, isolatetime=nil, destroytime=nil, destroydeadlinetext=nil, periodendtime=nil, vpcid=nil, subnetid=nil, vip=nil, vport=nil, nettype=nil, wanip=nil, wanport=nil, wanstatus=nil, wandomain=nil, instancenetinfo=nil, paymode=nil, processingtask=nil, renewflag=nil, tasks=nil, isfreeze=nil, resourcetags=nil, instanceability=nil, gdnid=nil)
          @Uin = uin
          @AppId = appid
          @ClusterId = clusterid
          @ClusterName = clustername
          @InstanceId = instanceid
          @InstanceName = instancename
          @InstanceType = instancetype
          @Status = status
          @InstanceStatus = instancestatus
          @StatusDesc = statusdesc
          @InstanceStatusDesc = instancestatusdesc
          @Cpu = cpu
          @InstanceCpu = instancecpu
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @Memory = memory
          @InstanceMemory = instancememory
          @InstanceStorage = instancestorage
          @InstanceRole = instancerole
          @MaintainStartTime = maintainstarttime
          @MaintainDuration = maintainduration
          @MaintainWeekDays = maintainweekdays
          @InstanceTasks = instancetasks
          @DeviceType = devicetype
          @InstanceDeviceType = instancedevicetype
          @InstanceStorageType = instancestoragetype
          @DbMode = dbmode
          @NodeList = nodelist
          @ServerlessStatus = serverlessstatus
          @ServerlessQuotaInfo = serverlessquotainfo
          @AIOptimizerStatus = aioptimizerstatus
          @ProjectId = projectid
          @Region = region
          @Zone = zone
          @PhysicalZone = physicalzone
          @DbType = dbtype
          @DbVersion = dbversion
          @Storage = storage
          @StorageId = storageid
          @StoragePayMode = storagepaymode
          @CreateTime = createtime
          @UpdateTime = updatetime
          @IsolateTime = isolatetime
          @DestroyTime = destroytime
          @DestroyDeadlineText = destroydeadlinetext
          @PeriodEndTime = periodendtime
          @VpcId = vpcid
          @SubnetId = subnetid
          @Vip = vip
          @Vport = vport
          @NetType = nettype
          @WanIP = wanip
          @WanPort = wanport
          @WanStatus = wanstatus
          @WanDomain = wandomain
          @InstanceNetInfo = instancenetinfo
          @PayMode = paymode
          @ProcessingTask = processingtask
          @RenewFlag = renewflag
          @Tasks = tasks
          @IsFreeze = isfreeze
          @ResourceTags = resourcetags
          @InstanceAbility = instanceability
          @GdnId = gdnid
        end

        def deserialize(params)
          @Uin = params['Uin']
          @AppId = params['AppId']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @InstanceType = params['InstanceType']
          @Status = params['Status']
          @InstanceStatus = params['InstanceStatus']
          @StatusDesc = params['StatusDesc']
          @InstanceStatusDesc = params['InstanceStatusDesc']
          @Cpu = params['Cpu']
          @InstanceCpu = params['InstanceCpu']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @Memory = params['Memory']
          @InstanceMemory = params['InstanceMemory']
          @InstanceStorage = params['InstanceStorage']
          @InstanceRole = params['InstanceRole']
          @MaintainStartTime = params['MaintainStartTime']
          @MaintainDuration = params['MaintainDuration']
          @MaintainWeekDays = params['MaintainWeekDays']
          unless params['InstanceTasks'].nil?
            @InstanceTasks = []
            params['InstanceTasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @InstanceTasks << objecttask_tmp
            end
          end
          @DeviceType = params['DeviceType']
          @InstanceDeviceType = params['InstanceDeviceType']
          @InstanceStorageType = params['InstanceStorageType']
          @DbMode = params['DbMode']
          @NodeList = params['NodeList']
          @ServerlessStatus = params['ServerlessStatus']
          unless params['ServerlessQuotaInfo'].nil?
            @ServerlessQuotaInfo = InstanceServerlessQuotaInfo.new
            @ServerlessQuotaInfo.deserialize(params['ServerlessQuotaInfo'])
          end
          unless params['AIOptimizerStatus'].nil?
            @AIOptimizerStatus = AIOptimizerStatus.new
            @AIOptimizerStatus.deserialize(params['AIOptimizerStatus'])
          end
          @ProjectId = params['ProjectId']
          @Region = params['Region']
          @Zone = params['Zone']
          @PhysicalZone = params['PhysicalZone']
          @DbType = params['DbType']
          @DbVersion = params['DbVersion']
          @Storage = params['Storage']
          @StorageId = params['StorageId']
          @StoragePayMode = params['StoragePayMode']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @IsolateTime = params['IsolateTime']
          @DestroyTime = params['DestroyTime']
          @DestroyDeadlineText = params['DestroyDeadlineText']
          @PeriodEndTime = params['PeriodEndTime']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @NetType = params['NetType']
          @WanIP = params['WanIP']
          @WanPort = params['WanPort']
          @WanStatus = params['WanStatus']
          @WanDomain = params['WanDomain']
          unless params['InstanceNetInfo'].nil?
            @InstanceNetInfo = []
            params['InstanceNetInfo'].each do |i|
              instancenetinfo_tmp = InstanceNetInfo.new
              instancenetinfo_tmp.deserialize(i)
              @InstanceNetInfo << instancenetinfo_tmp
            end
          end
          @PayMode = params['PayMode']
          @ProcessingTask = params['ProcessingTask']
          @RenewFlag = params['RenewFlag']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
          @IsFreeze = params['IsFreeze']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ResourceTags << tag_tmp
            end
          end
          unless params['InstanceAbility'].nil?
            @InstanceAbility = InstanceAbility.new
            @InstanceAbility.deserialize(params['InstanceAbility'])
          end
          @GdnId = params['GdnId']
        end
      end

      # 参数修改记录
      class ClusterParamModifyLog < TencentCloud::Common::AbstractModel
        # @param ParamName: 参数名称
        # @type ParamName: String
        # @param CurrentValue: 当前值
        # @type CurrentValue: String
        # @param UpdateValue: 修改后的值
        # @type UpdateValue: String
        # @param Status: 修改状态
        # @type Status: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String

        attr_accessor :ParamName, :CurrentValue, :UpdateValue, :Status, :CreateTime, :UpdateTime, :ClusterId, :InstanceId

        def initialize(paramname=nil, currentvalue=nil, updatevalue=nil, status=nil, createtime=nil, updatetime=nil, clusterid=nil, instanceid=nil)
          @ParamName = paramname
          @CurrentValue = currentvalue
          @UpdateValue = updatevalue
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
          @ClusterId = clusterid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @CurrentValue = params['CurrentValue']
          @UpdateValue = params['UpdateValue']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
        end
      end

      # 集群周期弹性策略
      class ClusterPeriodScalePolicy < TencentCloud::Common::AbstractModel
        # @param PolicyId: <p>策略ID</p>
        # @type PolicyId: String
        # @param InstanceType: <p>实例类型。rw-读写类型，ro-只读类型。</p>
        # @type InstanceType: String
        # @param MinCpu: <p>弹性下限, 后续废弃, 请使用MinCcu</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>弹性上限,后续废弃，请使用MaxCcu</p>
        # @type MaxCpu: Float
        # @param ScaleStartTime: <p>弹性开始时间</p>
        # @type ScaleStartTime: String
        # @param ScaleEndTime: <p>弹性结束时间</p>
        # @type ScaleEndTime: String
        # @param PolicyStartTime: <p>策略有效起始日期时间</p>
        # @type PolicyStartTime: String
        # @param PolicyEndTime: <p>策略有效截止日期时间</p>
        # @type PolicyEndTime: String
        # @param PeriodType: <p>周期类型。day-天， week-星期，month-月</p>
        # @type PeriodType: String
        # @param PeriodConfig: <p>在周期内的时间配置。对于week，表示星期几；对于month，表示几号。对于day，此参数不生效。</p>
        # @type PeriodConfig: Array
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Status: <p>策略状态。normal-正常，expired-过期, deleted-删除</p>
        # @type Status: String

        attr_accessor :PolicyId, :InstanceType, :MinCpu, :MaxCpu, :ScaleStartTime, :ScaleEndTime, :PolicyStartTime, :PolicyEndTime, :PeriodType, :PeriodConfig, :CreateTime, :UpdateTime, :Status

        def initialize(policyid=nil, instancetype=nil, mincpu=nil, maxcpu=nil, scalestarttime=nil, scaleendtime=nil, policystarttime=nil, policyendtime=nil, periodtype=nil, periodconfig=nil, createtime=nil, updatetime=nil, status=nil)
          @PolicyId = policyid
          @InstanceType = instancetype
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @ScaleStartTime = scalestarttime
          @ScaleEndTime = scaleendtime
          @PolicyStartTime = policystarttime
          @PolicyEndTime = policyendtime
          @PeriodType = periodtype
          @PeriodConfig = periodconfig
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
        end

        def deserialize(params)
          @PolicyId = params['PolicyId']
          @InstanceType = params['InstanceType']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @ScaleStartTime = params['ScaleStartTime']
          @ScaleEndTime = params['ScaleEndTime']
          @PolicyStartTime = params['PolicyStartTime']
          @PolicyEndTime = params['PolicyEndTime']
          @PeriodType = params['PeriodType']
          @PeriodConfig = params['PeriodConfig']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
        end
      end

      # 集群只读开关列表
      class ClusterReadOnlyValue < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ReadOnlyValue: 只读开关值
        # @type ReadOnlyValue: String

        attr_accessor :ClusterId, :ReadOnlyValue

        def initialize(clusterid=nil, readonlyvalue=nil)
          @ClusterId = clusterid
          @ReadOnlyValue = readonlyvalue
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ReadOnlyValue = params['ReadOnlyValue']
        end
      end

      # 集群serverless弹性配置
      class ClusterServerlessQuotaConfig < TencentCloud::Common::AbstractModel
        # @param InstanceType: <p>实例类型</p><p>枚举值：</p><ul><li>rw： 读写</li><li>ro： 只读</li></ul>
        # @type InstanceType: String
        # @param MaxCcu: <p>实例Serverless弹性CCU上限</p>
        # @type MaxCcu: Float
        # @param Status: <p>实例Serverless弹性状态</p><p>枚举值：</p><ul><li>opening： 开启中</li><li>opened： 已开启</li><li>closing： 关闭中</li><li>closed： 已关闭</li></ul>
        # @type Status: String

        attr_accessor :InstanceType, :MaxCcu, :Status

        def initialize(instancetype=nil, maxccu=nil, status=nil)
          @InstanceType = instancetype
          @MaxCcu = maxccu
          @Status = status
        end

        def deserialize(params)
          @InstanceType = params['InstanceType']
          @MaxCcu = params['MaxCcu']
          @Status = params['Status']
        end
      end

      # 集群Serveless弹性计划
      class ClusterServerlessScalePlan < TencentCloud::Common::AbstractModel
        # @param PlanId: <p>计划ID</p>
        # @type PlanId: Integer
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ObjectInstance: <p>实例对象。具体是实例id或者类型。比如ro-即集群下的所有只读实例。</p>
        # @type ObjectInstance: String
        # @param PolicyId: <p>策略ID</p>
        # @type PolicyId: String
        # @param PolicyType: <p>策略类型</p>
        # @type PolicyType: String
        # @param SourceMinCpu: <p>原规格下限</p>
        # @type SourceMinCpu: Float
        # @param SourceMaxCpu: <p>原规格上限</p>
        # @type SourceMaxCpu: Float
        # @param TargetMinCpu: <p>原规格下限</p>
        # @type TargetMinCpu: Float
        # @param TargetMaxCpu: <p>原规格上限</p>
        # @type TargetMaxCpu: Float
        # @param Status: <p>计划状态</p>
        # @type Status: String
        # @param ScaleTaskId: <p>弹性任务ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScaleTaskId: Integer
        # @param FailReason: <p>失败原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailReason: String
        # @param ExpectedStartTime: <p>计划预期开始执行时间</p>
        # @type ExpectedStartTime: String
        # @param ExpectedEndTime: <p>计划预期结束时间</p>
        # @type ExpectedEndTime: String
        # @param ResetTaskId: <p>恢复自动弹性任务</p>
        # @type ResetTaskId: Integer
        # @param ResetType: <p>恢复自动弹性任务执行方式</p>
        # @type ResetType: String
        # @param ResetTime: <p>恢复自动弹性任务执行时间</p>
        # @type ResetTime: String

        attr_accessor :PlanId, :ClusterId, :ObjectInstance, :PolicyId, :PolicyType, :SourceMinCpu, :SourceMaxCpu, :TargetMinCpu, :TargetMaxCpu, :Status, :ScaleTaskId, :FailReason, :ExpectedStartTime, :ExpectedEndTime, :ResetTaskId, :ResetType, :ResetTime

        def initialize(planid=nil, clusterid=nil, objectinstance=nil, policyid=nil, policytype=nil, sourcemincpu=nil, sourcemaxcpu=nil, targetmincpu=nil, targetmaxcpu=nil, status=nil, scaletaskid=nil, failreason=nil, expectedstarttime=nil, expectedendtime=nil, resettaskid=nil, resettype=nil, resettime=nil)
          @PlanId = planid
          @ClusterId = clusterid
          @ObjectInstance = objectinstance
          @PolicyId = policyid
          @PolicyType = policytype
          @SourceMinCpu = sourcemincpu
          @SourceMaxCpu = sourcemaxcpu
          @TargetMinCpu = targetmincpu
          @TargetMaxCpu = targetmaxcpu
          @Status = status
          @ScaleTaskId = scaletaskid
          @FailReason = failreason
          @ExpectedStartTime = expectedstarttime
          @ExpectedEndTime = expectedendtime
          @ResetTaskId = resettaskid
          @ResetType = resettype
          @ResetTime = resettime
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          @ClusterId = params['ClusterId']
          @ObjectInstance = params['ObjectInstance']
          @PolicyId = params['PolicyId']
          @PolicyType = params['PolicyType']
          @SourceMinCpu = params['SourceMinCpu']
          @SourceMaxCpu = params['SourceMaxCpu']
          @TargetMinCpu = params['TargetMinCpu']
          @TargetMaxCpu = params['TargetMaxCpu']
          @Status = params['Status']
          @ScaleTaskId = params['ScaleTaskId']
          @FailReason = params['FailReason']
          @ExpectedStartTime = params['ExpectedStartTime']
          @ExpectedEndTime = params['ExpectedEndTime']
          @ResetTaskId = params['ResetTaskId']
          @ResetType = params['ResetType']
          @ResetTime = params['ResetTime']
        end
      end

      # 集群从可用区信息
      class ClusterSlaveData < TencentCloud::Common::AbstractModel
        # @param OldMasterZone: <p>旧主可用区</p>
        # @type OldMasterZone: String
        # @param OldSlaveZone: <p>旧从可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OldSlaveZone: Array
        # @param NewMasterZone: <p>新主可用区</p>
        # @type NewMasterZone: String
        # @param NewSlaveZone: <p>新从可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NewSlaveZone: Array
        # @param NewSlaveZoneAttr: <p>新从可用区属性</p>
        # @type NewSlaveZoneAttr: Array
        # @param OldSlaveZoneAttr: <p>旧可用区属性</p>
        # @type OldSlaveZoneAttr: Array

        attr_accessor :OldMasterZone, :OldSlaveZone, :NewMasterZone, :NewSlaveZone, :NewSlaveZoneAttr, :OldSlaveZoneAttr

        def initialize(oldmasterzone=nil, oldslavezone=nil, newmasterzone=nil, newslavezone=nil, newslavezoneattr=nil, oldslavezoneattr=nil)
          @OldMasterZone = oldmasterzone
          @OldSlaveZone = oldslavezone
          @NewMasterZone = newmasterzone
          @NewSlaveZone = newslavezone
          @NewSlaveZoneAttr = newslavezoneattr
          @OldSlaveZoneAttr = oldslavezoneattr
        end

        def deserialize(params)
          @OldMasterZone = params['OldMasterZone']
          @OldSlaveZone = params['OldSlaveZone']
          @NewMasterZone = params['NewMasterZone']
          @NewSlaveZone = params['NewSlaveZone']
          unless params['NewSlaveZoneAttr'].nil?
            @NewSlaveZoneAttr = []
            params['NewSlaveZoneAttr'].each do |i|
              slavezoneattritem_tmp = SlaveZoneAttrItem.new
              slavezoneattritem_tmp.deserialize(i)
              @NewSlaveZoneAttr << slavezoneattritem_tmp
            end
          end
          unless params['OldSlaveZoneAttr'].nil?
            @OldSlaveZoneAttr = []
            params['OldSlaveZoneAttr'].each do |i|
              slavezoneattritem_tmp = SlaveZoneAttrItem.new
              slavezoneattritem_tmp.deserialize(i)
              @OldSlaveZoneAttr << slavezoneattritem_tmp
            end
          end
        end
      end

      # 集群任务ID
      class ClusterTaskId < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param TaskId: 任务ID
        # @type TaskId: String

        attr_accessor :ClusterId, :TaskId

        def initialize(clusterid=nil, taskid=nil)
          @ClusterId = clusterid
          @TaskId = taskid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @TaskId = params['TaskId']
        end
      end

      # CopyBackupToVault请求参数结构体
      class CopyBackupToVaultRequest < TencentCloud::Common::AbstractModel
        # @param VaultId: <p>目标保险箱ID，备份文件将复制到此保险箱</p>
        # @type VaultId: String
        # @param BackupIds: <p>备份文件ID列表，支持批量复制多个备份文件</p>
        # @type BackupIds: Array

        attr_accessor :VaultId, :BackupIds

        def initialize(vaultid=nil, backupids=nil)
          @VaultId = vaultid
          @BackupIds = backupids
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @BackupIds = params['BackupIds']
        end
      end

      # CopyBackupToVault返回参数结构体
      class CopyBackupToVaultResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: Integer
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

      # CopyClusterPasswordComplexity请求参数结构体
      class CopyClusterPasswordComplexityRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIds: 复制集群ID数组，例如["cynosdbmysql-bzxxrmtq","cynosdbmysql-qwer"]
        # @type ClusterIds: Array
        # @param SourceClusterId: 集群id，例如"cynosdbmysql-bzxxrmtq"
        # @type SourceClusterId: String

        attr_accessor :ClusterIds, :SourceClusterId

        def initialize(clusterids=nil, sourceclusterid=nil)
          @ClusterIds = clusterids
          @SourceClusterId = sourceclusterid
        end

        def deserialize(params)
          @ClusterIds = params['ClusterIds']
          @SourceClusterId = params['SourceClusterId']
        end
      end

      # CopyClusterPasswordComplexity返回参数结构体
      class CopyClusterPasswordComplexityResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAccounts请求参数结构体
      class CreateAccountsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String
        # @param Accounts: <p>新账户列表</p>
        # @type Accounts: Array

        attr_accessor :ClusterId, :Accounts

        def initialize(clusterid=nil, accounts=nil)
          @ClusterId = clusterid
          @Accounts = accounts
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Accounts'].nil?
            @Accounts = []
            params['Accounts'].each do |i|
              newaccount_tmp = NewAccount.new
              newaccount_tmp.deserialize(i)
              @Accounts << newaccount_tmp
            end
          end
        end
      end

      # CreateAccounts返回参数结构体
      class CreateAccountsResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: Integer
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

      # CreateAuditLogFile请求参数结构体
      class CreateAuditLogFileRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param StartTime: 开始时间，格式为："2017-07-12 10:29:20"。
        # @type StartTime: String
        # @param EndTime: 结束时间，格式为："2017-07-12 10:29:20"。
        # @type EndTime: String
        # @param Order: 排序方式。支持值包括："ASC" - 升序，"DESC" - 降序。
        # @type Order: String
        # @param OrderBy: 排序字段。支持值包括：
        # "timestamp" - 时间戳；
        # "affectRows" - 影响行数；
        # "execTime" - 执行时间。
        # @type OrderBy: String
        # @param Filter: 已废弃。
        # @type Filter: :class:`Tencentcloud::Cynosdb.v20190107.models.AuditLogFilter`
        # @param LogFilter: 审计日志过滤条件
        # @type LogFilter: Array
        # @param ColumnFilter: 审计日志列
        # @type ColumnFilter: Array

        attr_accessor :InstanceId, :StartTime, :EndTime, :Order, :OrderBy, :Filter, :LogFilter, :ColumnFilter
        extend Gem::Deprecate
        deprecate :Filter, :none, 2026, 12
        deprecate :Filter=, :none, 2026, 12

        def initialize(instanceid=nil, starttime=nil, endtime=nil, order=nil, orderby=nil, filter=nil, logfilter=nil, columnfilter=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @OrderBy = orderby
          @Filter = filter
          @LogFilter = logfilter
          @ColumnFilter = columnfilter
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @OrderBy = params['OrderBy']
          unless params['Filter'].nil?
            @Filter = AuditLogFilter.new
            @Filter.deserialize(params['Filter'])
          end
          unless params['LogFilter'].nil?
            @LogFilter = []
            params['LogFilter'].each do |i|
              instanceauditlogfilter_tmp = InstanceAuditLogFilter.new
              instanceauditlogfilter_tmp.deserialize(i)
              @LogFilter << instanceauditlogfilter_tmp
            end
          end
          @ColumnFilter = params['ColumnFilter']
        end
      end

      # CreateAuditLogFile返回参数结构体
      class CreateAuditLogFileResponse < TencentCloud::Common::AbstractModel
        # @param FileName: 审计日志文件名称。
        # @type FileName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FileName, :RequestId

        def initialize(filename=nil, requestid=nil)
          @FileName = filename
          @RequestId = requestid
        end

        def deserialize(params)
          @FileName = params['FileName']
          @RequestId = params['RequestId']
        end
      end

      # CreateAuditRuleTemplate请求参数结构体
      class CreateAuditRuleTemplateRequest < TencentCloud::Common::AbstractModel
        # @param RuleFilters: 审计规则。
        # @type RuleFilters: Array
        # @param RuleTemplateName: 规则模板名称。
        # @type RuleTemplateName: String
        # @param Description: 规则模板描述。
        # @type Description: String
        # @param AlarmLevel: 告警等级。1-低风险，2-中风险，3-高风险
        # @type AlarmLevel: Integer
        # @param AlarmPolicy: 告警策略。0-不告警，1-告警。
        # @type AlarmPolicy: Integer

        attr_accessor :RuleFilters, :RuleTemplateName, :Description, :AlarmLevel, :AlarmPolicy

        def initialize(rulefilters=nil, ruletemplatename=nil, description=nil, alarmlevel=nil, alarmpolicy=nil)
          @RuleFilters = rulefilters
          @RuleTemplateName = ruletemplatename
          @Description = description
          @AlarmLevel = alarmlevel
          @AlarmPolicy = alarmpolicy
        end

        def deserialize(params)
          unless params['RuleFilters'].nil?
            @RuleFilters = []
            params['RuleFilters'].each do |i|
              rulefilters_tmp = RuleFilters.new
              rulefilters_tmp.deserialize(i)
              @RuleFilters << rulefilters_tmp
            end
          end
          @RuleTemplateName = params['RuleTemplateName']
          @Description = params['Description']
          @AlarmLevel = params['AlarmLevel']
          @AlarmPolicy = params['AlarmPolicy']
        end
      end

      # CreateAuditRuleTemplate返回参数结构体
      class CreateAuditRuleTemplateResponse < TencentCloud::Common::AbstractModel
        # @param RuleTemplateId: 生成的规则模板ID。
        # @type RuleTemplateId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleTemplateId, :RequestId

        def initialize(ruletemplateid=nil, requestid=nil)
          @RuleTemplateId = ruletemplateid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleTemplateId = params['RuleTemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateBackup请求参数结构体
      class CreateBackupRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param BackupType: 备份类型, 可选值：logic，逻辑备份；snapshot，物理备份
        # @type BackupType: String
        # @param BackupDatabases: 备份的库, 只在 BackupType 为 logic 时有效
        # @type BackupDatabases: Array
        # @param BackupTables: 备份的表, 只在 BackupType 为 logic 时有效
        # @type BackupTables: Array
        # @param BackupName: 备注名
        # @type BackupName: String
        # @param Vaults: 	投递到保险箱的信息
        # @type Vaults: Array

        attr_accessor :ClusterId, :BackupType, :BackupDatabases, :BackupTables, :BackupName, :Vaults

        def initialize(clusterid=nil, backuptype=nil, backupdatabases=nil, backuptables=nil, backupname=nil, vaults=nil)
          @ClusterId = clusterid
          @BackupType = backuptype
          @BackupDatabases = backupdatabases
          @BackupTables = backuptables
          @BackupName = backupname
          @Vaults = vaults
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @BackupType = params['BackupType']
          @BackupDatabases = params['BackupDatabases']
          unless params['BackupTables'].nil?
            @BackupTables = []
            params['BackupTables'].each do |i|
              databasetables_tmp = DatabaseTables.new
              databasetables_tmp.deserialize(i)
              @BackupTables << databasetables_tmp
            end
          end
          @BackupName = params['BackupName']
          unless params['Vaults'].nil?
            @Vaults = []
            params['Vaults'].each do |i|
              createbackupvaultitem_tmp = CreateBackupVaultItem.new
              createbackupvaultitem_tmp.deserialize(i)
              @Vaults << createbackupvaultitem_tmp
            end
          end
        end
      end

      # CreateBackup返回参数结构体
      class CreateBackupResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步任务流ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # 保险箱信息
      class CreateBackupVaultItem < TencentCloud::Common::AbstractModel
        # @param VaultId: 保险箱id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VaultId: String
        # @param VaultRegion: 保险箱地域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VaultRegion: String

        attr_accessor :VaultId, :VaultRegion

        def initialize(vaultid=nil, vaultregion=nil)
          @VaultId = vaultid
          @VaultRegion = vaultregion
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @VaultRegion = params['VaultRegion']
        end
      end

      # CreateCLSDelivery请求参数结构体
      class CreateCLSDeliveryRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param CLSInfoList: 日志投递配置
        # @type CLSInfoList: Array
        # @param LogType: 日志类型
        # @type LogType: String
        # @param IsInMaintainPeriod: 是否维护时间运行
        # @type IsInMaintainPeriod: String

        attr_accessor :InstanceId, :CLSInfoList, :LogType, :IsInMaintainPeriod

        def initialize(instanceid=nil, clsinfolist=nil, logtype=nil, isinmaintainperiod=nil)
          @InstanceId = instanceid
          @CLSInfoList = clsinfolist
          @LogType = logtype
          @IsInMaintainPeriod = isinmaintainperiod
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['CLSInfoList'].nil?
            @CLSInfoList = []
            params['CLSInfoList'].each do |i|
              clsinfo_tmp = CLSInfo.new
              clsinfo_tmp.deserialize(i)
              @CLSInfoList << clsinfo_tmp
            end
          end
          @LogType = params['LogType']
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
        end
      end

      # CreateCLSDelivery返回参数结构体
      class CreateCLSDeliveryResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步任务id
        # @type TaskId: Integer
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

      # CreateClusterDatabase请求参数结构体
      class CreateClusterDatabaseRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param DbName: 数据库名
        # @type DbName: String
        # @param CharacterSet: 字符集类型
        # @type CharacterSet: String
        # @param CollateRule: 排序规则
        # @type CollateRule: String
        # @param UserHostPrivileges: 授权用户主机权限
        # @type UserHostPrivileges: Array
        # @param Description: 备注
        # @type Description: String

        attr_accessor :ClusterId, :DbName, :CharacterSet, :CollateRule, :UserHostPrivileges, :Description

        def initialize(clusterid=nil, dbname=nil, characterset=nil, collaterule=nil, userhostprivileges=nil, description=nil)
          @ClusterId = clusterid
          @DbName = dbname
          @CharacterSet = characterset
          @CollateRule = collaterule
          @UserHostPrivileges = userhostprivileges
          @Description = description
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @DbName = params['DbName']
          @CharacterSet = params['CharacterSet']
          @CollateRule = params['CollateRule']
          unless params['UserHostPrivileges'].nil?
            @UserHostPrivileges = []
            params['UserHostPrivileges'].each do |i|
              userhostprivilege_tmp = UserHostPrivilege.new
              userhostprivilege_tmp.deserialize(i)
              @UserHostPrivileges << userhostprivilege_tmp
            end
          end
          @Description = params['Description']
        end
      end

      # CreateClusterDatabase返回参数结构体
      class CreateClusterDatabaseResponse < TencentCloud::Common::AbstractModel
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

      # CreateClusterPeriodScalePolicy请求参数结构体
      class CreateClusterPeriodScalePolicyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceType: <p>实例类型。rw读写，ro-只读</p>
        # @type InstanceType: String
        # @param ScaleStartTime: <p>当天开始弹性时间。格式是小时:分钟</p>
        # @type ScaleStartTime: String
        # @param ScaleEndTime: <p>当天结束弹性时间。格式是小时:分钟</p>
        # @type ScaleEndTime: String
        # @param PolicyStartTime: <p>策略生效的起始日期时间</p>
        # @type PolicyStartTime: String
        # @param PolicyEndTime: <p>策略生效的截止日期时间</p>
        # @type PolicyEndTime: String
        # @param PeriodType: <p>周期类型。day-天，week-周，month-月。</p>
        # @type PeriodType: String
        # @param MinCpu: <p>弹性规格下限</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>弹性规格上限</p>
        # @type MaxCpu: Float
        # @param PeriodConfig: <p>周期内的时间列表。针对PeriodType=week， 表示星期几，比如[1,3]表示星期一、星期三。同理，对于PeriodType=month，[1,3,10]表示每月的1、3、10号。PeriodType=day则该字段无效。</p>
        # @type PeriodConfig: Array

        attr_accessor :ClusterId, :InstanceType, :ScaleStartTime, :ScaleEndTime, :PolicyStartTime, :PolicyEndTime, :PeriodType, :MinCpu, :MaxCpu, :PeriodConfig

        def initialize(clusterid=nil, instancetype=nil, scalestarttime=nil, scaleendtime=nil, policystarttime=nil, policyendtime=nil, periodtype=nil, mincpu=nil, maxcpu=nil, periodconfig=nil)
          @ClusterId = clusterid
          @InstanceType = instancetype
          @ScaleStartTime = scalestarttime
          @ScaleEndTime = scaleendtime
          @PolicyStartTime = policystarttime
          @PolicyEndTime = policyendtime
          @PeriodType = periodtype
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @PeriodConfig = periodconfig
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceType = params['InstanceType']
          @ScaleStartTime = params['ScaleStartTime']
          @ScaleEndTime = params['ScaleEndTime']
          @PolicyStartTime = params['PolicyStartTime']
          @PolicyEndTime = params['PolicyEndTime']
          @PeriodType = params['PeriodType']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @PeriodConfig = params['PeriodConfig']
        end
      end

      # CreateClusterPeriodScalePolicy返回参数结构体
      class CreateClusterPeriodScalePolicyResponse < TencentCloud::Common::AbstractModel
        # @param PolicyId: <p>策略ID</p>
        # @type PolicyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PolicyId, :RequestId

        def initialize(policyid=nil, requestid=nil)
          @PolicyId = policyid
          @RequestId = requestid
        end

        def deserialize(params)
          @PolicyId = params['PolicyId']
          @RequestId = params['RequestId']
        end
      end

      # 创建集群任务信息
      class CreateClustersData < TencentCloud::Common::AbstractModel
        # @param Cpu: 实例CPU
        # @type Cpu: Integer
        # @param Memory: 实例内存
        # @type Memory: Integer
        # @param StorageLimit: 集群存储上限
        # @type StorageLimit: Integer

        attr_accessor :Cpu, :Memory, :StorageLimit

        def initialize(cpu=nil, memory=nil, storagelimit=nil)
          @Cpu = cpu
          @Memory = memory
          @StorageLimit = storagelimit
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @StorageLimit = params['StorageLimit']
        end
      end

      # CreateClusters请求参数结构体
      class CreateClustersRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param VpcId: <p>所属VPC网络ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>所属子网ID</p>
        # @type SubnetId: String
        # @param DbType: <p>数据库类型</p><p>枚举值：</p><ul><li>MYSQL： MYSQL</li></ul>
        # @type DbType: String
        # @param DbVersion: <p>数据库版本</p><p>枚举值：</p><ul><li>5.7： MySQL5.7版本</li><li>8.0： MySQL8.0版本</li></ul>
        # @type DbVersion: String
        # @param ProjectId: <p>所属项目ID</p>
        # @type ProjectId: Integer
        # @param Cpu: <p>当DbMode为NORMAL或不填时必选<br>普通实例Cpu核数</p>
        # @type Cpu: Integer
        # @param Memory: <p>当DbMode为NORMAL或不填时必选<br>普通实例内存,单位GB</p>
        # @type Memory: Integer
        # @param InstanceCount: <p>实例数量</p><p>取值范围：[1, 16]</p><p>默认值：2</p><ul><li>取值为2，表示一个 rw 实例 + 一个 ro 实例。</li><li>传递的 n 表示1个 rw 实例 + n-1个 ro 实例（规格相同）。</li><li>如需要更精确的集群组成搭配，请使用 InstanceInitInfos。</li><li>此参数设置的数值适用于预置资源集群，如需设置 Serverless 集群的实例规格及数量，请使用 InstanceInitInfos.N 中的 InstanceInitInfo 结构。</li></ul>
        # @type InstanceCount: Integer
        # @param Storage: <p>该参数无实际意义，已废弃。<br>存储大小，单位GB。</p>
        # @type Storage: Integer
        # @param ClusterName: <p>集群名称，长度小于64个字符，每个字符取值范围：大/小写字母，数字，特殊符号（&#39;-&#39;,&#39;_&#39;,&#39;.&#39;）</p>
        # @type ClusterName: String
        # @param AdminPassword: <p>账号密码(8-64个字符，包含大小写英文字母、数字和符号~!@#$%^&amp;*_-+=`|(){}[]:;&#39;&lt;&gt;,.?/中的任意三种)</p>
        # @type AdminPassword: String
        # @param Port: <p>端口，默认3306，取值范围[0, 65535)</p>
        # @type Port: Integer
        # @param PayMode: <p>计费模式</p><p>枚举值：</p><ul><li>0： 表示按量计费</li><li>1： 表示包年包月</li></ul><p>默认值：0</p>
        # @type PayMode: Integer
        # @param Count: <p>购买集群数，可选值范围[1,50]，默认为1</p>
        # @type Count: Integer
        # @param RollbackStrategy: <p>回档类型</p><p>枚举值：</p><ul><li>noneRollback： 不回档</li><li>snapRollback： 快照回档</li><li>timeRollback： 时间点回档</li></ul>
        # @type RollbackStrategy: String
        # @param RollbackId: <p>快照回档，表示snapshotId；时间点回档，表示queryId，为0，表示需要判断时间点是否有效</p>
        # @type RollbackId: Integer
        # @param OriginalClusterId: <p>回档时，传入源集群ID，用于查找源poolId</p>
        # @type OriginalClusterId: String
        # @param ExpectTime: <p>时间点回档，指定时间；快照回档，快照时间</p>
        # @type ExpectTime: String
        # @param ExpectTimeThresh: <p>该参数无实际意义，已废弃。<br>时间点回档，指定时间允许范围</p>
        # @type ExpectTimeThresh: Integer
        # @param StorageLimit: <p>普通实例存储上限，单位GB<br>当DbType为MYSQL，且存储计费模式为预付费时，该参数需不大于cpu与memory对应存储规格上限</p>
        # @type StorageLimit: Integer
        # @param TimeSpan: <p>包年包月购买时长</p>
        # @type TimeSpan: Integer
        # @param TimeUnit: <p>包年包月购买时长单位，[&#39;s&#39;,&#39;d&#39;,&#39;m&#39;,&#39;y&#39;]</p>
        # @type TimeUnit: String
        # @param AutoRenewFlag: <p>包年包月购买是否自动续费</p><p>枚举值：</p><ul><li>0： 默认续费方式</li><li>1： 自动续费</li><li>2： 不自动续费</li></ul><p>默认值：0</p>
        # @type AutoRenewFlag: Integer
        # @param AutoVoucher: <p>是否自动选择代金券 1是 0否 默认为0</p><p>枚举值：</p><ul><li>1： 是</li><li>0： 否</li></ul><p>默认值：0</p>
        # @type AutoVoucher: Integer
        # @param HaCount: <p>实例数量（该参数已不再使用，只做存量兼容处理）</p>
        # @type HaCount: Integer
        # @param OrderSource: <p>订单来源</p>
        # @type OrderSource: String
        # @param ResourceTags: <p>集群创建需要绑定的tag数组信息</p>
        # @type ResourceTags: Array
        # @param DbMode: <p>Db类型</p><p>枚举值：</p><ul><li>NORMAL： 普通实例</li><li>SERVERLESS： serverless实例</li></ul><p>默认值：NORMAL</p><p>当DbType为MYSQL时可选(默认NORMAL)</p>
        # @type DbMode: String
        # @param MinCpu: <p>当DbMode为SERVERLESS时必填<br>cpu最小值，可选范围参考DescribeServerlessInstanceSpecs接口返回</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>当DbMode为SERVERLESS时必填：<br>cpu最大值，可选范围参考DescribeServerlessInstanceSpecs接口返回</p>
        # @type MaxCpu: Float
        # @param AutoPause: <p>否自动暂停</p><p>枚举值：</p><ul><li>yes： 是</li><li>no： 否</li></ul><p>默认值：yes</p><p>DbMode为SERVERLESS生效</p>
        # @type AutoPause: String
        # @param AutoPauseDelay: <p>当DbMode为SERVERLESS时，指定集群自动暂停的延迟，单位秒，可选范围[600,691200]<br>默认值:600</p>
        # @type AutoPauseDelay: Integer
        # @param StoragePayMode: <p>集群存储计费模式，按量计费：0，包年包月：1。默认按量计费<br>当DbType为MYSQL时，在集群计算计费模式为后付费（包括DbMode为SERVERLESS）时，存储计费模式仅可为按量计费<br>回档与克隆均不支持包年包月存储</p>
        # @type StoragePayMode: Integer
        # @param SecurityGroupIds: <p>安全组id数组</p>
        # @type SecurityGroupIds: Array
        # @param AlarmPolicyIds: <p>告警策略Id数组</p>
        # @type AlarmPolicyIds: Array
        # @param ClusterParams: <p>参数数组，暂时支持character_set_server （utf8｜latin1｜gbk｜utf8mb4） ，lower_case_table_names，1-大小写不敏感，0-大小写敏感</p>
        # @type ClusterParams: Array
        # @param DealMode: <p>交易模式</p><p>枚举值：</p><ul><li>0： 下单且支付</li><li>1： 下单</li></ul><p>默认值：0</p>
        # @type DealMode: Integer
        # @param ParamTemplateId: <p>参数模板ID，可以通过查询参数模板信息DescribeParamTemplates获得参数模板ID</p>
        # @type ParamTemplateId: Integer
        # @param SlaveZone: <p>多可用区地址</p>
        # @type SlaveZone: String
        # @param InstanceInitInfos: <p>实例初始化配置信息，主要用于购买集群时选不同规格实例</p>
        # @type InstanceInitInfos: Array
        # @param GdnId: <p>全球数据库唯一标识</p>
        # @type GdnId: String
        # @param ProxyConfig: <p>数据库代理配置</p>
        # @type ProxyConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.ProxyConfig`
        # @param AutoArchive: <p>是否自动归档</p><p>枚举值：</p><ul><li>yes： 是</li><li>no： 否</li></ul><p>默认值：no</p><p>仅当前集群主实例为SERVERLESS时，该参数生效</p>
        # @type AutoArchive: String
        # @param AutoArchiveDelayHours: <p>暂停后的归档处理时间</p><p>单位：时</p><p>默认值：12</p><p>仅当前集群主实例为SERVERLESS时，该参数生效</p>
        # @type AutoArchiveDelayHours: Integer
        # @param StorageVersion: <p>存储架构类型。 </p><p>枚举值：</p><ul><li>1.0： 1.0版本，默认值</li><li>2.0： 2.0版本</li></ul>
        # @type StorageVersion: String
        # @param ClusterLevel: <p>集群级别，可空。例如 P0, P1。（可忽略该字段）</p>
        # @type ClusterLevel: String
        # @param CynosVersion: <p>内核小版本号</p>
        # @type CynosVersion: String
        # @param SyncWay: <p>同步方式。可选值：async、semisync、sync。</p>
        # @type SyncWay: String
        # @param SemiSyncTimeout: <p>半同步超时时间，单位ms。为保证业务稳定性，半同步复制存在退化逻辑，当主可用区集群在等待备可用区集群确认事务时若超过该超时时间，复制方式将降为异步复制。</p><p>取值范围：[1000, 4294967295]</p><p>单位：毫秒</p><p>默认值：10000</p>
        # @type SemiSyncTimeout: Integer
        # @param ServerlessQuotaConfigs: <p>集群实例Serverless弹性配置</p>
        # @type ServerlessQuotaConfigs: Array

        attr_accessor :Zone, :VpcId, :SubnetId, :DbType, :DbVersion, :ProjectId, :Cpu, :Memory, :InstanceCount, :Storage, :ClusterName, :AdminPassword, :Port, :PayMode, :Count, :RollbackStrategy, :RollbackId, :OriginalClusterId, :ExpectTime, :ExpectTimeThresh, :StorageLimit, :TimeSpan, :TimeUnit, :AutoRenewFlag, :AutoVoucher, :HaCount, :OrderSource, :ResourceTags, :DbMode, :MinCpu, :MaxCpu, :AutoPause, :AutoPauseDelay, :StoragePayMode, :SecurityGroupIds, :AlarmPolicyIds, :ClusterParams, :DealMode, :ParamTemplateId, :SlaveZone, :InstanceInitInfos, :GdnId, :ProxyConfig, :AutoArchive, :AutoArchiveDelayHours, :StorageVersion, :ClusterLevel, :CynosVersion, :SyncWay, :SemiSyncTimeout, :ServerlessQuotaConfigs

        def initialize(zone=nil, vpcid=nil, subnetid=nil, dbtype=nil, dbversion=nil, projectid=nil, cpu=nil, memory=nil, instancecount=nil, storage=nil, clustername=nil, adminpassword=nil, port=nil, paymode=nil, count=nil, rollbackstrategy=nil, rollbackid=nil, originalclusterid=nil, expecttime=nil, expecttimethresh=nil, storagelimit=nil, timespan=nil, timeunit=nil, autorenewflag=nil, autovoucher=nil, hacount=nil, ordersource=nil, resourcetags=nil, dbmode=nil, mincpu=nil, maxcpu=nil, autopause=nil, autopausedelay=nil, storagepaymode=nil, securitygroupids=nil, alarmpolicyids=nil, clusterparams=nil, dealmode=nil, paramtemplateid=nil, slavezone=nil, instanceinitinfos=nil, gdnid=nil, proxyconfig=nil, autoarchive=nil, autoarchivedelayhours=nil, storageversion=nil, clusterlevel=nil, cynosversion=nil, syncway=nil, semisynctimeout=nil, serverlessquotaconfigs=nil)
          @Zone = zone
          @VpcId = vpcid
          @SubnetId = subnetid
          @DbType = dbtype
          @DbVersion = dbversion
          @ProjectId = projectid
          @Cpu = cpu
          @Memory = memory
          @InstanceCount = instancecount
          @Storage = storage
          @ClusterName = clustername
          @AdminPassword = adminpassword
          @Port = port
          @PayMode = paymode
          @Count = count
          @RollbackStrategy = rollbackstrategy
          @RollbackId = rollbackid
          @OriginalClusterId = originalclusterid
          @ExpectTime = expecttime
          @ExpectTimeThresh = expecttimethresh
          @StorageLimit = storagelimit
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @AutoRenewFlag = autorenewflag
          @AutoVoucher = autovoucher
          @HaCount = hacount
          @OrderSource = ordersource
          @ResourceTags = resourcetags
          @DbMode = dbmode
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @AutoPause = autopause
          @AutoPauseDelay = autopausedelay
          @StoragePayMode = storagepaymode
          @SecurityGroupIds = securitygroupids
          @AlarmPolicyIds = alarmpolicyids
          @ClusterParams = clusterparams
          @DealMode = dealmode
          @ParamTemplateId = paramtemplateid
          @SlaveZone = slavezone
          @InstanceInitInfos = instanceinitinfos
          @GdnId = gdnid
          @ProxyConfig = proxyconfig
          @AutoArchive = autoarchive
          @AutoArchiveDelayHours = autoarchivedelayhours
          @StorageVersion = storageversion
          @ClusterLevel = clusterlevel
          @CynosVersion = cynosversion
          @SyncWay = syncway
          @SemiSyncTimeout = semisynctimeout
          @ServerlessQuotaConfigs = serverlessquotaconfigs
        end

        def deserialize(params)
          @Zone = params['Zone']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @DbType = params['DbType']
          @DbVersion = params['DbVersion']
          @ProjectId = params['ProjectId']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @InstanceCount = params['InstanceCount']
          @Storage = params['Storage']
          @ClusterName = params['ClusterName']
          @AdminPassword = params['AdminPassword']
          @Port = params['Port']
          @PayMode = params['PayMode']
          @Count = params['Count']
          @RollbackStrategy = params['RollbackStrategy']
          @RollbackId = params['RollbackId']
          @OriginalClusterId = params['OriginalClusterId']
          @ExpectTime = params['ExpectTime']
          @ExpectTimeThresh = params['ExpectTimeThresh']
          @StorageLimit = params['StorageLimit']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @AutoRenewFlag = params['AutoRenewFlag']
          @AutoVoucher = params['AutoVoucher']
          @HaCount = params['HaCount']
          @OrderSource = params['OrderSource']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ResourceTags << tag_tmp
            end
          end
          @DbMode = params['DbMode']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @AutoPause = params['AutoPause']
          @AutoPauseDelay = params['AutoPauseDelay']
          @StoragePayMode = params['StoragePayMode']
          @SecurityGroupIds = params['SecurityGroupIds']
          @AlarmPolicyIds = params['AlarmPolicyIds']
          unless params['ClusterParams'].nil?
            @ClusterParams = []
            params['ClusterParams'].each do |i|
              paramitem_tmp = ParamItem.new
              paramitem_tmp.deserialize(i)
              @ClusterParams << paramitem_tmp
            end
          end
          @DealMode = params['DealMode']
          @ParamTemplateId = params['ParamTemplateId']
          @SlaveZone = params['SlaveZone']
          unless params['InstanceInitInfos'].nil?
            @InstanceInitInfos = []
            params['InstanceInitInfos'].each do |i|
              instanceinitinfo_tmp = InstanceInitInfo.new
              instanceinitinfo_tmp.deserialize(i)
              @InstanceInitInfos << instanceinitinfo_tmp
            end
          end
          @GdnId = params['GdnId']
          unless params['ProxyConfig'].nil?
            @ProxyConfig = ProxyConfig.new
            @ProxyConfig.deserialize(params['ProxyConfig'])
          end
          @AutoArchive = params['AutoArchive']
          @AutoArchiveDelayHours = params['AutoArchiveDelayHours']
          @StorageVersion = params['StorageVersion']
          @ClusterLevel = params['ClusterLevel']
          @CynosVersion = params['CynosVersion']
          @SyncWay = params['SyncWay']
          @SemiSyncTimeout = params['SemiSyncTimeout']
          unless params['ServerlessQuotaConfigs'].nil?
            @ServerlessQuotaConfigs = []
            params['ServerlessQuotaConfigs'].each do |i|
              serverlessquotaconfig_tmp = ServerlessQuotaConfig.new
              serverlessquotaconfig_tmp.deserialize(i)
              @ServerlessQuotaConfigs << serverlessquotaconfig_tmp
            end
          end
        end
      end

      # CreateClusters返回参数结构体
      class CreateClustersResponse < TencentCloud::Common::AbstractModel
        # @param TranId: <p>冻结流水ID</p>
        # @type TranId: String
        # @param DealNames: <p>订单号</p>
        # @type DealNames: Array
        # @param ResourceIds: <p>资源ID列表（该字段已不再维护，请使用dealNames字段查询接口DescribeResourcesByDealName获取资源ID）</p>
        # @type ResourceIds: Array
        # @param ClusterIds: <p>集群ID列表（该字段已不再维护，请使用dealNames字段查询接口DescribeResourcesByDealName获取集群ID）</p>
        # @type ClusterIds: Array
        # @param BigDealIds: <p>大订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDealIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TranId, :DealNames, :ResourceIds, :ClusterIds, :BigDealIds, :RequestId

        def initialize(tranid=nil, dealnames=nil, resourceids=nil, clusterids=nil, bigdealids=nil, requestid=nil)
          @TranId = tranid
          @DealNames = dealnames
          @ResourceIds = resourceids
          @ClusterIds = clusterids
          @BigDealIds = bigdealids
          @RequestId = requestid
        end

        def deserialize(params)
          @TranId = params['TranId']
          @DealNames = params['DealNames']
          @ResourceIds = params['ResourceIds']
          @ClusterIds = params['ClusterIds']
          @BigDealIds = params['BigDealIds']
          @RequestId = params['RequestId']
        end
      end

      # CreateIntegrateCluster请求参数结构体
      class CreateIntegrateClusterRequest < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param VpcId: 所属VPC网络ID
        # @type VpcId: String
        # @param SubnetId: 所属子网ID
        # @type SubnetId: String
        # @param DbVersion: 数据库版本，取值范围:
        # <li> MYSQL可选值：5.7，8.0 </li>
        # @type DbVersion: String
        # @param ProjectId: 所属项目ID
        # @type ProjectId: Integer
        # @param ClusterName: 集群名称，长度小于64个字符，每个字符取值范围：大/小写字母，数字，特殊符号（'-','_','.'）
        # @type ClusterName: String
        # @param AdminPassword: 账号密码(8-64个字符，包含大小写英文字母、数字和符号~!@#$%^&*_-+=`|\(){}[]:;'<>,.?/中的任意三种)
        # @type AdminPassword: String
        # @param Port: 端口，默认3306，取值范围[0, 65535)
        # @type Port: Integer
        # @param PayMode: 计费模式，按量计费：0，包年包月：1。默认按量计费。
        # @type PayMode: Integer
        # @param Count: 购买集群数，可选值范围[1,3]，默认为1
        # @type Count: Integer
        # @param StorageLimit: 普通实例存储上限，单位GB
        # 当DbType为MYSQL，且存储计费模式为预付费时，该参数需不大于cpu与memory对应存储规格上限
        # @type StorageLimit: Integer
        # @param TimeSpan: 包年包月购买时长
        # @type TimeSpan: Integer
        # @param TimeUnit: 包年包月购买时长单位，['s','d','m','y']
        # @type TimeUnit: String
        # @param AutoRenewFlag: 包年包月购买是否自动续费，默认为0。
        # 0标识默认续费方式，1表示自动续费，2表示不自动续费。
        # @type AutoRenewFlag: Integer
        # @param AutoVoucher: 是否自动选择代金券 1是 0否 默认为0
        # @type AutoVoucher: Integer
        # @param ResourceTags: 集群创建需要绑定的tag数组信息
        # @type ResourceTags: Array
        # @param StoragePayMode: 集群存储计费模式，按量计费：0，包年包月：1。默认按量计费
        # 当DbType为MYSQL时，在集群计算计费模式为后付费（包括DbMode为SERVERLESS）时，存储计费模式仅可为按量计费
        # 回档与克隆均不支持包年包月存储
        # @type StoragePayMode: Integer
        # @param SecurityGroupIds: 安全组id数组
        # @type SecurityGroupIds: Array
        # @param AlarmPolicyIds: 告警策略Id数组
        # @type AlarmPolicyIds: Array
        # @param ClusterParams: 参数数组，暂时支持character_set_server （utf8｜latin1｜gbk｜utf8mb4） ，lower_case_table_names，1-大小写不敏感，0-大小写敏感
        # @type ClusterParams: Array
        # @param DealMode: 交易模式，0-下单且支付，1-下单
        # @type DealMode: Integer
        # @param ParamTemplateId: 参数模板ID，可以通过查询参数模板信息DescribeParamTemplates获得参数模板ID
        # @type ParamTemplateId: Integer
        # @param SlaveZone: 多可用区地址
        # @type SlaveZone: String
        # @param InstanceInitInfos: 实例初始化配置信息，主要用于购买集群时选不同规格实例
        # @type InstanceInitInfos: Array
        # @param GdnId: 全球数据库唯一标识
        # @type GdnId: String
        # @param ProxyConfig: 数据库代理配置
        # @type ProxyConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.ProxyConfigInfo`
        # @param AutoArchive: 是否自动归档
        # @type AutoArchive: String
        # @param AutoArchiveDelayHours: 暂停后的归档处理时间
        # @type AutoArchiveDelayHours: Integer
        # @param EncryptMethod: 加密方法（由加密算法和密钥对版本组成）
        # @type EncryptMethod: String
        # @param IntegrateCreateClusterConfig: 集成集群配置信息
        # @type IntegrateCreateClusterConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.IntegrateCreateClusterConfig`
        # @param StorageVersion: 存储架构类型。 枚举值：1.0/2.0 默认值：1.0
        # @type StorageVersion: String

        attr_accessor :Zone, :VpcId, :SubnetId, :DbVersion, :ProjectId, :ClusterName, :AdminPassword, :Port, :PayMode, :Count, :StorageLimit, :TimeSpan, :TimeUnit, :AutoRenewFlag, :AutoVoucher, :ResourceTags, :StoragePayMode, :SecurityGroupIds, :AlarmPolicyIds, :ClusterParams, :DealMode, :ParamTemplateId, :SlaveZone, :InstanceInitInfos, :GdnId, :ProxyConfig, :AutoArchive, :AutoArchiveDelayHours, :EncryptMethod, :IntegrateCreateClusterConfig, :StorageVersion

        def initialize(zone=nil, vpcid=nil, subnetid=nil, dbversion=nil, projectid=nil, clustername=nil, adminpassword=nil, port=nil, paymode=nil, count=nil, storagelimit=nil, timespan=nil, timeunit=nil, autorenewflag=nil, autovoucher=nil, resourcetags=nil, storagepaymode=nil, securitygroupids=nil, alarmpolicyids=nil, clusterparams=nil, dealmode=nil, paramtemplateid=nil, slavezone=nil, instanceinitinfos=nil, gdnid=nil, proxyconfig=nil, autoarchive=nil, autoarchivedelayhours=nil, encryptmethod=nil, integratecreateclusterconfig=nil, storageversion=nil)
          @Zone = zone
          @VpcId = vpcid
          @SubnetId = subnetid
          @DbVersion = dbversion
          @ProjectId = projectid
          @ClusterName = clustername
          @AdminPassword = adminpassword
          @Port = port
          @PayMode = paymode
          @Count = count
          @StorageLimit = storagelimit
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @AutoRenewFlag = autorenewflag
          @AutoVoucher = autovoucher
          @ResourceTags = resourcetags
          @StoragePayMode = storagepaymode
          @SecurityGroupIds = securitygroupids
          @AlarmPolicyIds = alarmpolicyids
          @ClusterParams = clusterparams
          @DealMode = dealmode
          @ParamTemplateId = paramtemplateid
          @SlaveZone = slavezone
          @InstanceInitInfos = instanceinitinfos
          @GdnId = gdnid
          @ProxyConfig = proxyconfig
          @AutoArchive = autoarchive
          @AutoArchiveDelayHours = autoarchivedelayhours
          @EncryptMethod = encryptmethod
          @IntegrateCreateClusterConfig = integratecreateclusterconfig
          @StorageVersion = storageversion
        end

        def deserialize(params)
          @Zone = params['Zone']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @DbVersion = params['DbVersion']
          @ProjectId = params['ProjectId']
          @ClusterName = params['ClusterName']
          @AdminPassword = params['AdminPassword']
          @Port = params['Port']
          @PayMode = params['PayMode']
          @Count = params['Count']
          @StorageLimit = params['StorageLimit']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @AutoRenewFlag = params['AutoRenewFlag']
          @AutoVoucher = params['AutoVoucher']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ResourceTags << tag_tmp
            end
          end
          @StoragePayMode = params['StoragePayMode']
          @SecurityGroupIds = params['SecurityGroupIds']
          @AlarmPolicyIds = params['AlarmPolicyIds']
          unless params['ClusterParams'].nil?
            @ClusterParams = []
            params['ClusterParams'].each do |i|
              paramitem_tmp = ParamItem.new
              paramitem_tmp.deserialize(i)
              @ClusterParams << paramitem_tmp
            end
          end
          @DealMode = params['DealMode']
          @ParamTemplateId = params['ParamTemplateId']
          @SlaveZone = params['SlaveZone']
          unless params['InstanceInitInfos'].nil?
            @InstanceInitInfos = []
            params['InstanceInitInfos'].each do |i|
              integrateinstanceinfo_tmp = IntegrateInstanceInfo.new
              integrateinstanceinfo_tmp.deserialize(i)
              @InstanceInitInfos << integrateinstanceinfo_tmp
            end
          end
          @GdnId = params['GdnId']
          unless params['ProxyConfig'].nil?
            @ProxyConfig = ProxyConfigInfo.new
            @ProxyConfig.deserialize(params['ProxyConfig'])
          end
          @AutoArchive = params['AutoArchive']
          @AutoArchiveDelayHours = params['AutoArchiveDelayHours']
          @EncryptMethod = params['EncryptMethod']
          unless params['IntegrateCreateClusterConfig'].nil?
            @IntegrateCreateClusterConfig = IntegrateCreateClusterConfig.new
            @IntegrateCreateClusterConfig.deserialize(params['IntegrateCreateClusterConfig'])
          end
          @StorageVersion = params['StorageVersion']
        end
      end

      # CreateIntegrateCluster返回参数结构体
      class CreateIntegrateClusterResponse < TencentCloud::Common::AbstractModel
        # @param TranId: 冻结流水ID
        # @type TranId: String
        # @param DealNames: 订单号
        # @type DealNames: Array
        # @param ResourceIds: 资源ID列表（该字段已不再维护，请使用dealNames字段查询接口DescribeResourcesByDealName获取资源ID）
        # @type ResourceIds: Array
        # @param ClusterIds: 集群ID列表（该字段已不再维护，请使用dealNames字段查询接口DescribeResourcesByDealName获取集群ID）
        # @type ClusterIds: Array
        # @param BigDealIds: 大订单号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDealIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TranId, :DealNames, :ResourceIds, :ClusterIds, :BigDealIds, :RequestId

        def initialize(tranid=nil, dealnames=nil, resourceids=nil, clusterids=nil, bigdealids=nil, requestid=nil)
          @TranId = tranid
          @DealNames = dealnames
          @ResourceIds = resourceids
          @ClusterIds = clusterids
          @BigDealIds = bigdealids
          @RequestId = requestid
        end

        def deserialize(params)
          @TranId = params['TranId']
          @DealNames = params['DealNames']
          @ResourceIds = params['ResourceIds']
          @ClusterIds = params['ClusterIds']
          @BigDealIds = params['BigDealIds']
          @RequestId = params['RequestId']
        end
      end

      # CreateLibraDBClusterAccounts请求参数结构体
      class CreateLibraDBClusterAccountsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群id
        # @type ClusterId: String
        # @param Accounts: 账户信息
        # @type Accounts: Array
        # @param EncryptMethod: 加密方式
        # @type EncryptMethod: String

        attr_accessor :ClusterId, :Accounts, :EncryptMethod

        def initialize(clusterid=nil, accounts=nil, encryptmethod=nil)
          @ClusterId = clusterid
          @Accounts = accounts
          @EncryptMethod = encryptmethod
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Accounts'].nil?
            @Accounts = []
            params['Accounts'].each do |i|
              newaccount_tmp = NewAccount.new
              newaccount_tmp.deserialize(i)
              @Accounts << newaccount_tmp
            end
          end
          @EncryptMethod = params['EncryptMethod']
        end
      end

      # CreateLibraDBClusterAccounts返回参数结构体
      class CreateLibraDBClusterAccountsResponse < TencentCloud::Common::AbstractModel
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

      # CreateLibraDBClusters请求参数结构体
      class CreateLibraDBClustersRequest < TencentCloud::Common::AbstractModel
        # @param Count: 数量
        # @type Count: Integer
        # @param Zone: 可用区
        # @type Zone: String
        # @param InstanceInitInfos: 实例初始化信息
        # @type InstanceInitInfos: Array
        # @param AdminPassword: 用户密码
        # @type AdminPassword: String
        # @param AutoRenewFlag: 是否自动续费
        # @type AutoRenewFlag: Integer
        # @param AutoVoucher: 是否自动选择代金券
        # @type AutoVoucher: Integer
        # @param ClusterName: 集群名称
        # @type ClusterName: String
        # @param DealMode: 下单模式
        # @type DealMode: String
        # @param EncryptMethod: 加密方法
        # @type EncryptMethod: String
        # @param LibraDBVersion: LibraDBVersion 版本，缺省为最新版本
        # @type LibraDBVersion: String
        # @param OrderSource: 订单来源
        # @type OrderSource: String
        # @param PayMode: 付费模式
        # @type PayMode: Integer
        # @param ProjectId: 项目id
        # @type ProjectId: String
        # @param SecurityGroupIds: 安全组
        # @type SecurityGroupIds: Array
        # @param TimeSpan: 时长
        # @type TimeSpan: Integer
        # @param TimeUnit: 时间单位
        # @type TimeUnit: String
        # @param ResourceTags: 实例创建绑定Tag数组信息
        # @type ResourceTags: Array
        # @param VpcId: 集群所在vpcId
        # @type VpcId: String
        # @param SubnetId: 集群所在SubnetId
        # @type SubnetId: String
        # @param Port: 端口
        # @type Port: String

        attr_accessor :Count, :Zone, :InstanceInitInfos, :AdminPassword, :AutoRenewFlag, :AutoVoucher, :ClusterName, :DealMode, :EncryptMethod, :LibraDBVersion, :OrderSource, :PayMode, :ProjectId, :SecurityGroupIds, :TimeSpan, :TimeUnit, :ResourceTags, :VpcId, :SubnetId, :Port

        def initialize(count=nil, zone=nil, instanceinitinfos=nil, adminpassword=nil, autorenewflag=nil, autovoucher=nil, clustername=nil, dealmode=nil, encryptmethod=nil, libradbversion=nil, ordersource=nil, paymode=nil, projectid=nil, securitygroupids=nil, timespan=nil, timeunit=nil, resourcetags=nil, vpcid=nil, subnetid=nil, port=nil)
          @Count = count
          @Zone = zone
          @InstanceInitInfos = instanceinitinfos
          @AdminPassword = adminpassword
          @AutoRenewFlag = autorenewflag
          @AutoVoucher = autovoucher
          @ClusterName = clustername
          @DealMode = dealmode
          @EncryptMethod = encryptmethod
          @LibraDBVersion = libradbversion
          @OrderSource = ordersource
          @PayMode = paymode
          @ProjectId = projectid
          @SecurityGroupIds = securitygroupids
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @ResourceTags = resourcetags
          @VpcId = vpcid
          @SubnetId = subnetid
          @Port = port
        end

        def deserialize(params)
          @Count = params['Count']
          @Zone = params['Zone']
          unless params['InstanceInitInfos'].nil?
            @InstanceInitInfos = []
            params['InstanceInitInfos'].each do |i|
              libradbinstanceinitinfo_tmp = LibraDBInstanceInitInfo.new
              libradbinstanceinitinfo_tmp.deserialize(i)
              @InstanceInitInfos << libradbinstanceinitinfo_tmp
            end
          end
          @AdminPassword = params['AdminPassword']
          @AutoRenewFlag = params['AutoRenewFlag']
          @AutoVoucher = params['AutoVoucher']
          @ClusterName = params['ClusterName']
          @DealMode = params['DealMode']
          @EncryptMethod = params['EncryptMethod']
          @LibraDBVersion = params['LibraDBVersion']
          @OrderSource = params['OrderSource']
          @PayMode = params['PayMode']
          @ProjectId = params['ProjectId']
          @SecurityGroupIds = params['SecurityGroupIds']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ResourceTags << tag_tmp
            end
          end
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Port = params['Port']
        end
      end

      # CreateLibraDBClusters返回参数结构体
      class CreateLibraDBClustersResponse < TencentCloud::Common::AbstractModel
        # @param BigDealIds: 预付费总订单号
        # @type BigDealIds: Array
        # @param ClusterIds: 集群ID
        # @type ClusterIds: Array
        # @param DealNames: 每个资源对应一个dealName，业务需要根据dealName保证发货接口幂等
        # @type DealNames: Array
        # @param TranId: 冻结流水
        # @type TranId: String
        # @param ResourceIds: 实例id
        # @type ResourceIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigDealIds, :ClusterIds, :DealNames, :TranId, :ResourceIds, :RequestId

        def initialize(bigdealids=nil, clusterids=nil, dealnames=nil, tranid=nil, resourceids=nil, requestid=nil)
          @BigDealIds = bigdealids
          @ClusterIds = clusterids
          @DealNames = dealnames
          @TranId = tranid
          @ResourceIds = resourceids
          @RequestId = requestid
        end

        def deserialize(params)
          @BigDealIds = params['BigDealIds']
          @ClusterIds = params['ClusterIds']
          @DealNames = params['DealNames']
          @TranId = params['TranId']
          @ResourceIds = params['ResourceIds']
          @RequestId = params['RequestId']
        end
      end

      # CreateParamTemplate请求参数结构体
      class CreateParamTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: 模板名称
        # @type TemplateName: String
        # @param EngineVersion: mysql版本号
        # @type EngineVersion: String
        # @param TemplateDescription: 模板描述
        # @type TemplateDescription: String
        # @param TemplateId: 可选参数，需要复制的模板ID
        # @type TemplateId: Integer
        # @param DbMode: 数据库类型，可选值：NORMAL（默认值），SERVERLESS
        # @type DbMode: String
        # @param ParamList: 参数列表
        # @type ParamList: Array

        attr_accessor :TemplateName, :EngineVersion, :TemplateDescription, :TemplateId, :DbMode, :ParamList

        def initialize(templatename=nil, engineversion=nil, templatedescription=nil, templateid=nil, dbmode=nil, paramlist=nil)
          @TemplateName = templatename
          @EngineVersion = engineversion
          @TemplateDescription = templatedescription
          @TemplateId = templateid
          @DbMode = dbmode
          @ParamList = paramlist
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          @EngineVersion = params['EngineVersion']
          @TemplateDescription = params['TemplateDescription']
          @TemplateId = params['TemplateId']
          @DbMode = params['DbMode']
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              paramitem_tmp = ParamItem.new
              paramitem_tmp.deserialize(i)
              @ParamList << paramitem_tmp
            end
          end
        end
      end

      # CreateParamTemplate返回参数结构体
      class CreateParamTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID
        # @type TemplateId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :RequestId

        def initialize(templateid=nil, requestid=nil)
          @TemplateId = templateid
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateProxyEndPoint请求参数结构体
      class CreateProxyEndPointRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群 ID。</p>
        # @type ClusterId: String
        # @param UniqueVpcId: <p>私有网络 ID。</p>
        # @type UniqueVpcId: String
        # @param UniqueSubnetId: <p>私有网络子网 ID。</p>
        # @type UniqueSubnetId: String
        # @param ConnectionPoolType: <p>连接池类型：SessionConnectionPool（会话级别连接池）。</p>
        # @type ConnectionPoolType: String
        # @param OpenConnectionPool: <p>是否开启连接池。<br>yes：表示开启。<br>no：表示不开启。</p>
        # @type OpenConnectionPool: String
        # @param ConnectionPoolTimeOut: <p>连接池阈值：单位（秒），可选范围：0 - 300秒。</p>
        # @type ConnectionPoolTimeOut: Integer
        # @param SecurityGroupIds: <p>绑定的安全组 ID 数组。</p>
        # @type SecurityGroupIds: Array
        # @param Description: <p>描述说明。</p>
        # @type Description: String
        # @param Vip: <p>想要绑定的 vip 信息，需与 UniqueVpcId 对应。</p>
        # @type Vip: String
        # @param WeightMode: <p>权重模式：<br>system：系统分配。<br>custom：自定义。</p>
        # @type WeightMode: String
        # @param AutoAddRo: <p>是否自动添加只读实例。<br>yes：表示自动添加只读实例。<br>no：表示不自动添加只读实例。</p>
        # @type AutoAddRo: String
        # @param FailOver: <p>是否开启故障转移。<br>yes：表示开启，开启后，当数据库代理出现故障时，连接地址将会路由到主实例。<br>no：表示不开启。<br>说明：<br>仅当 RwType 参数值为 READWRITE 时，才支持设置此项。</p>
        # @type FailOver: String
        # @param ConsistencyType: <p>一致性类型：<br>eventual：最终一致性。<br>global：全局一致性。<br>session：会话一致性。<br>说明：<br>仅当 RwType 参数值为 READWRITE 时，才支持设置此项。</p>
        # @type ConsistencyType: String
        # @param RwType: <p>读写属性：<br>READWRITE：表示读写分离。当此参数值为 READWRITE 时，才支持设置 FailOver、ConsistencyType 参数。<br>READONLY：表示只读。</p>
        # @type RwType: String
        # @param ConsistencyTimeOut: <p>一致性超时时间。取值范围：0 ~ 1000000（微秒）。设置为0时，表示若只读实例出现延迟导致一致性策略不满足时，请求将一直等待。</p>
        # @type ConsistencyTimeOut: Integer
        # @param TransSplit: <p>是否开启事务拆分。开启后，在一个事务中拆分读和写到不同的实例上去执行。</p>
        # @type TransSplit: Boolean
        # @param AccessMode: <p>接入模式：<br>nearby：就近访问。<br>balance：均衡分配。</p>
        # @type AccessMode: String
        # @param InstanceWeights: <p>实例权重。</p>
        # @type InstanceWeights: Array
        # @param LoadBalanceMode: <p>负载均衡模式</p><p>枚举值：</p><ul><li>static： 静态负载</li><li>dynamic： 动态负载</li></ul>
        # @type LoadBalanceMode: String
        # @param TransAllSplit: <p>是否开启事务全拆分。在一个事务中将事务写前和写后的读拆分到不同的实例上去执行。</p>
        # @type TransAllSplit: Boolean

        attr_accessor :ClusterId, :UniqueVpcId, :UniqueSubnetId, :ConnectionPoolType, :OpenConnectionPool, :ConnectionPoolTimeOut, :SecurityGroupIds, :Description, :Vip, :WeightMode, :AutoAddRo, :FailOver, :ConsistencyType, :RwType, :ConsistencyTimeOut, :TransSplit, :AccessMode, :InstanceWeights, :LoadBalanceMode, :TransAllSplit

        def initialize(clusterid=nil, uniquevpcid=nil, uniquesubnetid=nil, connectionpooltype=nil, openconnectionpool=nil, connectionpooltimeout=nil, securitygroupids=nil, description=nil, vip=nil, weightmode=nil, autoaddro=nil, failover=nil, consistencytype=nil, rwtype=nil, consistencytimeout=nil, transsplit=nil, accessmode=nil, instanceweights=nil, loadbalancemode=nil, transallsplit=nil)
          @ClusterId = clusterid
          @UniqueVpcId = uniquevpcid
          @UniqueSubnetId = uniquesubnetid
          @ConnectionPoolType = connectionpooltype
          @OpenConnectionPool = openconnectionpool
          @ConnectionPoolTimeOut = connectionpooltimeout
          @SecurityGroupIds = securitygroupids
          @Description = description
          @Vip = vip
          @WeightMode = weightmode
          @AutoAddRo = autoaddro
          @FailOver = failover
          @ConsistencyType = consistencytype
          @RwType = rwtype
          @ConsistencyTimeOut = consistencytimeout
          @TransSplit = transsplit
          @AccessMode = accessmode
          @InstanceWeights = instanceweights
          @LoadBalanceMode = loadbalancemode
          @TransAllSplit = transallsplit
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @UniqueVpcId = params['UniqueVpcId']
          @UniqueSubnetId = params['UniqueSubnetId']
          @ConnectionPoolType = params['ConnectionPoolType']
          @OpenConnectionPool = params['OpenConnectionPool']
          @ConnectionPoolTimeOut = params['ConnectionPoolTimeOut']
          @SecurityGroupIds = params['SecurityGroupIds']
          @Description = params['Description']
          @Vip = params['Vip']
          @WeightMode = params['WeightMode']
          @AutoAddRo = params['AutoAddRo']
          @FailOver = params['FailOver']
          @ConsistencyType = params['ConsistencyType']
          @RwType = params['RwType']
          @ConsistencyTimeOut = params['ConsistencyTimeOut']
          @TransSplit = params['TransSplit']
          @AccessMode = params['AccessMode']
          unless params['InstanceWeights'].nil?
            @InstanceWeights = []
            params['InstanceWeights'].each do |i|
              proxyinstanceweight_tmp = ProxyInstanceWeight.new
              proxyinstanceweight_tmp.deserialize(i)
              @InstanceWeights << proxyinstanceweight_tmp
            end
          end
          @LoadBalanceMode = params['LoadBalanceMode']
          @TransAllSplit = params['TransAllSplit']
        end
      end

      # CreateProxyEndPoint返回参数结构体
      class CreateProxyEndPointResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步流程 ID。</p>
        # @type FlowId: Integer
        # @param TaskId: <p>异步任务 ID。</p>
        # @type TaskId: Integer
        # @param ProxyGroupId: <p>数据库代理组 ID。</p>
        # @type ProxyGroupId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :ProxyGroupId, :RequestId

        def initialize(flowid=nil, taskid=nil, proxygroupid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @ProxyGroupId = proxygroupid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @ProxyGroupId = params['ProxyGroupId']
          @RequestId = params['RequestId']
        end
      end

      # CreateProxyEndPoints请求参数结构体
      class CreateProxyEndPointsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群 ID。</p>
        # @type ClusterId: String
        # @param ProxyEndPointItems: <p>proxyEndPoint的参数配置</p>
        # @type ProxyEndPointItems: Array

        attr_accessor :ClusterId, :ProxyEndPointItems

        def initialize(clusterid=nil, proxyendpointitems=nil)
          @ClusterId = clusterid
          @ProxyEndPointItems = proxyendpointitems
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['ProxyEndPointItems'].nil?
            @ProxyEndPointItems = []
            params['ProxyEndPointItems'].each do |i|
              proxyendpointitem_tmp = ProxyEndPointItem.new
              proxyendpointitem_tmp.deserialize(i)
              @ProxyEndPointItems << proxyendpointitem_tmp
            end
          end
        end
      end

      # CreateProxyEndPoints返回参数结构体
      class CreateProxyEndPointsResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步流程 ID。</p>
        # @type FlowId: Integer
        # @param TaskId: <p>异步任务 ID。</p>
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # CreateProxy请求参数结构体
      class CreateProxyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param Cpu: <p>cpu核数</p>
        # @type Cpu: Integer
        # @param Mem: <p>内存</p>
        # @type Mem: Integer
        # @param ProxyVersion: <p>代理内核版本。不传时默认使用最新稳定版本（白名单用户以appoint策略为准）；显式指定时将实时校验该版本是否在当前集群支持的代理版本集合内，不在则返回错误。集群存在已开启列存索引的只读实例时，所选版本需不低于列存转发要求的最低版本（如1.4.7）</p>
        # @type ProxyVersion: String
        # @param UniqueVpcId: <p>私有网络ID，默认与集群私有网络ID保持一致</p>
        # @type UniqueVpcId: String
        # @param UniqueSubnetId: <p>私有网络子网ID，默认与集群子网ID保持一致</p>
        # @type UniqueSubnetId: String
        # @param ProxyCount: <p>数据库代理组节点个数（该参数不再建议使用，建议使用ProxyZones)</p>
        # @type ProxyCount: Integer
        # @param ConnectionPoolType: <p>连接池类型：SessionConnectionPool(会话级别连接池 )</p>
        # @type ConnectionPoolType: String
        # @param OpenConnectionPool: <p>是否开启连接池,yes-开启，no-不开启</p>
        # @type OpenConnectionPool: String
        # @param ConnectionPoolTimeOut: <p>连接池阈值：单位（秒）</p>
        # @type ConnectionPoolTimeOut: Integer
        # @param SecurityGroupIds: <p>安全组ID数组</p>
        # @type SecurityGroupIds: Array
        # @param Description: <p>描述说明</p>
        # @type Description: String
        # @param ProxyZones: <p>数据库节点信息（该参数与ProxyCount需要任选一个输入）</p>
        # @type ProxyZones: Array

        attr_accessor :ClusterId, :Cpu, :Mem, :ProxyVersion, :UniqueVpcId, :UniqueSubnetId, :ProxyCount, :ConnectionPoolType, :OpenConnectionPool, :ConnectionPoolTimeOut, :SecurityGroupIds, :Description, :ProxyZones

        def initialize(clusterid=nil, cpu=nil, mem=nil, proxyversion=nil, uniquevpcid=nil, uniquesubnetid=nil, proxycount=nil, connectionpooltype=nil, openconnectionpool=nil, connectionpooltimeout=nil, securitygroupids=nil, description=nil, proxyzones=nil)
          @ClusterId = clusterid
          @Cpu = cpu
          @Mem = mem
          @ProxyVersion = proxyversion
          @UniqueVpcId = uniquevpcid
          @UniqueSubnetId = uniquesubnetid
          @ProxyCount = proxycount
          @ConnectionPoolType = connectionpooltype
          @OpenConnectionPool = openconnectionpool
          @ConnectionPoolTimeOut = connectionpooltimeout
          @SecurityGroupIds = securitygroupids
          @Description = description
          @ProxyZones = proxyzones
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @ProxyVersion = params['ProxyVersion']
          @UniqueVpcId = params['UniqueVpcId']
          @UniqueSubnetId = params['UniqueSubnetId']
          @ProxyCount = params['ProxyCount']
          @ConnectionPoolType = params['ConnectionPoolType']
          @OpenConnectionPool = params['OpenConnectionPool']
          @ConnectionPoolTimeOut = params['ConnectionPoolTimeOut']
          @SecurityGroupIds = params['SecurityGroupIds']
          @Description = params['Description']
          unless params['ProxyZones'].nil?
            @ProxyZones = []
            params['ProxyZones'].each do |i|
              proxyzone_tmp = ProxyZone.new
              proxyzone_tmp.deserialize(i)
              @ProxyZones << proxyzone_tmp
            end
          end
        end
      end

      # CreateProxy返回参数结构体
      class CreateProxyResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步流程ID</p>
        # @type FlowId: Integer
        # @param TaskId: <p>异步任务ID</p>
        # @type TaskId: Integer
        # @param ProxyGroupId: <p>数据库代理组ID</p>
        # @type ProxyGroupId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :ProxyGroupId, :RequestId

        def initialize(flowid=nil, taskid=nil, proxygroupid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @ProxyGroupId = proxygroupid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @ProxyGroupId = params['ProxyGroupId']
          @RequestId = params['RequestId']
        end
      end

      # CreateResourcePackage请求参数结构体
      class CreateResourcePackageRequest < TencentCloud::Common::AbstractModel
        # @param InstanceType: 实例类型，目前固定传cynosdb-serverless
        # @type InstanceType: String
        # @param PackageRegion: 资源包使用地域chineseMainland-中国内地通用，overseas-港澳台及海外通用
        # @type PackageRegion: String
        # @param PackageType: 资源包类型：CCU-计算资源包，DISK-存储资源包
        # @type PackageType: String
        # @param PackageVersion: 资源包版本
        # base-基础版本，common-通用版本，enterprise-企业版本
        # @type PackageVersion: String
        # @param PackageSpec: 资源包大小，计算资源单位：个；存储资源：GB
        # @type PackageSpec: Float
        # @param ExpireDay: 资源包有效期，单位:天
        # @type ExpireDay: Integer
        # @param PackageCount: 购买资源包个数
        # @type PackageCount: Integer
        # @param PackageName: 资源包名称
        # @type PackageName: String

        attr_accessor :InstanceType, :PackageRegion, :PackageType, :PackageVersion, :PackageSpec, :ExpireDay, :PackageCount, :PackageName

        def initialize(instancetype=nil, packageregion=nil, packagetype=nil, packageversion=nil, packagespec=nil, expireday=nil, packagecount=nil, packagename=nil)
          @InstanceType = instancetype
          @PackageRegion = packageregion
          @PackageType = packagetype
          @PackageVersion = packageversion
          @PackageSpec = packagespec
          @ExpireDay = expireday
          @PackageCount = packagecount
          @PackageName = packagename
        end

        def deserialize(params)
          @InstanceType = params['InstanceType']
          @PackageRegion = params['PackageRegion']
          @PackageType = params['PackageType']
          @PackageVersion = params['PackageVersion']
          @PackageSpec = params['PackageSpec']
          @ExpireDay = params['ExpireDay']
          @PackageCount = params['PackageCount']
          @PackageName = params['PackageName']
        end
      end

      # CreateResourcePackage返回参数结构体
      class CreateResourcePackageResponse < TencentCloud::Common::AbstractModel
        # @param BigDealIds: 付费总订单号
        # @type BigDealIds: Array
        # @param DealNames: 每个物品对应一个dealName，业务需要根据dealName保证发货接口幂等
        # @type DealNames: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigDealIds, :DealNames, :RequestId

        def initialize(bigdealids=nil, dealnames=nil, requestid=nil)
          @BigDealIds = bigdealids
          @DealNames = dealnames
          @RequestId = requestid
        end

        def deserialize(params)
          @BigDealIds = params['BigDealIds']
          @DealNames = params['DealNames']
          @RequestId = params['RequestId']
        end
      end

      # CreateVault请求参数结构体
      class CreateVaultRequest < TencentCloud::Common::AbstractModel
        # @param VaultName: 保险箱名称，长度必须大于0
        # @type VaultName: String
        # @param BackupSaveSeconds: 备份保留时长（秒），必须大于0
        # @type BackupSaveSeconds: Integer
        # @param VaultDescribe: 保险箱描述
        # @type VaultDescribe: String
        # @param KeyId: KMS密钥ID，长度0-36字符
        # @type KeyId: String
        # @param KeyType: 密钥类型，可选值：cloud（云托管密钥）、custom（自定义密钥）
        # @type KeyType: String
        # @param KeyRegion: 密钥所在地域，长度0-32字符
        # @type KeyRegion: String
        # @param LockedTime: 锁定时间，格式：YYYY-MM-DD HH:mm:ss
        # @type LockedTime: String

        attr_accessor :VaultName, :BackupSaveSeconds, :VaultDescribe, :KeyId, :KeyType, :KeyRegion, :LockedTime

        def initialize(vaultname=nil, backupsaveseconds=nil, vaultdescribe=nil, keyid=nil, keytype=nil, keyregion=nil, lockedtime=nil)
          @VaultName = vaultname
          @BackupSaveSeconds = backupsaveseconds
          @VaultDescribe = vaultdescribe
          @KeyId = keyid
          @KeyType = keytype
          @KeyRegion = keyregion
          @LockedTime = lockedtime
        end

        def deserialize(params)
          @VaultName = params['VaultName']
          @BackupSaveSeconds = params['BackupSaveSeconds']
          @VaultDescribe = params['VaultDescribe']
          @KeyId = params['KeyId']
          @KeyType = params['KeyType']
          @KeyRegion = params['KeyRegion']
          @LockedTime = params['LockedTime']
        end
      end

      # CreateVault返回参数结构体
      class CreateVaultResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，用于查询任务执行状态
        # @type TaskId: Integer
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

      # 跨地域备份各地域备份信息
      class CrossRegionBackupItem < TencentCloud::Common::AbstractModel
        # @param CrossRegion: 备份的目标地域
        # @type CrossRegion: String
        # @param BackupId: 目标地域的备份任务ID
        # @type BackupId: Integer
        # @param BackupStatus: 目标地域的备份状态
        # @type BackupStatus: String

        attr_accessor :CrossRegion, :BackupId, :BackupStatus

        def initialize(crossregion=nil, backupid=nil, backupstatus=nil)
          @CrossRegion = crossregion
          @BackupId = backupid
          @BackupStatus = backupstatus
        end

        def deserialize(params)
          @CrossRegion = params['CrossRegion']
          @BackupId = params['BackupId']
          @BackupStatus = params['BackupStatus']
        end
      end

      # 集群信息
      class CynosdbCluster < TencentCloud::Common::AbstractModel
        # @param Status: <p>集群状态， 可选值如下:<br>creating: 创建中<br>running:运行中<br>isolating:隔离中<br>isolated:已隔离<br>activating:解隔离中<br>offlining:下线中<br>offlined:已下线<br>deleting:删除中<br>deleted:已删除</p>
        # @type Status: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param ClusterName: <p>集群名称</p>
        # @type ClusterName: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param DbVersion: <p>数据库版本</p>
        # @type DbVersion: String
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceNum: <p>实例数</p>
        # @type InstanceNum: Integer
        # @param Uin: <p>用户uin</p>
        # @type Uin: String
        # @param DbType: <p>引擎类型</p>
        # @type DbType: String
        # @param AppId: <p>用户appid</p>
        # @type AppId: Integer
        # @param StatusDesc: <p>集群状态描述</p>
        # @type StatusDesc: String
        # @param CreateTime: <p>集群创建时间</p>
        # @type CreateTime: String
        # @param PayMode: <p>付费模式。0-按量计费，1-包年包月</p>
        # @type PayMode: Integer
        # @param PeriodEndTime: <p>截止时间</p>
        # @type PeriodEndTime: String
        # @param Vip: <p>集群读写vip</p>
        # @type Vip: String
        # @param Vport: <p>集群读写vport</p>
        # @type Vport: Integer
        # @param ProjectID: <p>项目id</p>
        # @type ProjectID: Integer
        # @param VpcId: <p>私有网络ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # @type SubnetId: String
        # @param CynosVersion: <p>cynos内核版本</p>
        # @type CynosVersion: String
        # @param CynosVersionTag: <p>cynos版本标签</p>
        # @type CynosVersionTag: String
        # @param StorageLimit: <p>存储容量</p>
        # @type StorageLimit: Integer
        # @param RenewFlag: <p>续费标志</p>
        # @type RenewFlag: Integer
        # @param ProcessingTask: <p>正在处理的任务</p>
        # @type ProcessingTask: String
        # @param Tasks: <p>集群的任务数组</p>
        # @type Tasks: Array
        # @param ResourceTags: <p>集群绑定的tag数组</p>
        # @type ResourceTags: Array
        # @param DbMode: <p>Db类型(NORMAL, SERVERLESS)</p>
        # @type DbMode: String
        # @param ServerlessStatus: <p>当Db类型为SERVERLESS时，serverless集群状态，可选值:<br>resume<br>pause</p>
        # @type ServerlessStatus: String
        # @param Storage: <p>集群预付费存储值大小</p>
        # @type Storage: Integer
        # @param StorageId: <p>集群存储为预付费时的存储ID，用于预付费存储变配</p>
        # @type StorageId: String
        # @param StoragePayMode: <p>集群存储付费模式。0-按量计费，1-包年包月</p>
        # @type StoragePayMode: Integer
        # @param MinStorageSize: <p>集群计算规格对应的最小存储值</p>
        # @type MinStorageSize: Integer
        # @param MaxStorageSize: <p>集群计算规格对应的最大存储值</p>
        # @type MaxStorageSize: Integer
        # @param NetAddrs: <p>集群网络信息</p>
        # @type NetAddrs: Array
        # @param PhysicalZone: <p>物理可用区</p>
        # @type PhysicalZone: String
        # @param MasterZone: <p>主可用区</p>
        # @type MasterZone: String
        # @param HasSlaveZone: <p>是否有从可用区</p>
        # @type HasSlaveZone: String
        # @param SlaveZones: <p>从可用区</p>
        # @type SlaveZones: Array
        # @param BusinessType: <p>商业类型</p>
        # @type BusinessType: String
        # @param IsFreeze: <p>是否冻结</p>
        # @type IsFreeze: String
        # @param OrderSource: <p>订单来源</p>
        # @type OrderSource: String
        # @param Ability: <p>能力</p>
        # @type Ability: :class:`Tencentcloud::Cynosdb.v20190107.models.Ability`
        # @param ResourcePackages: <p>实例绑定资源包信息（此处只返回存储资源包，即packageType=DISK）</p>
        # @type ResourcePackages: Array
        # @param GdnId: <p>全球数据库唯一标识</p>
        # @type GdnId: String
        # @param GdnRole: <p>集群角色。主集群- primary，从集群 - standby，如果 GdnId为空，该字段无效。</p>
        # @type GdnRole: String

        attr_accessor :Status, :UpdateTime, :Zone, :ClusterName, :Region, :DbVersion, :ClusterId, :InstanceNum, :Uin, :DbType, :AppId, :StatusDesc, :CreateTime, :PayMode, :PeriodEndTime, :Vip, :Vport, :ProjectID, :VpcId, :SubnetId, :CynosVersion, :CynosVersionTag, :StorageLimit, :RenewFlag, :ProcessingTask, :Tasks, :ResourceTags, :DbMode, :ServerlessStatus, :Storage, :StorageId, :StoragePayMode, :MinStorageSize, :MaxStorageSize, :NetAddrs, :PhysicalZone, :MasterZone, :HasSlaveZone, :SlaveZones, :BusinessType, :IsFreeze, :OrderSource, :Ability, :ResourcePackages, :GdnId, :GdnRole

        def initialize(status=nil, updatetime=nil, zone=nil, clustername=nil, region=nil, dbversion=nil, clusterid=nil, instancenum=nil, uin=nil, dbtype=nil, appid=nil, statusdesc=nil, createtime=nil, paymode=nil, periodendtime=nil, vip=nil, vport=nil, projectid=nil, vpcid=nil, subnetid=nil, cynosversion=nil, cynosversiontag=nil, storagelimit=nil, renewflag=nil, processingtask=nil, tasks=nil, resourcetags=nil, dbmode=nil, serverlessstatus=nil, storage=nil, storageid=nil, storagepaymode=nil, minstoragesize=nil, maxstoragesize=nil, netaddrs=nil, physicalzone=nil, masterzone=nil, hasslavezone=nil, slavezones=nil, businesstype=nil, isfreeze=nil, ordersource=nil, ability=nil, resourcepackages=nil, gdnid=nil, gdnrole=nil)
          @Status = status
          @UpdateTime = updatetime
          @Zone = zone
          @ClusterName = clustername
          @Region = region
          @DbVersion = dbversion
          @ClusterId = clusterid
          @InstanceNum = instancenum
          @Uin = uin
          @DbType = dbtype
          @AppId = appid
          @StatusDesc = statusdesc
          @CreateTime = createtime
          @PayMode = paymode
          @PeriodEndTime = periodendtime
          @Vip = vip
          @Vport = vport
          @ProjectID = projectid
          @VpcId = vpcid
          @SubnetId = subnetid
          @CynosVersion = cynosversion
          @CynosVersionTag = cynosversiontag
          @StorageLimit = storagelimit
          @RenewFlag = renewflag
          @ProcessingTask = processingtask
          @Tasks = tasks
          @ResourceTags = resourcetags
          @DbMode = dbmode
          @ServerlessStatus = serverlessstatus
          @Storage = storage
          @StorageId = storageid
          @StoragePayMode = storagepaymode
          @MinStorageSize = minstoragesize
          @MaxStorageSize = maxstoragesize
          @NetAddrs = netaddrs
          @PhysicalZone = physicalzone
          @MasterZone = masterzone
          @HasSlaveZone = hasslavezone
          @SlaveZones = slavezones
          @BusinessType = businesstype
          @IsFreeze = isfreeze
          @OrderSource = ordersource
          @Ability = ability
          @ResourcePackages = resourcepackages
          @GdnId = gdnid
          @GdnRole = gdnrole
        end

        def deserialize(params)
          @Status = params['Status']
          @UpdateTime = params['UpdateTime']
          @Zone = params['Zone']
          @ClusterName = params['ClusterName']
          @Region = params['Region']
          @DbVersion = params['DbVersion']
          @ClusterId = params['ClusterId']
          @InstanceNum = params['InstanceNum']
          @Uin = params['Uin']
          @DbType = params['DbType']
          @AppId = params['AppId']
          @StatusDesc = params['StatusDesc']
          @CreateTime = params['CreateTime']
          @PayMode = params['PayMode']
          @PeriodEndTime = params['PeriodEndTime']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @ProjectID = params['ProjectID']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @CynosVersion = params['CynosVersion']
          @CynosVersionTag = params['CynosVersionTag']
          @StorageLimit = params['StorageLimit']
          @RenewFlag = params['RenewFlag']
          @ProcessingTask = params['ProcessingTask']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ResourceTags << tag_tmp
            end
          end
          @DbMode = params['DbMode']
          @ServerlessStatus = params['ServerlessStatus']
          @Storage = params['Storage']
          @StorageId = params['StorageId']
          @StoragePayMode = params['StoragePayMode']
          @MinStorageSize = params['MinStorageSize']
          @MaxStorageSize = params['MaxStorageSize']
          unless params['NetAddrs'].nil?
            @NetAddrs = []
            params['NetAddrs'].each do |i|
              netaddr_tmp = NetAddr.new
              netaddr_tmp.deserialize(i)
              @NetAddrs << netaddr_tmp
            end
          end
          @PhysicalZone = params['PhysicalZone']
          @MasterZone = params['MasterZone']
          @HasSlaveZone = params['HasSlaveZone']
          @SlaveZones = params['SlaveZones']
          @BusinessType = params['BusinessType']
          @IsFreeze = params['IsFreeze']
          @OrderSource = params['OrderSource']
          unless params['Ability'].nil?
            @Ability = Ability.new
            @Ability.deserialize(params['Ability'])
          end
          unless params['ResourcePackages'].nil?
            @ResourcePackages = []
            params['ResourcePackages'].each do |i|
              resourcepackage_tmp = ResourcePackage.new
              resourcepackage_tmp.deserialize(i)
              @ResourcePackages << resourcepackage_tmp
            end
          end
          @GdnId = params['GdnId']
          @GdnRole = params['GdnRole']
        end
      end

      # 集群详情详细信息
      class CynosdbClusterDetail < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ClusterName: <p>集群名称</p>
        # @type ClusterName: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Zone: <p>集群主可用区</p>
        # @type Zone: String
        # @param PhysicalZone: <p>物理可用区</p>
        # @type PhysicalZone: String
        # @param Status: <p>状态，支持的值如下：</p><ul><li>creating：创建中</li><li>running：运行中</li><li>isolating：隔离中</li><li>isolated：已隔离</li><li>activating：从回收站重新恢复</li><li>offlining：下线中</li><li>offlined：已下线</li><li>deleting：删除中</li><li>deleted：已删除</li></ul>
        # @type Status: String
        # @param StatusDesc: <p>状态描述</p>
        # @type StatusDesc: String
        # @param ServerlessStatus: <p>当Db类型为SERVERLESS时，serverless集群状态，可选值:<br>resume<br>resuming<br>pause<br>pausing</p>
        # @type ServerlessStatus: String
        # @param StorageId: <p>存储Id</p>
        # @type StorageId: String
        # @param Storage: <p>存储大小，单位为G</p>
        # @type Storage: Integer
        # @param MaxStorageSize: <p>最大存储规格，单位为G</p>
        # @type MaxStorageSize: Integer
        # @param MinStorageSize: <p>最小存储规格，单位为G</p>
        # @type MinStorageSize: Integer
        # @param StoragePayMode: <p>存储付费类型，1为包年包月，0为按量计费</p>
        # @type StoragePayMode: Integer
        # @param VpcName: <p>VPC名称</p>
        # @type VpcName: String
        # @param VpcId: <p>vpc唯一id</p>
        # @type VpcId: String
        # @param SubnetName: <p>子网名称</p>
        # @type SubnetName: String
        # @param SubnetId: <p>子网ID</p>
        # @type SubnetId: String
        # @param Charset: <p>字符集</p>
        # @type Charset: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param DbType: <p>数据库类型</p>
        # @type DbType: String
        # @param DbMode: <p>Db类型：<li>NORMAL</li><li>SERVERLESS</li></p>
        # @type DbMode: String
        # @param DbVersion: <p>数据库版本</p>
        # @type DbVersion: String
        # @param StorageLimit: <p>存储空间上限</p>
        # @type StorageLimit: Integer
        # @param UsedStorage: <p>使用容量</p>
        # @type UsedStorage: Integer
        # @param Vip: <p>vip地址</p>
        # @type Vip: String
        # @param Vport: <p>vport端口</p>
        # @type Vport: Integer
        # @param RoAddr: <p>集群只读实例的vip地址和vport端口</p>
        # @type RoAddr: Array
        # @param Ability: <p>集群支持的功能</p>
        # @type Ability: :class:`Tencentcloud::Cynosdb.v20190107.models.Ability`
        # @param CynosVersion: <p>cynos版本</p>
        # @type CynosVersion: String
        # @param BusinessType: <p>商业类型</p>
        # @type BusinessType: String
        # @param HasSlaveZone: <p>是否有从可用区</p>
        # @type HasSlaveZone: String
        # @param IsFreeze: <p>是否冻结</p>
        # @type IsFreeze: String
        # @param Tasks: <p>任务列表</p>
        # @type Tasks: Array
        # @param MasterZone: <p>读写实例当前所在可用区</p>
        # @type MasterZone: String
        # @param SlaveZones: <p>从可用区列表</p>
        # @type SlaveZones: Array
        # @param InstanceSet: <p>实例信息</p>
        # @type InstanceSet: Array
        # @param PayMode: <p>付费模式</p>
        # @type PayMode: Integer
        # @param PeriodEndTime: <p>到期时间</p>
        # @type PeriodEndTime: String
        # @param ProjectID: <p>项目id</p>
        # @type ProjectID: Integer
        # @param ResourceTags: <p>实例绑定的tag数组信息</p>
        # @type ResourceTags: Array
        # @param ProxyStatus: <p>Proxy状态</p>
        # @type ProxyStatus: String
        # @param LogBin: <p>binlog开关，可选值：ON, OFF</p>
        # @type LogBin: String
        # @param IsSkipTrade: <p>是否跳过交易</p>
        # @type IsSkipTrade: String
        # @param PitrType: <p>pitr类型，可选值：normal, redo_pitr</p>
        # @type PitrType: String
        # @param IsOpenPasswordComplexity: <p>是否打开密码复杂度</p>
        # @type IsOpenPasswordComplexity: String
        # @param NetworkStatus: <p>网络类型</p>
        # @type NetworkStatus: String
        # @param ResourcePackages: <p>集群绑定的资源包信息</p>
        # @type ResourcePackages: Array
        # @param RenewFlag: <p>自动续费标识，1为自动续费，0为到期不续</p>
        # @type RenewFlag: Integer
        # @param NetworkType: <p>节点网络类型</p>
        # @type NetworkType: String
        # @param SlaveZoneAttr: <p>备可用区属性</p>
        # @type SlaveZoneAttr: Array
        # @param CynosVersionTag: <p>版本标签</p>
        # @type CynosVersionTag: String
        # @param GdnId: <p>全球数据库网络唯一标识</p>
        # @type GdnId: String
        # @param GdnRole: <p>集群在全球数据网络中的角色。<br>主集群- primary<br>从集群 - standby<br>如为空，该字段无效</p>
        # @type GdnRole: String
        # @param UsedArchiveStorage: <p>二级存储使用量，单位：G</p>
        # @type UsedArchiveStorage: Integer
        # @param ArchiveStatus: <p>归档状态，枚举值<li>normal:正常</li><li>archiving:归档中</li><li>resuming:恢复中</li><li>archived :已归档</li></p>
        # @type ArchiveStatus: String
        # @param ArchiveProgress: <p>归档进度，百分比。</p>
        # @type ArchiveProgress: Integer
        # @param ClusterLevel: <p>集群级别。例如 P0, P1</p>
        # @type ClusterLevel: String
        # @param IsOpenTDE: <p>是否开启透明加密</p>
        # @type IsOpenTDE: Boolean
        # @param RealZone: <p>实例当前所在可用区</p>
        # @type RealZone: String
        # @param StorageOverUse: <p>超限开启状态</p><p>枚举值：</p><ul><li>yes： 超限开启</li><li>no： 超限关闭</li></ul><p>默认值：no</p>
        # @type StorageOverUse: String
        # @param StorageAutoExpand: <p>自动扩容开启状态</p><p>枚举值：</p><ul><li>yes： 已开启</li><li>no： 关闭</li></ul><p>默认值：no</p>
        # @type StorageAutoExpand: String
        # @param IsInInstantRollbackChain: <p>是否在秒级回档链路中</p>
        # @type IsInInstantRollbackChain: Boolean

        attr_accessor :ClusterId, :ClusterName, :Region, :Zone, :PhysicalZone, :Status, :StatusDesc, :ServerlessStatus, :StorageId, :Storage, :MaxStorageSize, :MinStorageSize, :StoragePayMode, :VpcName, :VpcId, :SubnetName, :SubnetId, :Charset, :CreateTime, :DbType, :DbMode, :DbVersion, :StorageLimit, :UsedStorage, :Vip, :Vport, :RoAddr, :Ability, :CynosVersion, :BusinessType, :HasSlaveZone, :IsFreeze, :Tasks, :MasterZone, :SlaveZones, :InstanceSet, :PayMode, :PeriodEndTime, :ProjectID, :ResourceTags, :ProxyStatus, :LogBin, :IsSkipTrade, :PitrType, :IsOpenPasswordComplexity, :NetworkStatus, :ResourcePackages, :RenewFlag, :NetworkType, :SlaveZoneAttr, :CynosVersionTag, :GdnId, :GdnRole, :UsedArchiveStorage, :ArchiveStatus, :ArchiveProgress, :ClusterLevel, :IsOpenTDE, :RealZone, :StorageOverUse, :StorageAutoExpand, :IsInInstantRollbackChain

        def initialize(clusterid=nil, clustername=nil, region=nil, zone=nil, physicalzone=nil, status=nil, statusdesc=nil, serverlessstatus=nil, storageid=nil, storage=nil, maxstoragesize=nil, minstoragesize=nil, storagepaymode=nil, vpcname=nil, vpcid=nil, subnetname=nil, subnetid=nil, charset=nil, createtime=nil, dbtype=nil, dbmode=nil, dbversion=nil, storagelimit=nil, usedstorage=nil, vip=nil, vport=nil, roaddr=nil, ability=nil, cynosversion=nil, businesstype=nil, hasslavezone=nil, isfreeze=nil, tasks=nil, masterzone=nil, slavezones=nil, instanceset=nil, paymode=nil, periodendtime=nil, projectid=nil, resourcetags=nil, proxystatus=nil, logbin=nil, isskiptrade=nil, pitrtype=nil, isopenpasswordcomplexity=nil, networkstatus=nil, resourcepackages=nil, renewflag=nil, networktype=nil, slavezoneattr=nil, cynosversiontag=nil, gdnid=nil, gdnrole=nil, usedarchivestorage=nil, archivestatus=nil, archiveprogress=nil, clusterlevel=nil, isopentde=nil, realzone=nil, storageoveruse=nil, storageautoexpand=nil, isininstantrollbackchain=nil)
          @ClusterId = clusterid
          @ClusterName = clustername
          @Region = region
          @Zone = zone
          @PhysicalZone = physicalzone
          @Status = status
          @StatusDesc = statusdesc
          @ServerlessStatus = serverlessstatus
          @StorageId = storageid
          @Storage = storage
          @MaxStorageSize = maxstoragesize
          @MinStorageSize = minstoragesize
          @StoragePayMode = storagepaymode
          @VpcName = vpcname
          @VpcId = vpcid
          @SubnetName = subnetname
          @SubnetId = subnetid
          @Charset = charset
          @CreateTime = createtime
          @DbType = dbtype
          @DbMode = dbmode
          @DbVersion = dbversion
          @StorageLimit = storagelimit
          @UsedStorage = usedstorage
          @Vip = vip
          @Vport = vport
          @RoAddr = roaddr
          @Ability = ability
          @CynosVersion = cynosversion
          @BusinessType = businesstype
          @HasSlaveZone = hasslavezone
          @IsFreeze = isfreeze
          @Tasks = tasks
          @MasterZone = masterzone
          @SlaveZones = slavezones
          @InstanceSet = instanceset
          @PayMode = paymode
          @PeriodEndTime = periodendtime
          @ProjectID = projectid
          @ResourceTags = resourcetags
          @ProxyStatus = proxystatus
          @LogBin = logbin
          @IsSkipTrade = isskiptrade
          @PitrType = pitrtype
          @IsOpenPasswordComplexity = isopenpasswordcomplexity
          @NetworkStatus = networkstatus
          @ResourcePackages = resourcepackages
          @RenewFlag = renewflag
          @NetworkType = networktype
          @SlaveZoneAttr = slavezoneattr
          @CynosVersionTag = cynosversiontag
          @GdnId = gdnid
          @GdnRole = gdnrole
          @UsedArchiveStorage = usedarchivestorage
          @ArchiveStatus = archivestatus
          @ArchiveProgress = archiveprogress
          @ClusterLevel = clusterlevel
          @IsOpenTDE = isopentde
          @RealZone = realzone
          @StorageOverUse = storageoveruse
          @StorageAutoExpand = storageautoexpand
          @IsInInstantRollbackChain = isininstantrollbackchain
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @Region = params['Region']
          @Zone = params['Zone']
          @PhysicalZone = params['PhysicalZone']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @ServerlessStatus = params['ServerlessStatus']
          @StorageId = params['StorageId']
          @Storage = params['Storage']
          @MaxStorageSize = params['MaxStorageSize']
          @MinStorageSize = params['MinStorageSize']
          @StoragePayMode = params['StoragePayMode']
          @VpcName = params['VpcName']
          @VpcId = params['VpcId']
          @SubnetName = params['SubnetName']
          @SubnetId = params['SubnetId']
          @Charset = params['Charset']
          @CreateTime = params['CreateTime']
          @DbType = params['DbType']
          @DbMode = params['DbMode']
          @DbVersion = params['DbVersion']
          @StorageLimit = params['StorageLimit']
          @UsedStorage = params['UsedStorage']
          @Vip = params['Vip']
          @Vport = params['Vport']
          unless params['RoAddr'].nil?
            @RoAddr = []
            params['RoAddr'].each do |i|
              addr_tmp = Addr.new
              addr_tmp.deserialize(i)
              @RoAddr << addr_tmp
            end
          end
          unless params['Ability'].nil?
            @Ability = Ability.new
            @Ability.deserialize(params['Ability'])
          end
          @CynosVersion = params['CynosVersion']
          @BusinessType = params['BusinessType']
          @HasSlaveZone = params['HasSlaveZone']
          @IsFreeze = params['IsFreeze']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
          @MasterZone = params['MasterZone']
          @SlaveZones = params['SlaveZones']
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              clusterinstancedetail_tmp = ClusterInstanceDetail.new
              clusterinstancedetail_tmp.deserialize(i)
              @InstanceSet << clusterinstancedetail_tmp
            end
          end
          @PayMode = params['PayMode']
          @PeriodEndTime = params['PeriodEndTime']
          @ProjectID = params['ProjectID']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ResourceTags << tag_tmp
            end
          end
          @ProxyStatus = params['ProxyStatus']
          @LogBin = params['LogBin']
          @IsSkipTrade = params['IsSkipTrade']
          @PitrType = params['PitrType']
          @IsOpenPasswordComplexity = params['IsOpenPasswordComplexity']
          @NetworkStatus = params['NetworkStatus']
          unless params['ResourcePackages'].nil?
            @ResourcePackages = []
            params['ResourcePackages'].each do |i|
              resourcepackage_tmp = ResourcePackage.new
              resourcepackage_tmp.deserialize(i)
              @ResourcePackages << resourcepackage_tmp
            end
          end
          @RenewFlag = params['RenewFlag']
          @NetworkType = params['NetworkType']
          unless params['SlaveZoneAttr'].nil?
            @SlaveZoneAttr = []
            params['SlaveZoneAttr'].each do |i|
              slavezoneattritem_tmp = SlaveZoneAttrItem.new
              slavezoneattritem_tmp.deserialize(i)
              @SlaveZoneAttr << slavezoneattritem_tmp
            end
          end
          @CynosVersionTag = params['CynosVersionTag']
          @GdnId = params['GdnId']
          @GdnRole = params['GdnRole']
          @UsedArchiveStorage = params['UsedArchiveStorage']
          @ArchiveStatus = params['ArchiveStatus']
          @ArchiveProgress = params['ArchiveProgress']
          @ClusterLevel = params['ClusterLevel']
          @IsOpenTDE = params['IsOpenTDE']
          @RealZone = params['RealZone']
          @StorageOverUse = params['StorageOverUse']
          @StorageAutoExpand = params['StorageAutoExpand']
          @IsInInstantRollbackChain = params['IsInInstantRollbackChain']
        end
      end

      # 实例错误日志返回类型
      class CynosdbErrorLogItem < TencentCloud::Common::AbstractModel
        # @param Timestamp: 日志时间戳
        # @type Timestamp: Integer
        # @param Level: 日志等级
        # @type Level: String
        # @param Content: 日志内容
        # @type Content: String

        attr_accessor :Timestamp, :Level, :Content

        def initialize(timestamp=nil, level=nil, content=nil)
          @Timestamp = timestamp
          @Level = level
          @Content = content
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @Level = params['Level']
          @Content = params['Content']
        end
      end

      # 实例信息
      class CynosdbInstance < TencentCloud::Common::AbstractModel
        # @param Uin: <p>用户Uin</p>
        # @type Uin: String
        # @param AppId: <p>用户AppId</p>
        # @type AppId: Integer
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ClusterName: <p>集群名称</p>
        # @type ClusterName: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: Integer
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Zone: <p>集群主可用区</p>
        # @type Zone: String
        # @param Status: <p>实例状态</p><p>枚举值：</p><ul><li>creating： 创建中</li><li>running： 运行中</li><li>isolating： 隔离中</li><li>isolated： 已隔离</li><li>activating： 从回收站重新恢复</li><li>offlining： 下线中</li><li>offlined： 已下线</li><li>deleting： 删除中</li><li>deleted： 已删除</li></ul>
        # @type Status: String
        # @param StatusDesc: <p>实例状态中文描述</p>
        # @type StatusDesc: String
        # @param DbMode: <p>实例形态，是否为serverless实例</p>
        # @type DbMode: String
        # @param DbType: <p>数据库类型</p>
        # @type DbType: String
        # @param DbVersion: <p>数据库版本</p>
        # @type DbVersion: String
        # @param Cpu: <p>Cpu，单位：核</p>
        # @type Cpu: Integer
        # @param Memory: <p>内存，单位：GB</p>
        # @type Memory: Integer
        # @param Storage: <p>存储量，单位：GB</p>
        # @type Storage: Integer
        # @param InstanceType: <p>实例类型</p><p>枚举值：</p><ul><li>rw： 读写实例</li><li>ro： 只读实例</li></ul>
        # @type InstanceType: String
        # @param InstanceRole: <p>实例当前角色</p>
        # @type InstanceRole: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param VpcId: <p>VPC网络ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # @type SubnetId: String
        # @param Vip: <p>实例内网IP</p>
        # @type Vip: String
        # @param Vport: <p>实例内网端口</p>
        # @type Vport: Integer
        # @param PayMode: <p>付费模式</p>
        # @type PayMode: Integer
        # @param PeriodEndTime: <p>实例过期时间</p>
        # @type PeriodEndTime: String
        # @param DestroyDeadlineText: <p>销毁期限</p>
        # @type DestroyDeadlineText: String
        # @param IsolateTime: <p>隔离时间</p>
        # @type IsolateTime: String
        # @param NetType: <p>网络类型</p>
        # @type NetType: Integer
        # @param WanDomain: <p>外网域名</p>
        # @type WanDomain: String
        # @param WanIP: <p>外网IP</p>
        # @type WanIP: String
        # @param WanPort: <p>外网端口</p>
        # @type WanPort: Integer
        # @param WanStatus: <p>外网状态</p>
        # @type WanStatus: String
        # @param DestroyTime: <p>实例销毁时间</p>
        # @type DestroyTime: String
        # @param CynosVersion: <p>Cynos内核版本</p>
        # @type CynosVersion: String
        # @param ProcessingTask: <p>正在处理的任务</p>
        # @type ProcessingTask: String
        # @param RenewFlag: <p>续费标志</p>
        # @type RenewFlag: Integer
        # @param MinCpu: <p>serverless实例cpu下限</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>serverless实例cpu上限</p>
        # @type MaxCpu: Float
        # @param ServerlessStatus: <p>serverless实例状态, 可选值：<br>resume<br>pause</p>
        # @type ServerlessStatus: String
        # @param StorageId: <p>预付费存储Id</p>
        # @type StorageId: String
        # @param StoragePayMode: <p>存储付费类型</p>
        # @type StoragePayMode: Integer
        # @param PhysicalZone: <p>物理区</p>
        # @type PhysicalZone: String
        # @param BusinessType: <p>商业类型</p>
        # @type BusinessType: String
        # @param Tasks: <p>任务</p>
        # @type Tasks: Array
        # @param IsFreeze: <p>是否冻结</p>
        # @type IsFreeze: String
        # @param ResourceTags: <p>资源标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceTags: Array
        # @param MasterZone: <p>读写实例当前所在可用区</p>
        # @type MasterZone: String
        # @param SlaveZones: <p>备可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SlaveZones: Array
        # @param InstanceNetInfo: <p>实例网络信息</p>
        # @type InstanceNetInfo: Array
        # @param ResourcePackages: <p>实例绑定资源包信息（此处只返回计算资源包，即packageType=CCU）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourcePackages: Array
        # @param InstanceIndexMode: <p>实例索引形态,可选值【mixedRowColumn（行列混存），onlyRowIndex（仅行存）】</p>
        # @type InstanceIndexMode: String
        # @param InstanceAbility: <p>当前实例支持的能力</p>
        # @type InstanceAbility: :class:`Tencentcloud::Cynosdb.v20190107.models.InstanceAbility`
        # @param DeviceType: <p>实例机器类型</p><ol><li>common，通用型。</li><li>exclusive，独享型。</li></ol>
        # @type DeviceType: String
        # @param InstanceStorageType: <p>实例存储类型</p>
        # @type InstanceStorageType: String
        # @param CynosVersionTag: <p>未知字段</p>
        # @type CynosVersionTag: String
        # @param NodeList: <p>libradb 节点信息</p>
        # @type NodeList: Array
        # @param GdnId: <p>全球数据库唯一标识</p>
        # @type GdnId: String
        # @param RealZone: <p>实例当前所在可用区</p>
        # @type RealZone: String
        # @param ServerlessQuotaInfo: <p>实例Serverless弹性信息</p>
        # @type ServerlessQuotaInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.InstanceServerlessQuotaInfo`
        # @param ServerlessGroupId: <p>横弹组ID</p>
        # @type ServerlessGroupId: String

        attr_accessor :Uin, :AppId, :ClusterId, :ClusterName, :InstanceId, :InstanceName, :ProjectId, :Region, :Zone, :Status, :StatusDesc, :DbMode, :DbType, :DbVersion, :Cpu, :Memory, :Storage, :InstanceType, :InstanceRole, :UpdateTime, :CreateTime, :VpcId, :SubnetId, :Vip, :Vport, :PayMode, :PeriodEndTime, :DestroyDeadlineText, :IsolateTime, :NetType, :WanDomain, :WanIP, :WanPort, :WanStatus, :DestroyTime, :CynosVersion, :ProcessingTask, :RenewFlag, :MinCpu, :MaxCpu, :ServerlessStatus, :StorageId, :StoragePayMode, :PhysicalZone, :BusinessType, :Tasks, :IsFreeze, :ResourceTags, :MasterZone, :SlaveZones, :InstanceNetInfo, :ResourcePackages, :InstanceIndexMode, :InstanceAbility, :DeviceType, :InstanceStorageType, :CynosVersionTag, :NodeList, :GdnId, :RealZone, :ServerlessQuotaInfo, :ServerlessGroupId

        def initialize(uin=nil, appid=nil, clusterid=nil, clustername=nil, instanceid=nil, instancename=nil, projectid=nil, region=nil, zone=nil, status=nil, statusdesc=nil, dbmode=nil, dbtype=nil, dbversion=nil, cpu=nil, memory=nil, storage=nil, instancetype=nil, instancerole=nil, updatetime=nil, createtime=nil, vpcid=nil, subnetid=nil, vip=nil, vport=nil, paymode=nil, periodendtime=nil, destroydeadlinetext=nil, isolatetime=nil, nettype=nil, wandomain=nil, wanip=nil, wanport=nil, wanstatus=nil, destroytime=nil, cynosversion=nil, processingtask=nil, renewflag=nil, mincpu=nil, maxcpu=nil, serverlessstatus=nil, storageid=nil, storagepaymode=nil, physicalzone=nil, businesstype=nil, tasks=nil, isfreeze=nil, resourcetags=nil, masterzone=nil, slavezones=nil, instancenetinfo=nil, resourcepackages=nil, instanceindexmode=nil, instanceability=nil, devicetype=nil, instancestoragetype=nil, cynosversiontag=nil, nodelist=nil, gdnid=nil, realzone=nil, serverlessquotainfo=nil, serverlessgroupid=nil)
          @Uin = uin
          @AppId = appid
          @ClusterId = clusterid
          @ClusterName = clustername
          @InstanceId = instanceid
          @InstanceName = instancename
          @ProjectId = projectid
          @Region = region
          @Zone = zone
          @Status = status
          @StatusDesc = statusdesc
          @DbMode = dbmode
          @DbType = dbtype
          @DbVersion = dbversion
          @Cpu = cpu
          @Memory = memory
          @Storage = storage
          @InstanceType = instancetype
          @InstanceRole = instancerole
          @UpdateTime = updatetime
          @CreateTime = createtime
          @VpcId = vpcid
          @SubnetId = subnetid
          @Vip = vip
          @Vport = vport
          @PayMode = paymode
          @PeriodEndTime = periodendtime
          @DestroyDeadlineText = destroydeadlinetext
          @IsolateTime = isolatetime
          @NetType = nettype
          @WanDomain = wandomain
          @WanIP = wanip
          @WanPort = wanport
          @WanStatus = wanstatus
          @DestroyTime = destroytime
          @CynosVersion = cynosversion
          @ProcessingTask = processingtask
          @RenewFlag = renewflag
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @ServerlessStatus = serverlessstatus
          @StorageId = storageid
          @StoragePayMode = storagepaymode
          @PhysicalZone = physicalzone
          @BusinessType = businesstype
          @Tasks = tasks
          @IsFreeze = isfreeze
          @ResourceTags = resourcetags
          @MasterZone = masterzone
          @SlaveZones = slavezones
          @InstanceNetInfo = instancenetinfo
          @ResourcePackages = resourcepackages
          @InstanceIndexMode = instanceindexmode
          @InstanceAbility = instanceability
          @DeviceType = devicetype
          @InstanceStorageType = instancestoragetype
          @CynosVersionTag = cynosversiontag
          @NodeList = nodelist
          @GdnId = gdnid
          @RealZone = realzone
          @ServerlessQuotaInfo = serverlessquotainfo
          @ServerlessGroupId = serverlessgroupid
        end

        def deserialize(params)
          @Uin = params['Uin']
          @AppId = params['AppId']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @ProjectId = params['ProjectId']
          @Region = params['Region']
          @Zone = params['Zone']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @DbMode = params['DbMode']
          @DbType = params['DbType']
          @DbVersion = params['DbVersion']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Storage = params['Storage']
          @InstanceType = params['InstanceType']
          @InstanceRole = params['InstanceRole']
          @UpdateTime = params['UpdateTime']
          @CreateTime = params['CreateTime']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @PayMode = params['PayMode']
          @PeriodEndTime = params['PeriodEndTime']
          @DestroyDeadlineText = params['DestroyDeadlineText']
          @IsolateTime = params['IsolateTime']
          @NetType = params['NetType']
          @WanDomain = params['WanDomain']
          @WanIP = params['WanIP']
          @WanPort = params['WanPort']
          @WanStatus = params['WanStatus']
          @DestroyTime = params['DestroyTime']
          @CynosVersion = params['CynosVersion']
          @ProcessingTask = params['ProcessingTask']
          @RenewFlag = params['RenewFlag']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @ServerlessStatus = params['ServerlessStatus']
          @StorageId = params['StorageId']
          @StoragePayMode = params['StoragePayMode']
          @PhysicalZone = params['PhysicalZone']
          @BusinessType = params['BusinessType']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
          @IsFreeze = params['IsFreeze']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ResourceTags << tag_tmp
            end
          end
          @MasterZone = params['MasterZone']
          @SlaveZones = params['SlaveZones']
          unless params['InstanceNetInfo'].nil?
            @InstanceNetInfo = []
            params['InstanceNetInfo'].each do |i|
              instancenetinfo_tmp = InstanceNetInfo.new
              instancenetinfo_tmp.deserialize(i)
              @InstanceNetInfo << instancenetinfo_tmp
            end
          end
          unless params['ResourcePackages'].nil?
            @ResourcePackages = []
            params['ResourcePackages'].each do |i|
              resourcepackage_tmp = ResourcePackage.new
              resourcepackage_tmp.deserialize(i)
              @ResourcePackages << resourcepackage_tmp
            end
          end
          @InstanceIndexMode = params['InstanceIndexMode']
          unless params['InstanceAbility'].nil?
            @InstanceAbility = InstanceAbility.new
            @InstanceAbility.deserialize(params['InstanceAbility'])
          end
          @DeviceType = params['DeviceType']
          @InstanceStorageType = params['InstanceStorageType']
          @CynosVersionTag = params['CynosVersionTag']
          @NodeList = params['NodeList']
          @GdnId = params['GdnId']
          @RealZone = params['RealZone']
          unless params['ServerlessQuotaInfo'].nil?
            @ServerlessQuotaInfo = InstanceServerlessQuotaInfo.new
            @ServerlessQuotaInfo.deserialize(params['ServerlessQuotaInfo'])
          end
          @ServerlessGroupId = params['ServerlessGroupId']
        end
      end

      # 实例详情
      class CynosdbInstanceDetail < TencentCloud::Common::AbstractModel
        # @param Uin: <p>用户Uin</p>
        # @type Uin: String
        # @param AppId: <p>用户AppId</p>
        # @type AppId: Integer
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ClusterName: <p>集群名称</p>
        # @type ClusterName: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: Integer
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param Status: <p>实例状态<br>creating：创建中<br>running：运行中<br>isolating：隔离中<br>isolated：已隔离<br>activating：恢复中<br>offlining：下线中<br>offlined：已下线</p>
        # @type Status: String
        # @param StatusDesc: <p>实例状态中文描述</p>
        # @type StatusDesc: String
        # @param ServerlessStatus: <p>serverless实例状态, 可能值：<br>resume<br>pause</p>
        # @type ServerlessStatus: String
        # @param DbType: <p>数据库类型</p>
        # @type DbType: String
        # @param DbVersion: <p>数据库版本</p>
        # @type DbVersion: String
        # @param Cpu: <p>Cpu，单位：核</p>
        # @type Cpu: Integer
        # @param Memory: <p>内存，单位：GB</p>
        # @type Memory: Integer
        # @param Storage: <p>存储量，单位：GB</p>
        # @type Storage: Integer
        # @param InstanceType: <p>实例类型</p>
        # @type InstanceType: String
        # @param InstanceRole: <p>实例当前角色</p>
        # @type InstanceRole: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param PayMode: <p>付费模式</p>
        # @type PayMode: Integer
        # @param PeriodEndTime: <p>实例过期时间</p>
        # @type PeriodEndTime: String
        # @param NetType: <p>网络类型</p>
        # @type NetType: Integer
        # @param VpcId: <p>VPC网络ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # @type SubnetId: String
        # @param Vip: <p>实例内网IP</p>
        # @type Vip: String
        # @param Vport: <p>实例内网端口</p>
        # @type Vport: Integer
        # @param WanDomain: <p>实例外网域名</p>
        # @type WanDomain: String
        # @param Charset: <p>字符集</p>
        # @type Charset: String
        # @param CynosVersion: <p>Cynos内核版本</p>
        # @type CynosVersion: String
        # @param RenewFlag: <p>续费标志</p>
        # @type RenewFlag: Integer
        # @param MinCpu: <p>serverless实例cpu下限</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>serverless实例cpu上限</p>
        # @type MaxCpu: Float
        # @param DbMode: <p>Db类型:<li>NORMAL</li><li>SERVERLESS</li></p>
        # @type DbMode: String
        # @param MasterZone: <p>集群的读写实例所在可用区</p>
        # @type MasterZone: String
        # @param RealZone: <p>实例的真实可用区</p>
        # @type RealZone: String
        # @param SlaveZones: <p>备可用区列表</p>
        # @type SlaveZones: Array
        # @param StorageVersion: <p>存储版本</p><p>枚举值：</p><ul><li>1.0： 1.0版本存储</li><li>2.0： 2.0版本存储</li></ul>
        # @type StorageVersion: String
        # @param ServerlessQuotaInfo: <p>实例Serverless弹性信息</p>
        # @type ServerlessQuotaInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.InstanceServerlessQuotaInfo`
        # @param ServerlessGroupId: <p>横弹组ID</p>
        # @type ServerlessGroupId: String

        attr_accessor :Uin, :AppId, :ClusterId, :ClusterName, :InstanceId, :InstanceName, :ProjectId, :Region, :Zone, :Status, :StatusDesc, :ServerlessStatus, :DbType, :DbVersion, :Cpu, :Memory, :Storage, :InstanceType, :InstanceRole, :UpdateTime, :CreateTime, :PayMode, :PeriodEndTime, :NetType, :VpcId, :SubnetId, :Vip, :Vport, :WanDomain, :Charset, :CynosVersion, :RenewFlag, :MinCpu, :MaxCpu, :DbMode, :MasterZone, :RealZone, :SlaveZones, :StorageVersion, :ServerlessQuotaInfo, :ServerlessGroupId

        def initialize(uin=nil, appid=nil, clusterid=nil, clustername=nil, instanceid=nil, instancename=nil, projectid=nil, region=nil, zone=nil, status=nil, statusdesc=nil, serverlessstatus=nil, dbtype=nil, dbversion=nil, cpu=nil, memory=nil, storage=nil, instancetype=nil, instancerole=nil, updatetime=nil, createtime=nil, paymode=nil, periodendtime=nil, nettype=nil, vpcid=nil, subnetid=nil, vip=nil, vport=nil, wandomain=nil, charset=nil, cynosversion=nil, renewflag=nil, mincpu=nil, maxcpu=nil, dbmode=nil, masterzone=nil, realzone=nil, slavezones=nil, storageversion=nil, serverlessquotainfo=nil, serverlessgroupid=nil)
          @Uin = uin
          @AppId = appid
          @ClusterId = clusterid
          @ClusterName = clustername
          @InstanceId = instanceid
          @InstanceName = instancename
          @ProjectId = projectid
          @Region = region
          @Zone = zone
          @Status = status
          @StatusDesc = statusdesc
          @ServerlessStatus = serverlessstatus
          @DbType = dbtype
          @DbVersion = dbversion
          @Cpu = cpu
          @Memory = memory
          @Storage = storage
          @InstanceType = instancetype
          @InstanceRole = instancerole
          @UpdateTime = updatetime
          @CreateTime = createtime
          @PayMode = paymode
          @PeriodEndTime = periodendtime
          @NetType = nettype
          @VpcId = vpcid
          @SubnetId = subnetid
          @Vip = vip
          @Vport = vport
          @WanDomain = wandomain
          @Charset = charset
          @CynosVersion = cynosversion
          @RenewFlag = renewflag
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @DbMode = dbmode
          @MasterZone = masterzone
          @RealZone = realzone
          @SlaveZones = slavezones
          @StorageVersion = storageversion
          @ServerlessQuotaInfo = serverlessquotainfo
          @ServerlessGroupId = serverlessgroupid
        end

        def deserialize(params)
          @Uin = params['Uin']
          @AppId = params['AppId']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @ProjectId = params['ProjectId']
          @Region = params['Region']
          @Zone = params['Zone']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @ServerlessStatus = params['ServerlessStatus']
          @DbType = params['DbType']
          @DbVersion = params['DbVersion']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Storage = params['Storage']
          @InstanceType = params['InstanceType']
          @InstanceRole = params['InstanceRole']
          @UpdateTime = params['UpdateTime']
          @CreateTime = params['CreateTime']
          @PayMode = params['PayMode']
          @PeriodEndTime = params['PeriodEndTime']
          @NetType = params['NetType']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @WanDomain = params['WanDomain']
          @Charset = params['Charset']
          @CynosVersion = params['CynosVersion']
          @RenewFlag = params['RenewFlag']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @DbMode = params['DbMode']
          @MasterZone = params['MasterZone']
          @RealZone = params['RealZone']
          @SlaveZones = params['SlaveZones']
          @StorageVersion = params['StorageVersion']
          unless params['ServerlessQuotaInfo'].nil?
            @ServerlessQuotaInfo = InstanceServerlessQuotaInfo.new
            @ServerlessQuotaInfo.deserialize(params['ServerlessQuotaInfo'])
          end
          @ServerlessGroupId = params['ServerlessGroupId']
        end
      end

      # 实例组信息
      class CynosdbInstanceGroup < TencentCloud::Common::AbstractModel
        # @param AppId: 用户appId
        # @type AppId: Integer
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param CreatedTime: 创建时间
        # @type CreatedTime: String
        # @param DeletedTime: 删除时间
        # @type DeletedTime: String
        # @param InstanceGroupId: 实例组ID
        # @type InstanceGroupId: String
        # @param Status: 状态
        # @type Status: String
        # @param Type: 实例组（网络）类型。ha-ha组；ro-只读组；proxy-代理；singleRo-只读实例独占
        # @type Type: String
        # @param UpdatedTime: 更新时间
        # @type UpdatedTime: String
        # @param Vip: 内网IP
        # @type Vip: String
        # @param Vport: 内网端口
        # @type Vport: Integer
        # @param WanDomain: 外网域名
        # @type WanDomain: String
        # @param WanIP: 外网ip
        # @type WanIP: String
        # @param WanPort: 外网端口
        # @type WanPort: Integer
        # @param WanStatus: 外网状态
        # @type WanStatus: String
        # @param InstanceSet: 实例组包含实例信息
        # @type InstanceSet: Array
        # @param UniqVpcId: VPC的ID
        # @type UniqVpcId: String
        # @param UniqSubnetId: 子网ID
        # @type UniqSubnetId: String
        # @param OldAddrInfo: 正在回收IP信息
        # @type OldAddrInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.OldAddrInfo`
        # @param ProcessingTasks: 正在进行的任务
        # @type ProcessingTasks: Array
        # @param Tasks: 任务列表
        # @type Tasks: Array
        # @param NetServiceId: biz_net_service表id
        # @type NetServiceId: Integer

        attr_accessor :AppId, :ClusterId, :CreatedTime, :DeletedTime, :InstanceGroupId, :Status, :Type, :UpdatedTime, :Vip, :Vport, :WanDomain, :WanIP, :WanPort, :WanStatus, :InstanceSet, :UniqVpcId, :UniqSubnetId, :OldAddrInfo, :ProcessingTasks, :Tasks, :NetServiceId

        def initialize(appid=nil, clusterid=nil, createdtime=nil, deletedtime=nil, instancegroupid=nil, status=nil, type=nil, updatedtime=nil, vip=nil, vport=nil, wandomain=nil, wanip=nil, wanport=nil, wanstatus=nil, instanceset=nil, uniqvpcid=nil, uniqsubnetid=nil, oldaddrinfo=nil, processingtasks=nil, tasks=nil, netserviceid=nil)
          @AppId = appid
          @ClusterId = clusterid
          @CreatedTime = createdtime
          @DeletedTime = deletedtime
          @InstanceGroupId = instancegroupid
          @Status = status
          @Type = type
          @UpdatedTime = updatedtime
          @Vip = vip
          @Vport = vport
          @WanDomain = wandomain
          @WanIP = wanip
          @WanPort = wanport
          @WanStatus = wanstatus
          @InstanceSet = instanceset
          @UniqVpcId = uniqvpcid
          @UniqSubnetId = uniqsubnetid
          @OldAddrInfo = oldaddrinfo
          @ProcessingTasks = processingtasks
          @Tasks = tasks
          @NetServiceId = netserviceid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ClusterId = params['ClusterId']
          @CreatedTime = params['CreatedTime']
          @DeletedTime = params['DeletedTime']
          @InstanceGroupId = params['InstanceGroupId']
          @Status = params['Status']
          @Type = params['Type']
          @UpdatedTime = params['UpdatedTime']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @WanDomain = params['WanDomain']
          @WanIP = params['WanIP']
          @WanPort = params['WanPort']
          @WanStatus = params['WanStatus']
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              cynosdbinstance_tmp = CynosdbInstance.new
              cynosdbinstance_tmp.deserialize(i)
              @InstanceSet << cynosdbinstance_tmp
            end
          end
          @UniqVpcId = params['UniqVpcId']
          @UniqSubnetId = params['UniqSubnetId']
          unless params['OldAddrInfo'].nil?
            @OldAddrInfo = OldAddrInfo.new
            @OldAddrInfo.deserialize(params['OldAddrInfo'])
          end
          @ProcessingTasks = params['ProcessingTasks']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
          @NetServiceId = params['NetServiceId']
        end
      end

      # 实例组信息
      class CynosdbInstanceGrp < TencentCloud::Common::AbstractModel
        # @param AppId: 用户appId
        # @type AppId: Integer
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param CreatedTime: 创建时间
        # @type CreatedTime: String
        # @param DeletedTime: 删除时间
        # @type DeletedTime: String
        # @param InstanceGrpId: 实例组ID
        # @type InstanceGrpId: String
        # @param Status: 状态
        # @type Status: String
        # @param Type: 实例组类型。ha-ha组；ro-只读组
        # @type Type: String
        # @param UpdatedTime: 更新时间
        # @type UpdatedTime: String
        # @param Vip: 内网IP
        # @type Vip: String
        # @param Vport: 内网端口
        # @type Vport: Integer
        # @param WanDomain: 外网域名
        # @type WanDomain: String
        # @param WanIP: 外网ip
        # @type WanIP: String
        # @param WanPort: 外网端口
        # @type WanPort: Integer
        # @param WanStatus: 外网状态
        # @type WanStatus: String
        # @param InstanceSet: 实例组包含实例信息
        # @type InstanceSet: Array
        # @param UniqVpcId: VPC的ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UniqVpcId: String
        # @param UniqSubnetId: 子网ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UniqSubnetId: String
        # @param OldAddrInfo: 正在回收IP信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OldAddrInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.OldAddrInfo`
        # @param ProcessingTasks: 正在进行的任务
        # @type ProcessingTasks: Array
        # @param Tasks: 任务列表
        # @type Tasks: Array
        # @param NetServiceId: biz_net_service表id
        # @type NetServiceId: Integer

        attr_accessor :AppId, :ClusterId, :CreatedTime, :DeletedTime, :InstanceGrpId, :Status, :Type, :UpdatedTime, :Vip, :Vport, :WanDomain, :WanIP, :WanPort, :WanStatus, :InstanceSet, :UniqVpcId, :UniqSubnetId, :OldAddrInfo, :ProcessingTasks, :Tasks, :NetServiceId

        def initialize(appid=nil, clusterid=nil, createdtime=nil, deletedtime=nil, instancegrpid=nil, status=nil, type=nil, updatedtime=nil, vip=nil, vport=nil, wandomain=nil, wanip=nil, wanport=nil, wanstatus=nil, instanceset=nil, uniqvpcid=nil, uniqsubnetid=nil, oldaddrinfo=nil, processingtasks=nil, tasks=nil, netserviceid=nil)
          @AppId = appid
          @ClusterId = clusterid
          @CreatedTime = createdtime
          @DeletedTime = deletedtime
          @InstanceGrpId = instancegrpid
          @Status = status
          @Type = type
          @UpdatedTime = updatedtime
          @Vip = vip
          @Vport = vport
          @WanDomain = wandomain
          @WanIP = wanip
          @WanPort = wanport
          @WanStatus = wanstatus
          @InstanceSet = instanceset
          @UniqVpcId = uniqvpcid
          @UniqSubnetId = uniqsubnetid
          @OldAddrInfo = oldaddrinfo
          @ProcessingTasks = processingtasks
          @Tasks = tasks
          @NetServiceId = netserviceid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ClusterId = params['ClusterId']
          @CreatedTime = params['CreatedTime']
          @DeletedTime = params['DeletedTime']
          @InstanceGrpId = params['InstanceGrpId']
          @Status = params['Status']
          @Type = params['Type']
          @UpdatedTime = params['UpdatedTime']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @WanDomain = params['WanDomain']
          @WanIP = params['WanIP']
          @WanPort = params['WanPort']
          @WanStatus = params['WanStatus']
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              cynosdbinstance_tmp = CynosdbInstance.new
              cynosdbinstance_tmp.deserialize(i)
              @InstanceSet << cynosdbinstance_tmp
            end
          end
          @UniqVpcId = params['UniqVpcId']
          @UniqSubnetId = params['UniqSubnetId']
          unless params['OldAddrInfo'].nil?
            @OldAddrInfo = OldAddrInfo.new
            @OldAddrInfo.deserialize(params['OldAddrInfo'])
          end
          @ProcessingTasks = params['ProcessingTasks']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
          @NetServiceId = params['NetServiceId']
        end
      end

      # 数据源项
      class DataSourceItem < TencentCloud::Common::AbstractModel
        # @param InstanceId: 源端实例ID
        # @type InstanceId: String
        # @param ClusterId: 源端集群ID
        # @type ClusterId: String
        # @param DBType: 源端数据库类型
        # @type DBType: String
        # @param IP: 源端数据库IP
        # @type IP: String
        # @param Port: 源端数据库端口
        # @type Port: Integer
        # @param Region: 源实例地域
        # @type Region: String
        # @param Zone: 源端实例可用区
        # @type Zone: String
        # @param SrcUin: 源端主账号uin
        # @type SrcUin: String
        # @param AccountMode: 账号类型
        # @type AccountMode: String
        # @param ReplicationJobStatus: 同步任务状态
        # @type ReplicationJobStatus: String

        attr_accessor :InstanceId, :ClusterId, :DBType, :IP, :Port, :Region, :Zone, :SrcUin, :AccountMode, :ReplicationJobStatus

        def initialize(instanceid=nil, clusterid=nil, dbtype=nil, ip=nil, port=nil, region=nil, zone=nil, srcuin=nil, accountmode=nil, replicationjobstatus=nil)
          @InstanceId = instanceid
          @ClusterId = clusterid
          @DBType = dbtype
          @IP = ip
          @Port = port
          @Region = region
          @Zone = zone
          @SrcUin = srcuin
          @AccountMode = accountmode
          @ReplicationJobStatus = replicationjobstatus
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ClusterId = params['ClusterId']
          @DBType = params['DBType']
          @IP = params['IP']
          @Port = params['Port']
          @Region = params['Region']
          @Zone = params['Zone']
          @SrcUin = params['SrcUin']
          @AccountMode = params['AccountMode']
          @ReplicationJobStatus = params['ReplicationJobStatus']
        end
      end

      # 数据库权限列表
      class DatabasePrivileges < TencentCloud::Common::AbstractModel
        # @param Db: 数据库
        # @type Db: String
        # @param Privileges: 权限列表
        # @type Privileges: Array

        attr_accessor :Db, :Privileges

        def initialize(db=nil, privileges=nil)
          @Db = db
          @Privileges = privileges
        end

        def deserialize(params)
          @Db = params['Db']
          @Privileges = params['Privileges']
        end
      end

      # 数据库表信息
      class DatabaseTables < TencentCloud::Common::AbstractModel
        # @param Database: 数据库名
        # @type Database: String
        # @param Tables: 表名称列表
        # @type Tables: Array

        attr_accessor :Database, :Tables

        def initialize(database=nil, tables=nil)
          @Database = database
          @Tables = tables
        end

        def deserialize(params)
          @Database = params['Database']
          @Tables = params['Tables']
        end
      end

      # 数据库详细信息
      class DbInfo < TencentCloud::Common::AbstractModel
        # @param DbName: 数据库名称
        # @type DbName: String
        # @param CharacterSet: 字符集类型
        # @type CharacterSet: String
        # @param Status: 数据库状态
        # @type Status: String
        # @param CollateRule: 排序规则
        # @type CollateRule: String
        # @param Description: 数据库备注
        # @type Description: String
        # @param UserHostPrivileges: 用户权限
        # @type UserHostPrivileges: Array
        # @param DbId: 数据库ID
        # @type DbId: Integer
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String
        # @param AppId: 用户appid
        # @type AppId: Integer
        # @param Uin: 用户Uin
        # @type Uin: String
        # @param ClusterId: 集群Id
        # @type ClusterId: String

        attr_accessor :DbName, :CharacterSet, :Status, :CollateRule, :Description, :UserHostPrivileges, :DbId, :CreateTime, :UpdateTime, :AppId, :Uin, :ClusterId

        def initialize(dbname=nil, characterset=nil, status=nil, collaterule=nil, description=nil, userhostprivileges=nil, dbid=nil, createtime=nil, updatetime=nil, appid=nil, uin=nil, clusterid=nil)
          @DbName = dbname
          @CharacterSet = characterset
          @Status = status
          @CollateRule = collaterule
          @Description = description
          @UserHostPrivileges = userhostprivileges
          @DbId = dbid
          @CreateTime = createtime
          @UpdateTime = updatetime
          @AppId = appid
          @Uin = uin
          @ClusterId = clusterid
        end

        def deserialize(params)
          @DbName = params['DbName']
          @CharacterSet = params['CharacterSet']
          @Status = params['Status']
          @CollateRule = params['CollateRule']
          @Description = params['Description']
          unless params['UserHostPrivileges'].nil?
            @UserHostPrivileges = []
            params['UserHostPrivileges'].each do |i|
              userhostprivilege_tmp = UserHostPrivilege.new
              userhostprivilege_tmp.deserialize(i)
              @UserHostPrivileges << userhostprivilege_tmp
            end
          end
          @DbId = params['DbId']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @AppId = params['AppId']
          @Uin = params['Uin']
          @ClusterId = params['ClusterId']
        end
      end

      # 数据库表
      class DbTable < TencentCloud::Common::AbstractModel
        # @param Db: 数据库名称
        # @type Db: String
        # @param TableName: 数据库表名称
        # @type TableName: String

        attr_accessor :Db, :TableName

        def initialize(db=nil, tablename=nil)
          @Db = db
          @TableName = tablename
        end

        def deserialize(params)
          @Db = params['Db']
          @TableName = params['TableName']
        end
      end

      # DeleteAccounts请求参数结构体
      class DeleteAccountsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param Accounts: <p>账号数组，包含account和host</p>
        # @type Accounts: Array

        attr_accessor :ClusterId, :Accounts

        def initialize(clusterid=nil, accounts=nil)
          @ClusterId = clusterid
          @Accounts = accounts
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Accounts'].nil?
            @Accounts = []
            params['Accounts'].each do |i|
              inputaccount_tmp = InputAccount.new
              inputaccount_tmp.deserialize(i)
              @Accounts << inputaccount_tmp
            end
          end
        end
      end

      # DeleteAccounts返回参数结构体
      class DeleteAccountsResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: Integer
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

      # DeleteAuditLogFile请求参数结构体
      class DeleteAuditLogFileRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param FileName: 审计日志文件名称。
        # @type FileName: String

        attr_accessor :InstanceId, :FileName

        def initialize(instanceid=nil, filename=nil)
          @InstanceId = instanceid
          @FileName = filename
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FileName = params['FileName']
        end
      end

      # DeleteAuditLogFile返回参数结构体
      class DeleteAuditLogFileResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAuditRuleTemplates请求参数结构体
      class DeleteAuditRuleTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param RuleTemplateIds: 审计规则模板ID。
        # @type RuleTemplateIds: Array

        attr_accessor :RuleTemplateIds

        def initialize(ruletemplateids=nil)
          @RuleTemplateIds = ruletemplateids
        end

        def deserialize(params)
          @RuleTemplateIds = params['RuleTemplateIds']
        end
      end

      # DeleteAuditRuleTemplates返回参数结构体
      class DeleteAuditRuleTemplatesResponse < TencentCloud::Common::AbstractModel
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

      # DeleteBackup请求参数结构体
      class DeleteBackupRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param SnapshotIdList: 备份文件ID，旧版本使用的字段，不推荐使用
        # @type SnapshotIdList: Array
        # @param BackupIds: 备份文件ID，推荐使用
        # @type BackupIds: Array

        attr_accessor :ClusterId, :SnapshotIdList, :BackupIds

        def initialize(clusterid=nil, snapshotidlist=nil, backupids=nil)
          @ClusterId = clusterid
          @SnapshotIdList = snapshotidlist
          @BackupIds = backupids
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @SnapshotIdList = params['SnapshotIdList']
          @BackupIds = params['BackupIds']
        end
      end

      # DeleteBackup返回参数结构体
      class DeleteBackupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteBackupVault请求参数结构体
      class DeleteBackupVaultRequest < TencentCloud::Common::AbstractModel
        # @param VaultId: 备份保险箱ID，长度必须大于0
        # @type VaultId: String
        # @param BackupIds: 待删除的备份文件ID列表，不能为空
        # @type BackupIds: Array

        attr_accessor :VaultId, :BackupIds

        def initialize(vaultid=nil, backupids=nil)
          @VaultId = vaultid
          @BackupIds = backupids
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @BackupIds = params['BackupIds']
        end
      end

      # DeleteBackupVault返回参数结构体
      class DeleteBackupVaultResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，用于查询任务执行状态
        # @type TaskId: Integer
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

      # DeleteCLSDelivery请求参数结构体
      class DeleteCLSDeliveryRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param CLSTopicIds: 日志主题id
        # @type CLSTopicIds: Array
        # @param LogType: 日志类型
        # @type LogType: String
        # @param IsInMaintainPeriod: 是否维护时间运行
        # @type IsInMaintainPeriod: String

        attr_accessor :InstanceId, :CLSTopicIds, :LogType, :IsInMaintainPeriod

        def initialize(instanceid=nil, clstopicids=nil, logtype=nil, isinmaintainperiod=nil)
          @InstanceId = instanceid
          @CLSTopicIds = clstopicids
          @LogType = logtype
          @IsInMaintainPeriod = isinmaintainperiod
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @CLSTopicIds = params['CLSTopicIds']
          @LogType = params['LogType']
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
        end
      end

      # DeleteCLSDelivery返回参数结构体
      class DeleteCLSDeliveryResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步任务id
        # @type TaskId: Integer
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

      # DeleteClusterDatabase请求参数结构体
      class DeleteClusterDatabaseRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param DbNames: 数据库名
        # @type DbNames: Array

        attr_accessor :ClusterId, :DbNames

        def initialize(clusterid=nil, dbnames=nil)
          @ClusterId = clusterid
          @DbNames = dbnames
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @DbNames = params['DbNames']
        end
      end

      # DeleteClusterDatabase返回参数结构体
      class DeleteClusterDatabaseResponse < TencentCloud::Common::AbstractModel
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

      # DeleteClusterPeriodScalePolicy请求参数结构体
      class DeleteClusterPeriodScalePolicyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param PolicyId: 策略ID
        # @type PolicyId: String

        attr_accessor :ClusterId, :PolicyId

        def initialize(clusterid=nil, policyid=nil)
          @ClusterId = clusterid
          @PolicyId = policyid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @PolicyId = params['PolicyId']
        end
      end

      # DeleteClusterPeriodScalePolicy返回参数结构体
      class DeleteClusterPeriodScalePolicyResponse < TencentCloud::Common::AbstractModel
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

      # DeleteClusterSaveBackup请求参数结构体
      class DeleteClusterSaveBackupRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param SaveBackupId: 保留备份文件ID，推荐使用
        # @type SaveBackupId: Integer

        attr_accessor :ClusterId, :SaveBackupId

        def initialize(clusterid=nil, savebackupid=nil)
          @ClusterId = clusterid
          @SaveBackupId = savebackupid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @SaveBackupId = params['SaveBackupId']
        end
      end

      # DeleteClusterSaveBackup返回参数结构体
      class DeleteClusterSaveBackupResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: Integer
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

      # DeleteLibraDBClusterAccounts请求参数结构体
      class DeleteLibraDBClusterAccountsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群id
        # @type ClusterId: String
        # @param Accounts: 账号
        # @type Accounts: Array

        attr_accessor :ClusterId, :Accounts

        def initialize(clusterid=nil, accounts=nil)
          @ClusterId = clusterid
          @Accounts = accounts
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Accounts'].nil?
            @Accounts = []
            params['Accounts'].each do |i|
              inputaccount_tmp = InputAccount.new
              inputaccount_tmp.deserialize(i)
              @Accounts << inputaccount_tmp
            end
          end
        end
      end

      # DeleteLibraDBClusterAccounts返回参数结构体
      class DeleteLibraDBClusterAccountsResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLibraDBCluster请求参数结构体
      class DeleteLibraDBClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群 ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DeleteLibraDBCluster返回参数结构体
      class DeleteLibraDBClusterResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: flow id
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteParamTemplate请求参数结构体
      class DeleteParamTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 参数模板ID
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteParamTemplate返回参数结构体
      class DeleteParamTemplateResponse < TencentCloud::Common::AbstractModel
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

      # 删除保险箱任务信息
      class DeleteVaultTask < TencentCloud::Common::AbstractModel
        # @param VaultId: 保险箱ID
        # @type VaultId: String
        # @param TaskId: 任务ID
        # @type TaskId: Integer

        attr_accessor :VaultId, :TaskId

        def initialize(vaultid=nil, taskid=nil)
          @VaultId = vaultid
          @TaskId = taskid
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @TaskId = params['TaskId']
        end
      end

      # DeleteVaults请求参数结构体
      class DeleteVaultsRequest < TencentCloud::Common::AbstractModel
        # @param VaultIds: 待删除的备份保险箱ID列表，不能为空，保险箱内必须已清空所有文件
        # @type VaultIds: Array

        attr_accessor :VaultIds

        def initialize(vaultids=nil)
          @VaultIds = vaultids
        end

        def deserialize(params)
          @VaultIds = params['VaultIds']
        end
      end

      # DeleteVaults返回参数结构体
      class DeleteVaultsResponse < TencentCloud::Common::AbstractModel
        # @param VaultTask: 删除任务列表，每个保险箱对应一个任务
        # @type VaultTask: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VaultTask, :RequestId

        def initialize(vaulttask=nil, requestid=nil)
          @VaultTask = vaulttask
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VaultTask'].nil?
            @VaultTask = []
            params['VaultTask'].each do |i|
              deletevaulttask_tmp = DeleteVaultTask.new
              deletevaulttask_tmp.deserialize(i)
              @VaultTask << deletevaulttask_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 日志投递信息
      class DeliverSummary < TencentCloud::Common::AbstractModel
        # @param DeliverType: 投递类型，store（存储类），mq（消息通道）
        # @type DeliverType: String
        # @param DeliverSubType: 投递子类型：cls，ckafka。
        # @type DeliverSubType: String
        # @param DeliverConsumer: 投递者
        # @type DeliverConsumer: String
        # @param DeliverConsumerName: 投递者名称
        # @type DeliverConsumerName: String
        # @param DeliverError: 投递异常错误
        # @type DeliverError: String

        attr_accessor :DeliverType, :DeliverSubType, :DeliverConsumer, :DeliverConsumerName, :DeliverError

        def initialize(delivertype=nil, deliversubtype=nil, deliverconsumer=nil, deliverconsumername=nil, delivererror=nil)
          @DeliverType = delivertype
          @DeliverSubType = deliversubtype
          @DeliverConsumer = deliverconsumer
          @DeliverConsumerName = deliverconsumername
          @DeliverError = delivererror
        end

        def deserialize(params)
          @DeliverType = params['DeliverType']
          @DeliverSubType = params['DeliverSubType']
          @DeliverConsumer = params['DeliverConsumer']
          @DeliverConsumerName = params['DeliverConsumerName']
          @DeliverError = params['DeliverError']
        end
      end

      # DescribeAccountAllGrantPrivileges请求参数结构体
      class DescribeAccountAllGrantPrivilegesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Account: 账号信息
        # @type Account: :class:`Tencentcloud::Cynosdb.v20190107.models.InputAccount`

        attr_accessor :ClusterId, :Account

        def initialize(clusterid=nil, account=nil)
          @ClusterId = clusterid
          @Account = account
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Account'].nil?
            @Account = InputAccount.new
            @Account.deserialize(params['Account'])
          end
        end
      end

      # DescribeAccountAllGrantPrivileges返回参数结构体
      class DescribeAccountAllGrantPrivilegesResponse < TencentCloud::Common::AbstractModel
        # @param PrivilegeStatements: 权限语句
        # @type PrivilegeStatements: Array
        # @param GlobalPrivileges: 全局权限
        # @type GlobalPrivileges: Array
        # @param DatabasePrivileges: 数据库权限
        # @type DatabasePrivileges: Array
        # @param TablePrivileges: 数据库表权限
        # @type TablePrivileges: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PrivilegeStatements, :GlobalPrivileges, :DatabasePrivileges, :TablePrivileges, :RequestId

        def initialize(privilegestatements=nil, globalprivileges=nil, databaseprivileges=nil, tableprivileges=nil, requestid=nil)
          @PrivilegeStatements = privilegestatements
          @GlobalPrivileges = globalprivileges
          @DatabasePrivileges = databaseprivileges
          @TablePrivileges = tableprivileges
          @RequestId = requestid
        end

        def deserialize(params)
          @PrivilegeStatements = params['PrivilegeStatements']
          @GlobalPrivileges = params['GlobalPrivileges']
          unless params['DatabasePrivileges'].nil?
            @DatabasePrivileges = []
            params['DatabasePrivileges'].each do |i|
              databaseprivileges_tmp = DatabasePrivileges.new
              databaseprivileges_tmp.deserialize(i)
              @DatabasePrivileges << databaseprivileges_tmp
            end
          end
          unless params['TablePrivileges'].nil?
            @TablePrivileges = []
            params['TablePrivileges'].each do |i|
              tableprivileges_tmp = TablePrivileges.new
              tableprivileges_tmp.deserialize(i)
              @TablePrivileges << tableprivileges_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAccountPrivileges请求参数结构体
      class DescribeAccountPrivilegesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param AccountName: 账户名
        # @type AccountName: String
        # @param Host: 主机
        # @type Host: String
        # @param Db: 数据库名。为*时，忽略Type/TableName，表示查询用户全局权限；不传时默认为*。
        # @type Db: String
        # @param Type: 指定数据库下的对象类型，可选"table"、"*"。不传时默认为*；Type为table时，必须指定TableName。
        # @type Type: String
        # @param TableName: 当Type="table"时，用来指定表名；Type为table时必填。
        # @type TableName: String

        attr_accessor :ClusterId, :AccountName, :Host, :Db, :Type, :TableName

        def initialize(clusterid=nil, accountname=nil, host=nil, db=nil, type=nil, tablename=nil)
          @ClusterId = clusterid
          @AccountName = accountname
          @Host = host
          @Db = db
          @Type = type
          @TableName = tablename
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @AccountName = params['AccountName']
          @Host = params['Host']
          @Db = params['Db']
          @Type = params['Type']
          @TableName = params['TableName']
        end
      end

      # DescribeAccountPrivileges返回参数结构体
      class DescribeAccountPrivilegesResponse < TencentCloud::Common::AbstractModel
        # @param Privileges: 权限列表，示例值为：["","select","update","delete","create","drop","references","index","alter","show_db","create_tmp_table","lock_tables","execute","create_view","show_view","create_routine","alter_routine","event","trigger"]
        # @type Privileges: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Privileges, :RequestId

        def initialize(privileges=nil, requestid=nil)
          @Privileges = privileges
          @RequestId = requestid
        end

        def deserialize(params)
          @Privileges = params['Privileges']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAccounts请求参数结构体
      class DescribeAccountsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param AccountNames: 需要过滤的账户列表
        # @type AccountNames: Array
        # @param DbType: 数据库类型，取值范围:
        # <li> MYSQL </li>
        # 该参数已废用
        # @type DbType: String
        # @param Hosts: 需要过滤的账户列表
        # @type Hosts: Array
        # @param Limit: 限制量
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param AccountRegular: 模糊匹配关键字(同时匹配AccountName和AccountHost，返回并集结果，支持正则)
        # @type AccountRegular: String

        attr_accessor :ClusterId, :AccountNames, :DbType, :Hosts, :Limit, :Offset, :AccountRegular

        def initialize(clusterid=nil, accountnames=nil, dbtype=nil, hosts=nil, limit=nil, offset=nil, accountregular=nil)
          @ClusterId = clusterid
          @AccountNames = accountnames
          @DbType = dbtype
          @Hosts = hosts
          @Limit = limit
          @Offset = offset
          @AccountRegular = accountregular
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @AccountNames = params['AccountNames']
          @DbType = params['DbType']
          @Hosts = params['Hosts']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @AccountRegular = params['AccountRegular']
        end
      end

      # DescribeAccounts返回参数结构体
      class DescribeAccountsResponse < TencentCloud::Common::AbstractModel
        # @param AccountSet: 数据库账号列表
        # @type AccountSet: Array
        # @param TotalCount: 账号总数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AccountSet, :TotalCount, :RequestId

        def initialize(accountset=nil, totalcount=nil, requestid=nil)
          @AccountSet = accountset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AccountSet'].nil?
            @AccountSet = []
            params['AccountSet'].each do |i|
              account_tmp = Account.new
              account_tmp.deserialize(i)
              @AccountSet << account_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditInstanceList请求参数结构体
      class DescribeAuditInstanceListRequest < TencentCloud::Common::AbstractModel
        # @param AuditSwitch: 实例审计开启的状态。1-已开启审计；0-未开启审计。
        # @type AuditSwitch: Integer
        # @param Filters: 查询实例列表的过滤条件。
        # @type Filters: Array
        # @param AuditMode: 实例的审计规则模式。1-规则审计；0-全审计。
        # @type AuditMode: Integer
        # @param Limit: 单次请求返回的数量。默认值为30，最大值为 100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认值为 0。
        # @type Offset: Integer

        attr_accessor :AuditSwitch, :Filters, :AuditMode, :Limit, :Offset

        def initialize(auditswitch=nil, filters=nil, auditmode=nil, limit=nil, offset=nil)
          @AuditSwitch = auditswitch
          @Filters = filters
          @AuditMode = auditmode
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @AuditSwitch = params['AuditSwitch']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              auditinstancefilters_tmp = AuditInstanceFilters.new
              auditinstancefilters_tmp.deserialize(i)
              @Filters << auditinstancefilters_tmp
            end
          end
          @AuditMode = params['AuditMode']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeAuditInstanceList返回参数结构体
      class DescribeAuditInstanceListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合查询条件的实例总数。
        # @type TotalCount: Integer
        # @param Items: 审计实例详细信息列表。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              instanceauditstatus_tmp = InstanceAuditStatus.new
              instanceauditstatus_tmp.deserialize(i)
              @Items << instanceauditstatus_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditLogFiles请求参数结构体
      class DescribeAuditLogFilesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Limit: 分页大小参数。默认值为 20，最小值为 1，最大值为 100。
        # @type Limit: Integer
        # @param Offset: 分页偏移量。
        # @type Offset: Integer
        # @param FileName: 审计日志文件名。
        # @type FileName: String

        attr_accessor :InstanceId, :Limit, :Offset, :FileName

        def initialize(instanceid=nil, limit=nil, offset=nil, filename=nil)
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
          @FileName = filename
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @FileName = params['FileName']
        end
      end

      # DescribeAuditLogFiles返回参数结构体
      class DescribeAuditLogFilesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的审计日志文件个数。
        # @type TotalCount: Integer
        # @param Items: 审计日志文件详情。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              auditlogfile_tmp = AuditLogFile.new
              auditlogfile_tmp.deserialize(i)
              @Items << auditlogfile_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditLogs请求参数结构体
      class DescribeAuditLogsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。</p>
        # @type InstanceId: String
        # @param StartTime: <p>开始时间，格式为：&quot;2017-07-12 10:29:20&quot;。</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，格式为：&quot;2017-07-12 10:29:20&quot;。</p>
        # @type EndTime: String
        # @param Order: <p>排序方式。支持值包括：&quot;ASC&quot; - 升序，&quot;DESC&quot; - 降序。</p>
        # @type Order: String
        # @param OrderBy: <p>排序字段。支持值包括：<br>&quot;timestamp&quot; - 时间戳；<br>&quot;affectRows&quot; - 影响行数；<br>&quot;execTime&quot; - 执行时间。</p>
        # @type OrderBy: String
        # @param Filter: <p>已废弃。</p>
        # @type Filter: :class:`Tencentcloud::Cynosdb.v20190107.models.AuditLogFilter`
        # @param Limit: <p>分页参数，单次返回的数据条数。默认值为100，最大值为100。</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移量。<br>说明：Limit 和 Offset 的取值之和需小于等于65536。</p>
        # @type Offset: Integer
        # @param LogFilter: <p>过滤条件。多个值之间是且的关系。</p>
        # @type LogFilter: Array

        attr_accessor :InstanceId, :StartTime, :EndTime, :Order, :OrderBy, :Filter, :Limit, :Offset, :LogFilter
        extend Gem::Deprecate
        deprecate :Filter, :none, 2026, 12
        deprecate :Filter=, :none, 2026, 12

        def initialize(instanceid=nil, starttime=nil, endtime=nil, order=nil, orderby=nil, filter=nil, limit=nil, offset=nil, logfilter=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @OrderBy = orderby
          @Filter = filter
          @Limit = limit
          @Offset = offset
          @LogFilter = logfilter
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @OrderBy = params['OrderBy']
          unless params['Filter'].nil?
            @Filter = AuditLogFilter.new
            @Filter.deserialize(params['Filter'])
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['LogFilter'].nil?
            @LogFilter = []
            params['LogFilter'].each do |i|
              instanceauditlogfilter_tmp = InstanceAuditLogFilter.new
              instanceauditlogfilter_tmp.deserialize(i)
              @LogFilter << instanceauditlogfilter_tmp
            end
          end
        end
      end

      # DescribeAuditLogs返回参数结构体
      class DescribeAuditLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的审计日志条数。</p>
        # @type TotalCount: Integer
        # @param Items: <p>审计日志详情。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              auditlog_tmp = AuditLog.new
              auditlog_tmp.deserialize(i)
              @Items << auditlog_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditRuleTemplates请求参数结构体
      class DescribeAuditRuleTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param RuleTemplateIds: 规则模板ID。
        # @type RuleTemplateIds: Array
        # @param RuleTemplateNames: 规则模板名称
        # @type RuleTemplateNames: Array
        # @param Limit: 单次请求返回的数量。默认值20。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认值为 0。
        # @type Offset: Integer
        # @param AlarmLevel: 告警等级。1-低风险，2-中风险，3-高风险。
        # @type AlarmLevel: Integer
        # @param AlarmPolicy: 告警策略。0-不告警，1-告警。
        # @type AlarmPolicy: Integer

        attr_accessor :RuleTemplateIds, :RuleTemplateNames, :Limit, :Offset, :AlarmLevel, :AlarmPolicy

        def initialize(ruletemplateids=nil, ruletemplatenames=nil, limit=nil, offset=nil, alarmlevel=nil, alarmpolicy=nil)
          @RuleTemplateIds = ruletemplateids
          @RuleTemplateNames = ruletemplatenames
          @Limit = limit
          @Offset = offset
          @AlarmLevel = alarmlevel
          @AlarmPolicy = alarmpolicy
        end

        def deserialize(params)
          @RuleTemplateIds = params['RuleTemplateIds']
          @RuleTemplateNames = params['RuleTemplateNames']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @AlarmLevel = params['AlarmLevel']
          @AlarmPolicy = params['AlarmPolicy']
        end
      end

      # DescribeAuditRuleTemplates返回参数结构体
      class DescribeAuditRuleTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合查询条件的实例总数。
        # @type TotalCount: Integer
        # @param Items: 规则模板详细信息列表。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              auditruletemplateinfo_tmp = AuditRuleTemplateInfo.new
              auditruletemplateinfo_tmp.deserialize(i)
              @Items << auditruletemplateinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditRuleWithInstanceIds请求参数结构体
      class DescribeAuditRuleWithInstanceIdsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: 实例ID。目前仅支持单个实例的查询。
        # @type InstanceIds: Array

        attr_accessor :InstanceIds

        def initialize(instanceids=nil)
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
        end
      end

      # DescribeAuditRuleWithInstanceIds返回参数结构体
      class DescribeAuditRuleWithInstanceIdsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 无
        # @type TotalCount: Integer
        # @param Items: 实例审计规则信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              instanceauditrule_tmp = InstanceAuditRule.new
              instanceauditrule_tmp.deserialize(i)
              @Items << instanceauditrule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupConfig请求参数结构体
      class DescribeBackupConfigRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeBackupConfig返回参数结构体
      class DescribeBackupConfigResponse < TencentCloud::Common::AbstractModel
        # @param BackupTimeBeg: <p>表示全备开始时间，[0-24*3600]， 如0:00, 1:00, 2:00 分别为 0，3600， 7200</p>
        # @type BackupTimeBeg: Integer
        # @param BackupTimeEnd: <p>表示全备开始时间，[0-24*3600]， 如0:00, 1:00, 2:00 分别为 0，3600， 7200</p>
        # @type BackupTimeEnd: Integer
        # @param ReserveDuration: <p>表示保留备份时长, 单位秒，超过该时间将被清理, 七天表示为3600<em>24</em>7=604800</p>
        # @type ReserveDuration: Integer
        # @param BackupFreq: <p>备份频率，长度为7的数组，分别对应周一到周日的备份方式，full-全量备份，increment-增量备份</p>
        # @type BackupFreq: Array
        # @param BackupType: <p>备份方式，logic-逻辑备份，snapshot-快照备份</p>
        # @type BackupType: String
        # @param LogicCrossRegionsConfigUpdateTime: <p>跨地域逻辑备份配置修改时间</p>
        # @type LogicCrossRegionsConfigUpdateTime: String
        # @param LogicBackupConfig: <p>自动逻辑备份配置</p>
        # @type LogicBackupConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.LogicBackupConfigInfo`
        # @param SnapshotSecondaryBackupConfig: <p>二级快照备份配置信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SnapshotSecondaryBackupConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.BackupConfigInfo`
        # @param SparseBackupConfig: <p>稀疏备份配置</p>
        # @type SparseBackupConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.SparseBackupConfigRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackupTimeBeg, :BackupTimeEnd, :ReserveDuration, :BackupFreq, :BackupType, :LogicCrossRegionsConfigUpdateTime, :LogicBackupConfig, :SnapshotSecondaryBackupConfig, :SparseBackupConfig, :RequestId

        def initialize(backuptimebeg=nil, backuptimeend=nil, reserveduration=nil, backupfreq=nil, backuptype=nil, logiccrossregionsconfigupdatetime=nil, logicbackupconfig=nil, snapshotsecondarybackupconfig=nil, sparsebackupconfig=nil, requestid=nil)
          @BackupTimeBeg = backuptimebeg
          @BackupTimeEnd = backuptimeend
          @ReserveDuration = reserveduration
          @BackupFreq = backupfreq
          @BackupType = backuptype
          @LogicCrossRegionsConfigUpdateTime = logiccrossregionsconfigupdatetime
          @LogicBackupConfig = logicbackupconfig
          @SnapshotSecondaryBackupConfig = snapshotsecondarybackupconfig
          @SparseBackupConfig = sparsebackupconfig
          @RequestId = requestid
        end

        def deserialize(params)
          @BackupTimeBeg = params['BackupTimeBeg']
          @BackupTimeEnd = params['BackupTimeEnd']
          @ReserveDuration = params['ReserveDuration']
          @BackupFreq = params['BackupFreq']
          @BackupType = params['BackupType']
          @LogicCrossRegionsConfigUpdateTime = params['LogicCrossRegionsConfigUpdateTime']
          unless params['LogicBackupConfig'].nil?
            @LogicBackupConfig = LogicBackupConfigInfo.new
            @LogicBackupConfig.deserialize(params['LogicBackupConfig'])
          end
          unless params['SnapshotSecondaryBackupConfig'].nil?
            @SnapshotSecondaryBackupConfig = BackupConfigInfo.new
            @SnapshotSecondaryBackupConfig.deserialize(params['SnapshotSecondaryBackupConfig'])
          end
          unless params['SparseBackupConfig'].nil?
            @SparseBackupConfig = SparseBackupConfigRsp.new
            @SparseBackupConfig.deserialize(params['SparseBackupConfig'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupDownloadRestriction请求参数结构体
      class DescribeBackupDownloadRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIds: 集群ID
        # @type ClusterIds: Array

        attr_accessor :ClusterIds

        def initialize(clusterids=nil)
          @ClusterIds = clusterids
        end

        def deserialize(params)
          @ClusterIds = params['ClusterIds']
        end
      end

      # DescribeBackupDownloadRestriction返回参数结构体
      class DescribeBackupDownloadRestrictionResponse < TencentCloud::Common::AbstractModel
        # @param BackupLimitClusterRestrictions: 集群备份下载限制
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackupLimitClusterRestrictions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackupLimitClusterRestrictions, :RequestId

        def initialize(backuplimitclusterrestrictions=nil, requestid=nil)
          @BackupLimitClusterRestrictions = backuplimitclusterrestrictions
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BackupLimitClusterRestrictions'].nil?
            @BackupLimitClusterRestrictions = []
            params['BackupLimitClusterRestrictions'].each do |i|
              backuplimitclusterrestriction_tmp = BackupLimitClusterRestriction.new
              backuplimitclusterrestriction_tmp.deserialize(i)
              @BackupLimitClusterRestrictions << backuplimitclusterrestriction_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupDownloadUrl请求参数结构体
      class DescribeBackupDownloadUrlRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param BackupId: <p>备份ID</p>
        # @type BackupId: Integer
        # @param DownloadRestriction: <p>备份下载来源限制条件</p>
        # @type DownloadRestriction: :class:`Tencentcloud::Cynosdb.v20190107.models.BackupLimitRestriction`

        attr_accessor :ClusterId, :BackupId, :DownloadRestriction

        def initialize(clusterid=nil, backupid=nil, downloadrestriction=nil)
          @ClusterId = clusterid
          @BackupId = backupid
          @DownloadRestriction = downloadrestriction
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @BackupId = params['BackupId']
          unless params['DownloadRestriction'].nil?
            @DownloadRestriction = BackupLimitRestriction.new
            @DownloadRestriction.deserialize(params['DownloadRestriction'])
          end
        end
      end

      # DescribeBackupDownloadUrl返回参数结构体
      class DescribeBackupDownloadUrlResponse < TencentCloud::Common::AbstractModel
        # @param DownloadUrl: <p>备份下载地址</p>
        # @type DownloadUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DownloadUrl, :RequestId

        def initialize(downloadurl=nil, requestid=nil)
          @DownloadUrl = downloadurl
          @RequestId = requestid
        end

        def deserialize(params)
          @DownloadUrl = params['DownloadUrl']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupDownloadUserRestriction请求参数结构体
      class DescribeBackupDownloadUserRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param OnlyUserRestriction: 是否只查询用户级别下载限制，true-是，false-否
        # @type OnlyUserRestriction: Boolean

        attr_accessor :Limit, :Offset, :OnlyUserRestriction

        def initialize(limit=nil, offset=nil, onlyuserrestriction=nil)
          @Limit = limit
          @Offset = offset
          @OnlyUserRestriction = onlyuserrestriction
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OnlyUserRestriction = params['OnlyUserRestriction']
        end
      end

      # DescribeBackupDownloadUserRestriction返回参数结构体
      class DescribeBackupDownloadUserRestrictionResponse < TencentCloud::Common::AbstractModel
        # @param BackupLimitClusterRestrictions: 集群备份下载限制信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackupLimitClusterRestrictions: Array
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackupLimitClusterRestrictions, :TotalCount, :RequestId

        def initialize(backuplimitclusterrestrictions=nil, totalcount=nil, requestid=nil)
          @BackupLimitClusterRestrictions = backuplimitclusterrestrictions
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BackupLimitClusterRestrictions'].nil?
            @BackupLimitClusterRestrictions = []
            params['BackupLimitClusterRestrictions'].each do |i|
              backuplimitclusterrestriction_tmp = BackupLimitClusterRestriction.new
              backuplimitclusterrestriction_tmp.deserialize(i)
              @BackupLimitClusterRestrictions << backuplimitclusterrestriction_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupListByVaultItem
      class DescribeBackupListByVaultItem < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String
        # @param ClusterName: <p>集群name</p>
        # @type ClusterName: String
        # @param BackupFileInfo: <p>备份信息</p>
        # @type BackupFileInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.BackupFileInfo`

        attr_accessor :ClusterId, :ClusterName, :BackupFileInfo

        def initialize(clusterid=nil, clustername=nil, backupfileinfo=nil)
          @ClusterId = clusterid
          @ClusterName = clustername
          @BackupFileInfo = backupfileinfo
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          unless params['BackupFileInfo'].nil?
            @BackupFileInfo = BackupFileInfo.new
            @BackupFileInfo.deserialize(params['BackupFileInfo'])
          end
        end
      end

      # DescribeBackupListByVault请求参数结构体
      class DescribeBackupListByVaultRequest < TencentCloud::Common::AbstractModel
        # @param VaultId: 保险箱ID，长度必须大于0
        # @type VaultId: String
        # @param BackupIds: 备份文件ID列表，用于筛选特定备份
        # @type BackupIds: Array
        # @param ClusterId: 集群ID，用于筛选特定集群的备份
        # @type ClusterId: String
        # @param BackupNames: 备份名称列表，用于精确匹配筛选
        # @type BackupNames: Array
        # @param FileNames: 文件名称列表，用于精确匹配筛选
        # @type FileNames: Array
        # @param Limit: 分页数量，取值范围：(0, 100]，默认100
        # @type Limit: Integer
        # @param Offset: 分页偏移量，取值范围：[0, INF)，默认0
        # @type Offset: Integer
        # @param OrderBy: 排序字段，可选值：VaultId, VaultName, BackupSaveSeconds, LockedTime, CreateTime, UpdateTime，默认createTime
        # @type OrderBy: String
        # @param OrderByType: 排序方式，可选值：desc, asc, DESC, ASC，默认desc
        # @type OrderByType: String
        # @param Status: 状态
        # @type Status: String

        attr_accessor :VaultId, :BackupIds, :ClusterId, :BackupNames, :FileNames, :Limit, :Offset, :OrderBy, :OrderByType, :Status

        def initialize(vaultid=nil, backupids=nil, clusterid=nil, backupnames=nil, filenames=nil, limit=nil, offset=nil, orderby=nil, orderbytype=nil, status=nil)
          @VaultId = vaultid
          @BackupIds = backupids
          @ClusterId = clusterid
          @BackupNames = backupnames
          @FileNames = filenames
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Status = status
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @BackupIds = params['BackupIds']
          @ClusterId = params['ClusterId']
          @BackupNames = params['BackupNames']
          @FileNames = params['FileNames']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          @Status = params['Status']
        end
      end

      # DescribeBackupListByVault返回参数结构体
      class DescribeBackupListByVaultResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的备份文件总数
        # @type TotalCount: Integer
        # @param BackupList: 备份文件列表
        # @type BackupList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :BackupList, :RequestId

        def initialize(totalcount=nil, backuplist=nil, requestid=nil)
          @TotalCount = totalcount
          @BackupList = backuplist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['BackupList'].nil?
            @BackupList = []
            params['BackupList'].each do |i|
              describebackuplistbyvaultitem_tmp = DescribeBackupListByVaultItem.new
              describebackuplistbyvaultitem_tmp.deserialize(i)
              @BackupList << describebackuplistbyvaultitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupList请求参数结构体
      class DescribeBackupListRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param Limit: 返回数量，取值范围(0,100]
        # @type Limit: Integer
        # @param Offset: 记录偏移量，取值范围[0,INF)
        # @type Offset: Integer
        # @param DbType: 数据库类型，取值范围:
        # <li> MYSQL </li>
        # @type DbType: String
        # @param BackupIds: 备份ID
        # @type BackupIds: Array
        # @param BackupType: 备份类型，可选值：snapshot，快照备份； logic，逻辑备份
        # @type BackupType: String
        # @param BackupMethod: 备份方式，可选值：auto，自动备份；manual，手动备份
        # @type BackupMethod: String
        # @param SnapShotType: 快照类型，可选值：full，全量；increment，增量
        # @type SnapShotType: String
        # @param StartTime: 备份开始时间
        # @type StartTime: String
        # @param EndTime: 备份结束时间
        # @type EndTime: String
        # @param FileNames: 备份文件名，模糊查询
        # @type FileNames: Array
        # @param BackupNames: 备份备注名，模糊查询
        # @type BackupNames: Array
        # @param SnapshotIdList: 快照备份Id列表
        # @type SnapshotIdList: Array
        # @param BackupRegion: 备份地域
        # @type BackupRegion: String
        # @param IsCrossRegionsBackup: 是否跨地域备份
        # @type IsCrossRegionsBackup: String
        # @param BackupStatus: 需要查询的状态
        # @type BackupStatus: Array

        attr_accessor :ClusterId, :Limit, :Offset, :DbType, :BackupIds, :BackupType, :BackupMethod, :SnapShotType, :StartTime, :EndTime, :FileNames, :BackupNames, :SnapshotIdList, :BackupRegion, :IsCrossRegionsBackup, :BackupStatus

        def initialize(clusterid=nil, limit=nil, offset=nil, dbtype=nil, backupids=nil, backuptype=nil, backupmethod=nil, snapshottype=nil, starttime=nil, endtime=nil, filenames=nil, backupnames=nil, snapshotidlist=nil, backupregion=nil, iscrossregionsbackup=nil, backupstatus=nil)
          @ClusterId = clusterid
          @Limit = limit
          @Offset = offset
          @DbType = dbtype
          @BackupIds = backupids
          @BackupType = backuptype
          @BackupMethod = backupmethod
          @SnapShotType = snapshottype
          @StartTime = starttime
          @EndTime = endtime
          @FileNames = filenames
          @BackupNames = backupnames
          @SnapshotIdList = snapshotidlist
          @BackupRegion = backupregion
          @IsCrossRegionsBackup = iscrossregionsbackup
          @BackupStatus = backupstatus
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @DbType = params['DbType']
          @BackupIds = params['BackupIds']
          @BackupType = params['BackupType']
          @BackupMethod = params['BackupMethod']
          @SnapShotType = params['SnapShotType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @FileNames = params['FileNames']
          @BackupNames = params['BackupNames']
          @SnapshotIdList = params['SnapshotIdList']
          @BackupRegion = params['BackupRegion']
          @IsCrossRegionsBackup = params['IsCrossRegionsBackup']
          @BackupStatus = params['BackupStatus']
        end
      end

      # DescribeBackupList返回参数结构体
      class DescribeBackupListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总共备份文件个数
        # @type TotalCount: Integer
        # @param BackupList: 备份文件列表
        # @type BackupList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :BackupList, :RequestId

        def initialize(totalcount=nil, backuplist=nil, requestid=nil)
          @TotalCount = totalcount
          @BackupList = backuplist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['BackupList'].nil?
            @BackupList = []
            params['BackupList'].each do |i|
              backupfileinfo_tmp = BackupFileInfo.new
              backupfileinfo_tmp.deserialize(i)
              @BackupList << backupfileinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupOverview请求参数结构体
      class DescribeBackupOverviewRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeBackupOverview返回参数结构体
      class DescribeBackupOverviewResponse < TencentCloud::Common::AbstractModel
        # @param BackupTotalVolume: 备份总容量
        # @type BackupTotalVolume: Float
        # @param BackupSnapshotVolume: 备份快照容量
        # @type BackupSnapshotVolume: Float
        # @param BackupLogicVolume: 备份逻辑容量
        # @type BackupLogicVolume: Float
        # @param LogTotalVolume: 日志总容量
        # @type LogTotalVolume: Float
        # @param LogBinlogVolume: 日志binlog容量
        # @type LogBinlogVolume: Float
        # @param LogRedoLogVolume: 日志redolog容量
        # @type LogRedoLogVolume: Float
        # @param CrossTotalVolume: 跨地域备份总容量
        # @type CrossTotalVolume: Float
        # @param CrossRegionBackupVolume: 跨地域备份容量
        # @type CrossRegionBackupVolume: Float
        # @param CrossRegionLogVolume: 跨地域日志容量
        # @type CrossRegionLogVolume: Float
        # @param BackupVolumeInfos: 备份容量详情
        # @type BackupVolumeInfos: Array
        # @param CrossRegionBackupVolumeInfos: 跨地域备份容量详情
        # @type CrossRegionBackupVolumeInfos: Array
        # @param CrossRegions: 跨地域信息
        # @type CrossRegions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackupTotalVolume, :BackupSnapshotVolume, :BackupLogicVolume, :LogTotalVolume, :LogBinlogVolume, :LogRedoLogVolume, :CrossTotalVolume, :CrossRegionBackupVolume, :CrossRegionLogVolume, :BackupVolumeInfos, :CrossRegionBackupVolumeInfos, :CrossRegions, :RequestId

        def initialize(backuptotalvolume=nil, backupsnapshotvolume=nil, backuplogicvolume=nil, logtotalvolume=nil, logbinlogvolume=nil, logredologvolume=nil, crosstotalvolume=nil, crossregionbackupvolume=nil, crossregionlogvolume=nil, backupvolumeinfos=nil, crossregionbackupvolumeinfos=nil, crossregions=nil, requestid=nil)
          @BackupTotalVolume = backuptotalvolume
          @BackupSnapshotVolume = backupsnapshotvolume
          @BackupLogicVolume = backuplogicvolume
          @LogTotalVolume = logtotalvolume
          @LogBinlogVolume = logbinlogvolume
          @LogRedoLogVolume = logredologvolume
          @CrossTotalVolume = crosstotalvolume
          @CrossRegionBackupVolume = crossregionbackupvolume
          @CrossRegionLogVolume = crossregionlogvolume
          @BackupVolumeInfos = backupvolumeinfos
          @CrossRegionBackupVolumeInfos = crossregionbackupvolumeinfos
          @CrossRegions = crossregions
          @RequestId = requestid
        end

        def deserialize(params)
          @BackupTotalVolume = params['BackupTotalVolume']
          @BackupSnapshotVolume = params['BackupSnapshotVolume']
          @BackupLogicVolume = params['BackupLogicVolume']
          @LogTotalVolume = params['LogTotalVolume']
          @LogBinlogVolume = params['LogBinlogVolume']
          @LogRedoLogVolume = params['LogRedoLogVolume']
          @CrossTotalVolume = params['CrossTotalVolume']
          @CrossRegionBackupVolume = params['CrossRegionBackupVolume']
          @CrossRegionLogVolume = params['CrossRegionLogVolume']
          unless params['BackupVolumeInfos'].nil?
            @BackupVolumeInfos = []
            params['BackupVolumeInfos'].each do |i|
              backupvolumeinfo_tmp = BackupVolumeInfo.new
              backupvolumeinfo_tmp.deserialize(i)
              @BackupVolumeInfos << backupvolumeinfo_tmp
            end
          end
          unless params['CrossRegionBackupVolumeInfos'].nil?
            @CrossRegionBackupVolumeInfos = []
            params['CrossRegionBackupVolumeInfos'].each do |i|
              backupvolumeinfo_tmp = BackupVolumeInfo.new
              backupvolumeinfo_tmp.deserialize(i)
              @CrossRegionBackupVolumeInfos << backupvolumeinfo_tmp
            end
          end
          @CrossRegions = params['CrossRegions']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBinlogConfig请求参数结构体
      class DescribeBinlogConfigRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeBinlogConfig返回参数结构体
      class DescribeBinlogConfigResponse < TencentCloud::Common::AbstractModel
        # @param BinlogCrossRegionsConfigUpdateTime: Binlog跨地域配置更新时间
        # @type BinlogCrossRegionsConfigUpdateTime: String
        # @param BinlogConfig: Binlog配置信息
        # @type BinlogConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.BinlogConfigInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BinlogCrossRegionsConfigUpdateTime, :BinlogConfig, :RequestId

        def initialize(binlogcrossregionsconfigupdatetime=nil, binlogconfig=nil, requestid=nil)
          @BinlogCrossRegionsConfigUpdateTime = binlogcrossregionsconfigupdatetime
          @BinlogConfig = binlogconfig
          @RequestId = requestid
        end

        def deserialize(params)
          @BinlogCrossRegionsConfigUpdateTime = params['BinlogCrossRegionsConfigUpdateTime']
          unless params['BinlogConfig'].nil?
            @BinlogConfig = BinlogConfigInfo.new
            @BinlogConfig.deserialize(params['BinlogConfig'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBinlogDownloadUrl请求参数结构体
      class DescribeBinlogDownloadUrlRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param BinlogId: <p>Binlog文件ID</p>
        # @type BinlogId: Integer
        # @param DownloadRestriction: <p>备份下载来源限制条件</p>
        # @type DownloadRestriction: :class:`Tencentcloud::Cynosdb.v20190107.models.BackupLimitRestriction`

        attr_accessor :ClusterId, :BinlogId, :DownloadRestriction

        def initialize(clusterid=nil, binlogid=nil, downloadrestriction=nil)
          @ClusterId = clusterid
          @BinlogId = binlogid
          @DownloadRestriction = downloadrestriction
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @BinlogId = params['BinlogId']
          unless params['DownloadRestriction'].nil?
            @DownloadRestriction = BackupLimitRestriction.new
            @DownloadRestriction.deserialize(params['DownloadRestriction'])
          end
        end
      end

      # DescribeBinlogDownloadUrl返回参数结构体
      class DescribeBinlogDownloadUrlResponse < TencentCloud::Common::AbstractModel
        # @param DownloadUrl: <p>下载地址</p>
        # @type DownloadUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DownloadUrl, :RequestId

        def initialize(downloadurl=nil, requestid=nil)
          @DownloadUrl = downloadurl
          @RequestId = requestid
        end

        def deserialize(params)
          @DownloadUrl = params['DownloadUrl']
          @RequestId = params['RequestId']
        end
      end

      # binlog备份信息
      class DescribeBinlogListByVaultItem < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ClusterName: <p>集群名称</p>
        # @type ClusterName: String
        # @param BinlogFileInfo: <p>Binlog文件信息</p>
        # @type BinlogFileInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.BinlogItem`

        attr_accessor :ClusterId, :ClusterName, :BinlogFileInfo

        def initialize(clusterid=nil, clustername=nil, binlogfileinfo=nil)
          @ClusterId = clusterid
          @ClusterName = clustername
          @BinlogFileInfo = binlogfileinfo
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          unless params['BinlogFileInfo'].nil?
            @BinlogFileInfo = BinlogItem.new
            @BinlogFileInfo.deserialize(params['BinlogFileInfo'])
          end
        end
      end

      # DescribeBinlogListByVault请求参数结构体
      class DescribeBinlogListByVaultRequest < TencentCloud::Common::AbstractModel
        # @param VaultId: 保险箱ID
        # @type VaultId: String
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param BackupIds: 备份ID列表
        # @type BackupIds: Array
        # @param BackupNames: 备份名称列表
        # @type BackupNames: Array
        # @param FileNames: 文件名列表
        # @type FileNames: Array
        # @param Limit: 返回数量，范围: (0, 100]，默认100
        # @type Limit: Integer
        # @param Offset: 偏移量，范围: [0, INF)，默认0
        # @type Offset: Integer
        # @param OrderBy: 排序字段，可选值: VaultId, VaultName, BackupSaveSeconds, LockedTime, CreateTime, UpdateTime，默认createTime
        # @type OrderBy: String
        # @param OrderByType: 排序方式，可选值: desc, asc, DESC, ASC，默认desc
        # @type OrderByType: String
        # @param Status: 状态
        # @type Status: String

        attr_accessor :VaultId, :ClusterId, :BackupIds, :BackupNames, :FileNames, :Limit, :Offset, :OrderBy, :OrderByType, :Status

        def initialize(vaultid=nil, clusterid=nil, backupids=nil, backupnames=nil, filenames=nil, limit=nil, offset=nil, orderby=nil, orderbytype=nil, status=nil)
          @VaultId = vaultid
          @ClusterId = clusterid
          @BackupIds = backupids
          @BackupNames = backupnames
          @FileNames = filenames
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Status = status
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @ClusterId = params['ClusterId']
          @BackupIds = params['BackupIds']
          @BackupNames = params['BackupNames']
          @FileNames = params['FileNames']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          @Status = params['Status']
        end
      end

      # DescribeBinlogListByVault返回参数结构体
      class DescribeBinlogListByVaultResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数量
        # @type TotalCount: Integer
        # @param BinlogList: Binlog文件列表
        # @type BinlogList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :BinlogList, :RequestId

        def initialize(totalcount=nil, binloglist=nil, requestid=nil)
          @TotalCount = totalcount
          @BinlogList = binloglist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['BinlogList'].nil?
            @BinlogList = []
            params['BinlogList'].each do |i|
              describebinloglistbyvaultitem_tmp = DescribeBinlogListByVaultItem.new
              describebinloglistbyvaultitem_tmp.deserialize(i)
              @BinlogList << describebinloglistbyvaultitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBinlogSaveDays请求参数结构体
      class DescribeBinlogSaveDaysRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeBinlogSaveDays返回参数结构体
      class DescribeBinlogSaveDaysResponse < TencentCloud::Common::AbstractModel
        # @param BinlogSaveDays: Binlog保留天数
        # @type BinlogSaveDays: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BinlogSaveDays, :RequestId

        def initialize(binlogsavedays=nil, requestid=nil)
          @BinlogSaveDays = binlogsavedays
          @RequestId = requestid
        end

        def deserialize(params)
          @BinlogSaveDays = params['BinlogSaveDays']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBinlogs请求参数结构体
      class DescribeBinlogsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 限制条数，默认值为20
        # @type Limit: Integer

        attr_accessor :ClusterId, :StartTime, :EndTime, :Offset, :Limit

        def initialize(clusterid=nil, starttime=nil, endtime=nil, offset=nil, limit=nil)
          @ClusterId = clusterid
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeBinlogs返回参数结构体
      class DescribeBinlogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 记录总条数
        # @type TotalCount: Integer
        # @param Binlogs: Binlog列表
        # @type Binlogs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Binlogs, :RequestId

        def initialize(totalcount=nil, binlogs=nil, requestid=nil)
          @TotalCount = totalcount
          @Binlogs = binlogs
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Binlogs'].nil?
            @Binlogs = []
            params['Binlogs'].each do |i|
              binlogitem_tmp = BinlogItem.new
              binlogitem_tmp.deserialize(i)
              @Binlogs << binlogitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeChangedParamsAfterUpgrade请求参数结构体
      class DescribeChangedParamsAfterUpgradeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID
        # @type InstanceId: String
        # @param DstCpu: 变配后的CPU
        # @type DstCpu: Integer
        # @param DstMem: 变配后的MEM，单位G
        # @type DstMem: Integer

        attr_accessor :InstanceId, :DstCpu, :DstMem

        def initialize(instanceid=nil, dstcpu=nil, dstmem=nil)
          @InstanceId = instanceid
          @DstCpu = dstcpu
          @DstMem = dstmem
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @DstCpu = params['DstCpu']
          @DstMem = params['DstMem']
        end
      end

      # DescribeChangedParamsAfterUpgrade返回参数结构体
      class DescribeChangedParamsAfterUpgradeResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 参数个数
        # @type TotalCount: Integer
        # @param Items: 实例参数列表
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              paramiteminfo_tmp = ParamItemInfo.new
              paramiteminfo_tmp.deserialize(i)
              @Items << paramiteminfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterDatabaseTables请求参数结构体
      class DescribeClusterDatabaseTablesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Db: 数据库名
        # @type Db: String
        # @param Offset: 偏移
        # @type Offset: Integer
        # @param Limit: 个数
        # @type Limit: Integer
        # @param TableType: 数据表类型。
        # "view"表示只返回 view，"base_table" 表示只返回基本表，"all" 表示返回 view 和表。默认为 all。
        # @type TableType: String

        attr_accessor :ClusterId, :Db, :Offset, :Limit, :TableType

        def initialize(clusterid=nil, db=nil, offset=nil, limit=nil, tabletype=nil)
          @ClusterId = clusterid
          @Db = db
          @Offset = offset
          @Limit = limit
          @TableType = tabletype
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Db = params['Db']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @TableType = params['TableType']
        end
      end

      # DescribeClusterDatabaseTables返回参数结构体
      class DescribeClusterDatabaseTablesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param Offset: 分页偏移
        # @type Offset: Integer
        # @param Limit: 分页限制数量
        # @type Limit: Integer
        # @param Tables: 数据库表列表
        # @type Tables: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Offset, :Limit, :Tables, :RequestId

        def initialize(totalcount=nil, offset=nil, limit=nil, tables=nil, requestid=nil)
          @TotalCount = totalcount
          @Offset = offset
          @Limit = limit
          @Tables = tables
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Tables = params['Tables']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterDatabases请求参数结构体
      class DescribeClusterDatabasesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String
        # @param FuzzyDBNames: <p>DB库名（支持模糊匹配）</p>
        # @type FuzzyDBNames: Array
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer
        # @param Limit: <p>分页限制数量</p>
        # @type Limit: Integer

        attr_accessor :ClusterId, :FuzzyDBNames, :Offset, :Limit

        def initialize(clusterid=nil, fuzzydbnames=nil, offset=nil, limit=nil)
          @ClusterId = clusterid
          @FuzzyDBNames = fuzzydbnames
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @FuzzyDBNames = params['FuzzyDBNames']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeClusterDatabases返回参数结构体
      class DescribeClusterDatabasesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总条数</p>
        # @type TotalCount: Integer
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer
        # @param Databases: <p>数据库列表</p>
        # @type Databases: Array
        # @param Limit: <p>分页限制数</p>
        # @type Limit: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Offset, :Databases, :Limit, :RequestId

        def initialize(totalcount=nil, offset=nil, databases=nil, limit=nil, requestid=nil)
          @TotalCount = totalcount
          @Offset = offset
          @Databases = databases
          @Limit = limit
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @Offset = params['Offset']
          @Databases = params['Databases']
          @Limit = params['Limit']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterDetailDatabases请求参数结构体
      class DescribeClusterDetailDatabasesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param Offset: <p>偏移量，默认0</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认20,最大100</p>
        # @type Limit: Integer
        # @param DbName: <p>数据库名称，通过该字段进行子串匹配</p>
        # @type DbName: String

        attr_accessor :ClusterId, :Offset, :Limit, :DbName

        def initialize(clusterid=nil, offset=nil, limit=nil, dbname=nil)
          @ClusterId = clusterid
          @Offset = offset
          @Limit = limit
          @DbName = dbname
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @DbName = params['DbName']
        end
      end

      # DescribeClusterDetailDatabases返回参数结构体
      class DescribeClusterDetailDatabasesResponse < TencentCloud::Common::AbstractModel
        # @param DbInfos: <p>数据库信息</p>
        # @type DbInfos: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DbInfos, :TotalCount, :RequestId

        def initialize(dbinfos=nil, totalcount=nil, requestid=nil)
          @DbInfos = dbinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DbInfos'].nil?
            @DbInfos = []
            params['DbInfos'].each do |i|
              dbinfo_tmp = DbInfo.new
              dbinfo_tmp.deserialize(i)
              @DbInfos << dbinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterDetail请求参数结构体
      class DescribeClusterDetailRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群Id</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterDetail返回参数结构体
      class DescribeClusterDetailResponse < TencentCloud::Common::AbstractModel
        # @param Detail: <p>集群详细信息</p>
        # @type Detail: :class:`Tencentcloud::Cynosdb.v20190107.models.CynosdbClusterDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Detail, :RequestId

        def initialize(detail=nil, requestid=nil)
          @Detail = detail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Detail'].nil?
            @Detail = CynosdbClusterDetail.new
            @Detail.deserialize(params['Detail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterInstanceGroups请求参数结构体
      class DescribeClusterInstanceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterInstanceGroups返回参数结构体
      class DescribeClusterInstanceGroupsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例组个数
        # @type TotalCount: Integer
        # @param InstanceGroupInfoList: 实例组列表
        # @type InstanceGroupInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceGroupInfoList, :RequestId

        def initialize(totalcount=nil, instancegroupinfolist=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceGroupInfoList = instancegroupinfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceGroupInfoList'].nil?
            @InstanceGroupInfoList = []
            params['InstanceGroupInfoList'].each do |i|
              cynosdbinstancegroup_tmp = CynosdbInstanceGroup.new
              cynosdbinstancegroup_tmp.deserialize(i)
              @InstanceGroupInfoList << cynosdbinstancegroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterInstanceGrps请求参数结构体
      class DescribeClusterInstanceGrpsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterInstanceGrps返回参数结构体
      class DescribeClusterInstanceGrpsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例组个数
        # @type TotalCount: Integer
        # @param InstanceGrpInfoList: 实例组列表
        # @type InstanceGrpInfoList: Array
        # @param InstanceGroupInfoList: 实例组列表
        # @type InstanceGroupInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceGrpInfoList, :InstanceGroupInfoList, :RequestId
        extend Gem::Deprecate
        deprecate :InstanceGrpInfoList, :none, 2026, 12
        deprecate :InstanceGrpInfoList=, :none, 2026, 12

        def initialize(totalcount=nil, instancegrpinfolist=nil, instancegroupinfolist=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceGrpInfoList = instancegrpinfolist
          @InstanceGroupInfoList = instancegroupinfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceGrpInfoList'].nil?
            @InstanceGrpInfoList = []
            params['InstanceGrpInfoList'].each do |i|
              cynosdbinstancegrp_tmp = CynosdbInstanceGrp.new
              cynosdbinstancegrp_tmp.deserialize(i)
              @InstanceGrpInfoList << cynosdbinstancegrp_tmp
            end
          end
          unless params['InstanceGroupInfoList'].nil?
            @InstanceGroupInfoList = []
            params['InstanceGroupInfoList'].each do |i|
              cynosdbinstancegroup_tmp = CynosdbInstanceGroup.new
              cynosdbinstancegroup_tmp.deserialize(i)
              @InstanceGroupInfoList << cynosdbinstancegroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterLevels请求参数结构体
      class DescribeClusterLevelsRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区</p>
        # @type Zone: String

        attr_accessor :Zone

        def initialize(zone=nil)
          @Zone = zone
        end

        def deserialize(params)
          @Zone = params['Zone']
        end
      end

      # DescribeClusterLevels返回参数结构体
      class DescribeClusterLevelsResponse < TencentCloud::Common::AbstractModel
        # @param LevelList: <p>集群类型列表</p>
        # @type LevelList: Array
        # @param Zones: <p>专区列表</p>
        # @type Zones: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LevelList, :Zones, :RequestId

        def initialize(levellist=nil, zones=nil, requestid=nil)
          @LevelList = levellist
          @Zones = zones
          @RequestId = requestid
        end

        def deserialize(params)
          @LevelList = params['LevelList']
          @Zones = params['Zones']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterParamLogs请求参数结构体
      class DescribeClusterParamLogsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIds: 实例ID列表，用来记录具体操作哪些实例
        # @type InstanceIds: Array
        # @param OrderBy: 排序字段，定义在回返结果的基于哪个字段进行排序
        # @type OrderBy: String
        # @param OrderByType: 定义具体的排序规则，限定为desc,asc,DESC,ASC其中之一
        # @type OrderByType: String
        # @param Limit: 返回数量，默认为 20，取值范围为(0,100]
        # @type Limit: Integer
        # @param Offset: 记录偏移量，默认值为0，取值范围为[0,INF)
        # @type Offset: Integer

        attr_accessor :ClusterId, :InstanceIds, :OrderBy, :OrderByType, :Limit, :Offset

        def initialize(clusterid=nil, instanceids=nil, orderby=nil, orderbytype=nil, limit=nil, offset=nil)
          @ClusterId = clusterid
          @InstanceIds = instanceids
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIds = params['InstanceIds']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeClusterParamLogs返回参数结构体
      class DescribeClusterParamLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 记录总数
        # @type TotalCount: Integer
        # @param ClusterParamLogs: 参数修改记录
        # @type ClusterParamLogs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ClusterParamLogs, :RequestId

        def initialize(totalcount=nil, clusterparamlogs=nil, requestid=nil)
          @TotalCount = totalcount
          @ClusterParamLogs = clusterparamlogs
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ClusterParamLogs'].nil?
            @ClusterParamLogs = []
            params['ClusterParamLogs'].each do |i|
              clusterparammodifylog_tmp = ClusterParamModifyLog.new
              clusterparammodifylog_tmp.deserialize(i)
              @ClusterParamLogs << clusterparammodifylog_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterParams请求参数结构体
      class DescribeClusterParamsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ParamName: 参数名字
        # @type ParamName: String
        # @param IsGlobal: 是否为全局参数
        # @type IsGlobal: String

        attr_accessor :ClusterId, :ParamName, :IsGlobal

        def initialize(clusterid=nil, paramname=nil, isglobal=nil)
          @ClusterId = clusterid
          @ParamName = paramname
          @IsGlobal = isglobal
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ParamName = params['ParamName']
          @IsGlobal = params['IsGlobal']
        end
      end

      # DescribeClusterParams返回参数结构体
      class DescribeClusterParamsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 参数个数
        # @type TotalCount: Integer
        # @param Items: 实例参数列表
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              paraminfo_tmp = ParamInfo.new
              paraminfo_tmp.deserialize(i)
              @Items << paraminfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterPasswordComplexity请求参数结构体
      class DescribeClusterPasswordComplexityRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterPasswordComplexity返回参数结构体
      class DescribeClusterPasswordComplexityResponse < TencentCloud::Common::AbstractModel
        # @param ValidatePasswordDictionary: 数据字典参数
        # @type ValidatePasswordDictionary: :class:`Tencentcloud::Cynosdb.v20190107.models.ParamInfo`
        # @param ValidatePasswordLength: 密码长度
        # @type ValidatePasswordLength: :class:`Tencentcloud::Cynosdb.v20190107.models.ParamInfo`
        # @param ValidatePasswordMixedCaseCount: 大小写敏感字符个数
        # @type ValidatePasswordMixedCaseCount: :class:`Tencentcloud::Cynosdb.v20190107.models.ParamInfo`
        # @param ValidatePasswordNumberCount: 数字个数
        # @type ValidatePasswordNumberCount: :class:`Tencentcloud::Cynosdb.v20190107.models.ParamInfo`
        # @param ValidatePasswordPolicy: 密码等级
        # @type ValidatePasswordPolicy: :class:`Tencentcloud::Cynosdb.v20190107.models.ParamInfo`
        # @param ValidatePasswordSpecialCharCount: 特殊字符个数
        # @type ValidatePasswordSpecialCharCount: :class:`Tencentcloud::Cynosdb.v20190107.models.ParamInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ValidatePasswordDictionary, :ValidatePasswordLength, :ValidatePasswordMixedCaseCount, :ValidatePasswordNumberCount, :ValidatePasswordPolicy, :ValidatePasswordSpecialCharCount, :RequestId

        def initialize(validatepassworddictionary=nil, validatepasswordlength=nil, validatepasswordmixedcasecount=nil, validatepasswordnumbercount=nil, validatepasswordpolicy=nil, validatepasswordspecialcharcount=nil, requestid=nil)
          @ValidatePasswordDictionary = validatepassworddictionary
          @ValidatePasswordLength = validatepasswordlength
          @ValidatePasswordMixedCaseCount = validatepasswordmixedcasecount
          @ValidatePasswordNumberCount = validatepasswordnumbercount
          @ValidatePasswordPolicy = validatepasswordpolicy
          @ValidatePasswordSpecialCharCount = validatepasswordspecialcharcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ValidatePasswordDictionary'].nil?
            @ValidatePasswordDictionary = ParamInfo.new
            @ValidatePasswordDictionary.deserialize(params['ValidatePasswordDictionary'])
          end
          unless params['ValidatePasswordLength'].nil?
            @ValidatePasswordLength = ParamInfo.new
            @ValidatePasswordLength.deserialize(params['ValidatePasswordLength'])
          end
          unless params['ValidatePasswordMixedCaseCount'].nil?
            @ValidatePasswordMixedCaseCount = ParamInfo.new
            @ValidatePasswordMixedCaseCount.deserialize(params['ValidatePasswordMixedCaseCount'])
          end
          unless params['ValidatePasswordNumberCount'].nil?
            @ValidatePasswordNumberCount = ParamInfo.new
            @ValidatePasswordNumberCount.deserialize(params['ValidatePasswordNumberCount'])
          end
          unless params['ValidatePasswordPolicy'].nil?
            @ValidatePasswordPolicy = ParamInfo.new
            @ValidatePasswordPolicy.deserialize(params['ValidatePasswordPolicy'])
          end
          unless params['ValidatePasswordSpecialCharCount'].nil?
            @ValidatePasswordSpecialCharCount = ParamInfo.new
            @ValidatePasswordSpecialCharCount.deserialize(params['ValidatePasswordSpecialCharCount'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterPeriodScalePolicy请求参数结构体
      class DescribeClusterPeriodScalePolicyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterPeriodScalePolicy返回参数结构体
      class DescribeClusterPeriodScalePolicyResponse < TencentCloud::Common::AbstractModel
        # @param PolicyList: 集群周期弹性策略列表
        # @type PolicyList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PolicyList, :RequestId

        def initialize(policylist=nil, requestid=nil)
          @PolicyList = policylist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PolicyList'].nil?
            @PolicyList = []
            params['PolicyList'].each do |i|
              clusterperiodscalepolicy_tmp = ClusterPeriodScalePolicy.new
              clusterperiodscalepolicy_tmp.deserialize(i)
              @PolicyList << clusterperiodscalepolicy_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterReadOnly请求参数结构体
      class DescribeClusterReadOnlyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIds: 集群ID列表
        # @type ClusterIds: Array

        attr_accessor :ClusterIds

        def initialize(clusterids=nil)
          @ClusterIds = clusterids
        end

        def deserialize(params)
          @ClusterIds = params['ClusterIds']
        end
      end

      # DescribeClusterReadOnly返回参数结构体
      class DescribeClusterReadOnlyResponse < TencentCloud::Common::AbstractModel
        # @param ClusterReadOnlyValues: 集群只读开关列表
        # @type ClusterReadOnlyValues: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterReadOnlyValues, :RequestId

        def initialize(clusterreadonlyvalues=nil, requestid=nil)
          @ClusterReadOnlyValues = clusterreadonlyvalues
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClusterReadOnlyValues'].nil?
            @ClusterReadOnlyValues = []
            params['ClusterReadOnlyValues'].each do |i|
              clusterreadonlyvalue_tmp = ClusterReadOnlyValue.new
              clusterreadonlyvalue_tmp.deserialize(i)
              @ClusterReadOnlyValues << clusterreadonlyvalue_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterServerlessScalePlans请求参数结构体
      class DescribeClusterServerlessScalePlansRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIds: 实例列表
        # @type InstanceIds: Array
        # @param PolicyType: 策略类型. PolicyTypePeriodScale - 周期弹性
        # @type PolicyType: String
        # @param PlanId: 计划ID
        # @type PlanId: Integer
        # @param Limit: 分页数量限制，默认10
        # @type Limit: Integer
        # @param Offset: 查询偏移，默认0
        # @type Offset: Integer
        # @param ExpectedStartTime: 按计划预期执行时间为条件查询的开始时间点，包含当前时间
        # @type ExpectedStartTime: String
        # @param ExpectedEndTime: 按计划预期执行时间为条件查询的结束时间点，包含当前时间
        # @type ExpectedEndTime: String

        attr_accessor :ClusterId, :InstanceIds, :PolicyType, :PlanId, :Limit, :Offset, :ExpectedStartTime, :ExpectedEndTime

        def initialize(clusterid=nil, instanceids=nil, policytype=nil, planid=nil, limit=nil, offset=nil, expectedstarttime=nil, expectedendtime=nil)
          @ClusterId = clusterid
          @InstanceIds = instanceids
          @PolicyType = policytype
          @PlanId = planid
          @Limit = limit
          @Offset = offset
          @ExpectedStartTime = expectedstarttime
          @ExpectedEndTime = expectedendtime
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIds = params['InstanceIds']
          @PolicyType = params['PolicyType']
          @PlanId = params['PlanId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @ExpectedStartTime = params['ExpectedStartTime']
          @ExpectedEndTime = params['ExpectedEndTime']
        end
      end

      # DescribeClusterServerlessScalePlans返回参数结构体
      class DescribeClusterServerlessScalePlansResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 计划总数
        # @type TotalCount: Integer
        # @param ServerlessScalePlans: 策略列表
        # @type ServerlessScalePlans: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ServerlessScalePlans, :RequestId

        def initialize(totalcount=nil, serverlessscaleplans=nil, requestid=nil)
          @TotalCount = totalcount
          @ServerlessScalePlans = serverlessscaleplans
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ServerlessScalePlans'].nil?
            @ServerlessScalePlans = []
            params['ServerlessScalePlans'].each do |i|
              clusterserverlessscaleplan_tmp = ClusterServerlessScalePlan.new
              clusterserverlessscaleplan_tmp.deserialize(i)
              @ServerlessScalePlans << clusterserverlessscaleplan_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterStorageAutoExpand请求参数结构体
      class DescribeClusterStorageAutoExpandRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterStorageAutoExpand返回参数结构体
      class DescribeClusterStorageAutoExpandResponse < TencentCloud::Common::AbstractModel
        # @param StorageUsageThreshold: <p>存储使用率阈值</p>
        # @type StorageUsageThreshold: Integer
        # @param ExpandStep: <p>扩容步长</p>
        # @type ExpandStep: Integer
        # @param MaxStorageLimit: <p>最大存储上限</p>
        # @type MaxStorageLimit: Integer
        # @param StorageAutoExpand: <p>是否开启：yes-开启，no-关闭</p>
        # @type StorageAutoExpand: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StorageUsageThreshold, :ExpandStep, :MaxStorageLimit, :StorageAutoExpand, :RequestId

        def initialize(storageusagethreshold=nil, expandstep=nil, maxstoragelimit=nil, storageautoexpand=nil, requestid=nil)
          @StorageUsageThreshold = storageusagethreshold
          @ExpandStep = expandstep
          @MaxStorageLimit = maxstoragelimit
          @StorageAutoExpand = storageautoexpand
          @RequestId = requestid
        end

        def deserialize(params)
          @StorageUsageThreshold = params['StorageUsageThreshold']
          @ExpandStep = params['ExpandStep']
          @MaxStorageLimit = params['MaxStorageLimit']
          @StorageAutoExpand = params['StorageAutoExpand']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterTransparentEncryptInfo请求参数结构体
      class DescribeClusterTransparentEncryptInfoRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterTransparentEncryptInfo返回参数结构体
      class DescribeClusterTransparentEncryptInfoResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: 加密秘钥id
        # @type KeyId: String
        # @param KeyRegion: 加密秘钥地域
        # @type KeyRegion: String
        # @param KeyType: 秘钥类型
        # @type KeyType: String
        # @param IsOpenGlobalEncryption: 是否已经开启全局加密
        # @type IsOpenGlobalEncryption: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :KeyRegion, :KeyType, :IsOpenGlobalEncryption, :RequestId

        def initialize(keyid=nil, keyregion=nil, keytype=nil, isopenglobalencryption=nil, requestid=nil)
          @KeyId = keyid
          @KeyRegion = keyregion
          @KeyType = keytype
          @IsOpenGlobalEncryption = isopenglobalencryption
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @KeyRegion = params['KeyRegion']
          @KeyType = params['KeyType']
          @IsOpenGlobalEncryption = params['IsOpenGlobalEncryption']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusters请求参数结构体
      class DescribeClustersRequest < TencentCloud::Common::AbstractModel
        # @param DbType: 引擎类型：目前支持“MYSQL”， “POSTGRESQL”
        # @type DbType: String
        # @param Limit: 返回数量，默认为 20，最大值为 100
        # @type Limit: Integer
        # @param Offset: 记录偏移量，默认值为0
        # @type Offset: Integer
        # @param OrderBy: 排序字段，取值范围：
        # <li> CREATETIME：创建时间</li>
        # <li> PERIODENDTIME：过期时间</li>
        # @type OrderBy: String
        # @param OrderByType: 排序类型，取值范围：
        # <li> ASC：升序排序 </li>
        # <li> DESC：降序排序 </li>
        # @type OrderByType: String
        # @param Filters: 搜索条件，若存在多个Filter时，Filter间的关系为逻辑与（AND）关系。
        # @type Filters: Array

        attr_accessor :DbType, :Limit, :Offset, :OrderBy, :OrderByType, :Filters

        def initialize(dbtype=nil, limit=nil, offset=nil, orderby=nil, orderbytype=nil, filters=nil)
          @DbType = dbtype
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Filters = filters
        end

        def deserialize(params)
          @DbType = params['DbType']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              queryfilter_tmp = QueryFilter.new
              queryfilter_tmp.deserialize(i)
              @Filters << queryfilter_tmp
            end
          end
        end
      end

      # DescribeClusters返回参数结构体
      class DescribeClustersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 集群数
        # @type TotalCount: Integer
        # @param ClusterSet: 集群列表
        # @type ClusterSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ClusterSet, :RequestId

        def initialize(totalcount=nil, clusterset=nil, requestid=nil)
          @TotalCount = totalcount
          @ClusterSet = clusterset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ClusterSet'].nil?
            @ClusterSet = []
            params['ClusterSet'].each do |i|
              cynosdbcluster_tmp = CynosdbCluster.new
              cynosdbcluster_tmp.deserialize(i)
              @ClusterSet << cynosdbcluster_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBSecurityGroups请求参数结构体
      class DescribeDBSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID（InstanceId与InstanceGroupId必须任选一个传入）
        # @type InstanceId: String
        # @param InstanceGroupId: 实例组 ID，可通过 [DescribeClusterInstanceGroups](https://cloud.tencent.com/document/product/1003/103934) 接口查询。
        # @type InstanceGroupId: String

        attr_accessor :InstanceId, :InstanceGroupId
        extend Gem::Deprecate
        deprecate :InstanceId, :none, 2026, 12
        deprecate :InstanceId=, :none, 2026, 12

        def initialize(instanceid=nil, instancegroupid=nil)
          @InstanceId = instanceid
          @InstanceGroupId = instancegroupid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceGroupId = params['InstanceGroupId']
        end
      end

      # DescribeDBSecurityGroups返回参数结构体
      class DescribeDBSecurityGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Groups: 安全组信息
        # @type Groups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Groups, :RequestId

        def initialize(groups=nil, requestid=nil)
          @Groups = groups
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              securitygroup_tmp = SecurityGroup.new
              securitygroup_tmp.deserialize(i)
              @Groups << securitygroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFlow请求参数结构体
      class DescribeFlowRequest < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流ID
        # @type FlowId: Integer

        attr_accessor :FlowId

        def initialize(flowid=nil)
          @FlowId = flowid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
        end
      end

      # DescribeFlow返回参数结构体
      class DescribeFlowResponse < TencentCloud::Common::AbstractModel
        # @param Status: 任务流状态。0-成功，1-失败，2-处理中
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

      # DescribeInstanceCLSLogDelivery请求参数结构体
      class DescribeInstanceCLSLogDeliveryRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param LogType: 日志类型
        # @type LogType: String

        attr_accessor :InstanceId, :LogType

        def initialize(instanceid=nil, logtype=nil)
          @InstanceId = instanceid
          @LogType = logtype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LogType = params['LogType']
        end
      end

      # DescribeInstanceCLSLogDelivery返回参数结构体
      class DescribeInstanceCLSLogDeliveryResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数量
        # @type TotalCount: Integer
        # @param InstanceCLSDeliveryInfos: 实例投递信息
        # @type InstanceCLSDeliveryInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceCLSDeliveryInfos, :RequestId

        def initialize(totalcount=nil, instanceclsdeliveryinfos=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceCLSDeliveryInfos = instanceclsdeliveryinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceCLSDeliveryInfos'].nil?
            @InstanceCLSDeliveryInfos = []
            params['InstanceCLSDeliveryInfos'].each do |i|
              instanceclsdeliveryinfo_tmp = InstanceCLSDeliveryInfo.new
              instanceclsdeliveryinfo_tmp.deserialize(i)
              @InstanceCLSDeliveryInfos << instanceclsdeliveryinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceDetail请求参数结构体
      class DescribeInstanceDetailRequest < TencentCloud::Common::AbstractModel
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

      # DescribeInstanceDetail返回参数结构体
      class DescribeInstanceDetailResponse < TencentCloud::Common::AbstractModel
        # @param Detail: 实例详情
        # @type Detail: :class:`Tencentcloud::Cynosdb.v20190107.models.CynosdbInstanceDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Detail, :RequestId

        def initialize(detail=nil, requestid=nil)
          @Detail = detail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Detail'].nil?
            @Detail = CynosdbInstanceDetail.new
            @Detail.deserialize(params['Detail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceErrorLogs请求参数结构体
      class DescribeInstanceErrorLogsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例Id
        # @type InstanceId: String
        # @param Limit: 日志条数限制
        # @type Limit: Integer
        # @param Offset: 日志条数偏移量
        # @type Offset: Integer
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param OrderBy: 排序字段，有Timestamp枚举值
        # @type OrderBy: String
        # @param OrderByType: 排序类型，有ASC,DESC枚举值
        # @type OrderByType: String
        # @param LogLevels: 日志等级，有error、warning、note三种，支持多个等级同时搜索
        # @type LogLevels: Array
        # @param KeyWords: 关键字，支持模糊搜索
        # @type KeyWords: Array

        attr_accessor :InstanceId, :Limit, :Offset, :StartTime, :EndTime, :OrderBy, :OrderByType, :LogLevels, :KeyWords

        def initialize(instanceid=nil, limit=nil, offset=nil, starttime=nil, endtime=nil, orderby=nil, orderbytype=nil, loglevels=nil, keywords=nil)
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
          @StartTime = starttime
          @EndTime = endtime
          @OrderBy = orderby
          @OrderByType = orderbytype
          @LogLevels = loglevels
          @KeyWords = keywords
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          @LogLevels = params['LogLevels']
          @KeyWords = params['KeyWords']
        end
      end

      # DescribeInstanceErrorLogs返回参数结构体
      class DescribeInstanceErrorLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 日志条数
        # @type TotalCount: Integer
        # @param ErrorLogs: 错误日志列表
        # @type ErrorLogs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ErrorLogs, :RequestId

        def initialize(totalcount=nil, errorlogs=nil, requestid=nil)
          @TotalCount = totalcount
          @ErrorLogs = errorlogs
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ErrorLogs'].nil?
            @ErrorLogs = []
            params['ErrorLogs'].each do |i|
              cynosdberrorlogitem_tmp = CynosdbErrorLogItem.new
              cynosdberrorlogitem_tmp.deserialize(i)
              @ErrorLogs << cynosdberrorlogitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceParams请求参数结构体
      class DescribeInstanceParamsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIds: 实例ID，支持批量查询
        # @type InstanceIds: Array
        # @param ParamKeyword: 参数名搜索条件，支持模糊匹配
        # @type ParamKeyword: String
        # @param IsGlobal: 是否为全局参数
        # @type IsGlobal: String

        attr_accessor :ClusterId, :InstanceIds, :ParamKeyword, :IsGlobal

        def initialize(clusterid=nil, instanceids=nil, paramkeyword=nil, isglobal=nil)
          @ClusterId = clusterid
          @InstanceIds = instanceids
          @ParamKeyword = paramkeyword
          @IsGlobal = isglobal
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIds = params['InstanceIds']
          @ParamKeyword = params['ParamKeyword']
          @IsGlobal = params['IsGlobal']
        end
      end

      # DescribeInstanceParams返回参数结构体
      class DescribeInstanceParamsResponse < TencentCloud::Common::AbstractModel
        # @param Items: 实例参数列表
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Items, :RequestId

        def initialize(items=nil, requestid=nil)
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              instanceparamitem_tmp = InstanceParamItem.new
              instanceparamitem_tmp.deserialize(i)
              @Items << instanceparamitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceServerlessQuota请求参数结构体
      class DescribeInstanceServerlessQuotaRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceType: <p>实例类型</p><p>枚举值：</p><ul><li>rw： 读写</li><li>ro： 只读</li></ul>
        # @type InstanceType: String

        attr_accessor :ClusterId, :InstanceType

        def initialize(clusterid=nil, instancetype=nil)
          @ClusterId = clusterid
          @InstanceType = instancetype
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceType = params['InstanceType']
        end
      end

      # DescribeInstanceServerlessQuota返回参数结构体
      class DescribeInstanceServerlessQuotaResponse < TencentCloud::Common::AbstractModel
        # @param QuotaConfigs: <p>集群实例Serveless弹性配置</p>
        # @type QuotaConfigs: Array
        # @param InstanceQuotas: <p>集群实例Serverless弹性状态</p>
        # @type InstanceQuotas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :QuotaConfigs, :InstanceQuotas, :RequestId

        def initialize(quotaconfigs=nil, instancequotas=nil, requestid=nil)
          @QuotaConfigs = quotaconfigs
          @InstanceQuotas = instancequotas
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['QuotaConfigs'].nil?
            @QuotaConfigs = []
            params['QuotaConfigs'].each do |i|
              clusterserverlessquotaconfig_tmp = ClusterServerlessQuotaConfig.new
              clusterserverlessquotaconfig_tmp.deserialize(i)
              @QuotaConfigs << clusterserverlessquotaconfig_tmp
            end
          end
          unless params['InstanceQuotas'].nil?
            @InstanceQuotas = []
            params['InstanceQuotas'].each do |i|
              instanceserverlessquotainfo_tmp = InstanceServerlessQuotaInfo.new
              instanceserverlessquotainfo_tmp.deserialize(i)
              @InstanceQuotas << instanceserverlessquotainfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceSlowQueries请求参数结构体
      class DescribeInstanceSlowQueriesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param StartTime: <p>事务开始最早时间</p>
        # @type StartTime: String
        # @param EndTime: <p>事务开始最晚时间</p>
        # @type EndTime: String
        # @param Limit: <p>限制条数</p><p>建议控制 limit 大小，当 limit 过大时，由于平台返回结果大小限制，可能会造成截断</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量</p>
        # @type Offset: Integer
        # @param Username: <p>用户名</p>
        # @type Username: String
        # @param Host: <p>客户端host</p>
        # @type Host: String
        # @param Database: <p>数据库名</p>
        # @type Database: String
        # @param OrderBy: <p>排序字段</p><p>枚举值：</p><ul><li>QueryTime： 按照 SQL 语句的总执行时长排序</li><li>LockTime： 按照 SQL 语句在等待锁（如表锁、行锁）上消耗的时间排序</li><li>RowsExamined： 按照 SQL 语句在执行过程中扫描的行数排序</li><li>RowsSent： 按照 SQL 语句最终返回给客户端的结果行数排序</li><li>Timestamp： 按照慢查询语句发生的时间戳排序</li></ul>
        # @type OrderBy: String
        # @param OrderByType: <p>排序类型，可选值：asc,desc</p>
        # @type OrderByType: String
        # @param SqlText: <p>sql语句</p>
        # @type SqlText: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Limit, :Offset, :Username, :Host, :Database, :OrderBy, :OrderByType, :SqlText

        def initialize(instanceid=nil, starttime=nil, endtime=nil, limit=nil, offset=nil, username=nil, host=nil, database=nil, orderby=nil, orderbytype=nil, sqltext=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Limit = limit
          @Offset = offset
          @Username = username
          @Host = host
          @Database = database
          @OrderBy = orderby
          @OrderByType = orderbytype
          @SqlText = sqltext
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Username = params['Username']
          @Host = params['Host']
          @Database = params['Database']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          @SqlText = params['SqlText']
        end
      end

      # DescribeInstanceSlowQueries返回参数结构体
      class DescribeInstanceSlowQueriesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总条数</p>
        # @type TotalCount: Integer
        # @param SlowQueries: <p>慢查询记录</p>
        # @type SlowQueries: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SlowQueries, :RequestId

        def initialize(totalcount=nil, slowqueries=nil, requestid=nil)
          @TotalCount = totalcount
          @SlowQueries = slowqueries
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SlowQueries'].nil?
            @SlowQueries = []
            params['SlowQueries'].each do |i|
              slowqueriesitem_tmp = SlowQueriesItem.new
              slowqueriesitem_tmp.deserialize(i)
              @SlowQueries << slowqueriesitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceSpecsByOperationType请求参数结构体
      class DescribeInstanceSpecsByOperationTypeRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param OperationType: 操作类型
        # addROInstance：新增RO实例
        # modifyInstance：变配
        # @type OperationType: String
        # @param InstanceId: 实例ID，查询变配规格时必传
        # @type InstanceId: String
        # @param DeviceType: 实例机器类型
        # @type DeviceType: String

        attr_accessor :ClusterId, :OperationType, :InstanceId, :DeviceType

        def initialize(clusterid=nil, operationtype=nil, instanceid=nil, devicetype=nil)
          @ClusterId = clusterid
          @OperationType = operationtype
          @InstanceId = instanceid
          @DeviceType = devicetype
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @OperationType = params['OperationType']
          @InstanceId = params['InstanceId']
          @DeviceType = params['DeviceType']
        end
      end

      # DescribeInstanceSpecsByOperationType返回参数结构体
      class DescribeInstanceSpecsByOperationTypeResponse < TencentCloud::Common::AbstractModel
        # @param InstanceSpecSet: 实例规格信息
        # @type InstanceSpecSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceSpecSet, :RequestId

        def initialize(instancespecset=nil, requestid=nil)
          @InstanceSpecSet = instancespecset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstanceSpecSet'].nil?
            @InstanceSpecSet = []
            params['InstanceSpecSet'].each do |i|
              instancespec_tmp = InstanceSpec.new
              instancespec_tmp.deserialize(i)
              @InstanceSpecSet << instancespec_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceSpecs请求参数结构体
      class DescribeInstanceSpecsRequest < TencentCloud::Common::AbstractModel
        # @param DbType: <p>数据库类型，取值范围: </p><li> MYSQL </li>
        # @type DbType: String
        # @param IncludeZoneStocks: <p>是否需要返回可用区信息</p>
        # @type IncludeZoneStocks: Boolean
        # @param DeviceType: <p>实例机器类型</p>
        # @type DeviceType: String
        # @param ClusterLevel: <p>集群级别。例如 P0, P1。若未指定可用区，针对于不支持亲和性的可用区将降级查询非亲和性资源。</p>
        # @type ClusterLevel: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String

        attr_accessor :DbType, :IncludeZoneStocks, :DeviceType, :ClusterLevel, :Zone

        def initialize(dbtype=nil, includezonestocks=nil, devicetype=nil, clusterlevel=nil, zone=nil)
          @DbType = dbtype
          @IncludeZoneStocks = includezonestocks
          @DeviceType = devicetype
          @ClusterLevel = clusterlevel
          @Zone = zone
        end

        def deserialize(params)
          @DbType = params['DbType']
          @IncludeZoneStocks = params['IncludeZoneStocks']
          @DeviceType = params['DeviceType']
          @ClusterLevel = params['ClusterLevel']
          @Zone = params['Zone']
        end
      end

      # DescribeInstanceSpecs返回参数结构体
      class DescribeInstanceSpecsResponse < TencentCloud::Common::AbstractModel
        # @param InstanceSpecSet: <p>规格信息</p>
        # @type InstanceSpecSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceSpecSet, :RequestId

        def initialize(instancespecset=nil, requestid=nil)
          @InstanceSpecSet = instancespecset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstanceSpecSet'].nil?
            @InstanceSpecSet = []
            params['InstanceSpecSet'].each do |i|
              instancespec_tmp = InstanceSpec.new
              instancespec_tmp.deserialize(i)
              @InstanceSpecSet << instancespec_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstances请求参数结构体
      class DescribeInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 返回数量，默认为 20，取值范围为(0,100]
        # @type Limit: Integer
        # @param Offset: 记录偏移量，默认值为0
        # @type Offset: Integer
        # @param OrderBy: 排序字段，取值范围：
        # <li> CREATETIME：创建时间</li>
        # <li> PERIODENDTIME：过期时间</li>
        # @type OrderBy: String
        # @param OrderByType: 排序类型，取值范围：
        # <li> ASC：升序排序 </li>
        # <li> DESC：降序排序 </li>
        # @type OrderByType: String
        # @param Filters: 搜索条件，若存在多个Filter时，Filter间的关系为逻辑与（AND）关系。
        # @type Filters: Array
        # @param DbType: 引擎类型：目前支持“MYSQL”
        # @type DbType: String
        # @param Status: 实例状态, 可选值:
        # creating 创建中
        # running 运行中
        # isolating 隔离中
        # isolated 已隔离
        # activating 恢复中
        # offlining 下线中
        # offlined 已下线
        # @type Status: String
        # @param InstanceIds: 实例id列表
        # @type InstanceIds: Array
        # @param ClusterType: 集群类型，取值范围<li> CYNOSDB：事务集群 </li><li> LIBRADB：分析集群 </li><li> ALL：全部 </li>，缺省为 ALL
        # @type ClusterType: String

        attr_accessor :Limit, :Offset, :OrderBy, :OrderByType, :Filters, :DbType, :Status, :InstanceIds, :ClusterType

        def initialize(limit=nil, offset=nil, orderby=nil, orderbytype=nil, filters=nil, dbtype=nil, status=nil, instanceids=nil, clustertype=nil)
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Filters = filters
          @DbType = dbtype
          @Status = status
          @InstanceIds = instanceids
          @ClusterType = clustertype
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              queryfilter_tmp = QueryFilter.new
              queryfilter_tmp.deserialize(i)
              @Filters << queryfilter_tmp
            end
          end
          @DbType = params['DbType']
          @Status = params['Status']
          @InstanceIds = params['InstanceIds']
          @ClusterType = params['ClusterType']
        end
      end

      # DescribeInstances返回参数结构体
      class DescribeInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例个数
        # @type TotalCount: Integer
        # @param InstanceSet: 实例列表
        # @type InstanceSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceSet, :RequestId

        def initialize(totalcount=nil, instanceset=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceSet = instanceset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              cynosdbinstance_tmp = CynosdbInstance.new
              cynosdbinstance_tmp.deserialize(i)
              @InstanceSet << cynosdbinstance_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstancesWithinSameCluster请求参数结构体
      class DescribeInstancesWithinSameClusterRequest < TencentCloud::Common::AbstractModel
        # @param UniqVpcId: vpcId
        # @type UniqVpcId: String
        # @param Vip: vip
        # @type Vip: String

        attr_accessor :UniqVpcId, :Vip

        def initialize(uniqvpcid=nil, vip=nil)
          @UniqVpcId = uniqvpcid
          @Vip = vip
        end

        def deserialize(params)
          @UniqVpcId = params['UniqVpcId']
          @Vip = params['Vip']
        end
      end

      # DescribeInstancesWithinSameCluster返回参数结构体
      class DescribeInstancesWithinSameClusterResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例个数
        # @type TotalCount: Integer
        # @param InstanceIds: 实例ID列表
        # @type InstanceIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceIds, :RequestId

        def initialize(totalcount=nil, instanceids=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceIds = instanceids
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @InstanceIds = params['InstanceIds']
          @RequestId = params['RequestId']
        end
      end

      # DescribeIntegrateTask请求参数结构体
      class DescribeIntegrateTaskRequest < TencentCloud::Common::AbstractModel
        # @param BigDealId: 大订单id，大订单id和子订单id必须二选一
        # @type BigDealId: String
        # @param DealNames: 订单列表
        # @type DealNames: Array

        attr_accessor :BigDealId, :DealNames

        def initialize(bigdealid=nil, dealnames=nil)
          @BigDealId = bigdealid
          @DealNames = dealnames
        end

        def deserialize(params)
          @BigDealId = params['BigDealId']
          @DealNames = params['DealNames']
        end
      end

      # DescribeIntegrateTask返回参数结构体
      class DescribeIntegrateTaskResponse < TencentCloud::Common::AbstractModel
        # @param CurrentStep: 当前步骤
        # @type CurrentStep: String
        # @param CurrentProgress: 当前进度
        # @type CurrentProgress: String
        # @param TaskStatus: 任务状态
        # @type TaskStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CurrentStep, :CurrentProgress, :TaskStatus, :RequestId

        def initialize(currentstep=nil, currentprogress=nil, taskstatus=nil, requestid=nil)
          @CurrentStep = currentstep
          @CurrentProgress = currentprogress
          @TaskStatus = taskstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @CurrentStep = params['CurrentStep']
          @CurrentProgress = params['CurrentProgress']
          @TaskStatus = params['TaskStatus']
          @RequestId = params['RequestId']
        end
      end

      # DescribeIsolatedInstances请求参数结构体
      class DescribeIsolatedInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 返回数量，默认为 20，最大值为 100
        # @type Limit: Integer
        # @param Offset: 记录偏移量，默认值为0
        # @type Offset: Integer
        # @param OrderBy: 排序字段，取值范围：
        # <li> CREATETIME：创建时间</li>
        # <li> PERIODENDTIME：过期时间</li>
        # @type OrderBy: String
        # @param OrderByType: 排序类型，取值范围：
        # <li> ASC：升序排序 </li>
        # <li> DESC：降序排序 </li>
        # @type OrderByType: String
        # @param Filters: 搜索条件，若存在多个Filter时，Filter间的关系为逻辑与（AND）关系。
        # @type Filters: Array
        # @param DbType: 引擎类型：目前支持“MYSQL”， “POSTGRESQL”
        # @type DbType: String

        attr_accessor :Limit, :Offset, :OrderBy, :OrderByType, :Filters, :DbType

        def initialize(limit=nil, offset=nil, orderby=nil, orderbytype=nil, filters=nil, dbtype=nil)
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Filters = filters
          @DbType = dbtype
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              queryfilter_tmp = QueryFilter.new
              queryfilter_tmp.deserialize(i)
              @Filters << queryfilter_tmp
            end
          end
          @DbType = params['DbType']
        end
      end

      # DescribeIsolatedInstances返回参数结构体
      class DescribeIsolatedInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例个数
        # @type TotalCount: Integer
        # @param InstanceSet: 实例列表
        # @type InstanceSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceSet, :RequestId

        def initialize(totalcount=nil, instanceset=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceSet = instanceset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              cynosdbinstance_tmp = CynosdbInstance.new
              cynosdbinstance_tmp.deserialize(i)
              @InstanceSet << cynosdbinstance_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBClusterAccountAllPrivileges请求参数结构体
      class DescribeLibraDBClusterAccountAllPrivilegesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群id
        # @type ClusterId: String
        # @param Account: 账号
        # @type Account: :class:`Tencentcloud::Cynosdb.v20190107.models.InputAccount`

        attr_accessor :ClusterId, :Account

        def initialize(clusterid=nil, account=nil)
          @ClusterId = clusterid
          @Account = account
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Account'].nil?
            @Account = InputAccount.new
            @Account.deserialize(params['Account'])
          end
        end
      end

      # DescribeLibraDBClusterAccountAllPrivileges返回参数结构体
      class DescribeLibraDBClusterAccountAllPrivilegesResponse < TencentCloud::Common::AbstractModel
        # @param PrivilegeStatements: 权限语句
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrivilegeStatements: Array
        # @param GlobalPrivileges: 全局权限
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GlobalPrivileges: Array
        # @param DatabasePrivileges: 数据库权限
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabasePrivileges: Array
        # @param TablePrivileges: 表权限
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TablePrivileges: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PrivilegeStatements, :GlobalPrivileges, :DatabasePrivileges, :TablePrivileges, :RequestId

        def initialize(privilegestatements=nil, globalprivileges=nil, databaseprivileges=nil, tableprivileges=nil, requestid=nil)
          @PrivilegeStatements = privilegestatements
          @GlobalPrivileges = globalprivileges
          @DatabasePrivileges = databaseprivileges
          @TablePrivileges = tableprivileges
          @RequestId = requestid
        end

        def deserialize(params)
          @PrivilegeStatements = params['PrivilegeStatements']
          @GlobalPrivileges = params['GlobalPrivileges']
          unless params['DatabasePrivileges'].nil?
            @DatabasePrivileges = []
            params['DatabasePrivileges'].each do |i|
              databaseprivileges_tmp = DatabasePrivileges.new
              databaseprivileges_tmp.deserialize(i)
              @DatabasePrivileges << databaseprivileges_tmp
            end
          end
          unless params['TablePrivileges'].nil?
            @TablePrivileges = []
            params['TablePrivileges'].each do |i|
              tableprivileges_tmp = TablePrivileges.new
              tableprivileges_tmp.deserialize(i)
              @TablePrivileges << tableprivileges_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBClusterAccountPrivileges请求参数结构体
      class DescribeLibraDBClusterAccountPrivilegesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param AccountName: 账号名
        # @type AccountName: String
        # @param Host: 主机名
        # @type Host: String
        # @param Db: 数据库名
        # @type Db: String
        # @param Type: 类型
        # @type Type: String
        # @param TableName: 表名
        # @type TableName: String

        attr_accessor :ClusterId, :AccountName, :Host, :Db, :Type, :TableName

        def initialize(clusterid=nil, accountname=nil, host=nil, db=nil, type=nil, tablename=nil)
          @ClusterId = clusterid
          @AccountName = accountname
          @Host = host
          @Db = db
          @Type = type
          @TableName = tablename
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @AccountName = params['AccountName']
          @Host = params['Host']
          @Db = params['Db']
          @Type = params['Type']
          @TableName = params['TableName']
        end
      end

      # DescribeLibraDBClusterAccountPrivileges返回参数结构体
      class DescribeLibraDBClusterAccountPrivilegesResponse < TencentCloud::Common::AbstractModel
        # @param Privileges: 权限列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Privileges: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Privileges, :RequestId

        def initialize(privileges=nil, requestid=nil)
          @Privileges = privileges
          @RequestId = requestid
        end

        def deserialize(params)
          @Privileges = params['Privileges']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBClusterAccounts请求参数结构体
      class DescribeLibraDBClusterAccountsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群id
        # @type ClusterId: String
        # @param AccountNames: 账号名
        # @type AccountNames: Array
        # @param AccountRegular: 模糊匹配关键字
        # @type AccountRegular: String
        # @param Hosts: 主机名
        # @type Hosts: Array
        # @param Limit: 限制
        # @type Limit: Integer
        # @param Offset: 偏移
        # @type Offset: Integer

        attr_accessor :ClusterId, :AccountNames, :AccountRegular, :Hosts, :Limit, :Offset

        def initialize(clusterid=nil, accountnames=nil, accountregular=nil, hosts=nil, limit=nil, offset=nil)
          @ClusterId = clusterid
          @AccountNames = accountnames
          @AccountRegular = accountregular
          @Hosts = hosts
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @AccountNames = params['AccountNames']
          @AccountRegular = params['AccountRegular']
          @Hosts = params['Hosts']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeLibraDBClusterAccounts返回参数结构体
      class DescribeLibraDBClusterAccountsResponse < TencentCloud::Common::AbstractModel
        # @param AccountSet: 账号信息
        # @type AccountSet: Array
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AccountSet, :TotalCount, :RequestId

        def initialize(accountset=nil, totalcount=nil, requestid=nil)
          @AccountSet = accountset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AccountSet'].nil?
            @AccountSet = []
            params['AccountSet'].each do |i|
              account_tmp = Account.new
              account_tmp.deserialize(i)
              @AccountSet << account_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBClusterAutoMapRule请求参数结构体
      class DescribeLibraDBClusterAutoMapRuleRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群ID
        # @type ClusterId: String
        # @param InstanceId: 分析实例ID
        # @type InstanceId: String

        attr_accessor :ClusterId, :InstanceId

        def initialize(clusterid=nil, instanceid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeLibraDBClusterAutoMapRule返回参数结构体
      class DescribeLibraDBClusterAutoMapRuleResponse < TencentCloud::Common::AbstractModel
        # @param AutoMapRules: 高级映射规则
        # @type AutoMapRules: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoMapRules, :RequestId

        def initialize(automaprules=nil, requestid=nil)
          @AutoMapRules = automaprules
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AutoMapRules'].nil?
            @AutoMapRules = []
            params['AutoMapRules'].each do |i|
              automaprule_tmp = AutoMapRule.new
              automaprule_tmp.deserialize(i)
              @AutoMapRules << automaprule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBClusterDetail请求参数结构体
      class DescribeLibraDBClusterDetailRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群 ID
        # @type ClusterId: String
        # @param GetServerInfo: 是否获取更多服务器信息，可选值yes no
        # @type GetServerInfo: String

        attr_accessor :ClusterId, :GetServerInfo

        def initialize(clusterid=nil, getserverinfo=nil)
          @ClusterId = clusterid
          @GetServerInfo = getserverinfo
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @GetServerInfo = params['GetServerInfo']
        end
      end

      # DescribeLibraDBClusterDetail返回参数结构体
      class DescribeLibraDBClusterDetailResponse < TencentCloud::Common::AbstractModel
        # @param Detail: 集群信息
        # @type Detail: :class:`Tencentcloud::Cynosdb.v20190107.models.LibraDBClusterDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Detail, :RequestId

        def initialize(detail=nil, requestid=nil)
          @Detail = detail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Detail'].nil?
            @Detail = LibraDBClusterDetail.new
            @Detail.deserialize(params['Detail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBClusterTableMapping请求参数结构体
      class DescribeLibraDBClusterTableMappingRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群ID
        # @type ClusterId: String
        # @param InstanceId: 分析引擎实例ID
        # @type InstanceId: String
        # @param NodeId: 节点ID
        # @type NodeId: String
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 页面记录限制
        # @type Limit: Integer
        # @param SrcSchemas: 源端schema列表
        # @type SrcSchemas: Array
        # @param SrcTableName: 源端表列表
        # @type SrcTableName: Array
        # @param StatusList: 状态列表
        # @type StatusList: Array
        # @param MapSchemas: 映射数据库名称
        # @type MapSchemas: Array
        # @param MapTableName: 映射表名
        # @type MapTableName: Array
        # @param MapSchemaNotEmpty: 是否查询映射数据库名称不为空的记录
        # @type MapSchemaNotEmpty: Boolean
        # @param MapTableNameNotEmpty: 是否查询映射表名不为空的记录
        # @type MapTableNameNotEmpty: Boolean

        attr_accessor :ClusterId, :InstanceId, :NodeId, :Offset, :Limit, :SrcSchemas, :SrcTableName, :StatusList, :MapSchemas, :MapTableName, :MapSchemaNotEmpty, :MapTableNameNotEmpty

        def initialize(clusterid=nil, instanceid=nil, nodeid=nil, offset=nil, limit=nil, srcschemas=nil, srctablename=nil, statuslist=nil, mapschemas=nil, maptablename=nil, mapschemanotempty=nil, maptablenamenotempty=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
          @NodeId = nodeid
          @Offset = offset
          @Limit = limit
          @SrcSchemas = srcschemas
          @SrcTableName = srctablename
          @StatusList = statuslist
          @MapSchemas = mapschemas
          @MapTableName = maptablename
          @MapSchemaNotEmpty = mapschemanotempty
          @MapTableNameNotEmpty = maptablenamenotempty
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          @NodeId = params['NodeId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @SrcSchemas = params['SrcSchemas']
          @SrcTableName = params['SrcTableName']
          @StatusList = params['StatusList']
          @MapSchemas = params['MapSchemas']
          @MapTableName = params['MapTableName']
          @MapSchemaNotEmpty = params['MapSchemaNotEmpty']
          @MapTableNameNotEmpty = params['MapTableNameNotEmpty']
        end
      end

      # DescribeLibraDBClusterTableMapping返回参数结构体
      class DescribeLibraDBClusterTableMappingResponse < TencentCloud::Common::AbstractModel
        # @param TotalCnt: 总记录数
        # @type TotalCnt: Integer
        # @param TableMappings: 数据库映射信息
        # @type TableMappings: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCnt, :TableMappings, :RequestId

        def initialize(totalcnt=nil, tablemappings=nil, requestid=nil)
          @TotalCnt = totalcnt
          @TableMappings = tablemappings
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCnt = params['TotalCnt']
          unless params['TableMappings'].nil?
            @TableMappings = []
            params['TableMappings'].each do |i|
              tablemappingobject_tmp = TableMappingObject.new
              tablemappingobject_tmp.deserialize(i)
              @TableMappings << tablemappingobject_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBClusters请求参数结构体
      class DescribeLibraDBClustersRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 限制
        # @type Limit: Integer
        # @param Offset: 偏置
        # @type Offset: Integer
        # @param OrderBy: 排序字段
        # @type OrderBy: String
        # @param OrderByType: 排序方法
        # @type OrderByType: String
        # @param Filters: 过滤条件
        # @type Filters: Array

        attr_accessor :Limit, :Offset, :OrderBy, :OrderByType, :Filters

        def initialize(limit=nil, offset=nil, orderby=nil, orderbytype=nil, filters=nil)
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Filters = filters
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              queryfilter_tmp = QueryFilter.new
              queryfilter_tmp.deserialize(i)
              @Filters << queryfilter_tmp
            end
          end
        end
      end

      # DescribeLibraDBClusters返回参数结构体
      class DescribeLibraDBClustersResponse < TencentCloud::Common::AbstractModel
        # @param ClusterSet: 集群信息
        # @type ClusterSet: Array
        # @param TotalCount: 集群数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterSet, :TotalCount, :RequestId

        def initialize(clusterset=nil, totalcount=nil, requestid=nil)
          @ClusterSet = clusterset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClusterSet'].nil?
            @ClusterSet = []
            params['ClusterSet'].each do |i|
              libradbclusterset_tmp = LibraDBClusterSet.new
              libradbclusterset_tmp.deserialize(i)
              @ClusterSet << libradbclusterset_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBDataSource请求参数结构体
      class DescribeLibraDBDataSourceRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群ID
        # @type ClusterId: String
        # @param InstanceId: 只读分析引擎实例ID
        # @type InstanceId: String

        attr_accessor :ClusterId, :InstanceId

        def initialize(clusterid=nil, instanceid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeLibraDBDataSource返回参数结构体
      class DescribeLibraDBDataSourceResponse < TencentCloud::Common::AbstractModel
        # @param DataSourceList: 源端信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataSourceList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataSourceList, :RequestId

        def initialize(datasourcelist=nil, requestid=nil)
          @DataSourceList = datasourcelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataSourceList'].nil?
            @DataSourceList = []
            params['DataSourceList'].each do |i|
              datasourceitem_tmp = DataSourceItem.new
              datasourceitem_tmp.deserialize(i)
              @DataSourceList << datasourceitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBForwardConfig请求参数结构体
      class DescribeLibraDBForwardConfigRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 只读分析引擎实例id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeLibraDBForwardConfig返回参数结构体
      class DescribeLibraDBForwardConfigResponse < TencentCloud::Common::AbstractModel
        # @param ForwardMode: 是否开启转发
        # @type ForwardMode: String
        # @param ForwardList: 转发列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ForwardList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ForwardMode, :ForwardList, :RequestId

        def initialize(forwardmode=nil, forwardlist=nil, requestid=nil)
          @ForwardMode = forwardmode
          @ForwardList = forwardlist
          @RequestId = requestid
        end

        def deserialize(params)
          @ForwardMode = params['ForwardMode']
          unless params['ForwardList'].nil?
            @ForwardList = []
            params['ForwardList'].each do |i|
              forwardinstanceinfo_tmp = ForwardInstanceInfo.new
              forwardinstanceinfo_tmp.deserialize(i)
              @ForwardList << forwardinstanceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBInstanceDetail请求参数结构体
      class DescribeLibraDBInstanceDetailRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceId: <p>只读分析引擎实例 ID</p>
        # @type InstanceId: String

        attr_accessor :ClusterId, :InstanceId

        def initialize(clusterid=nil, instanceid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeLibraDBInstanceDetail返回参数结构体
      class DescribeLibraDBInstanceDetailResponse < TencentCloud::Common::AbstractModel
        # @param Uin: <p>主账号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uin: String
        # @param AppId: <p>账号唯一ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param ClusterId: <p>集群ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param ClusterName: <p>集群名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterName: String
        # @param InstanceId: <p>实例ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceName: String
        # @param ProjectId: <p>项目ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: Integer
        # @param Region: <p>地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param Zone: <p>可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String
        # @param Status: <p>实例状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param StatusDesc: <p>状态描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StatusDesc: String
        # @param LibraDBVersion: <p>Libra分析引擎版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LibraDBVersion: String
        # @param Cpu: <p>cpu核数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cpu: Integer
        # @param Memory: <p>内存大小</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Memory: Integer
        # @param Storage: <p>存储大小</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Storage: Integer
        # @param StorageType: <p>存储类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: String
        # @param InstanceType: <p>实例类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceType: String
        # @param InstanceRole: <p>实例角色</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceRole: String
        # @param UpdateTime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param PayMode: <p>售卖方式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PayMode: Integer
        # @param PeriodStartTime: <p>售卖开始时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PeriodStartTime: String
        # @param PeriodEndTime: <p>售卖结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PeriodEndTime: String
        # @param RenewFlag: <p>续费标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RenewFlag: Integer
        # @param NetType: <p>网络类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NetType: Integer
        # @param VpcId: <p>私有网络ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param Vip: <p>虚拟IP</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Vip: String
        # @param Vport: <p>端口</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Vport: Integer
        # @param InstanceNetInfo: <p>实例网络信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceNetInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.InstanceNetInfo`
        # @param ResourceTags: <p>实例标签信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceTags: Array
        # @param NodeInfo: <p>实例节点信息</p>
        # @type NodeInfo: Array
        # @param NodeCount: <p>实例节点个数</p>
        # @type NodeCount: Integer
        # @param AnalysisUpgradeVersionInfo: <p>分析实例升级版本之后信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisUpgradeVersionInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.UpgradeAnalysisInstanceVersionInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Uin, :AppId, :ClusterId, :ClusterName, :InstanceId, :InstanceName, :ProjectId, :Region, :Zone, :Status, :StatusDesc, :LibraDBVersion, :Cpu, :Memory, :Storage, :StorageType, :InstanceType, :InstanceRole, :UpdateTime, :CreateTime, :PayMode, :PeriodStartTime, :PeriodEndTime, :RenewFlag, :NetType, :VpcId, :SubnetId, :Vip, :Vport, :InstanceNetInfo, :ResourceTags, :NodeInfo, :NodeCount, :AnalysisUpgradeVersionInfo, :RequestId

        def initialize(uin=nil, appid=nil, clusterid=nil, clustername=nil, instanceid=nil, instancename=nil, projectid=nil, region=nil, zone=nil, status=nil, statusdesc=nil, libradbversion=nil, cpu=nil, memory=nil, storage=nil, storagetype=nil, instancetype=nil, instancerole=nil, updatetime=nil, createtime=nil, paymode=nil, periodstarttime=nil, periodendtime=nil, renewflag=nil, nettype=nil, vpcid=nil, subnetid=nil, vip=nil, vport=nil, instancenetinfo=nil, resourcetags=nil, nodeinfo=nil, nodecount=nil, analysisupgradeversioninfo=nil, requestid=nil)
          @Uin = uin
          @AppId = appid
          @ClusterId = clusterid
          @ClusterName = clustername
          @InstanceId = instanceid
          @InstanceName = instancename
          @ProjectId = projectid
          @Region = region
          @Zone = zone
          @Status = status
          @StatusDesc = statusdesc
          @LibraDBVersion = libradbversion
          @Cpu = cpu
          @Memory = memory
          @Storage = storage
          @StorageType = storagetype
          @InstanceType = instancetype
          @InstanceRole = instancerole
          @UpdateTime = updatetime
          @CreateTime = createtime
          @PayMode = paymode
          @PeriodStartTime = periodstarttime
          @PeriodEndTime = periodendtime
          @RenewFlag = renewflag
          @NetType = nettype
          @VpcId = vpcid
          @SubnetId = subnetid
          @Vip = vip
          @Vport = vport
          @InstanceNetInfo = instancenetinfo
          @ResourceTags = resourcetags
          @NodeInfo = nodeinfo
          @NodeCount = nodecount
          @AnalysisUpgradeVersionInfo = analysisupgradeversioninfo
          @RequestId = requestid
        end

        def deserialize(params)
          @Uin = params['Uin']
          @AppId = params['AppId']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @ProjectId = params['ProjectId']
          @Region = params['Region']
          @Zone = params['Zone']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @LibraDBVersion = params['LibraDBVersion']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Storage = params['Storage']
          @StorageType = params['StorageType']
          @InstanceType = params['InstanceType']
          @InstanceRole = params['InstanceRole']
          @UpdateTime = params['UpdateTime']
          @CreateTime = params['CreateTime']
          @PayMode = params['PayMode']
          @PeriodStartTime = params['PeriodStartTime']
          @PeriodEndTime = params['PeriodEndTime']
          @RenewFlag = params['RenewFlag']
          @NetType = params['NetType']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Vip = params['Vip']
          @Vport = params['Vport']
          unless params['InstanceNetInfo'].nil?
            @InstanceNetInfo = InstanceNetInfo.new
            @InstanceNetInfo.deserialize(params['InstanceNetInfo'])
          end
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ResourceTags << tag_tmp
            end
          end
          unless params['NodeInfo'].nil?
            @NodeInfo = []
            params['NodeInfo'].each do |i|
              libradbnodeinfo_tmp = LibraDBNodeInfo.new
              libradbnodeinfo_tmp.deserialize(i)
              @NodeInfo << libradbnodeinfo_tmp
            end
          end
          @NodeCount = params['NodeCount']
          unless params['AnalysisUpgradeVersionInfo'].nil?
            @AnalysisUpgradeVersionInfo = UpgradeAnalysisInstanceVersionInfo.new
            @AnalysisUpgradeVersionInfo.deserialize(params['AnalysisUpgradeVersionInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBInstanceSpecs请求参数结构体
      class DescribeLibraDBInstanceSpecsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLibraDBInstanceSpecs返回参数结构体
      class DescribeLibraDBInstanceSpecsResponse < TencentCloud::Common::AbstractModel
        # @param InstanceSpecSet: 该地域实例规格信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceSpecSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceSpecSet, :RequestId

        def initialize(instancespecset=nil, requestid=nil)
          @InstanceSpecSet = instancespecset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstanceSpecSet'].nil?
            @InstanceSpecSet = []
            params['InstanceSpecSet'].each do |i|
              regioninstancespecinfo_tmp = RegionInstanceSpecInfo.new
              regioninstancespecinfo_tmp.deserialize(i)
              @InstanceSpecSet << regioninstancespecinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLibraDBSlowLogs请求参数结构体
      class DescribeLibraDBSlowLogsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 只读分析引擎实例 ID
        # @type InstanceId: String
        # @param StartTime: 开始时间,1753171200。
        # @type StartTime: Integer
        # @param EndTime: 结束时间,1753171200。
        # @type EndTime: Integer
        # @param Limit: 日志单页条数限制:0-200。
        # @type Limit: String
        # @param Offset: 日志分页，大于0。
        # @type Offset: String
        # @param Order: 日志排序方式，DESC-降序，ASC-升序。
        # @type Order: String
        # @param OrderBy: 日志排序条件。
        # @type OrderBy: String
        # @param LogFilter: 过滤条件。
        # @type LogFilter: Array

        attr_accessor :InstanceId, :StartTime, :EndTime, :Limit, :Offset, :Order, :OrderBy, :LogFilter

        def initialize(instanceid=nil, starttime=nil, endtime=nil, limit=nil, offset=nil, order=nil, orderby=nil, logfilter=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Limit = limit
          @Offset = offset
          @Order = order
          @OrderBy = orderby
          @LogFilter = logfilter
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @OrderBy = params['OrderBy']
          unless params['LogFilter'].nil?
            @LogFilter = []
            params['LogFilter'].each do |i|
              logfilter_tmp = LogFilter.new
              logfilter_tmp.deserialize(i)
              @LogFilter << logfilter_tmp
            end
          end
        end
      end

      # DescribeLibraDBSlowLogs返回参数结构体
      class DescribeLibraDBSlowLogsResponse < TencentCloud::Common::AbstractModel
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

      # DescribeLibraDBVersion请求参数结构体
      class DescribeLibraDBVersionRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeLibraDBVersion返回参数结构体
      class DescribeLibraDBVersionResponse < TencentCloud::Common::AbstractModel
        # @param VersionList: 版本列表
        # @type VersionList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VersionList, :RequestId

        def initialize(versionlist=nil, requestid=nil)
          @VersionList = versionlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VersionList'].nil?
            @VersionList = []
            params['VersionList'].each do |i|
              libradbversion_tmp = LibraDBVersion.new
              libradbversion_tmp.deserialize(i)
              @VersionList << libradbversion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMaintainPeriod请求参数结构体
      class DescribeMaintainPeriodRequest < TencentCloud::Common::AbstractModel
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

      # DescribeMaintainPeriod返回参数结构体
      class DescribeMaintainPeriodResponse < TencentCloud::Common::AbstractModel
        # @param MaintainWeekDays: 维护week days
        # @type MaintainWeekDays: Array
        # @param MaintainStartTime: 维护开始时间，单位秒
        # @type MaintainStartTime: Integer
        # @param MaintainDuration: 维护时长，单位秒
        # @type MaintainDuration: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MaintainWeekDays, :MaintainStartTime, :MaintainDuration, :RequestId

        def initialize(maintainweekdays=nil, maintainstarttime=nil, maintainduration=nil, requestid=nil)
          @MaintainWeekDays = maintainweekdays
          @MaintainStartTime = maintainstarttime
          @MaintainDuration = maintainduration
          @RequestId = requestid
        end

        def deserialize(params)
          @MaintainWeekDays = params['MaintainWeekDays']
          @MaintainStartTime = params['MaintainStartTime']
          @MaintainDuration = params['MaintainDuration']
          @RequestId = params['RequestId']
        end
      end

      # DescribeParamTemplateDetail请求参数结构体
      class DescribeParamTemplateDetailRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 参数模板ID
        # @type TemplateId: Integer

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeParamTemplateDetail返回参数结构体
      class DescribeParamTemplateDetailResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: 参数模板ID
        # @type TemplateId: Integer
        # @param TemplateName: 参数模板名称
        # @type TemplateName: String
        # @param TemplateDescription: 参数模板描述
        # @type TemplateDescription: String
        # @param EngineVersion: 引擎版本
        # @type EngineVersion: String
        # @param TotalCount: 参数总条数
        # @type TotalCount: Integer
        # @param Items: 参数列表
        # @type Items: Array
        # @param DbMode: 数据库类型，可选值：NORMAL，SERVERLESS
        # @type DbMode: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TemplateId, :TemplateName, :TemplateDescription, :EngineVersion, :TotalCount, :Items, :DbMode, :RequestId

        def initialize(templateid=nil, templatename=nil, templatedescription=nil, engineversion=nil, totalcount=nil, items=nil, dbmode=nil, requestid=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @TemplateDescription = templatedescription
          @EngineVersion = engineversion
          @TotalCount = totalcount
          @Items = items
          @DbMode = dbmode
          @RequestId = requestid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @TemplateDescription = params['TemplateDescription']
          @EngineVersion = params['EngineVersion']
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              paramdetail_tmp = ParamDetail.new
              paramdetail_tmp.deserialize(i)
              @Items << paramdetail_tmp
            end
          end
          @DbMode = params['DbMode']
          @RequestId = params['RequestId']
        end
      end

      # DescribeParamTemplates请求参数结构体
      class DescribeParamTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param EngineVersions: 数据库引擎版本号
        # @type EngineVersions: Array
        # @param TemplateNames: 模板名称
        # @type TemplateNames: Array
        # @param TemplateIds: 模板ID
        # @type TemplateIds: Array
        # @param DbModes: 数据库类型，可选值：NORMAL，SERVERLESS
        # @type DbModes: Array
        # @param Offset: 查询偏移量
        # @type Offset: Integer
        # @param Limit: 查询限制条数
        # @type Limit: Integer
        # @param Products: 查询的模板对应的产品类型
        # @type Products: Array
        # @param TemplateTypes: 模板类型
        # @type TemplateTypes: Array
        # @param EngineTypes: 版本类型
        # @type EngineTypes: Array
        # @param OrderBy: 返回结果的排序字段
        # @type OrderBy: String
        # @param OrderDirection: 排序方式（asc、desc）
        # @type OrderDirection: String

        attr_accessor :EngineVersions, :TemplateNames, :TemplateIds, :DbModes, :Offset, :Limit, :Products, :TemplateTypes, :EngineTypes, :OrderBy, :OrderDirection

        def initialize(engineversions=nil, templatenames=nil, templateids=nil, dbmodes=nil, offset=nil, limit=nil, products=nil, templatetypes=nil, enginetypes=nil, orderby=nil, orderdirection=nil)
          @EngineVersions = engineversions
          @TemplateNames = templatenames
          @TemplateIds = templateids
          @DbModes = dbmodes
          @Offset = offset
          @Limit = limit
          @Products = products
          @TemplateTypes = templatetypes
          @EngineTypes = enginetypes
          @OrderBy = orderby
          @OrderDirection = orderdirection
        end

        def deserialize(params)
          @EngineVersions = params['EngineVersions']
          @TemplateNames = params['TemplateNames']
          @TemplateIds = params['TemplateIds']
          @DbModes = params['DbModes']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Products = params['Products']
          @TemplateTypes = params['TemplateTypes']
          @EngineTypes = params['EngineTypes']
          @OrderBy = params['OrderBy']
          @OrderDirection = params['OrderDirection']
        end
      end

      # DescribeParamTemplates返回参数结构体
      class DescribeParamTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 参数模板数量
        # @type TotalCount: Integer
        # @param Items: 参数模板信息
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Items, :RequestId

        def initialize(totalcount=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              paramtemplatelistinfo_tmp = ParamTemplateListInfo.new
              paramtemplatelistinfo_tmp.deserialize(i)
              @Items << paramtemplatelistinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProjectSecurityGroups请求参数结构体
      class DescribeProjectSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID
        # @type ProjectId: Integer
        # @param Limit: 限制量
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param SearchKey: 搜索关键字
        # @type SearchKey: String

        attr_accessor :ProjectId, :Limit, :Offset, :SearchKey

        def initialize(projectid=nil, limit=nil, offset=nil, searchkey=nil)
          @ProjectId = projectid
          @Limit = limit
          @Offset = offset
          @SearchKey = searchkey
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @SearchKey = params['SearchKey']
        end
      end

      # DescribeProjectSecurityGroups返回参数结构体
      class DescribeProjectSecurityGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Groups: 安全组详情
        # @type Groups: Array
        # @param Total: 总数量
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Groups, :Total, :RequestId

        def initialize(groups=nil, total=nil, requestid=nil)
          @Groups = groups
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              securitygroup_tmp = SecurityGroup.new
              securitygroup_tmp.deserialize(i)
              @Groups << securitygroup_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProxies请求参数结构体
      class DescribeProxiesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群 ID（该参数必传，例如 cynosdbmysql-2u2mh111）。</p>
        # @type ClusterId: String
        # @param Limit: <p>返回数量，默认为 20，最大值为 100</p>
        # @type Limit: Integer
        # @param Offset: <p>记录偏移量，默认值为0</p>
        # @type Offset: Integer
        # @param OrderBy: <p>排序字段，取值范围：</p><li> CREATETIME：创建时间</li><li> PERIODENDTIME：过期时间</li>
        # @type OrderBy: String
        # @param OrderByType: <p>排序类型，取值范围：</p><li> ASC：升序排序 </li><li> DESC：降序排序 </li>
        # @type OrderByType: String
        # @param Filters: <p>搜索条件，若存在多个 Filter 时，Filter 间的关系为逻辑与（AND）关系。<br>说明：此参数当前仅支持 Status 和 ProxyGroupId 两种过滤条件。</p>
        # @type Filters: Array

        attr_accessor :ClusterId, :Limit, :Offset, :OrderBy, :OrderByType, :Filters

        def initialize(clusterid=nil, limit=nil, offset=nil, orderby=nil, orderbytype=nil, filters=nil)
          @ClusterId = clusterid
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Filters = filters
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              queryparamfilter_tmp = QueryParamFilter.new
              queryparamfilter_tmp.deserialize(i)
              @Filters << queryparamfilter_tmp
            end
          end
        end
      end

      # DescribeProxies返回参数结构体
      class DescribeProxiesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>数据库代理组数</p>
        # @type TotalCount: Integer
        # @param ProxyGroupInfos: <p>数据库代理组列表</p>
        # @type ProxyGroupInfos: Array
        # @param ProxyNodeInfos: <p>数据库代理节点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProxyNodeInfos: Array
        # @param ColumnStoreProxyForward: <p>sql自动转发</p>
        # @type ColumnStoreProxyForward: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ProxyGroupInfos, :ProxyNodeInfos, :ColumnStoreProxyForward, :RequestId

        def initialize(totalcount=nil, proxygroupinfos=nil, proxynodeinfos=nil, columnstoreproxyforward=nil, requestid=nil)
          @TotalCount = totalcount
          @ProxyGroupInfos = proxygroupinfos
          @ProxyNodeInfos = proxynodeinfos
          @ColumnStoreProxyForward = columnstoreproxyforward
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ProxyGroupInfos'].nil?
            @ProxyGroupInfos = []
            params['ProxyGroupInfos'].each do |i|
              proxygroupinfo_tmp = ProxyGroupInfo.new
              proxygroupinfo_tmp.deserialize(i)
              @ProxyGroupInfos << proxygroupinfo_tmp
            end
          end
          unless params['ProxyNodeInfos'].nil?
            @ProxyNodeInfos = []
            params['ProxyNodeInfos'].each do |i|
              proxynodeinfo_tmp = ProxyNodeInfo.new
              proxynodeinfo_tmp.deserialize(i)
              @ProxyNodeInfos << proxynodeinfo_tmp
            end
          end
          @ColumnStoreProxyForward = params['ColumnStoreProxyForward']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProxyNodes请求参数结构体
      class DescribeProxyNodesRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 返回数量，默认为 20，最大值为 100
        # @type Limit: Integer
        # @param Offset: 记录偏移量，默认值为0
        # @type Offset: Integer
        # @param OrderBy: 排序字段，取值范围：
        # <li> CREATETIME：创建时间</li>
        # <li> PERIODENDTIME：过期时间</li>
        # @type OrderBy: String
        # @param OrderByType: 排序类型，取值范围：
        # <li> ASC：升序排序 </li>
        # <li> DESC：降序排序 </li>
        # @type OrderByType: String
        # @param Filters: 搜索条件，若存在多个Filter时，Filter间的关系为逻辑与（AND）关系。目前支持的搜索字段：Status、ProxyNodeId、ClusterId、OssProxyNodeName。
        # @type Filters: Array

        attr_accessor :Limit, :Offset, :OrderBy, :OrderByType, :Filters

        def initialize(limit=nil, offset=nil, orderby=nil, orderbytype=nil, filters=nil)
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Filters = filters
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              queryfilter_tmp = QueryFilter.new
              queryfilter_tmp.deserialize(i)
              @Filters << queryfilter_tmp
            end
          end
        end
      end

      # DescribeProxyNodes返回参数结构体
      class DescribeProxyNodesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 数据库代理节点总数
        # @type TotalCount: Integer
        # @param ProxyNodeInfos: 数据库代理节点列表
        # @type ProxyNodeInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ProxyNodeInfos, :RequestId

        def initialize(totalcount=nil, proxynodeinfos=nil, requestid=nil)
          @TotalCount = totalcount
          @ProxyNodeInfos = proxynodeinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ProxyNodeInfos'].nil?
            @ProxyNodeInfos = []
            params['ProxyNodeInfos'].each do |i|
              proxynodeinfo_tmp = ProxyNodeInfo.new
              proxynodeinfo_tmp.deserialize(i)
              @ProxyNodeInfos << proxynodeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProxySpecs请求参数结构体
      class DescribeProxySpecsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeProxySpecs返回参数结构体
      class DescribeProxySpecsResponse < TencentCloud::Common::AbstractModel
        # @param ProxySpecs: 数据库代理规格列表
        # @type ProxySpecs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProxySpecs, :RequestId

        def initialize(proxyspecs=nil, requestid=nil)
          @ProxySpecs = proxyspecs
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProxySpecs'].nil?
            @ProxySpecs = []
            params['ProxySpecs'].each do |i|
              proxyspec_tmp = ProxySpec.new
              proxyspec_tmp.deserialize(i)
              @ProxySpecs << proxyspec_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProxyZoneStocks请求参数结构体
      class DescribeProxyZoneStocksRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区</p>
        # @type Zone: String

        attr_accessor :Zone

        def initialize(zone=nil)
          @Zone = zone
        end

        def deserialize(params)
          @Zone = params['Zone']
        end
      end

      # DescribeProxyZoneStocks返回参数结构体
      class DescribeProxyZoneStocksResponse < TencentCloud::Common::AbstractModel
        # @param ProxyZoneStockInfos: <p>数据库代理地域库存列表</p>
        # @type ProxyZoneStockInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProxyZoneStockInfos, :RequestId

        def initialize(proxyzonestockinfos=nil, requestid=nil)
          @ProxyZoneStockInfos = proxyzonestockinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProxyZoneStockInfos'].nil?
            @ProxyZoneStockInfos = []
            params['ProxyZoneStockInfos'].each do |i|
              proxyzonestockinfo_tmp = ProxyZoneStockInfo.new
              proxyzonestockinfo_tmp.deserialize(i)
              @ProxyZoneStockInfos << proxyzonestockinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # redolog信息
      class DescribeRedoLogListByVaultItem < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ClusterName: <p>集群名称</p>
        # @type ClusterName: String
        # @param RedoFileInfo: <p>RedoLog文件信息</p>
        # @type RedoFileInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.RedoLogItem`

        attr_accessor :ClusterId, :ClusterName, :RedoFileInfo

        def initialize(clusterid=nil, clustername=nil, redofileinfo=nil)
          @ClusterId = clusterid
          @ClusterName = clustername
          @RedoFileInfo = redofileinfo
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          unless params['RedoFileInfo'].nil?
            @RedoFileInfo = RedoLogItem.new
            @RedoFileInfo.deserialize(params['RedoFileInfo'])
          end
        end
      end

      # DescribeRedoLogListByVault请求参数结构体
      class DescribeRedoLogListByVaultRequest < TencentCloud::Common::AbstractModel
        # @param VaultId: 保险箱ID
        # @type VaultId: String
        # @param BackupIds: 备份ID列表
        # @type BackupIds: Array
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param BackupNames: 备份名称列表
        # @type BackupNames: Array
        # @param FileNames: 文件名称列表
        # @type FileNames: Array
        # @param Limit: 每页数量，范围(0,100]，默认100
        # @type Limit: Integer
        # @param Offset: 偏移量，范围[0,INF)，默认0
        # @type Offset: Integer
        # @param OrderBy: 排序字段，可选值：VaultId,VaultName,BackupSaveSeconds,LockedTime,CreateTime,UpdateTime，默认createTime
        # @type OrderBy: String
        # @param OrderByType: 排序方式，可选值：desc,asc,DESC,ASC，默认desc
        # @type OrderByType: String
        # @param Status: 状态
        # @type Status: String

        attr_accessor :VaultId, :BackupIds, :ClusterId, :BackupNames, :FileNames, :Limit, :Offset, :OrderBy, :OrderByType, :Status

        def initialize(vaultid=nil, backupids=nil, clusterid=nil, backupnames=nil, filenames=nil, limit=nil, offset=nil, orderby=nil, orderbytype=nil, status=nil)
          @VaultId = vaultid
          @BackupIds = backupids
          @ClusterId = clusterid
          @BackupNames = backupnames
          @FileNames = filenames
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Status = status
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @BackupIds = params['BackupIds']
          @ClusterId = params['ClusterId']
          @BackupNames = params['BackupNames']
          @FileNames = params['FileNames']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          @Status = params['Status']
        end
      end

      # DescribeRedoLogListByVault返回参数结构体
      class DescribeRedoLogListByVaultResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的RedoLog文件总数
        # @type TotalCount: Integer
        # @param RedoLogList: RedoLog文件列表
        # @type RedoLogList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RedoLogList, :RequestId

        def initialize(totalcount=nil, redologlist=nil, requestid=nil)
          @TotalCount = totalcount
          @RedoLogList = redologlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['RedoLogList'].nil?
            @RedoLogList = []
            params['RedoLogList'].each do |i|
              describeredologlistbyvaultitem_tmp = DescribeRedoLogListByVaultItem.new
              describeredologlistbyvaultitem_tmp.deserialize(i)
              @RedoLogList << describeredologlistbyvaultitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedoLogs请求参数结构体
      class DescribeRedoLogsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Limit: 每页条数
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param FileNames: redolog文件名
        # @type FileNames: Array

        attr_accessor :ClusterId, :Limit, :Offset, :StartTime, :EndTime, :FileNames

        def initialize(clusterid=nil, limit=nil, offset=nil, starttime=nil, endtime=nil, filenames=nil)
          @ClusterId = clusterid
          @Limit = limit
          @Offset = offset
          @StartTime = starttime
          @EndTime = endtime
          @FileNames = filenames
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @FileNames = params['FileNames']
        end
      end

      # DescribeRedoLogs返回参数结构体
      class DescribeRedoLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param RedoLogs: redo日志信息
        # @type RedoLogs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RedoLogs, :RequestId

        def initialize(totalcount=nil, redologs=nil, requestid=nil)
          @TotalCount = totalcount
          @RedoLogs = redologs
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['RedoLogs'].nil?
            @RedoLogs = []
            params['RedoLogs'].each do |i|
              redologitem_tmp = RedoLogItem.new
              redologitem_tmp.deserialize(i)
              @RedoLogs << redologitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourcePackageDetail请求参数结构体
      class DescribeResourcePackageDetailRequest < TencentCloud::Common::AbstractModel
        # @param PackageId: 资源包唯一ID
        # @type PackageId: String
        # @param ClusterIds: 集群ID
        # @type ClusterIds: Array
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param Offset: 偏移量
        # @type Offset: String
        # @param Limit: 限制
        # @type Limit: String
        # @param InstanceIds: 实例D
        # @type InstanceIds: Array

        attr_accessor :PackageId, :ClusterIds, :StartTime, :EndTime, :Offset, :Limit, :InstanceIds

        def initialize(packageid=nil, clusterids=nil, starttime=nil, endtime=nil, offset=nil, limit=nil, instanceids=nil)
          @PackageId = packageid
          @ClusterIds = clusterids
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @PackageId = params['PackageId']
          @ClusterIds = params['ClusterIds']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @InstanceIds = params['InstanceIds']
        end
      end

      # DescribeResourcePackageDetail返回参数结构体
      class DescribeResourcePackageDetailResponse < TencentCloud::Common::AbstractModel
        # @param Total: 资源包抵扣总数
        # @type Total: Integer
        # @param Detail: 资源包明细说明
        # @type Detail: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Detail, :RequestId

        def initialize(total=nil, detail=nil, requestid=nil)
          @Total = total
          @Detail = detail
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Detail'].nil?
            @Detail = []
            params['Detail'].each do |i|
              packagedetail_tmp = PackageDetail.new
              packagedetail_tmp.deserialize(i)
              @Detail << packagedetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourcePackageList请求参数结构体
      class DescribeResourcePackageListRequest < TencentCloud::Common::AbstractModel
        # @param PackageId: 资源包唯一ID
        # @type PackageId: Array
        # @param PackageName: 资源包名称
        # @type PackageName: Array
        # @param PackageType: 资源包类型
        # CCU-计算资源包，DISK-存储资源包
        # @type PackageType: Array
        # @param PackageRegion: 资源包使用地域
        # china-中国内地通用，overseas-港澳台及海外通用
        # @type PackageRegion: Array
        # @param Status: 资源包状态
        # creating-创建中；
        # using-使用中；
        # expired-已过期；
        # normal_finish-使用完；
        # apply_refund-申请退费中；
        # refund-已退费。
        # @type Status: Array
        # @param OrderBy: 排序条件，支持排序条件:startTime-生效时间，
        # expireTime-过期时间，packageUsedSpec-使用容量，packageTotalSpec-总存储量。
        # 按照数组顺序排列；
        # @type OrderBy: Array
        # @param OrderDirection: 排序方式，DESC-降序，ASC-升序
        # @type OrderDirection: String
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 限制
        # @type Limit: Integer

        attr_accessor :PackageId, :PackageName, :PackageType, :PackageRegion, :Status, :OrderBy, :OrderDirection, :Offset, :Limit

        def initialize(packageid=nil, packagename=nil, packagetype=nil, packageregion=nil, status=nil, orderby=nil, orderdirection=nil, offset=nil, limit=nil)
          @PackageId = packageid
          @PackageName = packagename
          @PackageType = packagetype
          @PackageRegion = packageregion
          @Status = status
          @OrderBy = orderby
          @OrderDirection = orderdirection
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @PackageId = params['PackageId']
          @PackageName = params['PackageName']
          @PackageType = params['PackageType']
          @PackageRegion = params['PackageRegion']
          @Status = params['Status']
          @OrderBy = params['OrderBy']
          @OrderDirection = params['OrderDirection']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeResourcePackageList返回参数结构体
      class DescribeResourcePackageListResponse < TencentCloud::Common::AbstractModel
        # @param Total: 资源包总数
        # @type Total: Integer
        # @param Detail: 资源包明细
        # @type Detail: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Detail, :RequestId

        def initialize(total=nil, detail=nil, requestid=nil)
          @Total = total
          @Detail = detail
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Detail'].nil?
            @Detail = []
            params['Detail'].each do |i|
              package_tmp = Package.new
              package_tmp.deserialize(i)
              @Detail << package_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourcePackageSaleSpec请求参数结构体
      class DescribeResourcePackageSaleSpecRequest < TencentCloud::Common::AbstractModel
        # @param InstanceType: 实例类型
        # @type InstanceType: String
        # @param PackageRegion: 资源包使用地域
        # china-中国内地通用，overseas-港澳台及海外通用
        # @type PackageRegion: String
        # @param PackageType: 资源包类型
        # CCU-计算资源包
        # DISK-存储资源包
        # @type PackageType: String
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 限制
        # @type Limit: Integer

        attr_accessor :InstanceType, :PackageRegion, :PackageType, :Offset, :Limit

        def initialize(instancetype=nil, packageregion=nil, packagetype=nil, offset=nil, limit=nil)
          @InstanceType = instancetype
          @PackageRegion = packageregion
          @PackageType = packagetype
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceType = params['InstanceType']
          @PackageRegion = params['PackageRegion']
          @PackageType = params['PackageType']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeResourcePackageSaleSpec返回参数结构体
      class DescribeResourcePackageSaleSpecResponse < TencentCloud::Common::AbstractModel
        # @param Total: 可售卖资源包规格总数
        # @type Total: Integer
        # @param Detail: 资源包明细说明
        # @type Detail: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Detail, :RequestId

        def initialize(total=nil, detail=nil, requestid=nil)
          @Total = total
          @Detail = detail
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Detail'].nil?
            @Detail = []
            params['Detail'].each do |i|
              salepackagespec_tmp = SalePackageSpec.new
              salepackagespec_tmp.deserialize(i)
              @Detail << salepackagespec_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourcesByDealName请求参数结构体
      class DescribeResourcesByDealNameRequest < TencentCloud::Common::AbstractModel
        # @param DealName: 计费订单ID（如果计费还没回调业务发货，可能出现错误码InvalidParameterValue.DealNameNotFound，这种情况需要业务重试DescribeResourcesByDealName接口直到成功）。
        # DealName与DealNames至少应输入一项，两者都传时以DealName为准。
        # @type DealName: String
        # @param DealNames: 计费订单ID列表，可以一次查询若干条订单ID对应资源信息（如果计费还没回调业务发货，可能出现错误码InvalidParameterValue.DealNameNotFound，这种情况需要业务重试DescribeResourcesByDealName接口直到成功）。
        # DealName与DealNames至少应输入一项，两者都传时以DealName为准。
        # @type DealNames: Array

        attr_accessor :DealName, :DealNames

        def initialize(dealname=nil, dealnames=nil)
          @DealName = dealname
          @DealNames = dealnames
        end

        def deserialize(params)
          @DealName = params['DealName']
          @DealNames = params['DealNames']
        end
      end

      # DescribeResourcesByDealName返回参数结构体
      class DescribeResourcesByDealNameResponse < TencentCloud::Common::AbstractModel
        # @param BillingResourceInfos: 计费资源id信息数组
        # @type BillingResourceInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BillingResourceInfos, :RequestId

        def initialize(billingresourceinfos=nil, requestid=nil)
          @BillingResourceInfos = billingresourceinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BillingResourceInfos'].nil?
            @BillingResourceInfos = []
            params['BillingResourceInfos'].each do |i|
              billingresourceinfo_tmp = BillingResourceInfo.new
              billingresourceinfo_tmp.deserialize(i)
              @BillingResourceInfos << billingresourceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRollbackTimeRange请求参数结构体
      class DescribeRollbackTimeRangeRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param VaultId: 保险箱id
        # @type VaultId: String
        # @param VaultRegion: 保险箱地域
        # @type VaultRegion: String

        attr_accessor :ClusterId, :VaultId, :VaultRegion

        def initialize(clusterid=nil, vaultid=nil, vaultregion=nil)
          @ClusterId = clusterid
          @VaultId = vaultid
          @VaultRegion = vaultregion
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @VaultId = params['VaultId']
          @VaultRegion = params['VaultRegion']
        end
      end

      # DescribeRollbackTimeRange返回参数结构体
      class DescribeRollbackTimeRangeResponse < TencentCloud::Common::AbstractModel
        # @param TimeRangeStart: 有效回归时间范围开始时间点（已废弃）
        # @type TimeRangeStart: String
        # @param TimeRangeEnd: 有效回归时间范围结束时间点（已废弃）
        # @type TimeRangeEnd: String
        # @param RollbackTimeRanges: 可回档时间范围
        # @type RollbackTimeRanges: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TimeRangeStart, :TimeRangeEnd, :RollbackTimeRanges, :RequestId

        def initialize(timerangestart=nil, timerangeend=nil, rollbacktimeranges=nil, requestid=nil)
          @TimeRangeStart = timerangestart
          @TimeRangeEnd = timerangeend
          @RollbackTimeRanges = rollbacktimeranges
          @RequestId = requestid
        end

        def deserialize(params)
          @TimeRangeStart = params['TimeRangeStart']
          @TimeRangeEnd = params['TimeRangeEnd']
          unless params['RollbackTimeRanges'].nil?
            @RollbackTimeRanges = []
            params['RollbackTimeRanges'].each do |i|
              rollbacktimerange_tmp = RollbackTimeRange.new
              rollbacktimerange_tmp.deserialize(i)
              @RollbackTimeRanges << rollbacktimerange_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSQLExecutionPlan请求参数结构体
      class DescribeSQLExecutionPlanRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param TemplateID: <p>SQL模板ID</p>
        # @type TemplateID: String
        # @param PlanDetailId: <p>计划详情序列号</p>
        # @type PlanDetailId: Integer

        attr_accessor :ClusterId, :InstanceId, :TemplateID, :PlanDetailId

        def initialize(clusterid=nil, instanceid=nil, templateid=nil, plandetailid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
          @TemplateID = templateid
          @PlanDetailId = plandetailid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          @TemplateID = params['TemplateID']
          @PlanDetailId = params['PlanDetailId']
        end
      end

      # DescribeSQLExecutionPlan返回参数结构体
      class DescribeSQLExecutionPlanResponse < TencentCloud::Common::AbstractModel
        # @param PlanDetail: <p>执行计划详情</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PlanDetail: :class:`Tencentcloud::Cynosdb.v20190107.models.ExecutionPlanDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PlanDetail, :RequestId

        def initialize(plandetail=nil, requestid=nil)
          @PlanDetail = plandetail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PlanDetail'].nil?
            @PlanDetail = ExecutionPlanDetail.new
            @PlanDetail.deserialize(params['PlanDetail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSSLStatus请求参数结构体
      class DescribeSSLStatusRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String

        attr_accessor :ClusterId, :InstanceId

        def initialize(clusterid=nil, instanceid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeSSLStatus返回参数结构体
      class DescribeSSLStatusResponse < TencentCloud::Common::AbstractModel
        # @param IsOpenSSL: <p>yes-开启，no-关闭</p>
        # @type IsOpenSSL: String
        # @param DownloadUrl: <p>证书下载地址</p>
        # @type DownloadUrl: String
        # @param CertType: <p>证书类型</p><p>枚举值：</p><ul><li>platform： 云端证书</li><li>custom： 自定义证书</li></ul>
        # @type CertType: String
        # @param CertDetail: <p>自定义证书详情，仅 CertType=custom 时有值。</p>
        # @type CertDetail: :class:`Tencentcloud::Cynosdb.v20190107.models.CertDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IsOpenSSL, :DownloadUrl, :CertType, :CertDetail, :RequestId

        def initialize(isopenssl=nil, downloadurl=nil, certtype=nil, certdetail=nil, requestid=nil)
          @IsOpenSSL = isopenssl
          @DownloadUrl = downloadurl
          @CertType = certtype
          @CertDetail = certdetail
          @RequestId = requestid
        end

        def deserialize(params)
          @IsOpenSSL = params['IsOpenSSL']
          @DownloadUrl = params['DownloadUrl']
          @CertType = params['CertType']
          unless params['CertDetail'].nil?
            @CertDetail = CertDetail.new
            @CertDetail.deserialize(params['CertDetail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSaveBackupClusters请求参数结构体
      class DescribeSaveBackupClustersRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 每页条数
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Filters: 检索条件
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
              querysimplefilter_tmp = QuerySimpleFilter.new
              querysimplefilter_tmp.deserialize(i)
              @Filters << querysimplefilter_tmp
            end
          end
        end
      end

      # DescribeSaveBackupClusters返回参数结构体
      class DescribeSaveBackupClustersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param SaveBackupClusterInfos: 遗留备份信息
        # @type SaveBackupClusterInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SaveBackupClusterInfos, :RequestId

        def initialize(totalcount=nil, savebackupclusterinfos=nil, requestid=nil)
          @TotalCount = totalcount
          @SaveBackupClusterInfos = savebackupclusterinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SaveBackupClusterInfos'].nil?
            @SaveBackupClusterInfos = []
            params['SaveBackupClusterInfos'].each do |i|
              savebackupclusterinfo_tmp = SaveBackupClusterInfo.new
              savebackupclusterinfo_tmp.deserialize(i)
              @SaveBackupClusterInfos << savebackupclusterinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeServerlessInstanceSpecs请求参数结构体
      class DescribeServerlessInstanceSpecsRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param ClusterLevel: <p>集群级别</p>
        # @type ClusterLevel: String

        attr_accessor :Zone, :ClusterLevel

        def initialize(zone=nil, clusterlevel=nil)
          @Zone = zone
          @ClusterLevel = clusterlevel
        end

        def deserialize(params)
          @Zone = params['Zone']
          @ClusterLevel = params['ClusterLevel']
        end
      end

      # DescribeServerlessInstanceSpecs返回参数结构体
      class DescribeServerlessInstanceSpecsResponse < TencentCloud::Common::AbstractModel
        # @param Specs: <p>Serverless实例可选规格</p>
        # @type Specs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Specs, :RequestId

        def initialize(specs=nil, requestid=nil)
          @Specs = specs
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Specs'].nil?
            @Specs = []
            params['Specs'].each do |i|
              serverlessspec_tmp = ServerlessSpec.new
              serverlessspec_tmp.deserialize(i)
              @Specs << serverlessspec_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeServerlessStrategy请求参数结构体
      class DescribeServerlessStrategyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: serverless集群id
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeServerlessStrategy返回参数结构体
      class DescribeServerlessStrategyResponse < TencentCloud::Common::AbstractModel
        # @param AutoPauseDelay: cpu负载为 0 时持续多久（秒）发起自动暂停
        # @type AutoPauseDelay: Integer
        # @param AutoScaleUpDelay: cpu负载超过当前规格核数时，持续多久（秒）发起自动扩容
        # @type AutoScaleUpDelay: Integer
        # @param AutoScaleDownDelay: cpu 负载低于低一级规格核数时，持续多久（秒）发起自动缩容
        # @type AutoScaleDownDelay: Integer
        # @param AutoPause: 是否自动暂停，可能值：
        # yes
        # no
        # @type AutoPause: String
        # @param AutoScaleUp: 集群是否允许向上扩容，可选范围<li>yes</li><li>no</li>
        # @type AutoScaleUp: String
        # @param AutoScaleDown: 集群是否允许向下缩容，可选范围<li>yes</li><li>no</li>
        # @type AutoScaleDown: String
        # @param AutoArchive: 是否开启归档，可选范围<li>yes</li><li>no</li>默认值:yes
        # @type AutoArchive: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoPauseDelay, :AutoScaleUpDelay, :AutoScaleDownDelay, :AutoPause, :AutoScaleUp, :AutoScaleDown, :AutoArchive, :RequestId

        def initialize(autopausedelay=nil, autoscaleupdelay=nil, autoscaledowndelay=nil, autopause=nil, autoscaleup=nil, autoscaledown=nil, autoarchive=nil, requestid=nil)
          @AutoPauseDelay = autopausedelay
          @AutoScaleUpDelay = autoscaleupdelay
          @AutoScaleDownDelay = autoscaledowndelay
          @AutoPause = autopause
          @AutoScaleUp = autoscaleup
          @AutoScaleDown = autoscaledown
          @AutoArchive = autoarchive
          @RequestId = requestid
        end

        def deserialize(params)
          @AutoPauseDelay = params['AutoPauseDelay']
          @AutoScaleUpDelay = params['AutoScaleUpDelay']
          @AutoScaleDownDelay = params['AutoScaleDownDelay']
          @AutoPause = params['AutoPause']
          @AutoScaleUp = params['AutoScaleUp']
          @AutoScaleDown = params['AutoScaleDown']
          @AutoArchive = params['AutoArchive']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSlaveZones请求参数结构体
      class DescribeSlaveZonesRequest < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param OssClusterId: 云架集群ID
        # @type OssClusterId: Integer
        # @param StorageVersion: 存储架构类型。枚举值：1.0/2.0  默认值：1.0
        # @type StorageVersion: String

        attr_accessor :Zone, :OssClusterId, :StorageVersion

        def initialize(zone=nil, ossclusterid=nil, storageversion=nil)
          @Zone = zone
          @OssClusterId = ossclusterid
          @StorageVersion = storageversion
        end

        def deserialize(params)
          @Zone = params['Zone']
          @OssClusterId = params['OssClusterId']
          @StorageVersion = params['StorageVersion']
        end
      end

      # DescribeSlaveZones返回参数结构体
      class DescribeSlaveZonesResponse < TencentCloud::Common::AbstractModel
        # @param SlaveZones: 从可用区
        # @type SlaveZones: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SlaveZones, :RequestId

        def initialize(slavezones=nil, requestid=nil)
          @SlaveZones = slavezones
          @RequestId = requestid
        end

        def deserialize(params)
          @SlaveZones = params['SlaveZones']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSupportProxyVersion请求参数结构体
      class DescribeSupportProxyVersionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。与Zone/DbVersion/CynosVersion二选一：查询存量集群支持的代理版本时必填；不传时表示创建集群前查询场景，需同时传入Zone、DbVersion、CynosVersion</p>
        # @type ClusterId: String
        # @param ProxyGroupId: <p>数据库代理组ID。仅在传入ClusterId时有效，传入时返回当前代理版本号</p>
        # @type ProxyGroupId: String
        # @param Zone: <p>可用区，如ap-guangzhou-3。创建集群前查询场景（不传ClusterId时）必填</p>
        # @type Zone: String
        # @param DbVersion: <p>数据库引擎版本，如5.7、8.0。创建集群前查询场景（不传ClusterId时）必填</p>
        # @type DbVersion: String
        # @param CynosVersion: <p>目标内核版本，如3.1.20.001。创建集群前查询场景（不传ClusterId时）必填</p>
        # @type CynosVersion: String
        # @param StorageVersion: <p>存储版本，枚举值：1.0、2.0。可选，仅创建集群前查询场景有效</p>
        # @type StorageVersion: String

        attr_accessor :ClusterId, :ProxyGroupId, :Zone, :DbVersion, :CynosVersion, :StorageVersion

        def initialize(clusterid=nil, proxygroupid=nil, zone=nil, dbversion=nil, cynosversion=nil, storageversion=nil)
          @ClusterId = clusterid
          @ProxyGroupId = proxygroupid
          @Zone = zone
          @DbVersion = dbversion
          @CynosVersion = cynosversion
          @StorageVersion = storageversion
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ProxyGroupId = params['ProxyGroupId']
          @Zone = params['Zone']
          @DbVersion = params['DbVersion']
          @CynosVersion = params['CynosVersion']
          @StorageVersion = params['StorageVersion']
        end
      end

      # DescribeSupportProxyVersion返回参数结构体
      class DescribeSupportProxyVersionResponse < TencentCloud::Common::AbstractModel
        # @param SupportProxyVersions: <p>支持的数据库代理版本集合</p>
        # @type SupportProxyVersions: Array
        # @param CurrentProxyVersion: <p>当前proxy版本号</p>
        # @type CurrentProxyVersion: String
        # @param SupportProxyVersionDetail: <p>代理版本详情</p>
        # @type SupportProxyVersionDetail: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SupportProxyVersions, :CurrentProxyVersion, :SupportProxyVersionDetail, :RequestId

        def initialize(supportproxyversions=nil, currentproxyversion=nil, supportproxyversiondetail=nil, requestid=nil)
          @SupportProxyVersions = supportproxyversions
          @CurrentProxyVersion = currentproxyversion
          @SupportProxyVersionDetail = supportproxyversiondetail
          @RequestId = requestid
        end

        def deserialize(params)
          @SupportProxyVersions = params['SupportProxyVersions']
          @CurrentProxyVersion = params['CurrentProxyVersion']
          unless params['SupportProxyVersionDetail'].nil?
            @SupportProxyVersionDetail = []
            params['SupportProxyVersionDetail'].each do |i|
              proxyversioninfo_tmp = ProxyVersionInfo.new
              proxyversioninfo_tmp.deserialize(i)
              @SupportProxyVersionDetail << proxyversioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTasks请求参数结构体
      class DescribeTasksRequest < TencentCloud::Common::AbstractModel
        # @param StartTimeBegin: 任务开始时间起始值
        # @type StartTimeBegin: String
        # @param StartTimeEnd: 任务开始时间结束值
        # @type StartTimeEnd: String
        # @param Filters: 过滤条件，支持的搜索字段："ClusterId"、"ClusterName"、"InstanceId"、"InstanceName"、"Status"、"TaskId"、"TaskType"
        # @type Filters: Array
        # @param Limit: 查询列表长度
        # @type Limit: Integer
        # @param Offset: 查询列表偏移量
        # @type Offset: Integer

        attr_accessor :StartTimeBegin, :StartTimeEnd, :Filters, :Limit, :Offset

        def initialize(starttimebegin=nil, starttimeend=nil, filters=nil, limit=nil, offset=nil)
          @StartTimeBegin = starttimebegin
          @StartTimeEnd = starttimeend
          @Filters = filters
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @StartTimeBegin = params['StartTimeBegin']
          @StartTimeEnd = params['StartTimeEnd']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              queryfilter_tmp = QueryFilter.new
              queryfilter_tmp.deserialize(i)
              @Filters << queryfilter_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeTasks返回参数结构体
      class DescribeTasksResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 任务列表总条数
        # @type TotalCount: Integer
        # @param TaskList: 任务列表
        # @type TaskList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TaskList, :RequestId

        def initialize(totalcount=nil, tasklist=nil, requestid=nil)
          @TotalCount = totalcount
          @TaskList = tasklist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['TaskList'].nil?
            @TaskList = []
            params['TaskList'].each do |i|
              biztaskinfo_tmp = BizTaskInfo.new
              biztaskinfo_tmp.deserialize(i)
              @TaskList << biztaskinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 集群信息
      class DescribeVaultBackupClusterInfo < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ClusterName: 集群名称
        # @type ClusterName: String
        # @param ClusterStatus: 集群状态
        # @type ClusterStatus: String
        # @param ClusterRegion: 集群所在地域
        # @type ClusterRegion: String
        # @param ClusterZone: 集群所在可用区
        # @type ClusterZone: String

        attr_accessor :ClusterId, :ClusterName, :ClusterStatus, :ClusterRegion, :ClusterZone

        def initialize(clusterid=nil, clustername=nil, clusterstatus=nil, clusterregion=nil, clusterzone=nil)
          @ClusterId = clusterid
          @ClusterName = clustername
          @ClusterStatus = clusterstatus
          @ClusterRegion = clusterregion
          @ClusterZone = clusterzone
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @ClusterStatus = params['ClusterStatus']
          @ClusterRegion = params['ClusterRegion']
          @ClusterZone = params['ClusterZone']
        end
      end

      # DescribeVaultBackupClusterInfo请求参数结构体
      class DescribeVaultBackupClusterInfoRequest < TencentCloud::Common::AbstractModel
        # @param VaultId: 备份保险箱ID
        # @type VaultId: String

        attr_accessor :VaultId

        def initialize(vaultid=nil)
          @VaultId = vaultid
        end

        def deserialize(params)
          @VaultId = params['VaultId']
        end
      end

      # DescribeVaultBackupClusterInfo返回参数结构体
      class DescribeVaultBackupClusterInfoResponse < TencentCloud::Common::AbstractModel
        # @param ClusterInfos: 保险箱信息
        # @type ClusterInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterInfos, :RequestId

        def initialize(clusterinfos=nil, requestid=nil)
          @ClusterInfos = clusterinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClusterInfos'].nil?
            @ClusterInfos = []
            params['ClusterInfos'].each do |i|
              describevaultbackupclusterinfo_tmp = DescribeVaultBackupClusterInfo.new
              describevaultbackupclusterinfo_tmp.deserialize(i)
              @ClusterInfos << describevaultbackupclusterinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 保险箱信息
      class DescribeVaultsItem < TencentCloud::Common::AbstractModel
        # @param VaultId: 保险箱ID
        # @type VaultId: String
        # @param VaultName: 保险箱名称
        # @type VaultName: String
        # @param VaultDescribe: 保险箱描述
        # @type VaultDescribe: String
        # @param KeyId: 加密密钥ID
        # @type KeyId: String
        # @param KeyRegion: 密钥所在地域
        # @type KeyRegion: String
        # @param KeyType: 密钥类型
        # @type KeyType: String
        # @param BackupFileCount: 备份文件数量
        # @type BackupFileCount: Integer
        # @param BackupFileSize: 备份文件总大小（字节）
        # @type BackupFileSize: Integer
        # @param BinlogFileCount: Binlog文件数量
        # @type BinlogFileCount: Integer
        # @param BinlogFileSize: Binlog文件总大小（字节）
        # @type BinlogFileSize: Integer
        # @param RedoLogFileCount: RedoLog文件数量
        # @type RedoLogFileCount: Integer
        # @param RedoLogFileSize: RedoLog文件总大小（字节）
        # @type RedoLogFileSize: Integer
        # @param Status: 保险箱状态
        # @type Status: String
        # @param BackupSaveSeconds: 备份保留时长（秒）
        # @type BackupSaveSeconds: Integer
        # @param LockedTime: 锁定时间
        # @type LockedTime: String
        # @param Tasks: 关联任务列表
        # @type Tasks: Array
        # @param VaultRegion: 保险箱所在地域
        # @type VaultRegion: String
        # @param AutoCopyConfigs: 自动投递关系
        # @type AutoCopyConfigs: Array

        attr_accessor :VaultId, :VaultName, :VaultDescribe, :KeyId, :KeyRegion, :KeyType, :BackupFileCount, :BackupFileSize, :BinlogFileCount, :BinlogFileSize, :RedoLogFileCount, :RedoLogFileSize, :Status, :BackupSaveSeconds, :LockedTime, :Tasks, :VaultRegion, :AutoCopyConfigs

        def initialize(vaultid=nil, vaultname=nil, vaultdescribe=nil, keyid=nil, keyregion=nil, keytype=nil, backupfilecount=nil, backupfilesize=nil, binlogfilecount=nil, binlogfilesize=nil, redologfilecount=nil, redologfilesize=nil, status=nil, backupsaveseconds=nil, lockedtime=nil, tasks=nil, vaultregion=nil, autocopyconfigs=nil)
          @VaultId = vaultid
          @VaultName = vaultname
          @VaultDescribe = vaultdescribe
          @KeyId = keyid
          @KeyRegion = keyregion
          @KeyType = keytype
          @BackupFileCount = backupfilecount
          @BackupFileSize = backupfilesize
          @BinlogFileCount = binlogfilecount
          @BinlogFileSize = binlogfilesize
          @RedoLogFileCount = redologfilecount
          @RedoLogFileSize = redologfilesize
          @Status = status
          @BackupSaveSeconds = backupsaveseconds
          @LockedTime = lockedtime
          @Tasks = tasks
          @VaultRegion = vaultregion
          @AutoCopyConfigs = autocopyconfigs
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @VaultName = params['VaultName']
          @VaultDescribe = params['VaultDescribe']
          @KeyId = params['KeyId']
          @KeyRegion = params['KeyRegion']
          @KeyType = params['KeyType']
          @BackupFileCount = params['BackupFileCount']
          @BackupFileSize = params['BackupFileSize']
          @BinlogFileCount = params['BinlogFileCount']
          @BinlogFileSize = params['BinlogFileSize']
          @RedoLogFileCount = params['RedoLogFileCount']
          @RedoLogFileSize = params['RedoLogFileSize']
          @Status = params['Status']
          @BackupSaveSeconds = params['BackupSaveSeconds']
          @LockedTime = params['LockedTime']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
          @VaultRegion = params['VaultRegion']
          unless params['AutoCopyConfigs'].nil?
            @AutoCopyConfigs = []
            params['AutoCopyConfigs'].each do |i|
              autocopyconfig_tmp = AutoCopyConfig.new
              autocopyconfig_tmp.deserialize(i)
              @AutoCopyConfigs << autocopyconfig_tmp
            end
          end
        end
      end

      # DescribeVaults请求参数结构体
      class DescribeVaultsRequest < TencentCloud::Common::AbstractModel
        # @param VaultIds: 保险箱ID列表，用于精确筛选
        # @type VaultIds: Array
        # @param VaultName: 保险箱名称，用于模糊筛选
        # @type VaultName: String
        # @param Status: 保险箱状态列表，用于筛选
        # @type Status: Array
        # @param Limit: 每页数量，范围(0,100]，默认100
        # @type Limit: Integer
        # @param Offset: 偏移量，范围[0,+∞)，默认0
        # @type Offset: Integer
        # @param OrderBy: 排序字段，可选值：VaultId, VaultName, BackupSaveSeconds, LockedTime, CreateTime, UpdateTime
        # @type OrderBy: String
        # @param OrderByType: 排序方式，可选值：desc, asc, DESC, ASC
        # @type OrderByType: String

        attr_accessor :VaultIds, :VaultName, :Status, :Limit, :Offset, :OrderBy, :OrderByType

        def initialize(vaultids=nil, vaultname=nil, status=nil, limit=nil, offset=nil, orderby=nil, orderbytype=nil)
          @VaultIds = vaultids
          @VaultName = vaultname
          @Status = status
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
        end

        def deserialize(params)
          @VaultIds = params['VaultIds']
          @VaultName = params['VaultName']
          @Status = params['Status']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
        end
      end

      # DescribeVaults返回参数结构体
      class DescribeVaultsResponse < TencentCloud::Common::AbstractModel
        # @param Vaults: 保险箱列表
        # @type Vaults: Array
        # @param TotalCount: 总数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Vaults, :TotalCount, :RequestId

        def initialize(vaults=nil, totalcount=nil, requestid=nil)
          @Vaults = vaults
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Vaults'].nil?
            @Vaults = []
            params['Vaults'].each do |i|
              describevaultsitem_tmp = DescribeVaultsItem.new
              describevaultsitem_tmp.deserialize(i)
              @Vaults << describevaultsitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeZones请求参数结构体
      class DescribeZonesRequest < TencentCloud::Common::AbstractModel
        # @param IncludeVirtualZones: 是否包含虚拟区
        # @type IncludeVirtualZones: Boolean
        # @param ShowPermission: 是否展示地域下所有可用区，并显示用户每个可用区权限
        # @type ShowPermission: Boolean

        attr_accessor :IncludeVirtualZones, :ShowPermission

        def initialize(includevirtualzones=nil, showpermission=nil)
          @IncludeVirtualZones = includevirtualzones
          @ShowPermission = showpermission
        end

        def deserialize(params)
          @IncludeVirtualZones = params['IncludeVirtualZones']
          @ShowPermission = params['ShowPermission']
        end
      end

      # DescribeZones返回参数结构体
      class DescribeZonesResponse < TencentCloud::Common::AbstractModel
        # @param RegionSet: 地域信息
        # @type RegionSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RegionSet, :RequestId

        def initialize(regionset=nil, requestid=nil)
          @RegionSet = regionset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RegionSet'].nil?
            @RegionSet = []
            params['RegionSet'].each do |i|
              saleregion_tmp = SaleRegion.new
              saleregion_tmp.deserialize(i)
              @RegionSet << saleregion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DisassociateSecurityGroups请求参数结构体
      class DisassociateSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: 实例组 ID 数组，cynosdbmysql-grp-前缀开头或集群 ID。
        # 说明：要获取集群的实例组 ID，可通过 [查询集群实例组](https://cloud.tencent.com/document/product/1003/103934) 进行。
        # @type InstanceIds: Array
        # @param SecurityGroupIds: 要修改的安全组ID列表，一个或者多个安全组ID组成的数组。
        # @type SecurityGroupIds: Array
        # @param Zone: 可用区。
        # 说明：请正确输入集群所在的主可用区，若输入非集群所在的主可用区可能显示调用成功，但实际执行会失败。
        # @type Zone: String

        attr_accessor :InstanceIds, :SecurityGroupIds, :Zone
        extend Gem::Deprecate
        deprecate :Zone, :none, 2026, 12
        deprecate :Zone=, :none, 2026, 12

        def initialize(instanceids=nil, securitygroupids=nil, zone=nil)
          @InstanceIds = instanceids
          @SecurityGroupIds = securitygroupids
          @Zone = zone
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
          @SecurityGroupIds = params['SecurityGroupIds']
          @Zone = params['Zone']
        end
      end

      # DisassociateSecurityGroups返回参数结构体
      class DisassociateSecurityGroupsResponse < TencentCloud::Common::AbstractModel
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

      # DownloadLibraDBClusterList请求参数结构体
      class DownloadLibraDBClusterListRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 限制数
        # @type Limit: Integer
        # @param Offset: 偏移值
        # @type Offset: Integer
        # @param OrderBy: 排序字段
        # @type OrderBy: String
        # @param OrderByType: 排序方式，desc,asc,DESC,ASC
        # @type OrderByType: String
        # @param Filters: 过滤条件
        # @type Filters: Array

        attr_accessor :Limit, :Offset, :OrderBy, :OrderByType, :Filters

        def initialize(limit=nil, offset=nil, orderby=nil, orderbytype=nil, filters=nil)
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Filters = filters
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              queryfilter_tmp = QueryFilter.new
              queryfilter_tmp.deserialize(i)
              @Filters << queryfilter_tmp
            end
          end
        end
      end

      # DownloadLibraDBClusterList返回参数结构体
      class DownloadLibraDBClusterListResponse < TencentCloud::Common::AbstractModel
        # @param ClusterSet: 分析集群信息
        # @type ClusterSet: Array
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterSet, :TotalCount, :RequestId

        def initialize(clusterset=nil, totalcount=nil, requestid=nil)
          @ClusterSet = clusterset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClusterSet'].nil?
            @ClusterSet = []
            params['ClusterSet'].each do |i|
              libraclusterset_tmp = LibraClusterSet.new
              libraclusterset_tmp.deserialize(i)
              @ClusterSet << libraclusterset_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 错误日志导出格式
      class ErrorLogItemExport < TencentCloud::Common::AbstractModel
        # @param Timestamp: 时间
        # @type Timestamp: String
        # @param Level: 日志等级，可选值note, warning，error
        # @type Level: String
        # @param Content: 日志内容
        # @type Content: String

        attr_accessor :Timestamp, :Level, :Content

        def initialize(timestamp=nil, level=nil, content=nil)
          @Timestamp = timestamp
          @Level = level
          @Content = content
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @Level = params['Level']
          @Content = params['Content']
        end
      end

      # 交换实例信息
      class ExchangeInstanceInfo < TencentCloud::Common::AbstractModel
        # @param SrcInstanceInfo: 源实例信息
        # @type SrcInstanceInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.RollbackInstanceInfo`
        # @param DstInstanceInfo: 目标实例信息
        # @type DstInstanceInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.RollbackInstanceInfo`

        attr_accessor :SrcInstanceInfo, :DstInstanceInfo

        def initialize(srcinstanceinfo=nil, dstinstanceinfo=nil)
          @SrcInstanceInfo = srcinstanceinfo
          @DstInstanceInfo = dstinstanceinfo
        end

        def deserialize(params)
          unless params['SrcInstanceInfo'].nil?
            @SrcInstanceInfo = RollbackInstanceInfo.new
            @SrcInstanceInfo.deserialize(params['SrcInstanceInfo'])
          end
          unless params['DstInstanceInfo'].nil?
            @DstInstanceInfo = RollbackInstanceInfo.new
            @DstInstanceInfo.deserialize(params['DstInstanceInfo'])
          end
        end
      end

      # 交换RO组信息
      class ExchangeRoGroupInfo < TencentCloud::Common::AbstractModel
        # @param SrcRoGroupInfo: 源RO组信息
        # @type SrcRoGroupInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.RollbackRoGroupInfo`
        # @param DstRoGroupInfo: 目标RO组信息
        # @type DstRoGroupInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.RollbackRoGroupInfo`

        attr_accessor :SrcRoGroupInfo, :DstRoGroupInfo

        def initialize(srcrogroupinfo=nil, dstrogroupinfo=nil)
          @SrcRoGroupInfo = srcrogroupinfo
          @DstRoGroupInfo = dstrogroupinfo
        end

        def deserialize(params)
          unless params['SrcRoGroupInfo'].nil?
            @SrcRoGroupInfo = RollbackRoGroupInfo.new
            @SrcRoGroupInfo.deserialize(params['SrcRoGroupInfo'])
          end
          unless params['DstRoGroupInfo'].nil?
            @DstRoGroupInfo = RollbackRoGroupInfo.new
            @DstRoGroupInfo.deserialize(params['DstRoGroupInfo'])
          end
        end
      end

      # 执行计划详情
      class ExecutionPlanDetail < TencentCloud::Common::AbstractModel
        # @param TemplateID: <p>模板ID</p>
        # @type TemplateID: String
        # @param Db: <p>数据库名</p>
        # @type Db: String
        # @param SQLSample: <p>原始SQL样例</p>
        # @type SQLSample: String
        # @param SQLSampleRewritten: <p>改写后SQL样例</p>
        # @type SQLSampleRewritten: String
        # @param TablePlanBefore: <p>优化前执行计划- 列表</p>
        # @type TablePlanBefore: Array
        # @param TablePlanAfter: <p>优化后执行计划 - 列表</p>
        # @type TablePlanAfter: Array
        # @param TreePlanBefore: <p>优化前树形执行计划</p>
        # @type TreePlanBefore: String
        # @param TreePlanAfter: <p>优化后树形执行计划</p>
        # @type TreePlanAfter: String
        # @param QueryTimeBefore: <p>优化前查询时间</p>
        # @type QueryTimeBefore: Float
        # @param QueryTimeAfter: <p>优化后查询时间</p>
        # @type QueryTimeAfter: Float
        # @param SQLScanRowsBefore: <p>优化前扫描行数</p>
        # @type SQLScanRowsBefore: Integer
        # @param SQLScanRowsAfter: <p>优化后扫描行数</p>
        # @type SQLScanRowsAfter: Integer

        attr_accessor :TemplateID, :Db, :SQLSample, :SQLSampleRewritten, :TablePlanBefore, :TablePlanAfter, :TreePlanBefore, :TreePlanAfter, :QueryTimeBefore, :QueryTimeAfter, :SQLScanRowsBefore, :SQLScanRowsAfter

        def initialize(templateid=nil, db=nil, sqlsample=nil, sqlsamplerewritten=nil, tableplanbefore=nil, tableplanafter=nil, treeplanbefore=nil, treeplanafter=nil, querytimebefore=nil, querytimeafter=nil, sqlscanrowsbefore=nil, sqlscanrowsafter=nil)
          @TemplateID = templateid
          @Db = db
          @SQLSample = sqlsample
          @SQLSampleRewritten = sqlsamplerewritten
          @TablePlanBefore = tableplanbefore
          @TablePlanAfter = tableplanafter
          @TreePlanBefore = treeplanbefore
          @TreePlanAfter = treeplanafter
          @QueryTimeBefore = querytimebefore
          @QueryTimeAfter = querytimeafter
          @SQLScanRowsBefore = sqlscanrowsbefore
          @SQLScanRowsAfter = sqlscanrowsafter
        end

        def deserialize(params)
          @TemplateID = params['TemplateID']
          @Db = params['Db']
          @SQLSample = params['SQLSample']
          @SQLSampleRewritten = params['SQLSampleRewritten']
          unless params['TablePlanBefore'].nil?
            @TablePlanBefore = []
            params['TablePlanBefore'].each do |i|
              explainrow_tmp = ExplainRow.new
              explainrow_tmp.deserialize(i)
              @TablePlanBefore << explainrow_tmp
            end
          end
          unless params['TablePlanAfter'].nil?
            @TablePlanAfter = []
            params['TablePlanAfter'].each do |i|
              explainrow_tmp = ExplainRow.new
              explainrow_tmp.deserialize(i)
              @TablePlanAfter << explainrow_tmp
            end
          end
          @TreePlanBefore = params['TreePlanBefore']
          @TreePlanAfter = params['TreePlanAfter']
          @QueryTimeBefore = params['QueryTimeBefore']
          @QueryTimeAfter = params['QueryTimeAfter']
          @SQLScanRowsBefore = params['SQLScanRowsBefore']
          @SQLScanRowsAfter = params['SQLScanRowsAfter']
        end
      end

      # 执行计划列表
      class ExplainRow < TencentCloud::Common::AbstractModel
        # @param Id: <p>查询的序列号</p>
        # @type Id: Integer
        # @param SelectType: <p>查询的类型，常见值：SIMPLE（简单查询，不含子查询或 UNION）、PRIMARY（最外层查询）、SUBQUERY（子查询中的第一个 SELECT）、DERIVED（派生表/FROM 子句中的子查询）、UNION（UNION 中第二个及之后的 SELECT）、UNION RESULT（UNION 的结果集）。</p>
        # @type SelectType: String
        # @param Table: <p>数据表名</p>
        # @type Table: String
        # @param Partitions: <p>查询匹配的分区</p>
        # @type Partitions: String
        # @param Type: <p>访问类型（非常重要，衡量查询效率的关键指标），从优到差排列：system &gt; const &gt; eq_ref &gt; ref &gt; fulltext &gt; ref_or_null &gt; index_merge &gt; unique_subquery &gt; index_subquery &gt; range &gt; index &gt; ALL。常见值说明： • system：表只有一行记录（系统表） • const：通过主键或唯一索引匹配一行，常见于 WHERE pk = 1 • eq_ref：连接时使用主键或唯一索引，每个索引值只匹配一行 • ref：使用非唯一索引查找，可能匹配多行 • range：索引范围扫描，如 BETWEEN、&gt;、&lt;、IN • index：全索引扫描（遍历整棵索引树） • ALL：全表扫描（最差，需优化）</p>
        # @type Type: String
        # @param PossibleKeys: <p>查询中可能使用到的索引。为 NULL 表示没有可用索引。</p>
        # @type PossibleKeys: String
        # @param Key: <p>实际使用的索引。为 NULL 表示未使用任何索引。</p>
        # @type Key: String
        # @param KeyLen: <p>实际使用的索引长度（字节数）。可用来判断联合索引中实际使用了哪几个列。值越短说明使用的索引列越少。</p>
        # @type KeyLen: String
        # @param Ref: <p>显示哪些列或常量与 key 列中的索引进行比较。常见值：const（常量）、某个列名、func（函数结果）。</p>
        # @type Ref: String
        # @param Rows: <p>预估要扫描的行数</p>
        # @type Rows: Integer
        # @param Filtered: <p>表示经过表条件过滤后，剩余行数占 rows 的百分比估算。100% 表示没有额外过滤，值越高越好。</p>
        # @type Filtered: Float
        # @param Extra: <p>附加信息（非常重要），常见值： • Using index：覆盖索引，无需回表（好） • Using where：在存储引擎返回行后再用 WHERE 过滤 • Using temporary：使用了临时表（常见于 GROUP BY/ORDER BY，需优化） • Using filesort：使用了文件排序而非索引排序（需优化） • Using index condition：使用了索引下推（ICP）</p>
        # @type Extra: String

        attr_accessor :Id, :SelectType, :Table, :Partitions, :Type, :PossibleKeys, :Key, :KeyLen, :Ref, :Rows, :Filtered, :Extra

        def initialize(id=nil, selecttype=nil, table=nil, partitions=nil, type=nil, possiblekeys=nil, key=nil, keylen=nil, ref=nil, rows=nil, filtered=nil, extra=nil)
          @Id = id
          @SelectType = selecttype
          @Table = table
          @Partitions = partitions
          @Type = type
          @PossibleKeys = possiblekeys
          @Key = key
          @KeyLen = keylen
          @Ref = ref
          @Rows = rows
          @Filtered = filtered
          @Extra = extra
        end

        def deserialize(params)
          @Id = params['Id']
          @SelectType = params['SelectType']
          @Table = params['Table']
          @Partitions = params['Partitions']
          @Type = params['Type']
          @PossibleKeys = params['PossibleKeys']
          @Key = params['Key']
          @KeyLen = params['KeyLen']
          @Ref = params['Ref']
          @Rows = params['Rows']
          @Filtered = params['Filtered']
          @Extra = params['Extra']
        end
      end

      # ExportInstanceErrorLogs请求参数结构体
      class ExportInstanceErrorLogsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param StartTime: 日志最早时间
        # @type StartTime: String
        # @param EndTime: 日志最晚时间
        # @type EndTime: String
        # @param Limit: 限制条数
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param LogLevels: 日志等级
        # @type LogLevels: Array
        # @param KeyWords: 关键字
        # @type KeyWords: Array
        # @param FileType: 文件类型，可选值：csv, original
        # @type FileType: String
        # @param OrderBy: 可选值Timestamp
        # @type OrderBy: String
        # @param OrderByType: 排序类型，ASC 或 DESC。
        # @type OrderByType: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Limit, :Offset, :LogLevels, :KeyWords, :FileType, :OrderBy, :OrderByType

        def initialize(instanceid=nil, starttime=nil, endtime=nil, limit=nil, offset=nil, loglevels=nil, keywords=nil, filetype=nil, orderby=nil, orderbytype=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Limit = limit
          @Offset = offset
          @LogLevels = loglevels
          @KeyWords = keywords
          @FileType = filetype
          @OrderBy = orderby
          @OrderByType = orderbytype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @LogLevels = params['LogLevels']
          @KeyWords = params['KeyWords']
          @FileType = params['FileType']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
        end
      end

      # ExportInstanceErrorLogs返回参数结构体
      class ExportInstanceErrorLogsResponse < TencentCloud::Common::AbstractModel
        # @param ErrorLogItems: 错误日志导出内容
        # @type ErrorLogItems: Array
        # @param FileContent: 错误日志字符串
        # @type FileContent: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorLogItems, :FileContent, :RequestId

        def initialize(errorlogitems=nil, filecontent=nil, requestid=nil)
          @ErrorLogItems = errorlogitems
          @FileContent = filecontent
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ErrorLogItems'].nil?
            @ErrorLogItems = []
            params['ErrorLogItems'].each do |i|
              errorlogitemexport_tmp = ErrorLogItemExport.new
              errorlogitemexport_tmp.deserialize(i)
              @ErrorLogItems << errorlogitemexport_tmp
            end
          end
          @FileContent = params['FileContent']
          @RequestId = params['RequestId']
        end
      end

      # ExportInstanceSlowQueries请求参数结构体
      class ExportInstanceSlowQueriesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param StartTime: 事务开始最早时间
        # @type StartTime: String
        # @param EndTime: 事务开始最晚时间
        # @type EndTime: String
        # @param Limit: 限制条数
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Username: 用户名
        # @type Username: String
        # @param Host: 客户端host
        # @type Host: String
        # @param Database: 数据库名
        # @type Database: String
        # @param FileType: 文件类型，可选值：csv, original
        # @type FileType: String
        # @param OrderBy: 排序字段，可选值： QueryTime,LockTime,RowsExamined,RowsSent
        # @type OrderBy: String
        # @param OrderByType: 排序类型，可选值：asc,desc
        # @type OrderByType: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :Limit, :Offset, :Username, :Host, :Database, :FileType, :OrderBy, :OrderByType

        def initialize(instanceid=nil, starttime=nil, endtime=nil, limit=nil, offset=nil, username=nil, host=nil, database=nil, filetype=nil, orderby=nil, orderbytype=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Limit = limit
          @Offset = offset
          @Username = username
          @Host = host
          @Database = database
          @FileType = filetype
          @OrderBy = orderby
          @OrderByType = orderbytype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Username = params['Username']
          @Host = params['Host']
          @Database = params['Database']
          @FileType = params['FileType']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
        end
      end

      # ExportInstanceSlowQueries返回参数结构体
      class ExportInstanceSlowQueriesResponse < TencentCloud::Common::AbstractModel
        # @param FileContent: 慢查询导出内容
        # @type FileContent: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FileContent, :RequestId

        def initialize(filecontent=nil, requestid=nil)
          @FileContent = filecontent
          @RequestId = requestid
        end

        def deserialize(params)
          @FileContent = params['FileContent']
          @RequestId = params['RequestId']
        end
      end

      # ExportResourcePackageDeductDetails请求参数结构体
      class ExportResourcePackageDeductDetailsRequest < TencentCloud::Common::AbstractModel
        # @param PackageId: 需要导出的资源包ID
        # @type PackageId: String
        # @param ClusterIds: 使用资源包容量的cynos集群ID
        # @type ClusterIds: Array
        # @param OrderBy: 排序字段，目前支持：createTime（资源包被抵扣时间），successDeductSpec（资源包抵扣量）
        # @type OrderBy: String
        # @param OrderByType: 排序类型，支持ASC、DESC、asc、desc
        # @type OrderByType: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param Limit: 单次最大导出数据行数，目前最大支持2000行
        # @type Limit: String
        # @param Offset: 偏移量页数
        # @type Offset: String
        # @param FileType: 导出数据格式，目前仅支持csv格式，留作扩展
        # @type FileType: String

        attr_accessor :PackageId, :ClusterIds, :OrderBy, :OrderByType, :StartTime, :EndTime, :Limit, :Offset, :FileType

        def initialize(packageid=nil, clusterids=nil, orderby=nil, orderbytype=nil, starttime=nil, endtime=nil, limit=nil, offset=nil, filetype=nil)
          @PackageId = packageid
          @ClusterIds = clusterids
          @OrderBy = orderby
          @OrderByType = orderbytype
          @StartTime = starttime
          @EndTime = endtime
          @Limit = limit
          @Offset = offset
          @FileType = filetype
        end

        def deserialize(params)
          @PackageId = params['PackageId']
          @ClusterIds = params['ClusterIds']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @FileType = params['FileType']
        end
      end

      # ExportResourcePackageDeductDetails返回参数结构体
      class ExportResourcePackageDeductDetailsResponse < TencentCloud::Common::AbstractModel
        # @param FileContent: 文件详情
        # @type FileContent: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FileContent, :RequestId

        def initialize(filecontent=nil, requestid=nil)
          @FileContent = filecontent
          @RequestId = requestid
        end

        def deserialize(params)
          @FileContent = params['FileContent']
          @RequestId = params['RequestId']
        end
      end

      # 转发实例信息
      class ForwardInstanceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: 转发实例id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param Region: 转发实例地域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String

        attr_accessor :InstanceId, :Region

        def initialize(instanceid=nil, region=nil)
          @InstanceId = instanceid
          @Region = region
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Region = params['Region']
        end
      end

      # 全球数据库任务信息
      class GdnTaskInfo < TencentCloud::Common::AbstractModel
        # @param GdnId: 全球数据库唯一标识
        # @type GdnId: String
        # @param GdnName: 全球数据库唯一别名
        # @type GdnName: String
        # @param PrimaryClusterId: 主集群ID
        # @type PrimaryClusterId: String
        # @param PrimaryClusterRegion: 主集群所在地域
        # @type PrimaryClusterRegion: String
        # @param StandbyClusterRegion: 从集群所在地域
        # @type StandbyClusterRegion: String
        # @param StandbyClusterId: 从集群ID
        # @type StandbyClusterId: String
        # @param StandbyClusterName: 从集群名称
        # @type StandbyClusterName: String
        # @param ForceSwitchGdn: 是否已强切
        # @type ForceSwitchGdn: String
        # @param Code: 返回码
        # @type Code: Integer
        # @param Message: 提示信息
        # @type Message: String
        # @param IsSupportForce: 是否支持强切
        # @type IsSupportForce: String

        attr_accessor :GdnId, :GdnName, :PrimaryClusterId, :PrimaryClusterRegion, :StandbyClusterRegion, :StandbyClusterId, :StandbyClusterName, :ForceSwitchGdn, :Code, :Message, :IsSupportForce

        def initialize(gdnid=nil, gdnname=nil, primaryclusterid=nil, primaryclusterregion=nil, standbyclusterregion=nil, standbyclusterid=nil, standbyclustername=nil, forceswitchgdn=nil, code=nil, message=nil, issupportforce=nil)
          @GdnId = gdnid
          @GdnName = gdnname
          @PrimaryClusterId = primaryclusterid
          @PrimaryClusterRegion = primaryclusterregion
          @StandbyClusterRegion = standbyclusterregion
          @StandbyClusterId = standbyclusterid
          @StandbyClusterName = standbyclustername
          @ForceSwitchGdn = forceswitchgdn
          @Code = code
          @Message = message
          @IsSupportForce = issupportforce
        end

        def deserialize(params)
          @GdnId = params['GdnId']
          @GdnName = params['GdnName']
          @PrimaryClusterId = params['PrimaryClusterId']
          @PrimaryClusterRegion = params['PrimaryClusterRegion']
          @StandbyClusterRegion = params['StandbyClusterRegion']
          @StandbyClusterId = params['StandbyClusterId']
          @StandbyClusterName = params['StandbyClusterName']
          @ForceSwitchGdn = params['ForceSwitchGdn']
          @Code = params['Code']
          @Message = params['Message']
          @IsSupportForce = params['IsSupportForce']
        end
      end

      # 商品价格
      class GoodsPrice < TencentCloud::Common::AbstractModel
        # @param InstancePrice: 实例价格
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstancePrice: :class:`Tencentcloud::Cynosdb.v20190107.models.TradePrice`
        # @param StoragePrice: 存储价格
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StoragePrice: :class:`Tencentcloud::Cynosdb.v20190107.models.TradePrice`
        # @param GoodsSpec: 商品规格
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GoodsSpec: :class:`Tencentcloud::Cynosdb.v20190107.models.GoodsSpec`

        attr_accessor :InstancePrice, :StoragePrice, :GoodsSpec

        def initialize(instanceprice=nil, storageprice=nil, goodsspec=nil)
          @InstancePrice = instanceprice
          @StoragePrice = storageprice
          @GoodsSpec = goodsspec
        end

        def deserialize(params)
          unless params['InstancePrice'].nil?
            @InstancePrice = TradePrice.new
            @InstancePrice.deserialize(params['InstancePrice'])
          end
          unless params['StoragePrice'].nil?
            @StoragePrice = TradePrice.new
            @StoragePrice.deserialize(params['StoragePrice'])
          end
          unless params['GoodsSpec'].nil?
            @GoodsSpec = GoodsSpec.new
            @GoodsSpec.deserialize(params['GoodsSpec'])
          end
        end
      end

      # 商品规格
      class GoodsSpec < TencentCloud::Common::AbstractModel
        # @param GoodsNum: 商品数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GoodsNum: Integer
        # @param Cpu: CPU核数，PREPAID与POSTPAID实例类型必传
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cpu: Integer
        # @param Memory: 内存大小，单位G，PREPAID与POSTPAID实例类型必传
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Memory: Integer
        # @param Ccu: Ccu大小，serverless类型必传
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ccu: Float
        # @param StorageLimit: 存储大小，PREPAID存储类型必传
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageLimit: Integer
        # @param TimeSpan: 购买时长
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeSpan: Integer
        # @param TimeUnit: 时长单位
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeUnit: String
        # @param DeviceType: 实例机器类型
        # 1. common，通用型。
        # 2. exclusive，独享型。
        # @type DeviceType: String

        attr_accessor :GoodsNum, :Cpu, :Memory, :Ccu, :StorageLimit, :TimeSpan, :TimeUnit, :DeviceType

        def initialize(goodsnum=nil, cpu=nil, memory=nil, ccu=nil, storagelimit=nil, timespan=nil, timeunit=nil, devicetype=nil)
          @GoodsNum = goodsnum
          @Cpu = cpu
          @Memory = memory
          @Ccu = ccu
          @StorageLimit = storagelimit
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @DeviceType = devicetype
        end

        def deserialize(params)
          @GoodsNum = params['GoodsNum']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Ccu = params['Ccu']
          @StorageLimit = params['StorageLimit']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @DeviceType = params['DeviceType']
        end
      end

      # GrantAccountPrivileges请求参数结构体
      class GrantAccountPrivilegesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Account: 账号信息
        # @type Account: :class:`Tencentcloud::Cynosdb.v20190107.models.InputAccount`
        # @param DbTablePrivileges: 数据库表权限码数组
        # @type DbTablePrivileges: Array
        # @param DbTables: 数据库表信息
        # @type DbTables: Array

        attr_accessor :ClusterId, :Account, :DbTablePrivileges, :DbTables

        def initialize(clusterid=nil, account=nil, dbtableprivileges=nil, dbtables=nil)
          @ClusterId = clusterid
          @Account = account
          @DbTablePrivileges = dbtableprivileges
          @DbTables = dbtables
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Account'].nil?
            @Account = InputAccount.new
            @Account.deserialize(params['Account'])
          end
          @DbTablePrivileges = params['DbTablePrivileges']
          unless params['DbTables'].nil?
            @DbTables = []
            params['DbTables'].each do |i|
              dbtable_tmp = DbTable.new
              dbtable_tmp.deserialize(i)
              @DbTables << dbtable_tmp
            end
          end
        end
      end

      # GrantAccountPrivileges返回参数结构体
      class GrantAccountPrivilegesResponse < TencentCloud::Common::AbstractModel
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

      # 账号，包含accountName和host
      class InputAccount < TencentCloud::Common::AbstractModel
        # @param AccountName: 账号
        # @type AccountName: String
        # @param Host: 主机，默认‘%’
        # @type Host: String

        attr_accessor :AccountName, :Host

        def initialize(accountname=nil, host=nil)
          @AccountName = accountname
          @Host = host
        end

        def deserialize(params)
          @AccountName = params['AccountName']
          @Host = params['Host']
        end
      end

      # InquirePriceCreate请求参数结构体
      class InquirePriceCreateRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区,每个地域提供最佳实践</p>
        # @type Zone: String
        # @param GoodsNum: <p>购买计算节点个数</p>
        # @type GoodsNum: Integer
        # @param InstancePayMode: <p>实例购买类型，可选值为：PREPAID, POSTPAID, SERVERLESS</p>
        # @type InstancePayMode: String
        # @param StoragePayMode: <p>存储购买类型，可选值为：PREPAID, POSTPAID</p>
        # @type StoragePayMode: String
        # @param DeviceType: <p>实例设备类型，支持值如下：</p><ul><li>common：表示通用型</li><li>exclusive：表示独享型</li></ul>
        # @type DeviceType: String
        # @param Cpu: <p>CPU核数，PREPAID与POSTPAID实例类型必传</p>
        # @type Cpu: Integer
        # @param Memory: <p>内存大小，单位G，PREPAID与POSTPAID实例类型必传</p>
        # @type Memory: Integer
        # @param Ccu: <p>Ccu大小，serverless类型必传</p>
        # @type Ccu: Float
        # @param StorageLimit: <p>存储大小，PREPAID存储类型必传</p>
        # @type StorageLimit: Integer
        # @param TimeSpan: <p>购买时长，PREPAID购买类型必传</p>
        # @type TimeSpan: Integer
        # @param TimeUnit: <p>时长单位，可选值为：m,d。PREPAID购买类型必传</p>
        # @type TimeUnit: String
        # @param StorageVersion: <p>存储架构类型。 枚举值：1.0/2.0 默认值：1.0</p>
        # @type StorageVersion: String
        # @param IsMultiAz: <p>存储是否跨AZ，2.0存储架构下有效</p>
        # @type IsMultiAz: Boolean

        attr_accessor :Zone, :GoodsNum, :InstancePayMode, :StoragePayMode, :DeviceType, :Cpu, :Memory, :Ccu, :StorageLimit, :TimeSpan, :TimeUnit, :StorageVersion, :IsMultiAz

        def initialize(zone=nil, goodsnum=nil, instancepaymode=nil, storagepaymode=nil, devicetype=nil, cpu=nil, memory=nil, ccu=nil, storagelimit=nil, timespan=nil, timeunit=nil, storageversion=nil, ismultiaz=nil)
          @Zone = zone
          @GoodsNum = goodsnum
          @InstancePayMode = instancepaymode
          @StoragePayMode = storagepaymode
          @DeviceType = devicetype
          @Cpu = cpu
          @Memory = memory
          @Ccu = ccu
          @StorageLimit = storagelimit
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @StorageVersion = storageversion
          @IsMultiAz = ismultiaz
        end

        def deserialize(params)
          @Zone = params['Zone']
          @GoodsNum = params['GoodsNum']
          @InstancePayMode = params['InstancePayMode']
          @StoragePayMode = params['StoragePayMode']
          @DeviceType = params['DeviceType']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Ccu = params['Ccu']
          @StorageLimit = params['StorageLimit']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @StorageVersion = params['StorageVersion']
          @IsMultiAz = params['IsMultiAz']
        end
      end

      # InquirePriceCreate返回参数结构体
      class InquirePriceCreateResponse < TencentCloud::Common::AbstractModel
        # @param InstancePrice: <p>实例价格</p>
        # @type InstancePrice: :class:`Tencentcloud::Cynosdb.v20190107.models.TradePrice`
        # @param StoragePrice: <p>存储价格</p>
        # @type StoragePrice: :class:`Tencentcloud::Cynosdb.v20190107.models.TradePrice`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstancePrice, :StoragePrice, :RequestId

        def initialize(instanceprice=nil, storageprice=nil, requestid=nil)
          @InstancePrice = instanceprice
          @StoragePrice = storageprice
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstancePrice'].nil?
            @InstancePrice = TradePrice.new
            @InstancePrice.deserialize(params['InstancePrice'])
          end
          unless params['StoragePrice'].nil?
            @StoragePrice = TradePrice.new
            @StoragePrice.deserialize(params['StoragePrice'])
          end
          @RequestId = params['RequestId']
        end
      end

      # InquirePriceModify请求参数结构体
      class InquirePriceModifyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param Cpu: CPU核数
        # @type Cpu: Integer
        # @param Memory: 内存大小
        # @type Memory: Integer
        # @param StorageLimit: 存储大小，存储资源变配：ClusterId,StorageLimit
        # @type StorageLimit: Integer
        # @param InstanceId: 实例ID，计算资源变配必传: ClusterId,InstanceId,Cpu,Memory
        # @type InstanceId: String
        # @param DeviceType: 实例设备类型
        # @type DeviceType: String
        # @param Ccu: serverless实例ccu大小
        # @type Ccu: Float

        attr_accessor :ClusterId, :Cpu, :Memory, :StorageLimit, :InstanceId, :DeviceType, :Ccu

        def initialize(clusterid=nil, cpu=nil, memory=nil, storagelimit=nil, instanceid=nil, devicetype=nil, ccu=nil)
          @ClusterId = clusterid
          @Cpu = cpu
          @Memory = memory
          @StorageLimit = storagelimit
          @InstanceId = instanceid
          @DeviceType = devicetype
          @Ccu = ccu
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @StorageLimit = params['StorageLimit']
          @InstanceId = params['InstanceId']
          @DeviceType = params['DeviceType']
          @Ccu = params['Ccu']
        end
      end

      # InquirePriceModify返回参数结构体
      class InquirePriceModifyResponse < TencentCloud::Common::AbstractModel
        # @param InstancePrice: 实例价格
        # @type InstancePrice: :class:`Tencentcloud::Cynosdb.v20190107.models.TradePrice`
        # @param StoragePrice: 存储价格
        # @type StoragePrice: :class:`Tencentcloud::Cynosdb.v20190107.models.TradePrice`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstancePrice, :StoragePrice, :RequestId

        def initialize(instanceprice=nil, storageprice=nil, requestid=nil)
          @InstancePrice = instanceprice
          @StoragePrice = storageprice
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstancePrice'].nil?
            @InstancePrice = TradePrice.new
            @InstancePrice.deserialize(params['InstancePrice'])
          end
          unless params['StoragePrice'].nil?
            @StoragePrice = TradePrice.new
            @StoragePrice.deserialize(params['StoragePrice'])
          end
          @RequestId = params['RequestId']
        end
      end

      # InquirePriceMultiSpec请求参数结构体
      class InquirePriceMultiSpecRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区,每个地域提供最佳实践</p>
        # @type Zone: String
        # @param InstancePayMode: <p>实例购买类型，可选值为：PREPAID, POSTPAID, SERVERLESS</p>
        # @type InstancePayMode: String
        # @param StoragePayMode: <p>存储购买类型，可选值为：PREPAID, POSTPAID</p>
        # @type StoragePayMode: String
        # @param GoodsSpecs: <p>商品规格</p>
        # @type GoodsSpecs: Array

        attr_accessor :Zone, :InstancePayMode, :StoragePayMode, :GoodsSpecs

        def initialize(zone=nil, instancepaymode=nil, storagepaymode=nil, goodsspecs=nil)
          @Zone = zone
          @InstancePayMode = instancepaymode
          @StoragePayMode = storagepaymode
          @GoodsSpecs = goodsspecs
        end

        def deserialize(params)
          @Zone = params['Zone']
          @InstancePayMode = params['InstancePayMode']
          @StoragePayMode = params['StoragePayMode']
          unless params['GoodsSpecs'].nil?
            @GoodsSpecs = []
            params['GoodsSpecs'].each do |i|
              goodsspec_tmp = GoodsSpec.new
              goodsspec_tmp.deserialize(i)
              @GoodsSpecs << goodsspec_tmp
            end
          end
        end
      end

      # InquirePriceMultiSpec返回参数结构体
      class InquirePriceMultiSpecResponse < TencentCloud::Common::AbstractModel
        # @param GoodsPrice: <p>商品价格</p>
        # @type GoodsPrice: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GoodsPrice, :RequestId

        def initialize(goodsprice=nil, requestid=nil)
          @GoodsPrice = goodsprice
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['GoodsPrice'].nil?
            @GoodsPrice = []
            params['GoodsPrice'].each do |i|
              goodsprice_tmp = GoodsPrice.new
              goodsprice_tmp.deserialize(i)
              @GoodsPrice << goodsprice_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # InquirePriceRenew请求参数结构体
      class InquirePriceRenewRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param TimeSpan: 购买时长,与TimeUnit组合才能生效
        # @type TimeSpan: Integer
        # @param TimeUnit: 购买时长单位, 与TimeSpan组合生效，可选:日:d,月:m
        # @type TimeUnit: String

        attr_accessor :ClusterId, :TimeSpan, :TimeUnit

        def initialize(clusterid=nil, timespan=nil, timeunit=nil)
          @ClusterId = clusterid
          @TimeSpan = timespan
          @TimeUnit = timeunit
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
        end
      end

      # InquirePriceRenew返回参数结构体
      class InquirePriceRenewResponse < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIds: 实例ID列表
        # @type InstanceIds: Array
        # @param Prices: 对应的询价结果数组
        # @type Prices: Array
        # @param InstanceRealTotalPrice: 续费计算节点的总价格
        # @type InstanceRealTotalPrice: Integer
        # @param StorageRealTotalPrice: 续费存储节点的总价格
        # @type StorageRealTotalPrice: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterId, :InstanceIds, :Prices, :InstanceRealTotalPrice, :StorageRealTotalPrice, :RequestId

        def initialize(clusterid=nil, instanceids=nil, prices=nil, instancerealtotalprice=nil, storagerealtotalprice=nil, requestid=nil)
          @ClusterId = clusterid
          @InstanceIds = instanceids
          @Prices = prices
          @InstanceRealTotalPrice = instancerealtotalprice
          @StorageRealTotalPrice = storagerealtotalprice
          @RequestId = requestid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIds = params['InstanceIds']
          unless params['Prices'].nil?
            @Prices = []
            params['Prices'].each do |i|
              tradeprice_tmp = TradePrice.new
              tradeprice_tmp.deserialize(i)
              @Prices << tradeprice_tmp
            end
          end
          @InstanceRealTotalPrice = params['InstanceRealTotalPrice']
          @StorageRealTotalPrice = params['StorageRealTotalPrice']
          @RequestId = params['RequestId']
        end
      end

      # 实例允许的操作列表
      class InstanceAbility < TencentCloud::Common::AbstractModel
        # @param IsSupportForceRestart: 实例是否支持强制重启，可选值：yes：支持，no：不支持
        # @type IsSupportForceRestart: String
        # @param NonsupportForceRestartReason: 不支持强制重启的原因
        # @type NonsupportForceRestartReason: String

        attr_accessor :IsSupportForceRestart, :NonsupportForceRestartReason

        def initialize(issupportforcerestart=nil, nonsupportforcerestartreason=nil)
          @IsSupportForceRestart = issupportforcerestart
          @NonsupportForceRestartReason = nonsupportforcerestartreason
        end

        def deserialize(params)
          @IsSupportForceRestart = params['IsSupportForceRestart']
          @NonsupportForceRestartReason = params['NonsupportForceRestartReason']
        end
      end

      # 审计日志搜索条件
      class InstanceAuditLogFilter < TencentCloud::Common::AbstractModel
        # @param Type: <p>过滤项。目前支持以下搜索条件：</p><p>包含、不包含、包含（分词维度）、不包含（分词维度）: sql - SQL详情；alarmLevel - 告警等级；ruleTemplateId - 规则模板Id</p><p>等于、不等于、包含、不包含： host - 客户端地址； user - 用户名； dbName - 数据库名称；</p><p>等于、不等于： sqlType - SQL类型； errCode - 错误码； threadId - 线程ID；</p><p>范围搜索（时间类型统一为微秒）： execTime - 执行时间； lockWaitTime - 执行时间； ioWaitTime - IO等待时间； trxLivingTime - 事务持续时间； cpuTime - cpu时间； checkRows - 扫描行数； affectRows - 影响行数； sentRows - 返回行数。</p>
        # @type Type: String
        # @param Compare: <p>过滤条件。支持以下条件：<br>WINC-包含（分词维度），<br>WEXC-不包含（分词维度）,<br>INC - 包含,<br>EXC - 不包含,<br>EQS - 等于,<br>NEQ - 不等于,<br>RA - 范围。</p>
        # @type Compare: String
        # @param Value: <p>过滤的值。反向查询时，多个值之间是且的关系；正向查询时，多个值之间是或的关系。</p>
        # @type Value: Array

        attr_accessor :Type, :Compare, :Value

        def initialize(type=nil, compare=nil, value=nil)
          @Type = type
          @Compare = compare
          @Value = value
        end

        def deserialize(params)
          @Type = params['Type']
          @Compare = params['Compare']
          @Value = params['Value']
        end
      end

      # 实例的审计规则详情。
      class InstanceAuditRule < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param AuditRule: 是否是规则审计。true-规则审计，false-全审计。
        # @type AuditRule: Boolean
        # @param AuditRuleFilters: 审计规则详情。仅当AuditRule=true时有效。
        # @type AuditRuleFilters: Array
        # @param OldRule: 是否是审计策略
        # @type OldRule: Boolean
        # @param RuleTemplates: 实例应用的规则模板详情
        # @type RuleTemplates: Array

        attr_accessor :InstanceId, :AuditRule, :AuditRuleFilters, :OldRule, :RuleTemplates

        def initialize(instanceid=nil, auditrule=nil, auditrulefilters=nil, oldrule=nil, ruletemplates=nil)
          @InstanceId = instanceid
          @AuditRule = auditrule
          @AuditRuleFilters = auditrulefilters
          @OldRule = oldrule
          @RuleTemplates = ruletemplates
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AuditRule = params['AuditRule']
          unless params['AuditRuleFilters'].nil?
            @AuditRuleFilters = []
            params['AuditRuleFilters'].each do |i|
              auditrulefilters_tmp = AuditRuleFilters.new
              auditrulefilters_tmp.deserialize(i)
              @AuditRuleFilters << auditrulefilters_tmp
            end
          end
          @OldRule = params['OldRule']
          unless params['RuleTemplates'].nil?
            @RuleTemplates = []
            params['RuleTemplates'].each do |i|
              ruletemplateinfo_tmp = RuleTemplateInfo.new
              ruletemplateinfo_tmp.deserialize(i)
              @RuleTemplates << ruletemplateinfo_tmp
            end
          end
        end
      end

      # 实例审计详情信息
      class InstanceAuditStatus < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param AuditStatus: 审计状态。ON-表示审计已开启，OFF-表示审计关闭。
        # @type AuditStatus: String
        # @param LogExpireDay: 日志保留时长。
        # @type LogExpireDay: Integer
        # @param HighLogExpireDay: 高频存储时长。
        # @type HighLogExpireDay: Integer
        # @param LowLogExpireDay: 低频存储时长。
        # @type LowLogExpireDay: Integer
        # @param BillingAmount: 日志存储量。
        # @type BillingAmount: Float
        # @param HighRealStorage: 高频存储量。
        # @type HighRealStorage: Float
        # @param LowRealStorage: 低频存储量。
        # @type LowRealStorage: Float
        # @param AuditAll: 是否为全审计。true-表示全审计。
        # @type AuditAll: Boolean
        # @param CreateAt: 审计开通时间。
        # @type CreateAt: String
        # @param InstanceInfo: 实例相关信息。
        # @type InstanceInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.AuditInstanceInfo`
        # @param RealStorage: 总存储量。
        # @type RealStorage: Float
        # @param RuleTemplateIds: 实例所应用的规则模板。
        # @type RuleTemplateIds: Array
        # @param Deliver: 是否开启日志投递：ON，OFF
        # @type Deliver: String
        # @param DeliverSummary: 日志投递类型
        # @type DeliverSummary: Array

        attr_accessor :InstanceId, :AuditStatus, :LogExpireDay, :HighLogExpireDay, :LowLogExpireDay, :BillingAmount, :HighRealStorage, :LowRealStorage, :AuditAll, :CreateAt, :InstanceInfo, :RealStorage, :RuleTemplateIds, :Deliver, :DeliverSummary

        def initialize(instanceid=nil, auditstatus=nil, logexpireday=nil, highlogexpireday=nil, lowlogexpireday=nil, billingamount=nil, highrealstorage=nil, lowrealstorage=nil, auditall=nil, createat=nil, instanceinfo=nil, realstorage=nil, ruletemplateids=nil, deliver=nil, deliversummary=nil)
          @InstanceId = instanceid
          @AuditStatus = auditstatus
          @LogExpireDay = logexpireday
          @HighLogExpireDay = highlogexpireday
          @LowLogExpireDay = lowlogexpireday
          @BillingAmount = billingamount
          @HighRealStorage = highrealstorage
          @LowRealStorage = lowrealstorage
          @AuditAll = auditall
          @CreateAt = createat
          @InstanceInfo = instanceinfo
          @RealStorage = realstorage
          @RuleTemplateIds = ruletemplateids
          @Deliver = deliver
          @DeliverSummary = deliversummary
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AuditStatus = params['AuditStatus']
          @LogExpireDay = params['LogExpireDay']
          @HighLogExpireDay = params['HighLogExpireDay']
          @LowLogExpireDay = params['LowLogExpireDay']
          @BillingAmount = params['BillingAmount']
          @HighRealStorage = params['HighRealStorage']
          @LowRealStorage = params['LowRealStorage']
          @AuditAll = params['AuditAll']
          @CreateAt = params['CreateAt']
          unless params['InstanceInfo'].nil?
            @InstanceInfo = AuditInstanceInfo.new
            @InstanceInfo.deserialize(params['InstanceInfo'])
          end
          @RealStorage = params['RealStorage']
          @RuleTemplateIds = params['RuleTemplateIds']
          @Deliver = params['Deliver']
          unless params['DeliverSummary'].nil?
            @DeliverSummary = []
            params['DeliverSummary'].each do |i|
              deliversummary_tmp = DeliverSummary.new
              deliversummary_tmp.deserialize(i)
              @DeliverSummary << deliversummary_tmp
            end
          end
        end
      end

      # 实例日志投递信息
      class InstanceCLSDeliveryInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param InstanceName: 实例name
        # @type InstanceName: String
        # @param TopicId: 日志主题id
        # @type TopicId: String
        # @param TopicName: 日志主题name
        # @type TopicName: String
        # @param GroupId: 日志集id
        # @type GroupId: String
        # @param GroupName: 日志集name
        # @type GroupName: String
        # @param Region: 日志投递地域
        # @type Region: String
        # @param Status: 投递状态creating,running,offlining,offlined
        # @type Status: String
        # @param LogType: 日志类型
        # @type LogType: String

        attr_accessor :InstanceId, :InstanceName, :TopicId, :TopicName, :GroupId, :GroupName, :Region, :Status, :LogType

        def initialize(instanceid=nil, instancename=nil, topicid=nil, topicname=nil, groupid=nil, groupname=nil, region=nil, status=nil, logtype=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @TopicId = topicid
          @TopicName = topicname
          @GroupId = groupid
          @GroupName = groupname
          @Region = region
          @Status = status
          @LogType = logtype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @Region = params['Region']
          @Status = params['Status']
          @LogType = params['LogType']
        end
      end

      # 实例初始化配置信息
      class InstanceInitInfo < TencentCloud::Common::AbstractModel
        # @param Cpu: <p>实例cpu</p>
        # @type Cpu: Integer
        # @param Memory: <p>实例内存</p>
        # @type Memory: Integer
        # @param InstanceType: <p>实例类型 rw/ro</p>
        # @type InstanceType: String
        # @param InstanceCount: <p>实例个数,范围[1,15]</p>
        # @type InstanceCount: Integer
        # @param MinRoCount: <p>Serverless实例个数最小值，范围[1,15]</p>
        # @type MinRoCount: Integer
        # @param MaxRoCount: <p>Serverless实例个数最大值，范围[1,15]</p>
        # @type MaxRoCount: Integer
        # @param MinRoCpu: <p>Serverless实例最小规格</p>
        # @type MinRoCpu: Float
        # @param MaxRoCpu: <p>Serverless实例最大规格</p>
        # @type MaxRoCpu: Float
        # @param DeviceType: <p>实例机器类型</p><ol><li>common，通用型。</li><li>exclusive，独享型。</li></ol>
        # @type DeviceType: String

        attr_accessor :Cpu, :Memory, :InstanceType, :InstanceCount, :MinRoCount, :MaxRoCount, :MinRoCpu, :MaxRoCpu, :DeviceType

        def initialize(cpu=nil, memory=nil, instancetype=nil, instancecount=nil, minrocount=nil, maxrocount=nil, minrocpu=nil, maxrocpu=nil, devicetype=nil)
          @Cpu = cpu
          @Memory = memory
          @InstanceType = instancetype
          @InstanceCount = instancecount
          @MinRoCount = minrocount
          @MaxRoCount = maxrocount
          @MinRoCpu = minrocpu
          @MaxRoCpu = maxrocpu
          @DeviceType = devicetype
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @InstanceType = params['InstanceType']
          @InstanceCount = params['InstanceCount']
          @MinRoCount = params['MinRoCount']
          @MaxRoCount = params['MaxRoCount']
          @MinRoCpu = params['MinRoCpu']
          @MaxRoCpu = params['MaxRoCpu']
          @DeviceType = params['DeviceType']
        end
      end

      # 实例权重
      class InstanceNameWeight < TencentCloud::Common::AbstractModel
        # @param InstanceName: 实例名称，创建集群中InstanceInitInfo.InstanceName所指定名称
        # @type InstanceName: String
        # @param Weight: 权重
        # @type Weight: Integer

        attr_accessor :InstanceName, :Weight

        def initialize(instancename=nil, weight=nil)
          @InstanceName = instancename
          @Weight = weight
        end

        def deserialize(params)
          @InstanceName = params['InstanceName']
          @Weight = params['Weight']
        end
      end

      # 实例网络信息
      class InstanceNetInfo < TencentCloud::Common::AbstractModel
        # @param InstanceGroupType: 网络类型
        # @type InstanceGroupType: String
        # @param InstanceGroupId: 实例组ID
        # @type InstanceGroupId: String
        # @param VpcId: 私有网络ID
        # @type VpcId: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param NetType: 网络类型, 0-基础网络, 1-vpc网络, 2-黑石网络
        # @type NetType: Integer
        # @param Vip: 私有网络IP
        # @type Vip: String
        # @param Vport: 私有网络端口
        # @type Vport: Integer
        # @param WanDomain: 外网域名
        # @type WanDomain: String
        # @param WanIP: 外网IP
        # @type WanIP: String
        # @param WanPort: 外网端口
        # @type WanPort: Integer
        # @param WanStatus: 外网开启状态
        # @type WanStatus: String

        attr_accessor :InstanceGroupType, :InstanceGroupId, :VpcId, :SubnetId, :NetType, :Vip, :Vport, :WanDomain, :WanIP, :WanPort, :WanStatus

        def initialize(instancegrouptype=nil, instancegroupid=nil, vpcid=nil, subnetid=nil, nettype=nil, vip=nil, vport=nil, wandomain=nil, wanip=nil, wanport=nil, wanstatus=nil)
          @InstanceGroupType = instancegrouptype
          @InstanceGroupId = instancegroupid
          @VpcId = vpcid
          @SubnetId = subnetid
          @NetType = nettype
          @Vip = vip
          @Vport = vport
          @WanDomain = wandomain
          @WanIP = wanip
          @WanPort = wanport
          @WanStatus = wanstatus
        end

        def deserialize(params)
          @InstanceGroupType = params['InstanceGroupType']
          @InstanceGroupId = params['InstanceGroupId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @NetType = params['NetType']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @WanDomain = params['WanDomain']
          @WanIP = params['WanIP']
          @WanPort = params['WanPort']
          @WanStatus = params['WanStatus']
        end
      end

      # 实例参数信息
      class InstanceParamItem < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param ParamsItems: 实例参数列表
        # @type ParamsItems: Array

        attr_accessor :InstanceId, :ParamsItems

        def initialize(instanceid=nil, paramsitems=nil)
          @InstanceId = instanceid
          @ParamsItems = paramsitems
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ParamsItems'].nil?
            @ParamsItems = []
            params['ParamsItems'].each do |i|
              paramitemdetail_tmp = ParamItemDetail.new
              paramitemdetail_tmp.deserialize(i)
              @ParamsItems << paramitemdetail_tmp
            end
          end
        end
      end

      # 实例serverless弹性配置详情
      class InstanceServerlessQuotaInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceType: <p>实例类型</p><p>枚举值：</p><ul><li>rw： 读写</li><li>ro： 只读</li></ul>
        # @type InstanceType: String
        # @param MaxCcu: <p>最大CCU规格</p>
        # @type MaxCcu: Float
        # @param Status: <p>实例Serverless弹性开启状态</p><p>枚举值：</p><ul><li>opening： 开启中</li><li>opened： 已开启</li><li>closing： 关闭中</li><li>closed： 已关闭</li></ul>
        # @type Status: String
        # @param EnableTime: <p>开启Serverless弹性的时间</p>
        # @type EnableTime: String

        attr_accessor :InstanceId, :InstanceType, :MaxCcu, :Status, :EnableTime

        def initialize(instanceid=nil, instancetype=nil, maxccu=nil, status=nil, enabletime=nil)
          @InstanceId = instanceid
          @InstanceType = instancetype
          @MaxCcu = maxccu
          @Status = status
          @EnableTime = enabletime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceType = params['InstanceType']
          @MaxCcu = params['MaxCcu']
          @Status = params['Status']
          @EnableTime = params['EnableTime']
        end
      end

      # 实例信息
      class InstanceSet < TencentCloud::Common::AbstractModel
        # @param DbMode: <p>数据库模式</p>
        # @type DbMode: String
        # @param InstanceCpu: <p>cpu核数</p>
        # @type InstanceCpu: Integer
        # @param InstanceDeviceType: <p>实例类型</p>
        # @type InstanceDeviceType: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceMemory: <p>内存</p>
        # @type InstanceMemory: Integer
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param InstanceRole: <p>实例角色</p>
        # @type InstanceRole: String
        # @param InstanceStatus: <p>实例状态</p>
        # @type InstanceStatus: String
        # @param InstanceStatusDesc: <p>状态描述</p>
        # @type InstanceStatusDesc: String
        # @param InstanceStorage: <p>硬盘</p>
        # @type InstanceStorage: Integer
        # @param InstanceStorageType: <p>硬盘类型</p>
        # @type InstanceStorageType: String
        # @param InstanceType: <p>引擎类型</p>
        # @type InstanceType: String
        # @param MaintainDuration: <p>持续的时间</p>
        # @type MaintainDuration: Integer
        # @param MaintainStartTime: <p>执行开始时间(距离0点的秒数)</p>
        # @type MaintainStartTime: Integer
        # @param MaintainWeekDays: <p>可以执行的时间，枚举值：[&quot;Mon&quot;,&quot;Tue&quot;,&quot;Wed&quot;,&quot;Thu&quot;,&quot;Fri&quot;, &quot;Sat&quot;, &quot;Sun&quot;]</p>
        # @type MaintainWeekDays: Array
        # @param NodeList: <p>节点列表</p>
        # @type NodeList: Array
        # @param InstanceTasks: <p>实例任务</p>
        # @type InstanceTasks: Array

        attr_accessor :DbMode, :InstanceCpu, :InstanceDeviceType, :InstanceId, :InstanceMemory, :InstanceName, :InstanceRole, :InstanceStatus, :InstanceStatusDesc, :InstanceStorage, :InstanceStorageType, :InstanceType, :MaintainDuration, :MaintainStartTime, :MaintainWeekDays, :NodeList, :InstanceTasks

        def initialize(dbmode=nil, instancecpu=nil, instancedevicetype=nil, instanceid=nil, instancememory=nil, instancename=nil, instancerole=nil, instancestatus=nil, instancestatusdesc=nil, instancestorage=nil, instancestoragetype=nil, instancetype=nil, maintainduration=nil, maintainstarttime=nil, maintainweekdays=nil, nodelist=nil, instancetasks=nil)
          @DbMode = dbmode
          @InstanceCpu = instancecpu
          @InstanceDeviceType = instancedevicetype
          @InstanceId = instanceid
          @InstanceMemory = instancememory
          @InstanceName = instancename
          @InstanceRole = instancerole
          @InstanceStatus = instancestatus
          @InstanceStatusDesc = instancestatusdesc
          @InstanceStorage = instancestorage
          @InstanceStorageType = instancestoragetype
          @InstanceType = instancetype
          @MaintainDuration = maintainduration
          @MaintainStartTime = maintainstarttime
          @MaintainWeekDays = maintainweekdays
          @NodeList = nodelist
          @InstanceTasks = instancetasks
        end

        def deserialize(params)
          @DbMode = params['DbMode']
          @InstanceCpu = params['InstanceCpu']
          @InstanceDeviceType = params['InstanceDeviceType']
          @InstanceId = params['InstanceId']
          @InstanceMemory = params['InstanceMemory']
          @InstanceName = params['InstanceName']
          @InstanceRole = params['InstanceRole']
          @InstanceStatus = params['InstanceStatus']
          @InstanceStatusDesc = params['InstanceStatusDesc']
          @InstanceStorage = params['InstanceStorage']
          @InstanceStorageType = params['InstanceStorageType']
          @InstanceType = params['InstanceType']
          @MaintainDuration = params['MaintainDuration']
          @MaintainStartTime = params['MaintainStartTime']
          @MaintainWeekDays = params['MaintainWeekDays']
          @NodeList = params['NodeList']
          unless params['InstanceTasks'].nil?
            @InstanceTasks = []
            params['InstanceTasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @InstanceTasks << objecttask_tmp
            end
          end
        end
      end

      # 实例可售卖规格详细信息，创建实例时Cpu/Memory确定实例规格，存储可选大小为[MinStorageSize,MaxStorageSize]
      class InstanceSpec < TencentCloud::Common::AbstractModel
        # @param Cpu: 实例CPU，单位：核
        # @type Cpu: Integer
        # @param Memory: 实例内存，单位：GB
        # @type Memory: Integer
        # @param MaxStorageSize: 实例最大可用存储，单位：GB
        # @type MaxStorageSize: Integer
        # @param MinStorageSize: 实例最小可用存储，单位：GB
        # @type MinStorageSize: Integer
        # @param HasStock: 是否有库存
        # @type HasStock: Boolean
        # @param MachineType: 机器类型
        # @type MachineType: String
        # @param MaxIops: 最大IOPS
        # @type MaxIops: Integer
        # @param MaxIoBandWidth: 最大IO带宽
        # @type MaxIoBandWidth: Integer
        # @param ZoneStockInfos: 地域库存信息
        # @type ZoneStockInfos: Array
        # @param StockCount: 库存数量
        # @type StockCount: Integer
        # @param MaxCpu: 最大cpu
        # @type MaxCpu: Float
        # @param MinCpu: 最小cpu
        # @type MinCpu: Float

        attr_accessor :Cpu, :Memory, :MaxStorageSize, :MinStorageSize, :HasStock, :MachineType, :MaxIops, :MaxIoBandWidth, :ZoneStockInfos, :StockCount, :MaxCpu, :MinCpu

        def initialize(cpu=nil, memory=nil, maxstoragesize=nil, minstoragesize=nil, hasstock=nil, machinetype=nil, maxiops=nil, maxiobandwidth=nil, zonestockinfos=nil, stockcount=nil, maxcpu=nil, mincpu=nil)
          @Cpu = cpu
          @Memory = memory
          @MaxStorageSize = maxstoragesize
          @MinStorageSize = minstoragesize
          @HasStock = hasstock
          @MachineType = machinetype
          @MaxIops = maxiops
          @MaxIoBandWidth = maxiobandwidth
          @ZoneStockInfos = zonestockinfos
          @StockCount = stockcount
          @MaxCpu = maxcpu
          @MinCpu = mincpu
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @MaxStorageSize = params['MaxStorageSize']
          @MinStorageSize = params['MinStorageSize']
          @HasStock = params['HasStock']
          @MachineType = params['MachineType']
          @MaxIops = params['MaxIops']
          @MaxIoBandWidth = params['MaxIoBandWidth']
          unless params['ZoneStockInfos'].nil?
            @ZoneStockInfos = []
            params['ZoneStockInfos'].each do |i|
              zonestockinfo_tmp = ZoneStockInfo.new
              zonestockinfo_tmp.deserialize(i)
              @ZoneStockInfos << zonestockinfo_tmp
            end
          end
          @StockCount = params['StockCount']
          @MaxCpu = params['MaxCpu']
          @MinCpu = params['MinCpu']
        end
      end

      # 集成集群配置
      class IntegrateCreateClusterConfig < TencentCloud::Common::AbstractModel
        # @param BinlogSaveDays: binlog保留天数[7,1830]
        # @type BinlogSaveDays: Integer
        # @param BackupSaveDays: 备份保留天数[7,1830]
        # @type BackupSaveDays: Integer
        # @param SemiSyncTimeout: 半同步超时时间[1000,4294967295]
        # @type SemiSyncTimeout: Integer
        # @param ProxyEndPointConfigs: proxy连接地址配置信息
        # @type ProxyEndPointConfigs: Array

        attr_accessor :BinlogSaveDays, :BackupSaveDays, :SemiSyncTimeout, :ProxyEndPointConfigs

        def initialize(binlogsavedays=nil, backupsavedays=nil, semisynctimeout=nil, proxyendpointconfigs=nil)
          @BinlogSaveDays = binlogsavedays
          @BackupSaveDays = backupsavedays
          @SemiSyncTimeout = semisynctimeout
          @ProxyEndPointConfigs = proxyendpointconfigs
        end

        def deserialize(params)
          @BinlogSaveDays = params['BinlogSaveDays']
          @BackupSaveDays = params['BackupSaveDays']
          @SemiSyncTimeout = params['SemiSyncTimeout']
          unless params['ProxyEndPointConfigs'].nil?
            @ProxyEndPointConfigs = []
            params['ProxyEndPointConfigs'].each do |i|
              proxyendpointconfiginfo_tmp = ProxyEndPointConfigInfo.new
              proxyendpointconfiginfo_tmp.deserialize(i)
              @ProxyEndPointConfigs << proxyendpointconfiginfo_tmp
            end
          end
        end
      end

      # 实例初始化配置信息
      class IntegrateInstanceInfo < TencentCloud::Common::AbstractModel
        # @param Cpu: <p>实例cpu</p>
        # @type Cpu: Integer
        # @param Memory: <p>实例内存</p>
        # @type Memory: Integer
        # @param InstanceType: <p>实例类型 rw/ro</p>
        # @type InstanceType: String
        # @param InstanceCount: <p>实例个数,范围[1,15]</p>
        # @type InstanceCount: Integer
        # @param DeviceType: <p>实例机器类型。</p><p>枚举值：</p><ul><li>common： 通用型</li><li>exclusive： 独享型</li></ul>
        # @type DeviceType: String

        attr_accessor :Cpu, :Memory, :InstanceType, :InstanceCount, :DeviceType

        def initialize(cpu=nil, memory=nil, instancetype=nil, instancecount=nil, devicetype=nil)
          @Cpu = cpu
          @Memory = memory
          @InstanceType = instancetype
          @InstanceCount = instancecount
          @DeviceType = devicetype
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @InstanceType = params['InstanceType']
          @InstanceCount = params['InstanceCount']
          @DeviceType = params['DeviceType']
        end
      end

      # IsolateCluster请求参数结构体
      class IsolateClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param DbType: <p>该参数已废用</p>
        # @type DbType: String
        # @param IsolateReasonTypes: <p>实例退还原因类型</p>
        # @type IsolateReasonTypes: Array
        # @param IsolateReason: <p>实例退还原因补充</p>
        # @type IsolateReason: String
        # @param SaveBackup: <p>保留备份,true-保留（会产生费用）</p>
        # @type SaveBackup: Boolean
        # @param ImmediateRecycleRo: <p>立即彻底删除RO实例</p>
        # @type ImmediateRecycleRo: Boolean

        attr_accessor :ClusterId, :DbType, :IsolateReasonTypes, :IsolateReason, :SaveBackup, :ImmediateRecycleRo

        def initialize(clusterid=nil, dbtype=nil, isolatereasontypes=nil, isolatereason=nil, savebackup=nil, immediaterecyclero=nil)
          @ClusterId = clusterid
          @DbType = dbtype
          @IsolateReasonTypes = isolatereasontypes
          @IsolateReason = isolatereason
          @SaveBackup = savebackup
          @ImmediateRecycleRo = immediaterecyclero
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @DbType = params['DbType']
          @IsolateReasonTypes = params['IsolateReasonTypes']
          @IsolateReason = params['IsolateReason']
          @SaveBackup = params['SaveBackup']
          @ImmediateRecycleRo = params['ImmediateRecycleRo']
        end
      end

      # IsolateCluster返回参数结构体
      class IsolateClusterResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>任务流ID(后付费或者serverless资源返回，如果需要同步任务状态，请使用DescribeFlow接口)</p>
        # @type FlowId: Integer
        # @param DealNames: <p>退款订单号(预付费资源返回，如果需要同步订单状态，请使用计费产品的DescribeDealsByCond同步订单状态)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealNames: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :DealNames, :RequestId

        def initialize(flowid=nil, dealnames=nil, requestid=nil)
          @FlowId = flowid
          @DealNames = dealnames
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @DealNames = params['DealNames']
          @RequestId = params['RequestId']
        end
      end

      # IsolateInstance请求参数结构体
      class IsolateInstanceRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceIdList: <p>实例ID数组，例如[&quot;cynosdbbmysql-ins-asd&quot;,&quot;cynosdbmysql-ins-zxc&quot;]</p>
        # @type InstanceIdList: Array
        # @param DbType: <p>该参数已废弃</p>
        # @type DbType: String
        # @param IsolateReasonTypes: <p>实例退还原因类型</p>
        # @type IsolateReasonTypes: Array
        # @param IsolateReason: <p>实例退还原因补充</p>
        # @type IsolateReason: String
        # @param SaveBackup: <p>保留备份</p>
        # @type SaveBackup: Boolean
        # @param ImmediateRecycleRo: <p>立即彻底删除RO实例</p>
        # @type ImmediateRecycleRo: Boolean

        attr_accessor :ClusterId, :InstanceIdList, :DbType, :IsolateReasonTypes, :IsolateReason, :SaveBackup, :ImmediateRecycleRo

        def initialize(clusterid=nil, instanceidlist=nil, dbtype=nil, isolatereasontypes=nil, isolatereason=nil, savebackup=nil, immediaterecyclero=nil)
          @ClusterId = clusterid
          @InstanceIdList = instanceidlist
          @DbType = dbtype
          @IsolateReasonTypes = isolatereasontypes
          @IsolateReason = isolatereason
          @SaveBackup = savebackup
          @ImmediateRecycleRo = immediaterecyclero
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIdList = params['InstanceIdList']
          @DbType = params['DbType']
          @IsolateReasonTypes = params['IsolateReasonTypes']
          @IsolateReason = params['IsolateReason']
          @SaveBackup = params['SaveBackup']
          @ImmediateRecycleRo = params['ImmediateRecycleRo']
        end
      end

      # IsolateInstance返回参数结构体
      class IsolateInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>任务流id</p>
        # @type FlowId: Integer
        # @param DealNames: <p>隔离实例的订单id（预付费实例）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealNames: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :DealNames, :RequestId

        def initialize(flowid=nil, dealnames=nil, requestid=nil)
          @FlowId = flowid
          @DealNames = dealnames
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @DealNames = params['DealNames']
          @RequestId = params['RequestId']
        end
      end

      # IsolateLibraDBCluster请求参数结构体
      class IsolateLibraDBClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群 ID
        # @type ClusterId: String
        # @param IsolateReasonTypes: 隔离原因类型
        # @type IsolateReasonTypes: Array
        # @param IsolateReason: 隔离原因
        # @type IsolateReason: String

        attr_accessor :ClusterId, :IsolateReasonTypes, :IsolateReason

        def initialize(clusterid=nil, isolatereasontypes=nil, isolatereason=nil)
          @ClusterId = clusterid
          @IsolateReasonTypes = isolatereasontypes
          @IsolateReason = isolatereason
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @IsolateReasonTypes = params['IsolateReasonTypes']
          @IsolateReason = params['IsolateReason']
        end
      end

      # IsolateLibraDBCluster返回参数结构体
      class IsolateLibraDBClusterResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: flow id
        # @type FlowId: Integer
        # @param DealNames: 返回订单号
        # @type DealNames: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :DealNames, :RequestId

        def initialize(flowid=nil, dealnames=nil, requestid=nil)
          @FlowId = flowid
          @DealNames = dealnames
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @DealNames = params['DealNames']
          @RequestId = params['RequestId']
        end
      end

      # IsolateLibraDBInstance请求参数结构体
      class IsolateLibraDBInstanceRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIdList: 只读分析引擎实例 ID 列表
        # @type InstanceIdList: Array
        # @param ForceIsolate: 是否是强制隔离
        # @type ForceIsolate: Boolean
        # @param IsolateReasonTypes: 隔离原因类型
        # @type IsolateReasonTypes: Array
        # @param IsolateReason: 隔离原因
        # @type IsolateReason: String

        attr_accessor :ClusterId, :InstanceIdList, :ForceIsolate, :IsolateReasonTypes, :IsolateReason

        def initialize(clusterid=nil, instanceidlist=nil, forceisolate=nil, isolatereasontypes=nil, isolatereason=nil)
          @ClusterId = clusterid
          @InstanceIdList = instanceidlist
          @ForceIsolate = forceisolate
          @IsolateReasonTypes = isolatereasontypes
          @IsolateReason = isolatereason
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIdList = params['InstanceIdList']
          @ForceIsolate = params['ForceIsolate']
          @IsolateReasonTypes = params['IsolateReasonTypes']
          @IsolateReason = params['IsolateReason']
        end
      end

      # IsolateLibraDBInstance返回参数结构体
      class IsolateLibraDBInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlowId: Integer
        # @param DealNames: 订单号列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealNames: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :DealNames, :RequestId

        def initialize(flowid=nil, dealnames=nil, requestid=nil)
          @FlowId = flowid
          @DealNames = dealnames
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @DealNames = params['DealNames']
          @RequestId = params['RequestId']
        end
      end

      # libra集群信息
      class LibraClusterSet < TencentCloud::Common::AbstractModel
        # @param AppId: 用户id
        # @type AppId: Integer
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ClusterName: 集群名称
        # @type ClusterName: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param DbVersion: 数据库版本
        # @type DbVersion: String
        # @param InstanceSet: 实例信息
        # @type InstanceSet: Array
        # @param PayMode: 付费模式
        # @type PayMode: Integer
        # @param PeriodEndTime: 到期时间
        # @type PeriodEndTime: String
        # @param ProjectID: 项目id
        # @type ProjectID: Integer
        # @param Region: 地域
        # @type Region: String
        # @param RenewFlag: 自动续费标识，1为自动续费，0为到期不续
        # @type RenewFlag: Integer
        # @param Status: 状态
        # @type Status: String
        # @param StatusDesc: 状态描述
        # @type StatusDesc: String
        # @param Storage: 存储大小
        # @type Storage: Integer
        # @param UsedStorage: 使用容量
        # @type UsedStorage: Integer
        # @param Vip: vip地址
        # @type Vip: String
        # @param Vport: vport端口
        # @type Vport: Integer

        attr_accessor :AppId, :ClusterId, :ClusterName, :CreateTime, :DbVersion, :InstanceSet, :PayMode, :PeriodEndTime, :ProjectID, :Region, :RenewFlag, :Status, :StatusDesc, :Storage, :UsedStorage, :Vip, :Vport

        def initialize(appid=nil, clusterid=nil, clustername=nil, createtime=nil, dbversion=nil, instanceset=nil, paymode=nil, periodendtime=nil, projectid=nil, region=nil, renewflag=nil, status=nil, statusdesc=nil, storage=nil, usedstorage=nil, vip=nil, vport=nil)
          @AppId = appid
          @ClusterId = clusterid
          @ClusterName = clustername
          @CreateTime = createtime
          @DbVersion = dbversion
          @InstanceSet = instanceset
          @PayMode = paymode
          @PeriodEndTime = periodendtime
          @ProjectID = projectid
          @Region = region
          @RenewFlag = renewflag
          @Status = status
          @StatusDesc = statusdesc
          @Storage = storage
          @UsedStorage = usedstorage
          @Vip = vip
          @Vport = vport
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @CreateTime = params['CreateTime']
          @DbVersion = params['DbVersion']
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              librainstanceset_tmp = LibraInstanceSet.new
              librainstanceset_tmp.deserialize(i)
              @InstanceSet << librainstanceset_tmp
            end
          end
          @PayMode = params['PayMode']
          @PeriodEndTime = params['PeriodEndTime']
          @ProjectID = params['ProjectID']
          @Region = params['Region']
          @RenewFlag = params['RenewFlag']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @Storage = params['Storage']
          @UsedStorage = params['UsedStorage']
          @Vip = params['Vip']
          @Vport = params['Vport']
        end
      end

      # libra集群详情
      class LibraDBClusterDetail < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String
        # @param ClusterName: <p>集群名称</p>
        # @type ClusterName: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Status: <p>状态</p>
        # @type Status: String
        # @param StatusDesc: <p>状态描述</p>
        # @type StatusDesc: String
        # @param Storage: <p>存储大小</p>
        # @type Storage: Integer
        # @param VpcName: <p>VPC名称</p>
        # @type VpcName: String
        # @param VpcId: <p>vpc唯一id</p>
        # @type VpcId: String
        # @param SubnetName: <p>子网名称</p>
        # @type SubnetName: String
        # @param SubnetId: <p>子网ID</p>
        # @type SubnetId: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param DbVersion: <p>数据库版本</p>
        # @type DbVersion: String
        # @param UsedStorage: <p>使用容量</p>
        # @type UsedStorage: Integer
        # @param Vip: <p>vip地址</p>
        # @type Vip: String
        # @param Vport: <p>vport端口</p>
        # @type Vport: Integer
        # @param RoAddr: <p>集群只读实例的vip地址和vport端口</p>
        # @type RoAddr: Array
        # @param CynosVersion: <p>cynos版本</p>
        # @type CynosVersion: String
        # @param IsFreeze: <p>是否冻结</p>
        # @type IsFreeze: String
        # @param Tasks: <p>任务列表</p>
        # @type Tasks: Array
        # @param MasterZone: <p>主可用区</p>
        # @type MasterZone: String
        # @param InstanceSet: <p>实例集合</p>
        # @type InstanceSet: Array
        # @param PayMode: <p>付费模式</p>
        # @type PayMode: Integer
        # @param PeriodEndTime: <p>到期时间</p>
        # @type PeriodEndTime: String
        # @param ProjectID: <p>项目id</p>
        # @type ProjectID: Integer
        # @param RenewFlag: <p>自动续费标识</p>
        # @type RenewFlag: Integer
        # @param CynosVersionTag: <p>版本标签</p>
        # @type CynosVersionTag: String
        # @param NoSupportAddRo: <p>不支持添加ro yes-不支持添加ro， no/null/&quot;&quot; 支持添加ro</p>
        # @type NoSupportAddRo: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param PhysicalZone: <p>物理可用区</p>
        # @type PhysicalZone: String
        # @param AnalysisUpgradeVersionInfo: <p>版本升级灰度信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisUpgradeVersionInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.UpgradeAnalysisInstanceVersionInfo`

        attr_accessor :ClusterId, :ClusterName, :Region, :Status, :StatusDesc, :Storage, :VpcName, :VpcId, :SubnetName, :SubnetId, :CreateTime, :DbVersion, :UsedStorage, :Vip, :Vport, :RoAddr, :CynosVersion, :IsFreeze, :Tasks, :MasterZone, :InstanceSet, :PayMode, :PeriodEndTime, :ProjectID, :RenewFlag, :CynosVersionTag, :NoSupportAddRo, :Zone, :PhysicalZone, :AnalysisUpgradeVersionInfo

        def initialize(clusterid=nil, clustername=nil, region=nil, status=nil, statusdesc=nil, storage=nil, vpcname=nil, vpcid=nil, subnetname=nil, subnetid=nil, createtime=nil, dbversion=nil, usedstorage=nil, vip=nil, vport=nil, roaddr=nil, cynosversion=nil, isfreeze=nil, tasks=nil, masterzone=nil, instanceset=nil, paymode=nil, periodendtime=nil, projectid=nil, renewflag=nil, cynosversiontag=nil, nosupportaddro=nil, zone=nil, physicalzone=nil, analysisupgradeversioninfo=nil)
          @ClusterId = clusterid
          @ClusterName = clustername
          @Region = region
          @Status = status
          @StatusDesc = statusdesc
          @Storage = storage
          @VpcName = vpcname
          @VpcId = vpcid
          @SubnetName = subnetname
          @SubnetId = subnetid
          @CreateTime = createtime
          @DbVersion = dbversion
          @UsedStorage = usedstorage
          @Vip = vip
          @Vport = vport
          @RoAddr = roaddr
          @CynosVersion = cynosversion
          @IsFreeze = isfreeze
          @Tasks = tasks
          @MasterZone = masterzone
          @InstanceSet = instanceset
          @PayMode = paymode
          @PeriodEndTime = periodendtime
          @ProjectID = projectid
          @RenewFlag = renewflag
          @CynosVersionTag = cynosversiontag
          @NoSupportAddRo = nosupportaddro
          @Zone = zone
          @PhysicalZone = physicalzone
          @AnalysisUpgradeVersionInfo = analysisupgradeversioninfo
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @Region = params['Region']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @Storage = params['Storage']
          @VpcName = params['VpcName']
          @VpcId = params['VpcId']
          @SubnetName = params['SubnetName']
          @SubnetId = params['SubnetId']
          @CreateTime = params['CreateTime']
          @DbVersion = params['DbVersion']
          @UsedStorage = params['UsedStorage']
          @Vip = params['Vip']
          @Vport = params['Vport']
          unless params['RoAddr'].nil?
            @RoAddr = []
            params['RoAddr'].each do |i|
              roaddr_tmp = RoAddr.new
              roaddr_tmp.deserialize(i)
              @RoAddr << roaddr_tmp
            end
          end
          @CynosVersion = params['CynosVersion']
          @IsFreeze = params['IsFreeze']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
          @MasterZone = params['MasterZone']
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              instanceset_tmp = InstanceSet.new
              instanceset_tmp.deserialize(i)
              @InstanceSet << instanceset_tmp
            end
          end
          @PayMode = params['PayMode']
          @PeriodEndTime = params['PeriodEndTime']
          @ProjectID = params['ProjectID']
          @RenewFlag = params['RenewFlag']
          @CynosVersionTag = params['CynosVersionTag']
          @NoSupportAddRo = params['NoSupportAddRo']
          @Zone = params['Zone']
          @PhysicalZone = params['PhysicalZone']
          unless params['AnalysisUpgradeVersionInfo'].nil?
            @AnalysisUpgradeVersionInfo = UpgradeAnalysisInstanceVersionInfo.new
            @AnalysisUpgradeVersionInfo.deserialize(params['AnalysisUpgradeVersionInfo'])
          end
        end
      end

      # 集群列表信息
      class LibraDBClusterSet < TencentCloud::Common::AbstractModel
        # @param AppId: 用户id
        # @type AppId: Integer
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ClusterName: 集群名称
        # @type ClusterName: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param CynosVersion: cynos版本
        # @type CynosVersion: String
        # @param CynosVersionTag: 版本标签
        # @type CynosVersionTag: String
        # @param DbVersion: 数据库版本
        # @type DbVersion: String
        # @param InstanceNum: 实例数量
        # @type InstanceNum: Integer
        # @param IsFreeze: 是否冻结
        # @type IsFreeze: String
        # @param NetAddrs: 网络地址
        # @type NetAddrs: Array
        # @param PayMode: 付费模式
        # @type PayMode: Integer
        # @param PeriodEndTime: 到期时间
        # @type PeriodEndTime: String
        # @param ProjectID: 项目id
        # @type ProjectID: Integer
        # @param Region: 地域
        # @type Region: String
        # @param RenewFlag: 自动续费标识，1为自动续费，0为到期不续
        # @type RenewFlag: Integer
        # @param Status: 状态
        # @type Status: String
        # @param StatusDesc: 状态描述
        # @type StatusDesc: String
        # @param Storage: 存储大小，单位为G
        # @type Storage: Integer
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param Tasks: 任务列表
        # @type Tasks: Array
        # @param Uin: 账户id
        # @type Uin: String
        # @param Vip: vip地址
        # @type Vip: String
        # @param VpcId: vpc唯一id
        # @type VpcId: String
        # @param Vport: vport端口
        # @type Vport: Integer
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String
        # @param MasterZone: 主可用区
        # @type MasterZone: String
        # @param PhysicalZone: 物理可用区
        # @type PhysicalZone: String
        # @param Zone: 可用区
        # @type Zone: String

        attr_accessor :AppId, :ClusterId, :ClusterName, :CreateTime, :CynosVersion, :CynosVersionTag, :DbVersion, :InstanceNum, :IsFreeze, :NetAddrs, :PayMode, :PeriodEndTime, :ProjectID, :Region, :RenewFlag, :Status, :StatusDesc, :Storage, :SubnetId, :Tasks, :Uin, :Vip, :VpcId, :Vport, :UpdateTime, :MasterZone, :PhysicalZone, :Zone

        def initialize(appid=nil, clusterid=nil, clustername=nil, createtime=nil, cynosversion=nil, cynosversiontag=nil, dbversion=nil, instancenum=nil, isfreeze=nil, netaddrs=nil, paymode=nil, periodendtime=nil, projectid=nil, region=nil, renewflag=nil, status=nil, statusdesc=nil, storage=nil, subnetid=nil, tasks=nil, uin=nil, vip=nil, vpcid=nil, vport=nil, updatetime=nil, masterzone=nil, physicalzone=nil, zone=nil)
          @AppId = appid
          @ClusterId = clusterid
          @ClusterName = clustername
          @CreateTime = createtime
          @CynosVersion = cynosversion
          @CynosVersionTag = cynosversiontag
          @DbVersion = dbversion
          @InstanceNum = instancenum
          @IsFreeze = isfreeze
          @NetAddrs = netaddrs
          @PayMode = paymode
          @PeriodEndTime = periodendtime
          @ProjectID = projectid
          @Region = region
          @RenewFlag = renewflag
          @Status = status
          @StatusDesc = statusdesc
          @Storage = storage
          @SubnetId = subnetid
          @Tasks = tasks
          @Uin = uin
          @Vip = vip
          @VpcId = vpcid
          @Vport = vport
          @UpdateTime = updatetime
          @MasterZone = masterzone
          @PhysicalZone = physicalzone
          @Zone = zone
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @CreateTime = params['CreateTime']
          @CynosVersion = params['CynosVersion']
          @CynosVersionTag = params['CynosVersionTag']
          @DbVersion = params['DbVersion']
          @InstanceNum = params['InstanceNum']
          @IsFreeze = params['IsFreeze']
          unless params['NetAddrs'].nil?
            @NetAddrs = []
            params['NetAddrs'].each do |i|
              netaddr_tmp = NetAddr.new
              netaddr_tmp.deserialize(i)
              @NetAddrs << netaddr_tmp
            end
          end
          @PayMode = params['PayMode']
          @PeriodEndTime = params['PeriodEndTime']
          @ProjectID = params['ProjectID']
          @Region = params['Region']
          @RenewFlag = params['RenewFlag']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @Storage = params['Storage']
          @SubnetId = params['SubnetId']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
          @Uin = params['Uin']
          @Vip = params['Vip']
          @VpcId = params['VpcId']
          @Vport = params['Vport']
          @UpdateTime = params['UpdateTime']
          @MasterZone = params['MasterZone']
          @PhysicalZone = params['PhysicalZone']
          @Zone = params['Zone']
        end
      end

      # libra分析集群源数据库信息
      class LibraDBClusterSrcInfo < TencentCloud::Common::AbstractModel
        # @param SrcInstanceType: <p>源端类型</p>
        # @type SrcInstanceType: String
        # @param AccessType: <p>网络类型</p>
        # @type AccessType: String
        # @param SrcInstanceId: <p>源端实例ID</p>
        # @type SrcInstanceId: String
        # @param SrcClusterId: <p>源端集群ID</p>
        # @type SrcClusterId: String
        # @param IP: <p>地址</p>
        # @type IP: String
        # @param Port: <p>端口</p>
        # @type Port: String
        # @param User: <p>用户名</p>
        # @type User: String
        # @param Password: <p>密码</p>
        # @type Password: String
        # @param SqlMode: <p>源端sql_mode</p>
        # @type SqlMode: String
        # @param SrcAppId: <p>源端应用id</p>
        # @type SrcAppId: Integer
        # @param SrcUin: <p>源端账号</p>
        # @type SrcUin: String
        # @param SrcSubAccountUin: <p>源端子账号</p>
        # @type SrcSubAccountUin: String
        # @param AccountMode: <p>账号</p>
        # @type AccountMode: String
        # @param Region: <p>源端实例地域</p>
        # @type Region: String
        # @param Operation: <p>对源端实例的操作</p>
        # @type Operation: String

        attr_accessor :SrcInstanceType, :AccessType, :SrcInstanceId, :SrcClusterId, :IP, :Port, :User, :Password, :SqlMode, :SrcAppId, :SrcUin, :SrcSubAccountUin, :AccountMode, :Region, :Operation

        def initialize(srcinstancetype=nil, accesstype=nil, srcinstanceid=nil, srcclusterid=nil, ip=nil, port=nil, user=nil, password=nil, sqlmode=nil, srcappid=nil, srcuin=nil, srcsubaccountuin=nil, accountmode=nil, region=nil, operation=nil)
          @SrcInstanceType = srcinstancetype
          @AccessType = accesstype
          @SrcInstanceId = srcinstanceid
          @SrcClusterId = srcclusterid
          @IP = ip
          @Port = port
          @User = user
          @Password = password
          @SqlMode = sqlmode
          @SrcAppId = srcappid
          @SrcUin = srcuin
          @SrcSubAccountUin = srcsubaccountuin
          @AccountMode = accountmode
          @Region = region
          @Operation = operation
        end

        def deserialize(params)
          @SrcInstanceType = params['SrcInstanceType']
          @AccessType = params['AccessType']
          @SrcInstanceId = params['SrcInstanceId']
          @SrcClusterId = params['SrcClusterId']
          @IP = params['IP']
          @Port = params['Port']
          @User = params['User']
          @Password = params['Password']
          @SqlMode = params['SqlMode']
          @SrcAppId = params['SrcAppId']
          @SrcUin = params['SrcUin']
          @SrcSubAccountUin = params['SrcSubAccountUin']
          @AccountMode = params['AccountMode']
          @Region = params['Region']
          @Operation = params['Operation']
        end
      end

      # libra实例初始化信息
      class LibraDBInstanceInitInfo < TencentCloud::Common::AbstractModel
        # @param Cpu: <p>cpu</p>
        # @type Cpu: Integer
        # @param Memory: <p>内存</p>
        # @type Memory: Integer
        # @param StorageSize: <p>硬盘</p>
        # @type StorageSize: Integer
        # @param StorageType: <p>存储类型</p>
        # @type StorageType: String
        # @param InstanceType: <p>实例类型</p>
        # @type InstanceType: String
        # @param LibraDBVersion: <p>实例版本</p>
        # @type LibraDBVersion: String
        # @param InstanceCount: <p>实例数量</p>
        # @type InstanceCount: Integer
        # @param VpcId: <p>vpc id</p>
        # @type VpcId: String
        # @param SubnetId: <p>subnet id</p>
        # @type SubnetId: String
        # @param Port: <p>端口</p>
        # @type Port: Integer
        # @param ReplicasNum: <p>购买实例副本数</p>
        # @type ReplicasNum: Integer

        attr_accessor :Cpu, :Memory, :StorageSize, :StorageType, :InstanceType, :LibraDBVersion, :InstanceCount, :VpcId, :SubnetId, :Port, :ReplicasNum

        def initialize(cpu=nil, memory=nil, storagesize=nil, storagetype=nil, instancetype=nil, libradbversion=nil, instancecount=nil, vpcid=nil, subnetid=nil, port=nil, replicasnum=nil)
          @Cpu = cpu
          @Memory = memory
          @StorageSize = storagesize
          @StorageType = storagetype
          @InstanceType = instancetype
          @LibraDBVersion = libradbversion
          @InstanceCount = instancecount
          @VpcId = vpcid
          @SubnetId = subnetid
          @Port = port
          @ReplicasNum = replicasnum
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @StorageSize = params['StorageSize']
          @StorageType = params['StorageType']
          @InstanceType = params['InstanceType']
          @LibraDBVersion = params['LibraDBVersion']
          @InstanceCount = params['InstanceCount']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Port = params['Port']
          @ReplicasNum = params['ReplicasNum']
        end
      end

      # LibraDB 节点信息
      class LibraDBNodeInfo < TencentCloud::Common::AbstractModel
        # @param NodeId: LibraDB节点ID
        # @type NodeId: String
        # @param Status: 节点状态
        # @type Status: String
        # @param DataStatus: 数据同步中
        # @type DataStatus: String
        # @param Cpu: CPU核数
        # @type Cpu: Integer
        # @param Memory: 内存大小，单位 G
        # @type Memory: Integer
        # @param Storage: 磁盘大小，单位G
        # @type Storage: Integer
        # @param Message: 错误信息
        # @type Message: String

        attr_accessor :NodeId, :Status, :DataStatus, :Cpu, :Memory, :Storage, :Message

        def initialize(nodeid=nil, status=nil, datastatus=nil, cpu=nil, memory=nil, storage=nil, message=nil)
          @NodeId = nodeid
          @Status = status
          @DataStatus = datastatus
          @Cpu = cpu
          @Memory = memory
          @Storage = storage
          @Message = message
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @Status = params['Status']
          @DataStatus = params['DataStatus']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Storage = params['Storage']
          @Message = params['Message']
        end
      end

      # LibraDB 版本信息
      class LibraDBVersion < TencentCloud::Common::AbstractModel
        # @param Version: 版本号
        # @type Version: String
        # @param Tag: 版本tag
        # @type Tag: String
        # @param HasPermission: 是否可以使用该版本
        # @type HasPermission: Boolean

        attr_accessor :Version, :Tag, :HasPermission

        def initialize(version=nil, tag=nil, haspermission=nil)
          @Version = version
          @Tag = tag
          @HasPermission = haspermission
        end

        def deserialize(params)
          @Version = params['Version']
          @Tag = params['Tag']
          @HasPermission = params['HasPermission']
        end
      end

      # libra实例信息
      class LibraInstanceSet < TencentCloud::Common::AbstractModel
        # @param DbMode: <p>数据库模式</p>
        # @type DbMode: String
        # @param InstanceCpu: <p>cpu核数</p>
        # @type InstanceCpu: Integer
        # @param InstanceDeviceType: <p>实例类型</p>
        # @type InstanceDeviceType: String
        # @param InstanceGroupId: <p>组id</p>
        # @type InstanceGroupId: String
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param InstanceMemory: <p>内存</p>
        # @type InstanceMemory: Integer
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param InstancePayMode: <p>付费模式</p>
        # @type InstancePayMode: Integer
        # @param InstancePeriodEndTime: <p>付费结束时间</p>
        # @type InstancePeriodEndTime: String
        # @param InstanceRole: <p>实例角色</p>
        # @type InstanceRole: String
        # @param InstanceStatus: <p>实例状态</p>
        # @type InstanceStatus: String
        # @param InstanceStatusDesc: <p>实例状态描述</p>
        # @type InstanceStatusDesc: String
        # @param NetType: <p>网络类型</p>
        # @type NetType: String
        # @param UniqSubnetId: <p>子网id</p>
        # @type UniqSubnetId: String
        # @param UniqVpcId: <p>vpcid</p>
        # @type UniqVpcId: String
        # @param Vip: <p>虚拟ip</p>
        # @type Vip: String
        # @param Vport: <p>虚拟端口</p>
        # @type Vport: Integer
        # @param WanDomain: <p>外网区域</p>
        # @type WanDomain: String
        # @param WanIP: <p>外网ip</p>
        # @type WanIP: String
        # @param WanPort: <p>外网port</p>
        # @type WanPort: Integer
        # @param WanStatus: <p>外网状态</p>
        # @type WanStatus: String
        # @param InstanceStorage: <p>硬盘</p>
        # @type InstanceStorage: Integer
        # @param InstanceStorageType: <p>硬盘类型</p>
        # @type InstanceStorageType: String

        attr_accessor :DbMode, :InstanceCpu, :InstanceDeviceType, :InstanceGroupId, :InstanceId, :InstanceMemory, :InstanceName, :InstancePayMode, :InstancePeriodEndTime, :InstanceRole, :InstanceStatus, :InstanceStatusDesc, :NetType, :UniqSubnetId, :UniqVpcId, :Vip, :Vport, :WanDomain, :WanIP, :WanPort, :WanStatus, :InstanceStorage, :InstanceStorageType

        def initialize(dbmode=nil, instancecpu=nil, instancedevicetype=nil, instancegroupid=nil, instanceid=nil, instancememory=nil, instancename=nil, instancepaymode=nil, instanceperiodendtime=nil, instancerole=nil, instancestatus=nil, instancestatusdesc=nil, nettype=nil, uniqsubnetid=nil, uniqvpcid=nil, vip=nil, vport=nil, wandomain=nil, wanip=nil, wanport=nil, wanstatus=nil, instancestorage=nil, instancestoragetype=nil)
          @DbMode = dbmode
          @InstanceCpu = instancecpu
          @InstanceDeviceType = instancedevicetype
          @InstanceGroupId = instancegroupid
          @InstanceId = instanceid
          @InstanceMemory = instancememory
          @InstanceName = instancename
          @InstancePayMode = instancepaymode
          @InstancePeriodEndTime = instanceperiodendtime
          @InstanceRole = instancerole
          @InstanceStatus = instancestatus
          @InstanceStatusDesc = instancestatusdesc
          @NetType = nettype
          @UniqSubnetId = uniqsubnetid
          @UniqVpcId = uniqvpcid
          @Vip = vip
          @Vport = vport
          @WanDomain = wandomain
          @WanIP = wanip
          @WanPort = wanport
          @WanStatus = wanstatus
          @InstanceStorage = instancestorage
          @InstanceStorageType = instancestoragetype
        end

        def deserialize(params)
          @DbMode = params['DbMode']
          @InstanceCpu = params['InstanceCpu']
          @InstanceDeviceType = params['InstanceDeviceType']
          @InstanceGroupId = params['InstanceGroupId']
          @InstanceId = params['InstanceId']
          @InstanceMemory = params['InstanceMemory']
          @InstanceName = params['InstanceName']
          @InstancePayMode = params['InstancePayMode']
          @InstancePeriodEndTime = params['InstancePeriodEndTime']
          @InstanceRole = params['InstanceRole']
          @InstanceStatus = params['InstanceStatus']
          @InstanceStatusDesc = params['InstanceStatusDesc']
          @NetType = params['NetType']
          @UniqSubnetId = params['UniqSubnetId']
          @UniqVpcId = params['UniqVpcId']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @WanDomain = params['WanDomain']
          @WanIP = params['WanIP']
          @WanPort = params['WanPort']
          @WanStatus = params['WanStatus']
          @InstanceStorage = params['InstanceStorage']
          @InstanceStorageType = params['InstanceStorageType']
        end
      end

      # 日志过滤条件
      class LogFilter < TencentCloud::Common::AbstractModel
        # @param Type: <p>过滤项。</p>
        # @type Type: String
        # @param Compare: <p>过滤条件。支持以下条件： WINC-包含（分词维度）， WEXC-不包含（分词维度）, INC - 包含, EXC - 不包含, EQS - 等于, NEQ - 不等于, RA - 范围。</p>
        # @type Compare: String
        # @param Value: <p>过滤的值。反向查询时，多个值之间是且的关系；正向查询时，多个值之间是或的关系。</p>
        # @type Value: Array

        attr_accessor :Type, :Compare, :Value

        def initialize(type=nil, compare=nil, value=nil)
          @Type = type
          @Compare = compare
          @Value = value
        end

        def deserialize(params)
          @Type = params['Type']
          @Compare = params['Compare']
          @Value = params['Value']
        end
      end

      # 审计日志命中规则模板的基本信息
      class LogRuleTemplateInfo < TencentCloud::Common::AbstractModel
        # @param RuleTemplateId: 模板ID
        # @type RuleTemplateId: String
        # @param RuleTemplateName: 规则模板名
        # @type RuleTemplateName: String
        # @param AlarmLevel: 告警等级。1-低风险，2-中风险，3-高风险。
        # @type AlarmLevel: String
        # @param RuleTemplateStatus: 规则模板变更状态：0-未变更；1-已变更；2-已删除
        # @type RuleTemplateStatus: Integer

        attr_accessor :RuleTemplateId, :RuleTemplateName, :AlarmLevel, :RuleTemplateStatus

        def initialize(ruletemplateid=nil, ruletemplatename=nil, alarmlevel=nil, ruletemplatestatus=nil)
          @RuleTemplateId = ruletemplateid
          @RuleTemplateName = ruletemplatename
          @AlarmLevel = alarmlevel
          @RuleTemplateStatus = ruletemplatestatus
        end

        def deserialize(params)
          @RuleTemplateId = params['RuleTemplateId']
          @RuleTemplateName = params['RuleTemplateName']
          @AlarmLevel = params['AlarmLevel']
          @RuleTemplateStatus = params['RuleTemplateStatus']
        end
      end

      # 逻辑备份配置信息
      class LogicBackupConfigInfo < TencentCloud::Common::AbstractModel
        # @param LogicBackupEnable: <p>是否开启自动逻辑备份</p>
        # @type LogicBackupEnable: String
        # @param LogicBackupTimeBeg: <p>自动逻辑备份开始时间</p>
        # @type LogicBackupTimeBeg: Integer
        # @param LogicBackupTimeEnd: <p>自动逻辑备份结束时间</p>
        # @type LogicBackupTimeEnd: Integer
        # @param LogicReserveDuration: <p>自动逻辑备份保留时间<br>单位：秒</p>
        # @type LogicReserveDuration: Integer
        # @param LogicCrossRegionsEnable: <p>是否开启跨地域逻辑备份<br>可选值：ON/OFF</p>
        # @type LogicCrossRegionsEnable: String
        # @param LogicCrossRegions: <p>逻辑备份所跨地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogicCrossRegions: Array
        # @param AutoCopyVaults: <p>备份投递关系</p>
        # @type AutoCopyVaults: Array
        # @param LogicCrossRegionSaveDays: <p>天</p><p>单位：跨地域逻辑备份保留时间</p>
        # @type LogicCrossRegionSaveDays: Integer

        attr_accessor :LogicBackupEnable, :LogicBackupTimeBeg, :LogicBackupTimeEnd, :LogicReserveDuration, :LogicCrossRegionsEnable, :LogicCrossRegions, :AutoCopyVaults, :LogicCrossRegionSaveDays

        def initialize(logicbackupenable=nil, logicbackuptimebeg=nil, logicbackuptimeend=nil, logicreserveduration=nil, logiccrossregionsenable=nil, logiccrossregions=nil, autocopyvaults=nil, logiccrossregionsavedays=nil)
          @LogicBackupEnable = logicbackupenable
          @LogicBackupTimeBeg = logicbackuptimebeg
          @LogicBackupTimeEnd = logicbackuptimeend
          @LogicReserveDuration = logicreserveduration
          @LogicCrossRegionsEnable = logiccrossregionsenable
          @LogicCrossRegions = logiccrossregions
          @AutoCopyVaults = autocopyvaults
          @LogicCrossRegionSaveDays = logiccrossregionsavedays
        end

        def deserialize(params)
          @LogicBackupEnable = params['LogicBackupEnable']
          @LogicBackupTimeBeg = params['LogicBackupTimeBeg']
          @LogicBackupTimeEnd = params['LogicBackupTimeEnd']
          @LogicReserveDuration = params['LogicReserveDuration']
          @LogicCrossRegionsEnable = params['LogicCrossRegionsEnable']
          @LogicCrossRegions = params['LogicCrossRegions']
          unless params['AutoCopyVaults'].nil?
            @AutoCopyVaults = []
            params['AutoCopyVaults'].each do |i|
              createbackupvaultitem_tmp = CreateBackupVaultItem.new
              createbackupvaultitem_tmp.deserialize(i)
              @AutoCopyVaults << createbackupvaultitem_tmp
            end
          end
          @LogicCrossRegionSaveDays = params['LogicCrossRegionSaveDays']
        end
      end

      # 手动备份任务信息
      class ManualBackupData < TencentCloud::Common::AbstractModel
        # @param BackupType: 备份类型。snapshot-快照备份
        # @type BackupType: String
        # @param BackupMethod: 备份方式。auto-自动备份，manual-手动
        # @type BackupMethod: String
        # @param SnapshotTime: 备份时间
        # @type SnapshotTime: String
        # @param CrossRegionBackupInfos: 跨地域备份项详细信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CrossRegionBackupInfos: Array

        attr_accessor :BackupType, :BackupMethod, :SnapshotTime, :CrossRegionBackupInfos

        def initialize(backuptype=nil, backupmethod=nil, snapshottime=nil, crossregionbackupinfos=nil)
          @BackupType = backuptype
          @BackupMethod = backupmethod
          @SnapshotTime = snapshottime
          @CrossRegionBackupInfos = crossregionbackupinfos
        end

        def deserialize(params)
          @BackupType = params['BackupType']
          @BackupMethod = params['BackupMethod']
          @SnapshotTime = params['SnapshotTime']
          unless params['CrossRegionBackupInfos'].nil?
            @CrossRegionBackupInfos = []
            params['CrossRegionBackupInfos'].each do |i|
              crossregionbackupitem_tmp = CrossRegionBackupItem.new
              crossregionbackupitem_tmp.deserialize(i)
              @CrossRegionBackupInfos << crossregionbackupitem_tmp
            end
          end
        end
      end

      # 同步库表对象
      class MigrateDBItem < TencentCloud::Common::AbstractModel
        # @param DbName: 数据库名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DbName: String
        # @param MigrateTableMode: 数据表迁移模式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MigrateTableMode: String
        # @param Tables: 数据表信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tables: Array

        attr_accessor :DbName, :MigrateTableMode, :Tables

        def initialize(dbname=nil, migratetablemode=nil, tables=nil)
          @DbName = dbname
          @MigrateTableMode = migratetablemode
          @Tables = tables
        end

        def deserialize(params)
          @DbName = params['DbName']
          @MigrateTableMode = params['MigrateTableMode']
          unless params['Tables'].nil?
            @Tables = []
            params['Tables'].each do |i|
              migratetableitem_tmp = MigrateTableItem.new
              migratetableitem_tmp.deserialize(i)
              @Tables << migratetableitem_tmp
            end
          end
        end
      end

      # 同步数据对象
      class MigrateObject < TencentCloud::Common::AbstractModel
        # @param MigrateDBMode: 数据库迁移模式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MigrateDBMode: String
        # @param Databases: 数据库信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Databases: Array

        attr_accessor :MigrateDBMode, :Databases

        def initialize(migratedbmode=nil, databases=nil)
          @MigrateDBMode = migratedbmode
          @Databases = databases
        end

        def deserialize(params)
          @MigrateDBMode = params['MigrateDBMode']
          unless params['Databases'].nil?
            @Databases = []
            params['Databases'].each do |i|
              migratedbitem_tmp = MigrateDBItem.new
              migratedbitem_tmp.deserialize(i)
              @Databases << migratedbitem_tmp
            end
          end
        end
      end

      # 同步对象详情
      class MigrateOpt < TencentCloud::Common::AbstractModel
        # @param DatabaseTables: 包含数据库表信息
        # @type DatabaseTables: :class:`Tencentcloud::Cynosdb.v20190107.models.MigrateObject`

        attr_accessor :DatabaseTables

        def initialize(databasetables=nil)
          @DatabaseTables = databasetables
        end

        def deserialize(params)
          unless params['DatabaseTables'].nil?
            @DatabaseTables = MigrateObject.new
            @DatabaseTables.deserialize(params['DatabaseTables'])
          end
        end
      end

      # 同步数据表名称
      class MigrateTableItem < TencentCloud::Common::AbstractModel
        # @param TableName: 数据表名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableName: String

        attr_accessor :TableName

        def initialize(tablename=nil)
          @TableName = tablename
        end

        def deserialize(params)
          @TableName = params['TableName']
        end
      end

      # 参数是否可修改的详细信息
      class ModifiableInfo < TencentCloud::Common::AbstractModel
        # @param IsModifiable: 参数是否可被修改, 1:可以 0:不可以
        # @type IsModifiable: Integer

        attr_accessor :IsModifiable

        def initialize(ismodifiable=nil)
          @IsModifiable = ismodifiable
        end

        def deserialize(params)
          @IsModifiable = params['IsModifiable']
        end
      end

      # ModifyAccountDescription请求参数结构体
      class ModifyAccountDescriptionRequest < TencentCloud::Common::AbstractModel
        # @param AccountName: 数据库账号名
        # @type AccountName: String
        # @param Description: 数据库账号描述信息
        # @type Description: String
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param Host: 主机，默认为"%"
        # @type Host: String

        attr_accessor :AccountName, :Description, :ClusterId, :Host

        def initialize(accountname=nil, description=nil, clusterid=nil, host=nil)
          @AccountName = accountname
          @Description = description
          @ClusterId = clusterid
          @Host = host
        end

        def deserialize(params)
          @AccountName = params['AccountName']
          @Description = params['Description']
          @ClusterId = params['ClusterId']
          @Host = params['Host']
        end
      end

      # ModifyAccountDescription返回参数结构体
      class ModifyAccountDescriptionResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAccountHost请求参数结构体
      class ModifyAccountHostRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param NewHost: 新主机
        # @type NewHost: String
        # @param Account: 账号信息
        # @type Account: :class:`Tencentcloud::Cynosdb.v20190107.models.InputAccount`

        attr_accessor :ClusterId, :NewHost, :Account

        def initialize(clusterid=nil, newhost=nil, account=nil)
          @ClusterId = clusterid
          @NewHost = newhost
          @Account = account
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @NewHost = params['NewHost']
          unless params['Account'].nil?
            @Account = InputAccount.new
            @Account.deserialize(params['Account'])
          end
        end
      end

      # ModifyAccountHost返回参数结构体
      class ModifyAccountHostResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAccountParams请求参数结构体
      class ModifyAccountParamsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id，不超过32个字符
        # @type ClusterId: String
        # @param Account: 账号信息
        # @type Account: :class:`Tencentcloud::Cynosdb.v20190107.models.InputAccount`
        # @param AccountParams: 数据库表权限数组,当前仅支持参数：max_user_connections，max_user_connections不能大于10240
        # @type AccountParams: Array

        attr_accessor :ClusterId, :Account, :AccountParams

        def initialize(clusterid=nil, account=nil, accountparams=nil)
          @ClusterId = clusterid
          @Account = account
          @AccountParams = accountparams
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Account'].nil?
            @Account = InputAccount.new
            @Account.deserialize(params['Account'])
          end
          unless params['AccountParams'].nil?
            @AccountParams = []
            params['AccountParams'].each do |i|
              accountparam_tmp = AccountParam.new
              accountparam_tmp.deserialize(i)
              @AccountParams << accountparam_tmp
            end
          end
        end
      end

      # ModifyAccountParams返回参数结构体
      class ModifyAccountParamsResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAccountPrivileges请求参数结构体
      class ModifyAccountPrivilegesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Account: 账号信息
        # @type Account: :class:`Tencentcloud::Cynosdb.v20190107.models.InputAccount`
        # @param GlobalPrivileges: 全局权限数组
        # @type GlobalPrivileges: Array
        # @param DatabasePrivileges: 数据库权限数组
        # @type DatabasePrivileges: Array
        # @param TablePrivileges: 表权限数组
        # @type TablePrivileges: Array

        attr_accessor :ClusterId, :Account, :GlobalPrivileges, :DatabasePrivileges, :TablePrivileges

        def initialize(clusterid=nil, account=nil, globalprivileges=nil, databaseprivileges=nil, tableprivileges=nil)
          @ClusterId = clusterid
          @Account = account
          @GlobalPrivileges = globalprivileges
          @DatabasePrivileges = databaseprivileges
          @TablePrivileges = tableprivileges
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Account'].nil?
            @Account = InputAccount.new
            @Account.deserialize(params['Account'])
          end
          @GlobalPrivileges = params['GlobalPrivileges']
          unless params['DatabasePrivileges'].nil?
            @DatabasePrivileges = []
            params['DatabasePrivileges'].each do |i|
              databaseprivileges_tmp = DatabasePrivileges.new
              databaseprivileges_tmp.deserialize(i)
              @DatabasePrivileges << databaseprivileges_tmp
            end
          end
          unless params['TablePrivileges'].nil?
            @TablePrivileges = []
            params['TablePrivileges'].each do |i|
              tableprivileges_tmp = TablePrivileges.new
              tableprivileges_tmp.deserialize(i)
              @TablePrivileges << tableprivileges_tmp
            end
          end
        end
      end

      # ModifyAccountPrivileges返回参数结构体
      class ModifyAccountPrivilegesResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAuditRuleTemplates请求参数结构体
      class ModifyAuditRuleTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param RuleTemplateIds: 审计规则模板ID。
        # @type RuleTemplateIds: Array
        # @param RuleFilters: 修改后的审计规则。
        # @type RuleFilters: Array
        # @param RuleTemplateName: 修改后的规则模板名称。
        # @type RuleTemplateName: String
        # @param Description: 修改后的规则模板描述。
        # @type Description: String
        # @param AlarmLevel: 告警等级。1-低风险，2-中风险，3-高风险。
        # @type AlarmLevel: Integer
        # @param AlarmPolicy: 告警策略。0-不告警，1-告警。
        # @type AlarmPolicy: Integer

        attr_accessor :RuleTemplateIds, :RuleFilters, :RuleTemplateName, :Description, :AlarmLevel, :AlarmPolicy

        def initialize(ruletemplateids=nil, rulefilters=nil, ruletemplatename=nil, description=nil, alarmlevel=nil, alarmpolicy=nil)
          @RuleTemplateIds = ruletemplateids
          @RuleFilters = rulefilters
          @RuleTemplateName = ruletemplatename
          @Description = description
          @AlarmLevel = alarmlevel
          @AlarmPolicy = alarmpolicy
        end

        def deserialize(params)
          @RuleTemplateIds = params['RuleTemplateIds']
          unless params['RuleFilters'].nil?
            @RuleFilters = []
            params['RuleFilters'].each do |i|
              rulefilters_tmp = RuleFilters.new
              rulefilters_tmp.deserialize(i)
              @RuleFilters << rulefilters_tmp
            end
          end
          @RuleTemplateName = params['RuleTemplateName']
          @Description = params['Description']
          @AlarmLevel = params['AlarmLevel']
          @AlarmPolicy = params['AlarmPolicy']
        end
      end

      # ModifyAuditRuleTemplates返回参数结构体
      class ModifyAuditRuleTemplatesResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAuditService请求参数结构体
      class ModifyAuditServiceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param LogExpireDay: 日志保留时长。
        # @type LogExpireDay: Integer
        # @param HighLogExpireDay: 高频日志保留时长。
        # @type HighLogExpireDay: Integer
        # @param AuditAll: 修改实例审计规则为全审计。
        # @type AuditAll: Boolean
        # @param AuditRuleFilters: 规则审计。
        # @type AuditRuleFilters: Array
        # @param RuleTemplateIds: 规则模板ID。
        # @type RuleTemplateIds: Array

        attr_accessor :InstanceId, :LogExpireDay, :HighLogExpireDay, :AuditAll, :AuditRuleFilters, :RuleTemplateIds

        def initialize(instanceid=nil, logexpireday=nil, highlogexpireday=nil, auditall=nil, auditrulefilters=nil, ruletemplateids=nil)
          @InstanceId = instanceid
          @LogExpireDay = logexpireday
          @HighLogExpireDay = highlogexpireday
          @AuditAll = auditall
          @AuditRuleFilters = auditrulefilters
          @RuleTemplateIds = ruletemplateids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LogExpireDay = params['LogExpireDay']
          @HighLogExpireDay = params['HighLogExpireDay']
          @AuditAll = params['AuditAll']
          unless params['AuditRuleFilters'].nil?
            @AuditRuleFilters = []
            params['AuditRuleFilters'].each do |i|
              auditrulefilters_tmp = AuditRuleFilters.new
              auditrulefilters_tmp.deserialize(i)
              @AuditRuleFilters << auditrulefilters_tmp
            end
          end
          @RuleTemplateIds = params['RuleTemplateIds']
        end
      end

      # ModifyAuditService返回参数结构体
      class ModifyAuditServiceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBackupConfig请求参数结构体
      class ModifyBackupConfigRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param BackupTimeBeg: <p>表示全备开始时间，[0-24*3600]， 如0:00, 1:00, 2:00 分别为 0，3600， 7200</p>
        # @type BackupTimeBeg: Integer
        # @param BackupTimeEnd: <p>表示全备结束时间，[0-24*3600]， 如0:00, 1:00, 2:00 分别为 0，3600， 7200</p>
        # @type BackupTimeEnd: Integer
        # @param ReserveDuration: <p>表示保留备份时长, 单位秒，超过该时间将被清理, 七天表示为3600<em>24</em>7=604800，最大为158112000</p>
        # @type ReserveDuration: Integer
        # @param BackupFreq: <p>该参数目前不支持修改，无需填写。备份频率，长度为7的数组，分别对应周一到周日的备份方式，full-全量备份，increment-增量备份</p>
        # @type BackupFreq: Array
        # @param BackupType: <p>该参数目前不支持修改，无需填写。</p>
        # @type BackupType: String
        # @param LogicBackupConfig: <p>逻辑备份配置</p>
        # @type LogicBackupConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.LogicBackupConfigInfo`
        # @param DeleteAutoLogicBackup: <p>是否删除自动逻辑备份</p>
        # @type DeleteAutoLogicBackup: Boolean
        # @param SnapshotSecondaryBackupConfig: <p>二级快照备份参数</p>
        # @type SnapshotSecondaryBackupConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.SnapshotBackupConfig`
        # @param SparseBackupConfig: <p>稀疏备份配置</p>
        # @type SparseBackupConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.SparseBackupConfig`

        attr_accessor :ClusterId, :BackupTimeBeg, :BackupTimeEnd, :ReserveDuration, :BackupFreq, :BackupType, :LogicBackupConfig, :DeleteAutoLogicBackup, :SnapshotSecondaryBackupConfig, :SparseBackupConfig

        def initialize(clusterid=nil, backuptimebeg=nil, backuptimeend=nil, reserveduration=nil, backupfreq=nil, backuptype=nil, logicbackupconfig=nil, deleteautologicbackup=nil, snapshotsecondarybackupconfig=nil, sparsebackupconfig=nil)
          @ClusterId = clusterid
          @BackupTimeBeg = backuptimebeg
          @BackupTimeEnd = backuptimeend
          @ReserveDuration = reserveduration
          @BackupFreq = backupfreq
          @BackupType = backuptype
          @LogicBackupConfig = logicbackupconfig
          @DeleteAutoLogicBackup = deleteautologicbackup
          @SnapshotSecondaryBackupConfig = snapshotsecondarybackupconfig
          @SparseBackupConfig = sparsebackupconfig
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @BackupTimeBeg = params['BackupTimeBeg']
          @BackupTimeEnd = params['BackupTimeEnd']
          @ReserveDuration = params['ReserveDuration']
          @BackupFreq = params['BackupFreq']
          @BackupType = params['BackupType']
          unless params['LogicBackupConfig'].nil?
            @LogicBackupConfig = LogicBackupConfigInfo.new
            @LogicBackupConfig.deserialize(params['LogicBackupConfig'])
          end
          @DeleteAutoLogicBackup = params['DeleteAutoLogicBackup']
          unless params['SnapshotSecondaryBackupConfig'].nil?
            @SnapshotSecondaryBackupConfig = SnapshotBackupConfig.new
            @SnapshotSecondaryBackupConfig.deserialize(params['SnapshotSecondaryBackupConfig'])
          end
          unless params['SparseBackupConfig'].nil?
            @SparseBackupConfig = SparseBackupConfig.new
            @SparseBackupConfig.deserialize(params['SparseBackupConfig'])
          end
        end
      end

      # ModifyBackupConfig返回参数结构体
      class ModifyBackupConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBackupDownloadRestriction请求参数结构体
      class ModifyBackupDownloadRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIds: 集群ID
        # @type ClusterIds: Array
        # @param LimitType: 下载限制类型，NoLimit-不限制,LimitOnlyIntranet-限制内网 ,Customize-自定义
        # @type LimitType: String
        # @param VpcComparisonSymbol: 该参数仅支持 In， 表示 LimitVpc 指定的vpc可以下载。默认为In
        # @type VpcComparisonSymbol: String
        # @param IpComparisonSymbol: In: 指定的ip可以下载； NotIn: 指定的ip不可以下载
        # @type IpComparisonSymbol: String
        # @param LimitVpcs: 限制下载的vpc设置
        # @type LimitVpcs: Array
        # @param LimitIps: 限制下载的ip设置
        # @type LimitIps: Array

        attr_accessor :ClusterIds, :LimitType, :VpcComparisonSymbol, :IpComparisonSymbol, :LimitVpcs, :LimitIps

        def initialize(clusterids=nil, limittype=nil, vpccomparisonsymbol=nil, ipcomparisonsymbol=nil, limitvpcs=nil, limitips=nil)
          @ClusterIds = clusterids
          @LimitType = limittype
          @VpcComparisonSymbol = vpccomparisonsymbol
          @IpComparisonSymbol = ipcomparisonsymbol
          @LimitVpcs = limitvpcs
          @LimitIps = limitips
        end

        def deserialize(params)
          @ClusterIds = params['ClusterIds']
          @LimitType = params['LimitType']
          @VpcComparisonSymbol = params['VpcComparisonSymbol']
          @IpComparisonSymbol = params['IpComparisonSymbol']
          unless params['LimitVpcs'].nil?
            @LimitVpcs = []
            params['LimitVpcs'].each do |i|
              backuplimitvpcitem_tmp = BackupLimitVpcItem.new
              backuplimitvpcitem_tmp.deserialize(i)
              @LimitVpcs << backuplimitvpcitem_tmp
            end
          end
          @LimitIps = params['LimitIps']
        end
      end

      # ModifyBackupDownloadRestriction返回参数结构体
      class ModifyBackupDownloadRestrictionResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBackupDownloadUserRestriction请求参数结构体
      class ModifyBackupDownloadUserRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param LimitType: 下载限制类型，NoLimit-不限制,LimitOnlyIntranet-限制内网 ,Customize-自定义
        # @type LimitType: String
        # @param VpcComparisonSymbol: 该参数仅支持 In， 表示 LimitVpc 指定的vpc可以下载。默认为In
        # @type VpcComparisonSymbol: String
        # @param IpComparisonSymbol: In: 指定的ip可以下载； NotIn: 指定的ip不可以下载
        # @type IpComparisonSymbol: String
        # @param LimitVpcs: 限制下载的vpc设置
        # @type LimitVpcs: Array
        # @param LimitIps: 限制下载的ip设置
        # @type LimitIps: Array

        attr_accessor :LimitType, :VpcComparisonSymbol, :IpComparisonSymbol, :LimitVpcs, :LimitIps

        def initialize(limittype=nil, vpccomparisonsymbol=nil, ipcomparisonsymbol=nil, limitvpcs=nil, limitips=nil)
          @LimitType = limittype
          @VpcComparisonSymbol = vpccomparisonsymbol
          @IpComparisonSymbol = ipcomparisonsymbol
          @LimitVpcs = limitvpcs
          @LimitIps = limitips
        end

        def deserialize(params)
          @LimitType = params['LimitType']
          @VpcComparisonSymbol = params['VpcComparisonSymbol']
          @IpComparisonSymbol = params['IpComparisonSymbol']
          unless params['LimitVpcs'].nil?
            @LimitVpcs = []
            params['LimitVpcs'].each do |i|
              backuplimitvpcitem_tmp = BackupLimitVpcItem.new
              backuplimitvpcitem_tmp.deserialize(i)
              @LimitVpcs << backuplimitvpcitem_tmp
            end
          end
          @LimitIps = params['LimitIps']
        end
      end

      # ModifyBackupDownloadUserRestriction返回参数结构体
      class ModifyBackupDownloadUserRestrictionResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBackupName请求参数结构体
      class ModifyBackupNameRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param BackupId: 备份文件ID
        # @type BackupId: Integer
        # @param BackupName: 备注名，长度不能超过60个字符
        # @type BackupName: String

        attr_accessor :ClusterId, :BackupId, :BackupName

        def initialize(clusterid=nil, backupid=nil, backupname=nil)
          @ClusterId = clusterid
          @BackupId = backupid
          @BackupName = backupname
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @BackupId = params['BackupId']
          @BackupName = params['BackupName']
        end
      end

      # ModifyBackupName返回参数结构体
      class ModifyBackupNameResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBinlogConfig请求参数结构体
      class ModifyBinlogConfigRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param BinlogConfig: Binlog配置信息
        # @type BinlogConfig: :class:`Tencentcloud::Cynosdb.v20190107.models.BinlogConfigInfo`

        attr_accessor :ClusterId, :BinlogConfig

        def initialize(clusterid=nil, binlogconfig=nil)
          @ClusterId = clusterid
          @BinlogConfig = binlogconfig
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['BinlogConfig'].nil?
            @BinlogConfig = BinlogConfigInfo.new
            @BinlogConfig.deserialize(params['BinlogConfig'])
          end
        end
      end

      # ModifyBinlogConfig返回参数结构体
      class ModifyBinlogConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBinlogSaveDays请求参数结构体
      class ModifyBinlogSaveDaysRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param BinlogSaveDays: <p>Binlog保留天数</p>
        # @type BinlogSaveDays: Integer
        # @param BinlogCrossRegionSaveDays: <p>跨地域备份保留时间</p><p>单位：天</p>
        # @type BinlogCrossRegionSaveDays: Integer

        attr_accessor :ClusterId, :BinlogSaveDays, :BinlogCrossRegionSaveDays

        def initialize(clusterid=nil, binlogsavedays=nil, binlogcrossregionsavedays=nil)
          @ClusterId = clusterid
          @BinlogSaveDays = binlogsavedays
          @BinlogCrossRegionSaveDays = binlogcrossregionsavedays
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @BinlogSaveDays = params['BinlogSaveDays']
          @BinlogCrossRegionSaveDays = params['BinlogCrossRegionSaveDays']
        end
      end

      # ModifyBinlogSaveDays返回参数结构体
      class ModifyBinlogSaveDaysResponse < TencentCloud::Common::AbstractModel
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

      # ModifyClusterBinlogRedoLogAutoCopyVault请求参数结构体
      class ModifyClusterBinlogRedoLogAutoCopyVaultRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param AutoCopyVaults: 自动拷贝保险箱配置列表
        # @type AutoCopyVaults: Array

        attr_accessor :ClusterId, :AutoCopyVaults

        def initialize(clusterid=nil, autocopyvaults=nil)
          @ClusterId = clusterid
          @AutoCopyVaults = autocopyvaults
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['AutoCopyVaults'].nil?
            @AutoCopyVaults = []
            params['AutoCopyVaults'].each do |i|
              createbackupvaultitem_tmp = CreateBackupVaultItem.new
              createbackupvaultitem_tmp.deserialize(i)
              @AutoCopyVaults << createbackupvaultitem_tmp
            end
          end
        end
      end

      # ModifyClusterBinlogRedoLogAutoCopyVault返回参数结构体
      class ModifyClusterBinlogRedoLogAutoCopyVaultResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: Integer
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

      # ModifyClusterDatabase请求参数结构体
      class ModifyClusterDatabaseRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param DbName: 数据库名
        # @type DbName: String
        # @param NewUserHostPrivileges: 新授权用户主机权限
        # @type NewUserHostPrivileges: Array
        # @param Description: 备注
        # @type Description: String
        # @param OldUserHostPrivileges: 历史授权用户主机权限
        # @type OldUserHostPrivileges: Array

        attr_accessor :ClusterId, :DbName, :NewUserHostPrivileges, :Description, :OldUserHostPrivileges

        def initialize(clusterid=nil, dbname=nil, newuserhostprivileges=nil, description=nil, olduserhostprivileges=nil)
          @ClusterId = clusterid
          @DbName = dbname
          @NewUserHostPrivileges = newuserhostprivileges
          @Description = description
          @OldUserHostPrivileges = olduserhostprivileges
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @DbName = params['DbName']
          unless params['NewUserHostPrivileges'].nil?
            @NewUserHostPrivileges = []
            params['NewUserHostPrivileges'].each do |i|
              userhostprivilege_tmp = UserHostPrivilege.new
              userhostprivilege_tmp.deserialize(i)
              @NewUserHostPrivileges << userhostprivilege_tmp
            end
          end
          @Description = params['Description']
          unless params['OldUserHostPrivileges'].nil?
            @OldUserHostPrivileges = []
            params['OldUserHostPrivileges'].each do |i|
              userhostprivilege_tmp = UserHostPrivilege.new
              userhostprivilege_tmp.deserialize(i)
              @OldUserHostPrivileges << userhostprivilege_tmp
            end
          end
        end
      end

      # ModifyClusterDatabase返回参数结构体
      class ModifyClusterDatabaseResponse < TencentCloud::Common::AbstractModel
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

      # ModifyClusterGlobalEncryption请求参数结构体
      class ModifyClusterGlobalEncryptionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param IsOpenGlobalEncryption: 开启或关闭全局加密
        # @type IsOpenGlobalEncryption: Boolean

        attr_accessor :ClusterId, :IsOpenGlobalEncryption

        def initialize(clusterid=nil, isopenglobalencryption=nil)
          @ClusterId = clusterid
          @IsOpenGlobalEncryption = isopenglobalencryption
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @IsOpenGlobalEncryption = params['IsOpenGlobalEncryption']
        end
      end

      # ModifyClusterGlobalEncryption返回参数结构体
      class ModifyClusterGlobalEncryptionResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步任务id
        # @type TaskId: Integer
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

      # ModifyClusterLevel请求参数结构体
      class ModifyClusterLevelRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ClusterLevel: <p>集群级别</p>
        # @type ClusterLevel: String

        attr_accessor :ClusterId, :ClusterLevel

        def initialize(clusterid=nil, clusterlevel=nil)
          @ClusterId = clusterid
          @ClusterLevel = clusterlevel
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterLevel = params['ClusterLevel']
        end
      end

      # ModifyClusterLevel返回参数结构体
      class ModifyClusterLevelResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: Integer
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

      # ModifyClusterName请求参数结构体
      class ModifyClusterNameRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ClusterName: 集群名
        # @type ClusterName: String

        attr_accessor :ClusterId, :ClusterName

        def initialize(clusterid=nil, clustername=nil)
          @ClusterId = clusterid
          @ClusterName = clustername
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
        end
      end

      # ModifyClusterName返回参数结构体
      class ModifyClusterNameResponse < TencentCloud::Common::AbstractModel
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

      # ModifyClusterParam请求参数结构体
      class ModifyClusterParamRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ParamList: <p>要修改的参数列表。每一个元素是ParamName、CurrentValue和OldValue的组合。ParamName是参数名称，CurrentValue是当前值，OldValue是之前值且不做校验</p>
        # @type ParamList: Array
        # @param IsInMaintainPeriod: <p>维护期间执行-yes,立即执行-no</p>
        # @type IsInMaintainPeriod: String

        attr_accessor :ClusterId, :ParamList, :IsInMaintainPeriod

        def initialize(clusterid=nil, paramlist=nil, isinmaintainperiod=nil)
          @ClusterId = clusterid
          @ParamList = paramlist
          @IsInMaintainPeriod = isinmaintainperiod
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              paramitem_tmp = ParamItem.new
              paramitem_tmp.deserialize(i)
              @ParamList << paramitem_tmp
            end
          end
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
        end
      end

      # ModifyClusterParam返回参数结构体
      class ModifyClusterParamResponse < TencentCloud::Common::AbstractModel
        # @param AsyncRequestId: <p>异步请求Id，用于查询结果</p>
        # @type AsyncRequestId: String
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AsyncRequestId, :TaskId, :RequestId

        def initialize(asyncrequestid=nil, taskid=nil, requestid=nil)
          @AsyncRequestId = asyncrequestid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @AsyncRequestId = params['AsyncRequestId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyClusterPasswordComplexity请求参数结构体
      class ModifyClusterPasswordComplexityRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param ValidatePasswordLength: 密码长度
        # @type ValidatePasswordLength: Integer
        # @param ValidatePasswordMixedCaseCount: 大小写字符个数
        # @type ValidatePasswordMixedCaseCount: Integer
        # @param ValidatePasswordSpecialCharCount: 特殊字符个数
        # @type ValidatePasswordSpecialCharCount: Integer
        # @param ValidatePasswordNumberCount: 数字个数
        # @type ValidatePasswordNumberCount: Integer
        # @param ValidatePasswordPolicy: 密码强度（"MEDIUM", "STRONG"）
        # @type ValidatePasswordPolicy: String
        # @param ValidatePasswordDictionary: 数据字典
        # @type ValidatePasswordDictionary: Array

        attr_accessor :ClusterId, :ValidatePasswordLength, :ValidatePasswordMixedCaseCount, :ValidatePasswordSpecialCharCount, :ValidatePasswordNumberCount, :ValidatePasswordPolicy, :ValidatePasswordDictionary

        def initialize(clusterid=nil, validatepasswordlength=nil, validatepasswordmixedcasecount=nil, validatepasswordspecialcharcount=nil, validatepasswordnumbercount=nil, validatepasswordpolicy=nil, validatepassworddictionary=nil)
          @ClusterId = clusterid
          @ValidatePasswordLength = validatepasswordlength
          @ValidatePasswordMixedCaseCount = validatepasswordmixedcasecount
          @ValidatePasswordSpecialCharCount = validatepasswordspecialcharcount
          @ValidatePasswordNumberCount = validatepasswordnumbercount
          @ValidatePasswordPolicy = validatepasswordpolicy
          @ValidatePasswordDictionary = validatepassworddictionary
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ValidatePasswordLength = params['ValidatePasswordLength']
          @ValidatePasswordMixedCaseCount = params['ValidatePasswordMixedCaseCount']
          @ValidatePasswordSpecialCharCount = params['ValidatePasswordSpecialCharCount']
          @ValidatePasswordNumberCount = params['ValidatePasswordNumberCount']
          @ValidatePasswordPolicy = params['ValidatePasswordPolicy']
          @ValidatePasswordDictionary = params['ValidatePasswordDictionary']
        end
      end

      # ModifyClusterPasswordComplexity返回参数结构体
      class ModifyClusterPasswordComplexityResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyClusterPeriodScalePolicy请求参数结构体
      class ModifyClusterPeriodScalePolicyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param PolicyId: <p>策略ID</p>
        # @type PolicyId: String
        # @param ScaleStartTime: <p>当天开始弹性时间。格式是小时:分钟</p>
        # @type ScaleStartTime: String
        # @param ScaleEndTime: <p>当天结束弹性时间。格式是小时:分钟</p>
        # @type ScaleEndTime: String
        # @param PolicyStartTime: <p>策略生效的起始日期时间</p>
        # @type PolicyStartTime: String
        # @param PolicyEndTime: <p>策略生效的截止日期时间</p>
        # @type PolicyEndTime: String
        # @param PeriodType: <p>周期类型。day-天，week-周，month-月。</p>
        # @type PeriodType: String
        # @param PeriodConfig: <p>周期内的时间列表。针对PeriodType=week， 表示星期几，比如[1,3]表示星期一、星期三。同理，对于PeriodType=month，[1,3,10]表示每月的1、3、10号。PeriodType=day则该字段无效。</p>
        # @type PeriodConfig: Array
        # @param MinCpu: <p>弹性规格下限</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>弹性规格上限</p>
        # @type MaxCpu: Float

        attr_accessor :ClusterId, :PolicyId, :ScaleStartTime, :ScaleEndTime, :PolicyStartTime, :PolicyEndTime, :PeriodType, :PeriodConfig, :MinCpu, :MaxCpu

        def initialize(clusterid=nil, policyid=nil, scalestarttime=nil, scaleendtime=nil, policystarttime=nil, policyendtime=nil, periodtype=nil, periodconfig=nil, mincpu=nil, maxcpu=nil)
          @ClusterId = clusterid
          @PolicyId = policyid
          @ScaleStartTime = scalestarttime
          @ScaleEndTime = scaleendtime
          @PolicyStartTime = policystarttime
          @PolicyEndTime = policyendtime
          @PeriodType = periodtype
          @PeriodConfig = periodconfig
          @MinCpu = mincpu
          @MaxCpu = maxcpu
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @PolicyId = params['PolicyId']
          @ScaleStartTime = params['ScaleStartTime']
          @ScaleEndTime = params['ScaleEndTime']
          @PolicyStartTime = params['PolicyStartTime']
          @PolicyEndTime = params['PolicyEndTime']
          @PeriodType = params['PeriodType']
          @PeriodConfig = params['PeriodConfig']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
        end
      end

      # ModifyClusterPeriodScalePolicy返回参数结构体
      class ModifyClusterPeriodScalePolicyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyClusterReadOnly请求参数结构体
      class ModifyClusterReadOnlyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIds: 集群ID列表
        # @type ClusterIds: Array
        # @param ReadOnlyOperation: 集群只读开关，可选值：ON，OFF
        # @type ReadOnlyOperation: String
        # @param IsInMaintainPeriod: yes：在运维时间窗内修改，no：立即执行（默认值）
        # @type IsInMaintainPeriod: String

        attr_accessor :ClusterIds, :ReadOnlyOperation, :IsInMaintainPeriod

        def initialize(clusterids=nil, readonlyoperation=nil, isinmaintainperiod=nil)
          @ClusterIds = clusterids
          @ReadOnlyOperation = readonlyoperation
          @IsInMaintainPeriod = isinmaintainperiod
        end

        def deserialize(params)
          @ClusterIds = params['ClusterIds']
          @ReadOnlyOperation = params['ReadOnlyOperation']
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
        end
      end

      # ModifyClusterReadOnly返回参数结构体
      class ModifyClusterReadOnlyResponse < TencentCloud::Common::AbstractModel
        # @param ClusterTaskIds: 集群任务ID列表
        # @type ClusterTaskIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterTaskIds, :RequestId

        def initialize(clustertaskids=nil, requestid=nil)
          @ClusterTaskIds = clustertaskids
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClusterTaskIds'].nil?
            @ClusterTaskIds = []
            params['ClusterTaskIds'].each do |i|
              clustertaskid_tmp = ClusterTaskId.new
              clustertaskid_tmp.deserialize(i)
              @ClusterTaskIds << clustertaskid_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyClusterSlaveZone请求参数结构体
      class ModifyClusterSlaveZoneRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群Id</p>
        # @type ClusterId: String
        # @param OldSlaveZone: <p>旧备可用区</p>
        # @type OldSlaveZone: String
        # @param NewSlaveZone: <p>新备可用区</p>
        # @type NewSlaveZone: String
        # @param BinlogSyncWay: <p>binlog同步方式。默认值：async。可选值：sync、semisync、async</p>
        # @type BinlogSyncWay: String
        # @param SemiSyncTimeout: <p>半同步超时时间，单位ms。为保证业务稳定性，半同步复制存在退化逻辑，当主可用区集群在等待备可用区集群确认事务时若超过该超时时间，复制方式将降为异步复制。最低设置为1000ms，最高支持4294967295ms，默认10000ms。</p>
        # @type SemiSyncTimeout: Integer

        attr_accessor :ClusterId, :OldSlaveZone, :NewSlaveZone, :BinlogSyncWay, :SemiSyncTimeout

        def initialize(clusterid=nil, oldslavezone=nil, newslavezone=nil, binlogsyncway=nil, semisynctimeout=nil)
          @ClusterId = clusterid
          @OldSlaveZone = oldslavezone
          @NewSlaveZone = newslavezone
          @BinlogSyncWay = binlogsyncway
          @SemiSyncTimeout = semisynctimeout
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @OldSlaveZone = params['OldSlaveZone']
          @NewSlaveZone = params['NewSlaveZone']
          @BinlogSyncWay = params['BinlogSyncWay']
          @SemiSyncTimeout = params['SemiSyncTimeout']
        end
      end

      # ModifyClusterSlaveZone返回参数结构体
      class ModifyClusterSlaveZoneResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步FlowId</p>
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyClusterStorage请求参数结构体
      class ModifyClusterStorageRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param NewStorageLimit: 集群新存储大小（单位G）
        # @type NewStorageLimit: Integer
        # @param OldStorageLimit: 集群原存储大小（单位G）
        # @type OldStorageLimit: Integer
        # @param DealMode: 交易模式 0-下单并支付 1-下单
        # @type DealMode: Integer

        attr_accessor :ClusterId, :NewStorageLimit, :OldStorageLimit, :DealMode

        def initialize(clusterid=nil, newstoragelimit=nil, oldstoragelimit=nil, dealmode=nil)
          @ClusterId = clusterid
          @NewStorageLimit = newstoragelimit
          @OldStorageLimit = oldstoragelimit
          @DealMode = dealmode
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @NewStorageLimit = params['NewStorageLimit']
          @OldStorageLimit = params['OldStorageLimit']
          @DealMode = params['DealMode']
        end
      end

      # ModifyClusterStorage返回参数结构体
      class ModifyClusterStorageResponse < TencentCloud::Common::AbstractModel
        # @param TranId: 冻结流水ID
        # @type TranId: String
        # @param BigDealIds: 大订单号
        # @type BigDealIds: Array
        # @param DealNames: 订单号
        # @type DealNames: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TranId, :BigDealIds, :DealNames, :RequestId

        def initialize(tranid=nil, bigdealids=nil, dealnames=nil, requestid=nil)
          @TranId = tranid
          @BigDealIds = bigdealids
          @DealNames = dealnames
          @RequestId = requestid
        end

        def deserialize(params)
          @TranId = params['TranId']
          @BigDealIds = params['BigDealIds']
          @DealNames = params['DealNames']
          @RequestId = params['RequestId']
        end
      end

      # ModifyDBInstanceSecurityGroups请求参数结构体
      class ModifyDBInstanceSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>网络组id(cynosdbmysql-grp-前缀开头)或集群id（例如 cynosdbmysql-xxxxxxxx前缀）,当通过实例IP地址三元组（UniqVpcId、Vip、Vport）配置安全组时，该字段必须设置为集群ID（例如 cynosdbmysql-xxxxxxxx前缀）。</p>
        # @type InstanceId: String
        # @param SecurityGroupIds: <p>要修改的安全组ID列表，一个或者多个安全组ID组成的数组。<br>注意：该入参会全量替换存量已有集合，非增量更新。修改需传入预期的全量集合。</p>
        # @type SecurityGroupIds: Array
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param UniqVpcId: <p>实例所属VPC网络ID,（UniqVpcId、Vip 和 Vport 三个参数需同时指定，用于唯一标识网络实例）</p>
        # @type UniqVpcId: String
        # @param Vip: <p>实例IP地址,实例IP地址三元组UniqVpcId、Vip 和 Vport) 三个参数需同时指定，用于唯一标识网络实实例</p>
        # @type Vip: String
        # @param Vport: <p>实例端口,实例IP地址三元组UniqVpcId、Vip 和 Vport) 三个参数需同时指定，用于唯一标识网络实实例</p>
        # @type Vport: Integer

        attr_accessor :InstanceId, :SecurityGroupIds, :Zone, :UniqVpcId, :Vip, :Vport

        def initialize(instanceid=nil, securitygroupids=nil, zone=nil, uniqvpcid=nil, vip=nil, vport=nil)
          @InstanceId = instanceid
          @SecurityGroupIds = securitygroupids
          @Zone = zone
          @UniqVpcId = uniqvpcid
          @Vip = vip
          @Vport = vport
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SecurityGroupIds = params['SecurityGroupIds']
          @Zone = params['Zone']
          @UniqVpcId = params['UniqVpcId']
          @Vip = params['Vip']
          @Vport = params['Vport']
        end
      end

      # ModifyDBInstanceSecurityGroups返回参数结构体
      class ModifyDBInstanceSecurityGroupsResponse < TencentCloud::Common::AbstractModel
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

      # 修改数据库内核版本任务信息
      class ModifyDbVersionData < TencentCloud::Common::AbstractModel
        # @param OldVersion: <p>修改前版本</p>
        # @type OldVersion: String
        # @param NewVersion: <p>修改后版本</p>
        # @type NewVersion: String
        # @param UpgradeType: <p>升级方式</p>
        # @type UpgradeType: String

        attr_accessor :OldVersion, :NewVersion, :UpgradeType

        def initialize(oldversion=nil, newversion=nil, upgradetype=nil)
          @OldVersion = oldversion
          @NewVersion = newversion
          @UpgradeType = upgradetype
        end

        def deserialize(params)
          @OldVersion = params['OldVersion']
          @NewVersion = params['NewVersion']
          @UpgradeType = params['UpgradeType']
        end
      end

      # 实例变配任务信息
      class ModifyInstanceData < TencentCloud::Common::AbstractModel
        # @param Cpu: 变配后CPU
        # @type Cpu: Integer
        # @param Memory: 变配后内存
        # @type Memory: Integer
        # @param StorageLimit: 变配后存储上限
        # @type StorageLimit: Integer
        # @param OldCpu: 变配前CPU
        # @type OldCpu: Integer
        # @param OldMemory: 变配前内存
        # @type OldMemory: Integer
        # @param OldStorageLimit: 变配前存储上限
        # @type OldStorageLimit: Integer
        # @param OldDeviceType: 变配前实例机器类型
        # 1. common，通用型。
        # 2. exclusive，独享型。
        # @type OldDeviceType: String
        # @param DeviceType: 变配后实例机器类型
        # 1. common，通用型。
        # 2. exclusive，独享型。
        # @type DeviceType: String
        # @param UpgradeType: 升级方式。升级完成后切换或维护时间内切换
        # @type UpgradeType: String
        # @param LibraNodeCount: libra节点数量
        # @type LibraNodeCount: Integer
        # @param OldLibraNodeCount: 原libra节点数量
        # @type OldLibraNodeCount: Integer

        attr_accessor :Cpu, :Memory, :StorageLimit, :OldCpu, :OldMemory, :OldStorageLimit, :OldDeviceType, :DeviceType, :UpgradeType, :LibraNodeCount, :OldLibraNodeCount

        def initialize(cpu=nil, memory=nil, storagelimit=nil, oldcpu=nil, oldmemory=nil, oldstoragelimit=nil, olddevicetype=nil, devicetype=nil, upgradetype=nil, libranodecount=nil, oldlibranodecount=nil)
          @Cpu = cpu
          @Memory = memory
          @StorageLimit = storagelimit
          @OldCpu = oldcpu
          @OldMemory = oldmemory
          @OldStorageLimit = oldstoragelimit
          @OldDeviceType = olddevicetype
          @DeviceType = devicetype
          @UpgradeType = upgradetype
          @LibraNodeCount = libranodecount
          @OldLibraNodeCount = oldlibranodecount
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @StorageLimit = params['StorageLimit']
          @OldCpu = params['OldCpu']
          @OldMemory = params['OldMemory']
          @OldStorageLimit = params['OldStorageLimit']
          @OldDeviceType = params['OldDeviceType']
          @DeviceType = params['DeviceType']
          @UpgradeType = params['UpgradeType']
          @LibraNodeCount = params['LibraNodeCount']
          @OldLibraNodeCount = params['OldLibraNodeCount']
        end
      end

      # ModifyInstanceName请求参数结构体
      class ModifyInstanceNameRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String

        attr_accessor :InstanceId, :InstanceName

        def initialize(instanceid=nil, instancename=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
        end
      end

      # ModifyInstanceName返回参数结构体
      class ModifyInstanceNameResponse < TencentCloud::Common::AbstractModel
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

      # ModifyInstanceParam请求参数结构体
      class ModifyInstanceParamRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceIds: <p>实例ID</p>
        # @type InstanceIds: Array
        # @param ClusterParamList: <p>集群参数列表，例如 [{           &quot;CurrentValue&quot;:&quot;2&quot;,        &quot;ParamName&quot;:&quot;auto_increment_increment&quot;}]</p>
        # @type ClusterParamList: Array
        # @param InstanceParamList: <p>实例参数列表，例如[{           &quot;CurrentValue&quot;:&quot;2&quot;,        &quot;ParamName&quot;:&quot;innodb_stats_transient_sample_pages&quot;}]</p>
        # @type InstanceParamList: Array
        # @param IsInMaintainPeriod: <p>yes：在运维时间窗内修改，no：立即执行（默认值）</p>
        # @type IsInMaintainPeriod: String

        attr_accessor :ClusterId, :InstanceIds, :ClusterParamList, :InstanceParamList, :IsInMaintainPeriod

        def initialize(clusterid=nil, instanceids=nil, clusterparamlist=nil, instanceparamlist=nil, isinmaintainperiod=nil)
          @ClusterId = clusterid
          @InstanceIds = instanceids
          @ClusterParamList = clusterparamlist
          @InstanceParamList = instanceparamlist
          @IsInMaintainPeriod = isinmaintainperiod
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIds = params['InstanceIds']
          unless params['ClusterParamList'].nil?
            @ClusterParamList = []
            params['ClusterParamList'].each do |i|
              modifyparamitem_tmp = ModifyParamItem.new
              modifyparamitem_tmp.deserialize(i)
              @ClusterParamList << modifyparamitem_tmp
            end
          end
          unless params['InstanceParamList'].nil?
            @InstanceParamList = []
            params['InstanceParamList'].each do |i|
              modifyparamitem_tmp = ModifyParamItem.new
              modifyparamitem_tmp.deserialize(i)
              @InstanceParamList << modifyparamitem_tmp
            end
          end
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
        end
      end

      # ModifyInstanceParam返回参数结构体
      class ModifyInstanceParamResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: Integer
        # @param FlowId: <p>异步任务流ID</p>
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :FlowId, :RequestId

        def initialize(taskid=nil, flowid=nil, requestid=nil)
          @TaskId = taskid
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstanceUpgradeLimitDays请求参数结构体
      class ModifyInstanceUpgradeLimitDaysRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param UpgradeLimitDays: 升级限制时间
        # @type UpgradeLimitDays: Integer

        attr_accessor :ClusterId, :InstanceId, :UpgradeLimitDays

        def initialize(clusterid=nil, instanceid=nil, upgradelimitdays=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
          @UpgradeLimitDays = upgradelimitdays
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          @UpgradeLimitDays = params['UpgradeLimitDays']
        end
      end

      # ModifyInstanceUpgradeLimitDays返回参数结构体
      class ModifyInstanceUpgradeLimitDaysResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLibraDBClusterAccountDescription请求参数结构体
      class ModifyLibraDBClusterAccountDescriptionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群id
        # @type ClusterId: String
        # @param AccountName: 账号名
        # @type AccountName: String
        # @param Description: 描述
        # @type Description: String
        # @param Host: 主机名
        # @type Host: String

        attr_accessor :ClusterId, :AccountName, :Description, :Host

        def initialize(clusterid=nil, accountname=nil, description=nil, host=nil)
          @ClusterId = clusterid
          @AccountName = accountname
          @Description = description
          @Host = host
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @AccountName = params['AccountName']
          @Description = params['Description']
          @Host = params['Host']
        end
      end

      # ModifyLibraDBClusterAccountDescription返回参数结构体
      class ModifyLibraDBClusterAccountDescriptionResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLibraDBClusterAccountHost请求参数结构体
      class ModifyLibraDBClusterAccountHostRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群id
        # @type ClusterId: String
        # @param Account: 账号信息
        # @type Account: :class:`Tencentcloud::Cynosdb.v20190107.models.InputAccount`
        # @param NewHost: 主机名
        # @type NewHost: String

        attr_accessor :ClusterId, :Account, :NewHost

        def initialize(clusterid=nil, account=nil, newhost=nil)
          @ClusterId = clusterid
          @Account = account
          @NewHost = newhost
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Account'].nil?
            @Account = InputAccount.new
            @Account.deserialize(params['Account'])
          end
          @NewHost = params['NewHost']
        end
      end

      # ModifyLibraDBClusterAccountHost返回参数结构体
      class ModifyLibraDBClusterAccountHostResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLibraDBClusterAccountPrivilege请求参数结构体
      class ModifyLibraDBClusterAccountPrivilegeRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Account: 账号
        # @type Account: :class:`Tencentcloud::Cynosdb.v20190107.models.InputAccount`
        # @param GlobalPrivileges: 全局权限
        # @type GlobalPrivileges: Array
        # @param DatabasePrivileges: 数据库权限
        # @type DatabasePrivileges: Array
        # @param TablePrivileges: 表权限
        # @type TablePrivileges: Array

        attr_accessor :ClusterId, :Account, :GlobalPrivileges, :DatabasePrivileges, :TablePrivileges

        def initialize(clusterid=nil, account=nil, globalprivileges=nil, databaseprivileges=nil, tableprivileges=nil)
          @ClusterId = clusterid
          @Account = account
          @GlobalPrivileges = globalprivileges
          @DatabasePrivileges = databaseprivileges
          @TablePrivileges = tableprivileges
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Account'].nil?
            @Account = InputAccount.new
            @Account.deserialize(params['Account'])
          end
          @GlobalPrivileges = params['GlobalPrivileges']
          unless params['DatabasePrivileges'].nil?
            @DatabasePrivileges = []
            params['DatabasePrivileges'].each do |i|
              databaseprivileges_tmp = DatabasePrivileges.new
              databaseprivileges_tmp.deserialize(i)
              @DatabasePrivileges << databaseprivileges_tmp
            end
          end
          unless params['TablePrivileges'].nil?
            @TablePrivileges = []
            params['TablePrivileges'].each do |i|
              tableprivileges_tmp = TablePrivileges.new
              tableprivileges_tmp.deserialize(i)
              @TablePrivileges << tableprivileges_tmp
            end
          end
        end
      end

      # ModifyLibraDBClusterAccountPrivilege返回参数结构体
      class ModifyLibraDBClusterAccountPrivilegeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLibraDBClusterDataSource请求参数结构体
      class ModifyLibraDBClusterDataSourceRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群ID
        # @type ClusterId: String
        # @param InstanceId: 只读分析引擎实例ID
        # @type InstanceId: String
        # @param SrcInfo: 源端信息
        # @type SrcInfo: Array

        attr_accessor :ClusterId, :InstanceId, :SrcInfo

        def initialize(clusterid=nil, instanceid=nil, srcinfo=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
          @SrcInfo = srcinfo
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          unless params['SrcInfo'].nil?
            @SrcInfo = []
            params['SrcInfo'].each do |i|
              libradbclustersrcinfo_tmp = LibraDBClusterSrcInfo.new
              libradbclustersrcinfo_tmp.deserialize(i)
              @SrcInfo << libradbclustersrcinfo_tmp
            end
          end
        end
      end

      # ModifyLibraDBClusterDataSource返回参数结构体
      class ModifyLibraDBClusterDataSourceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步任务ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyLibraDBClusterName请求参数结构体
      class ModifyLibraDBClusterNameRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群 ID
        # @type ClusterId: String
        # @param ClusterName: 集群名称
        # @type ClusterName: String

        attr_accessor :ClusterId, :ClusterName

        def initialize(clusterid=nil, clustername=nil)
          @ClusterId = clusterid
          @ClusterName = clustername
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
        end
      end

      # ModifyLibraDBClusterName返回参数结构体
      class ModifyLibraDBClusterNameResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLibraDBClusterProject请求参数结构体
      class ModifyLibraDBClusterProjectRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIdSet: 分析集群 ID 列表
        # @type ClusterIdSet: Array
        # @param ProjectId: 项目 ID
        # @type ProjectId: Integer

        attr_accessor :ClusterIdSet, :ProjectId

        def initialize(clusteridset=nil, projectid=nil)
          @ClusterIdSet = clusteridset
          @ProjectId = projectid
        end

        def deserialize(params)
          @ClusterIdSet = params['ClusterIdSet']
          @ProjectId = params['ProjectId']
        end
      end

      # ModifyLibraDBClusterProject返回参数结构体
      class ModifyLibraDBClusterProjectResponse < TencentCloud::Common::AbstractModel
        # @param AffectedClusterIdSet: 集群列表
        # @type AffectedClusterIdSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AffectedClusterIdSet, :RequestId

        def initialize(affectedclusteridset=nil, requestid=nil)
          @AffectedClusterIdSet = affectedclusteridset
          @RequestId = requestid
        end

        def deserialize(params)
          @AffectedClusterIdSet = params['AffectedClusterIdSet']
          @RequestId = params['RequestId']
        end
      end

      # ModifyLibraDBClusterReplicationObject请求参数结构体
      class ModifyLibraDBClusterReplicationObjectRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群ID
        # @type ClusterId: String
        # @param InstanceId: 只读分析引擎实例 ID
        # @type InstanceId: String
        # @param ForceDefaultMapRule: 映射模式
        # @type ForceDefaultMapRule: String
        # @param Objects: 同步对象
        # @type Objects: Array
        # @param AutoMapRules: 自动映射规则
        # @type AutoMapRules: Array
        # @param RefreshMapping: 是否按照最新映射规则刷新存量映射关系
        # @type RefreshMapping: Boolean

        attr_accessor :ClusterId, :InstanceId, :ForceDefaultMapRule, :Objects, :AutoMapRules, :RefreshMapping

        def initialize(clusterid=nil, instanceid=nil, forcedefaultmaprule=nil, objects=nil, automaprules=nil, refreshmapping=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
          @ForceDefaultMapRule = forcedefaultmaprule
          @Objects = objects
          @AutoMapRules = automaprules
          @RefreshMapping = refreshmapping
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          @ForceDefaultMapRule = params['ForceDefaultMapRule']
          unless params['Objects'].nil?
            @Objects = []
            params['Objects'].each do |i|
              replicationobject_tmp = ReplicationObject.new
              replicationobject_tmp.deserialize(i)
              @Objects << replicationobject_tmp
            end
          end
          unless params['AutoMapRules'].nil?
            @AutoMapRules = []
            params['AutoMapRules'].each do |i|
              automaprule_tmp = AutoMapRule.new
              automaprule_tmp.deserialize(i)
              @AutoMapRules << automaprule_tmp
            end
          end
          @RefreshMapping = params['RefreshMapping']
        end
      end

      # ModifyLibraDBClusterReplicationObject返回参数结构体
      class ModifyLibraDBClusterReplicationObjectResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步任务ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyLibraDBForwardConfig请求参数结构体
      class ModifyLibraDBForwardConfigRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 只读分析引擎实例Id
        # @type InstanceId: String
        # @param ForwardMode: 转发模式
        # @type ForwardMode: String
        # @param ForwardList: 转发实例列表
        # @type ForwardList: Array

        attr_accessor :InstanceId, :ForwardMode, :ForwardList

        def initialize(instanceid=nil, forwardmode=nil, forwardlist=nil)
          @InstanceId = instanceid
          @ForwardMode = forwardmode
          @ForwardList = forwardlist
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ForwardMode = params['ForwardMode']
          unless params['ForwardList'].nil?
            @ForwardList = []
            params['ForwardList'].each do |i|
              forwardinstanceinfo_tmp = ForwardInstanceInfo.new
              forwardinstanceinfo_tmp.deserialize(i)
              @ForwardList << forwardinstanceinfo_tmp
            end
          end
        end
      end

      # ModifyLibraDBForwardConfig返回参数结构体
      class ModifyLibraDBForwardConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyMaintainPeriodConfig请求参数结构体
      class ModifyMaintainPeriodConfigRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param MaintainStartTime: 维护开始时间，单位为秒，如3:00为10800
        # @type MaintainStartTime: Integer
        # @param MaintainDuration: 维护持续时间，单位为秒，如1小时为3600
        # @type MaintainDuration: Integer
        # @param MaintainWeekDays: 每周维护日期，日期取值范围[Mon, Tue, Wed, Thu, Fri, Sat, Sun]
        # @type MaintainWeekDays: Array

        attr_accessor :InstanceId, :MaintainStartTime, :MaintainDuration, :MaintainWeekDays

        def initialize(instanceid=nil, maintainstarttime=nil, maintainduration=nil, maintainweekdays=nil)
          @InstanceId = instanceid
          @MaintainStartTime = maintainstarttime
          @MaintainDuration = maintainduration
          @MaintainWeekDays = maintainweekdays
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @MaintainStartTime = params['MaintainStartTime']
          @MaintainDuration = params['MaintainDuration']
          @MaintainWeekDays = params['MaintainWeekDays']
        end
      end

      # ModifyMaintainPeriodConfig返回参数结构体
      class ModifyMaintainPeriodConfigResponse < TencentCloud::Common::AbstractModel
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

      # 修改的实例参数信息
      class ModifyParamItem < TencentCloud::Common::AbstractModel
        # @param ParamName: 参数名
        # @type ParamName: String
        # @param CurrentValue: 参数当前值
        # @type CurrentValue: String
        # @param OldValue: 参数旧值（只在出参时有用）
        # @type OldValue: String
        # @param Component: libra组件类型
        # @type Component: String

        attr_accessor :ParamName, :CurrentValue, :OldValue, :Component

        def initialize(paramname=nil, currentvalue=nil, oldvalue=nil, component=nil)
          @ParamName = paramname
          @CurrentValue = currentvalue
          @OldValue = oldvalue
          @Component = component
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @CurrentValue = params['CurrentValue']
          @OldValue = params['OldValue']
          @Component = params['Component']
        end
      end

      # ModifyParamTemplate请求参数结构体
      class ModifyParamTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID
        # @type TemplateId: Integer
        # @param TemplateName: 模板名
        # @type TemplateName: String
        # @param TemplateDescription: 模板描述
        # @type TemplateDescription: String
        # @param ParamList: 参数列表
        # @type ParamList: Array

        attr_accessor :TemplateId, :TemplateName, :TemplateDescription, :ParamList

        def initialize(templateid=nil, templatename=nil, templatedescription=nil, paramlist=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @TemplateDescription = templatedescription
          @ParamList = paramlist
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @TemplateDescription = params['TemplateDescription']
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              modifyparamitem_tmp = ModifyParamItem.new
              modifyparamitem_tmp.deserialize(i)
              @ParamList << modifyparamitem_tmp
            end
          end
        end
      end

      # ModifyParamTemplate返回参数结构体
      class ModifyParamTemplateResponse < TencentCloud::Common::AbstractModel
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

      # 修改参数信息
      class ModifyParamsData < TencentCloud::Common::AbstractModel
        # @param Name: 参数名
        # @type Name: String
        # @param OldValue: 修改前参数值
        # @type OldValue: String
        # @param CurValue: 修改后参数值
        # @type CurValue: String

        attr_accessor :Name, :OldValue, :CurValue

        def initialize(name=nil, oldvalue=nil, curvalue=nil)
          @Name = name
          @OldValue = oldvalue
          @CurValue = curvalue
        end

        def deserialize(params)
          @Name = params['Name']
          @OldValue = params['OldValue']
          @CurValue = params['CurValue']
        end
      end

      # ModifyProxyDesc请求参数结构体
      class ModifyProxyDescRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ProxyGroupId: 数据库代理组ID
        # @type ProxyGroupId: String
        # @param Description: 数据库代理描述
        # @type Description: String

        attr_accessor :ClusterId, :ProxyGroupId, :Description

        def initialize(clusterid=nil, proxygroupid=nil, description=nil)
          @ClusterId = clusterid
          @ProxyGroupId = proxygroupid
          @Description = description
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ProxyGroupId = params['ProxyGroupId']
          @Description = params['Description']
        end
      end

      # ModifyProxyDesc返回参数结构体
      class ModifyProxyDescResponse < TencentCloud::Common::AbstractModel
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

      # ModifyProxyRwSplit请求参数结构体
      class ModifyProxyRwSplitRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID，例如cynosdbmysql-asd123</p>
        # @type ClusterId: String
        # @param ProxyGroupId: <p>数据库代理组ID，例如cynosdbmysql-proxy-qwe123</p>
        # @type ProxyGroupId: String
        # @param ConsistencyType: <p>一致性类型；“eventual&quot;-最终一致性, &quot;session&quot;-会话一致性, &quot;global&quot;-全局一致性</p>
        # @type ConsistencyType: String
        # @param ConsistencyTimeOut: <p>一致性超时时间。取值范围：0~1000000（毫秒）,设置0则表示若只读实例出现延迟, 导致一致性策略不满足, 请求将一直等待。</p>
        # @type ConsistencyTimeOut: String
        # @param WeightMode: <p>读写权重分配模式；系统自动分配：&quot;system&quot;， 自定义：&quot;custom&quot;</p>
        # @type WeightMode: String
        # @param InstanceWeights: <p>实例只读权重。</p>
        # @type InstanceWeights: Array
        # @param FailOver: <p>是否开启故障转移，代理出现故障后，连接地址将路由到主实例，取值：&quot;yes&quot; , &quot;no&quot;</p>
        # @type FailOver: String
        # @param AutoAddRo: <p>是否自动添加只读实例，取值：&quot;yes&quot; , &quot;no&quot;</p>
        # @type AutoAddRo: String
        # @param OpenRw: <p>是否打开读写分离。<br>该参数已废弃，请通过RwType设置读写属性。</p>
        # @type OpenRw: String
        # @param RwType: <p>读写类型：<br>READWRITE,READONLY</p>
        # @type RwType: String
        # @param TransSplit: <p>事务拆分。<br>在一个事务中拆分读和写到不同的实例上去执行。</p>
        # @type TransSplit: Boolean
        # @param AccessMode: <p>连接模式：<br>nearby,balance</p>
        # @type AccessMode: String
        # @param OpenConnectionPool: <p>是否打开连接池：<br>yes,no</p>
        # @type OpenConnectionPool: String
        # @param ConnectionPoolType: <p>连接池类型：<br>SessionConnectionPool</p>
        # @type ConnectionPoolType: String
        # @param ConnectionPoolTimeOut: <p>连接池时间。<br>可选范围:0~300（秒）</p>
        # @type ConnectionPoolTimeOut: Integer
        # @param ApNodeAsRoNode: <p>是否将libra节点当作普通RO节点</p>
        # @type ApNodeAsRoNode: Boolean
        # @param ApQueryToOtherNode: <p>libra节点故障，是否转发给其他节点</p>
        # @type ApQueryToOtherNode: Boolean
        # @param LoadBalanceMode: <p>负载均衡模式</p><p>枚举值：</p><ul><li>static： 静态负载</li><li>dynamic： 动态负载</li></ul>
        # @type LoadBalanceMode: String
        # @param TransAllSplit: <p>是否开启事务全拆分。在一个事务中将事务写前和写后的读拆分到不同的实例上去执行。</p>
        # @type TransAllSplit: Boolean

        attr_accessor :ClusterId, :ProxyGroupId, :ConsistencyType, :ConsistencyTimeOut, :WeightMode, :InstanceWeights, :FailOver, :AutoAddRo, :OpenRw, :RwType, :TransSplit, :AccessMode, :OpenConnectionPool, :ConnectionPoolType, :ConnectionPoolTimeOut, :ApNodeAsRoNode, :ApQueryToOtherNode, :LoadBalanceMode, :TransAllSplit

        def initialize(clusterid=nil, proxygroupid=nil, consistencytype=nil, consistencytimeout=nil, weightmode=nil, instanceweights=nil, failover=nil, autoaddro=nil, openrw=nil, rwtype=nil, transsplit=nil, accessmode=nil, openconnectionpool=nil, connectionpooltype=nil, connectionpooltimeout=nil, apnodeasronode=nil, apquerytoothernode=nil, loadbalancemode=nil, transallsplit=nil)
          @ClusterId = clusterid
          @ProxyGroupId = proxygroupid
          @ConsistencyType = consistencytype
          @ConsistencyTimeOut = consistencytimeout
          @WeightMode = weightmode
          @InstanceWeights = instanceweights
          @FailOver = failover
          @AutoAddRo = autoaddro
          @OpenRw = openrw
          @RwType = rwtype
          @TransSplit = transsplit
          @AccessMode = accessmode
          @OpenConnectionPool = openconnectionpool
          @ConnectionPoolType = connectionpooltype
          @ConnectionPoolTimeOut = connectionpooltimeout
          @ApNodeAsRoNode = apnodeasronode
          @ApQueryToOtherNode = apquerytoothernode
          @LoadBalanceMode = loadbalancemode
          @TransAllSplit = transallsplit
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ProxyGroupId = params['ProxyGroupId']
          @ConsistencyType = params['ConsistencyType']
          @ConsistencyTimeOut = params['ConsistencyTimeOut']
          @WeightMode = params['WeightMode']
          unless params['InstanceWeights'].nil?
            @InstanceWeights = []
            params['InstanceWeights'].each do |i|
              proxyinstanceweight_tmp = ProxyInstanceWeight.new
              proxyinstanceweight_tmp.deserialize(i)
              @InstanceWeights << proxyinstanceweight_tmp
            end
          end
          @FailOver = params['FailOver']
          @AutoAddRo = params['AutoAddRo']
          @OpenRw = params['OpenRw']
          @RwType = params['RwType']
          @TransSplit = params['TransSplit']
          @AccessMode = params['AccessMode']
          @OpenConnectionPool = params['OpenConnectionPool']
          @ConnectionPoolType = params['ConnectionPoolType']
          @ConnectionPoolTimeOut = params['ConnectionPoolTimeOut']
          @ApNodeAsRoNode = params['ApNodeAsRoNode']
          @ApQueryToOtherNode = params['ApQueryToOtherNode']
          @LoadBalanceMode = params['LoadBalanceMode']
          @TransAllSplit = params['TransAllSplit']
        end
      end

      # ModifyProxyRwSplit返回参数结构体
      class ModifyProxyRwSplitResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步FlowId</p>
        # @type FlowId: Integer
        # @param TaskId: <p>异步任务ID</p>
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyResourcePackageClusters请求参数结构体
      class ModifyResourcePackageClustersRequest < TencentCloud::Common::AbstractModel
        # @param PackageId: 资源包唯一ID
        # @type PackageId: String
        # @param BindClusterIds: 需要建立绑定关系的集群ID
        # @type BindClusterIds: Array
        # @param UnbindClusterIds: 需要解除绑定关系的集群ID
        # @type UnbindClusterIds: Array

        attr_accessor :PackageId, :BindClusterIds, :UnbindClusterIds

        def initialize(packageid=nil, bindclusterids=nil, unbindclusterids=nil)
          @PackageId = packageid
          @BindClusterIds = bindclusterids
          @UnbindClusterIds = unbindclusterids
        end

        def deserialize(params)
          @PackageId = params['PackageId']
          @BindClusterIds = params['BindClusterIds']
          @UnbindClusterIds = params['UnbindClusterIds']
        end
      end

      # ModifyResourcePackageClusters返回参数结构体
      class ModifyResourcePackageClustersResponse < TencentCloud::Common::AbstractModel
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

      # ModifyResourcePackageName请求参数结构体
      class ModifyResourcePackageNameRequest < TencentCloud::Common::AbstractModel
        # @param PackageId: 资源包唯一ID
        # @type PackageId: String
        # @param PackageName: 自定义的资源包名称，最长支持120个字符
        # @type PackageName: String

        attr_accessor :PackageId, :PackageName

        def initialize(packageid=nil, packagename=nil)
          @PackageId = packageid
          @PackageName = packagename
        end

        def deserialize(params)
          @PackageId = params['PackageId']
          @PackageName = params['PackageName']
        end
      end

      # ModifyResourcePackageName返回参数结构体
      class ModifyResourcePackageNameResponse < TencentCloud::Common::AbstractModel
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

      # ModifyResourcePackagesDeductionPriority请求参数结构体
      class ModifyResourcePackagesDeductionPriorityRequest < TencentCloud::Common::AbstractModel
        # @param PackageType: 需要修改优先级的资源包类型，CCU：计算资源包，DISK：存储资源包
        # @type PackageType: String
        # @param ClusterId: 修改后的抵扣优先级对于哪个cynos资源生效
        # @type ClusterId: String
        # @param DeductionPriorities: 资源包抵扣优先级
        # @type DeductionPriorities: Array

        attr_accessor :PackageType, :ClusterId, :DeductionPriorities

        def initialize(packagetype=nil, clusterid=nil, deductionpriorities=nil)
          @PackageType = packagetype
          @ClusterId = clusterid
          @DeductionPriorities = deductionpriorities
        end

        def deserialize(params)
          @PackageType = params['PackageType']
          @ClusterId = params['ClusterId']
          unless params['DeductionPriorities'].nil?
            @DeductionPriorities = []
            params['DeductionPriorities'].each do |i|
              packagepriority_tmp = PackagePriority.new
              packagepriority_tmp.deserialize(i)
              @DeductionPriorities << packagepriority_tmp
            end
          end
        end
      end

      # ModifyResourcePackagesDeductionPriority返回参数结构体
      class ModifyResourcePackagesDeductionPriorityResponse < TencentCloud::Common::AbstractModel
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

      # ModifySSL请求参数结构体
      class ModifySSLRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param CertType: <p>证书类型</p><p>枚举值：</p><ul><li>platform： 云端证书</li><li>custom： 自定义证书</li></ul>
        # @type CertType: String
        # @param CertId: <p>证书ID，CertType=custom 时必传</p>
        # @type CertId: String

        attr_accessor :ClusterId, :InstanceId, :CertType, :CertId

        def initialize(clusterid=nil, instanceid=nil, certtype=nil, certid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
          @CertType = certtype
          @CertId = certid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          @CertType = params['CertType']
          @CertId = params['CertId']
        end
      end

      # ModifySSL返回参数结构体
      class ModifySSLResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: Integer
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

      # ModifyServerlessStrategy请求参数结构体
      class ModifyServerlessStrategyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>serverless集群id</p>
        # @type ClusterId: String
        # @param AutoPause: <p>集群是否自动暂停，可选范围</p><li>yes</li><li>no</li>
        # @type AutoPause: String
        # @param AutoPauseDelay: <p>集群自动暂停的延迟，单位秒，可选范围[600,691200]，默认600</p>
        # @type AutoPauseDelay: Integer
        # @param AutoScaleUpDelay: <p>该参数暂时无效</p>
        # @type AutoScaleUpDelay: Integer
        # @param AutoScaleDownDelay: <p>该参数暂时无效</p>
        # @type AutoScaleDownDelay: Integer
        # @param MinCpu: <p>cpu最小值，可选范围参考DescribeServerlessInstanceSpecs接口返回</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>cpu最大值，可选范围参考DescribeServerlessInstanceSpecs接口返回</p>
        # @type MaxCpu: Float
        # @param MinRoCpu: <p>只读实例cpu最小值，可选范围参考DescribeServerlessInstanceSpecs接口返回</p>
        # @type MinRoCpu: Float
        # @param MaxRoCpu: <p>只读cpu最大值，可选范围参考DescribeServerlessInstanceSpecs接口返回</p>
        # @type MaxRoCpu: Float
        # @param MinRoCount: <p>只读节点最小个数</p>
        # @type MinRoCount: Integer
        # @param MaxRoCount: <p>只读节点最大个数</p>
        # @type MaxRoCount: Integer
        # @param AutoArchive: <p>是否开启归档，可选范围<li>yes</li><li>no</li>默认值:yes</p>
        # @type AutoArchive: String
        # @param UpgradeType: <p>升级类型。 默认值：upgradeImmediate。 可选值： upgradeImmediate：立即完成修改 upgradeInMaintain：在维护时间窗口内完成修改</p>
        # @type UpgradeType: String
        # @param SecurityGroupIdsForNewRo: <p>新增的只读实例需要绑定的安全组列表。仅仅针对于在这次调整策略过程中新产生的只读实例绑定安全组，存量的实例不绑定。</p>
        # @type SecurityGroupIdsForNewRo: Array

        attr_accessor :ClusterId, :AutoPause, :AutoPauseDelay, :AutoScaleUpDelay, :AutoScaleDownDelay, :MinCpu, :MaxCpu, :MinRoCpu, :MaxRoCpu, :MinRoCount, :MaxRoCount, :AutoArchive, :UpgradeType, :SecurityGroupIdsForNewRo

        def initialize(clusterid=nil, autopause=nil, autopausedelay=nil, autoscaleupdelay=nil, autoscaledowndelay=nil, mincpu=nil, maxcpu=nil, minrocpu=nil, maxrocpu=nil, minrocount=nil, maxrocount=nil, autoarchive=nil, upgradetype=nil, securitygroupidsfornewro=nil)
          @ClusterId = clusterid
          @AutoPause = autopause
          @AutoPauseDelay = autopausedelay
          @AutoScaleUpDelay = autoscaleupdelay
          @AutoScaleDownDelay = autoscaledowndelay
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @MinRoCpu = minrocpu
          @MaxRoCpu = maxrocpu
          @MinRoCount = minrocount
          @MaxRoCount = maxrocount
          @AutoArchive = autoarchive
          @UpgradeType = upgradetype
          @SecurityGroupIdsForNewRo = securitygroupidsfornewro
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @AutoPause = params['AutoPause']
          @AutoPauseDelay = params['AutoPauseDelay']
          @AutoScaleUpDelay = params['AutoScaleUpDelay']
          @AutoScaleDownDelay = params['AutoScaleDownDelay']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @MinRoCpu = params['MinRoCpu']
          @MaxRoCpu = params['MaxRoCpu']
          @MinRoCount = params['MinRoCount']
          @MaxRoCount = params['MaxRoCount']
          @AutoArchive = params['AutoArchive']
          @UpgradeType = params['UpgradeType']
          @SecurityGroupIdsForNewRo = params['SecurityGroupIdsForNewRo']
        end
      end

      # ModifyServerlessStrategy返回参数结构体
      class ModifyServerlessStrategyResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步流程id</p>
        # @type FlowId: Integer
        # @param TaskId: <p>任务id</p>
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId
        extend Gem::Deprecate
        deprecate :FlowId, :none, 2026, 12
        deprecate :FlowId=, :none, 2026, 12

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # ModifySnapBackupCrossRegionConfig请求参数结构体
      class ModifySnapBackupCrossRegionConfigRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param CrossRegionsEnable: <p>是否开启跨地域快照备份ON/OFF</p>
        # @type CrossRegionsEnable: String
        # @param CrossRegions: <p>快照备份所跨地域</p>
        # @type CrossRegions: Array
        # @param CrossRegionSaveDays: <p>跨地域备份保留时间</p><p>单位：天</p>
        # @type CrossRegionSaveDays: Integer

        attr_accessor :ClusterId, :CrossRegionsEnable, :CrossRegions, :CrossRegionSaveDays

        def initialize(clusterid=nil, crossregionsenable=nil, crossregions=nil, crossregionsavedays=nil)
          @ClusterId = clusterid
          @CrossRegionsEnable = crossregionsenable
          @CrossRegions = crossregions
          @CrossRegionSaveDays = crossregionsavedays
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @CrossRegionsEnable = params['CrossRegionsEnable']
          @CrossRegions = params['CrossRegions']
          @CrossRegionSaveDays = params['CrossRegionSaveDays']
        end
      end

      # ModifySnapBackupCrossRegionConfig返回参数结构体
      class ModifySnapBackupCrossRegionConfigResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: Integer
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

      # ModifyVault请求参数结构体
      class ModifyVaultRequest < TencentCloud::Common::AbstractModel
        # @param VaultId: 保险箱ID
        # @type VaultId: String
        # @param VaultName: 保险箱名称，最大255字符
        # @type VaultName: String
        # @param VaultDescribe: 保险箱描述，最大1024字符
        # @type VaultDescribe: String
        # @param BackupSaveSeconds: 备份保留时长（秒），范围: (0, 632448000]
        # @type BackupSaveSeconds: Integer
        # @param KeyId: 加密密钥ID，最大36字符
        # @type KeyId: String
        # @param KeyType: 密钥类型，可选值: cloud、custom
        # @type KeyType: String
        # @param KeyRegion: 密钥所在地域，最大32字符
        # @type KeyRegion: String
        # @param IsLock: 是否锁定保险箱
        # @type IsLock: Boolean
        # @param LockedTime: 锁定到期时间，格式: 2006-01-02 15:04:05，锁定时间距当前最多15天
        # @type LockedTime: String
        # @param IsEncryption: 是否加密
        # @type IsEncryption: Boolean

        attr_accessor :VaultId, :VaultName, :VaultDescribe, :BackupSaveSeconds, :KeyId, :KeyType, :KeyRegion, :IsLock, :LockedTime, :IsEncryption

        def initialize(vaultid=nil, vaultname=nil, vaultdescribe=nil, backupsaveseconds=nil, keyid=nil, keytype=nil, keyregion=nil, islock=nil, lockedtime=nil, isencryption=nil)
          @VaultId = vaultid
          @VaultName = vaultname
          @VaultDescribe = vaultdescribe
          @BackupSaveSeconds = backupsaveseconds
          @KeyId = keyid
          @KeyType = keytype
          @KeyRegion = keyregion
          @IsLock = islock
          @LockedTime = lockedtime
          @IsEncryption = isencryption
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @VaultName = params['VaultName']
          @VaultDescribe = params['VaultDescribe']
          @BackupSaveSeconds = params['BackupSaveSeconds']
          @KeyId = params['KeyId']
          @KeyType = params['KeyType']
          @KeyRegion = params['KeyRegion']
          @IsLock = params['IsLock']
          @LockedTime = params['LockedTime']
          @IsEncryption = params['IsEncryption']
        end
      end

      # ModifyVault返回参数结构体
      class ModifyVaultResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: Integer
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

      # ModifyVipVport请求参数结构体
      class ModifyVipVportRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param InstanceGrpId: 实例组id
        # @type InstanceGrpId: String
        # @param InstanceGroupId: 实例组id
        # @type InstanceGroupId: String
        # @param Vip: 需要修改的目的ip
        # @type Vip: String
        # @param Vport: 需要修改的目的端口
        # @type Vport: Integer
        # @param DbType: 数据库类型，取值范围:
        # <li> MYSQL </li>
        # @type DbType: String
        # @param OldIpReserveHours: 旧ip回收前的保留时间，单位小时，0表示立即回收
        # @type OldIpReserveHours: Integer

        attr_accessor :ClusterId, :InstanceGrpId, :InstanceGroupId, :Vip, :Vport, :DbType, :OldIpReserveHours
        extend Gem::Deprecate
        deprecate :InstanceGrpId, :none, 2026, 12
        deprecate :InstanceGrpId=, :none, 2026, 12

        def initialize(clusterid=nil, instancegrpid=nil, instancegroupid=nil, vip=nil, vport=nil, dbtype=nil, oldipreservehours=nil)
          @ClusterId = clusterid
          @InstanceGrpId = instancegrpid
          @InstanceGroupId = instancegroupid
          @Vip = vip
          @Vport = vport
          @DbType = dbtype
          @OldIpReserveHours = oldipreservehours
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceGrpId = params['InstanceGrpId']
          @InstanceGroupId = params['InstanceGroupId']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @DbType = params['DbType']
          @OldIpReserveHours = params['OldIpReserveHours']
        end
      end

      # ModifyVipVport返回参数结构体
      class ModifyVipVportResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步任务id
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # 系统支持的模块
      class Module < TencentCloud::Common::AbstractModel
        # @param IsDisable: 是否支持，可选值:yes,no
        # @type IsDisable: String
        # @param ModuleName: 模块名
        # @type ModuleName: String

        attr_accessor :IsDisable, :ModuleName

        def initialize(isdisable=nil, modulename=nil)
          @IsDisable = isdisable
          @ModuleName = modulename
        end

        def deserialize(params)
          @IsDisable = params['IsDisable']
          @ModuleName = params['ModuleName']
        end
      end

      # 月份日期信息
      class MonthDay < TencentCloud::Common::AbstractModel
        # @param Month: 月份信息
        # @type Month: Integer
        # @param Day: 日期信息
        # @type Day: Integer

        attr_accessor :Month, :Day

        def initialize(month=nil, day=nil)
          @Month = month
          @Day = day
        end

        def deserialize(params)
          @Month = params['Month']
          @Day = params['Day']
        end
      end

      # 网络信息
      class NetAddr < TencentCloud::Common::AbstractModel
        # @param Vip: 内网ip
        # @type Vip: String
        # @param Vport: 内网端口号
        # @type Vport: Integer
        # @param WanDomain: 外网域名
        # @type WanDomain: String
        # @param WanPort: 外网端口号
        # @type WanPort: Integer
        # @param NetType: 网络类型（ro-只读,rw/ha-读写）
        # @type NetType: String
        # @param UniqSubnetId: 子网ID
        # @type UniqSubnetId: String
        # @param UniqVpcId: 私有网络ID
        # @type UniqVpcId: String
        # @param Description: 描述信息
        # @type Description: String
        # @param WanIP: 外网IP
        # @type WanIP: String
        # @param WanStatus: 外网状态
        # @type WanStatus: String
        # @param InstanceGroupId: 实例组ID
        # @type InstanceGroupId: String

        attr_accessor :Vip, :Vport, :WanDomain, :WanPort, :NetType, :UniqSubnetId, :UniqVpcId, :Description, :WanIP, :WanStatus, :InstanceGroupId

        def initialize(vip=nil, vport=nil, wandomain=nil, wanport=nil, nettype=nil, uniqsubnetid=nil, uniqvpcid=nil, description=nil, wanip=nil, wanstatus=nil, instancegroupid=nil)
          @Vip = vip
          @Vport = vport
          @WanDomain = wandomain
          @WanPort = wanport
          @NetType = nettype
          @UniqSubnetId = uniqsubnetid
          @UniqVpcId = uniqvpcid
          @Description = description
          @WanIP = wanip
          @WanStatus = wanstatus
          @InstanceGroupId = instancegroupid
        end

        def deserialize(params)
          @Vip = params['Vip']
          @Vport = params['Vport']
          @WanDomain = params['WanDomain']
          @WanPort = params['WanPort']
          @NetType = params['NetType']
          @UniqSubnetId = params['UniqSubnetId']
          @UniqVpcId = params['UniqVpcId']
          @Description = params['Description']
          @WanIP = params['WanIP']
          @WanStatus = params['WanStatus']
          @InstanceGroupId = params['InstanceGroupId']
        end
      end

      # 新建账号
      class NewAccount < TencentCloud::Common::AbstractModel
        # @param AccountName: <p>账户名，包含字母数字_,以字母开头，字母或数字结尾，长度1-30</p>
        # @type AccountName: String
        # @param Host: <p>主机(%或ipv4地址)</p>
        # @type Host: String
        # @param AccountPassword: <p>密码，密码长度范围为8到64个字符</p>
        # @type AccountPassword: String
        # @param PasswordRotation: <p>是否开启密码轮转(0:关闭;1:开启)</p>
        # @type PasswordRotation: Integer
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param MaxUserConnections: <p>用户最大连接数，不能大于10240</p>
        # @type MaxUserConnections: Integer

        attr_accessor :AccountName, :Host, :AccountPassword, :PasswordRotation, :Description, :MaxUserConnections

        def initialize(accountname=nil, host=nil, accountpassword=nil, passwordrotation=nil, description=nil, maxuserconnections=nil)
          @AccountName = accountname
          @Host = host
          @AccountPassword = accountpassword
          @PasswordRotation = passwordrotation
          @Description = description
          @MaxUserConnections = maxuserconnections
        end

        def deserialize(params)
          @AccountName = params['AccountName']
          @Host = params['Host']
          @AccountPassword = params['AccountPassword']
          @PasswordRotation = params['PasswordRotation']
          @Description = params['Description']
          @MaxUserConnections = params['MaxUserConnections']
        end
      end

      # 任务信息
      class ObjectTask < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务自增ID
        # @type TaskId: Integer
        # @param TaskType: 任务类型
        # @type TaskType: String
        # @param TaskStatus: 任务状态
        # @type TaskStatus: String
        # @param ObjectId: 任务ID（集群ID|实例组ID|实例ID）
        # @type ObjectId: String
        # @param ObjectType: 任务类型
        # @type ObjectType: String

        attr_accessor :TaskId, :TaskType, :TaskStatus, :ObjectId, :ObjectType

        def initialize(taskid=nil, tasktype=nil, taskstatus=nil, objectid=nil, objecttype=nil)
          @TaskId = taskid
          @TaskType = tasktype
          @TaskStatus = taskstatus
          @ObjectId = objectid
          @ObjectType = objecttype
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskType = params['TaskType']
          @TaskStatus = params['TaskStatus']
          @ObjectId = params['ObjectId']
          @ObjectType = params['ObjectType']
        end
      end

      # 同步对象列表
      class Objects < TencentCloud::Common::AbstractModel
        # @param DatabaseTables: 包含数据库表信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseTables: :class:`Tencentcloud::Cynosdb.v20190107.models.MigrateObject`

        attr_accessor :DatabaseTables

        def initialize(databasetables=nil)
          @DatabaseTables = databasetables
        end

        def deserialize(params)
          unless params['DatabaseTables'].nil?
            @DatabaseTables = MigrateObject.new
            @DatabaseTables.deserialize(params['DatabaseTables'])
          end
        end
      end

      # OfflineCluster请求参数结构体
      class OfflineClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # OfflineCluster返回参数结构体
      class OfflineClusterResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # OfflineInstance请求参数结构体
      class OfflineInstanceRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIdList: 实例ID数组
        # @type InstanceIdList: Array

        attr_accessor :ClusterId, :InstanceIdList

        def initialize(clusterid=nil, instanceidlist=nil)
          @ClusterId = clusterid
          @InstanceIdList = instanceidlist
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIdList = params['InstanceIdList']
        end
      end

      # OfflineInstance返回参数结构体
      class OfflineInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # OfflineLibraDBCluster请求参数结构体
      class OfflineLibraDBClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群 ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # OfflineLibraDBCluster返回参数结构体
      class OfflineLibraDBClusterResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: flow id
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # OfflineLibraDBInstance请求参数结构体
      class OfflineLibraDBInstanceRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceIdList: 只读分析引擎实例 ID 列表
        # @type InstanceIdList: Array

        attr_accessor :ClusterId, :InstanceIdList

        def initialize(clusterid=nil, instanceidlist=nil)
          @ClusterId = clusterid
          @InstanceIdList = instanceidlist
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceIdList = params['InstanceIdList']
        end
      end

      # OfflineLibraDBInstance返回参数结构体
      class OfflineLibraDBInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # 数据库地址
      class OldAddrInfo < TencentCloud::Common::AbstractModel
        # @param Vip: IP
        # @type Vip: String
        # @param Vport: 端口
        # @type Vport: Integer
        # @param ReturnTime: 期望执行回收时间
        # @type ReturnTime: String

        attr_accessor :Vip, :Vport, :ReturnTime

        def initialize(vip=nil, vport=nil, returntime=nil)
          @Vip = vip
          @Vport = vport
          @ReturnTime = returntime
        end

        def deserialize(params)
          @Vip = params['Vip']
          @Vport = params['Vport']
          @ReturnTime = params['ReturnTime']
        end
      end

      # OpenAIOptimizer请求参数结构体
      class OpenAIOptimizerRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String

        attr_accessor :ClusterId, :InstanceId

        def initialize(clusterid=nil, instanceid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
        end
      end

      # OpenAIOptimizer返回参数结构体
      class OpenAIOptimizerResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务流id</p>
        # @type TaskId: Integer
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

      # OpenAuditService请求参数结构体
      class OpenAuditServiceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。
        # @type InstanceId: String
        # @param LogExpireDay: 日志保留时长。
        # @type LogExpireDay: Integer
        # @param HighLogExpireDay: 高频日志保留时长。
        # @type HighLogExpireDay: Integer
        # @param AuditRuleFilters: 审计规则(废弃)。
        # @type AuditRuleFilters: Array
        # @param RuleTemplateIds: 规则模板ID。同AuditRuleFilters都不填是全审计。
        # @type RuleTemplateIds: Array
        # @param AuditAll: 审计类型。true-全审计；默认false-规则审计。
        # @type AuditAll: Boolean

        attr_accessor :InstanceId, :LogExpireDay, :HighLogExpireDay, :AuditRuleFilters, :RuleTemplateIds, :AuditAll
        extend Gem::Deprecate
        deprecate :AuditRuleFilters, :none, 2026, 12
        deprecate :AuditRuleFilters=, :none, 2026, 12

        def initialize(instanceid=nil, logexpireday=nil, highlogexpireday=nil, auditrulefilters=nil, ruletemplateids=nil, auditall=nil)
          @InstanceId = instanceid
          @LogExpireDay = logexpireday
          @HighLogExpireDay = highlogexpireday
          @AuditRuleFilters = auditrulefilters
          @RuleTemplateIds = ruletemplateids
          @AuditAll = auditall
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LogExpireDay = params['LogExpireDay']
          @HighLogExpireDay = params['HighLogExpireDay']
          unless params['AuditRuleFilters'].nil?
            @AuditRuleFilters = []
            params['AuditRuleFilters'].each do |i|
              auditrulefilters_tmp = AuditRuleFilters.new
              auditrulefilters_tmp.deserialize(i)
              @AuditRuleFilters << auditrulefilters_tmp
            end
          end
          @RuleTemplateIds = params['RuleTemplateIds']
          @AuditAll = params['AuditAll']
        end
      end

      # OpenAuditService返回参数结构体
      class OpenAuditServiceResponse < TencentCloud::Common::AbstractModel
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

      # OpenClusterPasswordComplexity请求参数结构体
      class OpenClusterPasswordComplexityRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param ValidatePasswordLength: 密码长度
        # @type ValidatePasswordLength: Integer
        # @param ValidatePasswordMixedCaseCount: 大小写字符个数
        # @type ValidatePasswordMixedCaseCount: Integer
        # @param ValidatePasswordSpecialCharCount: 特殊字符个数
        # @type ValidatePasswordSpecialCharCount: Integer
        # @param ValidatePasswordNumberCount: 数字个数
        # @type ValidatePasswordNumberCount: Integer
        # @param ValidatePasswordPolicy: 密码强度（"MEDIUM", "STRONG"）
        # @type ValidatePasswordPolicy: String
        # @param ValidatePasswordDictionary: 数据字典
        # @type ValidatePasswordDictionary: Array

        attr_accessor :ClusterId, :ValidatePasswordLength, :ValidatePasswordMixedCaseCount, :ValidatePasswordSpecialCharCount, :ValidatePasswordNumberCount, :ValidatePasswordPolicy, :ValidatePasswordDictionary

        def initialize(clusterid=nil, validatepasswordlength=nil, validatepasswordmixedcasecount=nil, validatepasswordspecialcharcount=nil, validatepasswordnumbercount=nil, validatepasswordpolicy=nil, validatepassworddictionary=nil)
          @ClusterId = clusterid
          @ValidatePasswordLength = validatepasswordlength
          @ValidatePasswordMixedCaseCount = validatepasswordmixedcasecount
          @ValidatePasswordSpecialCharCount = validatepasswordspecialcharcount
          @ValidatePasswordNumberCount = validatepasswordnumbercount
          @ValidatePasswordPolicy = validatepasswordpolicy
          @ValidatePasswordDictionary = validatepassworddictionary
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ValidatePasswordLength = params['ValidatePasswordLength']
          @ValidatePasswordMixedCaseCount = params['ValidatePasswordMixedCaseCount']
          @ValidatePasswordSpecialCharCount = params['ValidatePasswordSpecialCharCount']
          @ValidatePasswordNumberCount = params['ValidatePasswordNumberCount']
          @ValidatePasswordPolicy = params['ValidatePasswordPolicy']
          @ValidatePasswordDictionary = params['ValidatePasswordDictionary']
        end
      end

      # OpenClusterPasswordComplexity返回参数结构体
      class OpenClusterPasswordComplexityResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # OpenClusterReadOnlyInstanceGroupAccess请求参数结构体
      class OpenClusterReadOnlyInstanceGroupAccessRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param Port: <p>端口</p>
        # @type Port: String
        # @param SecurityGroupIds: <p>安全组ID</p>
        # @type SecurityGroupIds: Array

        attr_accessor :ClusterId, :Port, :SecurityGroupIds

        def initialize(clusterid=nil, port=nil, securitygroupids=nil)
          @ClusterId = clusterid
          @Port = port
          @SecurityGroupIds = securitygroupids
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Port = params['Port']
          @SecurityGroupIds = params['SecurityGroupIds']
        end
      end

      # OpenClusterReadOnlyInstanceGroupAccess返回参数结构体
      class OpenClusterReadOnlyInstanceGroupAccessResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>开启流程ID</p>
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # OpenClusterTransparentEncrypt请求参数结构体
      class OpenClusterTransparentEncryptRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param KeyType: 秘钥类型(cloud,custom)
        # @type KeyType: String
        # @param KeyId: 秘钥Id
        # @type KeyId: String
        # @param KeyRegion: 秘钥地域
        # @type KeyRegion: String
        # @param IsOpenGlobalEncryption: 是否开启全局加密
        # @type IsOpenGlobalEncryption: Boolean

        attr_accessor :ClusterId, :KeyType, :KeyId, :KeyRegion, :IsOpenGlobalEncryption

        def initialize(clusterid=nil, keytype=nil, keyid=nil, keyregion=nil, isopenglobalencryption=nil)
          @ClusterId = clusterid
          @KeyType = keytype
          @KeyId = keyid
          @KeyRegion = keyregion
          @IsOpenGlobalEncryption = isopenglobalencryption
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @KeyType = params['KeyType']
          @KeyId = params['KeyId']
          @KeyRegion = params['KeyRegion']
          @IsOpenGlobalEncryption = params['IsOpenGlobalEncryption']
        end
      end

      # OpenClusterTransparentEncrypt返回参数结构体
      class OpenClusterTransparentEncryptResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步任务id
        # @type TaskId: Integer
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

      # OpenReadOnlyInstanceExclusiveAccess请求参数结构体
      class OpenReadOnlyInstanceExclusiveAccessRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 请使用 [集群信息描述](https://cloud.tencent.com/document/api/1003/48086) 获取 clusterId。
        # @type ClusterId: String
        # @param InstanceId: 请使用 [集群信息描述](https://cloud.tencent.com/document/api/1003/48086) 获取 instanceId。
        # @type InstanceId: String
        # @param VpcId: 指定的 vpc ID，请使用 [查询私有网络列表](https://cloud.tencent.com/document/api/215/15778) 获取 vpc ID。
        # @type VpcId: String
        # @param SubnetId: 指定的子网 ID，如果设置了 vpc ID，则 SubnetId 必填，请使用 [查询子网列表](https://cloud.tencent.com/document/api/215/15784) 获取 SubnetId。
        # @type SubnetId: String
        # @param Port: 用户自定义的端口。
        # @type Port: Integer
        # @param SecurityGroupIds: 安全组 ID，请使用 [查看安全组](https://cloud.tencent.com/document/api/215/15808) 获取 SecurityGroupId。
        # @type SecurityGroupIds: Array

        attr_accessor :ClusterId, :InstanceId, :VpcId, :SubnetId, :Port, :SecurityGroupIds

        def initialize(clusterid=nil, instanceid=nil, vpcid=nil, subnetid=nil, port=nil, securitygroupids=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
          @VpcId = vpcid
          @SubnetId = subnetid
          @Port = port
          @SecurityGroupIds = securitygroupids
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Port = params['Port']
          @SecurityGroupIds = params['SecurityGroupIds']
        end
      end

      # OpenReadOnlyInstanceExclusiveAccess返回参数结构体
      class OpenReadOnlyInstanceExclusiveAccessResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 开通流程ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # OpenSSL请求参数结构体
      class OpenSSLRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param CertType: <p>证书类型</p><p>枚举值：</p><ul><li>platform： 云端证书</li><li>custom： 自定义证书</li></ul><p>默认值：platform</p>
        # @type CertType: String
        # @param CertId: <p>证书ID，CertType=custom 时必传</p>
        # @type CertId: String

        attr_accessor :ClusterId, :InstanceId, :CertType, :CertId

        def initialize(clusterid=nil, instanceid=nil, certtype=nil, certid=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
          @CertType = certtype
          @CertId = certid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          @CertType = params['CertType']
          @CertId = params['CertId']
        end
      end

      # OpenSSL返回参数结构体
      class OpenSSLResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>任务流ID</p>
        # @type FlowId: Integer
        # @param TaskId: <p>任务id</p>
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # OpenWan请求参数结构体
      class OpenWanRequest < TencentCloud::Common::AbstractModel
        # @param InstanceGrpId: 实例组id
        # @type InstanceGrpId: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceGroupId: 实例组id
        # @type InstanceGroupId: String

        attr_accessor :InstanceGrpId, :InstanceId, :InstanceGroupId
        extend Gem::Deprecate
        deprecate :InstanceGrpId, :none, 2026, 12
        deprecate :InstanceGrpId=, :none, 2026, 12

        def initialize(instancegrpid=nil, instanceid=nil, instancegroupid=nil)
          @InstanceGrpId = instancegrpid
          @InstanceId = instanceid
          @InstanceGroupId = instancegroupid
        end

        def deserialize(params)
          @InstanceGrpId = params['InstanceGrpId']
          @InstanceId = params['InstanceId']
          @InstanceGroupId = params['InstanceGroupId']
        end
      end

      # OpenWan返回参数结构体
      class OpenWanResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 任务流ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # 资源包
      class Package < TencentCloud::Common::AbstractModel
        # @param AppId: AppID
        # @type AppId: Integer
        # @param PackageId: 资源包唯一ID
        # @type PackageId: String
        # @param PackageName: 资源包名称
        # @type PackageName: String
        # @param PackageType: 资源包类型
        # CCU-计算资源包，DISK-存储资源包
        # @type PackageType: String
        # @param PackageVersion: 资源包套餐版本
        # base-基础，common-通用，enterprise-企业
        # @type PackageVersion: String
        # @param PackageRegion: 资源包使用地域
        # china-中国内地通用，overseas-港澳台及海外通用
        # @type PackageRegion: String
        # @param Status: 资源包状态
        # creating-创建中；
        # using-使用中；
        # expired-已过期；
        # normal_finish-使用完；
        # apply_refund-申请退费中；
        # refund-已退费。
        # @type Status: String
        # @param PackageTotalSpec: 资源包总量
        # @type PackageTotalSpec: Float
        # @param PackageUsedSpec: 资源包已使用量
        # @type PackageUsedSpec: Float
        # @param HasQuota: 是否还有库存余量
        # @type HasQuota: Boolean
        # @param BindInstanceInfos: 绑定实例信息
        # @type BindInstanceInfos: Array
        # @param StartTime: 生效时间：2022-07-01 00:00:00
        # @type StartTime: String
        # @param ExpireTime: 失效时间：2022-08-01 00:00:00
        # @type ExpireTime: String
        # @param HistoryBindResourceInfos: 资源包历史绑定（已解绑）实例信息
        # @type HistoryBindResourceInfos: Array

        attr_accessor :AppId, :PackageId, :PackageName, :PackageType, :PackageVersion, :PackageRegion, :Status, :PackageTotalSpec, :PackageUsedSpec, :HasQuota, :BindInstanceInfos, :StartTime, :ExpireTime, :HistoryBindResourceInfos

        def initialize(appid=nil, packageid=nil, packagename=nil, packagetype=nil, packageversion=nil, packageregion=nil, status=nil, packagetotalspec=nil, packageusedspec=nil, hasquota=nil, bindinstanceinfos=nil, starttime=nil, expiretime=nil, historybindresourceinfos=nil)
          @AppId = appid
          @PackageId = packageid
          @PackageName = packagename
          @PackageType = packagetype
          @PackageVersion = packageversion
          @PackageRegion = packageregion
          @Status = status
          @PackageTotalSpec = packagetotalspec
          @PackageUsedSpec = packageusedspec
          @HasQuota = hasquota
          @BindInstanceInfos = bindinstanceinfos
          @StartTime = starttime
          @ExpireTime = expiretime
          @HistoryBindResourceInfos = historybindresourceinfos
        end

        def deserialize(params)
          @AppId = params['AppId']
          @PackageId = params['PackageId']
          @PackageName = params['PackageName']
          @PackageType = params['PackageType']
          @PackageVersion = params['PackageVersion']
          @PackageRegion = params['PackageRegion']
          @Status = params['Status']
          @PackageTotalSpec = params['PackageTotalSpec']
          @PackageUsedSpec = params['PackageUsedSpec']
          @HasQuota = params['HasQuota']
          unless params['BindInstanceInfos'].nil?
            @BindInstanceInfos = []
            params['BindInstanceInfos'].each do |i|
              bindinstanceinfo_tmp = BindInstanceInfo.new
              bindinstanceinfo_tmp.deserialize(i)
              @BindInstanceInfos << bindinstanceinfo_tmp
            end
          end
          @StartTime = params['StartTime']
          @ExpireTime = params['ExpireTime']
          unless params['HistoryBindResourceInfos'].nil?
            @HistoryBindResourceInfos = []
            params['HistoryBindResourceInfos'].each do |i|
              bindinstanceinfo_tmp = BindInstanceInfo.new
              bindinstanceinfo_tmp.deserialize(i)
              @HistoryBindResourceInfos << bindinstanceinfo_tmp
            end
          end
        end
      end

      # 资源包明细说明
      class PackageDetail < TencentCloud::Common::AbstractModel
        # @param AppId: AppId账户ID
        # @type AppId: Integer
        # @param PackageId: 资源包唯一ID
        # @type PackageId: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param SuccessDeductSpec: 成功抵扣容量
        # @type SuccessDeductSpec: Float
        # @param PackageTotalUsedSpec: 截止当前，资源包已使用的容量
        # @type PackageTotalUsedSpec: Float
        # @param StartTime: 抵扣开始时间
        # @type StartTime: String
        # @param EndTime: 抵扣结束时间
        # @type EndTime: String
        # @param ExtendInfo: 扩展信息
        # @type ExtendInfo: String

        attr_accessor :AppId, :PackageId, :InstanceId, :SuccessDeductSpec, :PackageTotalUsedSpec, :StartTime, :EndTime, :ExtendInfo

        def initialize(appid=nil, packageid=nil, instanceid=nil, successdeductspec=nil, packagetotalusedspec=nil, starttime=nil, endtime=nil, extendinfo=nil)
          @AppId = appid
          @PackageId = packageid
          @InstanceId = instanceid
          @SuccessDeductSpec = successdeductspec
          @PackageTotalUsedSpec = packagetotalusedspec
          @StartTime = starttime
          @EndTime = endtime
          @ExtendInfo = extendinfo
        end

        def deserialize(params)
          @AppId = params['AppId']
          @PackageId = params['PackageId']
          @InstanceId = params['InstanceId']
          @SuccessDeductSpec = params['SuccessDeductSpec']
          @PackageTotalUsedSpec = params['PackageTotalUsedSpec']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ExtendInfo = params['ExtendInfo']
        end
      end

      # 资源包抵扣优先级
      class PackagePriority < TencentCloud::Common::AbstractModel
        # @param PackageId: 需要自定义抵扣优先级的资源包
        # @type PackageId: String
        # @param DeductionPriority: 自定义的抵扣优先级
        # @type DeductionPriority: Integer

        attr_accessor :PackageId, :DeductionPriority

        def initialize(packageid=nil, deductionpriority=nil)
          @PackageId = packageid
          @DeductionPriority = deductionpriority
        end

        def deserialize(params)
          @PackageId = params['PackageId']
          @DeductionPriority = params['DeductionPriority']
        end
      end

      # 实例参数详细描述
      class ParamDetail < TencentCloud::Common::AbstractModel
        # @param ParamName: 参数名称
        # @type ParamName: String
        # @param ParamType: 参数类型：integer，enum，float，string，func
        # @type ParamType: String
        # @param SupportFunc: true-支持"func"，false-不支持公式
        # @type SupportFunc: Boolean
        # @param Default: 默认值
        # @type Default: String
        # @param Description: 参数描述
        # @type Description: String
        # @param CurrentValue: 参数当前值
        # @type CurrentValue: String
        # @param NeedReboot: 修改参数后，是否需要重启数据库以使参数生效。0-不需要重启，1-需要重启。
        # @type NeedReboot: Integer
        # @param Max: 参数容许的最大值
        # @type Max: String
        # @param Min: 参数容许的最小值
        # @type Min: String
        # @param EnumValue: 参数的可选枚举值。如果为非枚举值，则为空
        # @type EnumValue: Array
        # @param IsGlobal: 1：全局参数，0：非全局参数
        # @type IsGlobal: Integer
        # @param MatchType: 匹配类型，multiVal
        # @type MatchType: String
        # @param MatchValue: 匹配目标值，当multiVal时，各个key用，分割
        # @type MatchValue: String
        # @param IsFunc: true-为公式，false-非公式
        # @type IsFunc: Boolean
        # @param Func: 参数设置为公式时，Func返回设置的公式内容
        # @type Func: String
        # @param ModifiableInfo: 参数是否可修改
        # @type ModifiableInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.ModifiableInfo`
        # @param FuncPattern: 支持公式的参数的默认公式样式
        # @type FuncPattern: String

        attr_accessor :ParamName, :ParamType, :SupportFunc, :Default, :Description, :CurrentValue, :NeedReboot, :Max, :Min, :EnumValue, :IsGlobal, :MatchType, :MatchValue, :IsFunc, :Func, :ModifiableInfo, :FuncPattern

        def initialize(paramname=nil, paramtype=nil, supportfunc=nil, default=nil, description=nil, currentvalue=nil, needreboot=nil, max=nil, min=nil, enumvalue=nil, isglobal=nil, matchtype=nil, matchvalue=nil, isfunc=nil, func=nil, modifiableinfo=nil, funcpattern=nil)
          @ParamName = paramname
          @ParamType = paramtype
          @SupportFunc = supportfunc
          @Default = default
          @Description = description
          @CurrentValue = currentvalue
          @NeedReboot = needreboot
          @Max = max
          @Min = min
          @EnumValue = enumvalue
          @IsGlobal = isglobal
          @MatchType = matchtype
          @MatchValue = matchvalue
          @IsFunc = isfunc
          @Func = func
          @ModifiableInfo = modifiableinfo
          @FuncPattern = funcpattern
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @ParamType = params['ParamType']
          @SupportFunc = params['SupportFunc']
          @Default = params['Default']
          @Description = params['Description']
          @CurrentValue = params['CurrentValue']
          @NeedReboot = params['NeedReboot']
          @Max = params['Max']
          @Min = params['Min']
          @EnumValue = params['EnumValue']
          @IsGlobal = params['IsGlobal']
          @MatchType = params['MatchType']
          @MatchValue = params['MatchValue']
          @IsFunc = params['IsFunc']
          @Func = params['Func']
          unless params['ModifiableInfo'].nil?
            @ModifiableInfo = ModifiableInfo.new
            @ModifiableInfo.deserialize(params['ModifiableInfo'])
          end
          @FuncPattern = params['FuncPattern']
        end
      end

      # 参数信息
      class ParamInfo < TencentCloud::Common::AbstractModel
        # @param CurrentValue: <p>当前值</p>
        # @type CurrentValue: String
        # @param Default: <p>默认值</p>
        # @type Default: String
        # @param EnumValue: <p>参数为enum/string/bool时，可选值列表</p>
        # @type EnumValue: Array
        # @param Max: <p>参数类型为float/integer时的最大值</p>
        # @type Max: String
        # @param Min: <p>参数类型为float/integer时的最小值</p>
        # @type Min: String
        # @param ParamName: <p>参数名称</p>
        # @type ParamName: String
        # @param NeedReboot: <p>修改参数后，是否需要重启数据库以使参数生效。</p><p>枚举值：</p><ul><li>0： 不需要重启</li><li>1： 需要重启</li></ul>
        # @type NeedReboot: Integer
        # @param ParamType: <p>参数类型：integer/float/string/enum/bool</p>
        # @type ParamType: String
        # @param MatchType: <p>匹配类型，multiVal, regex在参数类型是string时使用</p>
        # @type MatchType: String
        # @param MatchValue: <p>匹配目标值，当multiVal时，各个key用;分割</p>
        # @type MatchValue: String
        # @param Description: <p>参数描述</p>
        # @type Description: String
        # @param IsGlobal: <p>是否为全局参数</p>
        # @type IsGlobal: Integer
        # @param ModifiableInfo: <p>参数是否可修改</p>
        # @type ModifiableInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.ModifiableInfo`
        # @param IsFunc: <p>是否为函数</p>
        # @type IsFunc: Boolean
        # @param Func: <p>函数</p>
        # @type Func: String
        # @param FuncPattern: <p>支持公式的参数的默认公式样式</p>
        # @type FuncPattern: String

        attr_accessor :CurrentValue, :Default, :EnumValue, :Max, :Min, :ParamName, :NeedReboot, :ParamType, :MatchType, :MatchValue, :Description, :IsGlobal, :ModifiableInfo, :IsFunc, :Func, :FuncPattern

        def initialize(currentvalue=nil, default=nil, enumvalue=nil, max=nil, min=nil, paramname=nil, needreboot=nil, paramtype=nil, matchtype=nil, matchvalue=nil, description=nil, isglobal=nil, modifiableinfo=nil, isfunc=nil, func=nil, funcpattern=nil)
          @CurrentValue = currentvalue
          @Default = default
          @EnumValue = enumvalue
          @Max = max
          @Min = min
          @ParamName = paramname
          @NeedReboot = needreboot
          @ParamType = paramtype
          @MatchType = matchtype
          @MatchValue = matchvalue
          @Description = description
          @IsGlobal = isglobal
          @ModifiableInfo = modifiableinfo
          @IsFunc = isfunc
          @Func = func
          @FuncPattern = funcpattern
        end

        def deserialize(params)
          @CurrentValue = params['CurrentValue']
          @Default = params['Default']
          @EnumValue = params['EnumValue']
          @Max = params['Max']
          @Min = params['Min']
          @ParamName = params['ParamName']
          @NeedReboot = params['NeedReboot']
          @ParamType = params['ParamType']
          @MatchType = params['MatchType']
          @MatchValue = params['MatchValue']
          @Description = params['Description']
          @IsGlobal = params['IsGlobal']
          unless params['ModifiableInfo'].nil?
            @ModifiableInfo = ModifiableInfo.new
            @ModifiableInfo.deserialize(params['ModifiableInfo'])
          end
          @IsFunc = params['IsFunc']
          @Func = params['Func']
          @FuncPattern = params['FuncPattern']
        end
      end

      # 修改参数时，传入参数描述
      class ParamItem < TencentCloud::Common::AbstractModel
        # @param ParamName: 参数名称
        # @type ParamName: String
        # @param CurrentValue: 当前值
        # @type CurrentValue: String
        # @param OldValue: 原有值
        # @type OldValue: String

        attr_accessor :ParamName, :CurrentValue, :OldValue

        def initialize(paramname=nil, currentvalue=nil, oldvalue=nil)
          @ParamName = paramname
          @CurrentValue = currentvalue
          @OldValue = oldvalue
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @CurrentValue = params['CurrentValue']
          @OldValue = params['OldValue']
        end
      end

      # 实例参数信息
      class ParamItemDetail < TencentCloud::Common::AbstractModel
        # @param CurrentValue: <p>当前值</p>
        # @type CurrentValue: String
        # @param Default: <p>默认值</p>
        # @type Default: String
        # @param EnumValue: <p>参数的可选枚举值。如果为非枚举值，则为空</p>
        # @type EnumValue: Array
        # @param IsGlobal: <p>1：全局参数，0：非全局参数</p>
        # @type IsGlobal: Integer
        # @param Max: <p>最大值</p>
        # @type Max: String
        # @param Min: <p>最小值</p>
        # @type Min: String
        # @param NeedReboot: <p>修改参数后，是否需要重启数据库以使参数生效。0-不需要重启，1-需要重启。</p>
        # @type NeedReboot: Integer
        # @param ParamName: <p>参数名称</p>
        # @type ParamName: String
        # @param ParamType: <p>参数类型：integer，enum，float，string，func</p>
        # @type ParamType: String
        # @param ModifiableInfo: <p>参数是否可修改</p>
        # @type ModifiableInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.ModifiableInfo`
        # @param Description: <p>参数描述</p>
        # @type Description: String
        # @param IsFunc: <p>类型是否为公式</p>
        # @type IsFunc: Boolean
        # @param Func: <p>参数配置公式</p>
        # @type Func: String
        # @param FuncPattern: <p>支持公式的参数的默认公式样式</p>
        # @type FuncPattern: String

        attr_accessor :CurrentValue, :Default, :EnumValue, :IsGlobal, :Max, :Min, :NeedReboot, :ParamName, :ParamType, :ModifiableInfo, :Description, :IsFunc, :Func, :FuncPattern

        def initialize(currentvalue=nil, default=nil, enumvalue=nil, isglobal=nil, max=nil, min=nil, needreboot=nil, paramname=nil, paramtype=nil, modifiableinfo=nil, description=nil, isfunc=nil, func=nil, funcpattern=nil)
          @CurrentValue = currentvalue
          @Default = default
          @EnumValue = enumvalue
          @IsGlobal = isglobal
          @Max = max
          @Min = min
          @NeedReboot = needreboot
          @ParamName = paramname
          @ParamType = paramtype
          @ModifiableInfo = modifiableinfo
          @Description = description
          @IsFunc = isfunc
          @Func = func
          @FuncPattern = funcpattern
        end

        def deserialize(params)
          @CurrentValue = params['CurrentValue']
          @Default = params['Default']
          @EnumValue = params['EnumValue']
          @IsGlobal = params['IsGlobal']
          @Max = params['Max']
          @Min = params['Min']
          @NeedReboot = params['NeedReboot']
          @ParamName = params['ParamName']
          @ParamType = params['ParamType']
          unless params['ModifiableInfo'].nil?
            @ModifiableInfo = ModifiableInfo.new
            @ModifiableInfo.deserialize(params['ModifiableInfo'])
          end
          @Description = params['Description']
          @IsFunc = params['IsFunc']
          @Func = params['Func']
          @FuncPattern = params['FuncPattern']
        end
      end

      # 参数变化信息
      class ParamItemInfo < TencentCloud::Common::AbstractModel
        # @param ParamName: 参数名字
        # @type ParamName: String
        # @param NewValue: 参数新值
        # @type NewValue: String
        # @param OldValue: 参数旧值
        # @type OldValue: String
        # @param ValueFunction: 参数公式
        # @type ValueFunction: String

        attr_accessor :ParamName, :NewValue, :OldValue, :ValueFunction

        def initialize(paramname=nil, newvalue=nil, oldvalue=nil, valuefunction=nil)
          @ParamName = paramname
          @NewValue = newvalue
          @OldValue = oldvalue
          @ValueFunction = valuefunction
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @NewValue = params['NewValue']
          @OldValue = params['OldValue']
          @ValueFunction = params['ValueFunction']
        end
      end

      # 参数模板信息
      class ParamTemplateListInfo < TencentCloud::Common::AbstractModel
        # @param Id: 参数模板ID
        # @type Id: Integer
        # @param TemplateName: 参数模板名称
        # @type TemplateName: String
        # @param TemplateDescription: 参数模板描述
        # @type TemplateDescription: String
        # @param EngineVersion: 引擎版本
        # @type EngineVersion: String
        # @param DbMode: 数据库类型，可选值：NORMAL，SERVERLESS
        # @type DbMode: String
        # @param ParamInfoSet: 参数模板详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamInfoSet: Array

        attr_accessor :Id, :TemplateName, :TemplateDescription, :EngineVersion, :DbMode, :ParamInfoSet

        def initialize(id=nil, templatename=nil, templatedescription=nil, engineversion=nil, dbmode=nil, paraminfoset=nil)
          @Id = id
          @TemplateName = templatename
          @TemplateDescription = templatedescription
          @EngineVersion = engineversion
          @DbMode = dbmode
          @ParamInfoSet = paraminfoset
        end

        def deserialize(params)
          @Id = params['Id']
          @TemplateName = params['TemplateName']
          @TemplateDescription = params['TemplateDescription']
          @EngineVersion = params['EngineVersion']
          @DbMode = params['DbMode']
          unless params['ParamInfoSet'].nil?
            @ParamInfoSet = []
            params['ParamInfoSet'].each do |i|
              templateparaminfo_tmp = TemplateParamInfo.new
              templateparaminfo_tmp.deserialize(i)
              @ParamInfoSet << templateparaminfo_tmp
            end
          end
        end
      end

      # PauseServerless请求参数结构体
      class PauseServerlessRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ForcePause: 是否强制暂停，忽略当前的用户链接  0:不强制  1:强制， 默认为1
        # @type ForcePause: Integer

        attr_accessor :ClusterId, :ForcePause

        def initialize(clusterid=nil, forcepause=nil)
          @ClusterId = clusterid
          @ForcePause = forcepause
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ForcePause = params['ForcePause']
        end
      end

      # PauseServerless返回参数结构体
      class PauseServerlessResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步流程ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # 安全组规则
      class PolicyRule < TencentCloud::Common::AbstractModel
        # @param Action: <p>策略，ACCEPT或者DROP</p>
        # @type Action: String
        # @param CidrIp: <p>来源Ip或Ip段，例如192.168.0.0/16</p>
        # @type CidrIp: String
        # @param PortRange: <p>端口</p>
        # @type PortRange: String
        # @param IpProtocol: <p>网络协议，支持udp、tcp等</p>
        # @type IpProtocol: String
        # @param ServiceModule: <p>协议端口ID或者协议端口组ID。</p>
        # @type ServiceModule: String
        # @param AddressModule: <p>IP地址ID或者IP地址组ID。</p>
        # @type AddressModule: String
        # @param Id: <p>id</p>
        # @type Id: String
        # @param Desc: <p>描述</p>
        # @type Desc: String

        attr_accessor :Action, :CidrIp, :PortRange, :IpProtocol, :ServiceModule, :AddressModule, :Id, :Desc

        def initialize(action=nil, cidrip=nil, portrange=nil, ipprotocol=nil, servicemodule=nil, addressmodule=nil, id=nil, desc=nil)
          @Action = action
          @CidrIp = cidrip
          @PortRange = portrange
          @IpProtocol = ipprotocol
          @ServiceModule = servicemodule
          @AddressModule = addressmodule
          @Id = id
          @Desc = desc
        end

        def deserialize(params)
          @Action = params['Action']
          @CidrIp = params['CidrIp']
          @PortRange = params['PortRange']
          @IpProtocol = params['IpProtocol']
          @ServiceModule = params['ServiceModule']
          @AddressModule = params['AddressModule']
          @Id = params['Id']
          @Desc = params['Desc']
        end
      end

      # 访问代理配置
      class ProxyConfig < TencentCloud::Common::AbstractModel
        # @param ProxyCount: <p>数据库代理组节点个数。该参数不再建议使用,建议使用ProxyZones</p>
        # @type ProxyCount: Integer
        # @param Cpu: <p>cpu核数</p>
        # @type Cpu: Integer
        # @param Mem: <p>内存</p>
        # @type Mem: Integer
        # @param ConnectionPoolType: <p>连接池类型:SessionConnectionPool(会话级别连接池 )</p>
        # @type ConnectionPoolType: String
        # @param OpenConnectionPool: <p>是否开启连接池,yes-开启，no-不开启</p>
        # @type OpenConnectionPool: String
        # @param ConnectionPoolTimeOut: <p>连接池阈值:单位（秒）</p>
        # @type ConnectionPoolTimeOut: Integer
        # @param Description: <p>描述说明</p>
        # @type Description: String
        # @param ProxyZones: <p>数据库节点信息（该参数与ProxyCount需要任选一个输入）</p>
        # @type ProxyZones: Array
        # @param ProxyVersion: <p>proxy版本号</p>
        # @type ProxyVersion: String

        attr_accessor :ProxyCount, :Cpu, :Mem, :ConnectionPoolType, :OpenConnectionPool, :ConnectionPoolTimeOut, :Description, :ProxyZones, :ProxyVersion
        extend Gem::Deprecate
        deprecate :ProxyCount, :none, 2026, 12
        deprecate :ProxyCount=, :none, 2026, 12

        def initialize(proxycount=nil, cpu=nil, mem=nil, connectionpooltype=nil, openconnectionpool=nil, connectionpooltimeout=nil, description=nil, proxyzones=nil, proxyversion=nil)
          @ProxyCount = proxycount
          @Cpu = cpu
          @Mem = mem
          @ConnectionPoolType = connectionpooltype
          @OpenConnectionPool = openconnectionpool
          @ConnectionPoolTimeOut = connectionpooltimeout
          @Description = description
          @ProxyZones = proxyzones
          @ProxyVersion = proxyversion
        end

        def deserialize(params)
          @ProxyCount = params['ProxyCount']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @ConnectionPoolType = params['ConnectionPoolType']
          @OpenConnectionPool = params['OpenConnectionPool']
          @ConnectionPoolTimeOut = params['ConnectionPoolTimeOut']
          @Description = params['Description']
          unless params['ProxyZones'].nil?
            @ProxyZones = []
            params['ProxyZones'].each do |i|
              proxyzone_tmp = ProxyZone.new
              proxyzone_tmp.deserialize(i)
              @ProxyZones << proxyzone_tmp
            end
          end
          @ProxyVersion = params['ProxyVersion']
        end
      end

      # 访问代理配置
      class ProxyConfigInfo < TencentCloud::Common::AbstractModel
        # @param ProxyCount: 数据库代理组节点个数。该参数不再建议使用,建议使用ProxyZones
        # @type ProxyCount: Integer
        # @param Cpu: cpu核数
        # @type Cpu: Integer
        # @param Mem: 内存
        # @type Mem: Integer
        # @param Description: 描述说明
        # @type Description: String
        # @param ProxyZones: 数据库节点信息（该参数与ProxyCount需要任选一个输入）
        # @type ProxyZones: Array

        attr_accessor :ProxyCount, :Cpu, :Mem, :Description, :ProxyZones

        def initialize(proxycount=nil, cpu=nil, mem=nil, description=nil, proxyzones=nil)
          @ProxyCount = proxycount
          @Cpu = cpu
          @Mem = mem
          @Description = description
          @ProxyZones = proxyzones
        end

        def deserialize(params)
          @ProxyCount = params['ProxyCount']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @Description = params['Description']
          unless params['ProxyZones'].nil?
            @ProxyZones = []
            params['ProxyZones'].each do |i|
              proxyzone_tmp = ProxyZone.new
              proxyzone_tmp.deserialize(i)
              @ProxyZones << proxyzone_tmp
            end
          end
        end
      end

      # 数据库代理连接池信息
      class ProxyConnectionPoolInfo < TencentCloud::Common::AbstractModel
        # @param ConnectionPoolTimeOut: 连接池保持阈值：单位（秒）
        # @type ConnectionPoolTimeOut: Integer
        # @param OpenConnectionPool: 是否开启了连接池
        # @type OpenConnectionPool: String
        # @param ConnectionPoolType: 连接池类型：SessionConnectionPool（会话级别连接池）
        # @type ConnectionPoolType: String

        attr_accessor :ConnectionPoolTimeOut, :OpenConnectionPool, :ConnectionPoolType

        def initialize(connectionpooltimeout=nil, openconnectionpool=nil, connectionpooltype=nil)
          @ConnectionPoolTimeOut = connectionpooltimeout
          @OpenConnectionPool = openconnectionpool
          @ConnectionPoolType = connectionpooltype
        end

        def deserialize(params)
          @ConnectionPoolTimeOut = params['ConnectionPoolTimeOut']
          @OpenConnectionPool = params['OpenConnectionPool']
          @ConnectionPoolType = params['ConnectionPoolType']
        end
      end

      # 集成集群proxy地址配置
      class ProxyEndPointConfigInfo < TencentCloud::Common::AbstractModel
        # @param UniqueVpcId: 所属VPC网络ID
        # @type UniqueVpcId: String
        # @param UniqueSubnetId: 所属子网ID
        # @type UniqueSubnetId: String
        # @param SecurityGroupIds: 安全组id数组
        # @type SecurityGroupIds: Array
        # @param WeightMode: 权重模式： system-系统分配，custom-自定义
        # @type WeightMode: String
        # @param AutoAddRo: 是否自动添加只读实例，yes-是，no-不自动添加
        # @type AutoAddRo: String
        # @param RwType: 读写属性： READWRITE,READONLY
        # @type RwType: String
        # @param InstanceNameWeights: 权重信息
        # @type InstanceNameWeights: Array

        attr_accessor :UniqueVpcId, :UniqueSubnetId, :SecurityGroupIds, :WeightMode, :AutoAddRo, :RwType, :InstanceNameWeights

        def initialize(uniquevpcid=nil, uniquesubnetid=nil, securitygroupids=nil, weightmode=nil, autoaddro=nil, rwtype=nil, instancenameweights=nil)
          @UniqueVpcId = uniquevpcid
          @UniqueSubnetId = uniquesubnetid
          @SecurityGroupIds = securitygroupids
          @WeightMode = weightmode
          @AutoAddRo = autoaddro
          @RwType = rwtype
          @InstanceNameWeights = instancenameweights
        end

        def deserialize(params)
          @UniqueVpcId = params['UniqueVpcId']
          @UniqueSubnetId = params['UniqueSubnetId']
          @SecurityGroupIds = params['SecurityGroupIds']
          @WeightMode = params['WeightMode']
          @AutoAddRo = params['AutoAddRo']
          @RwType = params['RwType']
          unless params['InstanceNameWeights'].nil?
            @InstanceNameWeights = []
            params['InstanceNameWeights'].each do |i|
              instancenameweight_tmp = InstanceNameWeight.new
              instancenameweight_tmp.deserialize(i)
              @InstanceNameWeights << instancenameweight_tmp
            end
          end
        end
      end

      # 批量proxy接入点配置
      class ProxyEndPointItem < TencentCloud::Common::AbstractModel
        # @param UniqueVpcId: <p>vpc id</p>
        # @type UniqueVpcId: String
        # @param UniqueSubnetId: <p>子网ID</p>
        # @type UniqueSubnetId: String
        # @param SecurityGroupIds: <p>安全组列表</p>
        # @type SecurityGroupIds: Array
        # @param WeightMode: <p>权重模式</p><p>枚举值：</p><ul><li>system： 系统分配</li><li>custom： 自定义</li></ul>
        # @type WeightMode: String
        # @param AutoAddRo: <p>是否自动添加只读实例</p><p>枚举值：</p><ul><li>yes： 是</li><li>no： 否</li></ul>
        # @type AutoAddRo: String
        # @param RwType: <p>读写类型</p><p>枚举值：</p><ul><li>READWRITE： 读写</li><li>READONLY： 只读</li></ul>
        # @type RwType: String
        # @param FailOver: <p>是否开启故障转移</p><p>枚举值：</p><ul><li>yes： 是</li><li>no： 否</li></ul>
        # @type FailOver: String
        # @param ConsistencyTimeOut: <p>一致性超时时间</p>
        # @type ConsistencyTimeOut: Integer
        # @param ConsistencyType: <p>一致性类型。</p><p>枚举值：</p><ul><li>eventual： 最终一致性</li><li>global： 全局一致性</li><li>session： 会话一致性</li></ul><p>仅当 RwType 参数值为 READWRITE 时，才支持设置此项。</p>
        # @type ConsistencyType: String
        # @param TransSplit: <p>是否开启事务拆分。</p><p>开启后，在一个事务中拆分读和写到不同的实例上去执行。</p>
        # @type TransSplit: Boolean
        # @param AccessMode: <p>接入模式</p><p>枚举值：</p><ul><li>nearby： 就近访问</li><li>balance： 均衡分配</li></ul>
        # @type AccessMode: String
        # @param InstanceWeights: <p>实例及权重</p>
        # @type InstanceWeights: Array
        # @param Description: <p>描述信息</p>
        # @type Description: String
        # @param LoadBalanceMode: <p>自动负载模式</p><p>枚举值：</p><ul><li>static： 静态</li><li>dynamic： 自适应</li></ul>
        # @type LoadBalanceMode: String
        # @param OpenConnectionPool: <p>是否开启连接池</p><p>枚举值：</p><ul><li>yes： 打开</li><li>no： 不打开</li></ul>
        # @type OpenConnectionPool: String
        # @param ConnectionPoolType: <p>连接池类型</p><p>枚举值：</p><ul><li>SessionConnectionPool： 会话级连接池</li><li>TransactionConnectionPool： 事务级连接池</li></ul>
        # @type ConnectionPoolType: String
        # @param ConnectionPoolTimeOut: <p>连接池阈值</p>
        # @type ConnectionPoolTimeOut: Integer

        attr_accessor :UniqueVpcId, :UniqueSubnetId, :SecurityGroupIds, :WeightMode, :AutoAddRo, :RwType, :FailOver, :ConsistencyTimeOut, :ConsistencyType, :TransSplit, :AccessMode, :InstanceWeights, :Description, :LoadBalanceMode, :OpenConnectionPool, :ConnectionPoolType, :ConnectionPoolTimeOut

        def initialize(uniquevpcid=nil, uniquesubnetid=nil, securitygroupids=nil, weightmode=nil, autoaddro=nil, rwtype=nil, failover=nil, consistencytimeout=nil, consistencytype=nil, transsplit=nil, accessmode=nil, instanceweights=nil, description=nil, loadbalancemode=nil, openconnectionpool=nil, connectionpooltype=nil, connectionpooltimeout=nil)
          @UniqueVpcId = uniquevpcid
          @UniqueSubnetId = uniquesubnetid
          @SecurityGroupIds = securitygroupids
          @WeightMode = weightmode
          @AutoAddRo = autoaddro
          @RwType = rwtype
          @FailOver = failover
          @ConsistencyTimeOut = consistencytimeout
          @ConsistencyType = consistencytype
          @TransSplit = transsplit
          @AccessMode = accessmode
          @InstanceWeights = instanceweights
          @Description = description
          @LoadBalanceMode = loadbalancemode
          @OpenConnectionPool = openconnectionpool
          @ConnectionPoolType = connectionpooltype
          @ConnectionPoolTimeOut = connectionpooltimeout
        end

        def deserialize(params)
          @UniqueVpcId = params['UniqueVpcId']
          @UniqueSubnetId = params['UniqueSubnetId']
          @SecurityGroupIds = params['SecurityGroupIds']
          @WeightMode = params['WeightMode']
          @AutoAddRo = params['AutoAddRo']
          @RwType = params['RwType']
          @FailOver = params['FailOver']
          @ConsistencyTimeOut = params['ConsistencyTimeOut']
          @ConsistencyType = params['ConsistencyType']
          @TransSplit = params['TransSplit']
          @AccessMode = params['AccessMode']
          unless params['InstanceWeights'].nil?
            @InstanceWeights = []
            params['InstanceWeights'].each do |i|
              proxyinstanceweight_tmp = ProxyInstanceWeight.new
              proxyinstanceweight_tmp.deserialize(i)
              @InstanceWeights << proxyinstanceweight_tmp
            end
          end
          @Description = params['Description']
          @LoadBalanceMode = params['LoadBalanceMode']
          @OpenConnectionPool = params['OpenConnectionPool']
          @ConnectionPoolType = params['ConnectionPoolType']
          @ConnectionPoolTimeOut = params['ConnectionPoolTimeOut']
        end
      end

      # proxy组
      class ProxyGroup < TencentCloud::Common::AbstractModel
        # @param ProxyGroupId: <p>数据库代理组ID</p>
        # @type ProxyGroupId: String
        # @param ProxyNodeCount: <p>数据库代理组节点个数</p>
        # @type ProxyNodeCount: Integer
        # @param Status: <p>数据库代理组状态</p>
        # @type Status: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param CurrentProxyVersion: <p>当前代理版本</p>
        # @type CurrentProxyVersion: String
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param AppId: <p>用户AppId</p>
        # @type AppId: Integer
        # @param OpenRw: <p>读写节点开通数据库代理</p>
        # @type OpenRw: String
        # @param ServerlessGroupId: <p>横弹组ID</p>
        # @type ServerlessGroupId: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String

        attr_accessor :ProxyGroupId, :ProxyNodeCount, :Status, :Region, :Zone, :CurrentProxyVersion, :ClusterId, :AppId, :OpenRw, :ServerlessGroupId, :CreateTime, :UpdateTime

        def initialize(proxygroupid=nil, proxynodecount=nil, status=nil, region=nil, zone=nil, currentproxyversion=nil, clusterid=nil, appid=nil, openrw=nil, serverlessgroupid=nil, createtime=nil, updatetime=nil)
          @ProxyGroupId = proxygroupid
          @ProxyNodeCount = proxynodecount
          @Status = status
          @Region = region
          @Zone = zone
          @CurrentProxyVersion = currentproxyversion
          @ClusterId = clusterid
          @AppId = appid
          @OpenRw = openrw
          @ServerlessGroupId = serverlessgroupid
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @ProxyGroupId = params['ProxyGroupId']
          @ProxyNodeCount = params['ProxyNodeCount']
          @Status = params['Status']
          @Region = params['Region']
          @Zone = params['Zone']
          @CurrentProxyVersion = params['CurrentProxyVersion']
          @ClusterId = params['ClusterId']
          @AppId = params['AppId']
          @OpenRw = params['OpenRw']
          @ServerlessGroupId = params['ServerlessGroupId']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 数据库代理组详细信息
      class ProxyGroupInfo < TencentCloud::Common::AbstractModel
        # @param ProxyGroup: 数据库代理组
        # @type ProxyGroup: :class:`Tencentcloud::Cynosdb.v20190107.models.ProxyGroup`
        # @param ProxyGroupRwInfo: 数据库代理组读写分离信息
        # @type ProxyGroupRwInfo: :class:`Tencentcloud::Cynosdb.v20190107.models.ProxyGroupRwInfo`
        # @param ProxyNodes: 数据库代理节点信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProxyNodes: Array
        # @param ConnectionPool: 数据库代理连接池信息
        # @type ConnectionPool: :class:`Tencentcloud::Cynosdb.v20190107.models.ProxyConnectionPoolInfo`
        # @param NetAddrInfos: 数据库代理网络信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NetAddrInfos: Array
        # @param Tasks: 数据库代理任务集
        # @type Tasks: Array

        attr_accessor :ProxyGroup, :ProxyGroupRwInfo, :ProxyNodes, :ConnectionPool, :NetAddrInfos, :Tasks

        def initialize(proxygroup=nil, proxygrouprwinfo=nil, proxynodes=nil, connectionpool=nil, netaddrinfos=nil, tasks=nil)
          @ProxyGroup = proxygroup
          @ProxyGroupRwInfo = proxygrouprwinfo
          @ProxyNodes = proxynodes
          @ConnectionPool = connectionpool
          @NetAddrInfos = netaddrinfos
          @Tasks = tasks
        end

        def deserialize(params)
          unless params['ProxyGroup'].nil?
            @ProxyGroup = ProxyGroup.new
            @ProxyGroup.deserialize(params['ProxyGroup'])
          end
          unless params['ProxyGroupRwInfo'].nil?
            @ProxyGroupRwInfo = ProxyGroupRwInfo.new
            @ProxyGroupRwInfo.deserialize(params['ProxyGroupRwInfo'])
          end
          unless params['ProxyNodes'].nil?
            @ProxyNodes = []
            params['ProxyNodes'].each do |i|
              proxynodeinfo_tmp = ProxyNodeInfo.new
              proxynodeinfo_tmp.deserialize(i)
              @ProxyNodes << proxynodeinfo_tmp
            end
          end
          unless params['ConnectionPool'].nil?
            @ConnectionPool = ProxyConnectionPoolInfo.new
            @ConnectionPool.deserialize(params['ConnectionPool'])
          end
          unless params['NetAddrInfos'].nil?
            @NetAddrInfos = []
            params['NetAddrInfos'].each do |i|
              netaddr_tmp = NetAddr.new
              netaddr_tmp.deserialize(i)
              @NetAddrInfos << netaddr_tmp
            end
          end
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
        end
      end

      # 数据库代理组读写分离信息
      class ProxyGroupRwInfo < TencentCloud::Common::AbstractModel
        # @param ConsistencyType: <p>一致性类型 eventual-最终一致性,global-全局一致性,session-会话一致性</p>
        # @type ConsistencyType: String
        # @param ConsistencyTimeOut: <p>一致性超时时间</p>
        # @type ConsistencyTimeOut: Integer
        # @param WeightMode: <p>权重模式 system-系统分配，custom-自定义</p>
        # @type WeightMode: String
        # @param FailOver: <p>是否开启故障转移</p>
        # @type FailOver: String
        # @param AutoAddRo: <p>是否自动添加只读实例，yes-是，no-不自动添加</p>
        # @type AutoAddRo: String
        # @param InstanceWeights: <p>实例权重数组</p>
        # @type InstanceWeights: Array
        # @param OpenRw: <p>是否开通读写节点</p><p>枚举值：</p><ul><li>yes： 是</li><li>no： 否</li></ul>
        # @type OpenRw: String
        # @param RwType: <p>读写属性，可选值：READWRITE,READONLY</p>
        # @type RwType: String
        # @param TransSplit: <p>事务拆分</p>
        # @type TransSplit: Boolean
        # @param AccessMode: <p>连接模式，可选值：balance，nearby</p>
        # @type AccessMode: String
        # @param ApNodeAsRoNode: <p>是否将libra节点当作普通RO节点</p>
        # @type ApNodeAsRoNode: Boolean
        # @param ApQueryToOtherNode: <p>libra节点故障，是否转发给其他节点</p>
        # @type ApQueryToOtherNode: Boolean
        # @param LoadBalanceMode: <p>自动负载</p><p>枚举值：</p><ul><li>static： 静态负载</li><li>dynamic： 动态负载</li></ul>
        # @type LoadBalanceMode: String
        # @param TransAllSplit: <p>是否开启事务全拆分。在一个事务中将事务写前和写后的读拆分到不同的实例上去执行。</p>
        # @type TransAllSplit: Boolean

        attr_accessor :ConsistencyType, :ConsistencyTimeOut, :WeightMode, :FailOver, :AutoAddRo, :InstanceWeights, :OpenRw, :RwType, :TransSplit, :AccessMode, :ApNodeAsRoNode, :ApQueryToOtherNode, :LoadBalanceMode, :TransAllSplit

        def initialize(consistencytype=nil, consistencytimeout=nil, weightmode=nil, failover=nil, autoaddro=nil, instanceweights=nil, openrw=nil, rwtype=nil, transsplit=nil, accessmode=nil, apnodeasronode=nil, apquerytoothernode=nil, loadbalancemode=nil, transallsplit=nil)
          @ConsistencyType = consistencytype
          @ConsistencyTimeOut = consistencytimeout
          @WeightMode = weightmode
          @FailOver = failover
          @AutoAddRo = autoaddro
          @InstanceWeights = instanceweights
          @OpenRw = openrw
          @RwType = rwtype
          @TransSplit = transsplit
          @AccessMode = accessmode
          @ApNodeAsRoNode = apnodeasronode
          @ApQueryToOtherNode = apquerytoothernode
          @LoadBalanceMode = loadbalancemode
          @TransAllSplit = transallsplit
        end

        def deserialize(params)
          @ConsistencyType = params['ConsistencyType']
          @ConsistencyTimeOut = params['ConsistencyTimeOut']
          @WeightMode = params['WeightMode']
          @FailOver = params['FailOver']
          @AutoAddRo = params['AutoAddRo']
          unless params['InstanceWeights'].nil?
            @InstanceWeights = []
            params['InstanceWeights'].each do |i|
              proxyinstanceweight_tmp = ProxyInstanceWeight.new
              proxyinstanceweight_tmp.deserialize(i)
              @InstanceWeights << proxyinstanceweight_tmp
            end
          end
          @OpenRw = params['OpenRw']
          @RwType = params['RwType']
          @TransSplit = params['TransSplit']
          @AccessMode = params['AccessMode']
          @ApNodeAsRoNode = params['ApNodeAsRoNode']
          @ApQueryToOtherNode = params['ApQueryToOtherNode']
          @LoadBalanceMode = params['LoadBalanceMode']
          @TransAllSplit = params['TransAllSplit']
        end
      end

      # 数据库代理，读写分离实例权重
      class ProxyInstanceWeight < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例Id
        # @type InstanceId: String
        # @param Weight: 实例权重
        # @type Weight: Integer

        attr_accessor :InstanceId, :Weight

        def initialize(instanceid=nil, weight=nil)
          @InstanceId = instanceid
          @Weight = weight
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Weight = params['Weight']
        end
      end

      # 数据库代理组节点
      class ProxyNodeInfo < TencentCloud::Common::AbstractModel
        # @param ProxyNodeId: <p>数据库代理节点ID</p>
        # @type ProxyNodeId: String
        # @param ProxyNodeConnections: <p>节点当前连接数, DescribeProxyNodes接口此字段值不返回</p>
        # @type ProxyNodeConnections: Integer
        # @param Cpu: <p>数据库代理节点cpu</p>
        # @type Cpu: Integer
        # @param Mem: <p>数据库代理节点内存</p>
        # @type Mem: Integer
        # @param Status: <p>数据库代理节点状态</p>
        # @type Status: String
        # @param ProxyGroupId: <p>数据库代理组ID</p>
        # @type ProxyGroupId: String
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param AppId: <p>用户AppID</p>
        # @type AppId: Integer
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param OssProxyNodeName: <p>数据库代理节点名字</p>
        # @type OssProxyNodeName: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String

        attr_accessor :ProxyNodeId, :ProxyNodeConnections, :Cpu, :Mem, :Status, :ProxyGroupId, :ClusterId, :AppId, :Region, :Zone, :OssProxyNodeName, :CreateTime, :UpdateTime

        def initialize(proxynodeid=nil, proxynodeconnections=nil, cpu=nil, mem=nil, status=nil, proxygroupid=nil, clusterid=nil, appid=nil, region=nil, zone=nil, ossproxynodename=nil, createtime=nil, updatetime=nil)
          @ProxyNodeId = proxynodeid
          @ProxyNodeConnections = proxynodeconnections
          @Cpu = cpu
          @Mem = mem
          @Status = status
          @ProxyGroupId = proxygroupid
          @ClusterId = clusterid
          @AppId = appid
          @Region = region
          @Zone = zone
          @OssProxyNodeName = ossproxynodename
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @ProxyNodeId = params['ProxyNodeId']
          @ProxyNodeConnections = params['ProxyNodeConnections']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @Status = params['Status']
          @ProxyGroupId = params['ProxyGroupId']
          @ClusterId = params['ClusterId']
          @AppId = params['AppId']
          @Region = params['Region']
          @Zone = params['Zone']
          @OssProxyNodeName = params['OssProxyNodeName']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 数据库代理规格
      class ProxySpec < TencentCloud::Common::AbstractModel
        # @param Cpu: 数据库代理cpu核数
        # @type Cpu: Integer
        # @param Mem: 数据库代理内存
        # @type Mem: Integer

        attr_accessor :Cpu, :Mem

        def initialize(cpu=nil, mem=nil)
          @Cpu = cpu
          @Mem = mem
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Mem = params['Mem']
        end
      end

      # TDSQL-C MySQL支持的proxy版本信息
      class ProxyVersionInfo < TencentCloud::Common::AbstractModel
        # @param ProxyVersion: proxy版本号
        # @type ProxyVersion: String
        # @param ProxyVersionType: 版本描述：GA:稳定版  BETA:尝鲜版，DEPRECATED:过旧，
        # @type ProxyVersionType: String

        attr_accessor :ProxyVersion, :ProxyVersionType

        def initialize(proxyversion=nil, proxyversiontype=nil)
          @ProxyVersion = proxyversion
          @ProxyVersionType = proxyversiontype
        end

        def deserialize(params)
          @ProxyVersion = params['ProxyVersion']
          @ProxyVersionType = params['ProxyVersionType']
        end
      end

      # proxy节点可用区内个数
      class ProxyZone < TencentCloud::Common::AbstractModel
        # @param ProxyNodeZone: proxy节点可用区
        # @type ProxyNodeZone: String
        # @param ProxyNodeCount: proxy节点数量
        # @type ProxyNodeCount: Integer

        attr_accessor :ProxyNodeZone, :ProxyNodeCount

        def initialize(proxynodezone=nil, proxynodecount=nil)
          @ProxyNodeZone = proxynodezone
          @ProxyNodeCount = proxynodecount
        end

        def deserialize(params)
          @ProxyNodeZone = params['ProxyNodeZone']
          @ProxyNodeCount = params['ProxyNodeCount']
        end
      end

      # 数据库代理规格
      class ProxyZoneStockInfo < TencentCloud::Common::AbstractModel
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param CpuStock: <p>CPU库存</p><p>该字段不作为发货是否有资源的判断标准，资源请参考CheckProxyStockInfos</p>
        # @type CpuStock: Integer
        # @param MemStock: <p>内存库存</p><p>该字段不作为发货是否有资源的判断标准，资源请参考CheckProxyStockInfos</p>
        # @type MemStock: Integer

        attr_accessor :Region, :Zone, :CpuStock, :MemStock

        def initialize(region=nil, zone=nil, cpustock=nil, memstock=nil)
          @Region = region
          @Zone = zone
          @CpuStock = cpustock
          @MemStock = memstock
        end

        def deserialize(params)
          @Region = params['Region']
          @Zone = params['Zone']
          @CpuStock = params['CpuStock']
          @MemStock = params['MemStock']
        end
      end

      # 查询过滤器。用于 DescribeClusterAndInstances 接口的过滤条件。
      class QueryFilter < TencentCloud::Common::AbstractModel
        # @param Values: 字段值列表，与 Names 一一对应。InstanceId/ClusterId 为精确匹配，InstanceName 默认模糊匹配
        # @type Values: Array
        # @param Names: 搜索字段名称列表，仅支持以下 3 个字段（不区分大小写，多个值为 OR 关系）：ClusterId（按集群 ID 过滤，精确匹配）、InstanceId（按实例 ID 反查所属集群）、InstanceName（按实例名称反查所属集群，默认 LIKE 模糊匹配，ExactMatch=true 时精确匹配）。InstanceId 与 InstanceName 同时传入时取交集（AND 语义）。
        # @type Names: Array
        # @param ExactMatch: 是否精确匹配。仅对 InstanceName 生效：true 精确匹配，false（默认）LIKE 模糊匹配。
        # @type ExactMatch: Boolean
        # @param Name: 搜索字段名称（单个字段模式，与 Names 二选一）。支持：ClusterId、InstanceId、InstanceName
        # @type Name: String
        # @param Operator: 操作符（预留字段，当前未启用）。可选值：>、>=、!=、=、<、<=
        # @type Operator: String

        attr_accessor :Values, :Names, :ExactMatch, :Name, :Operator
        extend Gem::Deprecate
        deprecate :Operator, :none, 2026, 12
        deprecate :Operator=, :none, 2026, 12

        def initialize(values=nil, names=nil, exactmatch=nil, name=nil, operator=nil)
          @Values = values
          @Names = names
          @ExactMatch = exactmatch
          @Name = name
          @Operator = operator
        end

        def deserialize(params)
          @Values = params['Values']
          @Names = params['Names']
          @ExactMatch = params['ExactMatch']
          @Name = params['Name']
          @Operator = params['Operator']
        end
      end

      # 查询参数过滤器
      class QueryParamFilter < TencentCloud::Common::AbstractModel
        # @param Names: 搜索字段，目前支持：ProxyGroupId
        # @type Names: Array
        # @param Values: 搜索字符串
        # @type Values: Array
        # @param ExactMatch: 是否精确匹配
        # @type ExactMatch: Boolean

        attr_accessor :Names, :Values, :ExactMatch

        def initialize(names=nil, values=nil, exactmatch=nil)
          @Names = names
          @Values = values
          @ExactMatch = exactmatch
        end

        def deserialize(params)
          @Names = params['Names']
          @Values = params['Values']
          @ExactMatch = params['ExactMatch']
        end
      end

      # 模糊查询过滤器
      class QuerySimpleFilter < TencentCloud::Common::AbstractModel
        # @param Names: 字段名称
        # @type Names: Array
        # @param Values: 字段值
        # @type Values: Array
        # @param ExactMatch: 模糊匹配，true-是，false否
        # @type ExactMatch: Boolean

        attr_accessor :Names, :Values, :ExactMatch

        def initialize(names=nil, values=nil, exactmatch=nil)
          @Names = names
          @Values = values
          @ExactMatch = exactmatch
        end

        def deserialize(params)
          @Names = params['Names']
          @Values = params['Values']
          @ExactMatch = params['ExactMatch']
        end
      end

      # redo日志详情
      class RedoLogItem < TencentCloud::Common::AbstractModel
        # @param FileName: <p>文件名</p>
        # @type FileName: String
        # @param FileSize: <p>文件大小</p>
        # @type FileSize: Integer
        # @param BackupTime: <p>备份时间</p>
        # @type BackupTime: String
        # @param RedoLogId: <p>redoLogId</p>
        # @type RedoLogId: Integer
        # @param RedoCrossRegions: <p>跨地域信息</p>
        # @type RedoCrossRegions: Array
        # @param Status: <p>状态</p>
        # @type Status: String
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: String
        # @param FinishTime: <p>完成时间</p>
        # @type FinishTime: String
        # @param VaultInfos: <p>保险箱信息</p>
        # @type VaultInfos: Array
        # @param CopyStatus: <p>备份投递状态</p>
        # @type CopyStatus: String
        # @param EncryptKeyId: <p>加密秘钥key</p>
        # @type EncryptKeyId: String
        # @param EncryptRegion: <p>加密秘钥地域</p>
        # @type EncryptRegion: String

        attr_accessor :FileName, :FileSize, :BackupTime, :RedoLogId, :RedoCrossRegions, :Status, :StartTime, :FinishTime, :VaultInfos, :CopyStatus, :EncryptKeyId, :EncryptRegion

        def initialize(filename=nil, filesize=nil, backuptime=nil, redologid=nil, redocrossregions=nil, status=nil, starttime=nil, finishtime=nil, vaultinfos=nil, copystatus=nil, encryptkeyid=nil, encryptregion=nil)
          @FileName = filename
          @FileSize = filesize
          @BackupTime = backuptime
          @RedoLogId = redologid
          @RedoCrossRegions = redocrossregions
          @Status = status
          @StartTime = starttime
          @FinishTime = finishtime
          @VaultInfos = vaultinfos
          @CopyStatus = copystatus
          @EncryptKeyId = encryptkeyid
          @EncryptRegion = encryptregion
        end

        def deserialize(params)
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @BackupTime = params['BackupTime']
          @RedoLogId = params['RedoLogId']
          unless params['RedoCrossRegions'].nil?
            @RedoCrossRegions = []
            params['RedoCrossRegions'].each do |i|
              backupregionandids_tmp = BackupRegionAndIds.new
              backupregionandids_tmp.deserialize(i)
              @RedoCrossRegions << backupregionandids_tmp
            end
          end
          @Status = params['Status']
          @StartTime = params['StartTime']
          @FinishTime = params['FinishTime']
          unless params['VaultInfos'].nil?
            @VaultInfos = []
            params['VaultInfos'].each do |i|
              vaultinfo_tmp = VaultInfo.new
              vaultinfo_tmp.deserialize(i)
              @VaultInfos << vaultinfo_tmp
            end
          end
          @CopyStatus = params['CopyStatus']
          @EncryptKeyId = params['EncryptKeyId']
          @EncryptRegion = params['EncryptRegion']
        end
      end

      # RefundResourcePackage请求参数结构体
      class RefundResourcePackageRequest < TencentCloud::Common::AbstractModel
        # @param PackageId: 资源包唯一ID
        # @type PackageId: String

        attr_accessor :PackageId

        def initialize(packageid=nil)
          @PackageId = packageid
        end

        def deserialize(params)
          @PackageId = params['PackageId']
        end
      end

      # RefundResourcePackage返回参数结构体
      class RefundResourcePackageResponse < TencentCloud::Common::AbstractModel
        # @param DealNames: 每个物品对应一个dealName，业务需要根据dealName保证发货接口幂等
        # @type DealNames: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealNames, :RequestId

        def initialize(dealnames=nil, requestid=nil)
          @DealNames = dealnames
          @RequestId = requestid
        end

        def deserialize(params)
          @DealNames = params['DealNames']
          @RequestId = params['RequestId']
        end
      end

      # 该地域实例规格信息
      class RegionInstanceSpecInfo < TencentCloud::Common::AbstractModel
        # @param Cpu: cpu核数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cpu: Integer
        # @param Memory: 内存大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Memory: Integer
        # @param MinStorageSize: 最小存储大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MinStorageSize: Integer
        # @param MaxStorageSize: 最大存储大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxStorageSize: Integer
        # @param HasStock: 是否有库存
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HasStock: Boolean
        # @param InstanceType: 实例类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceType: String
        # @param StorageType: 存储类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: String
        # @param MinReplicaNum: 最小副本数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MinReplicaNum: Integer
        # @param MaxReplicaNum: 最大副本数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxReplicaNum: Integer
        # @param ZoneStockInfos: 可用区库存信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneStockInfos: Array

        attr_accessor :Cpu, :Memory, :MinStorageSize, :MaxStorageSize, :HasStock, :InstanceType, :StorageType, :MinReplicaNum, :MaxReplicaNum, :ZoneStockInfos

        def initialize(cpu=nil, memory=nil, minstoragesize=nil, maxstoragesize=nil, hasstock=nil, instancetype=nil, storagetype=nil, minreplicanum=nil, maxreplicanum=nil, zonestockinfos=nil)
          @Cpu = cpu
          @Memory = memory
          @MinStorageSize = minstoragesize
          @MaxStorageSize = maxstoragesize
          @HasStock = hasstock
          @InstanceType = instancetype
          @StorageType = storagetype
          @MinReplicaNum = minreplicanum
          @MaxReplicaNum = maxreplicanum
          @ZoneStockInfos = zonestockinfos
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @MinStorageSize = params['MinStorageSize']
          @MaxStorageSize = params['MaxStorageSize']
          @HasStock = params['HasStock']
          @InstanceType = params['InstanceType']
          @StorageType = params['StorageType']
          @MinReplicaNum = params['MinReplicaNum']
          @MaxReplicaNum = params['MaxReplicaNum']
          unless params['ZoneStockInfos'].nil?
            @ZoneStockInfos = []
            params['ZoneStockInfos'].each do |i|
              zonestockinfo4libra_tmp = ZoneStockInfo4Libra.new
              zonestockinfo4libra_tmp.deserialize(i)
              @ZoneStockInfos << zonestockinfo4libra_tmp
            end
          end
        end
      end

      # ReloadBalanceProxyNode请求参数结构体
      class ReloadBalanceProxyNodeRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ProxyGroupId: 数据库代理组ID
        # @type ProxyGroupId: String

        attr_accessor :ClusterId, :ProxyGroupId

        def initialize(clusterid=nil, proxygroupid=nil)
          @ClusterId = clusterid
          @ProxyGroupId = proxygroupid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ProxyGroupId = params['ProxyGroupId']
        end
      end

      # ReloadBalanceProxyNode返回参数结构体
      class ReloadBalanceProxyNodeResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步流程ID
        # @type FlowId: Integer
        # @param TaskId: 异步任务ID
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # RemoveClusterSlaveZone请求参数结构体
      class RemoveClusterSlaveZoneRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param SlaveZone: <p>备可用区</p>
        # @type SlaveZone: String

        attr_accessor :ClusterId, :SlaveZone

        def initialize(clusterid=nil, slavezone=nil)
          @ClusterId = clusterid
          @SlaveZone = slavezone
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @SlaveZone = params['SlaveZone']
        end
      end

      # RemoveClusterSlaveZone返回参数结构体
      class RemoveClusterSlaveZoneResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步FlowId</p>
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # RenewClusters请求参数结构体
      class RenewClustersRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param TimeSpan: 续费时长
        # @type TimeSpan: Float
        # @param TimeUnit: 时间单位 y,m,d,h,i,s
        # @type TimeUnit: String
        # @param DealMode: 交易模式 0-下单并支付 1-下单
        # @type DealMode: Integer

        attr_accessor :ClusterId, :TimeSpan, :TimeUnit, :DealMode

        def initialize(clusterid=nil, timespan=nil, timeunit=nil, dealmode=nil)
          @ClusterId = clusterid
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @DealMode = dealmode
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @DealMode = params['DealMode']
        end
      end

      # RenewClusters返回参数结构体
      class RenewClustersResponse < TencentCloud::Common::AbstractModel
        # @param BigDealIds: 预付费总订单号
        # @type BigDealIds: Array
        # @param DealNames: 退款订单号
        # @type DealNames: Array
        # @param TranId: 冻结流水，一次开通一个冻结流水
        # @type TranId: String
        # @param ResourceIds: 每个订单号对应的发货资源id列表
        # @type ResourceIds: Array
        # @param ClusterIds: 集群id列表
        # @type ClusterIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigDealIds, :DealNames, :TranId, :ResourceIds, :ClusterIds, :RequestId

        def initialize(bigdealids=nil, dealnames=nil, tranid=nil, resourceids=nil, clusterids=nil, requestid=nil)
          @BigDealIds = bigdealids
          @DealNames = dealnames
          @TranId = tranid
          @ResourceIds = resourceids
          @ClusterIds = clusterids
          @RequestId = requestid
        end

        def deserialize(params)
          @BigDealIds = params['BigDealIds']
          @DealNames = params['DealNames']
          @TranId = params['TranId']
          @ResourceIds = params['ResourceIds']
          @ClusterIds = params['ClusterIds']
          @RequestId = params['RequestId']
        end
      end

      # RenewLibraDBClusters请求参数结构体
      class RenewLibraDBClustersRequest < TencentCloud::Common::AbstractModel
        # @param TimeSpan: 时间间隔
        # @type TimeSpan: Integer
        # @param TimeUnit: 时间单位
        # @type TimeUnit: String
        # @param ClusterId: 分析集群 ID
        # @type ClusterId: String
        # @param DealMode: 订单模式
        # @type DealMode: Integer

        attr_accessor :TimeSpan, :TimeUnit, :ClusterId, :DealMode

        def initialize(timespan=nil, timeunit=nil, clusterid=nil, dealmode=nil)
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @ClusterId = clusterid
          @DealMode = dealmode
        end

        def deserialize(params)
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @ClusterId = params['ClusterId']
          @DealMode = params['DealMode']
        end
      end

      # RenewLibraDBClusters返回参数结构体
      class RenewLibraDBClustersResponse < TencentCloud::Common::AbstractModel
        # @param BigDealIds: 预付费总订单号
        # @type BigDealIds: Array
        # @param TranId: 冻结流水
        # @type TranId: String
        # @param DealNames: 订单名称
        # @type DealNames: Array
        # @param ResourceIds: 资源id
        # @type ResourceIds: Array
        # @param ClusterIds: 集群id
        # @type ClusterIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigDealIds, :TranId, :DealNames, :ResourceIds, :ClusterIds, :RequestId

        def initialize(bigdealids=nil, tranid=nil, dealnames=nil, resourceids=nil, clusterids=nil, requestid=nil)
          @BigDealIds = bigdealids
          @TranId = tranid
          @DealNames = dealnames
          @ResourceIds = resourceids
          @ClusterIds = clusterids
          @RequestId = requestid
        end

        def deserialize(params)
          @BigDealIds = params['BigDealIds']
          @TranId = params['TranId']
          @DealNames = params['DealNames']
          @ResourceIds = params['ResourceIds']
          @ClusterIds = params['ClusterIds']
          @RequestId = params['RequestId']
        end
      end

      # ReplayInstanceAuditLog请求参数结构体
      class ReplayInstanceAuditLogRequest < TencentCloud::Common::AbstractModel
        # @param SourceClusterId: 源集群id
        # @type SourceClusterId: String
        # @param SourceInstanceId: 源实例id
        # @type SourceInstanceId: String
        # @param TargetClusterId: 目标集群id
        # 目标集群必须为原始集群三天内克隆出的集群。
        # @type TargetClusterId: String
        # @param TargetInstanceId: 目标实例id
        # @type TargetInstanceId: String
        # @param TargetUserName: 用户名.需要host为%的用户名
        # @type TargetUserName: String
        # @param TargetPassword: 密码
        # @type TargetPassword: String
        # @param StartTime: 开始时间。时间格式为：yyyy-DD-mm hh:mm:ss
        # @type StartTime: String
        # @param EndTime: 结束时间。时间格式为：yyyy-DD-mm hh:mm:ss
        # @type EndTime: String

        attr_accessor :SourceClusterId, :SourceInstanceId, :TargetClusterId, :TargetInstanceId, :TargetUserName, :TargetPassword, :StartTime, :EndTime

        def initialize(sourceclusterid=nil, sourceinstanceid=nil, targetclusterid=nil, targetinstanceid=nil, targetusername=nil, targetpassword=nil, starttime=nil, endtime=nil)
          @SourceClusterId = sourceclusterid
          @SourceInstanceId = sourceinstanceid
          @TargetClusterId = targetclusterid
          @TargetInstanceId = targetinstanceid
          @TargetUserName = targetusername
          @TargetPassword = targetpassword
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @SourceClusterId = params['SourceClusterId']
          @SourceInstanceId = params['SourceInstanceId']
          @TargetClusterId = params['TargetClusterId']
          @TargetInstanceId = params['TargetInstanceId']
          @TargetUserName = params['TargetUserName']
          @TargetPassword = params['TargetPassword']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # ReplayInstanceAuditLog返回参数结构体
      class ReplayInstanceAuditLogResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务id
        # @type TaskId: Integer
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

      # 分析引擎同步对象
      class ReplicationObject < TencentCloud::Common::AbstractModel
        # @param SrcInstanceType: 源端实例类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SrcInstanceType: String
        # @param SrcClusterId: 源端集群Id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SrcClusterId: String
        # @param SrcInstanceId: 源端实例ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SrcInstanceId: String
        # @param ReplicationJobId: 复制任务ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReplicationJobId: String
        # @param MigrateObjects: 同步对象详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MigrateObjects: :class:`Tencentcloud::Cynosdb.v20190107.models.MigrateOpt`

        attr_accessor :SrcInstanceType, :SrcClusterId, :SrcInstanceId, :ReplicationJobId, :MigrateObjects

        def initialize(srcinstancetype=nil, srcclusterid=nil, srcinstanceid=nil, replicationjobid=nil, migrateobjects=nil)
          @SrcInstanceType = srcinstancetype
          @SrcClusterId = srcclusterid
          @SrcInstanceId = srcinstanceid
          @ReplicationJobId = replicationjobid
          @MigrateObjects = migrateobjects
        end

        def deserialize(params)
          @SrcInstanceType = params['SrcInstanceType']
          @SrcClusterId = params['SrcClusterId']
          @SrcInstanceId = params['SrcInstanceId']
          @ReplicationJobId = params['ReplicationJobId']
          unless params['MigrateObjects'].nil?
            @MigrateObjects = MigrateOpt.new
            @MigrateObjects.deserialize(params['MigrateObjects'])
          end
        end
      end

      # ResetAccountPassword请求参数结构体
      class ResetAccountPasswordRequest < TencentCloud::Common::AbstractModel
        # @param AccountName: 数据库账号名
        # @type AccountName: String
        # @param AccountPassword: 数据库账号新密码
        # @type AccountPassword: String
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param Host: 主机，不填默认为"%"
        # @type Host: String

        attr_accessor :AccountName, :AccountPassword, :ClusterId, :Host

        def initialize(accountname=nil, accountpassword=nil, clusterid=nil, host=nil)
          @AccountName = accountname
          @AccountPassword = accountpassword
          @ClusterId = clusterid
          @Host = host
        end

        def deserialize(params)
          @AccountName = params['AccountName']
          @AccountPassword = params['AccountPassword']
          @ClusterId = params['ClusterId']
          @Host = params['Host']
        end
      end

      # ResetAccountPassword返回参数结构体
      class ResetAccountPasswordResponse < TencentCloud::Common::AbstractModel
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

      # ResetLibraDBClusterAccountPassword请求参数结构体
      class ResetLibraDBClusterAccountPasswordRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 分析集群 ID
        # @type ClusterId: String
        # @param AccountPassword: 密码
        # @type AccountPassword: String
        # @param AccountName: 账号
        # @type AccountName: String
        # @param EncryptMethod: 加密方式
        # @type EncryptMethod: String
        # @param Host: 主机
        # @type Host: String

        attr_accessor :ClusterId, :AccountPassword, :AccountName, :EncryptMethod, :Host

        def initialize(clusterid=nil, accountpassword=nil, accountname=nil, encryptmethod=nil, host=nil)
          @ClusterId = clusterid
          @AccountPassword = accountpassword
          @AccountName = accountname
          @EncryptMethod = encryptmethod
          @Host = host
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @AccountPassword = params['AccountPassword']
          @AccountName = params['AccountName']
          @EncryptMethod = params['EncryptMethod']
          @Host = params['Host']
        end
      end

      # ResetLibraDBClusterAccountPassword返回参数结构体
      class ResetLibraDBClusterAccountPasswordResponse < TencentCloud::Common::AbstractModel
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

      # 资源包信息
      class ResourcePackage < TencentCloud::Common::AbstractModel
        # @param PackageId: 资源包的唯一ID
        # @type PackageId: String
        # @param PackageType: 资源包类型：CCU：计算资源包
        # DISK：存储资源包
        # @type PackageType: String
        # @param DeductionPriority: 当前资源包绑定在当前实例下的抵扣优先级
        # @type DeductionPriority: Integer

        attr_accessor :PackageId, :PackageType, :DeductionPriority

        def initialize(packageid=nil, packagetype=nil, deductionpriority=nil)
          @PackageId = packageid
          @PackageType = packagetype
          @DeductionPriority = deductionpriority
        end

        def deserialize(params)
          @PackageId = params['PackageId']
          @PackageType = params['PackageType']
          @DeductionPriority = params['DeductionPriority']
        end
      end

      # RestartInstance请求参数结构体
      class RestartInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # RestartInstance返回参数结构体
      class RestartInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步任务id
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # RestartLibraDBInstance请求参数结构体
      class RestartLibraDBInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 只读分析引擎实例 ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # RestartLibraDBInstance返回参数结构体
      class RestartLibraDBInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步任务id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # ResumeServerless请求参数结构体
      class ResumeServerlessRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # ResumeServerless返回参数结构体
      class ResumeServerlessResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步流程ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # RevokeAccountPrivileges请求参数结构体
      class RevokeAccountPrivilegesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Account: 账号信息
        # @type Account: :class:`Tencentcloud::Cynosdb.v20190107.models.InputAccount`
        # @param DbTablePrivileges: 数据库表权限数组
        # @type DbTablePrivileges: Array
        # @param DbTables: 数据库表信息
        # @type DbTables: Array

        attr_accessor :ClusterId, :Account, :DbTablePrivileges, :DbTables

        def initialize(clusterid=nil, account=nil, dbtableprivileges=nil, dbtables=nil)
          @ClusterId = clusterid
          @Account = account
          @DbTablePrivileges = dbtableprivileges
          @DbTables = dbtables
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Account'].nil?
            @Account = InputAccount.new
            @Account.deserialize(params['Account'])
          end
          @DbTablePrivileges = params['DbTablePrivileges']
          unless params['DbTables'].nil?
            @DbTables = []
            params['DbTables'].each do |i|
              dbtable_tmp = DbTable.new
              dbtable_tmp.deserialize(i)
              @DbTables << dbtable_tmp
            end
          end
        end
      end

      # RevokeAccountPrivileges返回参数结构体
      class RevokeAccountPrivilegesResponse < TencentCloud::Common::AbstractModel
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

      # 只读实例地址
      class RoAddr < TencentCloud::Common::AbstractModel
        # @param IP: IP地址
        # @type IP: String
        # @param Port: 端口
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

      # RollBackCluster请求参数结构体
      class RollBackClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param RollbackStrategy: <p>回档策略 timeRollback-按时间点回档 snapRollback-按备份文件回档</p>
        # @type RollbackStrategy: String
        # @param RollbackId: <p>备份文件ID。<br>回档策略为按备份文件回档时必填。</p>
        # @type RollbackId: Integer
        # @param ExpectTime: <p>期望回档时间。<br>回档策略为timeRollback按时间点回档时必填。</p>
        # @type ExpectTime: String
        # @param ExpectTimeThresh: <p>期望阈值（已废弃）</p>
        # @type ExpectTimeThresh: Integer
        # @param RollbackDatabases: <p>回档数据库列表</p>
        # @type RollbackDatabases: Array
        # @param RollbackTables: <p>回档数据库表列表</p>
        # @type RollbackTables: Array
        # @param RollbackMode: <p>按时间点回档模式，full: 普通; db: 快速; table: 极速  （默认是普通）</p>
        # @type RollbackMode: String
        # @param VaultId: <p>保险箱id</p>
        # @type VaultId: String

        attr_accessor :ClusterId, :RollbackStrategy, :RollbackId, :ExpectTime, :ExpectTimeThresh, :RollbackDatabases, :RollbackTables, :RollbackMode, :VaultId

        def initialize(clusterid=nil, rollbackstrategy=nil, rollbackid=nil, expecttime=nil, expecttimethresh=nil, rollbackdatabases=nil, rollbacktables=nil, rollbackmode=nil, vaultid=nil)
          @ClusterId = clusterid
          @RollbackStrategy = rollbackstrategy
          @RollbackId = rollbackid
          @ExpectTime = expecttime
          @ExpectTimeThresh = expecttimethresh
          @RollbackDatabases = rollbackdatabases
          @RollbackTables = rollbacktables
          @RollbackMode = rollbackmode
          @VaultId = vaultid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @RollbackStrategy = params['RollbackStrategy']
          @RollbackId = params['RollbackId']
          @ExpectTime = params['ExpectTime']
          @ExpectTimeThresh = params['ExpectTimeThresh']
          unless params['RollbackDatabases'].nil?
            @RollbackDatabases = []
            params['RollbackDatabases'].each do |i|
              rollbackdatabase_tmp = RollbackDatabase.new
              rollbackdatabase_tmp.deserialize(i)
              @RollbackDatabases << rollbackdatabase_tmp
            end
          end
          unless params['RollbackTables'].nil?
            @RollbackTables = []
            params['RollbackTables'].each do |i|
              rollbacktable_tmp = RollbackTable.new
              rollbacktable_tmp.deserialize(i)
              @RollbackTables << rollbacktable_tmp
            end
          end
          @RollbackMode = params['RollbackMode']
          @VaultId = params['VaultId']
        end
      end

      # RollBackCluster返回参数结构体
      class RollBackClusterResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: Integer
        # @param FlowId: <p>异步任务流ID</p>
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :FlowId, :RequestId

        def initialize(taskid=nil, flowid=nil, requestid=nil)
          @TaskId = taskid
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # 回档任务信息
      class RollbackData < TencentCloud::Common::AbstractModel
        # @param Cpu: 实例CPU
        # @type Cpu: Integer
        # @param Memory: 实例内存
        # @type Memory: Integer
        # @param StorageLimit: 集群存储上限
        # @type StorageLimit: Integer
        # @param OriginalClusterId: 原集群id
        # @type OriginalClusterId: String
        # @param OriginalClusterName: 原集群名
        # @type OriginalClusterName: String
        # @param RollbackStrategy: 回档方式
        # @type RollbackStrategy: String
        # @param SnapshotTime: 快照时间
        # @type SnapshotTime: String
        # @param MinCpu: 回档到 Serverless 集群时最小 CPU
        # @type MinCpu: Integer
        # @param MaxCpu: 回档到 Serverless 集群时最大 CPU
        # @type MaxCpu: Integer
        # @param SnapShotId: 快照ID
        # @type SnapShotId: Integer
        # @param RollbackDatabases: 回档数据库
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RollbackDatabases: Array
        # @param RollbackTables: 回档数据表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RollbackTables: Array
        # @param BackupFileName: 备份文件名称
        # @type BackupFileName: String
        # @param RollbackProcess: 回档进程
        # @type RollbackProcess: :class:`Tencentcloud::Cynosdb.v20190107.models.RollbackProcessInfo`

        attr_accessor :Cpu, :Memory, :StorageLimit, :OriginalClusterId, :OriginalClusterName, :RollbackStrategy, :SnapshotTime, :MinCpu, :MaxCpu, :SnapShotId, :RollbackDatabases, :RollbackTables, :BackupFileName, :RollbackProcess

        def initialize(cpu=nil, memory=nil, storagelimit=nil, originalclusterid=nil, originalclustername=nil, rollbackstrategy=nil, snapshottime=nil, mincpu=nil, maxcpu=nil, snapshotid=nil, rollbackdatabases=nil, rollbacktables=nil, backupfilename=nil, rollbackprocess=nil)
          @Cpu = cpu
          @Memory = memory
          @StorageLimit = storagelimit
          @OriginalClusterId = originalclusterid
          @OriginalClusterName = originalclustername
          @RollbackStrategy = rollbackstrategy
          @SnapshotTime = snapshottime
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @SnapShotId = snapshotid
          @RollbackDatabases = rollbackdatabases
          @RollbackTables = rollbacktables
          @BackupFileName = backupfilename
          @RollbackProcess = rollbackprocess
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @StorageLimit = params['StorageLimit']
          @OriginalClusterId = params['OriginalClusterId']
          @OriginalClusterName = params['OriginalClusterName']
          @RollbackStrategy = params['RollbackStrategy']
          @SnapshotTime = params['SnapshotTime']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @SnapShotId = params['SnapShotId']
          unless params['RollbackDatabases'].nil?
            @RollbackDatabases = []
            params['RollbackDatabases'].each do |i|
              rollbackdatabase_tmp = RollbackDatabase.new
              rollbackdatabase_tmp.deserialize(i)
              @RollbackDatabases << rollbackdatabase_tmp
            end
          end
          unless params['RollbackTables'].nil?
            @RollbackTables = []
            params['RollbackTables'].each do |i|
              rollbacktable_tmp = RollbackTable.new
              rollbacktable_tmp.deserialize(i)
              @RollbackTables << rollbacktable_tmp
            end
          end
          @BackupFileName = params['BackupFileName']
          unless params['RollbackProcess'].nil?
            @RollbackProcess = RollbackProcessInfo.new
            @RollbackProcess.deserialize(params['RollbackProcess'])
          end
        end
      end

      # 回滚数据库信息
      class RollbackDatabase < TencentCloud::Common::AbstractModel
        # @param OldDatabase: 旧数据库名称
        # @type OldDatabase: String
        # @param NewDatabase: 新数据库名称
        # @type NewDatabase: String

        attr_accessor :OldDatabase, :NewDatabase

        def initialize(olddatabase=nil, newdatabase=nil)
          @OldDatabase = olddatabase
          @NewDatabase = newdatabase
        end

        def deserialize(params)
          @OldDatabase = params['OldDatabase']
          @NewDatabase = params['NewDatabase']
        end
      end

      # 回档实例信息
      class RollbackInstanceInfo < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param ClusterName: 集群名称
        # @type ClusterName: String
        # @param UniqVpcId: vpc信息
        # @type UniqVpcId: String
        # @param UniqSubnetId: 子网信息
        # @type UniqSubnetId: String
        # @param Vip: vip信息
        # @type Vip: String
        # @param Vport: vport信息
        # @type Vport: Integer
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param Status: 状态
        # @type Status: String
        # @param Cpu: cpu大小
        # @type Cpu: Integer
        # @param Mem: 内存大小
        # @type Mem: Integer
        # @param StorageLimit: 存储大小
        # @type StorageLimit: Integer

        attr_accessor :ClusterId, :ClusterName, :UniqVpcId, :UniqSubnetId, :Vip, :Vport, :InstanceId, :InstanceName, :Status, :Cpu, :Mem, :StorageLimit

        def initialize(clusterid=nil, clustername=nil, uniqvpcid=nil, uniqsubnetid=nil, vip=nil, vport=nil, instanceid=nil, instancename=nil, status=nil, cpu=nil, mem=nil, storagelimit=nil)
          @ClusterId = clusterid
          @ClusterName = clustername
          @UniqVpcId = uniqvpcid
          @UniqSubnetId = uniqsubnetid
          @Vip = vip
          @Vport = vport
          @InstanceId = instanceid
          @InstanceName = instancename
          @Status = status
          @Cpu = cpu
          @Mem = mem
          @StorageLimit = storagelimit
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @UniqVpcId = params['UniqVpcId']
          @UniqSubnetId = params['UniqSubnetId']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Status = params['Status']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @StorageLimit = params['StorageLimit']
        end
      end

      # 回档进度详情
      class RollbackProcessInfo < TencentCloud::Common::AbstractModel
        # @param IsVipSwitchable: 是否可以交换vip
        # @type IsVipSwitchable: Boolean
        # @param VipSwitchableTime: vip可交换时间
        # @type VipSwitchableTime: String
        # @param ExchangeInstanceInfoList: 交换实例列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExchangeInstanceInfoList: Array
        # @param ExchangeRoGroupInfoList: 交换RO组列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExchangeRoGroupInfoList: Array
        # @param CurrentStep: 当前步骤
        # @type CurrentStep: String
        # @param CurrentStepProgress: 当前步骤进度
        # @type CurrentStepProgress: Integer
        # @param CurrentStepRemainingTime: 当前步骤剩余时间
        # @type CurrentStepRemainingTime: String

        attr_accessor :IsVipSwitchable, :VipSwitchableTime, :ExchangeInstanceInfoList, :ExchangeRoGroupInfoList, :CurrentStep, :CurrentStepProgress, :CurrentStepRemainingTime

        def initialize(isvipswitchable=nil, vipswitchabletime=nil, exchangeinstanceinfolist=nil, exchangerogroupinfolist=nil, currentstep=nil, currentstepprogress=nil, currentstepremainingtime=nil)
          @IsVipSwitchable = isvipswitchable
          @VipSwitchableTime = vipswitchabletime
          @ExchangeInstanceInfoList = exchangeinstanceinfolist
          @ExchangeRoGroupInfoList = exchangerogroupinfolist
          @CurrentStep = currentstep
          @CurrentStepProgress = currentstepprogress
          @CurrentStepRemainingTime = currentstepremainingtime
        end

        def deserialize(params)
          @IsVipSwitchable = params['IsVipSwitchable']
          @VipSwitchableTime = params['VipSwitchableTime']
          unless params['ExchangeInstanceInfoList'].nil?
            @ExchangeInstanceInfoList = []
            params['ExchangeInstanceInfoList'].each do |i|
              exchangeinstanceinfo_tmp = ExchangeInstanceInfo.new
              exchangeinstanceinfo_tmp.deserialize(i)
              @ExchangeInstanceInfoList << exchangeinstanceinfo_tmp
            end
          end
          unless params['ExchangeRoGroupInfoList'].nil?
            @ExchangeRoGroupInfoList = []
            params['ExchangeRoGroupInfoList'].each do |i|
              exchangerogroupinfo_tmp = ExchangeRoGroupInfo.new
              exchangerogroupinfo_tmp.deserialize(i)
              @ExchangeRoGroupInfoList << exchangerogroupinfo_tmp
            end
          end
          @CurrentStep = params['CurrentStep']
          @CurrentStepProgress = params['CurrentStepProgress']
          @CurrentStepRemainingTime = params['CurrentStepRemainingTime']
        end
      end

      # 回档RO组信息
      class RollbackRoGroupInfo < TencentCloud::Common::AbstractModel
        # @param InstanceGroupId: 实例组ID
        # @type InstanceGroupId: String
        # @param UniqVpcId: vpc信息
        # @type UniqVpcId: String
        # @param UniqSubnetId: 子网信息
        # @type UniqSubnetId: String
        # @param Vip: vip信息
        # @type Vip: String
        # @param Vport: vport信息
        # @type Vport: Integer

        attr_accessor :InstanceGroupId, :UniqVpcId, :UniqSubnetId, :Vip, :Vport

        def initialize(instancegroupid=nil, uniqvpcid=nil, uniqsubnetid=nil, vip=nil, vport=nil)
          @InstanceGroupId = instancegroupid
          @UniqVpcId = uniqvpcid
          @UniqSubnetId = uniqsubnetid
          @Vip = vip
          @Vport = vport
        end

        def deserialize(params)
          @InstanceGroupId = params['InstanceGroupId']
          @UniqVpcId = params['UniqVpcId']
          @UniqSubnetId = params['UniqSubnetId']
          @Vip = params['Vip']
          @Vport = params['Vport']
        end
      end

      # 回档数据库及表
      class RollbackTable < TencentCloud::Common::AbstractModel
        # @param Database: 数据库名称
        # @type Database: String
        # @param Tables: 数据库表
        # @type Tables: Array

        attr_accessor :Database, :Tables

        def initialize(database=nil, tables=nil)
          @Database = database
          @Tables = tables
        end

        def deserialize(params)
          @Database = params['Database']
          unless params['Tables'].nil?
            @Tables = []
            params['Tables'].each do |i|
              rollbacktableinfo_tmp = RollbackTableInfo.new
              rollbacktableinfo_tmp.deserialize(i)
              @Tables << rollbacktableinfo_tmp
            end
          end
        end
      end

      # 回档表信息
      class RollbackTableInfo < TencentCloud::Common::AbstractModel
        # @param OldTable: 旧表名称
        # @type OldTable: String
        # @param NewTable: 新表名称
        # @type NewTable: String

        attr_accessor :OldTable, :NewTable

        def initialize(oldtable=nil, newtable=nil)
          @OldTable = oldtable
          @NewTable = newtable
        end

        def deserialize(params)
          @OldTable = params['OldTable']
          @NewTable = params['NewTable']
        end
      end

      # 可回档的时间范围
      class RollbackTimeRange < TencentCloud::Common::AbstractModel
        # @param TimeRangeStart: 开始时间
        # @type TimeRangeStart: String
        # @param TimeRangeEnd: 结束时间
        # @type TimeRangeEnd: String

        attr_accessor :TimeRangeStart, :TimeRangeEnd

        def initialize(timerangestart=nil, timerangeend=nil)
          @TimeRangeStart = timerangestart
          @TimeRangeEnd = timerangeend
        end

        def deserialize(params)
          @TimeRangeStart = params['TimeRangeStart']
          @TimeRangeEnd = params['TimeRangeEnd']
        end
      end

      # RollbackToNewCluster请求参数结构体
      class RollbackToNewClusterRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param OriginalClusterId: <p>回档时，传入源集群ID，用于查找源poolId</p>
        # @type OriginalClusterId: String
        # @param UniqVpcId: <p>所属VPC网络ID</p>
        # @type UniqVpcId: String
        # @param UniqSubnetId: <p>所属子网ID</p>
        # @type UniqSubnetId: String
        # @param ClusterName: <p>集群名称，长度小于64个字符，每个字符取值范围：大/小写字母，数字，特殊符号（&#39;-&#39;,&#39;_&#39;,&#39;.&#39;）</p>
        # @type ClusterName: String
        # @param RollbackId: <p>快照回档，表示snapshotId；时间点回档，表示queryId，为0，表示需要判断时间点是否有效</p>
        # @type RollbackId: Integer
        # @param ExpectTime: <p>时间点回档，指定时间；快照回档，快照时间</p>
        # @type ExpectTime: String
        # @param AutoVoucher: <p>是否自动选择代金券 1是 0否 默认为0</p>
        # @type AutoVoucher: Integer
        # @param ResourceTags: <p>集群创建需要绑定的tag数组信息</p>
        # @type ResourceTags: Array
        # @param DbMode: <p>Db类型<br>当DbType为MYSQL时可选(默认NORMAL)：</p><li>NORMAL</li><li>SERVERLESS</li>
        # @type DbMode: String
        # @param MinCpu: <p>当DbMode为SEVERLESS时必填<br>cpu最小值，可选范围参考DescribeServerlessInstanceSpecs接口返回</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>当DbMode为SEVERLESS时必填：<br>cpu最大值，可选范围参考DescribeServerlessInstanceSpecs接口返回</p>
        # @type MaxCpu: Float
        # @param AutoPause: <p>当DbMode为SEVERLESS时，指定集群是否自动暂停，可选范围</p><li>yes</li><li>no</li>默认值:yes
        # @type AutoPause: String
        # @param AutoPauseDelay: <p>当DbMode为SEVERLESS时，指定集群自动暂停的延迟，单位秒，可选范围[600,691200]<br>默认值:600</p>
        # @type AutoPauseDelay: Integer
        # @param SecurityGroupIds: <p>安全组id数组</p>
        # @type SecurityGroupIds: Array
        # @param AlarmPolicyIds: <p>告警策略Id数组</p>
        # @type AlarmPolicyIds: Array
        # @param ClusterParams: <p>参数数组，暂时支持character_set_server （utf8｜latin1｜gbk｜utf8mb4） ，lower_case_table_names，1-大小写不敏感，0-大小写敏感</p>
        # @type ClusterParams: Array
        # @param ParamTemplateId: <p>参数模板ID，可以通过查询参数模板信息DescribeParamTemplates获得参数模板ID</p>
        # @type ParamTemplateId: Integer
        # @param InstanceInitInfos: <p>实例初始化配置信息，主要用于购买集群时选不同规格实例</p>
        # @type InstanceInitInfos: Array
        # @param DealMode: <p>0-下单并支付 1-下单</p>
        # @type DealMode: Integer
        # @param PayMode: <p>计算节点付费模式：0-按量计费，1-预付费</p>
        # @type PayMode: Integer
        # @param TimeSpan: <p>时间</p>
        # @type TimeSpan: Integer
        # @param TimeUnit: <p>单位</p>
        # @type TimeUnit: String
        # @param RollbackDatabases: <p>回档库信息</p>
        # @type RollbackDatabases: Array
        # @param RollbackTables: <p>回档表信息</p>
        # @type RollbackTables: Array
        # @param OriginalROInstanceList: <p>原ro实例信息</p>
        # @type OriginalROInstanceList: Array
        # @param ProjectId: <p>项目id</p>
        # @type ProjectId: Integer
        # @param AutoArchive: <p>是否开启归档，可选范围<li>yes</li><li>no</li>默认值:yes</p>
        # @type AutoArchive: String
        # @param FromSaveBackup: <p>是否从保存备份中恢复</p>
        # @type FromSaveBackup: Boolean
        # @param SyncWay: <p>同步方式。可选值：async、semisync、sync，默认异步。</p>
        # @type SyncWay: String
        # @param SemiSyncTimeout: <p>半同步超时时间，单位ms。为保证业务稳定性，半同步复制存在退化逻辑，当主可用区集群在等待备可用区集群确认事务时若超过该超时时间，复制方式将降为异步复制。</p><p>取值范围：[1000, 4294967295]</p><p>单位：毫秒</p><p>默认值：10000</p>
        # @type SemiSyncTimeout: Integer
        # @param SlaveZone: <p>备可用区</p>
        # @type SlaveZone: String

        attr_accessor :Zone, :OriginalClusterId, :UniqVpcId, :UniqSubnetId, :ClusterName, :RollbackId, :ExpectTime, :AutoVoucher, :ResourceTags, :DbMode, :MinCpu, :MaxCpu, :AutoPause, :AutoPauseDelay, :SecurityGroupIds, :AlarmPolicyIds, :ClusterParams, :ParamTemplateId, :InstanceInitInfos, :DealMode, :PayMode, :TimeSpan, :TimeUnit, :RollbackDatabases, :RollbackTables, :OriginalROInstanceList, :ProjectId, :AutoArchive, :FromSaveBackup, :SyncWay, :SemiSyncTimeout, :SlaveZone

        def initialize(zone=nil, originalclusterid=nil, uniqvpcid=nil, uniqsubnetid=nil, clustername=nil, rollbackid=nil, expecttime=nil, autovoucher=nil, resourcetags=nil, dbmode=nil, mincpu=nil, maxcpu=nil, autopause=nil, autopausedelay=nil, securitygroupids=nil, alarmpolicyids=nil, clusterparams=nil, paramtemplateid=nil, instanceinitinfos=nil, dealmode=nil, paymode=nil, timespan=nil, timeunit=nil, rollbackdatabases=nil, rollbacktables=nil, originalroinstancelist=nil, projectid=nil, autoarchive=nil, fromsavebackup=nil, syncway=nil, semisynctimeout=nil, slavezone=nil)
          @Zone = zone
          @OriginalClusterId = originalclusterid
          @UniqVpcId = uniqvpcid
          @UniqSubnetId = uniqsubnetid
          @ClusterName = clustername
          @RollbackId = rollbackid
          @ExpectTime = expecttime
          @AutoVoucher = autovoucher
          @ResourceTags = resourcetags
          @DbMode = dbmode
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @AutoPause = autopause
          @AutoPauseDelay = autopausedelay
          @SecurityGroupIds = securitygroupids
          @AlarmPolicyIds = alarmpolicyids
          @ClusterParams = clusterparams
          @ParamTemplateId = paramtemplateid
          @InstanceInitInfos = instanceinitinfos
          @DealMode = dealmode
          @PayMode = paymode
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @RollbackDatabases = rollbackdatabases
          @RollbackTables = rollbacktables
          @OriginalROInstanceList = originalroinstancelist
          @ProjectId = projectid
          @AutoArchive = autoarchive
          @FromSaveBackup = fromsavebackup
          @SyncWay = syncway
          @SemiSyncTimeout = semisynctimeout
          @SlaveZone = slavezone
        end

        def deserialize(params)
          @Zone = params['Zone']
          @OriginalClusterId = params['OriginalClusterId']
          @UniqVpcId = params['UniqVpcId']
          @UniqSubnetId = params['UniqSubnetId']
          @ClusterName = params['ClusterName']
          @RollbackId = params['RollbackId']
          @ExpectTime = params['ExpectTime']
          @AutoVoucher = params['AutoVoucher']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ResourceTags << tag_tmp
            end
          end
          @DbMode = params['DbMode']
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @AutoPause = params['AutoPause']
          @AutoPauseDelay = params['AutoPauseDelay']
          @SecurityGroupIds = params['SecurityGroupIds']
          @AlarmPolicyIds = params['AlarmPolicyIds']
          unless params['ClusterParams'].nil?
            @ClusterParams = []
            params['ClusterParams'].each do |i|
              paramitem_tmp = ParamItem.new
              paramitem_tmp.deserialize(i)
              @ClusterParams << paramitem_tmp
            end
          end
          @ParamTemplateId = params['ParamTemplateId']
          unless params['InstanceInitInfos'].nil?
            @InstanceInitInfos = []
            params['InstanceInitInfos'].each do |i|
              instanceinitinfo_tmp = InstanceInitInfo.new
              instanceinitinfo_tmp.deserialize(i)
              @InstanceInitInfos << instanceinitinfo_tmp
            end
          end
          @DealMode = params['DealMode']
          @PayMode = params['PayMode']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          unless params['RollbackDatabases'].nil?
            @RollbackDatabases = []
            params['RollbackDatabases'].each do |i|
              rollbackdatabase_tmp = RollbackDatabase.new
              rollbackdatabase_tmp.deserialize(i)
              @RollbackDatabases << rollbackdatabase_tmp
            end
          end
          unless params['RollbackTables'].nil?
            @RollbackTables = []
            params['RollbackTables'].each do |i|
              rollbacktable_tmp = RollbackTable.new
              rollbacktable_tmp.deserialize(i)
              @RollbackTables << rollbacktable_tmp
            end
          end
          @OriginalROInstanceList = params['OriginalROInstanceList']
          @ProjectId = params['ProjectId']
          @AutoArchive = params['AutoArchive']
          @FromSaveBackup = params['FromSaveBackup']
          @SyncWay = params['SyncWay']
          @SemiSyncTimeout = params['SemiSyncTimeout']
          @SlaveZone = params['SlaveZone']
        end
      end

      # RollbackToNewCluster返回参数结构体
      class RollbackToNewClusterResponse < TencentCloud::Common::AbstractModel
        # @param TranId: <p>冻结流水ID</p>
        # @type TranId: String
        # @param DealNames: <p>订单号</p>
        # @type DealNames: Array
        # @param ResourceIds: <p>资源ID列表（该字段已不再维护，请使用dealNames字段查询接口DescribeResourcesByDealName获取资源ID）</p>
        # @type ResourceIds: Array
        # @param ClusterIds: <p>集群ID列表（该字段已不再维护，请使用dealNames字段查询接口DescribeResourcesByDealName获取集群ID）</p>
        # @type ClusterIds: Array
        # @param BigDealIds: <p>大订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDealIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TranId, :DealNames, :ResourceIds, :ClusterIds, :BigDealIds, :RequestId

        def initialize(tranid=nil, dealnames=nil, resourceids=nil, clusterids=nil, bigdealids=nil, requestid=nil)
          @TranId = tranid
          @DealNames = dealnames
          @ResourceIds = resourceids
          @ClusterIds = clusterids
          @BigDealIds = bigdealids
          @RequestId = requestid
        end

        def deserialize(params)
          @TranId = params['TranId']
          @DealNames = params['DealNames']
          @ResourceIds = params['ResourceIds']
          @ClusterIds = params['ClusterIds']
          @BigDealIds = params['BigDealIds']
          @RequestId = params['RequestId']
        end
      end

      # 审计规则的规则过滤条件
      class RuleFilters < TencentCloud::Common::AbstractModel
        # @param Type: <p>审计规则过滤条件的参数名称。可选值：host – 客户端 IP；user – 数据库账户；dbName – 数据库名称；sqlType-SQL类型；sql-sql语句；affectRows -影响行数；sentRows-返回行数；checkRows-扫描行数；execTime-执行时间。</p>
        # @type Type: String
        # @param Compare: <p>审计规则过滤条件的匹配类型。可选值：INC – 包含；EXC – 不包含；EQS – 等于；NEQ – 不等于；REG-正则；GT-大于；LT-小于。</p>
        # @type Compare: String
        # @param Value: <p>审计规则过滤条件的匹配值。</p>
        # @type Value: Array

        attr_accessor :Type, :Compare, :Value

        def initialize(type=nil, compare=nil, value=nil)
          @Type = type
          @Compare = compare
          @Value = value
        end

        def deserialize(params)
          @Type = params['Type']
          @Compare = params['Compare']
          @Value = params['Value']
        end
      end

      # 规则模板内容
      class RuleTemplateInfo < TencentCloud::Common::AbstractModel
        # @param RuleTemplateId: 规则模板ID。
        # @type RuleTemplateId: String
        # @param RuleTemplateName: 规则模板名称。
        # @type RuleTemplateName: String
        # @param RuleFilters: 规则内容。
        # @type RuleFilters: Array
        # @param AlarmLevel: 告警等级。1-低风险，2-中风险，3-高风险。
        # @type AlarmLevel: Integer
        # @param AlarmPolicy: 告警策略。0-不告警，1-告警。
        # @type AlarmPolicy: Integer
        # @param Description: 规则描述。
        # @type Description: String

        attr_accessor :RuleTemplateId, :RuleTemplateName, :RuleFilters, :AlarmLevel, :AlarmPolicy, :Description

        def initialize(ruletemplateid=nil, ruletemplatename=nil, rulefilters=nil, alarmlevel=nil, alarmpolicy=nil, description=nil)
          @RuleTemplateId = ruletemplateid
          @RuleTemplateName = ruletemplatename
          @RuleFilters = rulefilters
          @AlarmLevel = alarmlevel
          @AlarmPolicy = alarmpolicy
          @Description = description
        end

        def deserialize(params)
          @RuleTemplateId = params['RuleTemplateId']
          @RuleTemplateName = params['RuleTemplateName']
          unless params['RuleFilters'].nil?
            @RuleFilters = []
            params['RuleFilters'].each do |i|
              rulefilters_tmp = RuleFilters.new
              rulefilters_tmp.deserialize(i)
              @RuleFilters << rulefilters_tmp
            end
          end
          @AlarmLevel = params['AlarmLevel']
          @AlarmPolicy = params['AlarmPolicy']
          @Description = params['Description']
        end
      end

      # 资源包明细说明
      class SalePackageSpec < TencentCloud::Common::AbstractModel
        # @param PackageRegion: 资源包使用地域
        # @type PackageRegion: String
        # @param PackageType: 资源包类型
        # CCU-计算资源包
        # DISK-存储资源包
        # @type PackageType: String
        # @param PackageVersion: 资源包版本
        # base-基础版本，common-通用版本，enterprise-企业版本
        # @type PackageVersion: String
        # @param MinPackageSpec: 当前版本资源包最小资源数，计算资源单位：个；存储资源：GB
        # @type MinPackageSpec: Float
        # @param MaxPackageSpec: 当前版本资源包最大资源数，计算资源单位：个；存储资源：GB
        # @type MaxPackageSpec: Float
        # @param ExpireDay: 资源包有效期，单位:天
        # @type ExpireDay: Integer

        attr_accessor :PackageRegion, :PackageType, :PackageVersion, :MinPackageSpec, :MaxPackageSpec, :ExpireDay

        def initialize(packageregion=nil, packagetype=nil, packageversion=nil, minpackagespec=nil, maxpackagespec=nil, expireday=nil)
          @PackageRegion = packageregion
          @PackageType = packagetype
          @PackageVersion = packageversion
          @MinPackageSpec = minpackagespec
          @MaxPackageSpec = maxpackagespec
          @ExpireDay = expireday
        end

        def deserialize(params)
          @PackageRegion = params['PackageRegion']
          @PackageType = params['PackageType']
          @PackageVersion = params['PackageVersion']
          @MinPackageSpec = params['MinPackageSpec']
          @MaxPackageSpec = params['MaxPackageSpec']
          @ExpireDay = params['ExpireDay']
        end
      end

      # 售卖地域信息
      class SaleRegion < TencentCloud::Common::AbstractModel
        # @param Region: 地域英文名
        # @type Region: String
        # @param RegionId: 地域数字ID
        # @type RegionId: Integer
        # @param RegionZh: 地域中文名
        # @type RegionZh: String
        # @param ZoneSet: 可售卖可用区列表
        # @type ZoneSet: Array
        # @param DbType: 引擎类型
        # @type DbType: String
        # @param Modules: 地域模块支持情况
        # @type Modules: Array

        attr_accessor :Region, :RegionId, :RegionZh, :ZoneSet, :DbType, :Modules

        def initialize(region=nil, regionid=nil, regionzh=nil, zoneset=nil, dbtype=nil, modules=nil)
          @Region = region
          @RegionId = regionid
          @RegionZh = regionzh
          @ZoneSet = zoneset
          @DbType = dbtype
          @Modules = modules
        end

        def deserialize(params)
          @Region = params['Region']
          @RegionId = params['RegionId']
          @RegionZh = params['RegionZh']
          unless params['ZoneSet'].nil?
            @ZoneSet = []
            params['ZoneSet'].each do |i|
              salezone_tmp = SaleZone.new
              salezone_tmp.deserialize(i)
              @ZoneSet << salezone_tmp
            end
          end
          @DbType = params['DbType']
          unless params['Modules'].nil?
            @Modules = []
            params['Modules'].each do |i|
              module_tmp = Module.new
              module_tmp.deserialize(i)
              @Modules << module_tmp
            end
          end
        end
      end

      # 售卖可用区信息
      class SaleZone < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区英文名
        # @type Zone: String
        # @param ZoneId: 可用区数字ID
        # @type ZoneId: Integer
        # @param ZoneZh: 可用区中文名
        # @type ZoneZh: String
        # @param IsSupportServerless: 是否支持serverless集群<br>
        # 0:不支持<br>
        # 1:支持
        # @type IsSupportServerless: Integer
        # @param IsSupportNormal: 是否支持普通集群<br>
        # 0:不支持<br>
        # 1:支持
        # @type IsSupportNormal: Integer
        # @param PhysicalZone: 物理区
        # @type PhysicalZone: String
        # @param HasPermission: 用户是否有可用区权限
        # @type HasPermission: Boolean
        # @param IsWholeRdmaZone: 是否为全链路RDMA可用区
        # @type IsWholeRdmaZone: String
        # @param IsSupportCreateCluster: 当前可用区是否允许新购集群，1:允许，0:不允许
        # @type IsSupportCreateCluster: Integer

        attr_accessor :Zone, :ZoneId, :ZoneZh, :IsSupportServerless, :IsSupportNormal, :PhysicalZone, :HasPermission, :IsWholeRdmaZone, :IsSupportCreateCluster

        def initialize(zone=nil, zoneid=nil, zonezh=nil, issupportserverless=nil, issupportnormal=nil, physicalzone=nil, haspermission=nil, iswholerdmazone=nil, issupportcreatecluster=nil)
          @Zone = zone
          @ZoneId = zoneid
          @ZoneZh = zonezh
          @IsSupportServerless = issupportserverless
          @IsSupportNormal = issupportnormal
          @PhysicalZone = physicalzone
          @HasPermission = haspermission
          @IsWholeRdmaZone = iswholerdmazone
          @IsSupportCreateCluster = issupportcreatecluster
        end

        def deserialize(params)
          @Zone = params['Zone']
          @ZoneId = params['ZoneId']
          @ZoneZh = params['ZoneZh']
          @IsSupportServerless = params['IsSupportServerless']
          @IsSupportNormal = params['IsSupportNormal']
          @PhysicalZone = params['PhysicalZone']
          @HasPermission = params['HasPermission']
          @IsWholeRdmaZone = params['IsWholeRdmaZone']
          @IsSupportCreateCluster = params['IsSupportCreateCluster']
        end
      end

      # 遗留备份列表
      class SaveBackupClusterInfo < TencentCloud::Common::AbstractModel
        # @param BackupId: 遗照备份id
        # @type BackupId: Integer
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param ClusterName: 集群名称
        # @type ClusterName: String
        # @param Region: 地域
        # @type Region: String
        # @param Zone: 可用区
        # @type Zone: String
        # @param BackupTime: 备份时间
        # @type BackupTime: String
        # @param DbVersion: 数据库版本
        # @type DbVersion: String
        # @param DbMode: Db类型(NORMAL, SERVERLESS)
        # @type DbMode: String
        # @param ClusterStatus: 集群状态
        # @type ClusterStatus: String
        # @param Tasks: 任务列表
        # @type Tasks: Array

        attr_accessor :BackupId, :ClusterId, :ClusterName, :Region, :Zone, :BackupTime, :DbVersion, :DbMode, :ClusterStatus, :Tasks

        def initialize(backupid=nil, clusterid=nil, clustername=nil, region=nil, zone=nil, backuptime=nil, dbversion=nil, dbmode=nil, clusterstatus=nil, tasks=nil)
          @BackupId = backupid
          @ClusterId = clusterid
          @ClusterName = clustername
          @Region = region
          @Zone = zone
          @BackupTime = backuptime
          @DbVersion = dbversion
          @DbMode = dbmode
          @ClusterStatus = clusterstatus
          @Tasks = tasks
        end

        def deserialize(params)
          @BackupId = params['BackupId']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @Region = params['Region']
          @Zone = params['Zone']
          @BackupTime = params['BackupTime']
          @DbVersion = params['DbVersion']
          @DbMode = params['DbMode']
          @ClusterStatus = params['ClusterStatus']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              objecttask_tmp = ObjectTask.new
              objecttask_tmp.deserialize(i)
              @Tasks << objecttask_tmp
            end
          end
        end
      end

      # SearchClusterDatabases请求参数结构体
      class SearchClusterDatabasesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Database: 数据库名
        # @type Database: String
        # @param MatchType: 是否精确搜索。
        # 0: 模糊搜索 1:精确搜索
        # 默认为0
        # @type MatchType: Integer

        attr_accessor :ClusterId, :Database, :MatchType

        def initialize(clusterid=nil, database=nil, matchtype=nil)
          @ClusterId = clusterid
          @Database = database
          @MatchType = matchtype
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Database = params['Database']
          @MatchType = params['MatchType']
        end
      end

      # SearchClusterDatabases返回参数结构体
      class SearchClusterDatabasesResponse < TencentCloud::Common::AbstractModel
        # @param Databases: 数据库列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Databases: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Databases, :RequestId

        def initialize(databases=nil, requestid=nil)
          @Databases = databases
          @RequestId = requestid
        end

        def deserialize(params)
          @Databases = params['Databases']
          @RequestId = params['RequestId']
        end
      end

      # SearchClusterTables请求参数结构体
      class SearchClusterTablesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Database: 数据库名
        # @type Database: String
        # @param Table: 数据表名
        # @type Table: String
        # @param TableType: 数据表类型：
        # view：只返回 view，
        # base_table： 只返回基本表，
        # all：返回 view 和表
        # @type TableType: String

        attr_accessor :ClusterId, :Database, :Table, :TableType

        def initialize(clusterid=nil, database=nil, table=nil, tabletype=nil)
          @ClusterId = clusterid
          @Database = database
          @Table = table
          @TableType = tabletype
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Database = params['Database']
          @Table = params['Table']
          @TableType = params['TableType']
        end
      end

      # SearchClusterTables返回参数结构体
      class SearchClusterTablesResponse < TencentCloud::Common::AbstractModel
        # @param Tables: 数据表列表
        # @type Tables: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tables, :RequestId

        def initialize(tables=nil, requestid=nil)
          @Tables = tables
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tables'].nil?
            @Tables = []
            params['Tables'].each do |i|
              databasetables_tmp = DatabaseTables.new
              databasetables_tmp.deserialize(i)
              @Tables << databasetables_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 安全组详情
      class SecurityGroup < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID
        # @type ProjectId: Integer
        # @param CreateTime: 创建时间，时间格式：yyyy-mm-dd hh:mm:ss
        # @type CreateTime: String
        # @param Inbound: 入站规则
        # @type Inbound: Array
        # @param Outbound: 出站规则
        # @type Outbound: Array
        # @param SecurityGroupId: 安全组ID
        # @type SecurityGroupId: String
        # @param SecurityGroupName: 安全组名称
        # @type SecurityGroupName: String
        # @param SecurityGroupRemark: 安全组备注
        # @type SecurityGroupRemark: String

        attr_accessor :ProjectId, :CreateTime, :Inbound, :Outbound, :SecurityGroupId, :SecurityGroupName, :SecurityGroupRemark

        def initialize(projectid=nil, createtime=nil, inbound=nil, outbound=nil, securitygroupid=nil, securitygroupname=nil, securitygroupremark=nil)
          @ProjectId = projectid
          @CreateTime = createtime
          @Inbound = inbound
          @Outbound = outbound
          @SecurityGroupId = securitygroupid
          @SecurityGroupName = securitygroupname
          @SecurityGroupRemark = securitygroupremark
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @CreateTime = params['CreateTime']
          unless params['Inbound'].nil?
            @Inbound = []
            params['Inbound'].each do |i|
              policyrule_tmp = PolicyRule.new
              policyrule_tmp.deserialize(i)
              @Inbound << policyrule_tmp
            end
          end
          unless params['Outbound'].nil?
            @Outbound = []
            params['Outbound'].each do |i|
              policyrule_tmp = PolicyRule.new
              policyrule_tmp.deserialize(i)
              @Outbound << policyrule_tmp
            end
          end
          @SecurityGroupId = params['SecurityGroupId']
          @SecurityGroupName = params['SecurityGroupName']
          @SecurityGroupRemark = params['SecurityGroupRemark']
        end
      end

      # serverless弹性配额
      class ServerlessQuotaConfig < TencentCloud::Common::AbstractModel
        # @param InstanceType: <p>实例类型</p><p>枚举值：</p><ul><li>rw： 读写</li><li>ro： 只读</li></ul>
        # @type InstanceType: String
        # @param MaxCcu: <p>最大CCU</p>
        # @type MaxCcu: Float
        # @param Enabled: <p>开关</p>
        # @type Enabled: Boolean

        attr_accessor :InstanceType, :MaxCcu, :Enabled

        def initialize(instancetype=nil, maxccu=nil, enabled=nil)
          @InstanceType = instancetype
          @MaxCcu = maxccu
          @Enabled = enabled
        end

        def deserialize(params)
          @InstanceType = params['InstanceType']
          @MaxCcu = params['MaxCcu']
          @Enabled = params['Enabled']
        end
      end

      # serverless规格
      class ServerlessSpec < TencentCloud::Common::AbstractModel
        # @param MinCpu: <p>cpu最小值</p>
        # @type MinCpu: Float
        # @param MaxCpu: <p>cpu最大值</p>
        # @type MaxCpu: Float
        # @param MaxStorageSize: <p>最大存储空间</p>
        # @type MaxStorageSize: Integer
        # @param IsDefault: <p>是否为默认规格</p>
        # @type IsDefault: Integer
        # @param HasStock: <p>是否有库存</p>
        # @type HasStock: Boolean
        # @param StockCount: <p>库存数量</p>
        # @type StockCount: Integer
        # @param ZoneStockInfos: <p>可用区库存信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneStockInfos: Array

        attr_accessor :MinCpu, :MaxCpu, :MaxStorageSize, :IsDefault, :HasStock, :StockCount, :ZoneStockInfos

        def initialize(mincpu=nil, maxcpu=nil, maxstoragesize=nil, isdefault=nil, hasstock=nil, stockcount=nil, zonestockinfos=nil)
          @MinCpu = mincpu
          @MaxCpu = maxcpu
          @MaxStorageSize = maxstoragesize
          @IsDefault = isdefault
          @HasStock = hasstock
          @StockCount = stockcount
          @ZoneStockInfos = zonestockinfos
        end

        def deserialize(params)
          @MinCpu = params['MinCpu']
          @MaxCpu = params['MaxCpu']
          @MaxStorageSize = params['MaxStorageSize']
          @IsDefault = params['IsDefault']
          @HasStock = params['HasStock']
          @StockCount = params['StockCount']
          unless params['ZoneStockInfos'].nil?
            @ZoneStockInfos = []
            params['ZoneStockInfos'].each do |i|
              serverlesszonestockinfo_tmp = ServerlessZoneStockInfo.new
              serverlesszonestockinfo_tmp.deserialize(i)
              @ZoneStockInfos << serverlesszonestockinfo_tmp
            end
          end
        end
      end

      # serverless类型的可用区库存信息
      class ServerlessZoneStockInfo < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param StockCount: 存储量
        # @type StockCount: Integer
        # @param HasStock: 是否包含库存
        # @type HasStock: Boolean
        # @param SlaveZoneStockInfos: 从可用区库存信息
        # @type SlaveZoneStockInfos: Array

        attr_accessor :Zone, :StockCount, :HasStock, :SlaveZoneStockInfos

        def initialize(zone=nil, stockcount=nil, hasstock=nil, slavezonestockinfos=nil)
          @Zone = zone
          @StockCount = stockcount
          @HasStock = hasstock
          @SlaveZoneStockInfos = slavezonestockinfos
        end

        def deserialize(params)
          @Zone = params['Zone']
          @StockCount = params['StockCount']
          @HasStock = params['HasStock']
          unless params['SlaveZoneStockInfos'].nil?
            @SlaveZoneStockInfos = []
            params['SlaveZoneStockInfos'].each do |i|
              slavezonestockinfo_tmp = SlaveZoneStockInfo.new
              slavezonestockinfo_tmp.deserialize(i)
              @SlaveZoneStockInfos << slavezonestockinfo_tmp
            end
          end
        end
      end

      # SetInstanceServerlessQuota请求参数结构体
      class SetInstanceServerlessQuotaRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param ServerlessQuotaConfigs: <p>实例SLS规格配置</p>
        # @type ServerlessQuotaConfigs: Array

        attr_accessor :ClusterId, :ServerlessQuotaConfigs

        def initialize(clusterid=nil, serverlessquotaconfigs=nil)
          @ClusterId = clusterid
          @ServerlessQuotaConfigs = serverlessquotaconfigs
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['ServerlessQuotaConfigs'].nil?
            @ServerlessQuotaConfigs = []
            params['ServerlessQuotaConfigs'].each do |i|
              serverlessquotaconfig_tmp = ServerlessQuotaConfig.new
              serverlessquotaconfig_tmp.deserialize(i)
              @ServerlessQuotaConfigs << serverlessquotaconfig_tmp
            end
          end
        end
      end

      # SetInstanceServerlessQuota返回参数结构体
      class SetInstanceServerlessQuotaResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: Integer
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

      # SetLibraDBClusterRenewFlag请求参数结构体
      class SetLibraDBClusterRenewFlagRequest < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 分析集群 ID 列表
        # @type ResourceIds: Array
        # @param AutoRenewFlag: 续费标记 0:正常续费  1:自动续费 2:到期不续
        # @type AutoRenewFlag: Integer

        attr_accessor :ResourceIds, :AutoRenewFlag

        def initialize(resourceids=nil, autorenewflag=nil)
          @ResourceIds = resourceids
          @AutoRenewFlag = autorenewflag
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @AutoRenewFlag = params['AutoRenewFlag']
        end
      end

      # SetLibraDBClusterRenewFlag返回参数结构体
      class SetLibraDBClusterRenewFlagResponse < TencentCloud::Common::AbstractModel
        # @param Count: 数量
        # @type Count: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Count, :RequestId

        def initialize(count=nil, requestid=nil)
          @Count = count
          @RequestId = requestid
        end

        def deserialize(params)
          @Count = params['Count']
          @RequestId = params['RequestId']
        end
      end

      # SetRenewFlag请求参数结构体
      class SetRenewFlagRequest < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 需操作的集群ID
        # @type ResourceIds: Array
        # @param AutoRenewFlag: 自动续费标志位，续费标记 0:正常续费  1:自动续费 2:到期不续
        # @type AutoRenewFlag: Integer

        attr_accessor :ResourceIds, :AutoRenewFlag

        def initialize(resourceids=nil, autorenewflag=nil)
          @ResourceIds = resourceids
          @AutoRenewFlag = autorenewflag
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @AutoRenewFlag = params['AutoRenewFlag']
        end
      end

      # SetRenewFlag返回参数结构体
      class SetRenewFlagResponse < TencentCloud::Common::AbstractModel
        # @param Count: 操作成功实例数
        # @type Count: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Count, :RequestId

        def initialize(count=nil, requestid=nil)
          @Count = count
          @RequestId = requestid
        end

        def deserialize(params)
          @Count = params['Count']
          @RequestId = params['RequestId']
        end
      end

      # 可用区属性项
      class SlaveZoneAttrItem < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param BinlogSyncWay: binlog同步方式
        # @type BinlogSyncWay: String
        # @param SemiSyncTimeout: 半同步超时时间，单位ms
        # @type SemiSyncTimeout: Integer

        attr_accessor :Zone, :BinlogSyncWay, :SemiSyncTimeout

        def initialize(zone=nil, binlogsyncway=nil, semisynctimeout=nil)
          @Zone = zone
          @BinlogSyncWay = binlogsyncway
          @SemiSyncTimeout = semisynctimeout
        end

        def deserialize(params)
          @Zone = params['Zone']
          @BinlogSyncWay = params['BinlogSyncWay']
          @SemiSyncTimeout = params['SemiSyncTimeout']
        end
      end

      # 备可用区库存信息
      class SlaveZoneStockInfo < TencentCloud::Common::AbstractModel
        # @param SlaveZone: 备可用区
        # @type SlaveZone: String
        # @param StockCount: 备可用区的库存数量
        # @type StockCount: Integer
        # @param HasStock: 备可用区是否有库存
        # @type HasStock: Boolean

        attr_accessor :SlaveZone, :StockCount, :HasStock

        def initialize(slavezone=nil, stockcount=nil, hasstock=nil)
          @SlaveZone = slavezone
          @StockCount = stockcount
          @HasStock = hasstock
        end

        def deserialize(params)
          @SlaveZone = params['SlaveZone']
          @StockCount = params['StockCount']
          @HasStock = params['HasStock']
        end
      end

      # 实例慢查询信息
      class SlowQueriesItem < TencentCloud::Common::AbstractModel
        # @param Timestamp: 执行时间戳
        # @type Timestamp: Integer
        # @param QueryTime: 执行时长，单位秒
        # @type QueryTime: Float
        # @param SqlText: sql语句
        # @type SqlText: String
        # @param UserHost: 客户端host
        # @type UserHost: String
        # @param UserName: 用户名
        # @type UserName: String
        # @param Database: 数据库名
        # @type Database: String
        # @param LockTime: 锁时长，单位秒
        # @type LockTime: Float
        # @param RowsExamined: 扫描行数
        # @type RowsExamined: Integer
        # @param RowsSent: 返回行数
        # @type RowsSent: Integer
        # @param SqlTemplate: sql模板
        # @type SqlTemplate: String
        # @param SqlMd5: sql语句md5
        # @type SqlMd5: String
        # @param SyncReadCountRemote: 远程读取次数
        # 数据库内核版本大于3.1.12
        # @type SyncReadCountRemote: Integer
        # @param SyncReadBytesRemote: 远程读取的字节数
        # 数据库内核版本大于3.1.12
        # @type SyncReadBytesRemote: Integer
        # @param SyncReadTimeRemote: 远程读取所花费的时间（微秒）
        # 数据库内核版本大于3.1.12
        # @type SyncReadTimeRemote: Integer
        # @param SyncWriteCountRemote: 远程写入次数
        # 数据库内核版本大于3.1.12
        # @type SyncWriteCountRemote: Integer
        # @param SyncWriteBytesRemote: 远程写入的字节数。
        # 数据库内核版本大于3.1.12
        # @type SyncWriteBytesRemote: Integer
        # @param SyncWriteTimeRemote: 远程写入所花费的时间（微秒）。
        # 数据库内核版本大于3.1.12
        # @type SyncWriteTimeRemote: Integer
        # @param TrxCommitDelay: 事务提交延迟（微秒）
        # 数据库内核版本大于3.1.12
        # @type TrxCommitDelay: Integer

        attr_accessor :Timestamp, :QueryTime, :SqlText, :UserHost, :UserName, :Database, :LockTime, :RowsExamined, :RowsSent, :SqlTemplate, :SqlMd5, :SyncReadCountRemote, :SyncReadBytesRemote, :SyncReadTimeRemote, :SyncWriteCountRemote, :SyncWriteBytesRemote, :SyncWriteTimeRemote, :TrxCommitDelay

        def initialize(timestamp=nil, querytime=nil, sqltext=nil, userhost=nil, username=nil, database=nil, locktime=nil, rowsexamined=nil, rowssent=nil, sqltemplate=nil, sqlmd5=nil, syncreadcountremote=nil, syncreadbytesremote=nil, syncreadtimeremote=nil, syncwritecountremote=nil, syncwritebytesremote=nil, syncwritetimeremote=nil, trxcommitdelay=nil)
          @Timestamp = timestamp
          @QueryTime = querytime
          @SqlText = sqltext
          @UserHost = userhost
          @UserName = username
          @Database = database
          @LockTime = locktime
          @RowsExamined = rowsexamined
          @RowsSent = rowssent
          @SqlTemplate = sqltemplate
          @SqlMd5 = sqlmd5
          @SyncReadCountRemote = syncreadcountremote
          @SyncReadBytesRemote = syncreadbytesremote
          @SyncReadTimeRemote = syncreadtimeremote
          @SyncWriteCountRemote = syncwritecountremote
          @SyncWriteBytesRemote = syncwritebytesremote
          @SyncWriteTimeRemote = syncwritetimeremote
          @TrxCommitDelay = trxcommitdelay
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @QueryTime = params['QueryTime']
          @SqlText = params['SqlText']
          @UserHost = params['UserHost']
          @UserName = params['UserName']
          @Database = params['Database']
          @LockTime = params['LockTime']
          @RowsExamined = params['RowsExamined']
          @RowsSent = params['RowsSent']
          @SqlTemplate = params['SqlTemplate']
          @SqlMd5 = params['SqlMd5']
          @SyncReadCountRemote = params['SyncReadCountRemote']
          @SyncReadBytesRemote = params['SyncReadBytesRemote']
          @SyncReadTimeRemote = params['SyncReadTimeRemote']
          @SyncWriteCountRemote = params['SyncWriteCountRemote']
          @SyncWriteBytesRemote = params['SyncWriteBytesRemote']
          @SyncWriteTimeRemote = params['SyncWriteTimeRemote']
          @TrxCommitDelay = params['TrxCommitDelay']
        end
      end

      # 快照备份设置
      class SnapshotBackupConfig < TencentCloud::Common::AbstractModel
        # @param BackupCustomAutoTime: <p>系统自动时间</p>
        # @type BackupCustomAutoTime: Boolean
        # @param BackupTimeBeg: <p>表示全备开始时间，[0-24*3600]， 如0:00, 1:00, 2:00 分别为 0，3600， 7200</p>
        # @type BackupTimeBeg: Integer
        # @param BackupTimeEnd: <p>表示全备结束时间，[0-24*3600]， 如0:00, 1:00, 2:00 分别为 0，3600， 7200</p>
        # @type BackupTimeEnd: Integer
        # @param BackupWeekDays: <p>该参数目前不支持修改，无需填写。备份频率，长度为7的数组，分别对应周日到周六的备份方式，full-全量备份，increment-增量备份</p>
        # @type BackupWeekDays: Array
        # @param BackupIntervalTime: <p>间隔时间</p>
        # @type BackupIntervalTime: Integer
        # @param ReserveDuration: <p>表示保留备份时长, 单位秒，超过该时间将被清理, 七天表示为3600247=604800，最大为158112000</p>
        # @type ReserveDuration: Integer
        # @param BackupTriggerStrategy: <p>自动数据备份触发策略，periodically:自动周期备份,frequent:高频备份</p>
        # @type BackupTriggerStrategy: String
        # @param AutoCopyVaults: <p>保险箱信息</p>
        # @type AutoCopyVaults: Array

        attr_accessor :BackupCustomAutoTime, :BackupTimeBeg, :BackupTimeEnd, :BackupWeekDays, :BackupIntervalTime, :ReserveDuration, :BackupTriggerStrategy, :AutoCopyVaults

        def initialize(backupcustomautotime=nil, backuptimebeg=nil, backuptimeend=nil, backupweekdays=nil, backupintervaltime=nil, reserveduration=nil, backuptriggerstrategy=nil, autocopyvaults=nil)
          @BackupCustomAutoTime = backupcustomautotime
          @BackupTimeBeg = backuptimebeg
          @BackupTimeEnd = backuptimeend
          @BackupWeekDays = backupweekdays
          @BackupIntervalTime = backupintervaltime
          @ReserveDuration = reserveduration
          @BackupTriggerStrategy = backuptriggerstrategy
          @AutoCopyVaults = autocopyvaults
        end

        def deserialize(params)
          @BackupCustomAutoTime = params['BackupCustomAutoTime']
          @BackupTimeBeg = params['BackupTimeBeg']
          @BackupTimeEnd = params['BackupTimeEnd']
          @BackupWeekDays = params['BackupWeekDays']
          @BackupIntervalTime = params['BackupIntervalTime']
          @ReserveDuration = params['ReserveDuration']
          @BackupTriggerStrategy = params['BackupTriggerStrategy']
          unless params['AutoCopyVaults'].nil?
            @AutoCopyVaults = []
            params['AutoCopyVaults'].each do |i|
              createbackupvaultitem_tmp = CreateBackupVaultItem.new
              createbackupvaultitem_tmp.deserialize(i)
              @AutoCopyVaults << createbackupvaultitem_tmp
            end
          end
        end
      end

      # 稀疏备份配置
      class SparseBackupConfig < TencentCloud::Common::AbstractModel
        # @param SparseBackupSwitch: 稀疏备份开关：ON/OFF
        # @type SparseBackupSwitch: String
        # @param SparseBackupConfigInfos: 稀疏备份策略列表（1-3条）
        # @type SparseBackupConfigInfos: Array

        attr_accessor :SparseBackupSwitch, :SparseBackupConfigInfos

        def initialize(sparsebackupswitch=nil, sparsebackupconfiginfos=nil)
          @SparseBackupSwitch = sparsebackupswitch
          @SparseBackupConfigInfos = sparsebackupconfiginfos
        end

        def deserialize(params)
          @SparseBackupSwitch = params['SparseBackupSwitch']
          unless params['SparseBackupConfigInfos'].nil?
            @SparseBackupConfigInfos = []
            params['SparseBackupConfigInfos'].each do |i|
              sparsebackupconfiginfo_tmp = SparseBackupConfigInfo.new
              sparsebackupconfiginfo_tmp.deserialize(i)
              @SparseBackupConfigInfos << sparsebackupconfiginfo_tmp
            end
          end
        end
      end

      # 稀疏备份策略配置信息
      class SparseBackupConfigInfo < TencentCloud::Common::AbstractModel
        # @param OpType: <p>操作类型:add,modify,remove</p>
        # @type OpType: String
        # @param ConfigId: <p>配置 ID</p>
        # @type ConfigId: String
        # @param SparsePeriodConfig: <p>周期策略类型：weekly/monthly/yearly</p>
        # @type SparsePeriodConfig: String
        # @param SparsePeriodTime: <p>周期时间配置</p>
        # @type SparsePeriodTime: :class:`Tencentcloud::Cynosdb.v20190107.models.SparsePeriodTime`
        # @param SparseBackupSaveDays: <p>保留天数（7-7320天，最长20年）</p>
        # @type SparseBackupSaveDays: Integer

        attr_accessor :OpType, :ConfigId, :SparsePeriodConfig, :SparsePeriodTime, :SparseBackupSaveDays

        def initialize(optype=nil, configid=nil, sparseperiodconfig=nil, sparseperiodtime=nil, sparsebackupsavedays=nil)
          @OpType = optype
          @ConfigId = configid
          @SparsePeriodConfig = sparseperiodconfig
          @SparsePeriodTime = sparseperiodtime
          @SparseBackupSaveDays = sparsebackupsavedays
        end

        def deserialize(params)
          @OpType = params['OpType']
          @ConfigId = params['ConfigId']
          @SparsePeriodConfig = params['SparsePeriodConfig']
          unless params['SparsePeriodTime'].nil?
            @SparsePeriodTime = SparsePeriodTime.new
            @SparsePeriodTime.deserialize(params['SparsePeriodTime'])
          end
          @SparseBackupSaveDays = params['SparseBackupSaveDays']
        end
      end

      # 稀疏备份配置
      class SparseBackupConfigRsp < TencentCloud::Common::AbstractModel
        # @param SparseBackupSwitch: <p>稀疏备份开关：ON/OFF</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SparseBackupSwitch: String
        # @param SparseBackupConfigInfos: <p>稀疏备份策略列表（1-3条）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SparseBackupConfigInfos: Array

        attr_accessor :SparseBackupSwitch, :SparseBackupConfigInfos

        def initialize(sparsebackupswitch=nil, sparsebackupconfiginfos=nil)
          @SparseBackupSwitch = sparsebackupswitch
          @SparseBackupConfigInfos = sparsebackupconfiginfos
        end

        def deserialize(params)
          @SparseBackupSwitch = params['SparseBackupSwitch']
          unless params['SparseBackupConfigInfos'].nil?
            @SparseBackupConfigInfos = []
            params['SparseBackupConfigInfos'].each do |i|
              sparsebackupconfiginfo_tmp = SparseBackupConfigInfo.new
              sparsebackupconfiginfo_tmp.deserialize(i)
              @SparseBackupConfigInfos << sparsebackupconfiginfo_tmp
            end
          end
        end
      end

      # 稀疏备份周期信息
      class SparsePeriodTime < TencentCloud::Common::AbstractModel
        # @param WeekDays: 按周：星期几列表，1-7，1=周一，7=周日（仅 weekly 周期使用，最多7个）
        # @type WeekDays: Array
        # @param Days: 按月：日期列表，1-31（仅 monthly 周期使用，最多7个）
        # @type Days: Array
        # @param MonthDays: 按年：月日组合列表（仅 yearly 周期使用，最多7个）
        # @type MonthDays: Array

        attr_accessor :WeekDays, :Days, :MonthDays

        def initialize(weekdays=nil, days=nil, monthdays=nil)
          @WeekDays = weekdays
          @Days = days
          @MonthDays = monthdays
        end

        def deserialize(params)
          @WeekDays = params['WeekDays']
          @Days = params['Days']
          unless params['MonthDays'].nil?
            @MonthDays = []
            params['MonthDays'].each do |i|
              monthday_tmp = MonthDay.new
              monthday_tmp.deserialize(i)
              @MonthDays << monthday_tmp
            end
          end
        end
      end

      # StartCLSDelivery请求参数结构体
      class StartCLSDeliveryRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param CLSTopicIds: 开通的日志主题id
        # @type CLSTopicIds: Array
        # @param LogType: 日志类型
        # @type LogType: String
        # @param IsInMaintainPeriod: 是否维护时间运行
        # @type IsInMaintainPeriod: String

        attr_accessor :InstanceId, :CLSTopicIds, :LogType, :IsInMaintainPeriod

        def initialize(instanceid=nil, clstopicids=nil, logtype=nil, isinmaintainperiod=nil)
          @InstanceId = instanceid
          @CLSTopicIds = clstopicids
          @LogType = logtype
          @IsInMaintainPeriod = isinmaintainperiod
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @CLSTopicIds = params['CLSTopicIds']
          @LogType = params['LogType']
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
        end
      end

      # StartCLSDelivery返回参数结构体
      class StartCLSDeliveryResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步任务id
        # @type TaskId: Integer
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

      # StopCLSDelivery请求参数结构体
      class StopCLSDeliveryRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param CLSTopicIds: 日志主题id
        # @type CLSTopicIds: Array
        # @param LogType: 日志类型
        # @type LogType: String
        # @param IsInMaintainPeriod: 是否维护时间运行
        # @type IsInMaintainPeriod: String

        attr_accessor :InstanceId, :CLSTopicIds, :LogType, :IsInMaintainPeriod

        def initialize(instanceid=nil, clstopicids=nil, logtype=nil, isinmaintainperiod=nil)
          @InstanceId = instanceid
          @CLSTopicIds = clstopicids
          @LogType = logtype
          @IsInMaintainPeriod = isinmaintainperiod
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @CLSTopicIds = params['CLSTopicIds']
          @LogType = params['LogType']
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
        end
      end

      # StopCLSDelivery返回参数结构体
      class StopCLSDeliveryResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步任务id
        # @type TaskId: Integer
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

      # 转换集群log bin开关
      class SwitchClusterLogBin < TencentCloud::Common::AbstractModel
        # @param Status: 状态
        # @type Status: String

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # SwitchClusterVpc请求参数结构体
      class SwitchClusterVpcRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param UniqVpcId: 字符串vpc id
        # @type UniqVpcId: String
        # @param UniqSubnetId: 字符串子网id
        # @type UniqSubnetId: String
        # @param OldIpReserveHours: 旧地址回收时间
        # @type OldIpReserveHours: Integer

        attr_accessor :ClusterId, :UniqVpcId, :UniqSubnetId, :OldIpReserveHours

        def initialize(clusterid=nil, uniqvpcid=nil, uniqsubnetid=nil, oldipreservehours=nil)
          @ClusterId = clusterid
          @UniqVpcId = uniqvpcid
          @UniqSubnetId = uniqsubnetid
          @OldIpReserveHours = oldipreservehours
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @UniqVpcId = params['UniqVpcId']
          @UniqSubnetId = params['UniqSubnetId']
          @OldIpReserveHours = params['OldIpReserveHours']
        end
      end

      # SwitchClusterVpc返回参数结构体
      class SwitchClusterVpcResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步任务id。
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # SwitchClusterZone请求参数结构体
      class SwitchClusterZoneRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群Id</p>
        # @type ClusterId: String
        # @param OldZone: <p>当前可用区</p>
        # @type OldZone: String
        # @param NewZone: <p>要切换到的可用区</p>
        # @type NewZone: String
        # @param IsInMaintainPeriod: <p>维护期间执行-yes,立即执行-no</p>
        # @type IsInMaintainPeriod: String

        attr_accessor :ClusterId, :OldZone, :NewZone, :IsInMaintainPeriod

        def initialize(clusterid=nil, oldzone=nil, newzone=nil, isinmaintainperiod=nil)
          @ClusterId = clusterid
          @OldZone = oldzone
          @NewZone = newzone
          @IsInMaintainPeriod = isinmaintainperiod
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @OldZone = params['OldZone']
          @NewZone = params['NewZone']
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
        end
      end

      # SwitchClusterZone返回参数结构体
      class SwitchClusterZoneResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: Integer
        # @param FlowId: <p>异步FlowId</p>
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :FlowId, :RequestId

        def initialize(taskid=nil, flowid=nil, requestid=nil)
          @TaskId = taskid
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # SwitchProxyVpc请求参数结构体
      class SwitchProxyVpcRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param UniqVpcId: 字符串vpc id
        # @type UniqVpcId: String
        # @param UniqSubnetId: 字符串子网id
        # @type UniqSubnetId: String
        # @param OldIpReserveHours: 旧地址回收时间
        # @type OldIpReserveHours: Integer
        # @param ProxyGroupId: 数据库代理组Id（该参数为必填项，可以通过DescribeProxies接口获得）
        # @type ProxyGroupId: String

        attr_accessor :ClusterId, :UniqVpcId, :UniqSubnetId, :OldIpReserveHours, :ProxyGroupId

        def initialize(clusterid=nil, uniqvpcid=nil, uniqsubnetid=nil, oldipreservehours=nil, proxygroupid=nil)
          @ClusterId = clusterid
          @UniqVpcId = uniqvpcid
          @UniqSubnetId = uniqsubnetid
          @OldIpReserveHours = oldipreservehours
          @ProxyGroupId = proxygroupid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @UniqVpcId = params['UniqVpcId']
          @UniqSubnetId = params['UniqSubnetId']
          @OldIpReserveHours = params['OldIpReserveHours']
          @ProxyGroupId = params['ProxyGroupId']
        end
      end

      # SwitchProxyVpc返回参数结构体
      class SwitchProxyVpcResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步任务id。
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :RequestId

        def initialize(flowid=nil, requestid=nil)
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # 表映射关系
      class TableMappingObject < TencentCloud::Common::AbstractModel
        # @param SrcInstanceId: 源端实例Id
        # @type SrcInstanceId: String
        # @param DatabaseName: 数据库名称
        # @type DatabaseName: String
        # @param TableName: 表名
        # @type TableName: String
        # @param MapDatabaseName: 映射数据库名称
        # @type MapDatabaseName: String
        # @param MapTableName: 映射表名
        # @type MapTableName: String
        # @param Status: 同步状态
        # @type Status: String
        # @param Process: 同步进度
        # @type Process: Float
        # @param Lag: 延迟
        # @type Lag: Integer
        # @param Message: 消息
        # @type Message: String
        # @param IsPrimary: 是否为主表
        # @type IsPrimary: Boolean
        # @param VirtualColValue: 虚拟列填充值
        # @type VirtualColValue: String

        attr_accessor :SrcInstanceId, :DatabaseName, :TableName, :MapDatabaseName, :MapTableName, :Status, :Process, :Lag, :Message, :IsPrimary, :VirtualColValue

        def initialize(srcinstanceid=nil, databasename=nil, tablename=nil, mapdatabasename=nil, maptablename=nil, status=nil, process=nil, lag=nil, message=nil, isprimary=nil, virtualcolvalue=nil)
          @SrcInstanceId = srcinstanceid
          @DatabaseName = databasename
          @TableName = tablename
          @MapDatabaseName = mapdatabasename
          @MapTableName = maptablename
          @Status = status
          @Process = process
          @Lag = lag
          @Message = message
          @IsPrimary = isprimary
          @VirtualColValue = virtualcolvalue
        end

        def deserialize(params)
          @SrcInstanceId = params['SrcInstanceId']
          @DatabaseName = params['DatabaseName']
          @TableName = params['TableName']
          @MapDatabaseName = params['MapDatabaseName']
          @MapTableName = params['MapTableName']
          @Status = params['Status']
          @Process = params['Process']
          @Lag = params['Lag']
          @Message = params['Message']
          @IsPrimary = params['IsPrimary']
          @VirtualColValue = params['VirtualColValue']
        end
      end

      # mysql表权限
      class TablePrivileges < TencentCloud::Common::AbstractModel
        # @param Db: 数据库名
        # @type Db: String
        # @param TableName: 表名
        # @type TableName: String
        # @param Privileges: 权限列表
        # @type Privileges: Array

        attr_accessor :Db, :TableName, :Privileges

        def initialize(db=nil, tablename=nil, privileges=nil)
          @Db = db
          @TableName = tablename
          @Privileges = privileges
        end

        def deserialize(params)
          @Db = params['Db']
          @TableName = params['TableName']
          @Privileges = params['Privileges']
        end
      end

      # 集群绑定的标签信息，包含标签键TagKey和标签值TagValue
      class Tag < TencentCloud::Common::AbstractModel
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

      # TaskMaintainInfo
      class TaskMaintainInfo < TencentCloud::Common::AbstractModel
        # @param MaintainStartTime: 执行开始时间(距离0点的秒数)
        # @type MaintainStartTime: Integer
        # @param MaintainDuration: 持续的时间(单位：秒)
        # @type MaintainDuration: Integer
        # @param MaintainWeekDays: 可以执行的时间，枚举值：["Mon","Tue","Wed","Thu","Fri", "Sat", "Sun"]
        # @type MaintainWeekDays: Array

        attr_accessor :MaintainStartTime, :MaintainDuration, :MaintainWeekDays

        def initialize(maintainstarttime=nil, maintainduration=nil, maintainweekdays=nil)
          @MaintainStartTime = maintainstarttime
          @MaintainDuration = maintainduration
          @MaintainWeekDays = maintainweekdays
        end

        def deserialize(params)
          @MaintainStartTime = params['MaintainStartTime']
          @MaintainDuration = params['MaintainDuration']
          @MaintainWeekDays = params['MaintainWeekDays']
        end
      end

      # 任务进度查询
      class TaskProgressInfo < TencentCloud::Common::AbstractModel
        # @param CurrentStep: 当前步骤
        # @type CurrentStep: String
        # @param CurrentStepProgress: 当前进度
        # @type CurrentStepProgress: Integer
        # @param CurrentStepRemainingTime: 预估时间
        # @type CurrentStepRemainingTime: String

        attr_accessor :CurrentStep, :CurrentStepProgress, :CurrentStepRemainingTime

        def initialize(currentstep=nil, currentstepprogress=nil, currentstepremainingtime=nil)
          @CurrentStep = currentstep
          @CurrentStepProgress = currentstepprogress
          @CurrentStepRemainingTime = currentstepremainingtime
        end

        def deserialize(params)
          @CurrentStep = params['CurrentStep']
          @CurrentStepProgress = params['CurrentStepProgress']
          @CurrentStepRemainingTime = params['CurrentStepRemainingTime']
        end
      end

      # 参数模板详情
      class TemplateParamInfo < TencentCloud::Common::AbstractModel
        # @param CurrentValue: 当前值
        # @type CurrentValue: String
        # @param Default: 默认值
        # @type Default: String
        # @param EnumValue: 参数类型为enum时可选的值类型集合
        # @type EnumValue: Array
        # @param Max: 参数类型为float/integer时的最大值
        # @type Max: String
        # @param Min: 参数类型为float/integer时的最小值
        # @type Min: String
        # @param ParamName: 参数名称
        # @type ParamName: String
        # @param NeedReboot: 是否需要重启
        # @type NeedReboot: Integer
        # @param Description: 参数描述
        # @type Description: String
        # @param ParamType: 参数类型，integer/float/string/enum
        # @type ParamType: String

        attr_accessor :CurrentValue, :Default, :EnumValue, :Max, :Min, :ParamName, :NeedReboot, :Description, :ParamType

        def initialize(currentvalue=nil, default=nil, enumvalue=nil, max=nil, min=nil, paramname=nil, needreboot=nil, description=nil, paramtype=nil)
          @CurrentValue = currentvalue
          @Default = default
          @EnumValue = enumvalue
          @Max = max
          @Min = min
          @ParamName = paramname
          @NeedReboot = needreboot
          @Description = description
          @ParamType = paramtype
        end

        def deserialize(params)
          @CurrentValue = params['CurrentValue']
          @Default = params['Default']
          @EnumValue = params['EnumValue']
          @Max = params['Max']
          @Min = params['Min']
          @ParamName = params['ParamName']
          @NeedReboot = params['NeedReboot']
          @Description = params['Description']
          @ParamType = params['ParamType']
        end
      end

      # 计费询价结果
      class TradePrice < TencentCloud::Common::AbstractModel
        # @param TotalPrice: <p>预付费模式下资源总价，不包含优惠，单位:分</p>
        # @type TotalPrice: Integer
        # @param Discount: <p>总的折扣，100表示100%不打折</p>
        # @type Discount: Float
        # @param TotalPriceDiscount: <p>预付费模式下的优惠后总价, 单位: 分,例如用户享有折扣 =TotalPrice × Discount</p>
        # @type TotalPriceDiscount: Integer
        # @param UnitPrice: <p>后付费模式下的单位资源价格，不包含优惠，单位:分</p>
        # @type UnitPrice: Integer
        # @param UnitPriceDiscount: <p>优惠后，后付费模式下的单位资源价格, 单位: 分,例如用户享有折扣=UnitPrice × Discount</p>
        # @type UnitPriceDiscount: Integer
        # @param ChargeUnit: <p>计费价格单位</p>
        # @type ChargeUnit: String
        # @param UnitPriceHighPrecision: <p>高精度下不包含优惠价格</p>
        # @type UnitPriceHighPrecision: String
        # @param UnitPriceDiscountHighPrecision: <p>高精度下优惠后价格</p>
        # @type UnitPriceDiscountHighPrecision: String
        # @param AmountUnit: <p>货币单位</p>
        # @type AmountUnit: String

        attr_accessor :TotalPrice, :Discount, :TotalPriceDiscount, :UnitPrice, :UnitPriceDiscount, :ChargeUnit, :UnitPriceHighPrecision, :UnitPriceDiscountHighPrecision, :AmountUnit

        def initialize(totalprice=nil, discount=nil, totalpricediscount=nil, unitprice=nil, unitpricediscount=nil, chargeunit=nil, unitpricehighprecision=nil, unitpricediscounthighprecision=nil, amountunit=nil)
          @TotalPrice = totalprice
          @Discount = discount
          @TotalPriceDiscount = totalpricediscount
          @UnitPrice = unitprice
          @UnitPriceDiscount = unitpricediscount
          @ChargeUnit = chargeunit
          @UnitPriceHighPrecision = unitpricehighprecision
          @UnitPriceDiscountHighPrecision = unitpricediscounthighprecision
          @AmountUnit = amountunit
        end

        def deserialize(params)
          @TotalPrice = params['TotalPrice']
          @Discount = params['Discount']
          @TotalPriceDiscount = params['TotalPriceDiscount']
          @UnitPrice = params['UnitPrice']
          @UnitPriceDiscount = params['UnitPriceDiscount']
          @ChargeUnit = params['ChargeUnit']
          @UnitPriceHighPrecision = params['UnitPriceHighPrecision']
          @UnitPriceDiscountHighPrecision = params['UnitPriceDiscountHighPrecision']
          @AmountUnit = params['AmountUnit']
        end
      end

      # TransferClusterPrepayToPostpay请求参数结构体
      class TransferClusterPrepayToPostpayRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # TransferClusterPrepayToPostpay返回参数结构体
      class TransferClusterPrepayToPostpayResponse < TencentCloud::Common::AbstractModel
        # @param BigDealIds: <p>预付费总订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDealIds: Array
        # @param TranId: <p>冻结流水</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TranId: String
        # @param DealNames: <p>订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealNames: Array
        # @param ResourceIds: <p>资源id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceIds: Array
        # @param ClusterIds: <p>集群id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigDealIds, :TranId, :DealNames, :ResourceIds, :ClusterIds, :RequestId

        def initialize(bigdealids=nil, tranid=nil, dealnames=nil, resourceids=nil, clusterids=nil, requestid=nil)
          @BigDealIds = bigdealids
          @TranId = tranid
          @DealNames = dealnames
          @ResourceIds = resourceids
          @ClusterIds = clusterids
          @RequestId = requestid
        end

        def deserialize(params)
          @BigDealIds = params['BigDealIds']
          @TranId = params['TranId']
          @DealNames = params['DealNames']
          @ResourceIds = params['ResourceIds']
          @ClusterIds = params['ClusterIds']
          @RequestId = params['RequestId']
        end
      end

      # TransferClusterZone请求参数结构体
      class TransferClusterZoneRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>源集群Id</p>
        # @type ClusterId: String
        # @param DstZone: <p>目标可用区</p>
        # @type DstZone: String
        # @param MaxLag: <p>跨可用区迁移主从数据延迟校验阈值，单位毫秒(ms)</p>
        # @type MaxLag: Integer
        # @param TransferType: <p>Immediate:立即执行，InMaintain:时间窗口执行</p>
        # @type TransferType: String
        # @param DstSlaveZone: <p>多可用区备区</p>
        # @type DstSlaveZone: String
        # @param ProxyZones: <p>proxy迁移的目标可用区信息</p>
        # @type ProxyZones: Array

        attr_accessor :ClusterId, :DstZone, :MaxLag, :TransferType, :DstSlaveZone, :ProxyZones

        def initialize(clusterid=nil, dstzone=nil, maxlag=nil, transfertype=nil, dstslavezone=nil, proxyzones=nil)
          @ClusterId = clusterid
          @DstZone = dstzone
          @MaxLag = maxlag
          @TransferType = transfertype
          @DstSlaveZone = dstslavezone
          @ProxyZones = proxyzones
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @DstZone = params['DstZone']
          @MaxLag = params['MaxLag']
          @TransferType = params['TransferType']
          @DstSlaveZone = params['DstSlaveZone']
          unless params['ProxyZones'].nil?
            @ProxyZones = []
            params['ProxyZones'].each do |i|
              proxyzone_tmp = ProxyZone.new
              proxyzone_tmp.deserialize(i)
              @ProxyZones << proxyzone_tmp
            end
          end
        end
      end

      # TransferClusterZone返回参数结构体
      class TransferClusterZoneResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>异步任务id</p>
        # @type TaskId: Integer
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

      # TransferStoragePrepayToPostpay请求参数结构体
      class TransferStoragePrepayToPostpayRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # TransferStoragePrepayToPostpay返回参数结构体
      class TransferStoragePrepayToPostpayResponse < TencentCloud::Common::AbstractModel
        # @param BigDealIds: <p>预付费总订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDealIds: Array
        # @param DealNames: <p>订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealNames: Array
        # @param ResourceIds: <p>资源id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceIds: Array
        # @param ClusterIds: <p>集群id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BigDealIds, :DealNames, :ResourceIds, :ClusterIds, :RequestId

        def initialize(bigdealids=nil, dealnames=nil, resourceids=nil, clusterids=nil, requestid=nil)
          @BigDealIds = bigdealids
          @DealNames = dealnames
          @ResourceIds = resourceids
          @ClusterIds = clusterids
          @RequestId = requestid
        end

        def deserialize(params)
          @BigDealIds = params['BigDealIds']
          @DealNames = params['DealNames']
          @ResourceIds = params['ResourceIds']
          @ClusterIds = params['ClusterIds']
          @RequestId = params['RequestId']
        end
      end

      # UnbindClusterResourcePackages请求参数结构体
      class UnbindClusterResourcePackagesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param PackageIds: 资源包唯一ID,如果不传，解绑该实例绑定的所有资源包
        # @type PackageIds: Array

        attr_accessor :ClusterId, :PackageIds

        def initialize(clusterid=nil, packageids=nil)
          @ClusterId = clusterid
          @PackageIds = packageids
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @PackageIds = params['PackageIds']
        end
      end

      # UnbindClusterResourcePackages返回参数结构体
      class UnbindClusterResourcePackagesResponse < TencentCloud::Common::AbstractModel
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

      # 分析实例版本升级，升级之后用于灰度的连接信息
      class UpgradeAnalysisInstanceVersionInfo < TencentCloud::Common::AbstractModel
        # @param Vip: <p>ip</p>
        # @type Vip: String
        # @param Vport: <p>端口</p>
        # @type Vport: Integer
        # @param EngineVersion: <p>版本</p>
        # @type EngineVersion: String
        # @param ExpiredTime: <p>到期时间</p>
        # @type ExpiredTime: Integer

        attr_accessor :Vip, :Vport, :EngineVersion, :ExpiredTime

        def initialize(vip=nil, vport=nil, engineversion=nil, expiredtime=nil)
          @Vip = vip
          @Vport = vport
          @EngineVersion = engineversion
          @ExpiredTime = expiredtime
        end

        def deserialize(params)
          @Vip = params['Vip']
          @Vport = params['Vport']
          @EngineVersion = params['EngineVersion']
          @ExpiredTime = params['ExpiredTime']
        end
      end

      # UpgradeClusterVersion请求参数结构体
      class UpgradeClusterVersionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String
        # @param CynosVersion: <p>内核版本</p>
        # @type CynosVersion: String
        # @param UpgradeType: <p>升级时间类型，可选：upgradeImmediate,upgradeInMaintain</p>
        # @type UpgradeType: String

        attr_accessor :ClusterId, :CynosVersion, :UpgradeType

        def initialize(clusterid=nil, cynosversion=nil, upgradetype=nil)
          @ClusterId = clusterid
          @CynosVersion = cynosversion
          @UpgradeType = upgradetype
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @CynosVersion = params['CynosVersion']
          @UpgradeType = params['UpgradeType']
        end
      end

      # UpgradeClusterVersion返回参数结构体
      class UpgradeClusterVersionResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步任务id</p>
        # @type FlowId: Integer
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # UpgradeInstance请求参数结构体
      class UpgradeInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Cpu: 数据库CPU
        # @type Cpu: Integer
        # @param Memory: 数据库内存，单位GB
        # @type Memory: Integer
        # @param UpgradeType: 升级类型：upgradeImmediate，upgradeInMaintain
        # @type UpgradeType: String
        # @param DeviceType: 实例机器类型
        # 1. common，通用型。
        # 2. exclusive，独享型。
        # @type DeviceType: String
        # @param StorageLimit: 该参数已废弃
        # @type StorageLimit: Integer
        # @param AutoVoucher: 是否自动选择代金券 1是 0否 默认为0
        # @type AutoVoucher: Integer
        # @param DbType: 该参数已废弃
        # @type DbType: String
        # @param DealMode: 交易模式 0-下单并支付 1-下单
        # @type DealMode: Integer
        # @param UpgradeMode: NormalUpgrade：普通变配，FastUpgrade：极速变配，若变配过程判断会造成闪断，变配流程会终止。
        # @type UpgradeMode: String
        # @param UpgradeProxy: proxy同步升级
        # @type UpgradeProxy: :class:`Tencentcloud::Cynosdb.v20190107.models.UpgradeProxy`

        attr_accessor :InstanceId, :Cpu, :Memory, :UpgradeType, :DeviceType, :StorageLimit, :AutoVoucher, :DbType, :DealMode, :UpgradeMode, :UpgradeProxy

        def initialize(instanceid=nil, cpu=nil, memory=nil, upgradetype=nil, devicetype=nil, storagelimit=nil, autovoucher=nil, dbtype=nil, dealmode=nil, upgrademode=nil, upgradeproxy=nil)
          @InstanceId = instanceid
          @Cpu = cpu
          @Memory = memory
          @UpgradeType = upgradetype
          @DeviceType = devicetype
          @StorageLimit = storagelimit
          @AutoVoucher = autovoucher
          @DbType = dbtype
          @DealMode = dealmode
          @UpgradeMode = upgrademode
          @UpgradeProxy = upgradeproxy
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @UpgradeType = params['UpgradeType']
          @DeviceType = params['DeviceType']
          @StorageLimit = params['StorageLimit']
          @AutoVoucher = params['AutoVoucher']
          @DbType = params['DbType']
          @DealMode = params['DealMode']
          @UpgradeMode = params['UpgradeMode']
          unless params['UpgradeProxy'].nil?
            @UpgradeProxy = UpgradeProxy.new
            @UpgradeProxy.deserialize(params['UpgradeProxy'])
          end
        end
      end

      # UpgradeInstance返回参数结构体
      class UpgradeInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TranId: 冻结流水ID
        # @type TranId: String
        # @param BigDealIds: 大订单号
        # @type BigDealIds: Array
        # @param DealNames: 订单号
        # @type DealNames: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TranId, :BigDealIds, :DealNames, :RequestId

        def initialize(tranid=nil, bigdealids=nil, dealnames=nil, requestid=nil)
          @TranId = tranid
          @BigDealIds = bigdealids
          @DealNames = dealnames
          @RequestId = requestid
        end

        def deserialize(params)
          @TranId = params['TranId']
          @BigDealIds = params['BigDealIds']
          @DealNames = params['DealNames']
          @RequestId = params['RequestId']
        end
      end

      # 添加实例或者变配实例时同步升级proxy.
      class UpgradeProxy < TencentCloud::Common::AbstractModel
        # @param Cpu: cpu
        # @type Cpu: Integer
        # @param Mem: memory
        # @type Mem: Integer
        # @param ProxyZones: 代理节点信息
        # @type ProxyZones: Array
        # @param ReloadBalance: 重新负载均衡
        # @type ReloadBalance: String

        attr_accessor :Cpu, :Mem, :ProxyZones, :ReloadBalance

        def initialize(cpu=nil, mem=nil, proxyzones=nil, reloadbalance=nil)
          @Cpu = cpu
          @Mem = mem
          @ProxyZones = proxyzones
          @ReloadBalance = reloadbalance
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          unless params['ProxyZones'].nil?
            @ProxyZones = []
            params['ProxyZones'].each do |i|
              proxyzone_tmp = ProxyZone.new
              proxyzone_tmp.deserialize(i)
              @ProxyZones << proxyzone_tmp
            end
          end
          @ReloadBalance = params['ReloadBalance']
        end
      end

      # UpgradeProxy请求参数结构体
      class UpgradeProxyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param Cpu: cpu核数
        # @type Cpu: Integer
        # @param Mem: 内存
        # @type Mem: Integer
        # @param ProxyCount: 数据库代理组节点个数
        # @type ProxyCount: Integer
        # @param ProxyGroupId: 数据库代理组ID（已废弃）
        # @type ProxyGroupId: String
        # @param ReloadBalance: 重新负载均衡：auto（自动），manual（手动）
        # @type ReloadBalance: String
        # @param IsInMaintainPeriod: 升级时间 ：no（升级完成时）yes（实例维护时间）
        # @type IsInMaintainPeriod: String
        # @param ProxyZones: 数据库代理节点信息
        # @type ProxyZones: Array
        # @param IsRollUpgrade: 是否滚动升级
        # @type IsRollUpgrade: String
        # @param RollUpgradeWaitingTime: 滚动升级等待时间，单位：秒
        # @type RollUpgradeWaitingTime: Integer

        attr_accessor :ClusterId, :Cpu, :Mem, :ProxyCount, :ProxyGroupId, :ReloadBalance, :IsInMaintainPeriod, :ProxyZones, :IsRollUpgrade, :RollUpgradeWaitingTime

        def initialize(clusterid=nil, cpu=nil, mem=nil, proxycount=nil, proxygroupid=nil, reloadbalance=nil, isinmaintainperiod=nil, proxyzones=nil, isrollupgrade=nil, rollupgradewaitingtime=nil)
          @ClusterId = clusterid
          @Cpu = cpu
          @Mem = mem
          @ProxyCount = proxycount
          @ProxyGroupId = proxygroupid
          @ReloadBalance = reloadbalance
          @IsInMaintainPeriod = isinmaintainperiod
          @ProxyZones = proxyzones
          @IsRollUpgrade = isrollupgrade
          @RollUpgradeWaitingTime = rollupgradewaitingtime
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @ProxyCount = params['ProxyCount']
          @ProxyGroupId = params['ProxyGroupId']
          @ReloadBalance = params['ReloadBalance']
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
          unless params['ProxyZones'].nil?
            @ProxyZones = []
            params['ProxyZones'].each do |i|
              proxyzone_tmp = ProxyZone.new
              proxyzone_tmp.deserialize(i)
              @ProxyZones << proxyzone_tmp
            end
          end
          @IsRollUpgrade = params['IsRollUpgrade']
          @RollUpgradeWaitingTime = params['RollUpgradeWaitingTime']
        end
      end

      # UpgradeProxy返回参数结构体
      class UpgradeProxyResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步流程ID
        # @type FlowId: Integer
        # @param TaskId: 异步任务ID
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # UpgradeProxyVersion请求参数结构体
      class UpgradeProxyVersionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param SrcProxyVersion: 数据库代理当前版本
        # @type SrcProxyVersion: String
        # @param DstProxyVersion: 数据库代理升级版本
        # @type DstProxyVersion: String
        # @param ProxyGroupId: 数据库代理组ID
        # @type ProxyGroupId: String
        # @param IsInMaintainPeriod: 升级时间 ：no（升级完成时）yes（实例维护时间）
        # @type IsInMaintainPeriod: String

        attr_accessor :ClusterId, :SrcProxyVersion, :DstProxyVersion, :ProxyGroupId, :IsInMaintainPeriod

        def initialize(clusterid=nil, srcproxyversion=nil, dstproxyversion=nil, proxygroupid=nil, isinmaintainperiod=nil)
          @ClusterId = clusterid
          @SrcProxyVersion = srcproxyversion
          @DstProxyVersion = dstproxyversion
          @ProxyGroupId = proxygroupid
          @IsInMaintainPeriod = isinmaintainperiod
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @SrcProxyVersion = params['SrcProxyVersion']
          @DstProxyVersion = params['DstProxyVersion']
          @ProxyGroupId = params['ProxyGroupId']
          @IsInMaintainPeriod = params['IsInMaintainPeriod']
        end
      end

      # UpgradeProxyVersion返回参数结构体
      class UpgradeProxyVersionResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步流程ID
        # @type FlowId: Integer
        # @param TaskId: 异步任务id
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :TaskId, :RequestId

        def initialize(flowid=nil, taskid=nil, requestid=nil)
          @FlowId = flowid
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # 用户主机权限
      class UserHostPrivilege < TencentCloud::Common::AbstractModel
        # @param DbUserName: <p>授权用户</p>
        # @type DbUserName: String
        # @param DbHost: <p>客户端ip</p>
        # @type DbHost: String
        # @param DbPrivilege: <p>用户权限</p>
        # @type DbPrivilege: String
        # @param PrivilegeList: <p>权限明细列表</p>
        # @type PrivilegeList: Array

        attr_accessor :DbUserName, :DbHost, :DbPrivilege, :PrivilegeList

        def initialize(dbusername=nil, dbhost=nil, dbprivilege=nil, privilegelist=nil)
          @DbUserName = dbusername
          @DbHost = dbhost
          @DbPrivilege = dbprivilege
          @PrivilegeList = privilegelist
        end

        def deserialize(params)
          @DbUserName = params['DbUserName']
          @DbHost = params['DbHost']
          @DbPrivilege = params['DbPrivilege']
          @PrivilegeList = params['PrivilegeList']
        end
      end

      # 保险箱信息
      class VaultInfo < TencentCloud::Common::AbstractModel
        # @param VaultId: 保险箱id
        # @type VaultId: String
        # @param VaultName: 保险箱name
        # @type VaultName: String
        # @param VaultRegion: 保险箱地域
        # @type VaultRegion: String
        # @param VaultStatus: 保险箱状态
        # @type VaultStatus: String
        # @param BackupSaveSeconds: 备份保留时间
        # @type BackupSaveSeconds: Integer

        attr_accessor :VaultId, :VaultName, :VaultRegion, :VaultStatus, :BackupSaveSeconds

        def initialize(vaultid=nil, vaultname=nil, vaultregion=nil, vaultstatus=nil, backupsaveseconds=nil)
          @VaultId = vaultid
          @VaultName = vaultname
          @VaultRegion = vaultregion
          @VaultStatus = vaultstatus
          @BackupSaveSeconds = backupsaveseconds
        end

        def deserialize(params)
          @VaultId = params['VaultId']
          @VaultName = params['VaultName']
          @VaultRegion = params['VaultRegion']
          @VaultStatus = params['VaultStatus']
          @BackupSaveSeconds = params['BackupSaveSeconds']
        end
      end

      # 将被删除的备份文件列表
      class WillDeleteItem < TencentCloud::Common::AbstractModel
        # @param BackupId: 备份文件ID
        # @type BackupId: Integer
        # @param BackupName: 备份文件名称
        # @type BackupName: String

        attr_accessor :BackupId, :BackupName

        def initialize(backupid=nil, backupname=nil)
          @BackupId = backupid
          @BackupName = backupname
        end

        def deserialize(params)
          @BackupId = params['BackupId']
          @BackupName = params['BackupName']
        end
      end

      # 可用区库存信息
      class ZoneStockInfo < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param HasStock: 是否有库存
        # @type HasStock: Boolean
        # @param StockCount: 库存数量
        # @type StockCount: Integer
        # @param SlaveZoneStockInfos: 备可用区库存信息
        # @type SlaveZoneStockInfos: Array

        attr_accessor :Zone, :HasStock, :StockCount, :SlaveZoneStockInfos

        def initialize(zone=nil, hasstock=nil, stockcount=nil, slavezonestockinfos=nil)
          @Zone = zone
          @HasStock = hasstock
          @StockCount = stockcount
          @SlaveZoneStockInfos = slavezonestockinfos
        end

        def deserialize(params)
          @Zone = params['Zone']
          @HasStock = params['HasStock']
          @StockCount = params['StockCount']
          unless params['SlaveZoneStockInfos'].nil?
            @SlaveZoneStockInfos = []
            params['SlaveZoneStockInfos'].each do |i|
              slavezonestockinfo_tmp = SlaveZoneStockInfo.new
              slavezonestockinfo_tmp.deserialize(i)
              @SlaveZoneStockInfos << slavezonestockinfo_tmp
            end
          end
        end
      end

      # Libra所售卖的地域库存信息
      class ZoneStockInfo4Libra < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String
        # @param HasStock: 是否有库存
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HasStock: Boolean

        attr_accessor :Zone, :HasStock

        def initialize(zone=nil, hasstock=nil)
          @Zone = zone
          @HasStock = hasstock
        end

        def deserialize(params)
          @Zone = params['Zone']
          @HasStock = params['HasStock']
        end
      end

    end
  end
end

