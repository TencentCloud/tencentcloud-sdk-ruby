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
  module Oceanus
    module V20190422
      # 云联网描述信息
      class CCN < TencentCloud::Common::AbstractModel
        # @param VpcId: <p>私有网络 ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网 ID</p>
        # @type SubnetId: String
        # @param CcnId: <p>云联网 ID，如 ccn-rahigzjd</p>
        # @type CcnId: String

        attr_accessor :VpcId, :SubnetId, :CcnId

        def initialize(vpcid=nil, subnetid=nil, ccnid=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @CcnId = ccnid
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @CcnId = params['CcnId']
        end
      end

      # CheckConnectorName请求参数结构体
      class CheckConnectorNameRequest < TencentCloud::Common::AbstractModel
        # @param Name: 资源名
        # @type Name: String

        attr_accessor :Name

        def initialize(name=nil)
          @Name = name
        end

        def deserialize(params)
          @Name = params['Name']
        end
      end

      # CheckConnectorName返回参数结构体
      class CheckConnectorNameResponse < TencentCloud::Common::AbstractModel
        # @param Exists: 是否存在
        # @type Exists: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Exists, :RequestId

        def initialize(exists=nil, requestid=nil)
          @Exists = exists
          @RequestId = requestid
        end

        def deserialize(params)
          @Exists = params['Exists']
          @RequestId = params['RequestId']
        end
      end

      # CheckSavepoint请求参数结构体
      class CheckSavepointRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业 id</p>
        # @type JobId: String
        # @param SerialId: <p>快照资源 id</p>
        # @type SerialId: String
        # @param RecordType: <p>快照类型 1: savepoint；2: checkpoint；3: cancelWithSavepoint</p>
        # @type RecordType: Integer
        # @param SavepointPath: <p>快照路径，目前只支持 cos 路径</p>
        # @type SavepointPath: String
        # @param WorkSpaceId: <p>工作空间 id</p>
        # @type WorkSpaceId: String

        attr_accessor :JobId, :SerialId, :RecordType, :SavepointPath, :WorkSpaceId

        def initialize(jobid=nil, serialid=nil, recordtype=nil, savepointpath=nil, workspaceid=nil)
          @JobId = jobid
          @SerialId = serialid
          @RecordType = recordtype
          @SavepointPath = savepointpath
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @SerialId = params['SerialId']
          @RecordType = params['RecordType']
          @SavepointPath = params['SavepointPath']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # CheckSavepoint返回参数结构体
      class CheckSavepointResponse < TencentCloud::Common::AbstractModel
        # @param SerialId: <p>资源 id</p>
        # @type SerialId: String
        # @param SavepointStatus: <p>1=可用，2=不可用</p>
        # @type SavepointStatus: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SerialId, :SavepointStatus, :RequestId

        def initialize(serialid=nil, savepointstatus=nil, requestid=nil)
          @SerialId = serialid
          @SavepointStatus = savepointstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @SerialId = params['SerialId']
          @SavepointStatus = params['SavepointStatus']
          @RequestId = params['RequestId']
        end
      end

      # {
      # "Clazz": "c1", // java类全路径
      # "Level": "WARN" // 日志级别  TRACE，DEBUG、INFO、WARN、ERROR
      # }
      class ClazzLevel < TencentCloud::Common::AbstractModel
        # @param Clazz: java类全路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Clazz: String
        # @param Level: 日志级别  TRACE，DEBUG、INFO、WARN、ERROR
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Level: String

        attr_accessor :Clazz, :Level

        def initialize(clazz=nil, level=nil)
          @Clazz = clazz
          @Level = level
        end

        def deserialize(params)
          @Clazz = params['Clazz']
          @Level = params['Level']
        end
      end

      # 描述用户创建的集群信息
      class Cluster < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群 ID</p>
        # @type ClusterId: String
        # @param Name: <p>集群名称</p>
        # @type Name: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param AppId: <p>用户 AppID</p>
        # @type AppId: Integer
        # @param OwnerUin: <p>主账号 UIN</p>
        # @type OwnerUin: String
        # @param CreatorUin: <p>创建者 UIN</p>
        # @type CreatorUin: String
        # @param Status: <p>集群状态, 1 未初始化,3 初始化中，2 运行中</p>
        # @type Status: Integer
        # @param Remark: <p>描述</p>
        # @type Remark: String
        # @param CreateTime: <p>集群创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>最后一次操作集群的时间</p><p>默认值：-</p>
        # @type UpdateTime: String
        # @param CuNum: <p>CU 数量</p>
        # @type CuNum: Integer
        # @param CuMem: <p>CU 内存规格</p>
        # @type CuMem: Integer
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param StatusDesc: <p>状态描述</p>
        # @type StatusDesc: String
        # @param CCNs: <p>网络</p>
        # @type CCNs: Array
        # @param NetEnvironmentType: <p>网络</p>
        # @type NetEnvironmentType: Integer
        # @param FreeCuNum: <p>空闲 CU</p>
        # @type FreeCuNum: Integer
        # @param Tags: <p>集群绑定的标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param IsolatedTime: <p>集群隔离时间; 没隔离时间，则为 -</p><p>默认值：-</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsolatedTime: String
        # @param ExpireTime: <p>集群过期时间; 没过期概念，则为 -</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireTime: String
        # @param SecondsUntilExpiry: <p>距离过期还有多少秒; 没过期概念，则为 -</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecondsUntilExpiry: String
        # @param AutoRenewFlag: <p>自动续费标记，0 表示默认状态 (用户未设置，即初始状态，用户开通了预付费不停服特权会进行自动续费)， 1 表示自动续费，2表示明确不自动续费(用户设置)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoRenewFlag: Integer
        # @param DefaultCOSBucket: <p>集群的默认 COS 存储桶</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultCOSBucket: String
        # @param CLSLogSet: <p>集群的CLS 日志集 LogSet</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CLSLogSet: String
        # @param CLSTopicId: <p>集群的CLS 日志主题 TopicId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CLSTopicId: String
        # @param CLSLogName: <p>集群的CLS 日志集  名字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CLSLogName: String
        # @param CLSTopicName: <p>集群的CLS 日志主题  名字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CLSTopicName: String
        # @param Version: <p>集群的版本信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: :class:`Tencentcloud::Oceanus.v20190422.models.ClusterVersion`
        # @param FreeCu: <p>细粒度资源下的空闲CU</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FreeCu: Float
        # @param DefaultLogCollectConf: <p>集群的默认日志采集配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultLogCollectConf: String
        # @param CustomizedDNSEnabled: <p>取值：0-没有设置，1-已设置，2-不允许设置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomizedDNSEnabled: Integer
        # @param Correlations: <p>空间信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Correlations: Array
        # @param RunningCu: <p>运行CU</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningCu: Float
        # @param PayMode: <p>0 后付费,1 预付费</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PayMode: Integer
        # @param IsNeedManageNode: <p>前端区分 集群是否需要2CU逻辑 因为历史集群 变配不需要, default 1  新集群都需要</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsNeedManageNode: Integer
        # @param ClusterSessions: <p>session集群信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterSessions: Array
        # @param ArchGeneration: <p>V3版本 = 2</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ArchGeneration: Integer
        # @param ClusterType: <p>0:TKE, 1:EKS</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterType: Integer
        # @param Orders: <p>订单信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Orders: Array
        # @param SqlGateways: <p>Gateway信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlGateways: Array
        # @param WebUIType: <p>0 公网访问 // 1 内网访问</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WebUIType: Integer
        # @param Type: <p>2 独享集群</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param SubEks: <p>子eks集群</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubEks: :class:`Tencentcloud::Oceanus.v20190422.models.SubEks`
        # @param AgentSerialId: <p>上级集群</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentSerialId: String
        # @param ResourceType: <p>资源类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceType: Integer
        # @param BillingResourceMode: <p>集群类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BillingResourceMode: String
        # @param MemRatio: <p>Cu比例</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MemRatio: Integer
        # @param CrossTenantEniMode: <p>是否开启跨租户弹性网卡</p>
        # @type CrossTenantEniMode: Integer
        # @param TotalCpu: <p>总的CPU</p>
        # @type TotalCpu: Float
        # @param TotalMem: <p>总的内存</p>
        # @type TotalMem: Float
        # @param RunningCpu: <p>运行的CPU</p>
        # @type RunningCpu: Float
        # @param RunningMem: <p>运行的内存</p>
        # @type RunningMem: Float
        # @param Setats: <p>setats集群</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Setats: :class:`Tencentcloud::Oceanus.v20190422.models.Setats`
        # @param Yarns: <p>[]</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Yarns: Array
        # @param DeploymentMode: <p>0 单可用区 1多可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeploymentMode: Integer
        # @param SlaveZones: <p>备可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SlaveZones: Array
        # @param LogCOSBucket: <p>集群的日志cos存储</p>
        # @type LogCOSBucket: String
        # @param CdcId: <p>Cdc集群Id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CdcId: String
        # @param ClusterProcessMsg: <p>集群进度</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterProcessMsg: String
        # @param MaxCuPerJob: <p>单作业最大可配置 CU 数</p>
        # @type MaxCuPerJob: Integer
        # @param HiveMetastore: <p>元数据服务信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HiveMetastore: :class:`Tencentcloud::Oceanus.v20190422.models.HiveMetastoreInfo`
        # @param SecurityGroupIds: <p>安全组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecurityGroupIds: Array
        # @param NetEniType: <p>弹性网卡方案，0：POD弹性网卡，1：Node弹性网卡。</p><p>枚举值：</p><ul><li>0： POD弹性网卡</li><li>1： Node弹性网卡</li></ul>
        # @type NetEniType: Integer
        # @param ClusterBuckets: <p>桶列表信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterBuckets: Array
        # @param IsolationPolicyVersion: <p>集群隔离时间，0为7天，1为15天</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsolationPolicyVersion: Integer

        attr_accessor :ClusterId, :Name, :Region, :AppId, :OwnerUin, :CreatorUin, :Status, :Remark, :CreateTime, :UpdateTime, :CuNum, :CuMem, :Zone, :StatusDesc, :CCNs, :NetEnvironmentType, :FreeCuNum, :Tags, :IsolatedTime, :ExpireTime, :SecondsUntilExpiry, :AutoRenewFlag, :DefaultCOSBucket, :CLSLogSet, :CLSTopicId, :CLSLogName, :CLSTopicName, :Version, :FreeCu, :DefaultLogCollectConf, :CustomizedDNSEnabled, :Correlations, :RunningCu, :PayMode, :IsNeedManageNode, :ClusterSessions, :ArchGeneration, :ClusterType, :Orders, :SqlGateways, :WebUIType, :Type, :SubEks, :AgentSerialId, :ResourceType, :BillingResourceMode, :MemRatio, :CrossTenantEniMode, :TotalCpu, :TotalMem, :RunningCpu, :RunningMem, :Setats, :Yarns, :DeploymentMode, :SlaveZones, :LogCOSBucket, :CdcId, :ClusterProcessMsg, :MaxCuPerJob, :HiveMetastore, :SecurityGroupIds, :NetEniType, :ClusterBuckets, :IsolationPolicyVersion

        def initialize(clusterid=nil, name=nil, region=nil, appid=nil, owneruin=nil, creatoruin=nil, status=nil, remark=nil, createtime=nil, updatetime=nil, cunum=nil, cumem=nil, zone=nil, statusdesc=nil, ccns=nil, netenvironmenttype=nil, freecunum=nil, tags=nil, isolatedtime=nil, expiretime=nil, secondsuntilexpiry=nil, autorenewflag=nil, defaultcosbucket=nil, clslogset=nil, clstopicid=nil, clslogname=nil, clstopicname=nil, version=nil, freecu=nil, defaultlogcollectconf=nil, customizeddnsenabled=nil, correlations=nil, runningcu=nil, paymode=nil, isneedmanagenode=nil, clustersessions=nil, archgeneration=nil, clustertype=nil, orders=nil, sqlgateways=nil, webuitype=nil, type=nil, subeks=nil, agentserialid=nil, resourcetype=nil, billingresourcemode=nil, memratio=nil, crosstenantenimode=nil, totalcpu=nil, totalmem=nil, runningcpu=nil, runningmem=nil, setats=nil, yarns=nil, deploymentmode=nil, slavezones=nil, logcosbucket=nil, cdcid=nil, clusterprocessmsg=nil, maxcuperjob=nil, hivemetastore=nil, securitygroupids=nil, netenitype=nil, clusterbuckets=nil, isolationpolicyversion=nil)
          @ClusterId = clusterid
          @Name = name
          @Region = region
          @AppId = appid
          @OwnerUin = owneruin
          @CreatorUin = creatoruin
          @Status = status
          @Remark = remark
          @CreateTime = createtime
          @UpdateTime = updatetime
          @CuNum = cunum
          @CuMem = cumem
          @Zone = zone
          @StatusDesc = statusdesc
          @CCNs = ccns
          @NetEnvironmentType = netenvironmenttype
          @FreeCuNum = freecunum
          @Tags = tags
          @IsolatedTime = isolatedtime
          @ExpireTime = expiretime
          @SecondsUntilExpiry = secondsuntilexpiry
          @AutoRenewFlag = autorenewflag
          @DefaultCOSBucket = defaultcosbucket
          @CLSLogSet = clslogset
          @CLSTopicId = clstopicid
          @CLSLogName = clslogname
          @CLSTopicName = clstopicname
          @Version = version
          @FreeCu = freecu
          @DefaultLogCollectConf = defaultlogcollectconf
          @CustomizedDNSEnabled = customizeddnsenabled
          @Correlations = correlations
          @RunningCu = runningcu
          @PayMode = paymode
          @IsNeedManageNode = isneedmanagenode
          @ClusterSessions = clustersessions
          @ArchGeneration = archgeneration
          @ClusterType = clustertype
          @Orders = orders
          @SqlGateways = sqlgateways
          @WebUIType = webuitype
          @Type = type
          @SubEks = subeks
          @AgentSerialId = agentserialid
          @ResourceType = resourcetype
          @BillingResourceMode = billingresourcemode
          @MemRatio = memratio
          @CrossTenantEniMode = crosstenantenimode
          @TotalCpu = totalcpu
          @TotalMem = totalmem
          @RunningCpu = runningcpu
          @RunningMem = runningmem
          @Setats = setats
          @Yarns = yarns
          @DeploymentMode = deploymentmode
          @SlaveZones = slavezones
          @LogCOSBucket = logcosbucket
          @CdcId = cdcid
          @ClusterProcessMsg = clusterprocessmsg
          @MaxCuPerJob = maxcuperjob
          @HiveMetastore = hivemetastore
          @SecurityGroupIds = securitygroupids
          @NetEniType = netenitype
          @ClusterBuckets = clusterbuckets
          @IsolationPolicyVersion = isolationpolicyversion
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Name = params['Name']
          @Region = params['Region']
          @AppId = params['AppId']
          @OwnerUin = params['OwnerUin']
          @CreatorUin = params['CreatorUin']
          @Status = params['Status']
          @Remark = params['Remark']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @CuNum = params['CuNum']
          @CuMem = params['CuMem']
          @Zone = params['Zone']
          @StatusDesc = params['StatusDesc']
          unless params['CCNs'].nil?
            @CCNs = []
            params['CCNs'].each do |i|
              ccn_tmp = CCN.new
              ccn_tmp.deserialize(i)
              @CCNs << ccn_tmp
            end
          end
          @NetEnvironmentType = params['NetEnvironmentType']
          @FreeCuNum = params['FreeCuNum']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @IsolatedTime = params['IsolatedTime']
          @ExpireTime = params['ExpireTime']
          @SecondsUntilExpiry = params['SecondsUntilExpiry']
          @AutoRenewFlag = params['AutoRenewFlag']
          @DefaultCOSBucket = params['DefaultCOSBucket']
          @CLSLogSet = params['CLSLogSet']
          @CLSTopicId = params['CLSTopicId']
          @CLSLogName = params['CLSLogName']
          @CLSTopicName = params['CLSTopicName']
          unless params['Version'].nil?
            @Version = ClusterVersion.new
            @Version.deserialize(params['Version'])
          end
          @FreeCu = params['FreeCu']
          @DefaultLogCollectConf = params['DefaultLogCollectConf']
          @CustomizedDNSEnabled = params['CustomizedDNSEnabled']
          unless params['Correlations'].nil?
            @Correlations = []
            params['Correlations'].each do |i|
              workspaceclusteritem_tmp = WorkSpaceClusterItem.new
              workspaceclusteritem_tmp.deserialize(i)
              @Correlations << workspaceclusteritem_tmp
            end
          end
          @RunningCu = params['RunningCu']
          @PayMode = params['PayMode']
          @IsNeedManageNode = params['IsNeedManageNode']
          unless params['ClusterSessions'].nil?
            @ClusterSessions = []
            params['ClusterSessions'].each do |i|
              clustersession_tmp = ClusterSession.new
              clustersession_tmp.deserialize(i)
              @ClusterSessions << clustersession_tmp
            end
          end
          @ArchGeneration = params['ArchGeneration']
          @ClusterType = params['ClusterType']
          unless params['Orders'].nil?
            @Orders = []
            params['Orders'].each do |i|
              order_tmp = Order.new
              order_tmp.deserialize(i)
              @Orders << order_tmp
            end
          end
          unless params['SqlGateways'].nil?
            @SqlGateways = []
            params['SqlGateways'].each do |i|
              sqlgatewayitem_tmp = SqlGatewayItem.new
              sqlgatewayitem_tmp.deserialize(i)
              @SqlGateways << sqlgatewayitem_tmp
            end
          end
          @WebUIType = params['WebUIType']
          @Type = params['Type']
          unless params['SubEks'].nil?
            @SubEks = SubEks.new
            @SubEks.deserialize(params['SubEks'])
          end
          @AgentSerialId = params['AgentSerialId']
          @ResourceType = params['ResourceType']
          @BillingResourceMode = params['BillingResourceMode']
          @MemRatio = params['MemRatio']
          @CrossTenantEniMode = params['CrossTenantEniMode']
          @TotalCpu = params['TotalCpu']
          @TotalMem = params['TotalMem']
          @RunningCpu = params['RunningCpu']
          @RunningMem = params['RunningMem']
          unless params['Setats'].nil?
            @Setats = Setats.new
            @Setats.deserialize(params['Setats'])
          end
          unless params['Yarns'].nil?
            @Yarns = []
            params['Yarns'].each do |i|
              hadoopyarnitem_tmp = HadoopYarnItem.new
              hadoopyarnitem_tmp.deserialize(i)
              @Yarns << hadoopyarnitem_tmp
            end
          end
          @DeploymentMode = params['DeploymentMode']
          unless params['SlaveZones'].nil?
            @SlaveZones = []
            params['SlaveZones'].each do |i|
              slavezone_tmp = SlaveZone.new
              slavezone_tmp.deserialize(i)
              @SlaveZones << slavezone_tmp
            end
          end
          @LogCOSBucket = params['LogCOSBucket']
          @CdcId = params['CdcId']
          @ClusterProcessMsg = params['ClusterProcessMsg']
          @MaxCuPerJob = params['MaxCuPerJob']
          unless params['HiveMetastore'].nil?
            @HiveMetastore = HiveMetastoreInfo.new
            @HiveMetastore.deserialize(params['HiveMetastore'])
          end
          @SecurityGroupIds = params['SecurityGroupIds']
          @NetEniType = params['NetEniType']
          unless params['ClusterBuckets'].nil?
            @ClusterBuckets = []
            params['ClusterBuckets'].each do |i|
              clusterbucketinfo_tmp = ClusterBucketInfo.new
              clusterbucketinfo_tmp.deserialize(i)
              @ClusterBuckets << clusterbucketinfo_tmp
            end
          end
          @IsolationPolicyVersion = params['IsolationPolicyVersion']
        end
      end

      # ClusterBucketInfo 结构
      class ClusterBucketInfo < TencentCloud::Common::AbstractModel
        # @param SerialId: <p>桶唯一id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SerialId: String
        # @param ClusterId: <p>集群id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: Integer
        # @param Bucket: <p>桶名字</p>
        # @type Bucket: String
        # @param BucketType: <p>桶类型</p><p>枚举值：</p><ul><li>0： 普通桶</li><li>1： 加速桶</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BucketType: Integer
        # @param AuthMode: <p>鉴权类型</p><p>枚举值：</p><ul><li>0： 不鉴权</li><li>1： 鉴权</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthMode: Integer
        # @param IsDefault: <p>是否默认属性</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsDefault: Integer
        # @param Status: <p>桶状态</p><p>枚举值：</p><ul><li>1： 正常</li><li>0： 禁用</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param JobCount: <p>作业数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobCount: Integer
        # @param Region: <p>地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param CreateTime: <p>创建时间</p><p>参数格式：yyyy-MM-dd HH:mm:ss</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p><p>参数格式：yyyy-MM-dd HH:mm:ss</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String

        attr_accessor :SerialId, :ClusterId, :Bucket, :BucketType, :AuthMode, :IsDefault, :Status, :JobCount, :Region, :CreateTime, :UpdateTime

        def initialize(serialid=nil, clusterid=nil, bucket=nil, buckettype=nil, authmode=nil, isdefault=nil, status=nil, jobcount=nil, region=nil, createtime=nil, updatetime=nil)
          @SerialId = serialid
          @ClusterId = clusterid
          @Bucket = bucket
          @BucketType = buckettype
          @AuthMode = authmode
          @IsDefault = isdefault
          @Status = status
          @JobCount = jobcount
          @Region = region
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @SerialId = params['SerialId']
          @ClusterId = params['ClusterId']
          @Bucket = params['Bucket']
          @BucketType = params['BucketType']
          @AuthMode = params['AuthMode']
          @IsDefault = params['IsDefault']
          @Status = params['Status']
          @JobCount = params['JobCount']
          @Region = params['Region']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 工作空间集群组信息
      class ClusterGroupSetItem < TencentCloud::Common::AbstractModel
        # @param ClusterId: clusterGroup 的 SerialId
        # @type ClusterId: String
        # @param Name: 集群名称
        # @type Name: String
        # @param Region: 地域
        # @type Region: String
        # @param Zone: 区
        # @type Zone: String
        # @param AppId: 账号 APPID
        # @type AppId: Integer
        # @param OwnerUin: 主账号 UIN
        # @type OwnerUin: String
        # @param CreatorUin: 创建账号 UIN
        # @type CreatorUin: String
        # @param CuNum: CU 数量
        # @type CuNum: Integer
        # @param CuMem: CU 内存规格
        # @type CuMem: Integer
        # @param Status: 集群状态, 1 未初始化,，3 初始化中，2 运行中
        # @type Status: Integer
        # @param StatusDesc: 状态描述
        # @type StatusDesc: String
        # @param CreateTime: 集群创建时间
        # @type CreateTime: String
        # @param UpdateTime: 最后一次操作集群的时间
        # @type UpdateTime: String
        # @param Remark: 描述
        # @type Remark: String
        # @param NetEnvironmentType: 网络
        # @type NetEnvironmentType: Integer
        # @param FreeCuNum: 空闲 CU
        # @type FreeCuNum: Integer
        # @param FreeCu: 细粒度资源下的空闲CU
        # @type FreeCu: Float
        # @param RunningCu: 运行中CU
        # @type RunningCu: Float
        # @param PayMode: 付费模式
        # @type PayMode: Integer
        # @param SubEks: 弹性
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubEks: :class:`Tencentcloud::Oceanus.v20190422.models.SubEks`
        # @param BillingResourceMode: 默认 "" 包销模式 "exclusiveSale"
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BillingResourceMode: String
        # @param TotalCpu: TotalCpu
        # @type TotalCpu: Float
        # @param TotalMem: TotalMem
        # @type TotalMem: Float
        # @param RunningCpu: RunningCpu
        # @type RunningCpu: Float
        # @param RunningMem: RunningMem
        # @type RunningMem: Float

        attr_accessor :ClusterId, :Name, :Region, :Zone, :AppId, :OwnerUin, :CreatorUin, :CuNum, :CuMem, :Status, :StatusDesc, :CreateTime, :UpdateTime, :Remark, :NetEnvironmentType, :FreeCuNum, :FreeCu, :RunningCu, :PayMode, :SubEks, :BillingResourceMode, :TotalCpu, :TotalMem, :RunningCpu, :RunningMem

        def initialize(clusterid=nil, name=nil, region=nil, zone=nil, appid=nil, owneruin=nil, creatoruin=nil, cunum=nil, cumem=nil, status=nil, statusdesc=nil, createtime=nil, updatetime=nil, remark=nil, netenvironmenttype=nil, freecunum=nil, freecu=nil, runningcu=nil, paymode=nil, subeks=nil, billingresourcemode=nil, totalcpu=nil, totalmem=nil, runningcpu=nil, runningmem=nil)
          @ClusterId = clusterid
          @Name = name
          @Region = region
          @Zone = zone
          @AppId = appid
          @OwnerUin = owneruin
          @CreatorUin = creatoruin
          @CuNum = cunum
          @CuMem = cumem
          @Status = status
          @StatusDesc = statusdesc
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Remark = remark
          @NetEnvironmentType = netenvironmenttype
          @FreeCuNum = freecunum
          @FreeCu = freecu
          @RunningCu = runningcu
          @PayMode = paymode
          @SubEks = subeks
          @BillingResourceMode = billingresourcemode
          @TotalCpu = totalcpu
          @TotalMem = totalmem
          @RunningCpu = runningcpu
          @RunningMem = runningmem
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Name = params['Name']
          @Region = params['Region']
          @Zone = params['Zone']
          @AppId = params['AppId']
          @OwnerUin = params['OwnerUin']
          @CreatorUin = params['CreatorUin']
          @CuNum = params['CuNum']
          @CuMem = params['CuMem']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Remark = params['Remark']
          @NetEnvironmentType = params['NetEnvironmentType']
          @FreeCuNum = params['FreeCuNum']
          @FreeCu = params['FreeCu']
          @RunningCu = params['RunningCu']
          @PayMode = params['PayMode']
          unless params['SubEks'].nil?
            @SubEks = SubEks.new
            @SubEks.deserialize(params['SubEks'])
          end
          @BillingResourceMode = params['BillingResourceMode']
          @TotalCpu = params['TotalCpu']
          @TotalMem = params['TotalMem']
          @RunningCpu = params['RunningCpu']
          @RunningMem = params['RunningMem']
        end
      end

      # session集群信息
      class ClusterSession < TencentCloud::Common::AbstractModel
        # @param ClusterGroupSerialId: <p>集群SerialId</p>
        # @type ClusterGroupSerialId: String
        # @param AppId: <p>创建者appId</p>
        # @type AppId: Integer
        # @param OwnerUin: <p>创建者主账号</p>
        # @type OwnerUin: String
        # @param CreatorUin: <p>创建者账号</p>
        # @type CreatorUin: String
        # @param Region: <p>区域</p>
        # @type Region: String
        # @param Zone: <p>zone</p>
        # @type Zone: String
        # @param Status: <p>Session集群状态</p>
        # @type Status: Integer
        # @param CuNum: <p>Session集群消耗的cu数量</p>
        # @type CuNum: Float
        # @param FlinkVersion: <p>Session集群的Flink版本</p>
        # @type FlinkVersion: String
        # @param WebUIUrl: <p>session集群FlinkUi地址</p>
        # @type WebUIUrl: String
        # @param Properties: <p>session集群高级参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Properties: Array
        # @param ResourceRefs: <p>引用资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceRefs: Array
        # @param JobManagerCuSpec: <p>JobManager的规格</p>
        # @type JobManagerCuSpec: Float
        # @param TaskManagerCuSpec: <p>TaskManager的规格</p>
        # @type TaskManagerCuSpec: Float
        # @param TaskManagerNum: <p>TaskManager启动的数量</p>
        # @type TaskManagerNum: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param JobManagerCpu: <p>JobManagerCpu</p>
        # @type JobManagerCpu: Float
        # @param JobManagerMem: <p>JobManagerMem</p>
        # @type JobManagerMem: Float
        # @param TaskManagerCpu: <p>TaskManagerCpu</p>
        # @type TaskManagerCpu: Float
        # @param TaskManagerMem: <p>TaskManagerMem</p>
        # @type TaskManagerMem: Float
        # @param JdkVersion: <p>jdk版本</p>
        # @type JdkVersion: String
        # @param Description: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Name: <p>名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param SerialId: <p>session集群SerialId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SerialId: String
        # @param ClusterGroupName: <p>集群名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterGroupName: String
        # @param TotalCpu: <p>cu</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCpu: Float
        # @param TotalMem: <p>使用Mem</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalMem: Float
        # @param WorkSpaceId: <p>空间Id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkSpaceId: String
        # @param WorkSpaceName: <p>空间名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkSpaceName: String
        # @param Tags: <p>标签列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param LogConfig: <p>采集日志配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogConfig: String
        # @param UpdateUin: <p>更新用户</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateUin: String

        attr_accessor :ClusterGroupSerialId, :AppId, :OwnerUin, :CreatorUin, :Region, :Zone, :Status, :CuNum, :FlinkVersion, :WebUIUrl, :Properties, :ResourceRefs, :JobManagerCuSpec, :TaskManagerCuSpec, :TaskManagerNum, :CreateTime, :UpdateTime, :JobManagerCpu, :JobManagerMem, :TaskManagerCpu, :TaskManagerMem, :JdkVersion, :Description, :Name, :SerialId, :ClusterGroupName, :TotalCpu, :TotalMem, :WorkSpaceId, :WorkSpaceName, :Tags, :LogConfig, :UpdateUin

        def initialize(clustergroupserialid=nil, appid=nil, owneruin=nil, creatoruin=nil, region=nil, zone=nil, status=nil, cunum=nil, flinkversion=nil, webuiurl=nil, properties=nil, resourcerefs=nil, jobmanagercuspec=nil, taskmanagercuspec=nil, taskmanagernum=nil, createtime=nil, updatetime=nil, jobmanagercpu=nil, jobmanagermem=nil, taskmanagercpu=nil, taskmanagermem=nil, jdkversion=nil, description=nil, name=nil, serialid=nil, clustergroupname=nil, totalcpu=nil, totalmem=nil, workspaceid=nil, workspacename=nil, tags=nil, logconfig=nil, updateuin=nil)
          @ClusterGroupSerialId = clustergroupserialid
          @AppId = appid
          @OwnerUin = owneruin
          @CreatorUin = creatoruin
          @Region = region
          @Zone = zone
          @Status = status
          @CuNum = cunum
          @FlinkVersion = flinkversion
          @WebUIUrl = webuiurl
          @Properties = properties
          @ResourceRefs = resourcerefs
          @JobManagerCuSpec = jobmanagercuspec
          @TaskManagerCuSpec = taskmanagercuspec
          @TaskManagerNum = taskmanagernum
          @CreateTime = createtime
          @UpdateTime = updatetime
          @JobManagerCpu = jobmanagercpu
          @JobManagerMem = jobmanagermem
          @TaskManagerCpu = taskmanagercpu
          @TaskManagerMem = taskmanagermem
          @JdkVersion = jdkversion
          @Description = description
          @Name = name
          @SerialId = serialid
          @ClusterGroupName = clustergroupname
          @TotalCpu = totalcpu
          @TotalMem = totalmem
          @WorkSpaceId = workspaceid
          @WorkSpaceName = workspacename
          @Tags = tags
          @LogConfig = logconfig
          @UpdateUin = updateuin
        end

        def deserialize(params)
          @ClusterGroupSerialId = params['ClusterGroupSerialId']
          @AppId = params['AppId']
          @OwnerUin = params['OwnerUin']
          @CreatorUin = params['CreatorUin']
          @Region = params['Region']
          @Zone = params['Zone']
          @Status = params['Status']
          @CuNum = params['CuNum']
          @FlinkVersion = params['FlinkVersion']
          @WebUIUrl = params['WebUIUrl']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              property_tmp = Property.new
              property_tmp.deserialize(i)
              @Properties << property_tmp
            end
          end
          unless params['ResourceRefs'].nil?
            @ResourceRefs = []
            params['ResourceRefs'].each do |i|
              sessionclusterrefitem_tmp = SessionClusterRefItem.new
              sessionclusterrefitem_tmp.deserialize(i)
              @ResourceRefs << sessionclusterrefitem_tmp
            end
          end
          @JobManagerCuSpec = params['JobManagerCuSpec']
          @TaskManagerCuSpec = params['TaskManagerCuSpec']
          @TaskManagerNum = params['TaskManagerNum']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @JobManagerCpu = params['JobManagerCpu']
          @JobManagerMem = params['JobManagerMem']
          @TaskManagerCpu = params['TaskManagerCpu']
          @TaskManagerMem = params['TaskManagerMem']
          @JdkVersion = params['JdkVersion']
          @Description = params['Description']
          @Name = params['Name']
          @SerialId = params['SerialId']
          @ClusterGroupName = params['ClusterGroupName']
          @TotalCpu = params['TotalCpu']
          @TotalMem = params['TotalMem']
          @WorkSpaceId = params['WorkSpaceId']
          @WorkSpaceName = params['WorkSpaceName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @LogConfig = params['LogConfig']
          @UpdateUin = params['UpdateUin']
        end
      end

      # 集群的版本相关信息
      class ClusterVersion < TencentCloud::Common::AbstractModel
        # @param Flink: 集群的Flink版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Flink: String
        # @param SupportedFlink: 集群支持的Flink版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportedFlink: Array
        # @param JdkSupportVersion: jdk支持版本
        # @type JdkSupportVersion: Array

        attr_accessor :Flink, :SupportedFlink, :JdkSupportVersion

        def initialize(flink=nil, supportedflink=nil, jdksupportversion=nil)
          @Flink = flink
          @SupportedFlink = supportedflink
          @JdkSupportVersion = jdksupportversion
        end

        def deserialize(params)
          @Flink = params['Flink']
          @SupportedFlink = params['SupportedFlink']
          unless params['JdkSupportVersion'].nil?
            @JdkSupportVersion = []
            params['JdkSupportVersion'].each do |i|
              flinkjdkversion_tmp = FlinkJdkVersion.new
              flinkjdkversion_tmp.deserialize(i)
              @JdkSupportVersion << flinkjdkversion_tmp
            end
          end
        end
      end

      # 解析Connector
      class Connectors < TencentCloud::Common::AbstractModel
        # @param ConnectionMethod: 连接方式
        # @type ConnectionMethod: String
        # @param Connector: 连接器名称
        # @type Connector: String
        # @param Existed: 是否已经被使用
        # @type Existed: Boolean

        attr_accessor :ConnectionMethod, :Connector, :Existed

        def initialize(connectionmethod=nil, connector=nil, existed=nil)
          @ConnectionMethod = connectionmethod
          @Connector = connector
          @Existed = existed
        end

        def deserialize(params)
          @ConnectionMethod = params['ConnectionMethod']
          @Connector = params['Connector']
          @Existed = params['Existed']
        end
      end

      # 复制作业单条明细
      class CopyJobItem < TencentCloud::Common::AbstractModel
        # @param SourceId: <p>需要复制的作业serial id</p>
        # @type SourceId: String
        # @param TargetClusterId: <p>目标集群的cluster serial id</p>
        # @type TargetClusterId: String
        # @param SourceName: <p>需要复制的作业名称</p>
        # @type SourceName: String
        # @param TargetName: <p>新作业的名称</p>
        # @type TargetName: String
        # @param TargetFolderId: <p>新作业的目录id</p>
        # @type TargetFolderId: String
        # @param JobType: <p>作业类型</p><p>枚举值：</p><ul><li>1： sql作业</li><li>2： jar作业</li><li>4： python作业</li></ul>
        # @type JobType: Integer

        attr_accessor :SourceId, :TargetClusterId, :SourceName, :TargetName, :TargetFolderId, :JobType

        def initialize(sourceid=nil, targetclusterid=nil, sourcename=nil, targetname=nil, targetfolderid=nil, jobtype=nil)
          @SourceId = sourceid
          @TargetClusterId = targetclusterid
          @SourceName = sourcename
          @TargetName = targetname
          @TargetFolderId = targetfolderid
          @JobType = jobtype
        end

        def deserialize(params)
          @SourceId = params['SourceId']
          @TargetClusterId = params['TargetClusterId']
          @SourceName = params['SourceName']
          @TargetName = params['TargetName']
          @TargetFolderId = params['TargetFolderId']
          @JobType = params['JobType']
        end
      end

      # 复制作业单条明细结果
      class CopyJobResult < TencentCloud::Common::AbstractModel
        # @param JobId: 原作业id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobId: String
        # @param JobName: 原作业名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobName: String
        # @param TargetJobName: 新作业名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetJobName: String
        # @param TargetJobId: 新作业id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetJobId: String
        # @param Message: 失败时候的信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String
        # @param Result: 0 成功  -1 失败
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: Integer
        # @param ClusterName: 目标集群名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterName: String
        # @param ClusterId: 目标集群id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param JobType: 作业类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobType: Integer

        attr_accessor :JobId, :JobName, :TargetJobName, :TargetJobId, :Message, :Result, :ClusterName, :ClusterId, :JobType

        def initialize(jobid=nil, jobname=nil, targetjobname=nil, targetjobid=nil, message=nil, result=nil, clustername=nil, clusterid=nil, jobtype=nil)
          @JobId = jobid
          @JobName = jobname
          @TargetJobName = targetjobname
          @TargetJobId = targetjobid
          @Message = message
          @Result = result
          @ClusterName = clustername
          @ClusterId = clusterid
          @JobType = jobtype
        end

        def deserialize(params)
          @JobId = params['JobId']
          @JobName = params['JobName']
          @TargetJobName = params['TargetJobName']
          @TargetJobId = params['TargetJobId']
          @Message = params['Message']
          @Result = params['Result']
          @ClusterName = params['ClusterName']
          @ClusterId = params['ClusterId']
          @JobType = params['JobType']
        end
      end

      # CopyJobs请求参数结构体
      class CopyJobsRequest < TencentCloud::Common::AbstractModel
        # @param JobItems: 复制明细列表
        # @type JobItems: Array
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String
        # @param TargetWorkspaceId: 目标工作空间 SerialId
        # @type TargetWorkspaceId: String

        attr_accessor :JobItems, :WorkSpaceId, :TargetWorkspaceId

        def initialize(jobitems=nil, workspaceid=nil, targetworkspaceid=nil)
          @JobItems = jobitems
          @WorkSpaceId = workspaceid
          @TargetWorkspaceId = targetworkspaceid
        end

        def deserialize(params)
          unless params['JobItems'].nil?
            @JobItems = []
            params['JobItems'].each do |i|
              copyjobitem_tmp = CopyJobItem.new
              copyjobitem_tmp.deserialize(i)
              @JobItems << copyjobitem_tmp
            end
          end
          @WorkSpaceId = params['WorkSpaceId']
          @TargetWorkspaceId = params['TargetWorkspaceId']
        end
      end

      # CopyJobs返回参数结构体
      class CopyJobsResponse < TencentCloud::Common::AbstractModel
        # @param SuccessCount: 成功条数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SuccessCount: Integer
        # @param FailCount: 失败条数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailCount: Integer
        # @param CopyJobsResults: 结果列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CopyJobsResults: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SuccessCount, :FailCount, :CopyJobsResults, :RequestId

        def initialize(successcount=nil, failcount=nil, copyjobsresults=nil, requestid=nil)
          @SuccessCount = successcount
          @FailCount = failcount
          @CopyJobsResults = copyjobsresults
          @RequestId = requestid
        end

        def deserialize(params)
          @SuccessCount = params['SuccessCount']
          @FailCount = params['FailCount']
          unless params['CopyJobsResults'].nil?
            @CopyJobsResults = []
            params['CopyJobsResults'].each do |i|
              copyjobresult_tmp = CopyJobResult.new
              copyjobresult_tmp.deserialize(i)
              @CopyJobsResults << copyjobresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateConnector请求参数结构体
      class CreateConnectorRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源id
        # @type ResourceId: String
        # @param WorkSpaceId: 空间
        # @type WorkSpaceId: String
        # @param VersionId: 资源版本
        # @type VersionId: Integer
        # @param Connector: 连接器名称
        # @type Connector: String
        # @param ConnectionMethod: 连接方式
        # @type ConnectionMethod: String

        attr_accessor :ResourceId, :WorkSpaceId, :VersionId, :Connector, :ConnectionMethod

        def initialize(resourceid=nil, workspaceid=nil, versionid=nil, connector=nil, connectionmethod=nil)
          @ResourceId = resourceid
          @WorkSpaceId = workspaceid
          @VersionId = versionid
          @Connector = connector
          @ConnectionMethod = connectionmethod
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @WorkSpaceId = params['WorkSpaceId']
          @VersionId = params['VersionId']
          @Connector = params['Connector']
          @ConnectionMethod = params['ConnectionMethod']
        end
      end

      # CreateConnector返回参数结构体
      class CreateConnectorResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CreateFolder请求参数结构体
      class CreateFolderRequest < TencentCloud::Common::AbstractModel
        # @param FolderName: 新建文件夹名
        # @type FolderName: String
        # @param ParentId: 新建文件夹的父目录ID（根目录为"root"）
        # @type ParentId: String
        # @param FolderType: 文件夹类型，0是任务文件夹，1是依赖文件夹
        # @type FolderType: Integer
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :FolderName, :ParentId, :FolderType, :WorkSpaceId

        def initialize(foldername=nil, parentid=nil, foldertype=nil, workspaceid=nil)
          @FolderName = foldername
          @ParentId = parentid
          @FolderType = foldertype
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @FolderName = params['FolderName']
          @ParentId = params['ParentId']
          @FolderType = params['FolderType']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # CreateFolder返回参数结构体
      class CreateFolderResponse < TencentCloud::Common::AbstractModel
        # @param FolderId: 新建文件夹的唯一ID
        # @type FolderId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FolderId, :RequestId

        def initialize(folderid=nil, requestid=nil)
          @FolderId = folderid
          @RequestId = requestid
        end

        def deserialize(params)
          @FolderId = params['FolderId']
          @RequestId = params['RequestId']
        end
      end

      # CreateJobConfig请求参数结构体
      class CreateJobConfigRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业Id</p>
        # @type JobId: String
        # @param EntrypointClass: <p>主类</p>
        # @type EntrypointClass: String
        # @param ProgramArgs: <p>主类入参，需要区分下Sql作业配置，Jar作业配置，Python作业配置，具体参考下面的示例值</p>
        # @type ProgramArgs: String
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param ResourceRefs: <p>资源引用数组</p>
        # @type ResourceRefs: Array
        # @param DefaultParallelism: <p>作业默认并行度</p>
        # @type DefaultParallelism: Integer
        # @param Properties: <p>系统参数</p>
        # @type Properties: Array
        # @param AutoDelete: <p>1: 作业配置达到上限之后，自动删除可删除的最早版本</p>
        # @type AutoDelete: Integer
        # @param COSBucket: <p>作业使用的 COS 存储桶名</p>
        # @type COSBucket: String
        # @param LogCollect: <p>是否采集作业日志</p>
        # @type LogCollect: Boolean
        # @param JobManagerSpec: <p>JobManager规格</p>
        # @type JobManagerSpec: Float
        # @param TaskManagerSpec: <p>TaskManager规格</p>
        # @type TaskManagerSpec: Float
        # @param ClsLogsetId: <p>CLS日志集ID</p>
        # @type ClsLogsetId: String
        # @param ClsTopicId: <p>CLS日志主题ID</p>
        # @type ClsTopicId: String
        # @param LogCollectType: <p>日志采集类型 2：CLS；3：COS</p>
        # @type LogCollectType: Integer
        # @param PythonVersion: <p>pyflink作业运行时使用的python版本</p>
        # @type PythonVersion: String
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param LogLevel: <p>日志级别</p>
        # @type LogLevel: String
        # @param AutoRecover: <p>Oceanus 平台恢复作业开关 1:开启 -1: 关闭</p>
        # @type AutoRecover: Integer
        # @param ClazzLevels: <p>类日志级别</p>
        # @type ClazzLevels: Array
        # @param ExpertModeOn: <p>是否打开专家模式</p>
        # @type ExpertModeOn: Boolean
        # @param ExpertModeConfiguration: <p>专家模式的配置</p>
        # @type ExpertModeConfiguration: :class:`Tencentcloud::Oceanus.v20190422.models.ExpertModeConfiguration`
        # @param TraceModeOn: <p>trace链路</p>
        # @type TraceModeOn: Boolean
        # @param TraceModeConfiguration: <p>trace链路配置</p>
        # @type TraceModeConfiguration: :class:`Tencentcloud::Oceanus.v20190422.models.TraceModeConfiguration`
        # @param CheckpointRetainedNum: <p>checkpoint保留个数</p>
        # @type CheckpointRetainedNum: Integer
        # @param JobGraph: <p>算子拓扑图</p>
        # @type JobGraph: :class:`Tencentcloud::Oceanus.v20190422.models.JobGraph`
        # @param EsServerlessIndex: <p>es索引名称</p>
        # @type EsServerlessIndex: String
        # @param EsServerlessSpace: <p>es索引空间</p>
        # @type EsServerlessSpace: String
        # @param FlinkVersion: <p>flink版本</p>
        # @type FlinkVersion: String
        # @param JobManagerCpu: <p>JobManager cpu</p>
        # @type JobManagerCpu: Float
        # @param JobManagerMem: <p>JobManager 内存</p>
        # @type JobManagerMem: Float
        # @param JdkVersion: <p>jdk版本</p>
        # @type JdkVersion: String
        # @param TaskManagerCpu: <p>TaskManager cpu</p>
        # @type TaskManagerCpu: Float
        # @param TaskManagerMem: <p>TaskManager 内存</p>
        # @type TaskManagerMem: Float
        # @param UseOldSystemConnector: <p>0=默认使用老的 1=使用新的</p>
        # @type UseOldSystemConnector: Integer
        # @param ProgramArgsAfterGzip: <p>压缩参数</p>
        # @type ProgramArgsAfterGzip: String
        # @param CheckpointTimeoutSecond: <p>checkpoint 超时时间</p><p>单位：秒</p>
        # @type CheckpointTimeoutSecond: Integer
        # @param CheckpointIntervalSecond: <p>checkpoint 间隔时间</p><p>单位：秒</p>
        # @type CheckpointIntervalSecond: Integer
        # @param VariableReplaceMode: <p>变量替换模式</p><p>枚举值：</p><ul><li>0： 表变量替换</li><li>1： SQL全局变量替换</li></ul><p>默认值：1</p>
        # @type VariableReplaceMode: Integer
        # @param OperatorName: <p>user</p>
        # @type OperatorName: String
        # @param ConfigScope: <p>配置更新范围 0=全量(默认) 1=仅开发 2=仅运维</p>
        # @type ConfigScope: Integer
        # @param StateCOSBucket: <p>状态桶名字</p>
        # @type StateCOSBucket: String
        # @param SessionClusterSerialId: <p>Session集群SerialId</p>
        # @type SessionClusterSerialId: String
        # @param ScheduleInterval: <p>增量作业调度间隔(秒)</p>
        # @type ScheduleInterval: Integer

        attr_accessor :JobId, :EntrypointClass, :ProgramArgs, :Remark, :ResourceRefs, :DefaultParallelism, :Properties, :AutoDelete, :COSBucket, :LogCollect, :JobManagerSpec, :TaskManagerSpec, :ClsLogsetId, :ClsTopicId, :LogCollectType, :PythonVersion, :WorkSpaceId, :LogLevel, :AutoRecover, :ClazzLevels, :ExpertModeOn, :ExpertModeConfiguration, :TraceModeOn, :TraceModeConfiguration, :CheckpointRetainedNum, :JobGraph, :EsServerlessIndex, :EsServerlessSpace, :FlinkVersion, :JobManagerCpu, :JobManagerMem, :JdkVersion, :TaskManagerCpu, :TaskManagerMem, :UseOldSystemConnector, :ProgramArgsAfterGzip, :CheckpointTimeoutSecond, :CheckpointIntervalSecond, :VariableReplaceMode, :OperatorName, :ConfigScope, :StateCOSBucket, :SessionClusterSerialId, :ScheduleInterval

        def initialize(jobid=nil, entrypointclass=nil, programargs=nil, remark=nil, resourcerefs=nil, defaultparallelism=nil, properties=nil, autodelete=nil, cosbucket=nil, logcollect=nil, jobmanagerspec=nil, taskmanagerspec=nil, clslogsetid=nil, clstopicid=nil, logcollecttype=nil, pythonversion=nil, workspaceid=nil, loglevel=nil, autorecover=nil, clazzlevels=nil, expertmodeon=nil, expertmodeconfiguration=nil, tracemodeon=nil, tracemodeconfiguration=nil, checkpointretainednum=nil, jobgraph=nil, esserverlessindex=nil, esserverlessspace=nil, flinkversion=nil, jobmanagercpu=nil, jobmanagermem=nil, jdkversion=nil, taskmanagercpu=nil, taskmanagermem=nil, useoldsystemconnector=nil, programargsaftergzip=nil, checkpointtimeoutsecond=nil, checkpointintervalsecond=nil, variablereplacemode=nil, operatorname=nil, configscope=nil, statecosbucket=nil, sessionclusterserialid=nil, scheduleinterval=nil)
          @JobId = jobid
          @EntrypointClass = entrypointclass
          @ProgramArgs = programargs
          @Remark = remark
          @ResourceRefs = resourcerefs
          @DefaultParallelism = defaultparallelism
          @Properties = properties
          @AutoDelete = autodelete
          @COSBucket = cosbucket
          @LogCollect = logcollect
          @JobManagerSpec = jobmanagerspec
          @TaskManagerSpec = taskmanagerspec
          @ClsLogsetId = clslogsetid
          @ClsTopicId = clstopicid
          @LogCollectType = logcollecttype
          @PythonVersion = pythonversion
          @WorkSpaceId = workspaceid
          @LogLevel = loglevel
          @AutoRecover = autorecover
          @ClazzLevels = clazzlevels
          @ExpertModeOn = expertmodeon
          @ExpertModeConfiguration = expertmodeconfiguration
          @TraceModeOn = tracemodeon
          @TraceModeConfiguration = tracemodeconfiguration
          @CheckpointRetainedNum = checkpointretainednum
          @JobGraph = jobgraph
          @EsServerlessIndex = esserverlessindex
          @EsServerlessSpace = esserverlessspace
          @FlinkVersion = flinkversion
          @JobManagerCpu = jobmanagercpu
          @JobManagerMem = jobmanagermem
          @JdkVersion = jdkversion
          @TaskManagerCpu = taskmanagercpu
          @TaskManagerMem = taskmanagermem
          @UseOldSystemConnector = useoldsystemconnector
          @ProgramArgsAfterGzip = programargsaftergzip
          @CheckpointTimeoutSecond = checkpointtimeoutsecond
          @CheckpointIntervalSecond = checkpointintervalsecond
          @VariableReplaceMode = variablereplacemode
          @OperatorName = operatorname
          @ConfigScope = configscope
          @StateCOSBucket = statecosbucket
          @SessionClusterSerialId = sessionclusterserialid
          @ScheduleInterval = scheduleinterval
        end

        def deserialize(params)
          @JobId = params['JobId']
          @EntrypointClass = params['EntrypointClass']
          @ProgramArgs = params['ProgramArgs']
          @Remark = params['Remark']
          unless params['ResourceRefs'].nil?
            @ResourceRefs = []
            params['ResourceRefs'].each do |i|
              resourceref_tmp = ResourceRef.new
              resourceref_tmp.deserialize(i)
              @ResourceRefs << resourceref_tmp
            end
          end
          @DefaultParallelism = params['DefaultParallelism']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              property_tmp = Property.new
              property_tmp.deserialize(i)
              @Properties << property_tmp
            end
          end
          @AutoDelete = params['AutoDelete']
          @COSBucket = params['COSBucket']
          @LogCollect = params['LogCollect']
          @JobManagerSpec = params['JobManagerSpec']
          @TaskManagerSpec = params['TaskManagerSpec']
          @ClsLogsetId = params['ClsLogsetId']
          @ClsTopicId = params['ClsTopicId']
          @LogCollectType = params['LogCollectType']
          @PythonVersion = params['PythonVersion']
          @WorkSpaceId = params['WorkSpaceId']
          @LogLevel = params['LogLevel']
          @AutoRecover = params['AutoRecover']
          unless params['ClazzLevels'].nil?
            @ClazzLevels = []
            params['ClazzLevels'].each do |i|
              clazzlevel_tmp = ClazzLevel.new
              clazzlevel_tmp.deserialize(i)
              @ClazzLevels << clazzlevel_tmp
            end
          end
          @ExpertModeOn = params['ExpertModeOn']
          unless params['ExpertModeConfiguration'].nil?
            @ExpertModeConfiguration = ExpertModeConfiguration.new
            @ExpertModeConfiguration.deserialize(params['ExpertModeConfiguration'])
          end
          @TraceModeOn = params['TraceModeOn']
          unless params['TraceModeConfiguration'].nil?
            @TraceModeConfiguration = TraceModeConfiguration.new
            @TraceModeConfiguration.deserialize(params['TraceModeConfiguration'])
          end
          @CheckpointRetainedNum = params['CheckpointRetainedNum']
          unless params['JobGraph'].nil?
            @JobGraph = JobGraph.new
            @JobGraph.deserialize(params['JobGraph'])
          end
          @EsServerlessIndex = params['EsServerlessIndex']
          @EsServerlessSpace = params['EsServerlessSpace']
          @FlinkVersion = params['FlinkVersion']
          @JobManagerCpu = params['JobManagerCpu']
          @JobManagerMem = params['JobManagerMem']
          @JdkVersion = params['JdkVersion']
          @TaskManagerCpu = params['TaskManagerCpu']
          @TaskManagerMem = params['TaskManagerMem']
          @UseOldSystemConnector = params['UseOldSystemConnector']
          @ProgramArgsAfterGzip = params['ProgramArgsAfterGzip']
          @CheckpointTimeoutSecond = params['CheckpointTimeoutSecond']
          @CheckpointIntervalSecond = params['CheckpointIntervalSecond']
          @VariableReplaceMode = params['VariableReplaceMode']
          @OperatorName = params['OperatorName']
          @ConfigScope = params['ConfigScope']
          @StateCOSBucket = params['StateCOSBucket']
          @SessionClusterSerialId = params['SessionClusterSerialId']
          @ScheduleInterval = params['ScheduleInterval']
        end
      end

      # CreateJobConfig返回参数结构体
      class CreateJobConfigResponse < TencentCloud::Common::AbstractModel
        # @param Version: <p>作业配置版本号</p>
        # @type Version: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Version, :RequestId

        def initialize(version=nil, requestid=nil)
          @Version = version
          @RequestId = requestid
        end

        def deserialize(params)
          @Version = params['Version']
          @RequestId = params['RequestId']
        end
      end

      # CreateJob请求参数结构体
      class CreateJobRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>作业名称，允许输入长度小于50个字符的中文、英文、数字、-（横线）、_（下划线）、.（点），且符号必须半角字符。注意作业名不能和现有作业同名</p>
        # @type Name: String
        # @param JobType: <p>作业的类型，1 表示 SQL 作业，2 表示 JAR 作业</p>
        # @type JobType: Integer
        # @param ClusterType: <p>集群的类型，1 表示共享集群，2 表示独享集群</p>
        # @type ClusterType: Integer
        # @param ClusterId: <p>当 ClusterType=2 时，必选，用来指定该作业提交的独享集群 ID</p>
        # @type ClusterId: String
        # @param CuMem: <p>设置每 CU 的内存规格，单位为 GB，支持 2、4、8、16（需申请开通白名单后使用）。默认为 4，即 1 CU 对应 4 GB 的运行内存</p>
        # @type CuMem: Integer
        # @param Remark: <p>作业的备注信息，可以随意设置</p>
        # @type Remark: String
        # @param FolderId: <p>作业名所属文件夹ID，根目录为&quot;root&quot;</p>
        # @type FolderId: String
        # @param FlinkVersion: <p>作业运行的Flink版本</p>
        # @type FlinkVersion: String
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param Tags: <p>作业标签</p>
        # @type Tags: Array
        # @param Description: <p>作业描述</p>
        # @type Description: String
        # @param OpenJobDefaultAlarm: <p>开启默认告警</p>
        # @type OpenJobDefaultAlarm: Integer
        # @param Uid: <p>用户Uid</p>
        # @type Uid: Integer
        # @param JdkVersion: <p>jdk版本</p>
        # @type JdkVersion: String
        # @param RunningMode: <p>运行模式</p><p>枚举值：</p><ul><li>0： 流</li><li>1： 批</li><li>2： 增量</li></ul>
        # @type RunningMode: Integer
        # @param ScheduleEnabled: <p>增量作业开启调度</p>
        # @type ScheduleEnabled: Integer

        attr_accessor :Name, :JobType, :ClusterType, :ClusterId, :CuMem, :Remark, :FolderId, :FlinkVersion, :WorkSpaceId, :Tags, :Description, :OpenJobDefaultAlarm, :Uid, :JdkVersion, :RunningMode, :ScheduleEnabled

        def initialize(name=nil, jobtype=nil, clustertype=nil, clusterid=nil, cumem=nil, remark=nil, folderid=nil, flinkversion=nil, workspaceid=nil, tags=nil, description=nil, openjobdefaultalarm=nil, uid=nil, jdkversion=nil, runningmode=nil, scheduleenabled=nil)
          @Name = name
          @JobType = jobtype
          @ClusterType = clustertype
          @ClusterId = clusterid
          @CuMem = cumem
          @Remark = remark
          @FolderId = folderid
          @FlinkVersion = flinkversion
          @WorkSpaceId = workspaceid
          @Tags = tags
          @Description = description
          @OpenJobDefaultAlarm = openjobdefaultalarm
          @Uid = uid
          @JdkVersion = jdkversion
          @RunningMode = runningmode
          @ScheduleEnabled = scheduleenabled
        end

        def deserialize(params)
          @Name = params['Name']
          @JobType = params['JobType']
          @ClusterType = params['ClusterType']
          @ClusterId = params['ClusterId']
          @CuMem = params['CuMem']
          @Remark = params['Remark']
          @FolderId = params['FolderId']
          @FlinkVersion = params['FlinkVersion']
          @WorkSpaceId = params['WorkSpaceId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @Description = params['Description']
          @OpenJobDefaultAlarm = params['OpenJobDefaultAlarm']
          @Uid = params['Uid']
          @JdkVersion = params['JdkVersion']
          @RunningMode = params['RunningMode']
          @ScheduleEnabled = params['ScheduleEnabled']
        end
      end

      # CreateJob返回参数结构体
      class CreateJobResponse < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业Id</p>
        # @type JobId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobId, :RequestId

        def initialize(jobid=nil, requestid=nil)
          @JobId = jobid
          @RequestId = requestid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @RequestId = params['RequestId']
        end
      end

      # CreateMetaDatabase请求参数结构体
      class CreateMetaDatabaseRequest < TencentCloud::Common::AbstractModel
        # @param CatalogId: 无
        # @type CatalogId: Integer
        # @param DatabaseName: 库名
        # @type DatabaseName: String
        # @param Comment: 备注
        # @type Comment: String
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :CatalogId, :DatabaseName, :Comment, :WorkSpaceId

        def initialize(catalogid=nil, databasename=nil, comment=nil, workspaceid=nil)
          @CatalogId = catalogid
          @DatabaseName = databasename
          @Comment = comment
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @CatalogId = params['CatalogId']
          @DatabaseName = params['DatabaseName']
          @Comment = params['Comment']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # CreateMetaDatabase返回参数结构体
      class CreateMetaDatabaseResponse < TencentCloud::Common::AbstractModel
        # @param DatabaseId: 无
        # @type DatabaseId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatabaseId, :RequestId

        def initialize(databaseid=nil, requestid=nil)
          @DatabaseId = databaseid
          @RequestId = requestid
        end

        def deserialize(params)
          @DatabaseId = params['DatabaseId']
          @RequestId = params['RequestId']
        end
      end

      # CreateMetaTable请求参数结构体
      class CreateMetaTableRequest < TencentCloud::Common::AbstractModel
        # @param CatalogId: <p>Catalog Id</p>
        # @type CatalogId: Integer
        # @param DatabaseId: <p>库Id</p>
        # @type DatabaseId: Integer
        # @param SqlCode: <p>建表语句</p><p>参数格式：需要base64加密</p>
        # @type SqlCode: String
        # @param Comment: <p>备注</p>
        # @type Comment: String
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String
        # @param ResourceRefs: <p>引用资源</p>
        # @type ResourceRefs: Array
        # @param FlinkVersion: <p>Flink版本</p>
        # @type FlinkVersion: String
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param AsyncTaskId: <p>异步id</p>
        # @type AsyncTaskId: String

        attr_accessor :CatalogId, :DatabaseId, :SqlCode, :Comment, :ClusterId, :ResourceRefs, :FlinkVersion, :WorkSpaceId, :AsyncTaskId

        def initialize(catalogid=nil, databaseid=nil, sqlcode=nil, comment=nil, clusterid=nil, resourcerefs=nil, flinkversion=nil, workspaceid=nil, asynctaskid=nil)
          @CatalogId = catalogid
          @DatabaseId = databaseid
          @SqlCode = sqlcode
          @Comment = comment
          @ClusterId = clusterid
          @ResourceRefs = resourcerefs
          @FlinkVersion = flinkversion
          @WorkSpaceId = workspaceid
          @AsyncTaskId = asynctaskid
        end

        def deserialize(params)
          @CatalogId = params['CatalogId']
          @DatabaseId = params['DatabaseId']
          @SqlCode = params['SqlCode']
          @Comment = params['Comment']
          @ClusterId = params['ClusterId']
          unless params['ResourceRefs'].nil?
            @ResourceRefs = []
            params['ResourceRefs'].each do |i|
              resourceref_tmp = ResourceRef.new
              resourceref_tmp.deserialize(i)
              @ResourceRefs << resourceref_tmp
            end
          end
          @FlinkVersion = params['FlinkVersion']
          @WorkSpaceId = params['WorkSpaceId']
          @AsyncTaskId = params['AsyncTaskId']
        end
      end

      # CreateMetaTable返回参数结构体
      class CreateMetaTableResponse < TencentCloud::Common::AbstractModel
        # @param TableId: <p>表Id</p>
        # @type TableId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TableId, :RequestId

        def initialize(tableid=nil, requestid=nil)
          @TableId = tableid
          @RequestId = requestid
        end

        def deserialize(params)
          @TableId = params['TableId']
          @RequestId = params['RequestId']
        end
      end

      # CreateOceanusCluster请求参数结构体
      class CreateOceanusClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterName: <p>集群名称</p><p>入参限制：支持1-50个英文、汉字、数字、连接线-或下划线_</p>
        # @type ClusterName: String
        # @param RegionId: <p>地域Id，可通过地域管理系统<a href="https://cloud.tencent.com/document/api/1596/77930"> DescribeRegions</a>查询Product参数设置 oceanus</p>
        # @type RegionId: Integer
        # @param ZoneId: <p>可用区Id，可通过地域管理系统<a href="https://cloud.tencent.com/document/api/1596/77929"> DescribeZones</a>查询<br>Product参数设置 oceanus</p>
        # @type ZoneId: Integer
        # @param LoginPassword: <p>FlinkUI访问密码</p><p>用户名与密码将用于登录查看作业的 Flink UI 界面，集群用户名:admin</p>
        # @type LoginPassword: String
        # @param VpcDescriptions: <p>流计算通过 VPC 和弹性网卡来访问同地域中的其他云产品资源，并需要占用一定的子网 IP 数量，请确保所选子网的可用 IP 数量充足 如现有网络不符合您的要求，请前往 VPC 控制台<a href="https://console.cloud.tencent.com/vpc/vpc?rid=undefined">新建私有网络</a> 或 <a href="https://console.cloud.tencent.com/vpc/subnet?rid=undefined">新建子网</a></p>
        # @type VpcDescriptions: Array
        # @param DefaultCOSBucket: <p>流计算使用对象存储 COS 来保存作业的 checkpoint、jar 包、或投递日志等，如本地域无可用存储桶，请前往<a href="https://console.cloud.tencent.com/cos5">对象存储控制台</a>新建 为了保证您的正常使用，对应COS的生命周期配置请参考<a href="https://cloud.tencent.com/document/product/436/33417?from=console_document_search">文档</a></p>
        # @type DefaultCOSBucket: String
        # @param CU: <p>集群CU数， 12 CU 是流计算的最小计算资源和计费单位，1CU 包含1个 CPU 和 4GB 内存。 当CU数大于等于 48 时，减免管理节点费用。</p>
        # @type CU: Integer
        # @param Remark: <p>集群描述</p><p>入参限制：支持1-50个英文、汉字、数字、连接线-或下划线_</p>
        # @type Remark: String
        # @param Period: <p>购买时长，以月为单位</p><p>取值范围：[1, 48]</p>
        # @type Period: Integer
        # @param InstanceChargeType: <p>集群计费类型</p><p>枚举值：</p><ul><li>PREPAID： 包年包月</li><li>POSTPAID_BY_SECOND： 按量计费</li></ul><p>默认值：POSTPAID_BY_SECOND</p>
        # @type InstanceChargeType: String
        # @param ClusterType: <p>集群类型</p><p>枚举值：</p><ul><li>MULTI_AZ_CLUSTER： 多可用区集群</li></ul>
        # @type ClusterType: String
        # @param RenewFlag: <p>自动续费标识</p><p>枚举值：</p><ul><li>NOTIFY_AND_MANUAL_RENEW： 通知并手动续费</li><li>NOTIFY_AND_AUTO_RENEW： 通知并自动续费</li><li>DISABLE_NOTIFY_AND_MANUAL_RENEW： 不通知并不自动续费</li></ul><p>默认值：NOTIFY_AND_MANUAL_RENEW</p><p>InstanceChargeType设置PREPAID时，对应包年包月集群，需要设置自动续费标识，按量计费集群不需要设置</p>
        # @type RenewFlag: String
        # @param FlinkWebUINetworkAccessType: <p>Flink UI访问类型设置</p><p>枚举值：</p><ul><li>NetworkAccess_INTERNAL： 内网访问</li><li>NetworkAccess_EXTERNAL： 公网访问</li></ul><p>默认值：NetworkAccess_EXTERNAL</p>
        # @type FlinkWebUINetworkAccessType: String
        # @param SlaveVpcDescriptions: <p>多可用区VPC</p>
        # @type SlaveVpcDescriptions: Array
        # @param CUMemory: <p>核心内存比值，只支持 [0，2，4，8]</p>
        # @type CUMemory: Integer

        attr_accessor :ClusterName, :RegionId, :ZoneId, :LoginPassword, :VpcDescriptions, :DefaultCOSBucket, :CU, :Remark, :Period, :InstanceChargeType, :ClusterType, :RenewFlag, :FlinkWebUINetworkAccessType, :SlaveVpcDescriptions, :CUMemory

        def initialize(clustername=nil, regionid=nil, zoneid=nil, loginpassword=nil, vpcdescriptions=nil, defaultcosbucket=nil, cu=nil, remark=nil, period=nil, instancechargetype=nil, clustertype=nil, renewflag=nil, flinkwebuinetworkaccesstype=nil, slavevpcdescriptions=nil, cumemory=nil)
          @ClusterName = clustername
          @RegionId = regionid
          @ZoneId = zoneid
          @LoginPassword = loginpassword
          @VpcDescriptions = vpcdescriptions
          @DefaultCOSBucket = defaultcosbucket
          @CU = cu
          @Remark = remark
          @Period = period
          @InstanceChargeType = instancechargetype
          @ClusterType = clustertype
          @RenewFlag = renewflag
          @FlinkWebUINetworkAccessType = flinkwebuinetworkaccesstype
          @SlaveVpcDescriptions = slavevpcdescriptions
          @CUMemory = cumemory
        end

        def deserialize(params)
          @ClusterName = params['ClusterName']
          @RegionId = params['RegionId']
          @ZoneId = params['ZoneId']
          @LoginPassword = params['LoginPassword']
          unless params['VpcDescriptions'].nil?
            @VpcDescriptions = []
            params['VpcDescriptions'].each do |i|
              vpcdescription_tmp = VPCDescription.new
              vpcdescription_tmp.deserialize(i)
              @VpcDescriptions << vpcdescription_tmp
            end
          end
          @DefaultCOSBucket = params['DefaultCOSBucket']
          @CU = params['CU']
          @Remark = params['Remark']
          @Period = params['Period']
          @InstanceChargeType = params['InstanceChargeType']
          @ClusterType = params['ClusterType']
          @RenewFlag = params['RenewFlag']
          @FlinkWebUINetworkAccessType = params['FlinkWebUINetworkAccessType']
          unless params['SlaveVpcDescriptions'].nil?
            @SlaveVpcDescriptions = []
            params['SlaveVpcDescriptions'].each do |i|
              slavevpcdescriptions_tmp = SlaveVpcDescriptions.new
              slavevpcdescriptions_tmp.deserialize(i)
              @SlaveVpcDescriptions << slavevpcdescriptions_tmp
            end
          end
          @CUMemory = params['CUMemory']
        end
      end

      # CreateOceanusCluster返回参数结构体
      class CreateOceanusClusterResponse < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>创建的集群ID</p><p>参数格式：cluster-xxx</p>
        # @type ClusterId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterId, :RequestId

        def initialize(clusterid=nil, requestid=nil)
          @ClusterId = clusterid
          @RequestId = requestid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @RequestId = params['RequestId']
        end
      end

      # CreateResourceConfig请求参数结构体
      class CreateResourceConfigRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String
        # @param ResourceLoc: <p>位置信息</p>
        # @type ResourceLoc: :class:`Tencentcloud::Oceanus.v20190422.models.ResourceLoc`
        # @param Remark: <p>资源描述信息</p>
        # @type Remark: String
        # @param AutoDelete: <p>1： 资源版本达到上限，自动删除最早可删除的版本</p>
        # @type AutoDelete: Integer
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String

        attr_accessor :ResourceId, :ResourceLoc, :Remark, :AutoDelete, :WorkSpaceId

        def initialize(resourceid=nil, resourceloc=nil, remark=nil, autodelete=nil, workspaceid=nil)
          @ResourceId = resourceid
          @ResourceLoc = resourceloc
          @Remark = remark
          @AutoDelete = autodelete
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          unless params['ResourceLoc'].nil?
            @ResourceLoc = ResourceLoc.new
            @ResourceLoc.deserialize(params['ResourceLoc'])
          end
          @Remark = params['Remark']
          @AutoDelete = params['AutoDelete']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # CreateResourceConfig返回参数结构体
      class CreateResourceConfigResponse < TencentCloud::Common::AbstractModel
        # @param Version: <p>资源版本ID</p>
        # @type Version: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Version, :RequestId

        def initialize(version=nil, requestid=nil)
          @Version = version
          @RequestId = requestid
        end

        def deserialize(params)
          @Version = params['Version']
          @RequestId = params['RequestId']
        end
      end

      # CreateResource请求参数结构体
      class CreateResourceRequest < TencentCloud::Common::AbstractModel
        # @param ResourceLoc: <p>资源位置</p>
        # @type ResourceLoc: :class:`Tencentcloud::Oceanus.v20190422.models.ResourceLoc`
        # @param ResourceType: <p>资源类型。目前只支持 JAR，取值为 1</p>
        # @type ResourceType: Integer
        # @param Remark: <p>资源描述</p>
        # @type Remark: String
        # @param Name: <p>资源名称</p>
        # @type Name: String
        # @param ResourceConfigRemark: <p>资源版本描述</p>
        # @type ResourceConfigRemark: String
        # @param FolderId: <p>目录ID</p>
        # @type FolderId: String
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String

        attr_accessor :ResourceLoc, :ResourceType, :Remark, :Name, :ResourceConfigRemark, :FolderId, :WorkSpaceId

        def initialize(resourceloc=nil, resourcetype=nil, remark=nil, name=nil, resourceconfigremark=nil, folderid=nil, workspaceid=nil)
          @ResourceLoc = resourceloc
          @ResourceType = resourcetype
          @Remark = remark
          @Name = name
          @ResourceConfigRemark = resourceconfigremark
          @FolderId = folderid
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          unless params['ResourceLoc'].nil?
            @ResourceLoc = ResourceLoc.new
            @ResourceLoc.deserialize(params['ResourceLoc'])
          end
          @ResourceType = params['ResourceType']
          @Remark = params['Remark']
          @Name = params['Name']
          @ResourceConfigRemark = params['ResourceConfigRemark']
          @FolderId = params['FolderId']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # CreateResource返回参数结构体
      class CreateResourceResponse < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String
        # @param Version: <p>资源版本</p>
        # @type Version: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceId, :Version, :RequestId

        def initialize(resourceid=nil, version=nil, requestid=nil)
          @ResourceId = resourceid
          @Version = version
          @RequestId = requestid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Version = params['Version']
          @RequestId = params['RequestId']
        end
      end

      # CreateVariable请求参数结构体
      class CreateVariableRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>变量名</p>
        # @type Name: String
        # @param Value: <p>变量值</p>
        # @type Value: String
        # @param Type: <p>变量类型  1：显式   2：隐藏</p>
        # @type Type: Integer
        # @param Remark: <p>描述信息</p>
        # @type Remark: String
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param ValueType: <p>变量值类型</p><p>枚举值：</p><ul><li>0： 自定义变量</li><li>1： 凭据值</li></ul>
        # @type ValueType: Integer
        # @param SecretRegion: <p>凭据所在地域</p>
        # @type SecretRegion: String
        # @param SecretName: <p>凭据名称</p>
        # @type SecretName: String
        # @param SecretVersionId: <p>凭据版本</p>
        # @type SecretVersionId: String
        # @param SecretValueMd5: <p>凭据值md5</p>
        # @type SecretValueMd5: String

        attr_accessor :Name, :Value, :Type, :Remark, :WorkSpaceId, :ValueType, :SecretRegion, :SecretName, :SecretVersionId, :SecretValueMd5

        def initialize(name=nil, value=nil, type=nil, remark=nil, workspaceid=nil, valuetype=nil, secretregion=nil, secretname=nil, secretversionid=nil, secretvaluemd5=nil)
          @Name = name
          @Value = value
          @Type = type
          @Remark = remark
          @WorkSpaceId = workspaceid
          @ValueType = valuetype
          @SecretRegion = secretregion
          @SecretName = secretname
          @SecretVersionId = secretversionid
          @SecretValueMd5 = secretvaluemd5
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          @Type = params['Type']
          @Remark = params['Remark']
          @WorkSpaceId = params['WorkSpaceId']
          @ValueType = params['ValueType']
          @SecretRegion = params['SecretRegion']
          @SecretName = params['SecretName']
          @SecretVersionId = params['SecretVersionId']
          @SecretValueMd5 = params['SecretValueMd5']
        end
      end

      # CreateVariable返回参数结构体
      class CreateVariableResponse < TencentCloud::Common::AbstractModel
        # @param VariableId: <p>变量Id</p>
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

      # CreateWorkSpace请求参数结构体
      class CreateWorkSpaceRequest < TencentCloud::Common::AbstractModel
        # @param WorkSpaceName: <p>工作空间名称</p>
        # @type WorkSpaceName: String
        # @param Description: <p>项目空间备注</p>
        # @type Description: String
        # @param Tags: <p>空间标签</p>
        # @type Tags: Array

        attr_accessor :WorkSpaceName, :Description, :Tags

        def initialize(workspacename=nil, description=nil, tags=nil)
          @WorkSpaceName = workspacename
          @Description = description
          @Tags = tags
        end

        def deserialize(params)
          @WorkSpaceName = params['WorkSpaceName']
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

      # CreateWorkSpace返回参数结构体
      class CreateWorkSpaceResponse < TencentCloud::Common::AbstractModel
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WorkSpaceId, :RequestId

        def initialize(workspaceid=nil, requestid=nil)
          @WorkSpaceId = workspaceid
          @RequestId = requestid
        end

        def deserialize(params)
          @WorkSpaceId = params['WorkSpaceId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteFolders请求参数结构体
      class DeleteFoldersRequest < TencentCloud::Common::AbstractModel
        # @param FolderIds: 需删除的文件夹唯一ID
        # @type FolderIds: Array
        # @param FolderType: 文件夹类型，0是任务文件夹，1是依赖文件夹
        # @type FolderType: Integer
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :FolderIds, :FolderType, :WorkSpaceId

        def initialize(folderids=nil, foldertype=nil, workspaceid=nil)
          @FolderIds = folderids
          @FolderType = foldertype
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @FolderIds = params['FolderIds']
          @FolderType = params['FolderType']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DeleteFolders返回参数结构体
      class DeleteFoldersResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteJobConfigs请求参数结构体
      class DeleteJobConfigsRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业ID</p>
        # @type JobId: String
        # @param JobConfigVersions: <p>作业配置版本数组</p>
        # @type JobConfigVersions: Array
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param ConfigScope: <p>配置更新范围 0=全量(默认) 1=仅开发 2=仅运维</p><p>取值范围：[0, 2]</p>
        # @type ConfigScope: Integer

        attr_accessor :JobId, :JobConfigVersions, :WorkSpaceId, :ConfigScope

        def initialize(jobid=nil, jobconfigversions=nil, workspaceid=nil, configscope=nil)
          @JobId = jobid
          @JobConfigVersions = jobconfigversions
          @WorkSpaceId = workspaceid
          @ConfigScope = configscope
        end

        def deserialize(params)
          @JobId = params['JobId']
          @JobConfigVersions = params['JobConfigVersions']
          @WorkSpaceId = params['WorkSpaceId']
          @ConfigScope = params['ConfigScope']
        end
      end

      # DeleteJobConfigs返回参数结构体
      class DeleteJobConfigsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteJobs请求参数结构体
      class DeleteJobsRequest < TencentCloud::Common::AbstractModel
        # @param JobIds: 作业Id列表
        # @type JobIds: Array
        # @param WorkSpaceId: 工作空间Id
        # @type WorkSpaceId: String
        # @param JobNames: 作业名称列表
        # @type JobNames: Array

        attr_accessor :JobIds, :WorkSpaceId, :JobNames

        def initialize(jobids=nil, workspaceid=nil, jobnames=nil)
          @JobIds = jobids
          @WorkSpaceId = workspaceid
          @JobNames = jobnames
        end

        def deserialize(params)
          @JobIds = params['JobIds']
          @WorkSpaceId = params['WorkSpaceId']
          @JobNames = params['JobNames']
        end
      end

      # DeleteJobs返回参数结构体
      class DeleteJobsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteOceanusCluster请求参数结构体
      class DeleteOceanusClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p><p>参数格式：cluster-xxxx</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DeleteOceanusCluster返回参数结构体
      class DeleteOceanusClusterResponse < TencentCloud::Common::AbstractModel
        # @param TaskExecResult: <p>参数值success代表操作执行成功</p>
        # @type TaskExecResult: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskExecResult, :RequestId

        def initialize(taskexecresult=nil, requestid=nil)
          @TaskExecResult = taskexecresult
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskExecResult = params['TaskExecResult']
          @RequestId = params['RequestId']
        end
      end

      # DeleteResourceConfigs请求参数结构体
      class DeleteResourceConfigsRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String
        # @param ResourceConfigVersions: <p>资源版本数组</p>
        # @type ResourceConfigVersions: Array
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String

        attr_accessor :ResourceId, :ResourceConfigVersions, :WorkSpaceId

        def initialize(resourceid=nil, resourceconfigversions=nil, workspaceid=nil)
          @ResourceId = resourceid
          @ResourceConfigVersions = resourceconfigversions
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @ResourceConfigVersions = params['ResourceConfigVersions']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DeleteResourceConfigs返回参数结构体
      class DeleteResourceConfigsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteResources请求参数结构体
      class DeleteResourcesRequest < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 待删除资源ID列表
        # @type ResourceIds: Array
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :ResourceIds, :WorkSpaceId

        def initialize(resourceids=nil, workspaceid=nil)
          @ResourceIds = resourceids
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DeleteResources返回参数结构体
      class DeleteResourcesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteTableConfig请求参数结构体
      class DeleteTableConfigRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业ID</p>
        # @type JobId: String
        # @param DebugId: <p>调试作业ID</p>
        # @type DebugId: Integer
        # @param TableName: <p>表名</p>
        # @type TableName: String
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String

        attr_accessor :JobId, :DebugId, :TableName, :WorkSpaceId

        def initialize(jobid=nil, debugid=nil, tablename=nil, workspaceid=nil)
          @JobId = jobid
          @DebugId = debugid
          @TableName = tablename
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @DebugId = params['DebugId']
          @TableName = params['TableName']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DeleteTableConfig返回参数结构体
      class DeleteTableConfigResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteWorkSpace请求参数结构体
      class DeleteWorkSpaceRequest < TencentCloud::Common::AbstractModel
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :WorkSpaceId

        def initialize(workspaceid=nil)
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DeleteWorkSpace返回参数结构体
      class DeleteWorkSpaceResponse < TencentCloud::Common::AbstractModel
        # @param Delete: 是否删除
        # @type Delete: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Delete, :RequestId

        def initialize(delete=nil, requestid=nil)
          @Delete = delete
          @RequestId = requestid
        end

        def deserialize(params)
          @Delete = params['Delete']
          @RequestId = params['RequestId']
        end
      end

      # 需要删除的Tag数据结构
      class DeletedTag < TencentCloud::Common::AbstractModel
        # @param TagKey: <p>tag key名字</p>
        # @type TagKey: String

        attr_accessor :TagKey

        def initialize(tagkey=nil)
          @TagKey = tagkey
        end

        def deserialize(params)
          @TagKey = params['TagKey']
        end
      end

      # DescribeClusters请求参数结构体
      class DescribeClustersRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIds: <p>按照一个或者多个集群 ID 查询，每次请求的集群上限为 100</p>
        # @type ClusterIds: Array
        # @param Offset: <p>偏移量，默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>请求的集群数量，默认 20，最大值 100</p>
        # @type Limit: Integer
        # @param OrderType: <p>集群信息结果排序规则，1 按时间降序，2 按照时间升序，3  按照状态排序</p>
        # @type OrderType: Integer
        # @param Filters: <p>过滤规则</p><ul><li>Name<br>  按照集群的名字进行模糊查询。例如：测试<br>  类型： String<br>  必选： 否</li></ul>
        # @type Filters: Array
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String

        attr_accessor :ClusterIds, :Offset, :Limit, :OrderType, :Filters, :WorkSpaceId

        def initialize(clusterids=nil, offset=nil, limit=nil, ordertype=nil, filters=nil, workspaceid=nil)
          @ClusterIds = clusterids
          @Offset = offset
          @Limit = limit
          @OrderType = ordertype
          @Filters = filters
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @ClusterIds = params['ClusterIds']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderType = params['OrderType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DescribeClusters返回参数结构体
      class DescribeClustersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>集群总数</p>
        # @type TotalCount: Integer
        # @param ClusterSet: <p>集群列表</p>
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
              cluster_tmp = Cluster.new
              cluster_tmp.deserialize(i)
              @ClusterSet << cluster_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFolder请求参数结构体
      class DescribeFolderRequest < TencentCloud::Common::AbstractModel
        # @param FolderId: folder id
        # @type FolderId: String
        # @param WorkSpaceId: workspace id
        # @type WorkSpaceId: String
        # @param FolderType: 1:资源文件夹
        # 其他:作业文件夹
        # @type FolderType: Integer

        attr_accessor :FolderId, :WorkSpaceId, :FolderType

        def initialize(folderid=nil, workspaceid=nil, foldertype=nil)
          @FolderId = folderid
          @WorkSpaceId = workspaceid
          @FolderType = foldertype
        end

        def deserialize(params)
          @FolderId = params['FolderId']
          @WorkSpaceId = params['WorkSpaceId']
          @FolderType = params['FolderType']
        end
      end

      # DescribeFolder返回参数结构体
      class DescribeFolderResponse < TencentCloud::Common::AbstractModel
        # @param FolderId: folder id
        # @type FolderId: String
        # @param FolderName: folder name
        # @type FolderName: String
        # @param ParentId: 父文件夹id
        # @type ParentId: String
        # @param FolderType: 文件夹类型
        # @type FolderType: Integer
        # @param WorkSpaceId: workspace id
        # @type WorkSpaceId: String
        # @param SubFolderInfo: 子文件夹信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubFolderInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FolderId, :FolderName, :ParentId, :FolderType, :WorkSpaceId, :SubFolderInfo, :RequestId

        def initialize(folderid=nil, foldername=nil, parentid=nil, foldertype=nil, workspaceid=nil, subfolderinfo=nil, requestid=nil)
          @FolderId = folderid
          @FolderName = foldername
          @ParentId = parentid
          @FolderType = foldertype
          @WorkSpaceId = workspaceid
          @SubFolderInfo = subfolderinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @FolderId = params['FolderId']
          @FolderName = params['FolderName']
          @ParentId = params['ParentId']
          @FolderType = params['FolderType']
          @WorkSpaceId = params['WorkSpaceId']
          unless params['SubFolderInfo'].nil?
            @SubFolderInfo = []
            params['SubFolderInfo'].each do |i|
              subfolderinfo_tmp = SubFolderInfo.new
              subfolderinfo_tmp.deserialize(i)
              @SubFolderInfo << subfolderinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobConfigs请求参数结构体
      class DescribeJobConfigsRequest < TencentCloud::Common::AbstractModel
        # @param JobId: 作业Id
        # @type JobId: String
        # @param JobConfigVersions: 作业配置版本
        # @type JobConfigVersions: Array
        # @param Offset: 偏移量，默认0
        # @type Offset: Integer
        # @param Limit: 分页大小，默认20，最大100
        # @type Limit: Integer
        # @param Filters: 过滤条件
        # @type Filters: Array
        # @param OnlyDraft: true 表示只展示草稿
        # @type OnlyDraft: Boolean
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :JobId, :JobConfigVersions, :Offset, :Limit, :Filters, :OnlyDraft, :WorkSpaceId

        def initialize(jobid=nil, jobconfigversions=nil, offset=nil, limit=nil, filters=nil, onlydraft=nil, workspaceid=nil)
          @JobId = jobid
          @JobConfigVersions = jobconfigversions
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @OnlyDraft = onlydraft
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @JobConfigVersions = params['JobConfigVersions']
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
          @OnlyDraft = params['OnlyDraft']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DescribeJobConfigs返回参数结构体
      class DescribeJobConfigsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总的配置版本数量
        # @type TotalCount: Integer
        # @param JobConfigSet: 作业配置列表
        # @type JobConfigSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :JobConfigSet, :RequestId

        def initialize(totalcount=nil, jobconfigset=nil, requestid=nil)
          @TotalCount = totalcount
          @JobConfigSet = jobconfigset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['JobConfigSet'].nil?
            @JobConfigSet = []
            params['JobConfigSet'].each do |i|
              jobconfig_tmp = JobConfig.new
              jobconfig_tmp.deserialize(i)
              @JobConfigSet << jobconfig_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobDetail请求参数结构体
      class DescribeJobDetailRequest < TencentCloud::Common::AbstractModel
        # @param Path: <p>flink rest api 路径</p>
        # @type Path: String
        # @param JobSerialId: <p>作业id</p>
        # @type JobSerialId: String
        # @param Method: <p>请求rest api 方法</p>
        # @type Method: String
        # @param JobInstanceSerialId: <p>作业实例id</p>
        # @type JobInstanceSerialId: String

        attr_accessor :Path, :JobSerialId, :Method, :JobInstanceSerialId

        def initialize(path=nil, jobserialid=nil, method=nil, jobinstanceserialid=nil)
          @Path = path
          @JobSerialId = jobserialid
          @Method = method
          @JobInstanceSerialId = jobinstanceserialid
        end

        def deserialize(params)
          @Path = params['Path']
          @JobSerialId = params['JobSerialId']
          @Method = params['Method']
          @JobInstanceSerialId = params['JobInstanceSerialId']
        end
      end

      # DescribeJobDetail返回参数结构体
      class DescribeJobDetailResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>flink rest api 响应</p>
        # @type Data: String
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

      # DescribeJobEvents请求参数结构体
      class DescribeJobEventsRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业的 ID</p>
        # @type JobId: String
        # @param StartTimestamp: <p>筛选条件：起始 Unix 时间戳（秒）</p>
        # @type StartTimestamp: Integer
        # @param EndTimestamp: <p>筛选条件：结束 Unix 时间戳（秒）</p>
        # @type EndTimestamp: Integer
        # @param Types: <p>事件类型。如果不传则返回所有类型的数据</p>
        # @type Types: Array
        # @param RunningOrderIds: <p>运行实例 ID 数组</p>
        # @type RunningOrderIds: Array
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param Limit: <p>返回条数</p>
        # @type Limit: Integer
        # @param Offset: <p>起始偏移个数</p>
        # @type Offset: Integer

        attr_accessor :JobId, :StartTimestamp, :EndTimestamp, :Types, :RunningOrderIds, :WorkSpaceId, :Limit, :Offset

        def initialize(jobid=nil, starttimestamp=nil, endtimestamp=nil, types=nil, runningorderids=nil, workspaceid=nil, limit=nil, offset=nil)
          @JobId = jobid
          @StartTimestamp = starttimestamp
          @EndTimestamp = endtimestamp
          @Types = types
          @RunningOrderIds = runningorderids
          @WorkSpaceId = workspaceid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @JobId = params['JobId']
          @StartTimestamp = params['StartTimestamp']
          @EndTimestamp = params['EndTimestamp']
          @Types = params['Types']
          @RunningOrderIds = params['RunningOrderIds']
          @WorkSpaceId = params['WorkSpaceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeJobEvents返回参数结构体
      class DescribeJobEventsResponse < TencentCloud::Common::AbstractModel
        # @param Events: <p>该作业指定范围内的事件列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Events: Array
        # @param RunningOrderIds: <p>该作业指定范围内运行实例 ID 数组，仅当入参没有传入 RunningOrderIds 参数时才会返回。倒序输出</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningOrderIds: Array
        # @param TotalCount: <p>事件的总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param Versions: <p>实例对应的版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Versions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Events, :RunningOrderIds, :TotalCount, :Versions, :RequestId

        def initialize(events=nil, runningorderids=nil, totalcount=nil, versions=nil, requestid=nil)
          @Events = events
          @RunningOrderIds = runningorderids
          @TotalCount = totalcount
          @Versions = versions
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Events'].nil?
            @Events = []
            params['Events'].each do |i|
              jobevent_tmp = JobEvent.new
              jobevent_tmp.deserialize(i)
              @Events << jobevent_tmp
            end
          end
          @RunningOrderIds = params['RunningOrderIds']
          @TotalCount = params['TotalCount']
          @Versions = params['Versions']
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobRuntimeInfo请求参数结构体
      class DescribeJobRuntimeInfoRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业ID</p>
        # @type JobId: String
        # @param WorkSpaceId: <p>工作空间ID</p>
        # @type WorkSpaceId: String
        # @param IncludeInfo: <p>作业运行信息 key</p>
        # @type IncludeInfo: Array
        # @param JobInstanceSerialId: <p>实例id</p>
        # @type JobInstanceSerialId: String

        attr_accessor :JobId, :WorkSpaceId, :IncludeInfo, :JobInstanceSerialId

        def initialize(jobid=nil, workspaceid=nil, includeinfo=nil, jobinstanceserialid=nil)
          @JobId = jobid
          @WorkSpaceId = workspaceid
          @IncludeInfo = includeinfo
          @JobInstanceSerialId = jobinstanceserialid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @WorkSpaceId = params['WorkSpaceId']
          @IncludeInfo = params['IncludeInfo']
          @JobInstanceSerialId = params['JobInstanceSerialId']
        end
      end

      # DescribeJobRuntimeInfo返回参数结构体
      class DescribeJobRuntimeInfoResponse < TencentCloud::Common::AbstractModel
        # @param JobRuntimeInfo: <p>作业运行时信息</p>
        # @type JobRuntimeInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobRuntimeInfo, :RequestId

        def initialize(jobruntimeinfo=nil, requestid=nil)
          @JobRuntimeInfo = jobruntimeinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['JobRuntimeInfo'].nil?
            @JobRuntimeInfo = []
            params['JobRuntimeInfo'].each do |i|
              jobruntimeinfo_tmp = JobRuntimeInfo.new
              jobruntimeinfo_tmp.deserialize(i)
              @JobRuntimeInfo << jobruntimeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobSavepoint请求参数结构体
      class DescribeJobSavepointRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业 SerialId</p>
        # @type JobId: String
        # @param Limit: <p>分页参数，单页总数</p>
        # @type Limit: Integer
        # @param Offset: <p>分页参数，偏移量</p>
        # @type Offset: Integer
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param RecordTypes: <p>2 是checkpoint<br>1 是触发savepoint<br>3 停止触发的savepoint</p>
        # @type RecordTypes: Array
        # @param JobInstanceSerialId: <p>实例id</p>
        # @type JobInstanceSerialId: String

        attr_accessor :JobId, :Limit, :Offset, :WorkSpaceId, :RecordTypes, :JobInstanceSerialId

        def initialize(jobid=nil, limit=nil, offset=nil, workspaceid=nil, recordtypes=nil, jobinstanceserialid=nil)
          @JobId = jobid
          @Limit = limit
          @Offset = offset
          @WorkSpaceId = workspaceid
          @RecordTypes = recordtypes
          @JobInstanceSerialId = jobinstanceserialid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @WorkSpaceId = params['WorkSpaceId']
          @RecordTypes = params['RecordTypes']
          @JobInstanceSerialId = params['JobInstanceSerialId']
        end
      end

      # DescribeJobSavepoint返回参数结构体
      class DescribeJobSavepointResponse < TencentCloud::Common::AbstractModel
        # @param TotalNumber: <p>快照列表总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalNumber: Integer
        # @param Savepoint: <p>快照列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Savepoint: Array
        # @param RunningSavepoint: <p>进行中的快照列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningSavepoint: Array
        # @param RunningTotalNumber: <p>进行中的快照列表总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningTotalNumber: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalNumber, :Savepoint, :RunningSavepoint, :RunningTotalNumber, :RequestId

        def initialize(totalnumber=nil, savepoint=nil, runningsavepoint=nil, runningtotalnumber=nil, requestid=nil)
          @TotalNumber = totalnumber
          @Savepoint = savepoint
          @RunningSavepoint = runningsavepoint
          @RunningTotalNumber = runningtotalnumber
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalNumber = params['TotalNumber']
          unless params['Savepoint'].nil?
            @Savepoint = []
            params['Savepoint'].each do |i|
              savepoint_tmp = Savepoint.new
              savepoint_tmp.deserialize(i)
              @Savepoint << savepoint_tmp
            end
          end
          unless params['RunningSavepoint'].nil?
            @RunningSavepoint = []
            params['RunningSavepoint'].each do |i|
              savepoint_tmp = Savepoint.new
              savepoint_tmp.deserialize(i)
              @RunningSavepoint << savepoint_tmp
            end
          end
          @RunningTotalNumber = params['RunningTotalNumber']
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobSubmissionLog请求参数结构体
      class DescribeJobSubmissionLogRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业ID，例如：cql-6v1jkxrn</p>
        # @type JobId: String
        # @param StartTime: <p>起始时间，unix时间戳，毫秒级，例如：1611754219108</p>
        # @type StartTime: Integer
        # @param EndTime: <p>结束时间，unix时间戳，毫秒级，例如：1611754219108</p>
        # @type EndTime: Integer
        # @param RunningOrderId: <p>作业运行的实例ID, 例如：1,2,3。默认为0，表示未选中任何实例，搜索该时间段内最近的一个实例的日志</p>
        # @type RunningOrderId: Integer
        # @param Keyword: <p>日志搜索的关键词，默认为空</p>
        # @type Keyword: String
        # @param Cursor: <p>日志搜索的游标，可透传上次返回的值，默认为空</p>
        # @type Cursor: String
        # @param OrderType: <p>时间戳排序规则，asc - 升序，desc - 降序。默认为升序</p>
        # @type OrderType: String
        # @param Limit: <p>搜索的日志条数上限值，最大为100</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤</p>
        # @type Filters: Array

        attr_accessor :JobId, :StartTime, :EndTime, :RunningOrderId, :Keyword, :Cursor, :OrderType, :Limit, :Offset, :Filters

        def initialize(jobid=nil, starttime=nil, endtime=nil, runningorderid=nil, keyword=nil, cursor=nil, ordertype=nil, limit=nil, offset=nil, filters=nil)
          @JobId = jobid
          @StartTime = starttime
          @EndTime = endtime
          @RunningOrderId = runningorderid
          @Keyword = keyword
          @Cursor = cursor
          @OrderType = ordertype
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @JobId = params['JobId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @RunningOrderId = params['RunningOrderId']
          @Keyword = params['Keyword']
          @Cursor = params['Cursor']
          @OrderType = params['OrderType']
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

      # DescribeJobSubmissionLog返回参数结构体
      class DescribeJobSubmissionLogResponse < TencentCloud::Common::AbstractModel
        # @param Cursor: <p>日志搜索的游标，需要搜索更多时透传这个值</p>
        # @type Cursor: String
        # @param ListOver: <p>是否返回了所有的日志记录</p>
        # @type ListOver: Boolean
        # @param JobRequestId: <p>作业启动的requestId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobRequestId: String
        # @param JobInstanceList: <p>该时间段内符合关键字的所有的作业实例列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobInstanceList: Array
        # @param LogList: <p>废弃，请使用LogContentList</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogList: Array
        # @param LogContentList: <p>日志列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogContentList: Array
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Cursor, :ListOver, :JobRequestId, :JobInstanceList, :LogList, :LogContentList, :Offset, :RequestId

        def initialize(cursor=nil, listover=nil, jobrequestid=nil, jobinstancelist=nil, loglist=nil, logcontentlist=nil, offset=nil, requestid=nil)
          @Cursor = cursor
          @ListOver = listover
          @JobRequestId = jobrequestid
          @JobInstanceList = jobinstancelist
          @LogList = loglist
          @LogContentList = logcontentlist
          @Offset = offset
          @RequestId = requestid
        end

        def deserialize(params)
          @Cursor = params['Cursor']
          @ListOver = params['ListOver']
          @JobRequestId = params['JobRequestId']
          unless params['JobInstanceList'].nil?
            @JobInstanceList = []
            params['JobInstanceList'].each do |i|
              jobinstanceforsubmissionlog_tmp = JobInstanceForSubmissionLog.new
              jobinstanceforsubmissionlog_tmp.deserialize(i)
              @JobInstanceList << jobinstanceforsubmissionlog_tmp
            end
          end
          @LogList = params['LogList']
          unless params['LogContentList'].nil?
            @LogContentList = []
            params['LogContentList'].each do |i|
              logcontent_tmp = LogContent.new
              logcontent_tmp.deserialize(i)
              @LogContentList << logcontent_tmp
            end
          end
          @Offset = params['Offset']
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobs请求参数结构体
      class DescribeJobsRequest < TencentCloud::Common::AbstractModel
        # @param JobIds: <p>按照一个或者多个作业ID查询。作业ID形如：cql-11112222，每次请求的作业上限为100。参数不支持同时指定JobIds和Filters。</p>
        # @type JobIds: Array
        # @param Filters: <p>过滤条件，支持的 Filter.Name 为：作业名 Name、作业状态 Status、所属集群 ClusterId、作业id JobId、集群名称 ClusterName。 每次请求的 Filters 个数的上限为 5，Filter.Values 的个数上限为 5。参数不支持同时指定 JobIds 和 Filters。</p>
        # @type Filters: Array
        # @param Offset: <p>偏移量，默认为0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页大小，默认为20，最大值为100</p>
        # @type Limit: Integer
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param ExtraResult: <p>查询额外的作业信息,例如 JobEventInfo</p>
        # @type ExtraResult: Array
        # @param ConnectorOptions: <p>查询引用connector</p>
        # @type ConnectorOptions: String

        attr_accessor :JobIds, :Filters, :Offset, :Limit, :WorkSpaceId, :ExtraResult, :ConnectorOptions

        def initialize(jobids=nil, filters=nil, offset=nil, limit=nil, workspaceid=nil, extraresult=nil, connectoroptions=nil)
          @JobIds = jobids
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @WorkSpaceId = workspaceid
          @ExtraResult = extraresult
          @ConnectorOptions = connectoroptions
        end

        def deserialize(params)
          @JobIds = params['JobIds']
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
          @WorkSpaceId = params['WorkSpaceId']
          @ExtraResult = params['ExtraResult']
          @ConnectorOptions = params['ConnectorOptions']
        end
      end

      # DescribeJobs返回参数结构体
      class DescribeJobsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>作业总数</p>
        # @type TotalCount: Integer
        # @param JobSet: <p>作业列表</p>
        # @type JobSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :JobSet, :RequestId

        def initialize(totalcount=nil, jobset=nil, requestid=nil)
          @TotalCount = totalcount
          @JobSet = jobset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['JobSet'].nil?
            @JobSet = []
            params['JobSet'].each do |i|
              jobv1_tmp = JobV1.new
              jobv1_tmp.deserialize(i)
              @JobSet << jobv1_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceConfigs请求参数结构体
      class DescribeResourceConfigsRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源ID
        # @type ResourceId: String
        # @param Offset: 偏移量，仅当设置 Limit 时该参数有效
        # @type Offset: Integer
        # @param Limit: 返回值大小，不填则返回全量数据
        # @type Limit: Integer
        # @param ResourceConfigVersions: 资源配置Versions集合
        # @type ResourceConfigVersions: Array
        # @param JobConfigVersion: 作业配置版本
        # @type JobConfigVersion: Integer
        # @param JobId: 作业ID
        # @type JobId: String
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :ResourceId, :Offset, :Limit, :ResourceConfigVersions, :JobConfigVersion, :JobId, :WorkSpaceId

        def initialize(resourceid=nil, offset=nil, limit=nil, resourceconfigversions=nil, jobconfigversion=nil, jobid=nil, workspaceid=nil)
          @ResourceId = resourceid
          @Offset = offset
          @Limit = limit
          @ResourceConfigVersions = resourceconfigversions
          @JobConfigVersion = jobconfigversion
          @JobId = jobid
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @ResourceConfigVersions = params['ResourceConfigVersions']
          @JobConfigVersion = params['JobConfigVersion']
          @JobId = params['JobId']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DescribeResourceConfigs返回参数结构体
      class DescribeResourceConfigsResponse < TencentCloud::Common::AbstractModel
        # @param ResourceConfigSet: 资源配置描述数组
        # @type ResourceConfigSet: Array
        # @param TotalCount: 资源配置数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceConfigSet, :TotalCount, :RequestId

        def initialize(resourceconfigset=nil, totalcount=nil, requestid=nil)
          @ResourceConfigSet = resourceconfigset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResourceConfigSet'].nil?
            @ResourceConfigSet = []
            params['ResourceConfigSet'].each do |i|
              resourceconfigitem_tmp = ResourceConfigItem.new
              resourceconfigitem_tmp.deserialize(i)
              @ResourceConfigSet << resourceconfigitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceRelatedJobs请求参数结构体
      class DescribeResourceRelatedJobsRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源ID
        # @type ResourceId: String
        # @param DESCByJobConfigCreateTime: 默认0;   1： 按照作业版本创建时间降序
        # @type DESCByJobConfigCreateTime: Integer
        # @param Offset: 偏移量，默认为0
        # @type Offset: Integer
        # @param Limit: 分页大小，默认为20，最大值为100
        # @type Limit: Integer
        # @param ResourceConfigVersion: 资源版本号
        # @type ResourceConfigVersion: Integer
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :ResourceId, :DESCByJobConfigCreateTime, :Offset, :Limit, :ResourceConfigVersion, :WorkSpaceId

        def initialize(resourceid=nil, descbyjobconfigcreatetime=nil, offset=nil, limit=nil, resourceconfigversion=nil, workspaceid=nil)
          @ResourceId = resourceid
          @DESCByJobConfigCreateTime = descbyjobconfigcreatetime
          @Offset = offset
          @Limit = limit
          @ResourceConfigVersion = resourceconfigversion
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @DESCByJobConfigCreateTime = params['DESCByJobConfigCreateTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @ResourceConfigVersion = params['ResourceConfigVersion']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DescribeResourceRelatedJobs返回参数结构体
      class DescribeResourceRelatedJobsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param RefJobInfos: 关联作业信息
        # @type RefJobInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RefJobInfos, :RequestId

        def initialize(totalcount=nil, refjobinfos=nil, requestid=nil)
          @TotalCount = totalcount
          @RefJobInfos = refjobinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['RefJobInfos'].nil?
            @RefJobInfos = []
            params['RefJobInfos'].each do |i|
              resourcerefjobinfo_tmp = ResourceRefJobInfo.new
              resourcerefjobinfo_tmp.deserialize(i)
              @RefJobInfos << resourcerefjobinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResources请求参数结构体
      class DescribeResourcesRequest < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 需要查询的资源ID数组，数量不超过100个。如果填写了该参数则忽略Filters参数。
        # @type ResourceIds: Array
        # @param Offset: 偏移量，仅当设置 Limit 参数时有效
        # @type Offset: Integer
        # @param Limit: 条数限制。如果不填，默认返回 20 条
        # @type Limit: Integer
        # @param Filters: <li><strong>ResourceName</strong></li>
        # <p style="padding-left: 30px;">按照资源名字过滤，支持模糊过滤。传入的过滤名字不超过5个</p><p style="padding-left: 30px;">类型: String</p><p style="padding-left: 30px;">必选: 否</p>
        # @type Filters: Array
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String
        # @param SystemResource: 资源类型，0=用户，1系统connector，2=用户自定义connector
        # @type SystemResource: Integer

        attr_accessor :ResourceIds, :Offset, :Limit, :Filters, :WorkSpaceId, :SystemResource

        def initialize(resourceids=nil, offset=nil, limit=nil, filters=nil, workspaceid=nil, systemresource=nil)
          @ResourceIds = resourceids
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @WorkSpaceId = workspaceid
          @SystemResource = systemresource
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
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
          @WorkSpaceId = params['WorkSpaceId']
          @SystemResource = params['SystemResource']
        end
      end

      # DescribeResources返回参数结构体
      class DescribeResourcesResponse < TencentCloud::Common::AbstractModel
        # @param ResourceSet: 资源详细信息集合
        # @type ResourceSet: Array
        # @param TotalCount: 总数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceSet, :TotalCount, :RequestId

        def initialize(resourceset=nil, totalcount=nil, requestid=nil)
          @ResourceSet = resourceset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResourceSet'].nil?
            @ResourceSet = []
            params['ResourceSet'].each do |i|
              resourceitem_tmp = ResourceItem.new
              resourceitem_tmp.deserialize(i)
              @ResourceSet << resourceitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSystemResources请求参数结构体
      class DescribeSystemResourcesRequest < TencentCloud::Common::AbstractModel
        # @param ResourceIds: 需要查询的资源ID数组
        # @type ResourceIds: Array
        # @param Offset: 偏移量，仅当设置 Limit 参数时有效
        # @type Offset: Integer
        # @param Limit: 条数限制，默认返回 20 条
        # @type Limit: Integer
        # @param Filters: 查询资源配置列表， 如果不填写，返回该 ResourceIds.N 下所有作业配置列表
        # @type Filters: Array
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param FlinkVersion: 查询对应Flink版本的内置connector
        # @type FlinkVersion: String
        # @param WorkSpaceId: 空间
        # @type WorkSpaceId: String

        attr_accessor :ResourceIds, :Offset, :Limit, :Filters, :ClusterId, :FlinkVersion, :WorkSpaceId

        def initialize(resourceids=nil, offset=nil, limit=nil, filters=nil, clusterid=nil, flinkversion=nil, workspaceid=nil)
          @ResourceIds = resourceids
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @ClusterId = clusterid
          @FlinkVersion = flinkversion
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @ResourceIds = params['ResourceIds']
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
          @ClusterId = params['ClusterId']
          @FlinkVersion = params['FlinkVersion']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DescribeSystemResources返回参数结构体
      class DescribeSystemResourcesResponse < TencentCloud::Common::AbstractModel
        # @param ResourceSet: 资源详细信息集合
        # @type ResourceSet: Array
        # @param TotalCount: 总数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceSet, :TotalCount, :RequestId

        def initialize(resourceset=nil, totalcount=nil, requestid=nil)
          @ResourceSet = resourceset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResourceSet'].nil?
            @ResourceSet = []
            params['ResourceSet'].each do |i|
              systemresourceitem_tmp = SystemResourceItem.new
              systemresourceitem_tmp.deserialize(i)
              @ResourceSet << systemresourceitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTreeJobs请求参数结构体
      class DescribeTreeJobsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <p>筛选条件字段，使用了筛选字段后不支持分页，最多返回2000条记录</p>
        # @type Filters: Array
        # @param WorkSpaceId: <p>工作空间 Serialid</p>
        # @type WorkSpaceId: String
        # @param FlatMode: <p>返回形式</p><p>枚举值：</p><ul><li>0： 树形结构</li><li>1： 平铺结构</li></ul>
        # @type FlatMode: Integer

        attr_accessor :Filters, :WorkSpaceId, :FlatMode

        def initialize(filters=nil, workspaceid=nil, flatmode=nil)
          @Filters = filters
          @WorkSpaceId = workspaceid
          @FlatMode = flatmode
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
          @WorkSpaceId = params['WorkSpaceId']
          @FlatMode = params['FlatMode']
        end
      end

      # DescribeTreeJobs返回参数结构体
      class DescribeTreeJobsResponse < TencentCloud::Common::AbstractModel
        # @param ParentId: <p>父节点ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParentId: String
        # @param Id: <p>当前文件夹ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: <p>当前文件夹名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param JobSet: <p>当前文件夹下的作业列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobSet: Array
        # @param Children: <p>迭代子目录</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Children: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ParentId, :Id, :Name, :JobSet, :Children, :RequestId

        def initialize(parentid=nil, id=nil, name=nil, jobset=nil, children=nil, requestid=nil)
          @ParentId = parentid
          @Id = id
          @Name = name
          @JobSet = jobset
          @Children = children
          @RequestId = requestid
        end

        def deserialize(params)
          @ParentId = params['ParentId']
          @Id = params['Id']
          @Name = params['Name']
          unless params['JobSet'].nil?
            @JobSet = []
            params['JobSet'].each do |i|
              treejobsets_tmp = TreeJobSets.new
              treejobsets_tmp.deserialize(i)
              @JobSet << treejobsets_tmp
            end
          end
          unless params['Children'].nil?
            @Children = []
            params['Children'].each do |i|
              describetreejobsrsp_tmp = DescribeTreeJobsRsp.new
              describetreejobsrsp_tmp.deserialize(i)
              @Children << describetreejobsrsp_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 自定义树结构遍历子节点
      class DescribeTreeJobsRsp < TencentCloud::Common::AbstractModel
        # @param ParentId: 父节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParentId: String
        # @param Id: 当前文件夹ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: 当前文件夹名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param JobSet: 当前文件夹下的作业集合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobSet: Array
        # @param Children: 迭代子目录
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Children: Array
        # @param RequestId: 请求ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestId: String
        # @param PageAttach: attach-000
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageAttach: String
        # @param HasMore: bool
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HasMore: Boolean

        attr_accessor :ParentId, :Id, :Name, :JobSet, :Children, :RequestId, :PageAttach, :HasMore

        def initialize(parentid=nil, id=nil, name=nil, jobset=nil, children=nil, requestid=nil, pageattach=nil, hasmore=nil)
          @ParentId = parentid
          @Id = id
          @Name = name
          @JobSet = jobset
          @Children = children
          @RequestId = requestid
          @PageAttach = pageattach
          @HasMore = hasmore
        end

        def deserialize(params)
          @ParentId = params['ParentId']
          @Id = params['Id']
          @Name = params['Name']
          unless params['JobSet'].nil?
            @JobSet = []
            params['JobSet'].each do |i|
              treejobsets_tmp = TreeJobSets.new
              treejobsets_tmp.deserialize(i)
              @JobSet << treejobsets_tmp
            end
          end
          unless params['Children'].nil?
            @Children = []
            params['Children'].each do |i|
              describetreejobsrsp_tmp = DescribeTreeJobsRsp.new
              describetreejobsrsp_tmp.deserialize(i)
              @Children << describetreejobsrsp_tmp
            end
          end
          @RequestId = params['RequestId']
          @PageAttach = params['PageAttach']
          @HasMore = params['HasMore']
        end
      end

      # DescribeTreeResources请求参数结构体
      class DescribeTreeResourcesRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 筛选条件字段
        # @type Filters: Array
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String
        # @param Offset: 分页游标
        # @type Offset: Integer
        # @param Limit: 单页显示数
        # @type Limit: Integer

        attr_accessor :Filters, :WorkSpaceId, :Offset, :Limit

        def initialize(filters=nil, workspaceid=nil, offset=nil, limit=nil)
          @Filters = filters
          @WorkSpaceId = workspaceid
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
          @WorkSpaceId = params['WorkSpaceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeTreeResources返回参数结构体
      class DescribeTreeResourcesResponse < TencentCloud::Common::AbstractModel
        # @param ParentId: 父节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParentId: String
        # @param Id: 文件夹ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: 文件夹名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Items: 文件列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param Children: 子目录列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Children: Array
        # @param TotalCount: 资源总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ParentId, :Id, :Name, :Items, :Children, :TotalCount, :RequestId

        def initialize(parentid=nil, id=nil, name=nil, items=nil, children=nil, totalcount=nil, requestid=nil)
          @ParentId = parentid
          @Id = id
          @Name = name
          @Items = items
          @Children = children
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @ParentId = params['ParentId']
          @Id = params['Id']
          @Name = params['Name']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              treeresourceitem_tmp = TreeResourceItem.new
              treeresourceitem_tmp.deserialize(i)
              @Items << treeresourceitem_tmp
            end
          end
          unless params['Children'].nil?
            @Children = []
            params['Children'].each do |i|
              describetreeresourcesrsp_tmp = DescribeTreeResourcesRsp.new
              describetreeresourcesrsp_tmp.deserialize(i)
              @Children << describetreeresourcesrsp_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 树状结构资源列表对象
      class DescribeTreeResourcesRsp < TencentCloud::Common::AbstractModel
        # @param ParentId: 父节点ID
        # @type ParentId: String
        # @param Id: 文件夹ID
        # @type Id: String
        # @param Name: 文件夹名称
        # @type Name: String
        # @param Items: 文件夹下资源数字
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param Children: 子节点
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Children: Array
        # @param TotalCount: 资源总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer

        attr_accessor :ParentId, :Id, :Name, :Items, :Children, :TotalCount

        def initialize(parentid=nil, id=nil, name=nil, items=nil, children=nil, totalcount=nil)
          @ParentId = parentid
          @Id = id
          @Name = name
          @Items = items
          @Children = children
          @TotalCount = totalcount
        end

        def deserialize(params)
          @ParentId = params['ParentId']
          @Id = params['Id']
          @Name = params['Name']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              treeresourceitem_tmp = TreeResourceItem.new
              treeresourceitem_tmp.deserialize(i)
              @Items << treeresourceitem_tmp
            end
          end
          unless params['Children'].nil?
            @Children = []
            params['Children'].each do |i|
              describetreeresourcesrsp_tmp = DescribeTreeResourcesRsp.new
              describetreeresourcesrsp_tmp.deserialize(i)
              @Children << describetreeresourcesrsp_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # DescribeVariables请求参数结构体
      class DescribeVariablesRequest < TencentCloud::Common::AbstractModel
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :WorkSpaceId

        def initialize(workspaceid=nil)
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # DescribeVariables返回参数结构体
      class DescribeVariablesResponse < TencentCloud::Common::AbstractModel
        # @param VariableSet: ["x","y"]
        # @type VariableSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VariableSet, :RequestId

        def initialize(variableset=nil, requestid=nil)
          @VariableSet = variableset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VariableSet'].nil?
            @VariableSet = []
            params['VariableSet'].each do |i|
              variableitem_tmp = VariableItem.new
              variableitem_tmp.deserialize(i)
              @VariableSet << variableitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWorkSpaceUsers请求参数结构体
      class DescribeWorkSpaceUsersRequest < TencentCloud::Common::AbstractModel
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String
        # @param AuthSubAccountUin: 子用户
        # @type AuthSubAccountUin: String

        attr_accessor :WorkSpaceId, :AuthSubAccountUin

        def initialize(workspaceid=nil, authsubaccountuin=nil)
          @WorkSpaceId = workspaceid
          @AuthSubAccountUin = authsubaccountuin
        end

        def deserialize(params)
          @WorkSpaceId = params['WorkSpaceId']
          @AuthSubAccountUin = params['AuthSubAccountUin']
        end
      end

      # DescribeWorkSpaceUsers返回参数结构体
      class DescribeWorkSpaceUsersResponse < TencentCloud::Common::AbstractModel
        # @param RoleAuths: 空间用户列表
        # @type RoleAuths: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RoleAuths, :RequestId

        def initialize(roleauths=nil, requestid=nil)
          @RoleAuths = roleauths
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RoleAuths'].nil?
            @RoleAuths = []
            params['RoleAuths'].each do |i|
              roleauth_tmp = RoleAuth.new
              roleauth_tmp.deserialize(i)
              @RoleAuths << roleauth_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWorkSpaces请求参数结构体
      class DescribeWorkSpacesRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量，默认 0
        # @type Offset: Integer
        # @param OrderType: 1 按照创建时间降序排序(默认) 2.按照创建时间升序排序，3. 按照状态降序排序 4. 按照状态升序排序 默认为0
        # @type OrderType: Integer
        # @param Limit: 请求的集群数量，默认 20
        # @type Limit: Integer
        # @param Filters: 过滤规则
        # @type Filters: Array

        attr_accessor :Offset, :OrderType, :Limit, :Filters

        def initialize(offset=nil, ordertype=nil, limit=nil, filters=nil)
          @Offset = offset
          @OrderType = ordertype
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @Offset = params['Offset']
          @OrderType = params['OrderType']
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

      # DescribeWorkSpaces返回参数结构体
      class DescribeWorkSpacesResponse < TencentCloud::Common::AbstractModel
        # @param WorkSpaceSetItem: 空间详情列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkSpaceSetItem: Array
        # @param TotalCount: 空间总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WorkSpaceSetItem, :TotalCount, :RequestId

        def initialize(workspacesetitem=nil, totalcount=nil, requestid=nil)
          @WorkSpaceSetItem = workspacesetitem
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['WorkSpaceSetItem'].nil?
            @WorkSpaceSetItem = []
            params['WorkSpaceSetItem'].each do |i|
              workspacesetitem_tmp = WorkSpaceSetItem.new
              workspacesetitem_tmp.deserialize(i)
              @WorkSpaceSetItem << workspacesetitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 作业配置 -- 专家模式的详细配置
      class ExpertModeConfiguration < TencentCloud::Common::AbstractModel
        # @param JobGraph: Job graph
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobGraph: :class:`Tencentcloud::Oceanus.v20190422.models.JobGraph`
        # @param NodeConfig: Node configuration
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeConfig: Array
        # @param SlotSharingGroups: Slot sharing groups
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SlotSharingGroups: Array

        attr_accessor :JobGraph, :NodeConfig, :SlotSharingGroups

        def initialize(jobgraph=nil, nodeconfig=nil, slotsharinggroups=nil)
          @JobGraph = jobgraph
          @NodeConfig = nodeconfig
          @SlotSharingGroups = slotsharinggroups
        end

        def deserialize(params)
          unless params['JobGraph'].nil?
            @JobGraph = JobGraph.new
            @JobGraph.deserialize(params['JobGraph'])
          end
          unless params['NodeConfig'].nil?
            @NodeConfig = []
            params['NodeConfig'].each do |i|
              nodeconfig_tmp = NodeConfig.new
              nodeconfig_tmp.deserialize(i)
              @NodeConfig << nodeconfig_tmp
            end
          end
          unless params['SlotSharingGroups'].nil?
            @SlotSharingGroups = []
            params['SlotSharingGroups'].each do |i|
              slotsharinggroup_tmp = SlotSharingGroup.new
              slotsharinggroup_tmp.deserialize(i)
              @SlotSharingGroups << slotsharinggroup_tmp
            end
          end
        end
      end

      # FetchSqlGatewayStatementResult请求参数结构体
      class FetchSqlGatewayStatementResultRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param SessionId: <p>Sql Gateway会话ID</p>
        # @type SessionId: String
        # @param OperationHandleId: <p>sql的查询id</p>
        # @type OperationHandleId: String
        # @param ResultUri: <p>下一条结果的获取url，首次获取执行结果时可以为空，当获取下一批查询结果时需要传递</p>
        # @type ResultUri: String
        # @param FlinkVersion: <p>flink version</p>
        # @type FlinkVersion: String

        attr_accessor :ClusterId, :SessionId, :OperationHandleId, :ResultUri, :FlinkVersion

        def initialize(clusterid=nil, sessionid=nil, operationhandleid=nil, resulturi=nil, flinkversion=nil)
          @ClusterId = clusterid
          @SessionId = sessionid
          @OperationHandleId = operationhandleid
          @ResultUri = resulturi
          @FlinkVersion = flinkversion
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @SessionId = params['SessionId']
          @OperationHandleId = params['OperationHandleId']
          @ResultUri = params['ResultUri']
          @FlinkVersion = params['FlinkVersion']
        end
      end

      # FetchSqlGatewayStatementResult返回参数结构体
      class FetchSqlGatewayStatementResultResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMessage: <p>错误信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMessage: Array
        # @param ResultType: <p>返回类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultType: String
        # @param IsQueryResult: <p>是否DQL结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsQueryResult: Boolean
        # @param ResultKind: <p>结果类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultKind: String
        # @param Results: <p>结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Results: :class:`Tencentcloud::Oceanus.v20190422.models.StatementResult`
        # @param NextResultUri: <p>下一次请求的uri</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextResultUri: String
        # @param JobID: <p>jobId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobID: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMessage, :ResultType, :IsQueryResult, :ResultKind, :Results, :NextResultUri, :JobID, :RequestId

        def initialize(errormessage=nil, resulttype=nil, isqueryresult=nil, resultkind=nil, results=nil, nextresulturi=nil, jobid=nil, requestid=nil)
          @ErrorMessage = errormessage
          @ResultType = resulttype
          @IsQueryResult = isqueryresult
          @ResultKind = resultkind
          @Results = results
          @NextResultUri = nextresulturi
          @JobID = jobid
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMessage = params['ErrorMessage']
          @ResultType = params['ResultType']
          @IsQueryResult = params['IsQueryResult']
          @ResultKind = params['ResultKind']
          unless params['Results'].nil?
            @Results = StatementResult.new
            @Results.deserialize(params['Results'])
          end
          @NextResultUri = params['NextResultUri']
          @JobID = params['JobID']
          @RequestId = params['RequestId']
        end
      end

      # 查询作业列表时的过滤器
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 要过滤的字段
        # @type Name: String
        # @param Values: 字段的过滤值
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

      # flink jdk版本
      class FlinkJdkVersion < TencentCloud::Common::AbstractModel
        # @param FlinkVersion: flink版本
        # @type FlinkVersion: String
        # @param JdkVersions: jdk版本
        # @type JdkVersions: Array

        attr_accessor :FlinkVersion, :JdkVersions

        def initialize(flinkversion=nil, jdkversions=nil)
          @FlinkVersion = flinkversion
          @JdkVersions = jdkversions
        end

        def deserialize(params)
          @FlinkVersion = params['FlinkVersion']
          @JdkVersions = params['JdkVersions']
        end
      end

      # Gateway引用资源信息
      class GatewayRefItem < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 空间唯一标识
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param ResourceId: 资源唯一标识
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceId: String
        # @param Version: 版本号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: Integer
        # @param Type: 引用类型，0:用户资源
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer

        attr_accessor :WorkspaceId, :ResourceId, :Version, :Type

        def initialize(workspaceid=nil, resourceid=nil, version=nil, type=nil)
          @WorkspaceId = workspaceid
          @ResourceId = resourceid
          @Version = version
          @Type = type
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ResourceId = params['ResourceId']
          @Version = params['Version']
          @Type = params['Type']
        end
      end

      # GetMetaTable请求参数结构体
      class GetMetaTableRequest < TencentCloud::Common::AbstractModel
        # @param Catalog: 目录名
        # @type Catalog: String
        # @param Database: 库名
        # @type Database: String
        # @param Table: 表名
        # @type Table: String
        # @param WorkSpaceId: 空间唯一标识
        # @type WorkSpaceId: String

        attr_accessor :Catalog, :Database, :Table, :WorkSpaceId

        def initialize(catalog=nil, database=nil, table=nil, workspaceid=nil)
          @Catalog = catalog
          @Database = database
          @Table = table
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @Catalog = params['Catalog']
          @Database = params['Database']
          @Table = params['Table']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # GetMetaTable返回参数结构体
      class GetMetaTableResponse < TencentCloud::Common::AbstractModel
        # @param SerialId: 元数据表唯一标识
        # @type SerialId: String
        # @param Catalog: 目录名
        # @type Catalog: String
        # @param Database: 库名
        # @type Database: String
        # @param Table: 表名
        # @type Table: String
        # @param DDL: 建表语句,使用 Base64 编码。
        # 例如
        # Q1JFQVRFIFRBQkxFIGRhdGFnZW5fc291cmNlX3RhYmxlICggCiAgICBpZCBJTlQsIAogICAgbmFtZSBTVFJJTkcgCikgV0lUSCAoCidjb25uZWN0b3InPSdkYXRhZ2VuJywKJ3Jvd3MtcGVyLXNlY29uZCcgPSAnMScKKTs=
        # @type DDL: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SerialId, :Catalog, :Database, :Table, :DDL, :CreateTime, :RequestId

        def initialize(serialid=nil, catalog=nil, database=nil, table=nil, ddl=nil, createtime=nil, requestid=nil)
          @SerialId = serialid
          @Catalog = catalog
          @Database = database
          @Table = table
          @DDL = ddl
          @CreateTime = createtime
          @RequestId = requestid
        end

        def deserialize(params)
          @SerialId = params['SerialId']
          @Catalog = params['Catalog']
          @Database = params['Database']
          @Table = params['Table']
          @DDL = params['DDL']
          @CreateTime = params['CreateTime']
          @RequestId = params['RequestId']
        end
      end

      # hadoopYarn资源信息
      class HadoopYarnItem < TencentCloud::Common::AbstractModel
        # @param ClusterGroupSerialId: <p>ClusterGroupSerialId</p>
        # @type ClusterGroupSerialId: String
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>1： 停止</li><li>2： 开启中</li><li>3： 启动</li><li>4： 开启失败</li><li>5： 停止中</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param Cpu: <p>cpu</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cpu: Float
        # @param Mem: <p>mem</p>
        # @type Mem: Float
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Config: <p>配置文件内容</p>
        # @type Config: String
        # @param CreatorUin: <p>CreatorUin</p>
        # @type CreatorUin: String

        attr_accessor :ClusterGroupSerialId, :Status, :Cpu, :Mem, :CreateTime, :UpdateTime, :Config, :CreatorUin

        def initialize(clustergroupserialid=nil, status=nil, cpu=nil, mem=nil, createtime=nil, updatetime=nil, config=nil, creatoruin=nil)
          @ClusterGroupSerialId = clustergroupserialid
          @Status = status
          @Cpu = cpu
          @Mem = mem
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Config = config
          @CreatorUin = creatoruin
        end

        def deserialize(params)
          @ClusterGroupSerialId = params['ClusterGroupSerialId']
          @Status = params['Status']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Config = params['Config']
          @CreatorUin = params['CreatorUin']
        end
      end

      # HiveMetastoreInfo
      class HiveMetastoreInfo < TencentCloud::Common::AbstractModel
        # @param HiveMetastoreSerialId: <p>hms serialId</p>
        # @type HiveMetastoreSerialId: String
        # @param ClusterGroupSerialId: <p>集群SerialId</p>
        # @type ClusterGroupSerialId: String
        # @param Status: <p>状态枚举</p><p>枚举值：</p><ul><li>3： 运行中</li><li>1： 初始化中</li><li>2： 部署中</li><li>-2： 已删除</li></ul>
        # @type Status: Integer
        # @param Cpu: <p>使用核数</p><p>单位：cu</p>
        # @type Cpu: Integer
        # @param MemGB: <p>使用内存资源</p><p>单位：GB</p>
        # @type MemGB: Integer
        # @param Replica: <p>副本数</p>
        # @type Replica: Integer
        # @param HiveUri: <p>hms 访问uri</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HiveUri: String
        # @param HiveNamespace: <p>命名空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HiveNamespace: String
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param HiveMetastoreWarehouseDir: <p>Warehouse地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HiveMetastoreWarehouseDir: String
        # @param Config: <p>高级参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Config: Array

        attr_accessor :HiveMetastoreSerialId, :ClusterGroupSerialId, :Status, :Cpu, :MemGB, :Replica, :HiveUri, :HiveNamespace, :CreateTime, :UpdateTime, :HiveMetastoreWarehouseDir, :Config

        def initialize(hivemetastoreserialid=nil, clustergroupserialid=nil, status=nil, cpu=nil, memgb=nil, replica=nil, hiveuri=nil, hivenamespace=nil, createtime=nil, updatetime=nil, hivemetastorewarehousedir=nil, config=nil)
          @HiveMetastoreSerialId = hivemetastoreserialid
          @ClusterGroupSerialId = clustergroupserialid
          @Status = status
          @Cpu = cpu
          @MemGB = memgb
          @Replica = replica
          @HiveUri = hiveuri
          @HiveNamespace = hivenamespace
          @CreateTime = createtime
          @UpdateTime = updatetime
          @HiveMetastoreWarehouseDir = hivemetastorewarehousedir
          @Config = config
        end

        def deserialize(params)
          @HiveMetastoreSerialId = params['HiveMetastoreSerialId']
          @ClusterGroupSerialId = params['ClusterGroupSerialId']
          @Status = params['Status']
          @Cpu = params['Cpu']
          @MemGB = params['MemGB']
          @Replica = params['Replica']
          @HiveUri = params['HiveUri']
          @HiveNamespace = params['HiveNamespace']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @HiveMetastoreWarehouseDir = params['HiveMetastoreWarehouseDir']
          unless params['Config'].nil?
            @Config = []
            params['Config'].each do |i|
              property_tmp = Property.new
              property_tmp.deserialize(i)
              @Config << property_tmp
            end
          end
        end
      end

      # 作业配置详情
      class JobConfig < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业Id</p>
        # @type JobId: String
        # @param EntrypointClass: <p>主类</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EntrypointClass: String
        # @param ProgramArgs: <p>主类入参</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProgramArgs: String
        # @param Remark: <p>备注</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param CreateTime: <p>作业配置创建时间</p>
        # @type CreateTime: String
        # @param Version: <p>作业配置的版本号</p>
        # @type Version: Integer
        # @param DefaultParallelism: <p>作业默认并行度</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultParallelism: Integer
        # @param Properties: <p>系统参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Properties: Array
        # @param ResourceRefDetails: <p>引用资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceRefDetails: Array
        # @param CreatorUin: <p>创建者uin</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorUin: String
        # @param UpdateTime: <p>作业配置上次启动时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param COSBucket: <p>作业绑定的存储桶</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type COSBucket: String
        # @param LogCollect: <p>是否启用日志收集，0-未启用，1-采集到cls，4-采集到cos，5-采集到es</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogCollect: Integer
        # @param MaxParallelism: <p>作业的最大并行度</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxParallelism: Integer
        # @param JobManagerSpec: <p>JobManager规格</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobManagerSpec: Float
        # @param TaskManagerSpec: <p>TaskManager规格</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskManagerSpec: Float
        # @param ClsLogsetId: <p>CLS日志集ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClsLogsetId: String
        # @param ClsTopicId: <p>CLS日志主题ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClsTopicId: String
        # @param PythonVersion: <p>pyflink作业运行的python版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PythonVersion: String
        # @param AutoRecover: <p>Oceanus 平台恢复作业开关 1:开启 -1: 关闭</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoRecover: Integer
        # @param LogLevel: <p>日志级别</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogLevel: String
        # @param ClazzLevels: <p>类日志级别</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClazzLevels: Array
        # @param ExpertModeOn: <p>是否开启专家模式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpertModeOn: Boolean
        # @param ExpertModeConfiguration: <p>专家模式的配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpertModeConfiguration: :class:`Tencentcloud::Oceanus.v20190422.models.ExpertModeConfiguration`
        # @param TraceModeOn: <p>trace链路</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TraceModeOn: Boolean
        # @param TraceModeConfiguration: <p>trace链路配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TraceModeConfiguration: :class:`Tencentcloud::Oceanus.v20190422.models.TraceModeConfiguration`
        # @param CheckpointRetainedNum: <p>checkpoint保留个数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckpointRetainedNum: Integer
        # @param JobGraph: <p>算子拓扑图</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobGraph: :class:`Tencentcloud::Oceanus.v20190422.models.JobGraph`
        # @param EsServerlessIndex: <p>es索引</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsServerlessIndex: String
        # @param EsServerlessSpace: <p>es空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsServerlessSpace: String
        # @param IndexName: <p>es索引中文</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexName: String
        # @param WorkspaceName: <p>es空间中文</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceName: String
        # @param FlinkVersion: <p>flink 版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlinkVersion: String
        # @param JdkVersion: <p>jdk版本</p>
        # @type JdkVersion: String
        # @param JobManagerCpu: <p>jm使用cpu数目</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobManagerCpu: Float
        # @param JobManagerMem: <p>jm使用内存数目</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobManagerMem: Float
        # @param TaskManagerCpu: <p>tm使用cpu数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskManagerCpu: Float
        # @param TaskManagerMem: <p>tm使用mem数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskManagerMem: Float
        # @param JobConfigItem: <p>运行中配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobConfigItem: :class:`Tencentcloud::Oceanus.v20190422.models.JobConfig`
        # @param CheckpointTimeoutSecond: <p>checkpoint 超时时间</p><p>单位：秒</p>
        # @type CheckpointTimeoutSecond: Integer
        # @param CheckpointIntervalSecond: <p>checkpoint 间隔时间</p><p>单位：秒</p>
        # @type CheckpointIntervalSecond: Integer
        # @param VariableReplaceMode: <p>变量替换模式</p><p>枚举值：</p><ul><li>0： 表变量替换</li><li>1： 全局SQL变量替换</li></ul><p>默认值：0</p>
        # @type VariableReplaceMode: Integer
        # @param StateCOSBucket: <p>快照桶</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StateCOSBucket: String
        # @param LogCOSBucket: <p>日志桶</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogCOSBucket: String
        # @param IsLocked: <p>是否支持滚动删除，0，手动删除，1，自动滚动删除</p>
        # @type IsLocked: Integer

        attr_accessor :JobId, :EntrypointClass, :ProgramArgs, :Remark, :CreateTime, :Version, :DefaultParallelism, :Properties, :ResourceRefDetails, :CreatorUin, :UpdateTime, :COSBucket, :LogCollect, :MaxParallelism, :JobManagerSpec, :TaskManagerSpec, :ClsLogsetId, :ClsTopicId, :PythonVersion, :AutoRecover, :LogLevel, :ClazzLevels, :ExpertModeOn, :ExpertModeConfiguration, :TraceModeOn, :TraceModeConfiguration, :CheckpointRetainedNum, :JobGraph, :EsServerlessIndex, :EsServerlessSpace, :IndexName, :WorkspaceName, :FlinkVersion, :JdkVersion, :JobManagerCpu, :JobManagerMem, :TaskManagerCpu, :TaskManagerMem, :JobConfigItem, :CheckpointTimeoutSecond, :CheckpointIntervalSecond, :VariableReplaceMode, :StateCOSBucket, :LogCOSBucket, :IsLocked

        def initialize(jobid=nil, entrypointclass=nil, programargs=nil, remark=nil, createtime=nil, version=nil, defaultparallelism=nil, properties=nil, resourcerefdetails=nil, creatoruin=nil, updatetime=nil, cosbucket=nil, logcollect=nil, maxparallelism=nil, jobmanagerspec=nil, taskmanagerspec=nil, clslogsetid=nil, clstopicid=nil, pythonversion=nil, autorecover=nil, loglevel=nil, clazzlevels=nil, expertmodeon=nil, expertmodeconfiguration=nil, tracemodeon=nil, tracemodeconfiguration=nil, checkpointretainednum=nil, jobgraph=nil, esserverlessindex=nil, esserverlessspace=nil, indexname=nil, workspacename=nil, flinkversion=nil, jdkversion=nil, jobmanagercpu=nil, jobmanagermem=nil, taskmanagercpu=nil, taskmanagermem=nil, jobconfigitem=nil, checkpointtimeoutsecond=nil, checkpointintervalsecond=nil, variablereplacemode=nil, statecosbucket=nil, logcosbucket=nil, islocked=nil)
          @JobId = jobid
          @EntrypointClass = entrypointclass
          @ProgramArgs = programargs
          @Remark = remark
          @CreateTime = createtime
          @Version = version
          @DefaultParallelism = defaultparallelism
          @Properties = properties
          @ResourceRefDetails = resourcerefdetails
          @CreatorUin = creatoruin
          @UpdateTime = updatetime
          @COSBucket = cosbucket
          @LogCollect = logcollect
          @MaxParallelism = maxparallelism
          @JobManagerSpec = jobmanagerspec
          @TaskManagerSpec = taskmanagerspec
          @ClsLogsetId = clslogsetid
          @ClsTopicId = clstopicid
          @PythonVersion = pythonversion
          @AutoRecover = autorecover
          @LogLevel = loglevel
          @ClazzLevels = clazzlevels
          @ExpertModeOn = expertmodeon
          @ExpertModeConfiguration = expertmodeconfiguration
          @TraceModeOn = tracemodeon
          @TraceModeConfiguration = tracemodeconfiguration
          @CheckpointRetainedNum = checkpointretainednum
          @JobGraph = jobgraph
          @EsServerlessIndex = esserverlessindex
          @EsServerlessSpace = esserverlessspace
          @IndexName = indexname
          @WorkspaceName = workspacename
          @FlinkVersion = flinkversion
          @JdkVersion = jdkversion
          @JobManagerCpu = jobmanagercpu
          @JobManagerMem = jobmanagermem
          @TaskManagerCpu = taskmanagercpu
          @TaskManagerMem = taskmanagermem
          @JobConfigItem = jobconfigitem
          @CheckpointTimeoutSecond = checkpointtimeoutsecond
          @CheckpointIntervalSecond = checkpointintervalsecond
          @VariableReplaceMode = variablereplacemode
          @StateCOSBucket = statecosbucket
          @LogCOSBucket = logcosbucket
          @IsLocked = islocked
        end

        def deserialize(params)
          @JobId = params['JobId']
          @EntrypointClass = params['EntrypointClass']
          @ProgramArgs = params['ProgramArgs']
          @Remark = params['Remark']
          @CreateTime = params['CreateTime']
          @Version = params['Version']
          @DefaultParallelism = params['DefaultParallelism']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              property_tmp = Property.new
              property_tmp.deserialize(i)
              @Properties << property_tmp
            end
          end
          unless params['ResourceRefDetails'].nil?
            @ResourceRefDetails = []
            params['ResourceRefDetails'].each do |i|
              resourcerefdetail_tmp = ResourceRefDetail.new
              resourcerefdetail_tmp.deserialize(i)
              @ResourceRefDetails << resourcerefdetail_tmp
            end
          end
          @CreatorUin = params['CreatorUin']
          @UpdateTime = params['UpdateTime']
          @COSBucket = params['COSBucket']
          @LogCollect = params['LogCollect']
          @MaxParallelism = params['MaxParallelism']
          @JobManagerSpec = params['JobManagerSpec']
          @TaskManagerSpec = params['TaskManagerSpec']
          @ClsLogsetId = params['ClsLogsetId']
          @ClsTopicId = params['ClsTopicId']
          @PythonVersion = params['PythonVersion']
          @AutoRecover = params['AutoRecover']
          @LogLevel = params['LogLevel']
          unless params['ClazzLevels'].nil?
            @ClazzLevels = []
            params['ClazzLevels'].each do |i|
              clazzlevel_tmp = ClazzLevel.new
              clazzlevel_tmp.deserialize(i)
              @ClazzLevels << clazzlevel_tmp
            end
          end
          @ExpertModeOn = params['ExpertModeOn']
          unless params['ExpertModeConfiguration'].nil?
            @ExpertModeConfiguration = ExpertModeConfiguration.new
            @ExpertModeConfiguration.deserialize(params['ExpertModeConfiguration'])
          end
          @TraceModeOn = params['TraceModeOn']
          unless params['TraceModeConfiguration'].nil?
            @TraceModeConfiguration = TraceModeConfiguration.new
            @TraceModeConfiguration.deserialize(params['TraceModeConfiguration'])
          end
          @CheckpointRetainedNum = params['CheckpointRetainedNum']
          unless params['JobGraph'].nil?
            @JobGraph = JobGraph.new
            @JobGraph.deserialize(params['JobGraph'])
          end
          @EsServerlessIndex = params['EsServerlessIndex']
          @EsServerlessSpace = params['EsServerlessSpace']
          @IndexName = params['IndexName']
          @WorkspaceName = params['WorkspaceName']
          @FlinkVersion = params['FlinkVersion']
          @JdkVersion = params['JdkVersion']
          @JobManagerCpu = params['JobManagerCpu']
          @JobManagerMem = params['JobManagerMem']
          @TaskManagerCpu = params['TaskManagerCpu']
          @TaskManagerMem = params['TaskManagerMem']
          unless params['JobConfigItem'].nil?
            @JobConfigItem = JobConfig.new
            @JobConfigItem.deserialize(params['JobConfigItem'])
          end
          @CheckpointTimeoutSecond = params['CheckpointTimeoutSecond']
          @CheckpointIntervalSecond = params['CheckpointIntervalSecond']
          @VariableReplaceMode = params['VariableReplaceMode']
          @StateCOSBucket = params['StateCOSBucket']
          @LogCOSBucket = params['LogCOSBucket']
          @IsLocked = params['IsLocked']
        end
      end

      # 描述作业发生的一个事件
      class JobEvent < TencentCloud::Common::AbstractModel
        # @param Type: <p>内部定义的事件类型</p>
        # @type Type: String
        # @param Description: <p>事件类型的说明文字</p>
        # @type Description: String
        # @param Timestamp: <p>事件发生的 Unix 时间戳（秒）</p>
        # @type Timestamp: Integer
        # @param RunningOrderId: <p>事件发生时的运行 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningOrderId: Integer
        # @param Message: <p>事件的一些可选说明</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String
        # @param SolutionLink: <p>异常事件的排查手册链接</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SolutionLink: String
        # @param CauseAnalysis: <p>异常事件原因分析</p>
        # @type CauseAnalysis: String
        # @param Solution: <p>异常事件处理的参考方案</p>
        # @type Solution: String

        attr_accessor :Type, :Description, :Timestamp, :RunningOrderId, :Message, :SolutionLink, :CauseAnalysis, :Solution

        def initialize(type=nil, description=nil, timestamp=nil, runningorderid=nil, message=nil, solutionlink=nil, causeanalysis=nil, solution=nil)
          @Type = type
          @Description = description
          @Timestamp = timestamp
          @RunningOrderId = runningorderid
          @Message = message
          @SolutionLink = solutionlink
          @CauseAnalysis = causeanalysis
          @Solution = solution
        end

        def deserialize(params)
          @Type = params['Type']
          @Description = params['Description']
          @Timestamp = params['Timestamp']
          @RunningOrderId = params['RunningOrderId']
          @Message = params['Message']
          @SolutionLink = params['SolutionLink']
          @CauseAnalysis = params['CauseAnalysis']
          @Solution = params['Solution']
        end
      end

      # 事件信息
      class JobEventInfo < TencentCloud::Common::AbstractModel
        # @param ErrorEventTotal: 异常事件总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorEventTotal: Integer

        attr_accessor :ErrorEventTotal

        def initialize(erroreventtotal=nil)
          @ErrorEventTotal = erroreventtotal
        end

        def deserialize(params)
          @ErrorEventTotal = params['ErrorEventTotal']
        end
      end

      # 作业运行图
      class JobGraph < TencentCloud::Common::AbstractModel
        # @param Nodes: 运行图的点集合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Nodes: Array
        # @param Edges: 运行图的边集合
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              jobgraphnode_tmp = JobGraphNode.new
              jobgraphnode_tmp.deserialize(i)
              @Nodes << jobgraphnode_tmp
            end
          end
          unless params['Edges'].nil?
            @Edges = []
            params['Edges'].each do |i|
              jobgraphedge_tmp = JobGraphEdge.new
              jobgraphedge_tmp.deserialize(i)
              @Edges << jobgraphedge_tmp
            end
          end
        end
      end

      # Flink Job 运行图的边信息
      class JobGraphEdge < TencentCloud::Common::AbstractModel
        # @param Source: 边的起始节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Source: Integer
        # @param Target: 边的目标节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Target: Integer

        attr_accessor :Source, :Target

        def initialize(source=nil, target=nil)
          @Source = source
          @Target = target
        end

        def deserialize(params)
          @Source = params['Source']
          @Target = params['Target']
        end
      end

      # Flink Job 运行图的点信息
      class JobGraphNode < TencentCloud::Common::AbstractModel
        # @param Id: 节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param Description: 节点描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Name: 节点名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Parallelism: 节点并行度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Parallelism: Integer

        attr_accessor :Id, :Description, :Name, :Parallelism

        def initialize(id=nil, description=nil, name=nil, parallelism=nil)
          @Id = id
          @Description = description
          @Name = name
          @Parallelism = parallelism
        end

        def deserialize(params)
          @Id = params['Id']
          @Description = params['Description']
          @Name = params['Name']
          @Parallelism = params['Parallelism']
        end
      end

      # 搜索启动日志时返回的作业实例
      class JobInstanceForSubmissionLog < TencentCloud::Common::AbstractModel
        # @param RunningOrderId: 实例的Id, 按照启动的时间顺序，从1开始
        # @type RunningOrderId: Integer
        # @param JobInstanceStartTime: 作业实例的启动时间
        # @type JobInstanceStartTime: String
        # @param StartingMillis: 作业实例启动的时间（毫秒）
        # @type StartingMillis: Integer

        attr_accessor :RunningOrderId, :JobInstanceStartTime, :StartingMillis

        def initialize(runningorderid=nil, jobinstancestarttime=nil, startingmillis=nil)
          @RunningOrderId = runningorderid
          @JobInstanceStartTime = jobinstancestarttime
          @StartingMillis = startingmillis
        end

        def deserialize(params)
          @RunningOrderId = params['RunningOrderId']
          @JobInstanceStartTime = params['JobInstanceStartTime']
          @StartingMillis = params['StartingMillis']
        end
      end

      # 本次启动的每个作业及其新建实例的编号
      class JobRunningOrder < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业id</p>
        # @type JobId: String
        # @param RunningOrderId: <p>作业启动的实例序号</p>
        # @type RunningOrderId: Integer

        attr_accessor :JobId, :RunningOrderId

        def initialize(jobid=nil, runningorderid=nil)
          @JobId = jobid
          @RunningOrderId = runningorderid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @RunningOrderId = params['RunningOrderId']
        end
      end

      # 作业运行时信息
      class JobRuntimeInfo < TencentCloud::Common::AbstractModel
        # @param Key: 运行信息的key，目前支持：TaskManagers：taskmanager pod 列表； StreamGraph：作业对应的 StreamGraph；SubTasks：作业的 subtask 列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: 运行信息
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

      # Job详细信息
      class JobV1 < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobId: String
        # @param Region: <p>地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param Zone: <p>可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String
        # @param AppId: <p>用户AppId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param OwnerUin: <p>用户UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerUin: String
        # @param CreatorUin: <p>创建者UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorUin: String
        # @param Name: <p>作业名字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param JobType: <p>作业类型，1：sql作业，2：Jar作业</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobType: Integer
        # @param Status: <p>作业状态，1：未初始化，2：未发布，3：操作中，4：运行中，5：停止，6：暂停，-1：故障</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param CreateTime: <p>作业创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param StartTime: <p>作业启动时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param StopTime: <p>作业停止时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StopTime: String
        # @param UpdateTime: <p>作业更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param TotalRunMillis: <p>作业累计运行时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalRunMillis: Integer
        # @param Remark: <p>备注信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param LastOpResult: <p>操作错误提示信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastOpResult: String
        # @param ClusterName: <p>集群名字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterName: String
        # @param LatestJobConfigVersion: <p>最新配置版本号，包括已经删除的版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestJobConfigVersion: Integer
        # @param LatestValidJobConfigVersion: <p>最新的版本号，不包括已经删除的版本号</p>
        # @type LatestValidJobConfigVersion: Integer
        # @param PublishedJobConfigVersion: <p>已发布的配置版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishedJobConfigVersion: Integer
        # @param RunningCuNum: <p>运行的CU数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningCuNum: Integer
        # @param CuMem: <p>作业内存规格</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CuMem: Integer
        # @param StatusDesc: <p>作业状态描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StatusDesc: String
        # @param CurrentRunMillis: <p>运行状态时表示单次运行时间</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CurrentRunMillis: Integer
        # @param ClusterId: <p>作业所在的集群ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param WebUIUrl: <p>作业管理WEB UI 入口</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WebUIUrl: String
        # @param SchedulerType: <p>作业所在集群类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SchedulerType: Integer
        # @param ClusterStatus: <p>作业所在集群状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterStatus: Integer
        # @param RunningCu: <p>细粒度下的运行的CU数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningCu: Float
        # @param FlinkVersion: <p>作业运行的 Flink 版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlinkVersion: String
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkSpaceId: String
        # @param WorkSpaceName: <p>工作空间名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkSpaceName: String
        # @param Tags: <p>作业标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param EventInfo: <p>作业异常事件信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EventInfo: :class:`Tencentcloud::Oceanus.v20190422.models.JobEventInfo`
        # @param Description: <p>描述信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param ScalingType: <p>0:代表没开启调优任务，1:开启智能调优，2:代表定时调优</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScalingType: Integer
        # @param RunningCpu: <p>使用CPU数目</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningCpu: Float
        # @param RunningMem: <p>使用内存数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningMem: Float
        # @param OpenJobDefaultAlarm: <p>是否开了默认告警</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OpenJobDefaultAlarm: Integer
        # @param ProgressDesc: <p>操作中描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProgressDesc: String
        # @param ContinueAlarm: <p>停止持续告警</p>
        # @type ContinueAlarm: Integer
        # @param RestartCount: <p>作业重启次数</p>
        # @type RestartCount: Integer
        # @param ExpectJobDefaultAlarmStatus: <p>期望是开启默认告警</p>
        # @type ExpectJobDefaultAlarmStatus: Integer
        # @param JdkVersion: <p>jdk版本</p>
        # @type JdkVersion: String
        # @param StateCOSBucket: <p>状态桶名字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StateCOSBucket: String
        # @param NewStateCOSBucket: <p>新的状态桶名字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NewStateCOSBucket: String
        # @param StateCOSBucketType: <p>同类型</p><p>枚举值：</p><ul><li>0： 普通桶</li><li>1： 加速桶</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StateCOSBucketType: Integer
        # @param NewStateCOSBucketType: <p>新的桶类型</p><p>枚举值：</p><ul><li>0： 普通桶</li><li>1： 加速桶</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NewStateCOSBucketType: Integer
        # @param HealthScore: <p>健康分数</p>
        # @type HealthScore: Integer
        # @param LastDiagnoseTime: <p>最新诊断时间</p><p>参数格式：RFC3339</p>
        # @type LastDiagnoseTime: String
        # @param ManagerUin: <p>负责人Uin</p>
        # @type ManagerUin: String
        # @param StartupPoint: <p>启动位点</p>
        # @type StartupPoint: String
        # @param IsEvent: <p>是否有事件</p>
        # @type IsEvent: Boolean
        # @param IsAlarm: <p>是否告警</p>
        # @type IsAlarm: Boolean
        # @param SessionName: <p>Session名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionName: String
        # @param SessionClusterSerialId: <p>Session集群SerialId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionClusterSerialId: String
        # @param RunningMode: <p>运行模式</p><p>枚举值：</p><ul><li>0： 流</li><li>1： 批</li><li>2： 增量</li></ul>
        # @type RunningMode: Integer
        # @param RecentStatuses: <p>最近运行状态数组</p>
        # @type RecentStatuses: Array
        # @param JobInstanceCount: <p>作业实例数</p>
        # @type JobInstanceCount: Integer
        # @param ScheduleInterval: <p>增量作业调度间隔(秒)</p>
        # @type ScheduleInterval: Integer
        # @param NextRunTime: <p>增量作业下次触发时间</p>
        # @type NextRunTime: String
        # @param ScheduleEnabled: <p>开启调度</p>
        # @type ScheduleEnabled: Integer
        # @param RecentInstances: <p>最近运行实例</p>
        # @type RecentInstances: Array
        # @param SessionClusterStatus: <p>session集群状态</p><p>枚举值：</p><ul><li>3： 运行中</li><li>1： 停止</li><li>2： 开启中</li><li>4： 开启失败</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionClusterStatus: Integer

        attr_accessor :JobId, :Region, :Zone, :AppId, :OwnerUin, :CreatorUin, :Name, :JobType, :Status, :CreateTime, :StartTime, :StopTime, :UpdateTime, :TotalRunMillis, :Remark, :LastOpResult, :ClusterName, :LatestJobConfigVersion, :LatestValidJobConfigVersion, :PublishedJobConfigVersion, :RunningCuNum, :CuMem, :StatusDesc, :CurrentRunMillis, :ClusterId, :WebUIUrl, :SchedulerType, :ClusterStatus, :RunningCu, :FlinkVersion, :WorkSpaceId, :WorkSpaceName, :Tags, :EventInfo, :Description, :ScalingType, :RunningCpu, :RunningMem, :OpenJobDefaultAlarm, :ProgressDesc, :ContinueAlarm, :RestartCount, :ExpectJobDefaultAlarmStatus, :JdkVersion, :StateCOSBucket, :NewStateCOSBucket, :StateCOSBucketType, :NewStateCOSBucketType, :HealthScore, :LastDiagnoseTime, :ManagerUin, :StartupPoint, :IsEvent, :IsAlarm, :SessionName, :SessionClusterSerialId, :RunningMode, :RecentStatuses, :JobInstanceCount, :ScheduleInterval, :NextRunTime, :ScheduleEnabled, :RecentInstances, :SessionClusterStatus

        def initialize(jobid=nil, region=nil, zone=nil, appid=nil, owneruin=nil, creatoruin=nil, name=nil, jobtype=nil, status=nil, createtime=nil, starttime=nil, stoptime=nil, updatetime=nil, totalrunmillis=nil, remark=nil, lastopresult=nil, clustername=nil, latestjobconfigversion=nil, latestvalidjobconfigversion=nil, publishedjobconfigversion=nil, runningcunum=nil, cumem=nil, statusdesc=nil, currentrunmillis=nil, clusterid=nil, webuiurl=nil, schedulertype=nil, clusterstatus=nil, runningcu=nil, flinkversion=nil, workspaceid=nil, workspacename=nil, tags=nil, eventinfo=nil, description=nil, scalingtype=nil, runningcpu=nil, runningmem=nil, openjobdefaultalarm=nil, progressdesc=nil, continuealarm=nil, restartcount=nil, expectjobdefaultalarmstatus=nil, jdkversion=nil, statecosbucket=nil, newstatecosbucket=nil, statecosbuckettype=nil, newstatecosbuckettype=nil, healthscore=nil, lastdiagnosetime=nil, manageruin=nil, startuppoint=nil, isevent=nil, isalarm=nil, sessionname=nil, sessionclusterserialid=nil, runningmode=nil, recentstatuses=nil, jobinstancecount=nil, scheduleinterval=nil, nextruntime=nil, scheduleenabled=nil, recentinstances=nil, sessionclusterstatus=nil)
          @JobId = jobid
          @Region = region
          @Zone = zone
          @AppId = appid
          @OwnerUin = owneruin
          @CreatorUin = creatoruin
          @Name = name
          @JobType = jobtype
          @Status = status
          @CreateTime = createtime
          @StartTime = starttime
          @StopTime = stoptime
          @UpdateTime = updatetime
          @TotalRunMillis = totalrunmillis
          @Remark = remark
          @LastOpResult = lastopresult
          @ClusterName = clustername
          @LatestJobConfigVersion = latestjobconfigversion
          @LatestValidJobConfigVersion = latestvalidjobconfigversion
          @PublishedJobConfigVersion = publishedjobconfigversion
          @RunningCuNum = runningcunum
          @CuMem = cumem
          @StatusDesc = statusdesc
          @CurrentRunMillis = currentrunmillis
          @ClusterId = clusterid
          @WebUIUrl = webuiurl
          @SchedulerType = schedulertype
          @ClusterStatus = clusterstatus
          @RunningCu = runningcu
          @FlinkVersion = flinkversion
          @WorkSpaceId = workspaceid
          @WorkSpaceName = workspacename
          @Tags = tags
          @EventInfo = eventinfo
          @Description = description
          @ScalingType = scalingtype
          @RunningCpu = runningcpu
          @RunningMem = runningmem
          @OpenJobDefaultAlarm = openjobdefaultalarm
          @ProgressDesc = progressdesc
          @ContinueAlarm = continuealarm
          @RestartCount = restartcount
          @ExpectJobDefaultAlarmStatus = expectjobdefaultalarmstatus
          @JdkVersion = jdkversion
          @StateCOSBucket = statecosbucket
          @NewStateCOSBucket = newstatecosbucket
          @StateCOSBucketType = statecosbuckettype
          @NewStateCOSBucketType = newstatecosbuckettype
          @HealthScore = healthscore
          @LastDiagnoseTime = lastdiagnosetime
          @ManagerUin = manageruin
          @StartupPoint = startuppoint
          @IsEvent = isevent
          @IsAlarm = isalarm
          @SessionName = sessionname
          @SessionClusterSerialId = sessionclusterserialid
          @RunningMode = runningmode
          @RecentStatuses = recentstatuses
          @JobInstanceCount = jobinstancecount
          @ScheduleInterval = scheduleinterval
          @NextRunTime = nextruntime
          @ScheduleEnabled = scheduleenabled
          @RecentInstances = recentinstances
          @SessionClusterStatus = sessionclusterstatus
        end

        def deserialize(params)
          @JobId = params['JobId']
          @Region = params['Region']
          @Zone = params['Zone']
          @AppId = params['AppId']
          @OwnerUin = params['OwnerUin']
          @CreatorUin = params['CreatorUin']
          @Name = params['Name']
          @JobType = params['JobType']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @StopTime = params['StopTime']
          @UpdateTime = params['UpdateTime']
          @TotalRunMillis = params['TotalRunMillis']
          @Remark = params['Remark']
          @LastOpResult = params['LastOpResult']
          @ClusterName = params['ClusterName']
          @LatestJobConfigVersion = params['LatestJobConfigVersion']
          @LatestValidJobConfigVersion = params['LatestValidJobConfigVersion']
          @PublishedJobConfigVersion = params['PublishedJobConfigVersion']
          @RunningCuNum = params['RunningCuNum']
          @CuMem = params['CuMem']
          @StatusDesc = params['StatusDesc']
          @CurrentRunMillis = params['CurrentRunMillis']
          @ClusterId = params['ClusterId']
          @WebUIUrl = params['WebUIUrl']
          @SchedulerType = params['SchedulerType']
          @ClusterStatus = params['ClusterStatus']
          @RunningCu = params['RunningCu']
          @FlinkVersion = params['FlinkVersion']
          @WorkSpaceId = params['WorkSpaceId']
          @WorkSpaceName = params['WorkSpaceName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['EventInfo'].nil?
            @EventInfo = JobEventInfo.new
            @EventInfo.deserialize(params['EventInfo'])
          end
          @Description = params['Description']
          @ScalingType = params['ScalingType']
          @RunningCpu = params['RunningCpu']
          @RunningMem = params['RunningMem']
          @OpenJobDefaultAlarm = params['OpenJobDefaultAlarm']
          @ProgressDesc = params['ProgressDesc']
          @ContinueAlarm = params['ContinueAlarm']
          @RestartCount = params['RestartCount']
          @ExpectJobDefaultAlarmStatus = params['ExpectJobDefaultAlarmStatus']
          @JdkVersion = params['JdkVersion']
          @StateCOSBucket = params['StateCOSBucket']
          @NewStateCOSBucket = params['NewStateCOSBucket']
          @StateCOSBucketType = params['StateCOSBucketType']
          @NewStateCOSBucketType = params['NewStateCOSBucketType']
          @HealthScore = params['HealthScore']
          @LastDiagnoseTime = params['LastDiagnoseTime']
          @ManagerUin = params['ManagerUin']
          @StartupPoint = params['StartupPoint']
          @IsEvent = params['IsEvent']
          @IsAlarm = params['IsAlarm']
          @SessionName = params['SessionName']
          @SessionClusterSerialId = params['SessionClusterSerialId']
          @RunningMode = params['RunningMode']
          @RecentStatuses = params['RecentStatuses']
          @JobInstanceCount = params['JobInstanceCount']
          @ScheduleInterval = params['ScheduleInterval']
          @NextRunTime = params['NextRunTime']
          @ScheduleEnabled = params['ScheduleEnabled']
          unless params['RecentInstances'].nil?
            @RecentInstances = []
            params['RecentInstances'].each do |i|
              recentinstance_tmp = RecentInstance.new
              recentinstance_tmp.deserialize(i)
              @RecentInstances << recentinstance_tmp
            end
          end
          @SessionClusterStatus = params['SessionClusterStatus']
        end
      end

      # 日志查询的每行日志信息
      class LogContent < TencentCloud::Common::AbstractModel
        # @param Log: 日志内容
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Log: String
        # @param Time: 毫秒级时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Time: Integer
        # @param PkgId: 日志组Id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PkgId: String
        # @param PkgLogId: 日志Id，在日志组范围里唯一
        # @type PkgLogId: Integer
        # @param ContainerName: 日志所属的容器名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContainerName: String

        attr_accessor :Log, :Time, :PkgId, :PkgLogId, :ContainerName

        def initialize(log=nil, time=nil, pkgid=nil, pkglogid=nil, containername=nil)
          @Log = log
          @Time = time
          @PkgId = pkgid
          @PkgLogId = pkglogid
          @ContainerName = containername
        end

        def deserialize(params)
          @Log = params['Log']
          @Time = params['Time']
          @PkgId = params['PkgId']
          @PkgLogId = params['PkgLogId']
          @ContainerName = params['ContainerName']
        end
      end

      # SqlGateway返回LogicalType类型
      class LogicalType < TencentCloud::Common::AbstractModel
        # @param Type: <p>类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param NullAble: <p>是否允许为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NullAble: Boolean
        # @param Length: <p>长度</p><p>单位：字符数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Length: Integer

        attr_accessor :Type, :NullAble, :Length

        def initialize(type=nil, nullable=nil, length=nil)
          @Type = type
          @NullAble = nullable
          @Length = length
        end

        def deserialize(params)
          @Type = params['Type']
          @NullAble = params['NullAble']
          @Length = params['Length']
        end
      end

      # ModifyConnector请求参数结构体
      class ModifyConnectorRequest < TencentCloud::Common::AbstractModel
        # @param WorkSpaceId: 空间
        # @type WorkSpaceId: String
        # @param ConnectorResourceId: connector ID
        # @type ConnectorResourceId: String
        # @param ResourceId: 资源id
        # @type ResourceId: String
        # @param VersionId: 资源版本
        # @type VersionId: Integer
        # @param Connector: 连接器名称
        # @type Connector: String
        # @param ConnectionMethod: 连接方式
        # @type ConnectionMethod: String

        attr_accessor :WorkSpaceId, :ConnectorResourceId, :ResourceId, :VersionId, :Connector, :ConnectionMethod

        def initialize(workspaceid=nil, connectorresourceid=nil, resourceid=nil, versionid=nil, connector=nil, connectionmethod=nil)
          @WorkSpaceId = workspaceid
          @ConnectorResourceId = connectorresourceid
          @ResourceId = resourceid
          @VersionId = versionid
          @Connector = connector
          @ConnectionMethod = connectionmethod
        end

        def deserialize(params)
          @WorkSpaceId = params['WorkSpaceId']
          @ConnectorResourceId = params['ConnectorResourceId']
          @ResourceId = params['ResourceId']
          @VersionId = params['VersionId']
          @Connector = params['Connector']
          @ConnectionMethod = params['ConnectionMethod']
        end
      end

      # ModifyConnector返回参数结构体
      class ModifyConnectorResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyFolder请求参数结构体
      class ModifyFolderRequest < TencentCloud::Common::AbstractModel
        # @param SourceFolderId: 只有移动文件夹的场景必填，如果是批量移动作业的场景，非必填。
        # @type SourceFolderId: String
        # @param TargetFolderId: 如需拖拽文件夹，需传入目标文件夹ID
        # @type TargetFolderId: String
        # @param FolderName: 如需修改文件夹名，需传入FolderName字段
        # @type FolderName: String
        # @param FolderType: 文件夹类型，0是任务文件夹，1是依赖文件夹
        # @type FolderType: Integer
        # @param SourceJobIds: 批量移动的作业serial id 列表
        # @type SourceJobIds: Array
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :SourceFolderId, :TargetFolderId, :FolderName, :FolderType, :SourceJobIds, :WorkSpaceId

        def initialize(sourcefolderid=nil, targetfolderid=nil, foldername=nil, foldertype=nil, sourcejobids=nil, workspaceid=nil)
          @SourceFolderId = sourcefolderid
          @TargetFolderId = targetfolderid
          @FolderName = foldername
          @FolderType = foldertype
          @SourceJobIds = sourcejobids
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @SourceFolderId = params['SourceFolderId']
          @TargetFolderId = params['TargetFolderId']
          @FolderName = params['FolderName']
          @FolderType = params['FolderType']
          @SourceJobIds = params['SourceJobIds']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # ModifyFolder返回参数结构体
      class ModifyFolderResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyJob请求参数结构体
      class ModifyJobRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业Id</p>
        # @type JobId: String
        # @param Name: <p>作业名称，支持长度小于50的中文/英文/数字/”-”/”_”/”.”，不能重名</p>
        # @type Name: String
        # @param Remark: <p>描述</p>
        # @type Remark: String
        # @param TargetFolderId: <p>拖拽文件需传入此参数</p>
        # @type TargetFolderId: String
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param Description: <p>作业描述</p>
        # @type Description: String
        # @param ContinueAlarm: <p>停止持续告警</p>
        # @type ContinueAlarm: Integer
        # @param ScheduleEnabled: <p>增量作业调度开关</p>
        # @type ScheduleEnabled: Integer

        attr_accessor :JobId, :Name, :Remark, :TargetFolderId, :WorkSpaceId, :Description, :ContinueAlarm, :ScheduleEnabled

        def initialize(jobid=nil, name=nil, remark=nil, targetfolderid=nil, workspaceid=nil, description=nil, continuealarm=nil, scheduleenabled=nil)
          @JobId = jobid
          @Name = name
          @Remark = remark
          @TargetFolderId = targetfolderid
          @WorkSpaceId = workspaceid
          @Description = description
          @ContinueAlarm = continuealarm
          @ScheduleEnabled = scheduleenabled
        end

        def deserialize(params)
          @JobId = params['JobId']
          @Name = params['Name']
          @Remark = params['Remark']
          @TargetFolderId = params['TargetFolderId']
          @WorkSpaceId = params['WorkSpaceId']
          @Description = params['Description']
          @ContinueAlarm = params['ContinueAlarm']
          @ScheduleEnabled = params['ScheduleEnabled']
        end
      end

      # ModifyJob返回参数结构体
      class ModifyJobResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyMetaTable请求参数结构体
      class ModifyMetaTableRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群唯一id</p>
        # @type ClusterId: String
        # @param TableId: <p>元数据表唯一id</p>
        # @type TableId: String
        # @param SqlCode: <p>SQL</p><p>参数格式：base64加密</p>
        # @type SqlCode: String
        # @param FlinkVersion: <p>Flink版本</p>
        # @type FlinkVersion: String
        # @param WorkSpaceId: <p>空间唯一id</p>
        # @type WorkSpaceId: String
        # @param Remark: <p>备注</p>
        # @type Remark: String

        attr_accessor :ClusterId, :TableId, :SqlCode, :FlinkVersion, :WorkSpaceId, :Remark

        def initialize(clusterid=nil, tableid=nil, sqlcode=nil, flinkversion=nil, workspaceid=nil, remark=nil)
          @ClusterId = clusterid
          @TableId = tableid
          @SqlCode = sqlcode
          @FlinkVersion = flinkversion
          @WorkSpaceId = workspaceid
          @Remark = remark
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @TableId = params['TableId']
          @SqlCode = params['SqlCode']
          @FlinkVersion = params['FlinkVersion']
          @WorkSpaceId = params['WorkSpaceId']
          @Remark = params['Remark']
        end
      end

      # ModifyMetaTable返回参数结构体
      class ModifyMetaTableResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyWorkSpace请求参数结构体
      class ModifyWorkSpaceRequest < TencentCloud::Common::AbstractModel
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param WorkSpaceName: <p>待修改的工作空间名称</p>
        # @type WorkSpaceName: String
        # @param Description: <p>待修改的工作空间备注</p>
        # @type Description: String
        # @param ReplaceTags: <p>可替换标签</p>
        # @type ReplaceTags: Array
        # @param DeleteTags: <p>需删除标签</p>
        # @type DeleteTags: Array

        attr_accessor :WorkSpaceId, :WorkSpaceName, :Description, :ReplaceTags, :DeleteTags

        def initialize(workspaceid=nil, workspacename=nil, description=nil, replacetags=nil, deletetags=nil)
          @WorkSpaceId = workspaceid
          @WorkSpaceName = workspacename
          @Description = description
          @ReplaceTags = replacetags
          @DeleteTags = deletetags
        end

        def deserialize(params)
          @WorkSpaceId = params['WorkSpaceId']
          @WorkSpaceName = params['WorkSpaceName']
          @Description = params['Description']
          unless params['ReplaceTags'].nil?
            @ReplaceTags = []
            params['ReplaceTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @ReplaceTags << tag_tmp
            end
          end
          unless params['DeleteTags'].nil?
            @DeleteTags = []
            params['DeleteTags'].each do |i|
              deletedtag_tmp = DeletedTag.new
              deletedtag_tmp.deserialize(i)
              @DeleteTags << deletedtag_tmp
            end
          end
        end
      end

      # ModifyWorkSpace返回参数结构体
      class ModifyWorkSpaceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 专家模式  计算节点的配置信息
      class NodeConfig < TencentCloud::Common::AbstractModel
        # @param Id: Node ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param Parallelism: Node parallelism
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Parallelism: Integer
        # @param SlotSharingGroup: Slot sharing group
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SlotSharingGroup: String
        # @param Configuration: Configuration properties
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Configuration: Array
        # @param StateTTL: 节点的状态ttl配置, 多个用 ; 分割
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StateTTL: String

        attr_accessor :Id, :Parallelism, :SlotSharingGroup, :Configuration, :StateTTL

        def initialize(id=nil, parallelism=nil, slotsharinggroup=nil, configuration=nil, statettl=nil)
          @Id = id
          @Parallelism = parallelism
          @SlotSharingGroup = slotsharinggroup
          @Configuration = configuration
          @StateTTL = statettl
        end

        def deserialize(params)
          @Id = params['Id']
          @Parallelism = params['Parallelism']
          @SlotSharingGroup = params['SlotSharingGroup']
          unless params['Configuration'].nil?
            @Configuration = []
            params['Configuration'].each do |i|
              property_tmp = Property.new
              property_tmp.deserialize(i)
              @Configuration << property_tmp
            end
          end
          @StateTTL = params['StateTTL']
        end
      end

      # 集群购买、扩缩容、续费订单信息
      class Order < TencentCloud::Common::AbstractModel
        # @param Type: 创建、续费、扩缩容 1 2 3
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param AutoRenewFlag: 自动续费 1
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoRenewFlag: Integer
        # @param OperateUin: 操作人的UIN
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperateUin: String
        # @param ComputeCu: 最终集群的CU数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ComputeCu: Integer
        # @param OrderTime: 订单的时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OrderTime: String

        attr_accessor :Type, :AutoRenewFlag, :OperateUin, :ComputeCu, :OrderTime

        def initialize(type=nil, autorenewflag=nil, operateuin=nil, computecu=nil, ordertime=nil)
          @Type = type
          @AutoRenewFlag = autorenewflag
          @OperateUin = operateuin
          @ComputeCu = computecu
          @OrderTime = ordertime
        end

        def deserialize(params)
          @Type = params['Type']
          @AutoRenewFlag = params['AutoRenewFlag']
          @OperateUin = params['OperateUin']
          @ComputeCu = params['ComputeCu']
          @OrderTime = params['OrderTime']
        end
      end

      # ParseConnector请求参数结构体
      class ParseConnectorRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源id
        # @type ResourceId: String
        # @param VersionId: 资源版本
        # @type VersionId: Integer
        # @param WorkSpaceId: 空间
        # @type WorkSpaceId: String

        attr_accessor :ResourceId, :VersionId, :WorkSpaceId

        def initialize(resourceid=nil, versionid=nil, workspaceid=nil)
          @ResourceId = resourceid
          @VersionId = versionid
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @VersionId = params['VersionId']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # ParseConnector返回参数结构体
      class ParseConnectorResponse < TencentCloud::Common::AbstractModel
        # @param Connectors: 连接器
        # @type Connectors: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Connectors, :RequestId

        def initialize(connectors=nil, requestid=nil)
          @Connectors = connectors
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Connectors'].nil?
            @Connectors = []
            params['Connectors'].each do |i|
              connectors_tmp = Connectors.new
              connectors_tmp.deserialize(i)
              @Connectors << connectors_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 系统配置属性
      class Property < TencentCloud::Common::AbstractModel
        # @param Key: 系统配置的Key
        # @type Key: String
        # @param Value: 系统配置的Value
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

      # RecentInstance
      class RecentInstance < TencentCloud::Common::AbstractModel
        # @param JobInstanceId: <p>实例id</p>
        # @type JobInstanceId: Integer
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>1： 创建</li><li>2： 运行中</li><li>3： 部署中</li><li>4： 完成</li><li>5： 故障</li><li>6： 停止</li><li>-1： 历史</li></ul>
        # @type Status: Integer
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: String
        # @param StopTime: <p>结束时间</p>
        # @type StopTime: String

        attr_accessor :JobInstanceId, :Status, :StartTime, :StopTime

        def initialize(jobinstanceid=nil, status=nil, starttime=nil, stoptime=nil)
          @JobInstanceId = jobinstanceid
          @Status = status
          @StartTime = starttime
          @StopTime = stoptime
        end

        def deserialize(params)
          @JobInstanceId = params['JobInstanceId']
          @Status = params['Status']
          @StartTime = params['StartTime']
          @StopTime = params['StopTime']
        end
      end

      # 依赖作业分状态计数信息
      class RefJobStatusCountItem < TencentCloud::Common::AbstractModel
        # @param JobStatus: 作业状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobStatus: Integer
        # @param Count: 作业数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer

        attr_accessor :JobStatus, :Count

        def initialize(jobstatus=nil, count=nil)
          @JobStatus = jobstatus
          @Count = count
        end

        def deserialize(params)
          @JobStatus = params['JobStatus']
          @Count = params['Count']
        end
      end

      # RenewOceanusCluster请求参数结构体
      class RenewOceanusClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p><p>参数格式：cluster-xxx</p>
        # @type ClusterId: String
        # @param Period: <p>续费的时长，单位为月，只支持包年包月集群</p><p>取值范围：[1, 36]</p>
        # @type Period: Integer

        attr_accessor :ClusterId, :Period

        def initialize(clusterid=nil, period=nil)
          @ClusterId = clusterid
          @Period = period
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Period = params['Period']
        end
      end

      # RenewOceanusCluster返回参数结构体
      class RenewOceanusClusterResponse < TencentCloud::Common::AbstractModel
        # @param TaskExecResult: <p>参数值success代表操作执行成功</p>
        # @type TaskExecResult: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskExecResult, :RequestId

        def initialize(taskexecresult=nil, requestid=nil)
          @TaskExecResult = taskexecresult
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskExecResult = params['TaskExecResult']
          @RequestId = params['RequestId']
        end
      end

      # 描述资源配置的返回参数
      class ResourceConfigItem < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源ID
        # @type ResourceId: String
        # @param ResourceType: 资源类型
        # @type ResourceType: Integer
        # @param Region: 资源所属地域
        # @type Region: String
        # @param AppId: 资源所属AppId
        # @type AppId: Integer
        # @param OwnerUin: 主账号Uin
        # @type OwnerUin: String
        # @param CreatorUin: 子账号Uin
        # @type CreatorUin: String
        # @param ResourceLoc: 资源位置描述
        # @type ResourceLoc: :class:`Tencentcloud::Oceanus.v20190422.models.ResourceLoc`
        # @param CreateTime: 资源创建时间
        # @type CreateTime: String
        # @param Version: 资源版本
        # @type Version: Integer
        # @param Remark: 资源描述
        # @type Remark: String
        # @param Status: 资源状态：0: 资源同步中，1:资源已就绪
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param RefJobCount: 关联作业个数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RefJobCount: Integer
        # @param RefJobStatusCountSet: 分状态统计关联作业数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RefJobStatusCountSet: Array

        attr_accessor :ResourceId, :ResourceType, :Region, :AppId, :OwnerUin, :CreatorUin, :ResourceLoc, :CreateTime, :Version, :Remark, :Status, :RefJobCount, :RefJobStatusCountSet

        def initialize(resourceid=nil, resourcetype=nil, region=nil, appid=nil, owneruin=nil, creatoruin=nil, resourceloc=nil, createtime=nil, version=nil, remark=nil, status=nil, refjobcount=nil, refjobstatuscountset=nil)
          @ResourceId = resourceid
          @ResourceType = resourcetype
          @Region = region
          @AppId = appid
          @OwnerUin = owneruin
          @CreatorUin = creatoruin
          @ResourceLoc = resourceloc
          @CreateTime = createtime
          @Version = version
          @Remark = remark
          @Status = status
          @RefJobCount = refjobcount
          @RefJobStatusCountSet = refjobstatuscountset
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
          @Region = params['Region']
          @AppId = params['AppId']
          @OwnerUin = params['OwnerUin']
          @CreatorUin = params['CreatorUin']
          unless params['ResourceLoc'].nil?
            @ResourceLoc = ResourceLoc.new
            @ResourceLoc.deserialize(params['ResourceLoc'])
          end
          @CreateTime = params['CreateTime']
          @Version = params['Version']
          @Remark = params['Remark']
          @Status = params['Status']
          @RefJobCount = params['RefJobCount']
          unless params['RefJobStatusCountSet'].nil?
            @RefJobStatusCountSet = []
            params['RefJobStatusCountSet'].each do |i|
              refjobstatuscountitem_tmp = RefJobStatusCountItem.new
              refjobstatuscountitem_tmp.deserialize(i)
              @RefJobStatusCountSet << refjobstatuscountitem_tmp
            end
          end
        end
      end

      # 资源详细描述
      class ResourceItem < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源ID
        # @type ResourceId: String
        # @param Name: 资源名称
        # @type Name: String
        # @param ResourceType: 资源类型
        # @type ResourceType: Integer
        # @param ResourceLoc: 资源位置
        # @type ResourceLoc: :class:`Tencentcloud::Oceanus.v20190422.models.ResourceLoc`
        # @param Region: 资源地域
        # @type Region: String
        # @param AppId: 应用ID
        # @type AppId: Integer
        # @param OwnerUin: 主账号Uin
        # @type OwnerUin: String
        # @param CreatorUin: 子账号Uin
        # @type CreatorUin: String
        # @param CreateTime: 资源创建时间
        # @type CreateTime: String
        # @param UpdateTime: 资源最后更新时间
        # @type UpdateTime: String
        # @param LatestResourceConfigVersion: 资源的资源版本ID
        # @type LatestResourceConfigVersion: Integer
        # @param Remark: 资源备注
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param VersionCount: 版本个数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionCount: Integer
        # @param RefJobCount: 关联作业数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RefJobCount: Integer
        # @param IsJobRun: 作业运行状态
        # @type IsJobRun: Integer
        # @param FileName: 文件名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileName: String
        # @param WorkSpaceId: 工作空间ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkSpaceId: Integer
        # @param RefJobStatusCountSet: 分状态统计关联作业数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RefJobStatusCountSet: Array
        # @param Connector: 连接器名称
        # @type Connector: String
        # @param ConnectorVersion: 连接器版本
        # @type ConnectorVersion: String
        # @param ConnectionMethod: 连接方式
        # @type ConnectionMethod: String
        # @param RelatedResourceId: connector关联的资源id
        # @type RelatedResourceId: String
        # @param Icon: 图标
        # @type Icon: String
        # @param ConnectorName: 连接器中文名
        # @type ConnectorName: String
        # @param ConnectorUrl: 连接器官网链接
        # @type ConnectorUrl: String

        attr_accessor :ResourceId, :Name, :ResourceType, :ResourceLoc, :Region, :AppId, :OwnerUin, :CreatorUin, :CreateTime, :UpdateTime, :LatestResourceConfigVersion, :Remark, :VersionCount, :RefJobCount, :IsJobRun, :FileName, :WorkSpaceId, :RefJobStatusCountSet, :Connector, :ConnectorVersion, :ConnectionMethod, :RelatedResourceId, :Icon, :ConnectorName, :ConnectorUrl

        def initialize(resourceid=nil, name=nil, resourcetype=nil, resourceloc=nil, region=nil, appid=nil, owneruin=nil, creatoruin=nil, createtime=nil, updatetime=nil, latestresourceconfigversion=nil, remark=nil, versioncount=nil, refjobcount=nil, isjobrun=nil, filename=nil, workspaceid=nil, refjobstatuscountset=nil, connector=nil, connectorversion=nil, connectionmethod=nil, relatedresourceid=nil, icon=nil, connectorname=nil, connectorurl=nil)
          @ResourceId = resourceid
          @Name = name
          @ResourceType = resourcetype
          @ResourceLoc = resourceloc
          @Region = region
          @AppId = appid
          @OwnerUin = owneruin
          @CreatorUin = creatoruin
          @CreateTime = createtime
          @UpdateTime = updatetime
          @LatestResourceConfigVersion = latestresourceconfigversion
          @Remark = remark
          @VersionCount = versioncount
          @RefJobCount = refjobcount
          @IsJobRun = isjobrun
          @FileName = filename
          @WorkSpaceId = workspaceid
          @RefJobStatusCountSet = refjobstatuscountset
          @Connector = connector
          @ConnectorVersion = connectorversion
          @ConnectionMethod = connectionmethod
          @RelatedResourceId = relatedresourceid
          @Icon = icon
          @ConnectorName = connectorname
          @ConnectorUrl = connectorurl
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Name = params['Name']
          @ResourceType = params['ResourceType']
          unless params['ResourceLoc'].nil?
            @ResourceLoc = ResourceLoc.new
            @ResourceLoc.deserialize(params['ResourceLoc'])
          end
          @Region = params['Region']
          @AppId = params['AppId']
          @OwnerUin = params['OwnerUin']
          @CreatorUin = params['CreatorUin']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @LatestResourceConfigVersion = params['LatestResourceConfigVersion']
          @Remark = params['Remark']
          @VersionCount = params['VersionCount']
          @RefJobCount = params['RefJobCount']
          @IsJobRun = params['IsJobRun']
          @FileName = params['FileName']
          @WorkSpaceId = params['WorkSpaceId']
          unless params['RefJobStatusCountSet'].nil?
            @RefJobStatusCountSet = []
            params['RefJobStatusCountSet'].each do |i|
              refjobstatuscountitem_tmp = RefJobStatusCountItem.new
              refjobstatuscountitem_tmp.deserialize(i)
              @RefJobStatusCountSet << refjobstatuscountitem_tmp
            end
          end
          @Connector = params['Connector']
          @ConnectorVersion = params['ConnectorVersion']
          @ConnectionMethod = params['ConnectionMethod']
          @RelatedResourceId = params['RelatedResourceId']
          @Icon = params['Icon']
          @ConnectorName = params['ConnectorName']
          @ConnectorUrl = params['ConnectorUrl']
        end
      end

      # 资源位置描述
      class ResourceLoc < TencentCloud::Common::AbstractModel
        # @param StorageType: 资源位置的存储类型，目前只支持1:COS
        # @type StorageType: Integer
        # @param Param: 描述资源位置的json
        # @type Param: :class:`Tencentcloud::Oceanus.v20190422.models.ResourceLocParam`

        attr_accessor :StorageType, :Param

        def initialize(storagetype=nil, param=nil)
          @StorageType = storagetype
          @Param = param
        end

        def deserialize(params)
          @StorageType = params['StorageType']
          unless params['Param'].nil?
            @Param = ResourceLocParam.new
            @Param.deserialize(params['Param'])
          end
        end
      end

      # 资源参数描述
      class ResourceLocParam < TencentCloud::Common::AbstractModel
        # @param Bucket: 资源bucket
        # @type Bucket: String
        # @param Path: 资源路径
        # @type Path: String
        # @param Region: 资源所在地域，如果不填，则使用Resource的Region
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String

        attr_accessor :Bucket, :Path, :Region

        def initialize(bucket=nil, path=nil, region=nil)
          @Bucket = bucket
          @Path = path
          @Region = region
        end

        def deserialize(params)
          @Bucket = params['Bucket']
          @Path = params['Path']
          @Region = params['Region']
        end
      end

      # 资源引用参数
      class ResourceRef < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源ID
        # @type ResourceId: String
        # @param Version: 资源版本
        # @type Version: Integer
        # @param Type: 0-引用 JAR 程序包，1-主程序包，2-引用配置文件，3-Python程序包，4-Python数据文件
        # @type Type: Integer

        attr_accessor :ResourceId, :Version, :Type

        def initialize(resourceid=nil, version=nil, type=nil)
          @ResourceId = resourceid
          @Version = version
          @Type = type
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Version = params['Version']
          @Type = params['Type']
        end
      end

      # JobConfig引用资源信息
      class ResourceRefDetail < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源id
        # @type ResourceId: String
        # @param Version: 资源版本，-1表示使用最新版本
        # @type Version: Integer
        # @param Name: 资源名称
        # @type Name: String
        # @param Type: 1: 主资源
        # @type Type: Integer
        # @param SystemProvide: 1: 系统内置资源
        # @type SystemProvide: Integer
        # @param Connector: Connector
        # @type Connector: String
        # @param ConnectorVersion: Connector版本
        # @type ConnectorVersion: String

        attr_accessor :ResourceId, :Version, :Name, :Type, :SystemProvide, :Connector, :ConnectorVersion

        def initialize(resourceid=nil, version=nil, name=nil, type=nil, systemprovide=nil, connector=nil, connectorversion=nil)
          @ResourceId = resourceid
          @Version = version
          @Name = name
          @Type = type
          @SystemProvide = systemprovide
          @Connector = connector
          @ConnectorVersion = connectorversion
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Version = params['Version']
          @Name = params['Name']
          @Type = params['Type']
          @SystemProvide = params['SystemProvide']
          @Connector = params['Connector']
          @ConnectorVersion = params['ConnectorVersion']
        end
      end

      # 资源被Job 引用信息
      class ResourceRefJobInfo < TencentCloud::Common::AbstractModel
        # @param JobId: Job id
        # @type JobId: String
        # @param JobConfigVersion: Job配置版本
        # @type JobConfigVersion: Integer
        # @param ResourceVersion: 资源版本
        # @type ResourceVersion: Integer

        attr_accessor :JobId, :JobConfigVersion, :ResourceVersion

        def initialize(jobid=nil, jobconfigversion=nil, resourceversion=nil)
          @JobId = jobid
          @JobConfigVersion = jobconfigversion
          @ResourceVersion = resourceversion
        end

        def deserialize(params)
          @JobId = params['JobId']
          @JobConfigVersion = params['JobConfigVersion']
          @ResourceVersion = params['ResourceVersion']
        end
      end

      # 资源引用
      class ResourceRefLatest < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>资源id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceId: String
        # @param Version: <p>版本号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: Integer
        # @param Type: <p>资源类型</p><p>枚举值：</p><ul><li>1： Main资源</li><li>2： 依赖资源</li><li>3： python文件</li><li>4： 数据文件</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>1： 活跃</li><li>-2： 删除</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param WorkspaceId: <p>空间id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param Name: <p>资源名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String

        attr_accessor :ResourceId, :Version, :Type, :Status, :WorkspaceId, :Name

        def initialize(resourceid=nil, version=nil, type=nil, status=nil, workspaceid=nil, name=nil)
          @ResourceId = resourceid
          @Version = version
          @Type = type
          @Status = status
          @WorkspaceId = workspaceid
          @Name = name
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Version = params['Version']
          @Type = params['Type']
          @Status = params['Status']
          @WorkspaceId = params['WorkspaceId']
          @Name = params['Name']
        end
      end

      # Sql Gateway返回Column类型
      class ResultColumn < TencentCloud::Common::AbstractModel
        # @param Name: 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param LogicalType: 本地类型描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogicalType: :class:`Tencentcloud::Oceanus.v20190422.models.LogicalType`
        # @param Comment: 备注
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String

        attr_accessor :Name, :LogicalType, :Comment

        def initialize(name=nil, logicaltype=nil, comment=nil)
          @Name = name
          @LogicalType = logicaltype
          @Comment = comment
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['LogicalType'].nil?
            @LogicalType = LogicalType.new
            @LogicalType.deserialize(params['LogicalType'])
          end
          @Comment = params['Comment']
        end
      end

      # Sql Gateway返回数据
      class ResultData < TencentCloud::Common::AbstractModel
        # @param Kind: 操作类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Kind: String
        # @param Fields: 结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Fields: Array

        attr_accessor :Kind, :Fields

        def initialize(kind=nil, fields=nil)
          @Kind = kind
          @Fields = fields
        end

        def deserialize(params)
          @Kind = params['Kind']
          @Fields = params['Fields']
        end
      end

      # 角色授权信息
      class RoleAuth < TencentCloud::Common::AbstractModel
        # @param AppId: 用户 AppID
        # @type AppId: Integer
        # @param WorkSpaceSerialId: 工作空间 SerialId
        # @type WorkSpaceSerialId: String
        # @param OwnerUin: 主账号 UIN
        # @type OwnerUin: String
        # @param CreatorUin: 创建者 UIN
        # @type CreatorUin: String
        # @param AuthSubAccountUin: 绑定授权的 UIN
        # @type AuthSubAccountUin: String
        # @param Permission: 对应 role表的id
        # @type Permission: Integer
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 最后一次操作时间
        # @type UpdateTime: String
        # @param Status: 2 启用 1 停用
        # @type Status: Integer
        # @param Id: id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param WorkSpaceId: 工作空间id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkSpaceId: Integer
        # @param RoleName: 权限名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RoleName: String

        attr_accessor :AppId, :WorkSpaceSerialId, :OwnerUin, :CreatorUin, :AuthSubAccountUin, :Permission, :CreateTime, :UpdateTime, :Status, :Id, :WorkSpaceId, :RoleName

        def initialize(appid=nil, workspaceserialid=nil, owneruin=nil, creatoruin=nil, authsubaccountuin=nil, permission=nil, createtime=nil, updatetime=nil, status=nil, id=nil, workspaceid=nil, rolename=nil)
          @AppId = appid
          @WorkSpaceSerialId = workspaceserialid
          @OwnerUin = owneruin
          @CreatorUin = creatoruin
          @AuthSubAccountUin = authsubaccountuin
          @Permission = permission
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @Id = id
          @WorkSpaceId = workspaceid
          @RoleName = rolename
        end

        def deserialize(params)
          @AppId = params['AppId']
          @WorkSpaceSerialId = params['WorkSpaceSerialId']
          @OwnerUin = params['OwnerUin']
          @CreatorUin = params['CreatorUin']
          @AuthSubAccountUin = params['AuthSubAccountUin']
          @Permission = params['Permission']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          @Id = params['Id']
          @WorkSpaceId = params['WorkSpaceId']
          @RoleName = params['RoleName']
        end
      end

      # 作业启动详情
      class RunJobDescription < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业Id</p>
        # @type JobId: String
        # @param RunType: <p>运行类型，1：启动，2：恢复</p>
        # @type RunType: Integer
        # @param StartMode: <p>兼容旧版 SQL 类型作业启动参数：指定数据源消费起始时间点（建议传值）<br>保证参数为 LATEST、EARLIEST、T+Timestamp （例:T1557394288000）</p>
        # @type StartMode: String
        # @param JobConfigVersion: <p>当前作业的某个版本<br>（不传默认为非草稿的作业版本）</p>
        # @type JobConfigVersion: Integer
        # @param SavepointPath: <p>Savepoint路径</p>
        # @type SavepointPath: String
        # @param SavepointId: <p>Savepoint的Id</p>
        # @type SavepointId: String
        # @param UseOldSystemConnector: <p>使用历史版本系统依赖</p>
        # @type UseOldSystemConnector: Boolean
        # @param CustomTimestamp: <p>自定义时间戳</p>
        # @type CustomTimestamp: Integer
        # @param KafkaScanMode: <p>timestamp; latest-offset;  earliest-offset; 任选一种</p>
        # @type KafkaScanMode: String
        # @param RuntimeVars: <p>变量</p>
        # @type RuntimeVars: Array

        attr_accessor :JobId, :RunType, :StartMode, :JobConfigVersion, :SavepointPath, :SavepointId, :UseOldSystemConnector, :CustomTimestamp, :KafkaScanMode, :RuntimeVars

        def initialize(jobid=nil, runtype=nil, startmode=nil, jobconfigversion=nil, savepointpath=nil, savepointid=nil, useoldsystemconnector=nil, customtimestamp=nil, kafkascanmode=nil, runtimevars=nil)
          @JobId = jobid
          @RunType = runtype
          @StartMode = startmode
          @JobConfigVersion = jobconfigversion
          @SavepointPath = savepointpath
          @SavepointId = savepointid
          @UseOldSystemConnector = useoldsystemconnector
          @CustomTimestamp = customtimestamp
          @KafkaScanMode = kafkascanmode
          @RuntimeVars = runtimevars
        end

        def deserialize(params)
          @JobId = params['JobId']
          @RunType = params['RunType']
          @StartMode = params['StartMode']
          @JobConfigVersion = params['JobConfigVersion']
          @SavepointPath = params['SavepointPath']
          @SavepointId = params['SavepointId']
          @UseOldSystemConnector = params['UseOldSystemConnector']
          @CustomTimestamp = params['CustomTimestamp']
          @KafkaScanMode = params['KafkaScanMode']
          unless params['RuntimeVars'].nil?
            @RuntimeVars = []
            params['RuntimeVars'].each do |i|
              runtimevar_tmp = RuntimeVar.new
              runtimevar_tmp.deserialize(i)
              @RuntimeVars << runtimevar_tmp
            end
          end
        end
      end

      # RunJobs请求参数结构体
      class RunJobsRequest < TencentCloud::Common::AbstractModel
        # @param RunJobDescriptions: <p>批量启动作业的描述信息</p>
        # @type RunJobDescriptions: Array
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String

        attr_accessor :RunJobDescriptions, :WorkSpaceId

        def initialize(runjobdescriptions=nil, workspaceid=nil)
          @RunJobDescriptions = runjobdescriptions
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          unless params['RunJobDescriptions'].nil?
            @RunJobDescriptions = []
            params['RunJobDescriptions'].each do |i|
              runjobdescription_tmp = RunJobDescription.new
              runjobdescription_tmp.deserialize(i)
              @RunJobDescriptions << runjobdescription_tmp
            end
          end
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # RunJobs返回参数结构体
      class RunJobsResponse < TencentCloud::Common::AbstractModel
        # @param JobRunningOrders: <p>作业启动的实例</p>
        # @type JobRunningOrders: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobRunningOrders, :RequestId

        def initialize(jobrunningorders=nil, requestid=nil)
          @JobRunningOrders = jobrunningorders
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['JobRunningOrders'].nil?
            @JobRunningOrders = []
            params['JobRunningOrders'].each do |i|
              jobrunningorder_tmp = JobRunningOrder.new
              jobrunningorder_tmp.deserialize(i)
              @JobRunningOrders << jobrunningorder_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # RunSqlGatewayStatement请求参数结构体
      class RunSqlGatewayStatementRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param Sql: <p>需要执行的sql，需要对其进行base64编译后传入</p>
        # @type Sql: String
        # @param SessionId: <p>Sql Gateway会话ID，可不填，如果不填则会自动创建一个会话ID，每个会话ID都有一个存活时间，测试环境为10分钟，线上默认是30分钟</p>
        # @type SessionId: String

        attr_accessor :ClusterId, :Sql, :SessionId

        def initialize(clusterid=nil, sql=nil, sessionid=nil)
          @ClusterId = clusterid
          @Sql = sql
          @SessionId = sessionid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Sql = params['Sql']
          @SessionId = params['SessionId']
        end
      end

      # RunSqlGatewayStatement返回参数结构体
      class RunSqlGatewayStatementResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMessage: <p>错误信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMessage: Array
        # @param SessionId: <p>会话id，若入参未传，则返回自动创建的会话id，若入参已经传递，则返回值与原传入值一致</p>
        # @type SessionId: String
        # @param OperationHandleId: <p>返回执行id，可以根据该执行id和会话id获取执行结果</p>
        # @type OperationHandleId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMessage, :SessionId, :OperationHandleId, :RequestId

        def initialize(errormessage=nil, sessionid=nil, operationhandleid=nil, requestid=nil)
          @ErrorMessage = errormessage
          @SessionId = sessionid
          @OperationHandleId = operationhandleid
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMessage = params['ErrorMessage']
          @SessionId = params['SessionId']
          @OperationHandleId = params['OperationHandleId']
          @RequestId = params['RequestId']
        end
      end

      # 该节点本次实际下发的变量列表
      class RuntimeVar < TencentCloud::Common::AbstractModel
        # @param Key: <p>变量key</p>
        # @type Key: String
        # @param Value: <p>变量value</p>
        # @type Value: String
        # @param Type: <p>变量type</p><p>枚举值：</p><ul><li>system： 系统变量</li><li>constant： 常亮</li><li>global： 全局变量</li></ul>
        # @type Type: String

        attr_accessor :Key, :Value, :Type

        def initialize(key=nil, value=nil, type=nil)
          @Key = key
          @Value = value
          @Type = type
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @Type = params['Type']
        end
      end

      # 描述Savepoint信息
      class Savepoint < TencentCloud::Common::AbstractModel
        # @param Id: <p>主键</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param VersionId: <p>版本号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionId: Integer
        # @param Status: <p>状态 1: Active; 2: Expired; 3: InProgress; 4: Failed; 5: Timeout</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: Integer
        # @param Path: <p>路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param Size: <p>大小</p><p>单位：Byte</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Size: Integer
        # @param RecordType: <p>快照类型 1: savepoint；2: checkpoint；3: cancelWithSavepoint</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecordType: Integer
        # @param JobRuntimeId: <p>运行作业实例的顺序 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobRuntimeId: Integer
        # @param Description: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Timeout: <p>固定超时时间</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timeout: Integer
        # @param SerialId: <p>快照 serialId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SerialId: String
        # @param TimeConsuming: <p>耗时</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeConsuming: Integer
        # @param PathStatus: <p>快照路径状态 1：可用；2：不可用；</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PathStatus: Integer
        # @param FlinkVersion: <p>Flink版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlinkVersion: String
        # @param IsIncremental: <p>CheckPoint是否增量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsIncremental: String
        # @param CheckpointSize: <p>checkpoint 大小</p><p>单位：Byte</p>
        # @type CheckpointSize: Integer

        attr_accessor :Id, :VersionId, :Status, :CreateTime, :UpdateTime, :Path, :Size, :RecordType, :JobRuntimeId, :Description, :Timeout, :SerialId, :TimeConsuming, :PathStatus, :FlinkVersion, :IsIncremental, :CheckpointSize

        def initialize(id=nil, versionid=nil, status=nil, createtime=nil, updatetime=nil, path=nil, size=nil, recordtype=nil, jobruntimeid=nil, description=nil, timeout=nil, serialid=nil, timeconsuming=nil, pathstatus=nil, flinkversion=nil, isincremental=nil, checkpointsize=nil)
          @Id = id
          @VersionId = versionid
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Path = path
          @Size = size
          @RecordType = recordtype
          @JobRuntimeId = jobruntimeid
          @Description = description
          @Timeout = timeout
          @SerialId = serialid
          @TimeConsuming = timeconsuming
          @PathStatus = pathstatus
          @FlinkVersion = flinkversion
          @IsIncremental = isincremental
          @CheckpointSize = checkpointsize
        end

        def deserialize(params)
          @Id = params['Id']
          @VersionId = params['VersionId']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Path = params['Path']
          @Size = params['Size']
          @RecordType = params['RecordType']
          @JobRuntimeId = params['JobRuntimeId']
          @Description = params['Description']
          @Timeout = params['Timeout']
          @SerialId = params['SerialId']
          @TimeConsuming = params['TimeConsuming']
          @PathStatus = params['PathStatus']
          @FlinkVersion = params['FlinkVersion']
          @IsIncremental = params['IsIncremental']
          @CheckpointSize = params['CheckpointSize']
        end
      end

      # ScaleOceanusCluster请求参数结构体
      class ScaleOceanusClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param NewCU: <p>集群的目标CU，需大于12CU，并且集群CU需要满足 12 + 7*n (n&gt;=0)</p>
        # @type NewCU: Integer
        # @param ScaleMode: <p>扩容集群或者缩容集群</p><p>枚举值：</p><ul><li>ScaleDown： 缩容集群</li><li>ScaleUp： 扩容集群</li></ul><p>默认值：ScaleUp</p>
        # @type ScaleMode: String

        attr_accessor :ClusterId, :NewCU, :ScaleMode

        def initialize(clusterid=nil, newcu=nil, scalemode=nil)
          @ClusterId = clusterid
          @NewCU = newcu
          @ScaleMode = scalemode
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @NewCU = params['NewCU']
          @ScaleMode = params['ScaleMode']
        end
      end

      # ScaleOceanusCluster返回参数结构体
      class ScaleOceanusClusterResponse < TencentCloud::Common::AbstractModel
        # @param TaskExecResult: <p>参数值success代表操作执行成功</p>
        # @type TaskExecResult: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskExecResult, :RequestId

        def initialize(taskexecresult=nil, requestid=nil)
          @TaskExecResult = taskexecresult
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskExecResult = params['TaskExecResult']
          @RequestId = params['RequestId']
        end
      end

      # session集群引用资源信息
      class SessionClusterRefItem < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 空间唯一标识
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param ResourceId: 资源唯一标识
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceId: String
        # @param Version: 版本号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: Integer
        # @param Type: 引用类型，0:用户资源
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer

        attr_accessor :WorkspaceId, :ResourceId, :Version, :Type

        def initialize(workspaceid=nil, resourceid=nil, version=nil, type=nil)
          @WorkspaceId = workspaceid
          @ResourceId = resourceid
          @Version = version
          @Type = type
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ResourceId = params['ResourceId']
          @Version = params['Version']
          @Type = params['Type']
        end
      end

      # setats类型
      class Setats < TencentCloud::Common::AbstractModel
        # @param SetatsSerialId: <p>setats serialId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SetatsSerialId: String
        # @param Status: <p>1  // 停止<br>2  // 运行中<br>3  // 初始化中<br>4  // 扩容中<br>5  // Warehoouse未配置<br>6  // Warehoouse配置中<br>7  // 重启中<br>-2 // 已删除(集群被销毁时更新为此状态)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param Warehouse: <p>setats warehouse</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Warehouse: :class:`Tencentcloud::Oceanus.v20190422.models.Warehouse`
        # @param MasterInfo: <p>setats master 机器规格</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MasterInfo: :class:`Tencentcloud::Oceanus.v20190422.models.SetatsCvmInfo`
        # @param WorkerInfo: <p>setats worker规格</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkerInfo: :class:`Tencentcloud::Oceanus.v20190422.models.SetatsCvmInfo`
        # @param Tags: <p>标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param AutoRenewFlag: <p>自动续费</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoRenewFlag: Integer
        # @param ExpireTime: <p>过期时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireTime: String
        # @param SecondsUntilExpiry: <p>过期时间 秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecondsUntilExpiry: String
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param ManagerUrl: <p>manager url</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ManagerUrl: String
        # @param IsolatedTime: <p>隔离时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsolatedTime: String
        # @param OwnerClusterGroupSerialId: <p>Setats集群自己的id</p>
        # @type OwnerClusterGroupSerialId: String
        # @param Type: <p>setats 集群类型</p>
        # @type Type: Integer
        # @param SetatsUiUrl: <p>Setats UI url</p>
        # @type SetatsUiUrl: String
        # @param ImageVersion: <p>setats镜像版本</p>
        # @type ImageVersion: String
        # @param WebUIType: <p>类型：0 公网，1 内网</p><p>枚举值：</p><ul><li>0： 公网</li><li>1： 内网</li></ul><p>默认值：0</p>
        # @type WebUIType: Integer
        # @param Name: <p>Setats集群名字</p>
        # @type Name: String
        # @param Remark: <p>Setats集群描述</p>
        # @type Remark: String
        # @param IsolationPolicyVersion: <p>集群隔离时间，0为7天，1为15天</p>
        # @type IsolationPolicyVersion: Integer
        # @param SecurityGroupIds: <p>安全组信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecurityGroupIds: Array
        # @param CCNs: <p>网络信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CCNs: Array
        # @param ClusterGroupSerialId: <p>挂靠的宿主集群</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterGroupSerialId: String

        attr_accessor :SetatsSerialId, :Status, :Warehouse, :MasterInfo, :WorkerInfo, :Tags, :AutoRenewFlag, :ExpireTime, :SecondsUntilExpiry, :CreateTime, :ManagerUrl, :IsolatedTime, :OwnerClusterGroupSerialId, :Type, :SetatsUiUrl, :ImageVersion, :WebUIType, :Name, :Remark, :IsolationPolicyVersion, :SecurityGroupIds, :CCNs, :ClusterGroupSerialId

        def initialize(setatsserialid=nil, status=nil, warehouse=nil, masterinfo=nil, workerinfo=nil, tags=nil, autorenewflag=nil, expiretime=nil, secondsuntilexpiry=nil, createtime=nil, managerurl=nil, isolatedtime=nil, ownerclustergroupserialid=nil, type=nil, setatsuiurl=nil, imageversion=nil, webuitype=nil, name=nil, remark=nil, isolationpolicyversion=nil, securitygroupids=nil, ccns=nil, clustergroupserialid=nil)
          @SetatsSerialId = setatsserialid
          @Status = status
          @Warehouse = warehouse
          @MasterInfo = masterinfo
          @WorkerInfo = workerinfo
          @Tags = tags
          @AutoRenewFlag = autorenewflag
          @ExpireTime = expiretime
          @SecondsUntilExpiry = secondsuntilexpiry
          @CreateTime = createtime
          @ManagerUrl = managerurl
          @IsolatedTime = isolatedtime
          @OwnerClusterGroupSerialId = ownerclustergroupserialid
          @Type = type
          @SetatsUiUrl = setatsuiurl
          @ImageVersion = imageversion
          @WebUIType = webuitype
          @Name = name
          @Remark = remark
          @IsolationPolicyVersion = isolationpolicyversion
          @SecurityGroupIds = securitygroupids
          @CCNs = ccns
          @ClusterGroupSerialId = clustergroupserialid
        end

        def deserialize(params)
          @SetatsSerialId = params['SetatsSerialId']
          @Status = params['Status']
          unless params['Warehouse'].nil?
            @Warehouse = Warehouse.new
            @Warehouse.deserialize(params['Warehouse'])
          end
          unless params['MasterInfo'].nil?
            @MasterInfo = SetatsCvmInfo.new
            @MasterInfo.deserialize(params['MasterInfo'])
          end
          unless params['WorkerInfo'].nil?
            @WorkerInfo = SetatsCvmInfo.new
            @WorkerInfo.deserialize(params['WorkerInfo'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @AutoRenewFlag = params['AutoRenewFlag']
          @ExpireTime = params['ExpireTime']
          @SecondsUntilExpiry = params['SecondsUntilExpiry']
          @CreateTime = params['CreateTime']
          @ManagerUrl = params['ManagerUrl']
          @IsolatedTime = params['IsolatedTime']
          @OwnerClusterGroupSerialId = params['OwnerClusterGroupSerialId']
          @Type = params['Type']
          @SetatsUiUrl = params['SetatsUiUrl']
          @ImageVersion = params['ImageVersion']
          @WebUIType = params['WebUIType']
          @Name = params['Name']
          @Remark = params['Remark']
          @IsolationPolicyVersion = params['IsolationPolicyVersion']
          @SecurityGroupIds = params['SecurityGroupIds']
          unless params['CCNs'].nil?
            @CCNs = []
            params['CCNs'].each do |i|
              ccn_tmp = CCN.new
              ccn_tmp.deserialize(i)
              @CCNs << ccn_tmp
            end
          end
          @ClusterGroupSerialId = params['ClusterGroupSerialId']
        end
      end

      # setats 机器规格
      class SetatsCvmInfo < TencentCloud::Common::AbstractModel
        # @param Cpu: setats机器cpu
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cpu: Float
        # @param Mem: setats机器内存
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mem: Float
        # @param DefaultParallelism: setats worker 并行度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultParallelism: Integer
        # @param Disk: setats 机器磁盘
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Disk: :class:`Tencentcloud::Oceanus.v20190422.models.SetatsDisk`

        attr_accessor :Cpu, :Mem, :DefaultParallelism, :Disk

        def initialize(cpu=nil, mem=nil, defaultparallelism=nil, disk=nil)
          @Cpu = cpu
          @Mem = mem
          @DefaultParallelism = defaultparallelism
          @Disk = disk
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @DefaultParallelism = params['DefaultParallelism']
          unless params['Disk'].nil?
            @Disk = SetatsDisk.new
            @Disk.deserialize(params['Disk'])
          end
        end
      end

      # setats disk
      class SetatsDisk < TencentCloud::Common::AbstractModel
        # @param DiskType: <p>磁盘类型<br>CLOUD_BSSD<br>CLOUD_SSD<br>CLOUD_HSSD<br>CLOUD_PREMIUM</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskType: String
        # @param DiskSize: <p>磁盘大小</p><p>单位：GB</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskSize: Integer

        attr_accessor :DiskType, :DiskSize

        def initialize(disktype=nil, disksize=nil)
          @DiskType = disktype
          @DiskSize = disksize
        end

        def deserialize(params)
          @DiskType = params['DiskType']
          @DiskSize = params['DiskSize']
        end
      end

      # 多可用区VPC
      class SlaveVpcDescriptions < TencentCloud::Common::AbstractModel
        # @param VpcId: <p>私有网络ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # @type SubnetId: String
        # @param AppId: <p>用户AppId</p>
        # @type AppId: Integer
        # @param OwnerUin: <p>用户UIN</p>
        # @type OwnerUin: String

        attr_accessor :VpcId, :SubnetId, :AppId, :OwnerUin

        def initialize(vpcid=nil, subnetid=nil, appid=nil, owneruin=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @AppId = appid
          @OwnerUin = owneruin
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @AppId = params['AppId']
          @OwnerUin = params['OwnerUin']
        end
      end

      # 多可用区支持备区域
      class SlaveZone < TencentCloud::Common::AbstractModel
        # @param VpcId: vpc
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: 子网
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param Zone: 区
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String

        attr_accessor :VpcId, :SubnetId, :Zone

        def initialize(vpcid=nil, subnetid=nil, zone=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @Zone = zone
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Zone = params['Zone']
        end
      end

      # SlotSharingGroup 描述
      class SlotSharingGroup < TencentCloud::Common::AbstractModel
        # @param Name: SlotSharingGroup的名字
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Spec: SlotSharingGroup的规格
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Spec: :class:`Tencentcloud::Oceanus.v20190422.models.SlotSharingGroupSpec`
        # @param Description: SlotSharingGroup的描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Configuration: SlotSharingGroup的配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Configuration: Array

        attr_accessor :Name, :Spec, :Description, :Configuration

        def initialize(name=nil, spec=nil, description=nil, configuration=nil)
          @Name = name
          @Spec = spec
          @Description = description
          @Configuration = configuration
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['Spec'].nil?
            @Spec = SlotSharingGroupSpec.new
            @Spec.deserialize(params['Spec'])
          end
          @Description = params['Description']
          unless params['Configuration'].nil?
            @Configuration = []
            params['Configuration'].each do |i|
              property_tmp = Property.new
              property_tmp.deserialize(i)
              @Configuration << property_tmp
            end
          end
        end
      end

      # SlotSharingGroup的规格描述
      class SlotSharingGroupSpec < TencentCloud::Common::AbstractModel
        # @param CPU: 适用的cpu
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CPU: Float
        # @param HeapMemory: 默认为b, 支持单位有 b, kb, mb, gb
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HeapMemory: String
        # @param OffHeapMemory: 默认为b, 支持单位有 b, kb, mb, gb
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OffHeapMemory: String
        # @param ManagedMemory: 默认为b, 支持单位有 b, kb, mb, gb
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ManagedMemory: String

        attr_accessor :CPU, :HeapMemory, :OffHeapMemory, :ManagedMemory

        def initialize(cpu=nil, heapmemory=nil, offheapmemory=nil, managedmemory=nil)
          @CPU = cpu
          @HeapMemory = heapmemory
          @OffHeapMemory = offheapmemory
          @ManagedMemory = managedmemory
        end

        def deserialize(params)
          @CPU = params['CPU']
          @HeapMemory = params['HeapMemory']
          @OffHeapMemory = params['OffHeapMemory']
          @ManagedMemory = params['ManagedMemory']
        end
      end

      # 对外接口访问信息
      class SqlGatewayEndpoint < TencentCloud::Common::AbstractModel
        # @param Type: <p>类型</p><p>枚举值：</p><ul><li>rest： rest</li><li>hiveserver2： hiveserver2</li><li>pg： pg</li></ul>
        # @type Type: String
        # @param Address: <p>地址</p>
        # @type Address: String
        # @param Enabled: <p>是否开启</p>
        # @type Enabled: Boolean
        # @param Extra: <p>其他信息</p>
        # @type Extra: String

        attr_accessor :Type, :Address, :Enabled, :Extra

        def initialize(type=nil, address=nil, enabled=nil, extra=nil)
          @Type = type
          @Address = address
          @Enabled = enabled
          @Extra = extra
        end

        def deserialize(params)
          @Type = params['Type']
          @Address = params['Address']
          @Enabled = params['Enabled']
          @Extra = params['Extra']
        end
      end

      # SqlGateway配置信息
      class SqlGatewayItem < TencentCloud::Common::AbstractModel
        # @param SerialId: <p>唯一标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SerialId: String
        # @param FlinkVersion: <p>Flink内核版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlinkVersion: String
        # @param Status: <p>状态，1.停止 2. 开启中 3. 开启 4. 开启失败 5. 停止中</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param CreatorUin: <p>创建人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorUin: String
        # @param ResourceRefs: <p>引用资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceRefs: Array
        # @param CuSpec: <p>Cu规格</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CuSpec: Float
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param Properties: <p>配置参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Properties: Array
        # @param Cpu: <p>Cpu</p>
        # @type Cpu: Float
        # @param Mem: <p>Mem</p>
        # @type Mem: Float
        # @param JdkVersion: <p>jdk版本</p>
        # @type JdkVersion: String
        # @param SessionClusterId: <p>session id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionClusterId: String
        # @param PgUser: <p>pg用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PgUser: String
        # @param Endpoints: <p>协议</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Endpoints: Array

        attr_accessor :SerialId, :FlinkVersion, :Status, :CreatorUin, :ResourceRefs, :CuSpec, :CreateTime, :UpdateTime, :Properties, :Cpu, :Mem, :JdkVersion, :SessionClusterId, :PgUser, :Endpoints

        def initialize(serialid=nil, flinkversion=nil, status=nil, creatoruin=nil, resourcerefs=nil, cuspec=nil, createtime=nil, updatetime=nil, properties=nil, cpu=nil, mem=nil, jdkversion=nil, sessionclusterid=nil, pguser=nil, endpoints=nil)
          @SerialId = serialid
          @FlinkVersion = flinkversion
          @Status = status
          @CreatorUin = creatoruin
          @ResourceRefs = resourcerefs
          @CuSpec = cuspec
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Properties = properties
          @Cpu = cpu
          @Mem = mem
          @JdkVersion = jdkversion
          @SessionClusterId = sessionclusterid
          @PgUser = pguser
          @Endpoints = endpoints
        end

        def deserialize(params)
          @SerialId = params['SerialId']
          @FlinkVersion = params['FlinkVersion']
          @Status = params['Status']
          @CreatorUin = params['CreatorUin']
          unless params['ResourceRefs'].nil?
            @ResourceRefs = []
            params['ResourceRefs'].each do |i|
              gatewayrefitem_tmp = GatewayRefItem.new
              gatewayrefitem_tmp.deserialize(i)
              @ResourceRefs << gatewayrefitem_tmp
            end
          end
          @CuSpec = params['CuSpec']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              property_tmp = Property.new
              property_tmp.deserialize(i)
              @Properties << property_tmp
            end
          end
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @JdkVersion = params['JdkVersion']
          @SessionClusterId = params['SessionClusterId']
          @PgUser = params['PgUser']
          unless params['Endpoints'].nil?
            @Endpoints = []
            params['Endpoints'].each do |i|
              sqlgatewayendpoint_tmp = SqlGatewayEndpoint.new
              sqlgatewayendpoint_tmp.deserialize(i)
              @Endpoints << sqlgatewayendpoint_tmp
            end
          end
        end
      end

      # Sql Gateway 返回Result结构类型
      class StatementResult < TencentCloud::Common::AbstractModel
        # @param Columns: 返回结果列
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Columns: Array
        # @param RowFormat: 格式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RowFormat: String
        # @param Data: 结果值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array

        attr_accessor :Columns, :RowFormat, :Data

        def initialize(columns=nil, rowformat=nil, data=nil)
          @Columns = columns
          @RowFormat = rowformat
          @Data = data
        end

        def deserialize(params)
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              resultcolumn_tmp = ResultColumn.new
              resultcolumn_tmp.deserialize(i)
              @Columns << resultcolumn_tmp
            end
          end
          @RowFormat = params['RowFormat']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              resultdata_tmp = ResultData.new
              resultdata_tmp.deserialize(i)
              @Data << resultdata_tmp
            end
          end
        end
      end

      # 停止作业的描述信息
      class StopJobDescription < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业Id</p>
        # @type JobId: String
        # @param StopType: <p>停止类型，1 停止 2 暂停</p>
        # @type StopType: Integer
        # @param JobInstanceSerialId: <p>实例id</p>
        # @type JobInstanceSerialId: String

        attr_accessor :JobId, :StopType, :JobInstanceSerialId

        def initialize(jobid=nil, stoptype=nil, jobinstanceserialid=nil)
          @JobId = jobid
          @StopType = stoptype
          @JobInstanceSerialId = jobinstanceserialid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @StopType = params['StopType']
          @JobInstanceSerialId = params['JobInstanceSerialId']
        end
      end

      # StopJobs请求参数结构体
      class StopJobsRequest < TencentCloud::Common::AbstractModel
        # @param StopJobDescriptions: 批量停止作业的描述信息
        # @type StopJobDescriptions: Array
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String

        attr_accessor :StopJobDescriptions, :WorkSpaceId

        def initialize(stopjobdescriptions=nil, workspaceid=nil)
          @StopJobDescriptions = stopjobdescriptions
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          unless params['StopJobDescriptions'].nil?
            @StopJobDescriptions = []
            params['StopJobDescriptions'].each do |i|
              stopjobdescription_tmp = StopJobDescription.new
              stopjobdescription_tmp.deserialize(i)
              @StopJobDescriptions << stopjobdescription_tmp
            end
          end
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # StopJobs返回参数结构体
      class StopJobsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 混合计费
      class SubEks < TencentCloud::Common::AbstractModel
        # @param SerialId: 集群id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SerialId: String
        # @param CuNum: cu数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CuNum: Integer
        # @param Status: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param StatusDesc: 状态描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StatusDesc: String
        # @param RunningCu: 运行cu
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningCu: Float
        # @param TotalCpu: 总的CPU
        # @type TotalCpu: Float
        # @param TotalMem: 总的内存
        # @type TotalMem: Float
        # @param RunningCpu: 运行的CPU
        # @type RunningCpu: Float
        # @param RunningMem: 运行的内存
        # @type RunningMem: Float

        attr_accessor :SerialId, :CuNum, :Status, :StatusDesc, :RunningCu, :TotalCpu, :TotalMem, :RunningCpu, :RunningMem

        def initialize(serialid=nil, cunum=nil, status=nil, statusdesc=nil, runningcu=nil, totalcpu=nil, totalmem=nil, runningcpu=nil, runningmem=nil)
          @SerialId = serialid
          @CuNum = cunum
          @Status = status
          @StatusDesc = statusdesc
          @RunningCu = runningcu
          @TotalCpu = totalcpu
          @TotalMem = totalmem
          @RunningCpu = runningcpu
          @RunningMem = runningmem
        end

        def deserialize(params)
          @SerialId = params['SerialId']
          @CuNum = params['CuNum']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @RunningCu = params['RunningCu']
          @TotalCpu = params['TotalCpu']
          @TotalMem = params['TotalMem']
          @RunningCpu = params['RunningCpu']
          @RunningMem = params['RunningMem']
        end
      end

      # 子目录信息
      class SubFolderInfo < TencentCloud::Common::AbstractModel
        # @param FolderId: folder id
        # @type FolderId: String
        # @param FolderName: folder name
        # @type FolderName: String

        attr_accessor :FolderId, :FolderName

        def initialize(folderid=nil, foldername=nil)
          @FolderId = folderid
          @FolderName = foldername
        end

        def deserialize(params)
          @FolderId = params['FolderId']
          @FolderName = params['FolderName']
        end
      end

      # 系统资源返回值
      class SystemResourceItem < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源ID
        # @type ResourceId: String
        # @param Name: 资源名称
        # @type Name: String
        # @param ResourceType: 资源类型。1 表示 JAR 包，目前只支持该值。
        # @type ResourceType: Integer
        # @param Remark: 资源备注
        # @type Remark: String
        # @param Region: 资源所属地域
        # @type Region: String
        # @param LatestResourceConfigVersion: 资源的最新版本
        # @type LatestResourceConfigVersion: Integer
        # @param SystemProvide: 1 是系统提供资源 2 用户提供CONNECTOR
        # @type SystemProvide: Integer

        attr_accessor :ResourceId, :Name, :ResourceType, :Remark, :Region, :LatestResourceConfigVersion, :SystemProvide

        def initialize(resourceid=nil, name=nil, resourcetype=nil, remark=nil, region=nil, latestresourceconfigversion=nil, systemprovide=nil)
          @ResourceId = resourceid
          @Name = name
          @ResourceType = resourcetype
          @Remark = remark
          @Region = region
          @LatestResourceConfigVersion = latestresourceconfigversion
          @SystemProvide = systemprovide
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Name = params['Name']
          @ResourceType = params['ResourceType']
          @Remark = params['Remark']
          @Region = params['Region']
          @LatestResourceConfigVersion = params['LatestResourceConfigVersion']
          @SystemProvide = params['SystemProvide']
        end
      end

      # 标签
      class Tag < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签键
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

      # {
      #   "Rate": "0.01",  ///如1%转换为0.01
      #   "Operator":  "1:OUT,2:IN_AND_OUT,3:IN"  ///如1%转换为0.01
      # }
      # Operator
      # 算子ID顺序配置，可以对每个算子配置IN、OUT、IN_AND_OUT三个值，分别表示采集输入数据、采集输出数据、同时采集输入和输出数据，配置示例:
      class TraceModeConfiguration < TencentCloud::Common::AbstractModel
        # @param Rate: 如1%转换为0.01
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rate: String
        # @param Operator: 按照算子ID顺序配置，可以对每个算子配置IN、OUT、IN_AND_OUT三个值，分别表示采集输入数据、采集输出数据、同时采集输入和输出数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operator: String

        attr_accessor :Rate, :Operator

        def initialize(rate=nil, operator=nil)
          @Rate = rate
          @Operator = operator
        end

        def deserialize(params)
          @Rate = params['Rate']
          @Operator = params['Operator']
        end
      end

      # 自定义树结构出参作业列表
      class TreeJobSets < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业Id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobId: String
        # @param Name: <p>作业名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param JobType: <p>作业类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobType: Integer
        # @param RunningCu: <p>作业占用资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningCu: Float
        # @param Status: <p>作业状态 启动或者停止或者暂停</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param ScalingType: <p>0:代表没开启调优任务，1:开启智能调优，2:代表定时调优</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScalingType: Integer
        # @param RunningCpu: <p>RunningCpu</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningCpu: Float
        # @param RunningMem: <p>RunningMem</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningMem: Float
        # @param DecodeSqlCode: <p>sql</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DecodeSqlCode: String
        # @param PublishedJobConfigId: <p>发布版本配置id</p>
        # @type PublishedJobConfigId: Integer
        # @param FolderPath: <p>完整的文件夹路径，仅在平铺模式下返回</p>
        # @type FolderPath: String

        attr_accessor :JobId, :Name, :JobType, :RunningCu, :Status, :ScalingType, :RunningCpu, :RunningMem, :DecodeSqlCode, :PublishedJobConfigId, :FolderPath

        def initialize(jobid=nil, name=nil, jobtype=nil, runningcu=nil, status=nil, scalingtype=nil, runningcpu=nil, runningmem=nil, decodesqlcode=nil, publishedjobconfigid=nil, folderpath=nil)
          @JobId = jobid
          @Name = name
          @JobType = jobtype
          @RunningCu = runningcu
          @Status = status
          @ScalingType = scalingtype
          @RunningCpu = runningcpu
          @RunningMem = runningmem
          @DecodeSqlCode = decodesqlcode
          @PublishedJobConfigId = publishedjobconfigid
          @FolderPath = folderpath
        end

        def deserialize(params)
          @JobId = params['JobId']
          @Name = params['Name']
          @JobType = params['JobType']
          @RunningCu = params['RunningCu']
          @Status = params['Status']
          @ScalingType = params['ScalingType']
          @RunningCpu = params['RunningCpu']
          @RunningMem = params['RunningMem']
          @DecodeSqlCode = params['DecodeSqlCode']
          @PublishedJobConfigId = params['PublishedJobConfigId']
          @FolderPath = params['FolderPath']
        end
      end

      # 树状结构资源对象
      class TreeResourceItem < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源ID
        # @type ResourceId: String
        # @param Name: 资源名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param ResourceType: 资源类型
        # @type ResourceType: Integer
        # @param Remark: 备注
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param FileName: 文件名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileName: String
        # @param FolderId: 目录ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FolderId: String
        # @param RefJobStatusCountSet: 分状态统计关联作业数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RefJobStatusCountSet: Array

        attr_accessor :ResourceId, :Name, :ResourceType, :Remark, :FileName, :FolderId, :RefJobStatusCountSet

        def initialize(resourceid=nil, name=nil, resourcetype=nil, remark=nil, filename=nil, folderid=nil, refjobstatuscountset=nil)
          @ResourceId = resourceid
          @Name = name
          @ResourceType = resourcetype
          @Remark = remark
          @FileName = filename
          @FolderId = folderid
          @RefJobStatusCountSet = refjobstatuscountset
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Name = params['Name']
          @ResourceType = params['ResourceType']
          @Remark = params['Remark']
          @FileName = params['FileName']
          @FolderId = params['FolderId']
          unless params['RefJobStatusCountSet'].nil?
            @RefJobStatusCountSet = []
            params['RefJobStatusCountSet'].each do |i|
              refjobstatuscountitem_tmp = RefJobStatusCountItem.new
              refjobstatuscountitem_tmp.deserialize(i)
              @RefJobStatusCountSet << refjobstatuscountitem_tmp
            end
          end
        end
      end

      # TriggerJobSavepoint请求参数结构体
      class TriggerJobSavepointRequest < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业 SerialId</p>
        # @type JobId: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String

        attr_accessor :JobId, :Description, :WorkSpaceId

        def initialize(jobid=nil, description=nil, workspaceid=nil)
          @JobId = jobid
          @Description = description
          @WorkSpaceId = workspaceid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @Description = params['Description']
          @WorkSpaceId = params['WorkSpaceId']
        end
      end

      # TriggerJobSavepoint返回参数结构体
      class TriggerJobSavepointResponse < TencentCloud::Common::AbstractModel
        # @param SavepointTrigger: <p>是否成功</p>
        # @type SavepointTrigger: Boolean
        # @param ErrorMsg: <p>错误消息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMsg: String
        # @param FinalSavepointPath: <p>快照路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinalSavepointPath: String
        # @param SavepointId: <p>快照 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SavepointId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SavepointTrigger, :ErrorMsg, :FinalSavepointPath, :SavepointId, :RequestId

        def initialize(savepointtrigger=nil, errormsg=nil, finalsavepointpath=nil, savepointid=nil, requestid=nil)
          @SavepointTrigger = savepointtrigger
          @ErrorMsg = errormsg
          @FinalSavepointPath = finalsavepointpath
          @SavepointId = savepointid
          @RequestId = requestid
        end

        def deserialize(params)
          @SavepointTrigger = params['SavepointTrigger']
          @ErrorMsg = params['ErrorMsg']
          @FinalSavepointPath = params['FinalSavepointPath']
          @SavepointId = params['SavepointId']
          @RequestId = params['RequestId']
        end
      end

      # 客户VPC描述信息，包含VpcId和SubnetId参数
      class VPCDescription < TencentCloud::Common::AbstractModel
        # @param VpcId: 私有网络ID
        # @type VpcId: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param AppId: 用户AppId
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param OwnerUin: 用户UIN
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerUin: String

        attr_accessor :VpcId, :SubnetId, :AppId, :OwnerUin

        def initialize(vpcid=nil, subnetid=nil, appid=nil, owneruin=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @AppId = appid
          @OwnerUin = owneruin
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @AppId = params['AppId']
          @OwnerUin = params['OwnerUin']
        end
      end

      # 变量信息列表
      class VariableItem < TencentCloud::Common::AbstractModel
        # @param SerialId: <p>变量id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SerialId: String
        # @param Name: <p>变量名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Value: <p>变量值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String
        # @param ValueType: <p>变量值类型</p><p>枚举值：</p><ul><li>0： 自定义变量</li><li>1： 凭据值</li></ul>
        # @type ValueType: Integer
        # @param SecretRegion: <p>凭据所在地域</p>
        # @type SecretRegion: String
        # @param SecretName: <p>凭据名称</p>
        # @type SecretName: String
        # @param SecretVersionId: <p>凭据版本</p>
        # @type SecretVersionId: String
        # @param Type: <p>变量值是否隐藏</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param Remark: <p>变量描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param CreateTime: <p>变量创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param CreatorUin: <p>变量创建人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorUin: String

        attr_accessor :SerialId, :Name, :Value, :ValueType, :SecretRegion, :SecretName, :SecretVersionId, :Type, :Remark, :CreateTime, :CreatorUin

        def initialize(serialid=nil, name=nil, value=nil, valuetype=nil, secretregion=nil, secretname=nil, secretversionid=nil, type=nil, remark=nil, createtime=nil, creatoruin=nil)
          @SerialId = serialid
          @Name = name
          @Value = value
          @ValueType = valuetype
          @SecretRegion = secretregion
          @SecretName = secretname
          @SecretVersionId = secretversionid
          @Type = type
          @Remark = remark
          @CreateTime = createtime
          @CreatorUin = creatoruin
        end

        def deserialize(params)
          @SerialId = params['SerialId']
          @Name = params['Name']
          @Value = params['Value']
          @ValueType = params['ValueType']
          @SecretRegion = params['SecretRegion']
          @SecretName = params['SecretName']
          @SecretVersionId = params['SecretVersionId']
          @Type = params['Type']
          @Remark = params['Remark']
          @CreateTime = params['CreateTime']
          @CreatorUin = params['CreatorUin']
        end
      end

      # Setats Warehouse结构
      class Warehouse < TencentCloud::Common::AbstractModel
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>0： 未开启</li><li>1： 开启中</li><li>2： 已开启</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param Location: <p>location</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Location: String
        # @param CatalogType: <p>catalog类型</p><p>枚举值：</p><ul><li>hadoop： hadoop catalog</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogType: String
        # @param Uri: <p>uri</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uri: String
        # @param WarehouseUrl: <p>warehouse url</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarehouseUrl: String
        # @param Authentication: <p>认证方式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Authentication: String
        # @param ResourceRefs: <p>资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceRefs: Array
        # @param HiveUri: <p>hive warehouse uri</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HiveUri: String
        # @param Properties: <p>高级参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Properties: Array
        # @param HiveCatalogType: <p>hive cata 类型</p>
        # @type HiveCatalogType: Integer
        # @param StorageSerialId: <p>流湖托管通serialId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageSerialId: String

        attr_accessor :Status, :Location, :CatalogType, :Uri, :WarehouseUrl, :Authentication, :ResourceRefs, :HiveUri, :Properties, :HiveCatalogType, :StorageSerialId

        def initialize(status=nil, location=nil, catalogtype=nil, uri=nil, warehouseurl=nil, authentication=nil, resourcerefs=nil, hiveuri=nil, properties=nil, hivecatalogtype=nil, storageserialid=nil)
          @Status = status
          @Location = location
          @CatalogType = catalogtype
          @Uri = uri
          @WarehouseUrl = warehouseurl
          @Authentication = authentication
          @ResourceRefs = resourcerefs
          @HiveUri = hiveuri
          @Properties = properties
          @HiveCatalogType = hivecatalogtype
          @StorageSerialId = storageserialid
        end

        def deserialize(params)
          @Status = params['Status']
          @Location = params['Location']
          @CatalogType = params['CatalogType']
          @Uri = params['Uri']
          @WarehouseUrl = params['WarehouseUrl']
          @Authentication = params['Authentication']
          unless params['ResourceRefs'].nil?
            @ResourceRefs = []
            params['ResourceRefs'].each do |i|
              resourcereflatest_tmp = ResourceRefLatest.new
              resourcereflatest_tmp.deserialize(i)
              @ResourceRefs << resourcereflatest_tmp
            end
          end
          @HiveUri = params['HiveUri']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              property_tmp = Property.new
              property_tmp.deserialize(i)
              @Properties << property_tmp
            end
          end
          @HiveCatalogType = params['HiveCatalogType']
          @StorageSerialId = params['StorageSerialId']
        end
      end

      # 空间和集群绑定关系
      class WorkSpaceClusterItem < TencentCloud::Common::AbstractModel
        # @param ClusterGroupId: 集群 ID
        # @type ClusterGroupId: Integer
        # @param ClusterGroupSerialId: 集群 SerialId
        # @type ClusterGroupSerialId: String
        # @param ClusterName: 集群名称
        # @type ClusterName: String
        # @param WorkSpaceId: 工作空间 SerialId
        # @type WorkSpaceId: String
        # @param WorkSpaceName: 工作空间名称
        # @type WorkSpaceName: String
        # @param Status: 绑定状态  2 绑定 1  解除绑定
        # @type Status: Integer
        # @param ProjectId: 项目ID
        # @type ProjectId: Integer
        # @param ProjectIdStr: 项目ID string类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectIdStr: String

        attr_accessor :ClusterGroupId, :ClusterGroupSerialId, :ClusterName, :WorkSpaceId, :WorkSpaceName, :Status, :ProjectId, :ProjectIdStr

        def initialize(clustergroupid=nil, clustergroupserialid=nil, clustername=nil, workspaceid=nil, workspacename=nil, status=nil, projectid=nil, projectidstr=nil)
          @ClusterGroupId = clustergroupid
          @ClusterGroupSerialId = clustergroupserialid
          @ClusterName = clustername
          @WorkSpaceId = workspaceid
          @WorkSpaceName = workspacename
          @Status = status
          @ProjectId = projectid
          @ProjectIdStr = projectidstr
        end

        def deserialize(params)
          @ClusterGroupId = params['ClusterGroupId']
          @ClusterGroupSerialId = params['ClusterGroupSerialId']
          @ClusterName = params['ClusterName']
          @WorkSpaceId = params['WorkSpaceId']
          @WorkSpaceName = params['WorkSpaceName']
          @Status = params['Status']
          @ProjectId = params['ProjectId']
          @ProjectIdStr = params['ProjectIdStr']
        end
      end

      # 工作空间详情
      class WorkSpaceSetItem < TencentCloud::Common::AbstractModel
        # @param SerialId: <p>工作空间 SerialId</p>
        # @type SerialId: String
        # @param AppId: <p>用户 APPID</p>
        # @type AppId: Integer
        # @param OwnerUin: <p>主账号 UIN</p>
        # @type OwnerUin: String
        # @param CreatorUin: <p>创建者 UIN</p>
        # @type CreatorUin: String
        # @param WorkSpaceName: <p>工作空间名称</p>
        # @type WorkSpaceName: String
        # @param Region: <p>区域</p>
        # @type Region: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Status: <p>1 未初始化 2 可用  -1 已删除</p>
        # @type Status: Integer
        # @param Description: <p>工作空间描述</p>
        # @type Description: String
        # @param ClusterGroupSetItem: <p>工作空间包含集群信息</p>
        # @type ClusterGroupSetItem: Array
        # @param RoleAuth: <p>工作空间角色的信息</p>
        # @type RoleAuth: Array
        # @param RoleAuthCount: <p>工作空间成员数量</p>
        # @type RoleAuthCount: Integer
        # @param WorkSpaceId: <p>工作空间 SerialId</p>
        # @type WorkSpaceId: String
        # @param JobsCount: <p>1</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobsCount: Integer
        # @param Tags: <p>空间标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array

        attr_accessor :SerialId, :AppId, :OwnerUin, :CreatorUin, :WorkSpaceName, :Region, :CreateTime, :UpdateTime, :Status, :Description, :ClusterGroupSetItem, :RoleAuth, :RoleAuthCount, :WorkSpaceId, :JobsCount, :Tags

        def initialize(serialid=nil, appid=nil, owneruin=nil, creatoruin=nil, workspacename=nil, region=nil, createtime=nil, updatetime=nil, status=nil, description=nil, clustergroupsetitem=nil, roleauth=nil, roleauthcount=nil, workspaceid=nil, jobscount=nil, tags=nil)
          @SerialId = serialid
          @AppId = appid
          @OwnerUin = owneruin
          @CreatorUin = creatoruin
          @WorkSpaceName = workspacename
          @Region = region
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @Description = description
          @ClusterGroupSetItem = clustergroupsetitem
          @RoleAuth = roleauth
          @RoleAuthCount = roleauthcount
          @WorkSpaceId = workspaceid
          @JobsCount = jobscount
          @Tags = tags
        end

        def deserialize(params)
          @SerialId = params['SerialId']
          @AppId = params['AppId']
          @OwnerUin = params['OwnerUin']
          @CreatorUin = params['CreatorUin']
          @WorkSpaceName = params['WorkSpaceName']
          @Region = params['Region']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          @Description = params['Description']
          unless params['ClusterGroupSetItem'].nil?
            @ClusterGroupSetItem = []
            params['ClusterGroupSetItem'].each do |i|
              clustergroupsetitem_tmp = ClusterGroupSetItem.new
              clustergroupsetitem_tmp.deserialize(i)
              @ClusterGroupSetItem << clustergroupsetitem_tmp
            end
          end
          unless params['RoleAuth'].nil?
            @RoleAuth = []
            params['RoleAuth'].each do |i|
              roleauth_tmp = RoleAuth.new
              roleauth_tmp.deserialize(i)
              @RoleAuth << roleauth_tmp
            end
          end
          @RoleAuthCount = params['RoleAuthCount']
          @WorkSpaceId = params['WorkSpaceId']
          @JobsCount = params['JobsCount']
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

    end
  end
end

