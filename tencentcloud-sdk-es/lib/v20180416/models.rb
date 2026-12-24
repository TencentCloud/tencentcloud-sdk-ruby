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
  module Es
    module V20180416
      # cvm 自动扩盘参数
      class AutoScaleDiskInfo < TencentCloud::Common::AbstractModel
        # @param NodeType: 节点类型 hotData,warmData
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeType: String
        # @param ScaleType: 0:百分比扩容;1:绝对值扩容
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScaleType: Integer
        # @param Threshold: 触发阈值,单位%,例如80%
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Threshold: Integer
        # @param Duration: 触发持续时间,单位分钟,例如60
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Duration: Integer
        # @param PercentSize: 每次扩容比例,单位%,例如20%
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PercentSize: Integer
        # @param FixSize: 绝对值扩容,单位GB,例如100GB
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FixSize: Integer
        # @param MaxSize: 扩容上限,单位GB,例如500GB
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxSize: Integer

        attr_accessor :NodeType, :ScaleType, :Threshold, :Duration, :PercentSize, :FixSize, :MaxSize

        def initialize(nodetype=nil, scaletype=nil, threshold=nil, duration=nil, percentsize=nil, fixsize=nil, maxsize=nil)
          @NodeType = nodetype
          @ScaleType = scaletype
          @Threshold = threshold
          @Duration = duration
          @PercentSize = percentsize
          @FixSize = fixsize
          @MaxSize = maxsize
        end

        def deserialize(params)
          @NodeType = params['NodeType']
          @ScaleType = params['ScaleType']
          @Threshold = params['Threshold']
          @Duration = params['Duration']
          @PercentSize = params['PercentSize']
          @FixSize = params['FixSize']
          @MaxSize = params['MaxSize']
        end
      end

      # 后备索引元数据字段
      class BackingIndexMetaField < TencentCloud::Common::AbstractModel
        # @param IndexName: <p>后备索引名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexName: String
        # @param IndexStatus: <p>后备索引状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexStatus: String
        # @param IndexStorage: <p>后备索引存储大小</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexStorage: Integer
        # @param IndexPhrase: <p>后备索引当前生命周期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexPhrase: String
        # @param IndexCreateTime: <p>后备索引创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexCreateTime: String
        # @param IndexUuid: <p>索引Uuid</p>
        # @type IndexUuid: String

        attr_accessor :IndexName, :IndexStatus, :IndexStorage, :IndexPhrase, :IndexCreateTime, :IndexUuid

        def initialize(indexname=nil, indexstatus=nil, indexstorage=nil, indexphrase=nil, indexcreatetime=nil, indexuuid=nil)
          @IndexName = indexname
          @IndexStatus = indexstatus
          @IndexStorage = indexstorage
          @IndexPhrase = indexphrase
          @IndexCreateTime = indexcreatetime
          @IndexUuid = indexuuid
        end

        def deserialize(params)
          @IndexName = params['IndexName']
          @IndexStatus = params['IndexStatus']
          @IndexStorage = params['IndexStorage']
          @IndexPhrase = params['IndexPhrase']
          @IndexCreateTime = params['IndexCreateTime']
          @IndexUuid = params['IndexUuid']
        end
      end

      # 批量索引操作的逐项结果，用于 DeleteIndex（批量删除）和 ModifyIndexStatus（批量关闭/打开索引）的返回值。
      class BatchIndexResult < TencentCloud::Common::AbstractModel
        # @param IndexName: <p>索引名</p>
        # @type IndexName: String
        # @param Success: <p>该项是否成功</p>
        # @type Success: Boolean
        # @param ErrCode: <p>失败时的错误码，成功时不返回</p>
        # @type ErrCode: Integer
        # @param ErrMsg: <p>失败时的错误信息，成功时不返回</p>
        # @type ErrMsg: String

        attr_accessor :IndexName, :Success, :ErrCode, :ErrMsg

        def initialize(indexname=nil, success=nil, errcode=nil, errmsg=nil)
          @IndexName = indexname
          @Success = success
          @ErrCode = errcode
          @ErrMsg = errmsg
        end

        def deserialize(params)
          @IndexName = params['IndexName']
          @Success = params['Success']
          @ErrCode = params['ErrCode']
          @ErrMsg = params['ErrMsg']
        end
      end

      # CheckMigrateIndexMetaData请求参数结构体
      class CheckMigrateIndexMetaDataRequest < TencentCloud::Common::AbstractModel
        # @param ServerlessId: 索引 id
        # @type ServerlessId: String
        # @param Snapshot: 快照名
        # @type Snapshot: String
        # @param CosBucket: Cos桶名
        # @type CosBucket: String
        # @param BasePath: BasePath路径
        # @type BasePath: String
        # @param ClusterInstanceId: 云上集群名
        # @type ClusterInstanceId: String
        # @param CommonIndexArr: 普通索引名列表
        # @type CommonIndexArr: Array
        # @param DataStreamArr: 自治索引名列表
        # @type DataStreamArr: Array

        attr_accessor :ServerlessId, :Snapshot, :CosBucket, :BasePath, :ClusterInstanceId, :CommonIndexArr, :DataStreamArr

        def initialize(serverlessid=nil, snapshot=nil, cosbucket=nil, basepath=nil, clusterinstanceid=nil, commonindexarr=nil, datastreamarr=nil)
          @ServerlessId = serverlessid
          @Snapshot = snapshot
          @CosBucket = cosbucket
          @BasePath = basepath
          @ClusterInstanceId = clusterinstanceid
          @CommonIndexArr = commonindexarr
          @DataStreamArr = datastreamarr
        end

        def deserialize(params)
          @ServerlessId = params['ServerlessId']
          @Snapshot = params['Snapshot']
          @CosBucket = params['CosBucket']
          @BasePath = params['BasePath']
          @ClusterInstanceId = params['ClusterInstanceId']
          @CommonIndexArr = params['CommonIndexArr']
          @DataStreamArr = params['DataStreamArr']
        end
      end

      # CheckMigrateIndexMetaData返回参数结构体
      class CheckMigrateIndexMetaDataResponse < TencentCloud::Common::AbstractModel
        # @param MappingTimeFieldCheckFailedIndexArr: 不存在于目标索引时间字段相同的字段
        # @type MappingTimeFieldCheckFailedIndexArr: Array
        # @param MappingTimeTypeCheckFailedIndexArr: @timestamp不为date类型，与目标索引时间字段冲突
        # @type MappingTimeTypeCheckFailedIndexArr: Array
        # @param SettingCheckFailedIndexArr: 索引的创建时间不在 serverless的存储周期内
        # @type SettingCheckFailedIndexArr: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MappingTimeFieldCheckFailedIndexArr, :MappingTimeTypeCheckFailedIndexArr, :SettingCheckFailedIndexArr, :RequestId

        def initialize(mappingtimefieldcheckfailedindexarr=nil, mappingtimetypecheckfailedindexarr=nil, settingcheckfailedindexarr=nil, requestid=nil)
          @MappingTimeFieldCheckFailedIndexArr = mappingtimefieldcheckfailedindexarr
          @MappingTimeTypeCheckFailedIndexArr = mappingtimetypecheckfailedindexarr
          @SettingCheckFailedIndexArr = settingcheckfailedindexarr
          @RequestId = requestid
        end

        def deserialize(params)
          @MappingTimeFieldCheckFailedIndexArr = params['MappingTimeFieldCheckFailedIndexArr']
          @MappingTimeTypeCheckFailedIndexArr = params['MappingTimeTypeCheckFailedIndexArr']
          @SettingCheckFailedIndexArr = params['SettingCheckFailedIndexArr']
          @RequestId = params['RequestId']
        end
      end

      # CheckUpdateInstance请求参数结构体
      class CheckUpdateInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param NodeNum: 已废弃，请使用NodeInfoList
        # 变配后的节点个数（2-50个）
        # @type NodeNum: Integer
        # @param NodeType: 已废弃，请使用NodeInfoList
        # 变配后的节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE64：16核64G</li>
        # @type NodeType: String
        # @param DiskSize: 已废弃，请使用NodeInfoList
        # 变配后的磁盘大小（单位GB）
        # @type DiskSize: Integer
        # @param MasterNodeNum: 已废弃，请使用NodeInfoList
        # 变配后的专用主节点个数（仅支持3个和5个）
        # @type MasterNodeNum: Integer
        # @param MasterNodeType: 已废弃，请使用NodeInfoList
        # 变配后的专用主节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE64：16核64G</li>
        # @type MasterNodeType: String
        # @param NodeInfoList: 节点信息列表，可以只传递要更新的节点及其对应的规格信息。支持的操作包括<li>修改一种节点的个数</li><li>修改一种节点的节点规格及磁盘大小</li><li>增加一种节点类型（需要同时指定该节点的类型，个数，规格，磁盘等信息）</li>上述操作一次只能进行一种，且磁盘类型不支持修改
        # @type NodeInfoList: Array
        # @param ForceRestart: 更新配置时是否强制重启<li>true强制重启</li><li>false不强制重启</li>默认值为false
        # @type ForceRestart: Boolean
        # @param ScaleType: 0: 蓝绿变更方式扩容，集群不重启 （默认） 1: 磁盘解挂载扩容，集群滚动重启
        # @type ScaleType: Integer
        # @param MultiZoneInfo: 多可用区部署
        # @type MultiZoneInfo: Array
        # @param WebNodeTypeInfo: 可视化节点配置
        # @type WebNodeTypeInfo: :class:`Tencentcloud::Es.v20180416.models.WebNodeTypeInfo`
        # @param CosBackup: COS自动备份信息
        # @type CosBackup: :class:`Tencentcloud::Es.v20180416.models.CosBackup`
        # @param ReadWriteMode: 读写分离模式：-1-不开启，1-本地读写分离，2-远端读写分离
        # @type ReadWriteMode: Integer

        attr_accessor :InstanceId, :NodeNum, :NodeType, :DiskSize, :MasterNodeNum, :MasterNodeType, :NodeInfoList, :ForceRestart, :ScaleType, :MultiZoneInfo, :WebNodeTypeInfo, :CosBackup, :ReadWriteMode

        def initialize(instanceid=nil, nodenum=nil, nodetype=nil, disksize=nil, masternodenum=nil, masternodetype=nil, nodeinfolist=nil, forcerestart=nil, scaletype=nil, multizoneinfo=nil, webnodetypeinfo=nil, cosbackup=nil, readwritemode=nil)
          @InstanceId = instanceid
          @NodeNum = nodenum
          @NodeType = nodetype
          @DiskSize = disksize
          @MasterNodeNum = masternodenum
          @MasterNodeType = masternodetype
          @NodeInfoList = nodeinfolist
          @ForceRestart = forcerestart
          @ScaleType = scaletype
          @MultiZoneInfo = multizoneinfo
          @WebNodeTypeInfo = webnodetypeinfo
          @CosBackup = cosbackup
          @ReadWriteMode = readwritemode
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @NodeNum = params['NodeNum']
          @NodeType = params['NodeType']
          @DiskSize = params['DiskSize']
          @MasterNodeNum = params['MasterNodeNum']
          @MasterNodeType = params['MasterNodeType']
          unless params['NodeInfoList'].nil?
            @NodeInfoList = []
            params['NodeInfoList'].each do |i|
              nodeinfo_tmp = NodeInfo.new
              nodeinfo_tmp.deserialize(i)
              @NodeInfoList << nodeinfo_tmp
            end
          end
          @ForceRestart = params['ForceRestart']
          @ScaleType = params['ScaleType']
          unless params['MultiZoneInfo'].nil?
            @MultiZoneInfo = []
            params['MultiZoneInfo'].each do |i|
              zonedetail_tmp = ZoneDetail.new
              zonedetail_tmp.deserialize(i)
              @MultiZoneInfo << zonedetail_tmp
            end
          end
          unless params['WebNodeTypeInfo'].nil?
            @WebNodeTypeInfo = WebNodeTypeInfo.new
            @WebNodeTypeInfo.deserialize(params['WebNodeTypeInfo'])
          end
          unless params['CosBackup'].nil?
            @CosBackup = CosBackup.new
            @CosBackup.deserialize(params['CosBackup'])
          end
          @ReadWriteMode = params['ReadWriteMode']
        end
      end

      # CheckUpdateInstance返回参数结构体
      class CheckUpdateInstanceResponse < TencentCloud::Common::AbstractModel
        # @param AllowUpdate: 是否允许变配操作
        # @type AllowUpdate: Boolean
        # @param ErrMsg: 不允许变配的原因
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrMsg: String
        # @param NeedSetShards: 是否需要设置分片迁移并发相关参数
        # @type NeedSetShards: Boolean
        # @param EnableScheduleRecoverGroupTask: 是否需要开启置放群组异步任务
        # @type EnableScheduleRecoverGroupTask: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AllowUpdate, :ErrMsg, :NeedSetShards, :EnableScheduleRecoverGroupTask, :RequestId

        def initialize(allowupdate=nil, errmsg=nil, needsetshards=nil, enableschedulerecovergrouptask=nil, requestid=nil)
          @AllowUpdate = allowupdate
          @ErrMsg = errmsg
          @NeedSetShards = needsetshards
          @EnableScheduleRecoverGroupTask = enableschedulerecovergrouptask
          @RequestId = requestid
        end

        def deserialize(params)
          @AllowUpdate = params['AllowUpdate']
          @ErrMsg = params['ErrMsg']
          @NeedSetShards = params['NeedSetShards']
          @EnableScheduleRecoverGroupTask = params['EnableScheduleRecoverGroupTask']
          @RequestId = params['RequestId']
        end
      end

      # 集群维度视图数据
      class ClusterView < TencentCloud::Common::AbstractModel
        # @param Health: 集群健康状态
        # @type Health: Float
        # @param Visible: 集群是否可见
        # @type Visible: Float
        # @param Break: 集群是否熔断
        # @type Break: Float
        # @param AvgDiskUsage: 平均磁盘使用率
        # @type AvgDiskUsage: Float
        # @param AvgMemUsage: 平均内存使用率
        # @type AvgMemUsage: Float
        # @param AvgCpuUsage: 平均cpu使用率
        # @type AvgCpuUsage: Float
        # @param TotalDiskSize: 集群总存储大小
        # @type TotalDiskSize: Integer
        # @param TargetNodeTypes: 客户端请求节点
        # @type TargetNodeTypes: Array
        # @param NodeNum: 在线节点数
        # @type NodeNum: Integer
        # @param TotalNodeNum: 总节点数
        # @type TotalNodeNum: Integer
        # @param DataNodeNum: 数据节点数
        # @type DataNodeNum: Integer
        # @param IndexNum: 索引数
        # @type IndexNum: Integer
        # @param DocNum: 文档数
        # @type DocNum: Integer
        # @param DiskUsedInBytes: 磁盘已使用字节数
        # @type DiskUsedInBytes: Integer
        # @param ShardNum: 分片个数
        # @type ShardNum: Integer
        # @param PrimaryShardNum: 主分片个数
        # @type PrimaryShardNum: Integer
        # @param RelocatingShardNum: 迁移中的分片个数
        # @type RelocatingShardNum: Integer
        # @param InitializingShardNum: 初始化中的分片个数
        # @type InitializingShardNum: Integer
        # @param UnassignedShardNum: 未分配的分片个数
        # @type UnassignedShardNum: Integer
        # @param TotalCosStorage: 企业版COS存储容量大小，单位GB
        # @type TotalCosStorage: Integer
        # @param SearchableSnapshotCosBucket: 企业版集群可搜索快照cos存放的bucket名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SearchableSnapshotCosBucket: String
        # @param SearchableSnapshotCosAppId: 企业版集群可搜索快照cos所属appid
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SearchableSnapshotCosAppId: String

        attr_accessor :Health, :Visible, :Break, :AvgDiskUsage, :AvgMemUsage, :AvgCpuUsage, :TotalDiskSize, :TargetNodeTypes, :NodeNum, :TotalNodeNum, :DataNodeNum, :IndexNum, :DocNum, :DiskUsedInBytes, :ShardNum, :PrimaryShardNum, :RelocatingShardNum, :InitializingShardNum, :UnassignedShardNum, :TotalCosStorage, :SearchableSnapshotCosBucket, :SearchableSnapshotCosAppId

        def initialize(health=nil, visible=nil, _break=nil, avgdiskusage=nil, avgmemusage=nil, avgcpuusage=nil, totaldisksize=nil, targetnodetypes=nil, nodenum=nil, totalnodenum=nil, datanodenum=nil, indexnum=nil, docnum=nil, diskusedinbytes=nil, shardnum=nil, primaryshardnum=nil, relocatingshardnum=nil, initializingshardnum=nil, unassignedshardnum=nil, totalcosstorage=nil, searchablesnapshotcosbucket=nil, searchablesnapshotcosappid=nil)
          @Health = health
          @Visible = visible
          @Break = _break
          @AvgDiskUsage = avgdiskusage
          @AvgMemUsage = avgmemusage
          @AvgCpuUsage = avgcpuusage
          @TotalDiskSize = totaldisksize
          @TargetNodeTypes = targetnodetypes
          @NodeNum = nodenum
          @TotalNodeNum = totalnodenum
          @DataNodeNum = datanodenum
          @IndexNum = indexnum
          @DocNum = docnum
          @DiskUsedInBytes = diskusedinbytes
          @ShardNum = shardnum
          @PrimaryShardNum = primaryshardnum
          @RelocatingShardNum = relocatingshardnum
          @InitializingShardNum = initializingshardnum
          @UnassignedShardNum = unassignedshardnum
          @TotalCosStorage = totalcosstorage
          @SearchableSnapshotCosBucket = searchablesnapshotcosbucket
          @SearchableSnapshotCosAppId = searchablesnapshotcosappid
        end

        def deserialize(params)
          @Health = params['Health']
          @Visible = params['Visible']
          @Break = params['Break']
          @AvgDiskUsage = params['AvgDiskUsage']
          @AvgMemUsage = params['AvgMemUsage']
          @AvgCpuUsage = params['AvgCpuUsage']
          @TotalDiskSize = params['TotalDiskSize']
          @TargetNodeTypes = params['TargetNodeTypes']
          @NodeNum = params['NodeNum']
          @TotalNodeNum = params['TotalNodeNum']
          @DataNodeNum = params['DataNodeNum']
          @IndexNum = params['IndexNum']
          @DocNum = params['DocNum']
          @DiskUsedInBytes = params['DiskUsedInBytes']
          @ShardNum = params['ShardNum']
          @PrimaryShardNum = params['PrimaryShardNum']
          @RelocatingShardNum = params['RelocatingShardNum']
          @InitializingShardNum = params['InitializingShardNum']
          @UnassignedShardNum = params['UnassignedShardNum']
          @TotalCosStorage = params['TotalCosStorage']
          @SearchableSnapshotCosBucket = params['SearchableSnapshotCosBucket']
          @SearchableSnapshotCosAppId = params['SearchableSnapshotCosAppId']
        end
      end

      # 采集器配置项
      class CollectorConfigInfo < TencentCloud::Common::AbstractModel
        # @param FileName: 采集器的主配置文件名，如filebeat.yml，metricbeat.yml等
        # @type FileName: String
        # @param FileContent: 采集器的主配置文件内容
        # @type FileContent: String

        attr_accessor :FileName, :FileContent

        def initialize(filename=nil, filecontent=nil)
          @FileName = filename
          @FileContent = filecontent
        end

        def deserialize(params)
          @FileName = params['FileName']
          @FileContent = params['FileContent']
        end
      end

      # 采集器输出的实例信息
      class CollectorOutputInstance < TencentCloud::Common::AbstractModel
        # @param Type: <p>采集器输出的实例类型（支持elasticsearch、logstash）</p>
        # @type Type: String
        # @param InstanceId: <p>采集器输出的实例ID</p>
        # @type InstanceId: String
        # @param ESUserName: <p>采集器输出到的ES实例的用户名</p>
        # @type ESUserName: String
        # @param ESUserPasswd: <p>采集器输出到的ES实例的密码</p>
        # @type ESUserPasswd: String
        # @param EnableMonitoring: <p>采集器输出到ES实例时，是否开启监控（1为开启，0为不开启，默认为0）</p>
        # @type EnableMonitoring: Integer
        # @param EnableDashboard: <p>采集器输出到ES实例时，是否开启自动在kibana中生成Dashboard（1为开启，0为不开启，默认为0）</p>
        # @type EnableDashboard: Integer
        # @param KafkaEndpoint: <p>Ckafka实例的vip</p>
        # @type KafkaEndpoint: String
        # @param KafkaTopic: <p>Ckafka实例中的Topic</p>
        # @type KafkaTopic: String
        # @param KafkaVersion: <p>Ckafka实例的版本号</p>
        # @type KafkaVersion: String
        # @param SesTopicId: <p>topic id</p>
        # @type SesTopicId: String
        # @param SesTopicName: <p>topic name</p>
        # @type SesTopicName: String
        # @param SesTopicAddress: <p>topic address</p>
        # @type SesTopicAddress: String
        # @param SesTopicUserName: <p>/</p>
        # @type SesTopicUserName: String
        # @param SesTopicPasswd: <p>/</p>
        # @type SesTopicPasswd: String
        # @param LogstashListenPort: <p>/</p>
        # @type LogstashListenPort: Integer
        # @param SesSpaceId: <p>serverless 的 spaceid</p>
        # @type SesSpaceId: String

        attr_accessor :Type, :InstanceId, :ESUserName, :ESUserPasswd, :EnableMonitoring, :EnableDashboard, :KafkaEndpoint, :KafkaTopic, :KafkaVersion, :SesTopicId, :SesTopicName, :SesTopicAddress, :SesTopicUserName, :SesTopicPasswd, :LogstashListenPort, :SesSpaceId

        def initialize(type=nil, instanceid=nil, esusername=nil, esuserpasswd=nil, enablemonitoring=nil, enabledashboard=nil, kafkaendpoint=nil, kafkatopic=nil, kafkaversion=nil, sestopicid=nil, sestopicname=nil, sestopicaddress=nil, sestopicusername=nil, sestopicpasswd=nil, logstashlistenport=nil, sesspaceid=nil)
          @Type = type
          @InstanceId = instanceid
          @ESUserName = esusername
          @ESUserPasswd = esuserpasswd
          @EnableMonitoring = enablemonitoring
          @EnableDashboard = enabledashboard
          @KafkaEndpoint = kafkaendpoint
          @KafkaTopic = kafkatopic
          @KafkaVersion = kafkaversion
          @SesTopicId = sestopicid
          @SesTopicName = sestopicname
          @SesTopicAddress = sestopicaddress
          @SesTopicUserName = sestopicusername
          @SesTopicPasswd = sestopicpasswd
          @LogstashListenPort = logstashlistenport
          @SesSpaceId = sesspaceid
        end

        def deserialize(params)
          @Type = params['Type']
          @InstanceId = params['InstanceId']
          @ESUserName = params['ESUserName']
          @ESUserPasswd = params['ESUserPasswd']
          @EnableMonitoring = params['EnableMonitoring']
          @EnableDashboard = params['EnableDashboard']
          @KafkaEndpoint = params['KafkaEndpoint']
          @KafkaTopic = params['KafkaTopic']
          @KafkaVersion = params['KafkaVersion']
          @SesTopicId = params['SesTopicId']
          @SesTopicName = params['SesTopicName']
          @SesTopicAddress = params['SesTopicAddress']
          @SesTopicUserName = params['SesTopicUserName']
          @SesTopicPasswd = params['SesTopicPasswd']
          @LogstashListenPort = params['LogstashListenPort']
          @SesSpaceId = params['SesSpaceId']
        end
      end

      # 容器日志采集配置
      class CollectorTarget < TencentCloud::Common::AbstractModel
        # @param TargetName: <p>采集配置名称</p>
        # @type TargetName: String
        # @param Namespaces: <p>命名空间列表，包括Include包含和Exclude不包含选项，两者都为空时等同于全部命名空间(包含当前所有的以及未来创建的)。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespaces: :class:`Tencentcloud::Es.v20180416.models.Namespaces`
        # @param PodLabels: <p>Pod标签列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodLabels: Array
        # @param ContainerName: <p>容器名称，支持小写字母、数字、连接符-、下划线_，最多支持63个字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContainerName: String
        # @param IndexPrefix: <p>ES索引名称前缀，如果当前采集配置下的容器日志输出到ES集群，则使用该字段作为ES索引名称的前缀，支持大小写字母、数字、连接符-、下划线_，最多支持50个字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexPrefix: String
        # @param LogFilters: <p>日志内容过滤，以逗号分隔，支持大小写字母、数字、连接符-、下划线_以及逗号，最多支持50个字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogFilters: String
        # @param ConfigContent: <p>高级配置，可自定义采集规则，最多支持2048个字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigContent: String
        # @param KafkaTopic: <p>Ckafka实例的Topic</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KafkaTopic: String
        # @param IndexAlias: <p>ES索引名称，如果当前采集配置下的容器日志输出到ES集群，则使用该字段作为ES索引名称，支持大小写字母、数字、连接符-、下划线_，最多支持50个字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexAlias: String
        # @param InputType: <p>/</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputType: String
        # @param InputPath: <p>日志采集host路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputPath: String
        # @param InputsTailFiles: <p>inputs.tail_files</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputsTailFiles: Boolean
        # @param InputsMultiLineEnabled: <p>开关inputs.multitline</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputsMultiLineEnabled: Boolean
        # @param InputsMultiLineType: <p>inputs.multiline.type</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputsMultiLineType: String
        # @param InputsMultiLinePattern: <p>inputs.multiline.pattern</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputsMultiLinePattern: String
        # @param InputsMultiLineNegate: <p>inputs.multiline.negate</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputsMultiLineNegate: Boolean
        # @param InputsMultiLineMatch: <p>inputs.multiline.match</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputsMultiLineMatch: String
        # @param TkeCollectType: <p>按空间采集时 tke 的采集类型，默认为 container，支持 container、filestream</p>
        # @type TkeCollectType: String

        attr_accessor :TargetName, :Namespaces, :PodLabels, :ContainerName, :IndexPrefix, :LogFilters, :ConfigContent, :KafkaTopic, :IndexAlias, :InputType, :InputPath, :InputsTailFiles, :InputsMultiLineEnabled, :InputsMultiLineType, :InputsMultiLinePattern, :InputsMultiLineNegate, :InputsMultiLineMatch, :TkeCollectType

        def initialize(targetname=nil, namespaces=nil, podlabels=nil, containername=nil, indexprefix=nil, logfilters=nil, configcontent=nil, kafkatopic=nil, indexalias=nil, inputtype=nil, inputpath=nil, inputstailfiles=nil, inputsmultilineenabled=nil, inputsmultilinetype=nil, inputsmultilinepattern=nil, inputsmultilinenegate=nil, inputsmultilinematch=nil, tkecollecttype=nil)
          @TargetName = targetname
          @Namespaces = namespaces
          @PodLabels = podlabels
          @ContainerName = containername
          @IndexPrefix = indexprefix
          @LogFilters = logfilters
          @ConfigContent = configcontent
          @KafkaTopic = kafkatopic
          @IndexAlias = indexalias
          @InputType = inputtype
          @InputPath = inputpath
          @InputsTailFiles = inputstailfiles
          @InputsMultiLineEnabled = inputsmultilineenabled
          @InputsMultiLineType = inputsmultilinetype
          @InputsMultiLinePattern = inputsmultilinepattern
          @InputsMultiLineNegate = inputsmultilinenegate
          @InputsMultiLineMatch = inputsmultilinematch
          @TkeCollectType = tkecollecttype
        end

        def deserialize(params)
          @TargetName = params['TargetName']
          unless params['Namespaces'].nil?
            @Namespaces = Namespaces.new
            @Namespaces.deserialize(params['Namespaces'])
          end
          unless params['PodLabels'].nil?
            @PodLabels = []
            params['PodLabels'].each do |i|
              podlabel_tmp = PodLabel.new
              podlabel_tmp.deserialize(i)
              @PodLabels << podlabel_tmp
            end
          end
          @ContainerName = params['ContainerName']
          @IndexPrefix = params['IndexPrefix']
          @LogFilters = params['LogFilters']
          @ConfigContent = params['ConfigContent']
          @KafkaTopic = params['KafkaTopic']
          @IndexAlias = params['IndexAlias']
          @InputType = params['InputType']
          @InputPath = params['InputPath']
          @InputsTailFiles = params['InputsTailFiles']
          @InputsMultiLineEnabled = params['InputsMultiLineEnabled']
          @InputsMultiLineType = params['InputsMultiLineType']
          @InputsMultiLinePattern = params['InputsMultiLinePattern']
          @InputsMultiLineNegate = params['InputsMultiLineNegate']
          @InputsMultiLineMatch = params['InputsMultiLineMatch']
          @TkeCollectType = params['TkeCollectType']
        end
      end

      # 普通索引信息列表
      class CommonIndexInfo < TencentCloud::Common::AbstractModel
        # @param IndexName: 普通索引名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexName: String
        # @param IsShardComplete: 分片状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsShardComplete: Integer

        attr_accessor :IndexName, :IsShardComplete

        def initialize(indexname=nil, isshardcomplete=nil)
          @IndexName = indexname
          @IsShardComplete = isshardcomplete
        end

        def deserialize(params)
          @IndexName = params['IndexName']
          @IsShardComplete = params['IsShardComplete']
        end
      end

      # ES cos自动备份信息
      class CosBackup < TencentCloud::Common::AbstractModel
        # @param IsAutoBackup: <p>是否开启cos自动备份</p>
        # @type IsAutoBackup: Boolean
        # @param BackupTime: <p>自动备份执行时间（精确到小时）, e.g. &quot;22:00&quot;</p>
        # @type BackupTime: String
        # @param SnapshotName: <p>备份快照前缀</p>
        # @type SnapshotName: String
        # @param EsRepositoryType: <p>0 腾讯云仓库; 1 客户仓库</p>
        # @type EsRepositoryType: Integer
        # @param PaasEsRepository: <p>托管快照仓库名称</p>
        # @type PaasEsRepository: String
        # @param UserEsRepository: <p>客户快照仓库名称</p>
        # @type UserEsRepository: String
        # @param CosBasePath: <p>cos存储文件夹目录</p>
        # @type CosBasePath: String
        # @param StorageDuration: <p>快照存储周期 单位天</p>
        # @type StorageDuration: Integer
        # @param AutoBackupInterval: <p>自动备份频率单位小时</p>
        # @type AutoBackupInterval: Integer
        # @param CosRetention: <p>备份锁定 0 不锁定; 1 锁定</p>
        # @type CosRetention: Integer
        # @param RetainUntilDate: <p>锁定截止日期 2022-12-10T08:34:48.000Z</p>
        # @type RetainUntilDate: String
        # @param RetentionGraceTime: <p>锁定宽限期</p>
        # @type RetentionGraceTime: Integer
        # @param RemoteCos: <p>跨地域备份 0 不跨地域; 1 跨地域</p>
        # @type RemoteCos: Integer
        # @param RemoteCosRegion: <p>跨地域备份地域名称 ap-guangzhou</p>
        # @type RemoteCosRegion: String
        # @param StrategyName: <p>策略名称</p>
        # @type StrategyName: String
        # @param Indices: <p>备份索引列表，如果不填表示备份所有索引</p>
        # @type Indices: String
        # @param MultiAz: <p>cos多AZ备份 0 单AZ; 1 多AZ</p>
        # @type MultiAz: Integer
        # @param MaxSnapshotPerSec: <p>每节点写入仓库的最大速度 max_snapshot_bytes_per_sec, 默认40m</p>
        # @type MaxSnapshotPerSec: String
        # @param MaxRestorePerSec: <p>每节点读取仓库的最大速度 max_restore_bytes_per_sec, 710前默认40m, 710及以后默认无限制</p>
        # @type MaxRestorePerSec: String
        # @param CreateTime: <p>策略创建时间</p>
        # @type CreateTime: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String

        attr_accessor :IsAutoBackup, :BackupTime, :SnapshotName, :EsRepositoryType, :PaasEsRepository, :UserEsRepository, :CosBasePath, :StorageDuration, :AutoBackupInterval, :CosRetention, :RetainUntilDate, :RetentionGraceTime, :RemoteCos, :RemoteCosRegion, :StrategyName, :Indices, :MultiAz, :MaxSnapshotPerSec, :MaxRestorePerSec, :CreateTime, :InstanceId

        def initialize(isautobackup=nil, backuptime=nil, snapshotname=nil, esrepositorytype=nil, paasesrepository=nil, useresrepository=nil, cosbasepath=nil, storageduration=nil, autobackupinterval=nil, cosretention=nil, retainuntildate=nil, retentiongracetime=nil, remotecos=nil, remotecosregion=nil, strategyname=nil, indices=nil, multiaz=nil, maxsnapshotpersec=nil, maxrestorepersec=nil, createtime=nil, instanceid=nil)
          @IsAutoBackup = isautobackup
          @BackupTime = backuptime
          @SnapshotName = snapshotname
          @EsRepositoryType = esrepositorytype
          @PaasEsRepository = paasesrepository
          @UserEsRepository = useresrepository
          @CosBasePath = cosbasepath
          @StorageDuration = storageduration
          @AutoBackupInterval = autobackupinterval
          @CosRetention = cosretention
          @RetainUntilDate = retainuntildate
          @RetentionGraceTime = retentiongracetime
          @RemoteCos = remotecos
          @RemoteCosRegion = remotecosregion
          @StrategyName = strategyname
          @Indices = indices
          @MultiAz = multiaz
          @MaxSnapshotPerSec = maxsnapshotpersec
          @MaxRestorePerSec = maxrestorepersec
          @CreateTime = createtime
          @InstanceId = instanceid
        end

        def deserialize(params)
          @IsAutoBackup = params['IsAutoBackup']
          @BackupTime = params['BackupTime']
          @SnapshotName = params['SnapshotName']
          @EsRepositoryType = params['EsRepositoryType']
          @PaasEsRepository = params['PaasEsRepository']
          @UserEsRepository = params['UserEsRepository']
          @CosBasePath = params['CosBasePath']
          @StorageDuration = params['StorageDuration']
          @AutoBackupInterval = params['AutoBackupInterval']
          @CosRetention = params['CosRetention']
          @RetainUntilDate = params['RetainUntilDate']
          @RetentionGraceTime = params['RetentionGraceTime']
          @RemoteCos = params['RemoteCos']
          @RemoteCosRegion = params['RemoteCosRegion']
          @StrategyName = params['StrategyName']
          @Indices = params['Indices']
          @MultiAz = params['MultiAz']
          @MaxSnapshotPerSec = params['MaxSnapshotPerSec']
          @MaxRestorePerSec = params['MaxRestorePerSec']
          @CreateTime = params['CreateTime']
          @InstanceId = params['InstanceId']
        end
      end

      # 无
      class CosSnapShotInfo < TencentCloud::Common::AbstractModel
        # @param CosBucket: cos 桶名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosBucket: String
        # @param BasePath: base path
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BasePath: String
        # @param SnapshotName: 快照名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SnapshotName: String
        # @param State: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String
        # @param Version: 快照版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param CommonIndexArr: 普通[{"DataStreamName":"ilm-history-5","Is索引信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CommonIndexArr: Array
        # @param DataStreamArr: 自治索引信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataStreamArr: Array

        attr_accessor :CosBucket, :BasePath, :SnapshotName, :State, :Version, :CommonIndexArr, :DataStreamArr

        def initialize(cosbucket=nil, basepath=nil, snapshotname=nil, state=nil, version=nil, commonindexarr=nil, datastreamarr=nil)
          @CosBucket = cosbucket
          @BasePath = basepath
          @SnapshotName = snapshotname
          @State = state
          @Version = version
          @CommonIndexArr = commonindexarr
          @DataStreamArr = datastreamarr
        end

        def deserialize(params)
          @CosBucket = params['CosBucket']
          @BasePath = params['BasePath']
          @SnapshotName = params['SnapshotName']
          @State = params['State']
          @Version = params['Version']
          unless params['CommonIndexArr'].nil?
            @CommonIndexArr = []
            params['CommonIndexArr'].each do |i|
              commonindexinfo_tmp = CommonIndexInfo.new
              commonindexinfo_tmp.deserialize(i)
              @CommonIndexArr << commonindexinfo_tmp
            end
          end
          unless params['DataStreamArr'].nil?
            @DataStreamArr = []
            params['DataStreamArr'].each do |i|
              datastreaminfo_tmp = DataStreamInfo.new
              datastreaminfo_tmp.deserialize(i)
              @DataStreamArr << datastreaminfo_tmp
            end
          end
        end
      end

      # CreateAutoBackUpStrategy请求参数结构体
      class CreateAutoBackUpStrategyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例名称
        # @type InstanceId: String
        # @param CosBackup: 策略信息
        # @type CosBackup: :class:`Tencentcloud::Es.v20180416.models.CosBackup`

        attr_accessor :InstanceId, :CosBackup

        def initialize(instanceid=nil, cosbackup=nil)
          @InstanceId = instanceid
          @CosBackup = cosbackup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['CosBackup'].nil?
            @CosBackup = CosBackup.new
            @CosBackup.deserialize(params['CosBackup'])
          end
        end
      end

      # CreateAutoBackUpStrategy返回参数结构体
      class CreateAutoBackUpStrategyResponse < TencentCloud::Common::AbstractModel
        # @param Status: true 成功; false 失败
        # @type Status: Boolean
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

      # CreateClusterSnapshot请求参数结构体
      class CreateClusterSnapshotRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例名称</p>
        # @type InstanceId: String
        # @param SnapshotName: <p>快照名称</p>
        # @type SnapshotName: String
        # @param Indices: <p>索引名称</p>
        # @type Indices: String
        # @param EsRepositoryType: <p>0 腾讯云仓库; 1 客户仓库</p>
        # @type EsRepositoryType: Integer
        # @param UserEsRepository: <p>客户快照仓库名称</p>
        # @type UserEsRepository: String
        # @param StorageDuration: <p>快照存储周期 单位天，范围[0, INF), 如果没有设置则默认7天</p>
        # @type StorageDuration: Integer
        # @param CosRetention: <p>备份锁定 0 不锁定; 1 锁定</p>
        # @type CosRetention: Integer
        # @param RetainUntilDate: <p>锁定截止日期 2022-12-10T08:34:48.000Z</p>
        # @type RetainUntilDate: String
        # @param RetentionGraceTime: <p>锁定宽限期,单位天</p>
        # @type RetentionGraceTime: Integer
        # @param RemoteCos: <p>跨地域备份 0 不跨地域; 1 跨地域</p>
        # @type RemoteCos: Integer
        # @param RemoteCosRegion: <p>跨地域备份地域名称 ap-guangzhou</p>
        # @type RemoteCosRegion: String
        # @param MultiAz: <p>cos多AZ备份 0 单AZ; 1 多AZ</p>
        # @type MultiAz: Integer
        # @param MaxSnapshotPerSec: <p>快照创建速率（单位mb）</p>
        # @type MaxSnapshotPerSec: String

        attr_accessor :InstanceId, :SnapshotName, :Indices, :EsRepositoryType, :UserEsRepository, :StorageDuration, :CosRetention, :RetainUntilDate, :RetentionGraceTime, :RemoteCos, :RemoteCosRegion, :MultiAz, :MaxSnapshotPerSec

        def initialize(instanceid=nil, snapshotname=nil, indices=nil, esrepositorytype=nil, useresrepository=nil, storageduration=nil, cosretention=nil, retainuntildate=nil, retentiongracetime=nil, remotecos=nil, remotecosregion=nil, multiaz=nil, maxsnapshotpersec=nil)
          @InstanceId = instanceid
          @SnapshotName = snapshotname
          @Indices = indices
          @EsRepositoryType = esrepositorytype
          @UserEsRepository = useresrepository
          @StorageDuration = storageduration
          @CosRetention = cosretention
          @RetainUntilDate = retainuntildate
          @RetentionGraceTime = retentiongracetime
          @RemoteCos = remotecos
          @RemoteCosRegion = remotecosregion
          @MultiAz = multiaz
          @MaxSnapshotPerSec = maxsnapshotpersec
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SnapshotName = params['SnapshotName']
          @Indices = params['Indices']
          @EsRepositoryType = params['EsRepositoryType']
          @UserEsRepository = params['UserEsRepository']
          @StorageDuration = params['StorageDuration']
          @CosRetention = params['CosRetention']
          @RetainUntilDate = params['RetainUntilDate']
          @RetentionGraceTime = params['RetentionGraceTime']
          @RemoteCos = params['RemoteCos']
          @RemoteCosRegion = params['RemoteCosRegion']
          @MultiAz = params['MultiAz']
          @MaxSnapshotPerSec = params['MaxSnapshotPerSec']
        end
      end

      # CreateClusterSnapshot返回参数结构体
      class CreateClusterSnapshotResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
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

      # CreateCollector请求参数结构体
      class CreateCollectorRequest < TencentCloud::Common::AbstractModel
        # @param CollectorName: 采集器名称（1-50 个英文、汉字、数字、连接线-或下划线_）
        # @type CollectorName: String
        # @param CollectorVersion: 采集器版本（支持"6.8.15"、"7.10.2"）
        # @type CollectorVersion: String
        # @param CollectorType: 采集器类型（支持filebeat、metricbeat、heartbeat、auditbeat、packetbeat）
        # @type CollectorType: String
        # @param OutputInstance: 采集器输出的ES实例信息
        # @type OutputInstance: :class:`Tencentcloud::Es.v20180416.models.CollectorOutputInstance`
        # @param CollectorConfigs: 采集器配置
        # @type CollectorConfigs: Array
        # @param CVMInstanceIds: 采集器下发的CVM实例ID列表
        # @type CVMInstanceIds: Array
        # @param TargetType: 采集目标类型，CVM或者TKE
        # @type TargetType: String
        # @param ContainerClusterId: 容器集群ID，采集目标为TKE时必填
        # @type ContainerClusterId: String
        # @param CollectorTargets: 采集器配置，采集目标为TKE时必填
        # @type CollectorTargets: Array
        # @param TagList: 标签信息
        # @type TagList: Array

        attr_accessor :CollectorName, :CollectorVersion, :CollectorType, :OutputInstance, :CollectorConfigs, :CVMInstanceIds, :TargetType, :ContainerClusterId, :CollectorTargets, :TagList

        def initialize(collectorname=nil, collectorversion=nil, collectortype=nil, outputinstance=nil, collectorconfigs=nil, cvminstanceids=nil, targettype=nil, containerclusterid=nil, collectortargets=nil, taglist=nil)
          @CollectorName = collectorname
          @CollectorVersion = collectorversion
          @CollectorType = collectortype
          @OutputInstance = outputinstance
          @CollectorConfigs = collectorconfigs
          @CVMInstanceIds = cvminstanceids
          @TargetType = targettype
          @ContainerClusterId = containerclusterid
          @CollectorTargets = collectortargets
          @TagList = taglist
        end

        def deserialize(params)
          @CollectorName = params['CollectorName']
          @CollectorVersion = params['CollectorVersion']
          @CollectorType = params['CollectorType']
          unless params['OutputInstance'].nil?
            @OutputInstance = CollectorOutputInstance.new
            @OutputInstance.deserialize(params['OutputInstance'])
          end
          unless params['CollectorConfigs'].nil?
            @CollectorConfigs = []
            params['CollectorConfigs'].each do |i|
              collectorconfiginfo_tmp = CollectorConfigInfo.new
              collectorconfiginfo_tmp.deserialize(i)
              @CollectorConfigs << collectorconfiginfo_tmp
            end
          end
          @CVMInstanceIds = params['CVMInstanceIds']
          @TargetType = params['TargetType']
          @ContainerClusterId = params['ContainerClusterId']
          unless params['CollectorTargets'].nil?
            @CollectorTargets = []
            params['CollectorTargets'].each do |i|
              collectortarget_tmp = CollectorTarget.new
              collectortarget_tmp.deserialize(i)
              @CollectorTargets << collectortarget_tmp
            end
          end
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
        end
      end

      # CreateCollector返回参数结构体
      class CreateCollectorResponse < TencentCloud::Common::AbstractModel
        # @param CollectorId: 采集器ID
        # @type CollectorId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CollectorId, :RequestId

        def initialize(collectorid=nil, requestid=nil)
          @CollectorId = collectorid
          @RequestId = requestid
        end

        def deserialize(params)
          @CollectorId = params['CollectorId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCosMigrateToServerlessInstance请求参数结构体
      class CreateCosMigrateToServerlessInstanceRequest < TencentCloud::Common::AbstractModel
        # @param Snapshot: 快照名
        # @type Snapshot: String
        # @param ServerlessId: 索引 id
        # @type ServerlessId: String
        # @param CosBucket: cos 桶名
        # @type CosBucket: String
        # @param BasePath: BasePath 路径
        # @type BasePath: String
        # @param ClusterInstanceId: 云上集群 id
        # @type ClusterInstanceId: String
        # @param CommonIndexArr: 待迁移普通索引名列表
        # @type CommonIndexArr: Array
        # @param DataStreamArr: 待迁移自治索引名列表
        # @type DataStreamArr: Array

        attr_accessor :Snapshot, :ServerlessId, :CosBucket, :BasePath, :ClusterInstanceId, :CommonIndexArr, :DataStreamArr

        def initialize(snapshot=nil, serverlessid=nil, cosbucket=nil, basepath=nil, clusterinstanceid=nil, commonindexarr=nil, datastreamarr=nil)
          @Snapshot = snapshot
          @ServerlessId = serverlessid
          @CosBucket = cosbucket
          @BasePath = basepath
          @ClusterInstanceId = clusterinstanceid
          @CommonIndexArr = commonindexarr
          @DataStreamArr = datastreamarr
        end

        def deserialize(params)
          @Snapshot = params['Snapshot']
          @ServerlessId = params['ServerlessId']
          @CosBucket = params['CosBucket']
          @BasePath = params['BasePath']
          @ClusterInstanceId = params['ClusterInstanceId']
          @CommonIndexArr = params['CommonIndexArr']
          @DataStreamArr = params['DataStreamArr']
        end
      end

      # CreateCosMigrateToServerlessInstance返回参数结构体
      class CreateCosMigrateToServerlessInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 迁移 taskid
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

      # CreateIndex请求参数结构体
      class CreateIndexRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES集群ID
        # @type InstanceId: String
        # @param IndexType: 创建的索引类型。auto：自治索引；normal：普通索引
        # @type IndexType: String
        # @param IndexName: 创建的索引名
        # @type IndexName: String
        # @param IndexMetaJson: 【必填】创建的索引元数据JSON，如mappings、settings
        # @type IndexMetaJson: String
        # @param Username: 集群访问用户名
        # @type Username: String
        # @param Password: 集群访问密码
        # @type Password: String

        attr_accessor :InstanceId, :IndexType, :IndexName, :IndexMetaJson, :Username, :Password

        def initialize(instanceid=nil, indextype=nil, indexname=nil, indexmetajson=nil, username=nil, password=nil)
          @InstanceId = instanceid
          @IndexType = indextype
          @IndexName = indexname
          @IndexMetaJson = indexmetajson
          @Username = username
          @Password = password
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @IndexType = params['IndexType']
          @IndexName = params['IndexName']
          @IndexMetaJson = params['IndexMetaJson']
          @Username = params['Username']
          @Password = params['Password']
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

      # CreateInstance请求参数结构体
      class CreateInstanceRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param EsVersion: <p>实例版本（支持&quot;5.6.4&quot;、&quot;6.4.3&quot;、&quot;6.8.2&quot;、&quot;7.5.1&quot;、&quot;7.10.1&quot;）</p>
        # @type EsVersion: String
        # @param VpcId: <p>私有网络ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # @type SubnetId: String
        # @param Password: <p>访问密码（密码需8到16位，至少包括两项（[a-z,A-Z],[0-9]和[-!@#$%&amp;^*+=_:;,.?]的特殊符号）</p>
        # @type Password: String
        # @param InstanceName: <p>实例名称（1-50 个英文、汉字、数字、连接线-或下划线_）</p>
        # @type InstanceName: String
        # @param NodeNum: <p>已废弃请使用NodeInfoList<br>节点数量（2-50个）</p>
        # @type NodeNum: Integer
        # @param ChargeType: <p>计费类型<li>PREPAID：预付费，即包年包月</li><li>POSTPAID_BY_HOUR：按小时后付费</li>默认值POSTPAID_BY_HOUR</p>
        # @type ChargeType: String
        # @param ChargePeriod: <p>包年包月购买时长（单位由参数TimeUnit决定）</p>
        # @type ChargePeriod: Integer
        # @param RenewFlag: <p>自动续费标识<li>RENEW_FLAG_AUTO：自动续费</li><li>RENEW_FLAG_MANUAL：不自动续费，用户手动续费</li>ChargeType为PREPAID时需要设置，如不传递该参数，普通用户默认不自动续费，SVIP用户自动续费</p>
        # @type RenewFlag: String
        # @param NodeType: <p>已废弃请使用NodeInfoList<br>节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li></p>
        # @type NodeType: String
        # @param DiskType: <p>已废弃请使用NodeInfoList<br>节点磁盘类型<li>CLOUD_SSD：SSD云硬盘</li><li>CLOUD_PREMIUM：高性能云硬盘</li><li> CLOUD_HSSD：增强型SSD云硬盘</li><li> CLOUD_BSSD：通用型SSD云硬盘</li>默认值CLOUD_SSD</p>
        # @type DiskType: String
        # @param DiskSize: <p>已废弃请使用NodeInfoList<br>节点磁盘容量（单位GB）</p>
        # @type DiskSize: Integer
        # @param TimeUnit: <p>计费时长单位（ChargeType为PREPAID时需要设置，默认值为“m”，表示月，当前只支持“m”）</p>
        # @type TimeUnit: String
        # @param AutoVoucher: <p>是否自动使用代金券<li>0：不自动使用</li><li>1：自动使用</li>默认值0</p>
        # @type AutoVoucher: Integer
        # @param VoucherIds: <p>代金券ID列表（目前仅支持指定一张代金券）</p>
        # @type VoucherIds: Array
        # @param EnableDedicatedMaster: <p>已废弃请使用NodeInfoList<br>是否创建专用主节点<li>true：开启专用主节点</li><li>false：不开启专用主节点</li>默认值false</p>
        # @type EnableDedicatedMaster: Boolean
        # @param MasterNodeNum: <p>已废弃请使用NodeInfoList<br>专用主节点个数（只支持3个和5个，EnableDedicatedMaster为true时该值必传）</p>
        # @type MasterNodeNum: Integer
        # @param MasterNodeType: <p>已废弃请使用NodeInfoList<br>专用主节点类型（EnableDedicatedMaster为true时必传）<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li></p>
        # @type MasterNodeType: String
        # @param MasterNodeDiskSize: <p>已废弃请使用NodeInfoList<br>专用主节点磁盘大小（单位GB，非必传，若传递则必须为50，暂不支持自定义）</p>
        # @type MasterNodeDiskSize: Integer
        # @param ClusterNameInConf: <p>集群配置文件中的ClusterName（系统默认配置为实例ID，暂不支持自定义）</p>
        # @type ClusterNameInConf: String
        # @param DeployMode: <p>集群部署方式<li>0：单可用区部署</li><li>1：多可用区部署，北京、上海、上海金融、广州、南京、香港、新加坡、法兰克福（白名单控制）</li>默认为0</p>
        # @type DeployMode: Integer
        # @param MultiZoneInfo: <p>多可用区部署时可用区的详细信息(DeployMode为1时必传)</p>
        # @type MultiZoneInfo: Array
        # @param LicenseType: <p>License类型<li>oss：开源版</li><li>basic：基础版</li><li>platinum：白金版</li>默认值platinum</p>
        # @type LicenseType: String
        # @param NodeInfoList: <p>节点信息列表， 用于描述集群各类节点的规格信息如节点类型，节点个数，节点规格，磁盘类型，磁盘大小等</p>
        # @type NodeInfoList: Array
        # @param TagList: <p>节点标签信息列表</p>
        # @type TagList: Array
        # @param BasicSecurityType: <p>6.8（及以上版本）基础版是否开启xpack security认证<li>1：不开启</li><li>2：开启</li></p>
        # @type BasicSecurityType: Integer
        # @param SceneType: <p>场景化模板类型 0：不启用 1：通用 2：日志 3：搜索</p>
        # @type SceneType: Integer
        # @param WebNodeTypeInfo: <p>可视化节点配置</p>
        # @type WebNodeTypeInfo: :class:`Tencentcloud::Es.v20180416.models.WebNodeTypeInfo`
        # @param Protocol: <p>创建https集群，默认是http</p>
        # @type Protocol: String
        # @param OperationDuration: <p>可维护时间段</p>
        # @type OperationDuration: :class:`Tencentcloud::Es.v20180416.models.OperationDuration`
        # @param EnableHybridStorage: <p>是否开启存算分离</p>
        # @type EnableHybridStorage: Boolean
        # @param DiskEnhance: <p>硬盘额外性能</p>
        # @type DiskEnhance: Integer
        # @param EnableDiagnose: <p>是否开启智能巡检</p>
        # @type EnableDiagnose: Boolean
        # @param EnableCosBackup: <p>是否开启自动备份</p>
        # @type EnableCosBackup: Boolean
        # @param CdcId: <p>cdcId，使用cdc子网时传递</p>
        # @type CdcId: String
        # @param DisasterRecoverGroupAffinity: <p>置放群组亲和度，范围[0,10]，0表示不开启</p>
        # @type DisasterRecoverGroupAffinity: Integer
        # @param SubProductCode: <p>子产品ID枚举值： 开源版：&quot;sp_es_io2&quot;， 基础版：&quot;sp_es_basic&quot;，白金版：&quot;sp_es_platinum&quot;，企业版：&quot;sp_es_enterprise&quot;，CDC白金版：&quot;sp_es_cdc_platinum&quot;，日志增强版：&quot;sp_es_enlogging&quot;，tsearch：&quot;sp_tsearch_io2&quot;，logstash：&quot;sp_es_logstash&quot; ，可以为空，为空的时候后台取LicenseType映射该字段</p>
        # @type SubProductCode: String
        # @param ReadWriteMode: <p>读写分离模式：0-不开启，1-本地读写分离，2-远端读写分离</p>
        # @type ReadWriteMode: Integer
        # @param EnableScheduleRecoverGroup: <p>置放群组是否开启异步任务</p>
        # @type EnableScheduleRecoverGroup: Boolean
        # @param EnableScheduleOperationDuration: <p>置放群组开启异步任务的可维护时间段</p>
        # @type EnableScheduleOperationDuration: :class:`Tencentcloud::Es.v20180416.models.EnableScheduleOperationDuration`
        # @param AutoScaleDiskInfoList: <p>自动扩盘参数列表</p>
        # @type AutoScaleDiskInfoList: Array
        # @param EnableKibanaPublicAccess: <p>是否开启kibana公网访问，不传默认开启</p>
        # @type EnableKibanaPublicAccess: String
        # @param AlarmPolicyIds: <p>已有的云监控告警策略 ID</p>
        # @type AlarmPolicyIds: Array
        # @param EnableLvm: <p>LVM 控制台开关，0/不开，1/显式开启</p>
        # @type EnableLvm: Integer

        attr_accessor :Zone, :EsVersion, :VpcId, :SubnetId, :Password, :InstanceName, :NodeNum, :ChargeType, :ChargePeriod, :RenewFlag, :NodeType, :DiskType, :DiskSize, :TimeUnit, :AutoVoucher, :VoucherIds, :EnableDedicatedMaster, :MasterNodeNum, :MasterNodeType, :MasterNodeDiskSize, :ClusterNameInConf, :DeployMode, :MultiZoneInfo, :LicenseType, :NodeInfoList, :TagList, :BasicSecurityType, :SceneType, :WebNodeTypeInfo, :Protocol, :OperationDuration, :EnableHybridStorage, :DiskEnhance, :EnableDiagnose, :EnableCosBackup, :CdcId, :DisasterRecoverGroupAffinity, :SubProductCode, :ReadWriteMode, :EnableScheduleRecoverGroup, :EnableScheduleOperationDuration, :AutoScaleDiskInfoList, :EnableKibanaPublicAccess, :AlarmPolicyIds, :EnableLvm

        def initialize(zone=nil, esversion=nil, vpcid=nil, subnetid=nil, password=nil, instancename=nil, nodenum=nil, chargetype=nil, chargeperiod=nil, renewflag=nil, nodetype=nil, disktype=nil, disksize=nil, timeunit=nil, autovoucher=nil, voucherids=nil, enablededicatedmaster=nil, masternodenum=nil, masternodetype=nil, masternodedisksize=nil, clusternameinconf=nil, deploymode=nil, multizoneinfo=nil, licensetype=nil, nodeinfolist=nil, taglist=nil, basicsecuritytype=nil, scenetype=nil, webnodetypeinfo=nil, protocol=nil, operationduration=nil, enablehybridstorage=nil, diskenhance=nil, enablediagnose=nil, enablecosbackup=nil, cdcid=nil, disasterrecovergroupaffinity=nil, subproductcode=nil, readwritemode=nil, enableschedulerecovergroup=nil, enablescheduleoperationduration=nil, autoscalediskinfolist=nil, enablekibanapublicaccess=nil, alarmpolicyids=nil, enablelvm=nil)
          @Zone = zone
          @EsVersion = esversion
          @VpcId = vpcid
          @SubnetId = subnetid
          @Password = password
          @InstanceName = instancename
          @NodeNum = nodenum
          @ChargeType = chargetype
          @ChargePeriod = chargeperiod
          @RenewFlag = renewflag
          @NodeType = nodetype
          @DiskType = disktype
          @DiskSize = disksize
          @TimeUnit = timeunit
          @AutoVoucher = autovoucher
          @VoucherIds = voucherids
          @EnableDedicatedMaster = enablededicatedmaster
          @MasterNodeNum = masternodenum
          @MasterNodeType = masternodetype
          @MasterNodeDiskSize = masternodedisksize
          @ClusterNameInConf = clusternameinconf
          @DeployMode = deploymode
          @MultiZoneInfo = multizoneinfo
          @LicenseType = licensetype
          @NodeInfoList = nodeinfolist
          @TagList = taglist
          @BasicSecurityType = basicsecuritytype
          @SceneType = scenetype
          @WebNodeTypeInfo = webnodetypeinfo
          @Protocol = protocol
          @OperationDuration = operationduration
          @EnableHybridStorage = enablehybridstorage
          @DiskEnhance = diskenhance
          @EnableDiagnose = enablediagnose
          @EnableCosBackup = enablecosbackup
          @CdcId = cdcid
          @DisasterRecoverGroupAffinity = disasterrecovergroupaffinity
          @SubProductCode = subproductcode
          @ReadWriteMode = readwritemode
          @EnableScheduleRecoverGroup = enableschedulerecovergroup
          @EnableScheduleOperationDuration = enablescheduleoperationduration
          @AutoScaleDiskInfoList = autoscalediskinfolist
          @EnableKibanaPublicAccess = enablekibanapublicaccess
          @AlarmPolicyIds = alarmpolicyids
          @EnableLvm = enablelvm
        end

        def deserialize(params)
          @Zone = params['Zone']
          @EsVersion = params['EsVersion']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Password = params['Password']
          @InstanceName = params['InstanceName']
          @NodeNum = params['NodeNum']
          @ChargeType = params['ChargeType']
          @ChargePeriod = params['ChargePeriod']
          @RenewFlag = params['RenewFlag']
          @NodeType = params['NodeType']
          @DiskType = params['DiskType']
          @DiskSize = params['DiskSize']
          @TimeUnit = params['TimeUnit']
          @AutoVoucher = params['AutoVoucher']
          @VoucherIds = params['VoucherIds']
          @EnableDedicatedMaster = params['EnableDedicatedMaster']
          @MasterNodeNum = params['MasterNodeNum']
          @MasterNodeType = params['MasterNodeType']
          @MasterNodeDiskSize = params['MasterNodeDiskSize']
          @ClusterNameInConf = params['ClusterNameInConf']
          @DeployMode = params['DeployMode']
          unless params['MultiZoneInfo'].nil?
            @MultiZoneInfo = []
            params['MultiZoneInfo'].each do |i|
              zonedetail_tmp = ZoneDetail.new
              zonedetail_tmp.deserialize(i)
              @MultiZoneInfo << zonedetail_tmp
            end
          end
          @LicenseType = params['LicenseType']
          unless params['NodeInfoList'].nil?
            @NodeInfoList = []
            params['NodeInfoList'].each do |i|
              nodeinfo_tmp = NodeInfo.new
              nodeinfo_tmp.deserialize(i)
              @NodeInfoList << nodeinfo_tmp
            end
          end
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
          @BasicSecurityType = params['BasicSecurityType']
          @SceneType = params['SceneType']
          unless params['WebNodeTypeInfo'].nil?
            @WebNodeTypeInfo = WebNodeTypeInfo.new
            @WebNodeTypeInfo.deserialize(params['WebNodeTypeInfo'])
          end
          @Protocol = params['Protocol']
          unless params['OperationDuration'].nil?
            @OperationDuration = OperationDuration.new
            @OperationDuration.deserialize(params['OperationDuration'])
          end
          @EnableHybridStorage = params['EnableHybridStorage']
          @DiskEnhance = params['DiskEnhance']
          @EnableDiagnose = params['EnableDiagnose']
          @EnableCosBackup = params['EnableCosBackup']
          @CdcId = params['CdcId']
          @DisasterRecoverGroupAffinity = params['DisasterRecoverGroupAffinity']
          @SubProductCode = params['SubProductCode']
          @ReadWriteMode = params['ReadWriteMode']
          @EnableScheduleRecoverGroup = params['EnableScheduleRecoverGroup']
          unless params['EnableScheduleOperationDuration'].nil?
            @EnableScheduleOperationDuration = EnableScheduleOperationDuration.new
            @EnableScheduleOperationDuration.deserialize(params['EnableScheduleOperationDuration'])
          end
          unless params['AutoScaleDiskInfoList'].nil?
            @AutoScaleDiskInfoList = []
            params['AutoScaleDiskInfoList'].each do |i|
              autoscalediskinfo_tmp = AutoScaleDiskInfo.new
              autoscalediskinfo_tmp.deserialize(i)
              @AutoScaleDiskInfoList << autoscalediskinfo_tmp
            end
          end
          @EnableKibanaPublicAccess = params['EnableKibanaPublicAccess']
          @AlarmPolicyIds = params['AlarmPolicyIds']
          @EnableLvm = params['EnableLvm']
        end
      end

      # CreateInstance返回参数结构体
      class CreateInstanceResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param DealName: <p>订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :DealName, :RequestId

        def initialize(instanceid=nil, dealname=nil, requestid=nil)
          @InstanceId = instanceid
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # CreateLogstashInstance请求参数结构体
      class CreateLogstashInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceName: 实例名称（1-50 个英文、汉字、数字、连接线-或下划线_）
        # @type InstanceName: String
        # @param Zone: 可用区
        # @type Zone: String
        # @param LogstashVersion: 实例版本（支持"6.8.13"、"7.10.1"）
        # @type LogstashVersion: String
        # @param VpcId: 私有网络ID
        # @type VpcId: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param NodeNum: 节点数量（2-50个）
        # @type NodeNum: Integer
        # @param ChargeType: 计费类型<li>PREPAID：预付费，即包年包月</li><li>POSTPAID_BY_HOUR：按小时后付费</li>默认值POSTPAID_BY_HOUR
        # @type ChargeType: String
        # @param ChargePeriod: 包年包月购买时长（单位由参数TimeUnit决定）
        # @type ChargePeriod: Integer
        # @param TimeUnit: 计费时长单位（ChargeType为PREPAID时需要设置，默认值为“m”，表示月，当前只支持“m”）
        # @type TimeUnit: String
        # @param AutoVoucher: 是否自动使用代金券<li>0：不自动使用</li><li>1：自动使用</li>默认值0
        # @type AutoVoucher: Integer
        # @param VoucherIds: 代金券ID列表（目前仅支持指定一张代金券）
        # @type VoucherIds: Array
        # @param RenewFlag: 自动续费标识<li>RENEW_FLAG_AUTO：自动续费</li><li>RENEW_FLAG_MANUAL：不自动续费，用户手动续费</li>ChargeType为PREPAID时需要设置，如不传递该参数，普通用户默认不自动续费，SVIP用户自动续费
        # @type RenewFlag: String
        # @param NodeType: 节点规格<li>LOGSTASH.S1.SMALL2：1核2G</li><li>LOGSTASH.S1.MEDIUM4：2核4G</li><li>LOGSTASH.S1.MEDIUM8：2核8G</li><li>LOGSTASH.S1.LARGE16：4核16G</li><li>LOGSTASH.S1.2XLARGE32：8核32G</li><li>LOGSTASH.S1.4XLARGE32：16核32G</li><li>LOGSTASH.S1.4XLARGE64：16核64G</li>
        # @type NodeType: String
        # @param DiskType: 节点磁盘类型<li>CLOUD_SSD：SSD云硬盘</li><li>CLOUD_PREMIUM：高硬能云硬盘</li>默认值CLOUD_SSD
        # @type DiskType: String
        # @param DiskSize: 节点磁盘容量（单位GB）
        # @type DiskSize: Integer
        # @param LicenseType: License类型<li>oss：开源版</li><li>xpack：xpack版</li>默认值xpack
        # @type LicenseType: String
        # @param TagList: 标签信息列表
        # @type TagList: Array
        # @param OperationDuration: 可维护时间段
        # @type OperationDuration: :class:`Tencentcloud::Es.v20180416.models.OperationDuration`
        # @param MultiZoneInfo: 多可用区部署时可用区的详细信息
        # @type MultiZoneInfo: Array
        # @param DeployMode: 部署模式，0：单可用区、1：多可用区
        # @type DeployMode: Integer

        attr_accessor :InstanceName, :Zone, :LogstashVersion, :VpcId, :SubnetId, :NodeNum, :ChargeType, :ChargePeriod, :TimeUnit, :AutoVoucher, :VoucherIds, :RenewFlag, :NodeType, :DiskType, :DiskSize, :LicenseType, :TagList, :OperationDuration, :MultiZoneInfo, :DeployMode

        def initialize(instancename=nil, zone=nil, logstashversion=nil, vpcid=nil, subnetid=nil, nodenum=nil, chargetype=nil, chargeperiod=nil, timeunit=nil, autovoucher=nil, voucherids=nil, renewflag=nil, nodetype=nil, disktype=nil, disksize=nil, licensetype=nil, taglist=nil, operationduration=nil, multizoneinfo=nil, deploymode=nil)
          @InstanceName = instancename
          @Zone = zone
          @LogstashVersion = logstashversion
          @VpcId = vpcid
          @SubnetId = subnetid
          @NodeNum = nodenum
          @ChargeType = chargetype
          @ChargePeriod = chargeperiod
          @TimeUnit = timeunit
          @AutoVoucher = autovoucher
          @VoucherIds = voucherids
          @RenewFlag = renewflag
          @NodeType = nodetype
          @DiskType = disktype
          @DiskSize = disksize
          @LicenseType = licensetype
          @TagList = taglist
          @OperationDuration = operationduration
          @MultiZoneInfo = multizoneinfo
          @DeployMode = deploymode
        end

        def deserialize(params)
          @InstanceName = params['InstanceName']
          @Zone = params['Zone']
          @LogstashVersion = params['LogstashVersion']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @NodeNum = params['NodeNum']
          @ChargeType = params['ChargeType']
          @ChargePeriod = params['ChargePeriod']
          @TimeUnit = params['TimeUnit']
          @AutoVoucher = params['AutoVoucher']
          @VoucherIds = params['VoucherIds']
          @RenewFlag = params['RenewFlag']
          @NodeType = params['NodeType']
          @DiskType = params['DiskType']
          @DiskSize = params['DiskSize']
          @LicenseType = params['LicenseType']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
          unless params['OperationDuration'].nil?
            @OperationDuration = OperationDuration.new
            @OperationDuration.deserialize(params['OperationDuration'])
          end
          unless params['MultiZoneInfo'].nil?
            @MultiZoneInfo = []
            params['MultiZoneInfo'].each do |i|
              zonedetail_tmp = ZoneDetail.new
              zonedetail_tmp.deserialize(i)
              @MultiZoneInfo << zonedetail_tmp
            end
          end
          @DeployMode = params['DeployMode']
        end
      end

      # CreateLogstashInstance返回参数结构体
      class CreateLogstashInstanceResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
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

      # CreateServerlessInstance请求参数结构体
      class CreateServerlessInstanceRequest < TencentCloud::Common::AbstractModel
        # @param IndexName: 索引名，需以-AppId结尾
        # @type IndexName: String
        # @param Zone: 可用区
        # @type Zone: String
        # @param VpcId: 私有网络ID
        # @type VpcId: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param IndexMetaJson: 创建的索引元数据JSON，如mappings、settings
        # @type IndexMetaJson: String
        # @param SpaceId: 创建索引的空间ID
        # @type SpaceId: String
        # @param Username: 创建索引的用户名
        # @type Username: String
        # @param Password: 创建索引的密码
        # @type Password: String
        # @param ServerlessDi: 创建数据接入
        # @type ServerlessDi: :class:`Tencentcloud::Es.v20180416.models.ServerlessDi`
        # @param AutoGetIp: 是否自行添加白名单ip
        # @type AutoGetIp: Integer
        # @param TagList: 标签信息
        # @type TagList: Array
        # @param KibanaWhiteIpList: kibana公网白名单
        # @type KibanaWhiteIpList: Array

        attr_accessor :IndexName, :Zone, :VpcId, :SubnetId, :IndexMetaJson, :SpaceId, :Username, :Password, :ServerlessDi, :AutoGetIp, :TagList, :KibanaWhiteIpList

        def initialize(indexname=nil, zone=nil, vpcid=nil, subnetid=nil, indexmetajson=nil, spaceid=nil, username=nil, password=nil, serverlessdi=nil, autogetip=nil, taglist=nil, kibanawhiteiplist=nil)
          @IndexName = indexname
          @Zone = zone
          @VpcId = vpcid
          @SubnetId = subnetid
          @IndexMetaJson = indexmetajson
          @SpaceId = spaceid
          @Username = username
          @Password = password
          @ServerlessDi = serverlessdi
          @AutoGetIp = autogetip
          @TagList = taglist
          @KibanaWhiteIpList = kibanawhiteiplist
        end

        def deserialize(params)
          @IndexName = params['IndexName']
          @Zone = params['Zone']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @IndexMetaJson = params['IndexMetaJson']
          @SpaceId = params['SpaceId']
          @Username = params['Username']
          @Password = params['Password']
          unless params['ServerlessDi'].nil?
            @ServerlessDi = ServerlessDi.new
            @ServerlessDi.deserialize(params['ServerlessDi'])
          end
          @AutoGetIp = params['AutoGetIp']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
          @KibanaWhiteIpList = params['KibanaWhiteIpList']
        end
      end

      # CreateServerlessInstance返回参数结构体
      class CreateServerlessInstanceResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param DealName: 订单号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :DealName, :RequestId

        def initialize(instanceid=nil, dealname=nil, requestid=nil)
          @InstanceId = instanceid
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # CreateServerlessSpaceUser请求参数结构体
      class CreateServerlessSpaceUserRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间的ID</p>
        # @type SpaceId: String
        # @param Username: <p>创建索引的用户名</p>
        # @type Username: String
        # @param Password: <p>创建索引的密码</p>
        # @type Password: String
        # @param PrivilegeType: <p>索引权限</p>
        # @type PrivilegeType: Integer
        # @param RoleType: <p>子用户角色类型</p><p>枚举值：</p><ul><li>0： 指定索引 / 部分索引（用户设置）</li><li>1： 所有索引（当前及未来创建的，用户设置）</li></ul>
        # @type RoleType: Integer
        # @param IndicesScope: <p>索引名称数组</p>
        # @type IndicesScope: Array

        attr_accessor :SpaceId, :Username, :Password, :PrivilegeType, :RoleType, :IndicesScope

        def initialize(spaceid=nil, username=nil, password=nil, privilegetype=nil, roletype=nil, indicesscope=nil)
          @SpaceId = spaceid
          @Username = username
          @Password = password
          @PrivilegeType = privilegetype
          @RoleType = roletype
          @IndicesScope = indicesscope
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @Username = params['Username']
          @Password = params['Password']
          @PrivilegeType = params['PrivilegeType']
          @RoleType = params['RoleType']
          @IndicesScope = params['IndicesScope']
        end
      end

      # CreateServerlessSpaceUser返回参数结构体
      class CreateServerlessSpaceUserResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CreateServerlessSpaceV2请求参数结构体
      class CreateServerlessSpaceV2Request < TencentCloud::Common::AbstractModel
        # @param VpcInfo: vpc信息
        # @type VpcInfo: Array
        # @param SpaceName: 索引空间名
        # @type SpaceName: String
        # @param Zone: 空间名称
        # @type Zone: String
        # @param KibanaWhiteIpList: 白名单列表
        # @type KibanaWhiteIpList: Array
        # @param ZoneId: 空间id
        # @type ZoneId: Integer
        # @param TagList: 标签信息
        # @type TagList: Array

        attr_accessor :VpcInfo, :SpaceName, :Zone, :KibanaWhiteIpList, :ZoneId, :TagList

        def initialize(vpcinfo=nil, spacename=nil, zone=nil, kibanawhiteiplist=nil, zoneid=nil, taglist=nil)
          @VpcInfo = vpcinfo
          @SpaceName = spacename
          @Zone = zone
          @KibanaWhiteIpList = kibanawhiteiplist
          @ZoneId = zoneid
          @TagList = taglist
        end

        def deserialize(params)
          unless params['VpcInfo'].nil?
            @VpcInfo = []
            params['VpcInfo'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @VpcInfo << vpcinfo_tmp
            end
          end
          @SpaceName = params['SpaceName']
          @Zone = params['Zone']
          @KibanaWhiteIpList = params['KibanaWhiteIpList']
          @ZoneId = params['ZoneId']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
        end
      end

      # CreateServerlessSpaceV2返回参数结构体
      class CreateServerlessSpaceV2Response < TencentCloud::Common::AbstractModel
        # @param SpaceId: 空间ID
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

      # forcemerge任务信息
      class CrontabTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: forcemerge任务id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: Integer
        # @param RegionId: 集群地域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegionId: Integer
        # @param InstanceId: 集群id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: Integer
        # @param TaskName: forcemerge任务名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String
        # @param TaskType: 任务类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskType: String
        # @param TaskTime: 任务执行时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskTime: String
        # @param Target: 执行forcemerge的索引
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Target: String
        # @param LastExecTime: 上次执行时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastExecTime: String
        # @param State: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String
        # @param TaskStatus: 任务状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskStatus: Integer
        # @param CreateTime: 创建任务时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: 任务更新时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param TaskDetail: 任务详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskDetail: String
        # @param OnlyExpungeDeletes: 是否只合并有deleted标记的索引，对应ES _forcemerge API中的only_expunge_deletes参数,默认值false
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OnlyExpungeDeletes: Boolean
        # @param MaxMumSegments: 最大合并Segment数量，对应ES _forcemerge API中的max_num_segments参数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxMumSegments: Integer

        attr_accessor :TaskId, :RegionId, :InstanceId, :TaskName, :TaskType, :TaskTime, :Target, :LastExecTime, :State, :TaskStatus, :CreateTime, :UpdateTime, :TaskDetail, :OnlyExpungeDeletes, :MaxMumSegments

        def initialize(taskid=nil, regionid=nil, instanceid=nil, taskname=nil, tasktype=nil, tasktime=nil, target=nil, lastexectime=nil, state=nil, taskstatus=nil, createtime=nil, updatetime=nil, taskdetail=nil, onlyexpungedeletes=nil, maxmumsegments=nil)
          @TaskId = taskid
          @RegionId = regionid
          @InstanceId = instanceid
          @TaskName = taskname
          @TaskType = tasktype
          @TaskTime = tasktime
          @Target = target
          @LastExecTime = lastexectime
          @State = state
          @TaskStatus = taskstatus
          @CreateTime = createtime
          @UpdateTime = updatetime
          @TaskDetail = taskdetail
          @OnlyExpungeDeletes = onlyexpungedeletes
          @MaxMumSegments = maxmumsegments
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @RegionId = params['RegionId']
          @InstanceId = params['InstanceId']
          @TaskName = params['TaskName']
          @TaskType = params['TaskType']
          @TaskTime = params['TaskTime']
          @Target = params['Target']
          @LastExecTime = params['LastExecTime']
          @State = params['State']
          @TaskStatus = params['TaskStatus']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @TaskDetail = params['TaskDetail']
          @OnlyExpungeDeletes = params['OnlyExpungeDeletes']
          @MaxMumSegments = params['MaxMumSegments']
        end
      end

      # 自治索引信息
      class DataStreamInfo < TencentCloud::Common::AbstractModel
        # @param DataStreamName: 自治索引名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataStreamName: String
        # @param IsShardComplete: 分片状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsShardComplete: Integer

        attr_accessor :DataStreamName, :IsShardComplete

        def initialize(datastreamname=nil, isshardcomplete=nil)
          @DataStreamName = datastreamname
          @IsShardComplete = isshardcomplete
        end

        def deserialize(params)
          @DataStreamName = params['DataStreamName']
          @IsShardComplete = params['IsShardComplete']
        end
      end

      # DeleteAutoBackUpStrategy请求参数结构体
      class DeleteAutoBackUpStrategyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例名称
        # @type InstanceId: String
        # @param StrategyName: 策略名称
        # @type StrategyName: Array

        attr_accessor :InstanceId, :StrategyName

        def initialize(instanceid=nil, strategyname=nil)
          @InstanceId = instanceid
          @StrategyName = strategyname
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StrategyName = params['StrategyName']
        end
      end

      # DeleteAutoBackUpStrategy返回参数结构体
      class DeleteAutoBackUpStrategyResponse < TencentCloud::Common::AbstractModel
        # @param Status: true 成功; false 失败
        # @type Status: Boolean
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

      # DeleteClusterSnapshot请求参数结构体
      class DeleteClusterSnapshotRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例Id，格式：es-xxxx
        # @type InstanceId: String
        # @param RepositoryName: 快照仓库名称
        # @type RepositoryName: String
        # @param SnapshotName: 集群快照名称
        # @type SnapshotName: String

        attr_accessor :InstanceId, :RepositoryName, :SnapshotName

        def initialize(instanceid=nil, repositoryname=nil, snapshotname=nil)
          @InstanceId = instanceid
          @RepositoryName = repositoryname
          @SnapshotName = snapshotname
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @RepositoryName = params['RepositoryName']
          @SnapshotName = params['SnapshotName']
        end
      end

      # DeleteClusterSnapshot返回参数结构体
      class DeleteClusterSnapshotResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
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

      # DeleteIndex请求参数结构体
      class DeleteIndexRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>ES集群ID</p>
        # @type InstanceId: String
        # @param IndexType: <p>删除的索引类型。auto：自治索引；normal：普通索引</p>
        # @type IndexType: String
        # @param IndexName: <p>删除的索引名</p>
        # @type IndexName: String
        # @param Username: <p>集群访问用户名</p>
        # @type Username: String
        # @param Password: <p>集群访问密码</p>
        # @type Password: String
        # @param BackingIndexName: <p>后备索引名</p>
        # @type BackingIndexName: String
        # @param IndexPhrase: <p>索引生命阶段</p>
        # @type IndexPhrase: String
        # @param IndexNames: <p>索引列表</p>
        # @type IndexNames: Array

        attr_accessor :InstanceId, :IndexType, :IndexName, :Username, :Password, :BackingIndexName, :IndexPhrase, :IndexNames

        def initialize(instanceid=nil, indextype=nil, indexname=nil, username=nil, password=nil, backingindexname=nil, indexphrase=nil, indexnames=nil)
          @InstanceId = instanceid
          @IndexType = indextype
          @IndexName = indexname
          @Username = username
          @Password = password
          @BackingIndexName = backingindexname
          @IndexPhrase = indexphrase
          @IndexNames = indexnames
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @IndexType = params['IndexType']
          @IndexName = params['IndexName']
          @Username = params['Username']
          @Password = params['Password']
          @BackingIndexName = params['BackingIndexName']
          @IndexPhrase = params['IndexPhrase']
          @IndexNames = params['IndexNames']
        end
      end

      # DeleteIndex返回参数结构体
      class DeleteIndexResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>索引数量</p>
        # @type TotalCount: Integer
        # @param SuccessCount: <p>成功数量</p>
        # @type SuccessCount: Integer
        # @param FailedCount: <p>失败数量</p>
        # @type FailedCount: Integer
        # @param Results: <p>无</p>
        # @type Results: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SuccessCount, :FailedCount, :Results, :RequestId

        def initialize(totalcount=nil, successcount=nil, failedcount=nil, results=nil, requestid=nil)
          @TotalCount = totalcount
          @SuccessCount = successcount
          @FailedCount = failedcount
          @Results = results
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @SuccessCount = params['SuccessCount']
          @FailedCount = params['FailedCount']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              batchindexresult_tmp = BatchIndexResult.new
              batchindexresult_tmp.deserialize(i)
              @Results << batchindexresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteInstance请求参数结构体
      class DeleteInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param LockEnabled: <p>回收站锁定设置，true时不可手动销毁，到预设时间后自动销毁</p><p>默认值：false</p>
        # @type LockEnabled: Boolean
        # @param LockDuration: <p>放入回收站的锁定时间</p><p>取值范围：[1, 7]</p><p>单位：天</p><p>默认值：1</p>
        # @type LockDuration: Integer

        attr_accessor :InstanceId, :LockEnabled, :LockDuration

        def initialize(instanceid=nil, lockenabled=nil, lockduration=nil)
          @InstanceId = instanceid
          @LockEnabled = lockenabled
          @LockDuration = lockduration
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LockEnabled = params['LockEnabled']
          @LockDuration = params['LockDuration']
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

      # DeleteLogstashInstance请求参数结构体
      class DeleteLogstashInstanceRequest < TencentCloud::Common::AbstractModel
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

      # DeleteLogstashInstance返回参数结构体
      class DeleteLogstashInstanceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteLogstashPipelines请求参数结构体
      class DeleteLogstashPipelinesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param PipelineIds: 管道ID列表
        # @type PipelineIds: Array

        attr_accessor :InstanceId, :PipelineIds

        def initialize(instanceid=nil, pipelineids=nil)
          @InstanceId = instanceid
          @PipelineIds = pipelineids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @PipelineIds = params['PipelineIds']
        end
      end

      # DeleteLogstashPipelines返回参数结构体
      class DeleteLogstashPipelinesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteServerlessInstance请求参数结构体
      class DeleteServerlessInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: serverless实例ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DeleteServerlessInstance返回参数结构体
      class DeleteServerlessInstanceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteServerlessSpaceUser请求参数结构体
      class DeleteServerlessSpaceUserRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: 空间的ID
        # @type SpaceId: String
        # @param Username: 创建索引的用户名
        # @type Username: String

        attr_accessor :SpaceId, :Username

        def initialize(spaceid=nil, username=nil)
          @SpaceId = spaceid
          @Username = username
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @Username = params['Username']
        end
      end

      # DeleteServerlessSpaceUser返回参数结构体
      class DeleteServerlessSpaceUserResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoBackUpStrategy请求参数结构体
      class DescribeAutoBackUpStrategyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例名称
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeAutoBackUpStrategy返回参数结构体
      class DescribeAutoBackUpStrategyResponse < TencentCloud::Common::AbstractModel
        # @param CosBackupList: 策略信息
        # @type CosBackupList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CosBackupList, :RequestId

        def initialize(cosbackuplist=nil, requestid=nil)
          @CosBackupList = cosbackuplist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CosBackupList'].nil?
            @CosBackupList = []
            params['CosBackupList'].each do |i|
              cosbackup_tmp = CosBackup.new
              cosbackup_tmp.deserialize(i)
              @CosBackupList << cosbackup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoScaleDiskInfo请求参数结构体
      class DescribeAutoScaleDiskInfoRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例名称
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeAutoScaleDiskInfo返回参数结构体
      class DescribeAutoScaleDiskInfoResponse < TencentCloud::Common::AbstractModel
        # @param AutoScaleDiskInfoList: 自动扩盘参数列表
        # @type AutoScaleDiskInfoList: Array
        # @param Status: 0 修改中; 1 正常
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoScaleDiskInfoList, :Status, :RequestId

        def initialize(autoscalediskinfolist=nil, status=nil, requestid=nil)
          @AutoScaleDiskInfoList = autoscalediskinfolist
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AutoScaleDiskInfoList'].nil?
            @AutoScaleDiskInfoList = []
            params['AutoScaleDiskInfoList'].each do |i|
              autoscalediskinfo_tmp = AutoScaleDiskInfo.new
              autoscalediskinfo_tmp.deserialize(i)
              @AutoScaleDiskInfoList << autoscalediskinfo_tmp
            end
          end
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterDiskRange请求参数结构体
      class DescribeClusterDiskRangeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例名称
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeClusterDiskRange返回参数结构体
      class DescribeClusterDiskRangeResponse < TencentCloud::Common::AbstractModel
        # @param NodeTypeDiskSizeRangeList: 节点磁盘大小上下限
        # @type NodeTypeDiskSizeRangeList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NodeTypeDiskSizeRangeList, :RequestId

        def initialize(nodetypedisksizerangelist=nil, requestid=nil)
          @NodeTypeDiskSizeRangeList = nodetypedisksizerangelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NodeTypeDiskSizeRangeList'].nil?
            @NodeTypeDiskSizeRangeList = []
            params['NodeTypeDiskSizeRangeList'].each do |i|
              nodetypedisksizerange_tmp = NodeTypeDiskSizeRange.new
              nodetypedisksizerange_tmp.deserialize(i)
              @NodeTypeDiskSizeRangeList << nodetypedisksizerange_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterSnapshot请求参数结构体
      class DescribeClusterSnapshotRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例Id，格式：es-xxxx
        # @type InstanceId: String
        # @param RepositoryName: 快照仓库名称
        # @type RepositoryName: String
        # @param SnapshotName: 集群快照名称
        # @type SnapshotName: String

        attr_accessor :InstanceId, :RepositoryName, :SnapshotName

        def initialize(instanceid=nil, repositoryname=nil, snapshotname=nil)
          @InstanceId = instanceid
          @RepositoryName = repositoryname
          @SnapshotName = snapshotname
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @RepositoryName = params['RepositoryName']
          @SnapshotName = params['SnapshotName']
        end
      end

      # DescribeClusterSnapshot返回参数结构体
      class DescribeClusterSnapshotResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例Id，格式：es-xxxx
        # @type InstanceId: String
        # @param Snapshots: 快照备份详情列表
        # @type Snapshots: Array
        # @param RepositoryName: 快照仓库名称
        # @type RepositoryName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :Snapshots, :RepositoryName, :RequestId

        def initialize(instanceid=nil, snapshots=nil, repositoryname=nil, requestid=nil)
          @InstanceId = instanceid
          @Snapshots = snapshots
          @RepositoryName = repositoryname
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Snapshots'].nil?
            @Snapshots = []
            params['Snapshots'].each do |i|
              snapshots_tmp = Snapshots.new
              snapshots_tmp.deserialize(i)
              @Snapshots << snapshots_tmp
            end
          end
          @RepositoryName = params['RepositoryName']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCosBackupStrategyViews请求参数结构体
      class DescribeCosBackupStrategyViewsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群实例ID</p>
        # @type InstanceId: Array

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeCosBackupStrategyViews返回参数结构体
      class DescribeCosBackupStrategyViewsResponse < TencentCloud::Common::AbstractModel
        # @param CosBackupList: <p>自动备份策略列表</p>
        # @type CosBackupList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CosBackupList, :RequestId

        def initialize(cosbackuplist=nil, requestid=nil)
          @CosBackupList = cosbackuplist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CosBackupList'].nil?
            @CosBackupList = []
            params['CosBackupList'].each do |i|
              cosbackup_tmp = CosBackup.new
              cosbackup_tmp.deserialize(i)
              @CosBackupList << cosbackup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDiagnose请求参数结构体
      class DescribeDiagnoseRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES实例ID
        # @type InstanceId: String
        # @param Date: 报告日期，格式20210301
        # @type Date: String
        # @param Limit: 报告返回份数
        # @type Limit: Integer

        attr_accessor :InstanceId, :Date, :Limit

        def initialize(instanceid=nil, date=nil, limit=nil)
          @InstanceId = instanceid
          @Date = date
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Date = params['Date']
          @Limit = params['Limit']
        end
      end

      # DescribeDiagnose返回参数结构体
      class DescribeDiagnoseResponse < TencentCloud::Common::AbstractModel
        # @param Total: 诊断报告个数
        # @type Total: Integer
        # @param DiagnoseResults: 诊断报告列表
        # @type DiagnoseResults: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :DiagnoseResults, :RequestId

        def initialize(total=nil, diagnoseresults=nil, requestid=nil)
          @Total = total
          @DiagnoseResults = diagnoseresults
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['DiagnoseResults'].nil?
            @DiagnoseResults = []
            params['DiagnoseResults'].each do |i|
              diagnoseresult_tmp = DiagnoseResult.new
              diagnoseresult_tmp.deserialize(i)
              @DiagnoseResults << diagnoseresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEsInstanceEventLists请求参数结构体
      class DescribeEsInstanceEventListsRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param StartTime: 起始时间, e.g. "2019-03-07 16:30:39"
        # @type StartTime: String
        # @param EndTime: 结束时间, e.g. "2019-03-30 20:18:03"
        # @type EndTime: String
        # @param InstanceIds: 集群id，非必填，查询集群相关的事件
        # @type InstanceIds: Array
        # @param EventTypes: 查询的类型，包括：硬件异常、用户变更和智能运维等，默认查询所有。1：硬件异常；2：用户变更；3：智能运维
        # @type EventTypes: Array
        # @param EventStatus: 事件状态
        # @type EventStatus: Array

        attr_accessor :Limit, :Offset, :StartTime, :EndTime, :InstanceIds, :EventTypes, :EventStatus

        def initialize(limit=nil, offset=nil, starttime=nil, endtime=nil, instanceids=nil, eventtypes=nil, eventstatus=nil)
          @Limit = limit
          @Offset = offset
          @StartTime = starttime
          @EndTime = endtime
          @InstanceIds = instanceids
          @EventTypes = eventtypes
          @EventStatus = eventstatus
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @InstanceIds = params['InstanceIds']
          @EventTypes = params['EventTypes']
          @EventStatus = params['EventStatus']
        end
      end

      # DescribeEsInstanceEventLists返回参数结构体
      class DescribeEsInstanceEventListsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 事件中心记录总数
        # @type TotalCount: Integer
        # @param EventDataInfoList: 事件中心记录信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EventDataInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :EventDataInfoList, :RequestId

        def initialize(totalcount=nil, eventdatainfolist=nil, requestid=nil)
          @TotalCount = totalcount
          @EventDataInfoList = eventdatainfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['EventDataInfoList'].nil?
            @EventDataInfoList = []
            params['EventDataInfoList'].each do |i|
              eventdatainfooverview_tmp = EventDataInfoOverview.new
              eventdatainfooverview_tmp.deserialize(i)
              @EventDataInfoList << eventdatainfooverview_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEventDataDetail请求参数结构体
      class DescribeEventDataDetailRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES集群Id
        # @type InstanceId: String
        # @param EventType: 事件类型,1：硬件异常；2：用户变更；3：智能运维
        # @type EventType: Integer
        # @param EventTaskId: 异常事件任务id
        # @type EventTaskId: Integer

        attr_accessor :InstanceId, :EventType, :EventTaskId

        def initialize(instanceid=nil, eventtype=nil, eventtaskid=nil)
          @InstanceId = instanceid
          @EventType = eventtype
          @EventTaskId = eventtaskid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @EventType = params['EventType']
          @EventTaskId = params['EventTaskId']
        end
      end

      # DescribeEventDataDetail返回参数结构体
      class DescribeEventDataDetailResponse < TencentCloud::Common::AbstractModel
        # @param EventDataDetail: 异常事件详情
        # @type EventDataDetail: :class:`Tencentcloud::Es.v20180416.models.EventDataDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EventDataDetail, :RequestId

        def initialize(eventdatadetail=nil, requestid=nil)
          @EventDataDetail = eventdatadetail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EventDataDetail'].nil?
            @EventDataDetail = EventDataDetail.new
            @EventDataDetail.deserialize(params['EventDataDetail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEventInfoList请求参数结构体
      class DescribeEventInfoListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeEventInfoList返回参数结构体
      class DescribeEventInfoListResponse < TencentCloud::Common::AbstractModel
        # @param EventTypeInfoList: <p>事件类型详情</p>
        # @type EventTypeInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EventTypeInfoList, :RequestId

        def initialize(eventtypeinfolist=nil, requestid=nil)
          @EventTypeInfoList = eventtypeinfolist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EventTypeInfoList'].nil?
            @EventTypeInfoList = []
            params['EventTypeInfoList'].each do |i|
              eventtypeinfo_tmp = EventTypeInfo.new
              eventtypeinfo_tmp.deserialize(i)
              @EventTypeInfoList << eventtypeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeForceMergeTask请求参数结构体
      class DescribeForceMergeTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例ID
        # @type InstanceId: String
        # @param Offset: 分页页数
        # @type Offset: Integer
        # @param Limit: 每页展示记录条数
        # @type Limit: Integer

        attr_accessor :InstanceId, :Offset, :Limit

        def initialize(instanceid=nil, offset=nil, limit=nil)
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeForceMergeTask返回参数结构体
      class DescribeForceMergeTaskResponse < TencentCloud::Common::AbstractModel
        # @param CrontabTaskInfo: 新增的forcemerge任务列表
        # Uin
        # @type CrontabTaskInfo: Array
        # @param TotalCount: 记录总条数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CrontabTaskInfo, :TotalCount, :RequestId

        def initialize(crontabtaskinfo=nil, totalcount=nil, requestid=nil)
          @CrontabTaskInfo = crontabtaskinfo
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CrontabTaskInfo'].nil?
            @CrontabTaskInfo = []
            params['CrontabTaskInfo'].each do |i|
              crontabtaskinfo_tmp = CrontabTaskInfo.new
              crontabtaskinfo_tmp.deserialize(i)
              @CrontabTaskInfo << crontabtaskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeIndexList请求参数结构体
      class DescribeIndexListRequest < TencentCloud::Common::AbstractModel
        # @param IndexType: <p>索引类型。auto：自治索引；normal：普通索引</p>
        # @type IndexType: String
        # @param InstanceId: <p>ES集群ID</p>
        # @type InstanceId: String
        # @param IndexName: <p>索引名，若填空则获取所有索引</p>
        # @type IndexName: String
        # @param Username: <p>集群访问用户名</p>
        # @type Username: String
        # @param Password: <p>集群访问密码</p>
        # @type Password: String
        # @param Offset: <p>分页起始位置</p>
        # @type Offset: Integer
        # @param Limit: <p>一页展示数量</p>
        # @type Limit: Integer
        # @param OrderBy: <p>排序字段，支持索引名：IndexName、索引存储量：IndexStorage、索引创建时间：IndexCreateTime</p>
        # @type OrderBy: String
        # @param IndexStatusList: <p>过滤索引状态</p>
        # @type IndexStatusList: Array
        # @param Order: <p>排序顺序，支持asc、desc，默认为desc 数据格式&quot;asc&quot;,&quot;desc&quot;</p>
        # @type Order: String
        # @param FilterIndexNames: <p>索引名称过滤列表。仅返回列表中指定的索引，常用于事件中心跳转时筛选受影响的索引；不填返回全部索引。单次最多支持100个索引名称。</p>
        # @type FilterIndexNames: Array

        attr_accessor :IndexType, :InstanceId, :IndexName, :Username, :Password, :Offset, :Limit, :OrderBy, :IndexStatusList, :Order, :FilterIndexNames

        def initialize(indextype=nil, instanceid=nil, indexname=nil, username=nil, password=nil, offset=nil, limit=nil, orderby=nil, indexstatuslist=nil, order=nil, filterindexnames=nil)
          @IndexType = indextype
          @InstanceId = instanceid
          @IndexName = indexname
          @Username = username
          @Password = password
          @Offset = offset
          @Limit = limit
          @OrderBy = orderby
          @IndexStatusList = indexstatuslist
          @Order = order
          @FilterIndexNames = filterindexnames
        end

        def deserialize(params)
          @IndexType = params['IndexType']
          @InstanceId = params['InstanceId']
          @IndexName = params['IndexName']
          @Username = params['Username']
          @Password = params['Password']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderBy = params['OrderBy']
          @IndexStatusList = params['IndexStatusList']
          @Order = params['Order']
          @FilterIndexNames = params['FilterIndexNames']
        end
      end

      # DescribeIndexList返回参数结构体
      class DescribeIndexListResponse < TencentCloud::Common::AbstractModel
        # @param IndexMetaFields: <p>索引元数据字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexMetaFields: Array
        # @param TotalCount: <p>查询总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IndexMetaFields, :TotalCount, :RequestId

        def initialize(indexmetafields=nil, totalcount=nil, requestid=nil)
          @IndexMetaFields = indexmetafields
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['IndexMetaFields'].nil?
            @IndexMetaFields = []
            params['IndexMetaFields'].each do |i|
              indexmetafield_tmp = IndexMetaField.new
              indexmetafield_tmp.deserialize(i)
              @IndexMetaFields << indexmetafield_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeIndexMeta请求参数结构体
      class DescribeIndexMetaRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES集群ID
        # @type InstanceId: String
        # @param IndexType: 索引类型。auto：自治索引；normal：普通索引
        # @type IndexType: String
        # @param IndexName: 索引名，若填空则获取所有索引
        # @type IndexName: String
        # @param Username: 集群访问用户名
        # @type Username: String
        # @param Password: 集群访问密码
        # @type Password: String

        attr_accessor :InstanceId, :IndexType, :IndexName, :Username, :Password

        def initialize(instanceid=nil, indextype=nil, indexname=nil, username=nil, password=nil)
          @InstanceId = instanceid
          @IndexType = indextype
          @IndexName = indexname
          @Username = username
          @Password = password
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @IndexType = params['IndexType']
          @IndexName = params['IndexName']
          @Username = params['Username']
          @Password = params['Password']
        end
      end

      # DescribeIndexMeta返回参数结构体
      class DescribeIndexMetaResponse < TencentCloud::Common::AbstractModel
        # @param IndexMetaField: 索引元数据字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexMetaField: :class:`Tencentcloud::Es.v20180416.models.IndexMetaField`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IndexMetaField, :RequestId

        def initialize(indexmetafield=nil, requestid=nil)
          @IndexMetaField = indexmetafield
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['IndexMetaField'].nil?
            @IndexMetaField = IndexMetaField.new
            @IndexMetaField.deserialize(params['IndexMetaField'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceLogs请求参数结构体
      class DescribeInstanceLogsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例ID
        # @type InstanceId: String
        # @param LogType: 日志类型，默认值为1
        # <li>1, 主日志</li>
        # <li>2, 搜索慢日志</li>
        # <li>3, 索引慢日志</li>
        # <li>4, GC日志</li>
        # @type LogType: Integer
        # @param SearchKey: 搜索词，支持LUCENE语法，如 level:WARN、ip:1.1.1.1、message:test-index等
        # @type SearchKey: String
        # @param StartTime: 日志开始时间，格式为YYYY-MM-DD HH:MM:SS, 如2019-01-22 20:15:53
        # @type StartTime: String
        # @param EndTime: 日志结束时间，格式为YYYY-MM-DD HH:MM:SS, 如2019-01-22 20:15:53
        # @type EndTime: String
        # @param Offset: 分页起始值, 默认值为0
        # @type Offset: Integer
        # @param Limit: 分页大小，默认值为100，最大值100
        # @type Limit: Integer
        # @param OrderByType: 时间排序方式，默认值为0
        # <li>0, 降序</li>
        # <li>1, 升序</li>
        # @type OrderByType: Integer
        # @param LogLevels: 日志级别
        # @type LogLevels: Array
        # @param NodeIds: 节点ID
        # @type NodeIds: Array
        # @param IndexName: 慢日志索引名
        # @type IndexName: String
        # @param ShardId: 慢日志索引分片
        # @type ShardId: String
        # @param QueryCost: 慢日志查询耗时
        # @type QueryCost: Integer

        attr_accessor :InstanceId, :LogType, :SearchKey, :StartTime, :EndTime, :Offset, :Limit, :OrderByType, :LogLevels, :NodeIds, :IndexName, :ShardId, :QueryCost

        def initialize(instanceid=nil, logtype=nil, searchkey=nil, starttime=nil, endtime=nil, offset=nil, limit=nil, orderbytype=nil, loglevels=nil, nodeids=nil, indexname=nil, shardid=nil, querycost=nil)
          @InstanceId = instanceid
          @LogType = logtype
          @SearchKey = searchkey
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
          @OrderByType = orderbytype
          @LogLevels = loglevels
          @NodeIds = nodeids
          @IndexName = indexname
          @ShardId = shardid
          @QueryCost = querycost
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LogType = params['LogType']
          @SearchKey = params['SearchKey']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderByType = params['OrderByType']
          @LogLevels = params['LogLevels']
          @NodeIds = params['NodeIds']
          @IndexName = params['IndexName']
          @ShardId = params['ShardId']
          @QueryCost = params['QueryCost']
        end
      end

      # DescribeInstanceLogs返回参数结构体
      class DescribeInstanceLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 返回的日志条数
        # @type TotalCount: Integer
        # @param InstanceLogList: 日志详细信息列表
        # @type InstanceLogList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceLogList, :RequestId

        def initialize(totalcount=nil, instanceloglist=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceLogList = instanceloglist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceLogList'].nil?
            @InstanceLogList = []
            params['InstanceLogList'].each do |i|
              instancelog_tmp = InstanceLog.new
              instancelog_tmp.deserialize(i)
              @InstanceLogList << instancelog_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceOperations请求参数结构体
      class DescribeInstanceOperationsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例ID
        # @type InstanceId: String
        # @param StartTime: 起始时间, e.g. "2019-03-07 16:30:39"
        # @type StartTime: String
        # @param EndTime: 结束时间, e.g. "2019-03-30 20:18:03"
        # @type EndTime: String
        # @param Offset: 分页起始值
        # @type Offset: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer

        attr_accessor :InstanceId, :StartTime, :EndTime, :Offset, :Limit

        def initialize(instanceid=nil, starttime=nil, endtime=nil, offset=nil, limit=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeInstanceOperations返回参数结构体
      class DescribeInstanceOperationsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 操作记录总数
        # @type TotalCount: Integer
        # @param Operations: 操作记录
        # @type Operations: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Operations, :RequestId

        def initialize(totalcount=nil, operations=nil, requestid=nil)
          @TotalCount = totalcount
          @Operations = operations
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Operations'].nil?
            @Operations = []
            params['Operations'].each do |i|
              operation_tmp = Operation.new
              operation_tmp.deserialize(i)
              @Operations << operation_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 插件信息
      class DescribeInstancePluginInfo < TencentCloud::Common::AbstractModel
        # @param PluginName: 插件名
        # @type PluginName: String
        # @param PluginVersion: 插件版本
        # @type PluginVersion: String
        # @param PluginDesc: 插件描述
        # @type PluginDesc: String
        # @param Status: 插件状态：-2 已卸载 -1 卸载中 0 安装中 1 已安装
        # @type Status: Integer
        # @param Removable: 插件是否可卸载
        # @type Removable: Boolean
        # @param PluginType: 0：系统插件
        # @type PluginType: Integer
        # @param PluginUpdateTime: 插件变更时间
        # @type PluginUpdateTime: String

        attr_accessor :PluginName, :PluginVersion, :PluginDesc, :Status, :Removable, :PluginType, :PluginUpdateTime

        def initialize(pluginname=nil, pluginversion=nil, plugindesc=nil, status=nil, removable=nil, plugintype=nil, pluginupdatetime=nil)
          @PluginName = pluginname
          @PluginVersion = pluginversion
          @PluginDesc = plugindesc
          @Status = status
          @Removable = removable
          @PluginType = plugintype
          @PluginUpdateTime = pluginupdatetime
        end

        def deserialize(params)
          @PluginName = params['PluginName']
          @PluginVersion = params['PluginVersion']
          @PluginDesc = params['PluginDesc']
          @Status = params['Status']
          @Removable = params['Removable']
          @PluginType = params['PluginType']
          @PluginUpdateTime = params['PluginUpdateTime']
        end
      end

      # DescribeInstancePluginList请求参数结构体
      class DescribeInstancePluginListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Offset: 分页起始值, 默认值0
        # @type Offset: Integer
        # @param Limit: 分页大小，默认值10
        # @type Limit: Integer
        # @param OrderBy: 排序字段<li>1：插件名 pluginName</li>
        # @type OrderBy: String
        # @param OrderByType: 排序方式<li>0：升序 asc</li><li>1：降序 desc</li>
        # @type OrderByType: String
        # @param PluginType: 0：系统插件
        # @type PluginType: Integer

        attr_accessor :InstanceId, :Offset, :Limit, :OrderBy, :OrderByType, :PluginType

        def initialize(instanceid=nil, offset=nil, limit=nil, orderby=nil, orderbytype=nil, plugintype=nil)
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
          @OrderBy = orderby
          @OrderByType = orderbytype
          @PluginType = plugintype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          @PluginType = params['PluginType']
        end
      end

      # DescribeInstancePluginList返回参数结构体
      class DescribeInstancePluginListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 返回的插件个数
        # @type TotalCount: Integer
        # @param PluginList: 插件信息列表
        # @type PluginList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :PluginList, :RequestId

        def initialize(totalcount=nil, pluginlist=nil, requestid=nil)
          @TotalCount = totalcount
          @PluginList = pluginlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['PluginList'].nil?
            @PluginList = []
            params['PluginList'].each do |i|
              describeinstanceplugininfo_tmp = DescribeInstancePluginInfo.new
              describeinstanceplugininfo_tmp.deserialize(i)
              @PluginList << describeinstanceplugininfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstances请求参数结构体
      class DescribeInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>集群实例所属可用区，不传则默认所有可用区</p>
        # @type Zone: String
        # @param InstanceIds: <p>集群实例ID列表</p>
        # @type InstanceIds: Array
        # @param InstanceNames: <p>集群实例名称列表</p>
        # @type InstanceNames: Array
        # @param Offset: <p>分页起始值, 默认值0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页大小，默认值20</p>
        # @type Limit: Integer
        # @param OrderByKey: <p>排序字段<li>1：实例ID</li><li>2：实例名称</li><li>3：可用区</li><li>4：创建时间</li>若orderByKey未传递则按创建时间降序排序</p>
        # @type OrderByKey: Integer
        # @param OrderByType: <p>排序方式<li>0：升序</li><li>1：降序</li>若传递了orderByKey未传递orderByType, 则默认升序</p>
        # @type OrderByType: Integer
        # @param TagList: <p>节点标签信息列表</p>
        # @type TagList: Array
        # @param IpList: <p>私有网络vip列表</p>
        # @type IpList: Array
        # @param NodeIps: <p>集群节点IP列表</p>
        # @type NodeIps: Array
        # @param ZoneList: <p>可用区列表</p>
        # @type ZoneList: Array
        # @param HealthStatus: <p>健康状态筛列表:0表示绿色，1表示黄色，2表示红色,-1表示未知</p>
        # @type HealthStatus: Array
        # @param VpcIds: <p>Vpc列表 筛选项</p>
        # @type VpcIds: Array
        # @param CdcId: <p>cdc集群id</p>
        # @type CdcId: String

        attr_accessor :Zone, :InstanceIds, :InstanceNames, :Offset, :Limit, :OrderByKey, :OrderByType, :TagList, :IpList, :NodeIps, :ZoneList, :HealthStatus, :VpcIds, :CdcId

        def initialize(zone=nil, instanceids=nil, instancenames=nil, offset=nil, limit=nil, orderbykey=nil, orderbytype=nil, taglist=nil, iplist=nil, nodeips=nil, zonelist=nil, healthstatus=nil, vpcids=nil, cdcid=nil)
          @Zone = zone
          @InstanceIds = instanceids
          @InstanceNames = instancenames
          @Offset = offset
          @Limit = limit
          @OrderByKey = orderbykey
          @OrderByType = orderbytype
          @TagList = taglist
          @IpList = iplist
          @NodeIps = nodeips
          @ZoneList = zonelist
          @HealthStatus = healthstatus
          @VpcIds = vpcids
          @CdcId = cdcid
        end

        def deserialize(params)
          @Zone = params['Zone']
          @InstanceIds = params['InstanceIds']
          @InstanceNames = params['InstanceNames']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderByKey = params['OrderByKey']
          @OrderByType = params['OrderByType']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
          @IpList = params['IpList']
          @NodeIps = params['NodeIps']
          @ZoneList = params['ZoneList']
          @HealthStatus = params['HealthStatus']
          @VpcIds = params['VpcIds']
          @CdcId = params['CdcId']
        end
      end

      # DescribeInstances返回参数结构体
      class DescribeInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>返回的实例个数</p>
        # @type TotalCount: Integer
        # @param InstanceList: <p>实例详细信息列表</p>
        # @type InstanceList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceList, :RequestId

        def initialize(totalcount=nil, instancelist=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceList = instancelist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceList'].nil?
            @InstanceList = []
            params['InstanceList'].each do |i|
              instanceinfo_tmp = InstanceInfo.new
              instanceinfo_tmp.deserialize(i)
              @InstanceList << instanceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogstashInstanceLogs请求参数结构体
      class DescribeLogstashInstanceLogsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param LogType: 日志类型，默认值为1
        # <li>1, 主日志</li>
        # <li>2, 慢日志</li>
        # <li>3, GC日志</li>
        # @type LogType: Integer
        # @param SearchKey: 搜索词，支持LUCENE语法，如 level:WARN、ip:1.1.1.1、message:test-index等
        # @type SearchKey: String
        # @param StartTime: 日志开始时间，格式为YYYY-MM-DD HH:MM:SS, 如2019-01-22 20:15:53
        # @type StartTime: String
        # @param EndTime: 日志结束时间，格式为YYYY-MM-DD HH:MM:SS, 如2019-01-22 20:15:53
        # @type EndTime: String
        # @param Offset: 分页起始值, 默认值为0
        # @type Offset: Integer
        # @param Limit: 分页大小，默认值为100，最大值100
        # @type Limit: Integer
        # @param OrderByType: 时间排序方式，默认值为0
        # <li>0, 降序</li>
        # <li>1, 升序</li>
        # @type OrderByType: Integer

        attr_accessor :InstanceId, :LogType, :SearchKey, :StartTime, :EndTime, :Offset, :Limit, :OrderByType

        def initialize(instanceid=nil, logtype=nil, searchkey=nil, starttime=nil, endtime=nil, offset=nil, limit=nil, orderbytype=nil)
          @InstanceId = instanceid
          @LogType = logtype
          @SearchKey = searchkey
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
          @OrderByType = orderbytype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LogType = params['LogType']
          @SearchKey = params['SearchKey']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderByType = params['OrderByType']
        end
      end

      # DescribeLogstashInstanceLogs返回参数结构体
      class DescribeLogstashInstanceLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 返回的日志条数
        # @type TotalCount: Integer
        # @param InstanceLogList: 日志详细信息列表
        # @type InstanceLogList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceLogList, :RequestId

        def initialize(totalcount=nil, instanceloglist=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceLogList = instanceloglist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceLogList'].nil?
            @InstanceLogList = []
            params['InstanceLogList'].each do |i|
              instancelog_tmp = InstanceLog.new
              instancelog_tmp.deserialize(i)
              @InstanceLogList << instancelog_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogstashInstanceOperations请求参数结构体
      class DescribeLogstashInstanceOperationsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param StartTime: 起始时间, e.g. "2019-03-07 16:30:39"
        # @type StartTime: String
        # @param EndTime: 结束时间, e.g. "2019-03-30 20:18:03"
        # @type EndTime: String
        # @param Offset: 分页起始值
        # @type Offset: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer

        attr_accessor :InstanceId, :StartTime, :EndTime, :Offset, :Limit

        def initialize(instanceid=nil, starttime=nil, endtime=nil, offset=nil, limit=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeLogstashInstanceOperations返回参数结构体
      class DescribeLogstashInstanceOperationsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 操作记录总数
        # @type TotalCount: Integer
        # @param Operations: 操作记录
        # @type Operations: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Operations, :RequestId

        def initialize(totalcount=nil, operations=nil, requestid=nil)
          @TotalCount = totalcount
          @Operations = operations
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Operations'].nil?
            @Operations = []
            params['Operations'].each do |i|
              operation_tmp = Operation.new
              operation_tmp.deserialize(i)
              @Operations << operation_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogstashInstances请求参数结构体
      class DescribeLogstashInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Zone: 实例所属可用区，不传则默认所有可用区
        # @type Zone: String
        # @param InstanceIds: 实例ID列表
        # @type InstanceIds: Array
        # @param InstanceNames: 实例名称列表
        # @type InstanceNames: Array
        # @param Offset: 分页起始值, 默认值0
        # @type Offset: Integer
        # @param Limit: 分页大小，默认值20
        # @type Limit: Integer
        # @param OrderByKey: 排序字段<li>1：实例ID</li><li>2：实例名称</li><li>3：可用区</li><li>4：创建时间</li>若orderKey未传递则按创建时间降序排序
        # @type OrderByKey: Integer
        # @param OrderByType: 排序方式<li>0：升序</li><li>1：降序</li>若传递了orderByKey未传递orderByType, 则默认升序
        # @type OrderByType: Integer
        # @param VpcIds: VpcId 筛选项
        # @type VpcIds: Array
        # @param TagList: 标签信息列表
        # @type TagList: Array

        attr_accessor :Zone, :InstanceIds, :InstanceNames, :Offset, :Limit, :OrderByKey, :OrderByType, :VpcIds, :TagList

        def initialize(zone=nil, instanceids=nil, instancenames=nil, offset=nil, limit=nil, orderbykey=nil, orderbytype=nil, vpcids=nil, taglist=nil)
          @Zone = zone
          @InstanceIds = instanceids
          @InstanceNames = instancenames
          @Offset = offset
          @Limit = limit
          @OrderByKey = orderbykey
          @OrderByType = orderbytype
          @VpcIds = vpcids
          @TagList = taglist
        end

        def deserialize(params)
          @Zone = params['Zone']
          @InstanceIds = params['InstanceIds']
          @InstanceNames = params['InstanceNames']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderByKey = params['OrderByKey']
          @OrderByType = params['OrderByType']
          @VpcIds = params['VpcIds']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
        end
      end

      # DescribeLogstashInstances返回参数结构体
      class DescribeLogstashInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 返回的实例个数
        # @type TotalCount: Integer
        # @param InstanceList: 实例详细信息列表
        # @type InstanceList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceList, :RequestId

        def initialize(totalcount=nil, instancelist=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceList = instancelist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceList'].nil?
            @InstanceList = []
            params['InstanceList'].each do |i|
              logstashinstanceinfo_tmp = LogstashInstanceInfo.new
              logstashinstanceinfo_tmp.deserialize(i)
              @InstanceList << logstashinstanceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogstashPipelines请求参数结构体
      class DescribeLogstashPipelinesRequest < TencentCloud::Common::AbstractModel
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

      # DescribeLogstashPipelines返回参数结构体
      class DescribeLogstashPipelinesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 管道总数
        # @type TotalCount: Integer
        # @param LogstashPipelineList: 管道列表
        # @type LogstashPipelineList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :LogstashPipelineList, :RequestId

        def initialize(totalcount=nil, logstashpipelinelist=nil, requestid=nil)
          @TotalCount = totalcount
          @LogstashPipelineList = logstashpipelinelist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['LogstashPipelineList'].nil?
            @LogstashPipelineList = []
            params['LogstashPipelineList'].each do |i|
              logstashpipelineinfo_tmp = LogstashPipelineInfo.new
              logstashpipelineinfo_tmp.deserialize(i)
              @LogstashPipelineList << logstashpipelineinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogstashViews请求参数结构体
      class DescribeLogstashViewsRequest < TencentCloud::Common::AbstractModel
        # @param LogstashInstanceId: longstash集群ID
        # @type LogstashInstanceId: String

        attr_accessor :LogstashInstanceId

        def initialize(logstashinstanceid=nil)
          @LogstashInstanceId = logstashinstanceid
        end

        def deserialize(params)
          @LogstashInstanceId = params['LogstashInstanceId']
        end
      end

      # DescribeLogstashViews返回参数结构体
      class DescribeLogstashViewsResponse < TencentCloud::Common::AbstractModel
        # @param NodesView: Logstash节点维度视图
        # @type NodesView: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NodesView, :RequestId

        def initialize(nodesview=nil, requestid=nil)
          @NodesView = nodesview
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NodesView'].nil?
            @NodesView = []
            params['NodesView'].each do |i|
              logstashnodeview_tmp = LogstashNodeView.new
              logstashnodeview_tmp.deserialize(i)
              @NodesView << logstashnodeview_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRegions请求参数结构体
      class DescribeRegionsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeRegions返回参数结构体
      class DescribeRegionsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 地域总数
        # @type TotalCount: Integer
        # @param RegionSet: 地域详细信息
        # @type RegionSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RegionSet, :RequestId

        def initialize(totalcount=nil, regionset=nil, requestid=nil)
          @TotalCount = totalcount
          @RegionSet = regionset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['RegionSet'].nil?
            @RegionSet = []
            params['RegionSet'].each do |i|
              regionsdata_tmp = RegionsData.new
              regionsdata_tmp.deserialize(i)
              @RegionSet << regionsdata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRequestInstancePolicy请求参数结构体
      class DescribeRequestInstancePolicyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群id</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeRequestInstancePolicy返回参数结构体
      class DescribeRequestInstancePolicyResponse < TencentCloud::Common::AbstractModel
        # @param GetPaths: <p>GET路径可请求的命令合集</p>
        # @type GetPaths: Array
        # @param PostPaths: <p>POST路径可请求的命令合集</p>
        # @type PostPaths: Array
        # @param PutPaths: <p>PUT路径可请求的命令合集</p>
        # @type PutPaths: Array
        # @param IsDefault: <p>是否是默认的参数</p>
        # @type IsDefault: Boolean
        # @param UpdateTime: <p>变更时间</p>
        # @type UpdateTime: String
        # @param Operator: <p>变更人</p>
        # @type Operator: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GetPaths, :PostPaths, :PutPaths, :IsDefault, :UpdateTime, :Operator, :RequestId

        def initialize(getpaths=nil, postpaths=nil, putpaths=nil, isdefault=nil, updatetime=nil, operator=nil, requestid=nil)
          @GetPaths = getpaths
          @PostPaths = postpaths
          @PutPaths = putpaths
          @IsDefault = isdefault
          @UpdateTime = updatetime
          @Operator = operator
          @RequestId = requestid
        end

        def deserialize(params)
          @GetPaths = params['GetPaths']
          @PostPaths = params['PostPaths']
          @PutPaths = params['PutPaths']
          @IsDefault = params['IsDefault']
          @UpdateTime = params['UpdateTime']
          @Operator = params['Operator']
          @RequestId = params['RequestId']
        end
      end

      # DescribeServerlessInstances请求参数结构体
      class DescribeServerlessInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: 索引集群ID
        # @type InstanceIds: Array
        # @param IndexNames: 索引名
        # @type IndexNames: Array
        # @param Offset: 分页起始位置
        # @type Offset: Integer
        # @param Limit: 一页展示数量
        # @type Limit: Integer
        # @param OrderBy: 排序字段，支持索引名：IndexName、索引存储量：IndexStorage、索引创建时间：IndexCreateTime
        # @type OrderBy: String
        # @param IndexStatusList: 过滤索引状态
        # @type IndexStatusList: Array
        # @param Order: 排序顺序，支持asc、desc，默认为desc
        # @type Order: String
        # @param SpaceIds: 索引空间ID列表
        # @type SpaceIds: Array
        # @param DiSourceTypes: 数据链路数据源类型
        # @type DiSourceTypes: Array
        # @param TagList: 标签信息
        # @type TagList: Array

        attr_accessor :InstanceIds, :IndexNames, :Offset, :Limit, :OrderBy, :IndexStatusList, :Order, :SpaceIds, :DiSourceTypes, :TagList

        def initialize(instanceids=nil, indexnames=nil, offset=nil, limit=nil, orderby=nil, indexstatuslist=nil, order=nil, spaceids=nil, disourcetypes=nil, taglist=nil)
          @InstanceIds = instanceids
          @IndexNames = indexnames
          @Offset = offset
          @Limit = limit
          @OrderBy = orderby
          @IndexStatusList = indexstatuslist
          @Order = order
          @SpaceIds = spaceids
          @DiSourceTypes = disourcetypes
          @TagList = taglist
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
          @IndexNames = params['IndexNames']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderBy = params['OrderBy']
          @IndexStatusList = params['IndexStatusList']
          @Order = params['Order']
          @SpaceIds = params['SpaceIds']
          @DiSourceTypes = params['DiSourceTypes']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
        end
      end

      # DescribeServerlessInstances返回参数结构体
      class DescribeServerlessInstancesResponse < TencentCloud::Common::AbstractModel
        # @param IndexMetaFields: 索引元数据字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexMetaFields: Array
        # @param TotalCount: 查询总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IndexMetaFields, :TotalCount, :RequestId

        def initialize(indexmetafields=nil, totalcount=nil, requestid=nil)
          @IndexMetaFields = indexmetafields
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['IndexMetaFields'].nil?
            @IndexMetaFields = []
            params['IndexMetaFields'].each do |i|
              serverlessindexmetafield_tmp = ServerlessIndexMetaField.new
              serverlessindexmetafield_tmp.deserialize(i)
              @IndexMetaFields << serverlessindexmetafield_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeServerlessMetrics请求参数结构体
      class DescribeServerlessMetricsRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: space空间id
        # @type SpaceId: String
        # @param IndexId: index索引id
        # @type IndexId: String
        # @param MetricType: 指标类型，暂时只支持Storage(存储大小),AllMetric(所有存储指标：索引流量、存储大小、文档数量、读请求和写请求)
        # @type MetricType: Array
        # @param DurationType: 时间长度类型DurationType(1: 3小时, 2: 昨天1天,3: 今日0点到现在)
        # @type DurationType: Integer
        # @param BatchIndexList: 索引数据
        # @type BatchIndexList: Array

        attr_accessor :SpaceId, :IndexId, :MetricType, :DurationType, :BatchIndexList

        def initialize(spaceid=nil, indexid=nil, metrictype=nil, durationtype=nil, batchindexlist=nil)
          @SpaceId = spaceid
          @IndexId = indexid
          @MetricType = metrictype
          @DurationType = durationtype
          @BatchIndexList = batchindexlist
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @IndexId = params['IndexId']
          @MetricType = params['MetricType']
          @DurationType = params['DurationType']
          @BatchIndexList = params['BatchIndexList']
        end
      end

      # DescribeServerlessMetrics返回参数结构体
      class DescribeServerlessMetricsResponse < TencentCloud::Common::AbstractModel
        # @param Storage: storage指标值，单位byte
        # @type Storage: Float
        # @param IndexTraffic: IndexTraffic指标值，单位byte
        # @type IndexTraffic: Float
        # @param ReadReqTimes: 读请求数，单位次数
        # @type ReadReqTimes: Integer
        # @param WriteReqTimes: 写请求数，单位次数
        # @type WriteReqTimes: Integer
        # @param DocCount: 文档数量，单位个数
        # @type DocCount: Integer
        # @param MetricMapList: 指标数据数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetricMapList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Storage, :IndexTraffic, :ReadReqTimes, :WriteReqTimes, :DocCount, :MetricMapList, :RequestId

        def initialize(storage=nil, indextraffic=nil, readreqtimes=nil, writereqtimes=nil, doccount=nil, metricmaplist=nil, requestid=nil)
          @Storage = storage
          @IndexTraffic = indextraffic
          @ReadReqTimes = readreqtimes
          @WriteReqTimes = writereqtimes
          @DocCount = doccount
          @MetricMapList = metricmaplist
          @RequestId = requestid
        end

        def deserialize(params)
          @Storage = params['Storage']
          @IndexTraffic = params['IndexTraffic']
          @ReadReqTimes = params['ReadReqTimes']
          @WriteReqTimes = params['WriteReqTimes']
          @DocCount = params['DocCount']
          unless params['MetricMapList'].nil?
            @MetricMapList = []
            params['MetricMapList'].each do |i|
              metricmapbyindexid_tmp = MetricMapByIndexId.new
              metricmapbyindexid_tmp.deserialize(i)
              @MetricMapList << metricmapbyindexid_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeServerlessSpaceUser请求参数结构体
      class DescribeServerlessSpaceUserRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: 空间的ID
        # @type SpaceId: String
        # @param Offset: 游标
        # @type Offset: Integer
        # @param Limit: 页条数
        # @type Limit: Integer
        # @param UserNames: 用户名列表过滤
        # @type UserNames: Array
        # @param UserTypes: 用户类型
        # @type UserTypes: Array
        # @param PrivilegeTypes: 权限类型
        # @type PrivilegeTypes: Array

        attr_accessor :SpaceId, :Offset, :Limit, :UserNames, :UserTypes, :PrivilegeTypes

        def initialize(spaceid=nil, offset=nil, limit=nil, usernames=nil, usertypes=nil, privilegetypes=nil)
          @SpaceId = spaceid
          @Offset = offset
          @Limit = limit
          @UserNames = usernames
          @UserTypes = usertypes
          @PrivilegeTypes = privilegetypes
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @UserNames = params['UserNames']
          @UserTypes = params['UserTypes']
          @PrivilegeTypes = params['PrivilegeTypes']
        end
      end

      # DescribeServerlessSpaceUser返回参数结构体
      class DescribeServerlessSpaceUserResponse < TencentCloud::Common::AbstractModel
        # @param ServerlessSpaceUsers: 用户数组
        # @type ServerlessSpaceUsers: Array
        # @param TotalCount: 用户总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ServerlessSpaceUsers, :TotalCount, :RequestId

        def initialize(serverlessspaceusers=nil, totalcount=nil, requestid=nil)
          @ServerlessSpaceUsers = serverlessspaceusers
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ServerlessSpaceUsers'].nil?
            @ServerlessSpaceUsers = []
            params['ServerlessSpaceUsers'].each do |i|
              serverlessspaceuser_tmp = ServerlessSpaceUser.new
              serverlessspaceuser_tmp.deserialize(i)
              @ServerlessSpaceUsers << serverlessspaceuser_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeServerlessSpaces请求参数结构体
      class DescribeServerlessSpacesRequest < TencentCloud::Common::AbstractModel
        # @param SpaceIds: 过滤的空间ID
        # @type SpaceIds: Array
        # @param SpaceNames: 过滤的空间名
        # @type SpaceNames: Array
        # @param Order: 排序顺序，支持升序asc、降序desc
        # @type Order: String
        # @param OrderBy: 排序字段，支持空间创建时间SpaceCreateTime
        # @type OrderBy: String
        # @param VpcIds: vpcId信息数组
        # @type VpcIds: Array
        # @param Offset: 分页起始
        # @type Offset: Integer
        # @param Limit: 分页条数
        # @type Limit: Integer
        # @param TagList: 标签信息
        # @type TagList: Array

        attr_accessor :SpaceIds, :SpaceNames, :Order, :OrderBy, :VpcIds, :Offset, :Limit, :TagList

        def initialize(spaceids=nil, spacenames=nil, order=nil, orderby=nil, vpcids=nil, offset=nil, limit=nil, taglist=nil)
          @SpaceIds = spaceids
          @SpaceNames = spacenames
          @Order = order
          @OrderBy = orderby
          @VpcIds = vpcids
          @Offset = offset
          @Limit = limit
          @TagList = taglist
        end

        def deserialize(params)
          @SpaceIds = params['SpaceIds']
          @SpaceNames = params['SpaceNames']
          @Order = params['Order']
          @OrderBy = params['OrderBy']
          @VpcIds = params['VpcIds']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
        end
      end

      # DescribeServerlessSpaces返回参数结构体
      class DescribeServerlessSpacesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param ServerlessSpaces: Serverless空间信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServerlessSpaces: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ServerlessSpaces, :RequestId

        def initialize(totalcount=nil, serverlessspaces=nil, requestid=nil)
          @TotalCount = totalcount
          @ServerlessSpaces = serverlessspaces
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ServerlessSpaces'].nil?
            @ServerlessSpaces = []
            params['ServerlessSpaces'].each do |i|
              serverlessspace_tmp = ServerlessSpace.new
              serverlessspace_tmp.deserialize(i)
              @ServerlessSpaces << serverlessspace_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSnapshotViews请求参数结构体
      class DescribeSnapshotViewsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群实例ID</p>
        # @type InstanceId: Array
        # @param State: <p>快照状态，IN_PROGRESS,SUCCESS,FAILED,PARTIAL</p>
        # @type State: Array
        # @param UserBackUp: <p>创建方式: true(手动备份); false(自动备份); 空字符串表示全部</p>
        # @type UserBackUp: String
        # @param Duration: <p>时间范围, 最近多少天, 0表示查询所有时间范围</p>
        # @type Duration: Integer

        attr_accessor :InstanceId, :State, :UserBackUp, :Duration

        def initialize(instanceid=nil, state=nil, userbackup=nil, duration=nil)
          @InstanceId = instanceid
          @State = state
          @UserBackUp = userbackup
          @Duration = duration
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @State = params['State']
          @UserBackUp = params['UserBackUp']
          @Duration = params['Duration']
        end
      end

      # DescribeSnapshotViews返回参数结构体
      class DescribeSnapshotViewsResponse < TencentCloud::Common::AbstractModel
        # @param Snapshots: <p>快照信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Snapshots: Array
        # @param FailedMsgs: <p>集群快照获取失败信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailedMsgs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Snapshots, :FailedMsgs, :RequestId

        def initialize(snapshots=nil, failedmsgs=nil, requestid=nil)
          @Snapshots = snapshots
          @FailedMsgs = failedmsgs
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Snapshots'].nil?
            @Snapshots = []
            params['Snapshots'].each do |i|
              snapshots_tmp = Snapshots.new
              snapshots_tmp.deserialize(i)
              @Snapshots << snapshots_tmp
            end
          end
          @FailedMsgs = params['FailedMsgs']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSpaceKibanaTools请求参数结构体
      class DescribeSpaceKibanaToolsRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: space的ID
        # @type SpaceId: String

        attr_accessor :SpaceId

        def initialize(spaceid=nil)
          @SpaceId = spaceid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeSpaceKibanaTools返回参数结构体
      class DescribeSpaceKibanaToolsResponse < TencentCloud::Common::AbstractModel
        # @param KibanaToken: 该token用于登录内嵌kibana
        # @type KibanaToken: String
        # @param ExpireTime: token的过期时间
        # @type ExpireTime: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KibanaToken, :ExpireTime, :RequestId

        def initialize(kibanatoken=nil, expiretime=nil, requestid=nil)
          @KibanaToken = kibanatoken
          @ExpireTime = expiretime
          @RequestId = requestid
        end

        def deserialize(params)
          @KibanaToken = params['KibanaToken']
          @ExpireTime = params['ExpireTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeUpgrade请求参数结构体
      class DescribeUpgradeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>需要升级的实例ID</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeUpgrade返回参数结构体
      class DescribeUpgradeResponse < TencentCloud::Common::AbstractModel
        # @param EsVersions: <p>可以升级到的大版本</p>
        # @type EsVersions: Array
        # @param EsLicenses: <p>可以升级到的商业特性</p>
        # @type EsLicenses: Array
        # @param EsSubProducts: <p>可以升级到的子产品</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsSubProducts: Array
        # @param EsRealLicenses: <p>可以升级到的商业特性</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsRealLicenses: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EsVersions, :EsLicenses, :EsSubProducts, :EsRealLicenses, :RequestId

        def initialize(esversions=nil, eslicenses=nil, essubproducts=nil, esreallicenses=nil, requestid=nil)
          @EsVersions = esversions
          @EsLicenses = eslicenses
          @EsSubProducts = essubproducts
          @EsRealLicenses = esreallicenses
          @RequestId = requestid
        end

        def deserialize(params)
          @EsVersions = params['EsVersions']
          @EsLicenses = params['EsLicenses']
          @EsSubProducts = params['EsSubProducts']
          @EsRealLicenses = params['EsRealLicenses']
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserCosSnapshotList请求参数结构体
      class DescribeUserCosSnapshotListRequest < TencentCloud::Common::AbstractModel
        # @param CosBucket: <p>cos桶名</p>
        # @type CosBucket: String
        # @param BasePath: <p>bucket 桶下的备份路径</p>
        # @type BasePath: String
        # @param ClusterInstanceId: <p>云上集群迁移集群名</p>
        # @type ClusterInstanceId: String
        # @param PaasEsRepository: <p>es 集群仓库</p>
        # @type PaasEsRepository: String

        attr_accessor :CosBucket, :BasePath, :ClusterInstanceId, :PaasEsRepository

        def initialize(cosbucket=nil, basepath=nil, clusterinstanceid=nil, paasesrepository=nil)
          @CosBucket = cosbucket
          @BasePath = basepath
          @ClusterInstanceId = clusterinstanceid
          @PaasEsRepository = paasesrepository
        end

        def deserialize(params)
          @CosBucket = params['CosBucket']
          @BasePath = params['BasePath']
          @ClusterInstanceId = params['ClusterInstanceId']
          @PaasEsRepository = params['PaasEsRepository']
        end
      end

      # DescribeUserCosSnapshotList返回参数结构体
      class DescribeUserCosSnapshotListResponse < TencentCloud::Common::AbstractModel
        # @param CosSnapshotInfoList: <p>cos 快照信息列表</p>
        # @type CosSnapshotInfoList: Array
        # @param TotalCount: <p>cos 快照数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CosSnapshotInfoList, :TotalCount, :RequestId

        def initialize(cossnapshotinfolist=nil, totalcount=nil, requestid=nil)
          @CosSnapshotInfoList = cossnapshotinfolist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CosSnapshotInfoList'].nil?
            @CosSnapshotInfoList = []
            params['CosSnapshotInfoList'].each do |i|
              cossnapshotinfo_tmp = CosSnapShotInfo.new
              cossnapshotinfo_tmp.deserialize(i)
              @CosSnapshotInfoList << cossnapshotinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeViews请求参数结构体
      class DescribeViewsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeViews返回参数结构体
      class DescribeViewsResponse < TencentCloud::Common::AbstractModel
        # @param ClusterView: 集群维度视图
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterView: :class:`Tencentcloud::Es.v20180416.models.ClusterView`
        # @param NodesView: 节点维度视图
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodesView: Array
        # @param KibanasView: Kibana维度视图
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanasView: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterView, :NodesView, :KibanasView, :RequestId

        def initialize(clusterview=nil, nodesview=nil, kibanasview=nil, requestid=nil)
          @ClusterView = clusterview
          @NodesView = nodesview
          @KibanasView = kibanasview
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClusterView'].nil?
            @ClusterView = ClusterView.new
            @ClusterView.deserialize(params['ClusterView'])
          end
          unless params['NodesView'].nil?
            @NodesView = []
            params['NodesView'].each do |i|
              nodeview_tmp = NodeView.new
              nodeview_tmp.deserialize(i)
              @NodesView << nodeview_tmp
            end
          end
          unless params['KibanasView'].nil?
            @KibanasView = []
            params['KibanasView'].each do |i|
              kibanaview_tmp = KibanaView.new
              kibanaview_tmp.deserialize(i)
              @KibanasView << kibanaview_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 数据接入信息
      class DiData < TencentCloud::Common::AbstractModel
        # @param DiId: 数据接入id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiId: String
        # @param CreateTime: 数据接入创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param Status: 数据接入状态，0处理中，1正常，-2删除中，-3已删除
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param DiDataSourceCvm: cvm数据源信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiDataSourceCvm: :class:`Tencentcloud::Es.v20180416.models.DiDataSourceCvm`
        # @param DiDataSourceTke: tke数据源信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiDataSourceTke: :class:`Tencentcloud::Es.v20180416.models.DiDataSourceTke`
        # @param DiDataSinkServerless: serverless目的端信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiDataSinkServerless: :class:`Tencentcloud::Es.v20180416.models.DiDataSinkServerless`
        # @param DiDataSourceType: 数据接入类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiDataSourceType: String

        attr_accessor :DiId, :CreateTime, :Status, :DiDataSourceCvm, :DiDataSourceTke, :DiDataSinkServerless, :DiDataSourceType

        def initialize(diid=nil, createtime=nil, status=nil, didatasourcecvm=nil, didatasourcetke=nil, didatasinkserverless=nil, didatasourcetype=nil)
          @DiId = diid
          @CreateTime = createtime
          @Status = status
          @DiDataSourceCvm = didatasourcecvm
          @DiDataSourceTke = didatasourcetke
          @DiDataSinkServerless = didatasinkserverless
          @DiDataSourceType = didatasourcetype
        end

        def deserialize(params)
          @DiId = params['DiId']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          unless params['DiDataSourceCvm'].nil?
            @DiDataSourceCvm = DiDataSourceCvm.new
            @DiDataSourceCvm.deserialize(params['DiDataSourceCvm'])
          end
          unless params['DiDataSourceTke'].nil?
            @DiDataSourceTke = DiDataSourceTke.new
            @DiDataSourceTke.deserialize(params['DiDataSourceTke'])
          end
          unless params['DiDataSinkServerless'].nil?
            @DiDataSinkServerless = DiDataSinkServerless.new
            @DiDataSinkServerless.deserialize(params['DiDataSinkServerless'])
          end
          @DiDataSourceType = params['DiDataSourceType']
        end
      end

      # 数据接入serverless目的端信息
      class DiDataSinkServerless < TencentCloud::Common::AbstractModel
        # @param ServerlessId: serverless实例id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServerlessId: String

        attr_accessor :ServerlessId

        def initialize(serverlessid=nil)
          @ServerlessId = serverlessid
        end

        def deserialize(params)
          @ServerlessId = params['ServerlessId']
        end
      end

      # 数据接入cvm数据源信息
      class DiDataSourceCvm < TencentCloud::Common::AbstractModel
        # @param VpcId: vpc id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param LogPaths: 采集路径列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogPaths: Array
        # @param CvmInstances: cvm实例信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CvmInstances: Array
        # @param CollectorId: 采集器id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CollectorId: String

        attr_accessor :VpcId, :LogPaths, :CvmInstances, :CollectorId

        def initialize(vpcid=nil, logpaths=nil, cvminstances=nil, collectorid=nil)
          @VpcId = vpcid
          @LogPaths = logpaths
          @CvmInstances = cvminstances
          @CollectorId = collectorid
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @LogPaths = params['LogPaths']
          unless params['CvmInstances'].nil?
            @CvmInstances = []
            params['CvmInstances'].each do |i|
              didatasourcecvminstance_tmp = DiDataSourceCvmInstance.new
              didatasourcecvminstance_tmp.deserialize(i)
              @CvmInstances << didatasourcecvminstance_tmp
            end
          end
          @CollectorId = params['CollectorId']
        end
      end

      # 数据接入cvm实例信息
      class DiDataSourceCvmInstance < TencentCloud::Common::AbstractModel
        # @param InstanceId: cvm实例id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param VpcId: vpc id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: 子网id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param ErrMsg: 错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrMsg: String

        attr_accessor :InstanceId, :VpcId, :SubnetId, :ErrMsg

        def initialize(instanceid=nil, vpcid=nil, subnetid=nil, errmsg=nil)
          @InstanceId = instanceid
          @VpcId = vpcid
          @SubnetId = subnetid
          @ErrMsg = errmsg
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @ErrMsg = params['ErrMsg']
        end
      end

      # 数据接入tke数据源信息
      class DiDataSourceTke < TencentCloud::Common::AbstractModel
        # @param VpcId: vpc id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param TkeId: tke实例id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TkeId: String
        # @param CollectorId: 采集器id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CollectorId: String
        # @param CollectorName: 采集源名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CollectorName: String
        # @param CollectorType: 采集器类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CollectorType: String
        # @param CollectorVersion: 采集器版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CollectorVersion: String
        # @param IncludeNamespaces: tke包含的命名空间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IncludeNamespaces: Array
        # @param ExcludeNamespaces: tke不包含的命名空间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExcludeNamespaces: Array
        # @param PodLabelKeys: tke pod标签名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodLabelKeys: Array
        # @param PodLabelValues: tke pod标签值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodLabelValues: Array
        # @param ContainerName: tke容器名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContainerName: String
        # @param ConfigContent: tke采集器beat配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigContent: String
        # @param InputType: /
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputType: String
        # @param InputPath: TKE 日志采集路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputPath: String

        attr_accessor :VpcId, :TkeId, :CollectorId, :CollectorName, :CollectorType, :CollectorVersion, :IncludeNamespaces, :ExcludeNamespaces, :PodLabelKeys, :PodLabelValues, :ContainerName, :ConfigContent, :InputType, :InputPath

        def initialize(vpcid=nil, tkeid=nil, collectorid=nil, collectorname=nil, collectortype=nil, collectorversion=nil, includenamespaces=nil, excludenamespaces=nil, podlabelkeys=nil, podlabelvalues=nil, containername=nil, configcontent=nil, inputtype=nil, inputpath=nil)
          @VpcId = vpcid
          @TkeId = tkeid
          @CollectorId = collectorid
          @CollectorName = collectorname
          @CollectorType = collectortype
          @CollectorVersion = collectorversion
          @IncludeNamespaces = includenamespaces
          @ExcludeNamespaces = excludenamespaces
          @PodLabelKeys = podlabelkeys
          @PodLabelValues = podlabelvalues
          @ContainerName = containername
          @ConfigContent = configcontent
          @InputType = inputtype
          @InputPath = inputpath
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @TkeId = params['TkeId']
          @CollectorId = params['CollectorId']
          @CollectorName = params['CollectorName']
          @CollectorType = params['CollectorType']
          @CollectorVersion = params['CollectorVersion']
          @IncludeNamespaces = params['IncludeNamespaces']
          @ExcludeNamespaces = params['ExcludeNamespaces']
          @PodLabelKeys = params['PodLabelKeys']
          @PodLabelValues = params['PodLabelValues']
          @ContainerName = params['ContainerName']
          @ConfigContent = params['ConfigContent']
          @InputType = params['InputType']
          @InputPath = params['InputPath']
        end
      end

      # 数据接入serverless目的端
      class DiSinkServerless < TencentCloud::Common::AbstractModel
        # @param ServerlessId: serverless实例ID
        # @type ServerlessId: String

        attr_accessor :ServerlessId

        def initialize(serverlessid=nil)
          @ServerlessId = serverlessid
        end

        def deserialize(params)
          @ServerlessId = params['ServerlessId']
        end
      end

      # 数据接入cvm数据源
      class DiSourceCvm < TencentCloud::Common::AbstractModel
        # @param VpcId: <p>数据源所属vpc id，创建后不允许修改</p>
        # @type VpcId: String
        # @param CvmIds: <p>cvm列表</p>
        # @type CvmIds: Array
        # @param LogPaths: <p>采集路径列表，支持通配符</p>
        # @type LogPaths: Array

        attr_accessor :VpcId, :CvmIds, :LogPaths

        def initialize(vpcid=nil, cvmids=nil, logpaths=nil)
          @VpcId = vpcid
          @CvmIds = cvmids
          @LogPaths = logpaths
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @CvmIds = params['CvmIds']
          @LogPaths = params['LogPaths']
        end
      end

      # 数据接入tke数据源
      class DiSourceTke < TencentCloud::Common::AbstractModel
        # @param VpcId: <p>数据源所属vpc id，创建后不允许修改</p>
        # @type VpcId: String
        # @param TkeId: <p>tke实例id，创建后不允许修改</p>
        # @type TkeId: String
        # @param IncludeNamespaces: <p>tke包含的命名空间</p>
        # @type IncludeNamespaces: Array
        # @param ExcludeNamespaces: <p>tke不包含的命名空间</p>
        # @type ExcludeNamespaces: Array
        # @param ContainerName: <p>tke容器名称</p>
        # @type ContainerName: String
        # @param LogFilters: <p>tke日志内容过滤</p>
        # @type LogFilters: String
        # @param ConfigContent: <p>tke beats配置项</p>
        # @type ConfigContent: String
        # @param PodLabel: <p>tke pod标签</p>
        # @type PodLabel: Array
        # @param InputType: <p>/</p>
        # @type InputType: String
        # @param InputPath: <p>tke 日志采集路径</p>
        # @type InputPath: String

        attr_accessor :VpcId, :TkeId, :IncludeNamespaces, :ExcludeNamespaces, :ContainerName, :LogFilters, :ConfigContent, :PodLabel, :InputType, :InputPath

        def initialize(vpcid=nil, tkeid=nil, includenamespaces=nil, excludenamespaces=nil, containername=nil, logfilters=nil, configcontent=nil, podlabel=nil, inputtype=nil, inputpath=nil)
          @VpcId = vpcid
          @TkeId = tkeid
          @IncludeNamespaces = includenamespaces
          @ExcludeNamespaces = excludenamespaces
          @ContainerName = containername
          @LogFilters = logfilters
          @ConfigContent = configcontent
          @PodLabel = podlabel
          @InputType = inputtype
          @InputPath = inputpath
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @TkeId = params['TkeId']
          @IncludeNamespaces = params['IncludeNamespaces']
          @ExcludeNamespaces = params['ExcludeNamespaces']
          @ContainerName = params['ContainerName']
          @LogFilters = params['LogFilters']
          @ConfigContent = params['ConfigContent']
          unless params['PodLabel'].nil?
            @PodLabel = []
            params['PodLabel'].each do |i|
              disourcetkepodlabel_tmp = DiSourceTkePodLabel.new
              disourcetkepodlabel_tmp.deserialize(i)
              @PodLabel << disourcetkepodlabel_tmp
            end
          end
          @InputType = params['InputType']
          @InputPath = params['InputPath']
        end
      end

      # tke pod标签
      class DiSourceTkePodLabel < TencentCloud::Common::AbstractModel
        # @param Key: 标签key
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: 标签value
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

      # DiagnoseInstance请求参数结构体
      class DiagnoseInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES实例ID
        # @type InstanceId: String
        # @param DiagnoseJobs: 需要触发的诊断项
        # @type DiagnoseJobs: Array
        # @param DiagnoseIndices: 需要诊断的索引，支持通配符
        # @type DiagnoseIndices: String

        attr_accessor :InstanceId, :DiagnoseJobs, :DiagnoseIndices

        def initialize(instanceid=nil, diagnosejobs=nil, diagnoseindices=nil)
          @InstanceId = instanceid
          @DiagnoseJobs = diagnosejobs
          @DiagnoseIndices = diagnoseindices
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @DiagnoseJobs = params['DiagnoseJobs']
          @DiagnoseIndices = params['DiagnoseIndices']
        end
      end

      # DiagnoseInstance返回参数结构体
      class DiagnoseInstanceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 智能运维支持的诊断项和元信息
      class DiagnoseJobMeta < TencentCloud::Common::AbstractModel
        # @param JobName: 智能运维诊断项英文名
        # @type JobName: String
        # @param JobZhName: 智能运维诊断项中文名
        # @type JobZhName: String
        # @param JobDescription: 智能运维诊断项描述
        # @type JobDescription: String

        attr_accessor :JobName, :JobZhName, :JobDescription

        def initialize(jobname=nil, jobzhname=nil, jobdescription=nil)
          @JobName = jobname
          @JobZhName = jobzhname
          @JobDescription = jobdescription
        end

        def deserialize(params)
          @JobName = params['JobName']
          @JobZhName = params['JobZhName']
          @JobDescription = params['JobDescription']
        end
      end

      # 智能运维诊断项结果
      class DiagnoseJobResult < TencentCloud::Common::AbstractModel
        # @param JobName: 诊断项名
        # @type JobName: String
        # @param Status: 诊断项状态：-2失败，-1待重试，0运行中，1成功
        # @type Status: Integer
        # @param Score: 诊断项得分
        # @type Score: Integer
        # @param Summary: 诊断摘要
        # @type Summary: String
        # @param Advise: 诊断建议
        # @type Advise: String
        # @param Detail: 诊断详情
        # @type Detail: String
        # @param MetricDetails: 诊断指标详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetricDetails: Array
        # @param LogDetails: 诊断日志详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogDetails: Array
        # @param SettingDetails: 诊断配置详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SettingDetails: Array

        attr_accessor :JobName, :Status, :Score, :Summary, :Advise, :Detail, :MetricDetails, :LogDetails, :SettingDetails

        def initialize(jobname=nil, status=nil, score=nil, summary=nil, advise=nil, detail=nil, metricdetails=nil, logdetails=nil, settingdetails=nil)
          @JobName = jobname
          @Status = status
          @Score = score
          @Summary = summary
          @Advise = advise
          @Detail = detail
          @MetricDetails = metricdetails
          @LogDetails = logdetails
          @SettingDetails = settingdetails
        end

        def deserialize(params)
          @JobName = params['JobName']
          @Status = params['Status']
          @Score = params['Score']
          @Summary = params['Summary']
          @Advise = params['Advise']
          @Detail = params['Detail']
          unless params['MetricDetails'].nil?
            @MetricDetails = []
            params['MetricDetails'].each do |i|
              metricdetail_tmp = MetricDetail.new
              metricdetail_tmp.deserialize(i)
              @MetricDetails << metricdetail_tmp
            end
          end
          unless params['LogDetails'].nil?
            @LogDetails = []
            params['LogDetails'].each do |i|
              logdetail_tmp = LogDetail.new
              logdetail_tmp.deserialize(i)
              @LogDetails << logdetail_tmp
            end
          end
          unless params['SettingDetails'].nil?
            @SettingDetails = []
            params['SettingDetails'].each do |i|
              settingdetail_tmp = SettingDetail.new
              settingdetail_tmp.deserialize(i)
              @SettingDetails << settingdetail_tmp
            end
          end
        end
      end

      # 智能运维诊断结果
      class DiagnoseResult < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES实例ID
        # @type InstanceId: String
        # @param RequestId: 诊断报告ID
        # @type RequestId: String
        # @param CreateTime: 诊断触发时间
        # @type CreateTime: String
        # @param Completed: 诊断是否完成
        # @type Completed: Boolean
        # @param Score: 诊断总得分
        # @type Score: Integer
        # @param JobType: 诊断类型，2 定时诊断，3 客户手动触发诊断
        # @type JobType: Integer
        # @param JobParam: 诊断参数，如诊断时间，诊断索引等
        # @type JobParam: :class:`Tencentcloud::Es.v20180416.models.JobParam`
        # @param JobResults: 诊断项结果列表
        # @type JobResults: Array

        attr_accessor :InstanceId, :RequestId, :CreateTime, :Completed, :Score, :JobType, :JobParam, :JobResults

        def initialize(instanceid=nil, requestid=nil, createtime=nil, completed=nil, score=nil, jobtype=nil, jobparam=nil, jobresults=nil)
          @InstanceId = instanceid
          @RequestId = requestid
          @CreateTime = createtime
          @Completed = completed
          @Score = score
          @JobType = jobtype
          @JobParam = jobparam
          @JobResults = jobresults
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @RequestId = params['RequestId']
          @CreateTime = params['CreateTime']
          @Completed = params['Completed']
          @Score = params['Score']
          @JobType = params['JobType']
          unless params['JobParam'].nil?
            @JobParam = JobParam.new
            @JobParam.deserialize(params['JobParam'])
          end
          unless params['JobResults'].nil?
            @JobResults = []
            params['JobResults'].each do |i|
              diagnosejobresult_tmp = DiagnoseJobResult.new
              diagnosejobresult_tmp.deserialize(i)
              @JobResults << diagnosejobresult_tmp
            end
          end
        end
      end

      # ik插件词典信息
      class DictInfo < TencentCloud::Common::AbstractModel
        # @param Key: 词典键值
        # @type Key: String
        # @param Name: 词典名称
        # @type Name: String
        # @param Size: 词典大小，单位B
        # @type Size: Integer

        attr_accessor :Key, :Name, :Size

        def initialize(key=nil, name=nil, size=nil)
          @Key = key
          @Name = name
          @Size = size
        end

        def deserialize(params)
          @Key = params['Key']
          @Name = params['Name']
          @Size = params['Size']
        end
      end

      # 智能运维指标维度
      class Dimension < TencentCloud::Common::AbstractModel
        # @param Key: 智能运维指标维度Key
        # @type Key: String
        # @param Value: 智能运维指标维度值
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

      # 多盘的取值范围
      class DiskCountRange < TencentCloud::Common::AbstractModel
        # @param Min: 云盘块数下限
        # @type Min: Integer
        # @param Max: 云盘块数上限
        # @type Max: Integer

        attr_accessor :Min, :Max

        def initialize(min=nil, max=nil)
          @Min = min
          @Max = max
        end

        def deserialize(params)
          @Min = params['Min']
          @Max = params['Max']
        end
      end

      # 磁盘大小范围
      class DiskSizeRange < TencentCloud::Common::AbstractModel
        # @param Min: 最小值
        # @type Min: Integer
        # @param Sml: 小刻度值
        # @type Sml: Integer
        # @param Med: 中刻度值
        # @type Med: Integer
        # @param Max: 最大值
        # @type Max: Integer
        # @param DiskCountMin: 磁盘块数最小值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskCountMin: Integer
        # @param DiskCountMax: 磁盘块数最大值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskCountMax: Integer

        attr_accessor :Min, :Sml, :Med, :Max, :DiskCountMin, :DiskCountMax

        def initialize(min=nil, sml=nil, med=nil, max=nil, diskcountmin=nil, diskcountmax=nil)
          @Min = min
          @Sml = sml
          @Med = med
          @Max = max
          @DiskCountMin = diskcountmin
          @DiskCountMax = diskcountmax
        end

        def deserialize(params)
          @Min = params['Min']
          @Sml = params['Sml']
          @Med = params['Med']
          @Max = params['Max']
          @DiskCountMin = params['DiskCountMin']
          @DiskCountMax = params['DiskCountMax']
        end
      end

      # 置放群组异步任务维护的时间段
      class EnableScheduleOperationDuration < TencentCloud::Common::AbstractModel
        # @param Periods: 支持开启异步任务的日期
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Periods: Array
        # @param TimeStart: 支持开启异步的开始时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeStart: String
        # @param TimeEnd: 支持开启异步的结束时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeEnd: String
        # @param TimeZone: 支持开启异步的时区
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeZone: String

        attr_accessor :Periods, :TimeStart, :TimeEnd, :TimeZone

        def initialize(periods=nil, timestart=nil, timeend=nil, timezone=nil)
          @Periods = periods
          @TimeStart = timestart
          @TimeEnd = timeend
          @TimeZone = timezone
        end

        def deserialize(params)
          @Periods = params['Periods']
          @TimeStart = params['TimeStart']
          @TimeEnd = params['TimeEnd']
          @TimeZone = params['TimeZone']
        end
      end

      # ES集群配置项
      class EsAcl < TencentCloud::Common::AbstractModel
        # @param BlackIpList: kibana访问黑名单
        # @type BlackIpList: Array
        # @param WhiteIpList: kibana访问白名单
        # @type WhiteIpList: Array

        attr_accessor :BlackIpList, :WhiteIpList

        def initialize(blackiplist=nil, whiteiplist=nil)
          @BlackIpList = blackiplist
          @WhiteIpList = whiteiplist
        end

        def deserialize(params)
          @BlackIpList = params['BlackIpList']
          @WhiteIpList = params['WhiteIpList']
        end
      end

      # 配置组信息
      class EsConfigSetInfo < TencentCloud::Common::AbstractModel
        # @param Type: 配置组类型，如ldap,ad等
        # @type Type: String
        # @param EsConfig: "{\"order\":0,\"url\":\"ldap://10.0.1.72:389\",\"bind_dn\":\"cn=admin,dc=tencent,dc=com\",\"user_search.base_dn\":\"dc=tencent,dc=com\",\"user_search.filter\":\"(cn={0})\",\"group_search.base_dn\":\"dc=tencent,dc=com\"}"
        # @type EsConfig: String

        attr_accessor :Type, :EsConfig

        def initialize(type=nil, esconfig=nil)
          @Type = type
          @EsConfig = esconfig
        end

        def deserialize(params)
          @Type = params['Type']
          @EsConfig = params['EsConfig']
        end
      end

      # ES 词库信息
      class EsDictionaryInfo < TencentCloud::Common::AbstractModel
        # @param MainDict: 启用词词典列表
        # @type MainDict: Array
        # @param Stopwords: 停用词词典列表
        # @type Stopwords: Array
        # @param QQDict: QQ分词词典列表
        # @type QQDict: Array
        # @param Synonym: 同义词词典列表
        # @type Synonym: Array
        # @param UpdateType: 更新词典类型
        # @type UpdateType: String
        # @param AnsjMain: ansj启用词词典列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnsjMain: Array
        # @param AnsjStop: ansj停用词词典列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnsjStop: Array
        # @param AnsjAmbiguity: ansj歧义词库列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnsjAmbiguity: Array
        # @param AnsjSynonyms: ansj同义词词典列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnsjSynonyms: Array

        attr_accessor :MainDict, :Stopwords, :QQDict, :Synonym, :UpdateType, :AnsjMain, :AnsjStop, :AnsjAmbiguity, :AnsjSynonyms

        def initialize(maindict=nil, stopwords=nil, qqdict=nil, synonym=nil, updatetype=nil, ansjmain=nil, ansjstop=nil, ansjambiguity=nil, ansjsynonyms=nil)
          @MainDict = maindict
          @Stopwords = stopwords
          @QQDict = qqdict
          @Synonym = synonym
          @UpdateType = updatetype
          @AnsjMain = ansjmain
          @AnsjStop = ansjstop
          @AnsjAmbiguity = ansjambiguity
          @AnsjSynonyms = ansjsynonyms
        end

        def deserialize(params)
          unless params['MainDict'].nil?
            @MainDict = []
            params['MainDict'].each do |i|
              dictinfo_tmp = DictInfo.new
              dictinfo_tmp.deserialize(i)
              @MainDict << dictinfo_tmp
            end
          end
          unless params['Stopwords'].nil?
            @Stopwords = []
            params['Stopwords'].each do |i|
              dictinfo_tmp = DictInfo.new
              dictinfo_tmp.deserialize(i)
              @Stopwords << dictinfo_tmp
            end
          end
          unless params['QQDict'].nil?
            @QQDict = []
            params['QQDict'].each do |i|
              dictinfo_tmp = DictInfo.new
              dictinfo_tmp.deserialize(i)
              @QQDict << dictinfo_tmp
            end
          end
          unless params['Synonym'].nil?
            @Synonym = []
            params['Synonym'].each do |i|
              dictinfo_tmp = DictInfo.new
              dictinfo_tmp.deserialize(i)
              @Synonym << dictinfo_tmp
            end
          end
          @UpdateType = params['UpdateType']
          unless params['AnsjMain'].nil?
            @AnsjMain = []
            params['AnsjMain'].each do |i|
              dictinfo_tmp = DictInfo.new
              dictinfo_tmp.deserialize(i)
              @AnsjMain << dictinfo_tmp
            end
          end
          unless params['AnsjStop'].nil?
            @AnsjStop = []
            params['AnsjStop'].each do |i|
              dictinfo_tmp = DictInfo.new
              dictinfo_tmp.deserialize(i)
              @AnsjStop << dictinfo_tmp
            end
          end
          unless params['AnsjAmbiguity'].nil?
            @AnsjAmbiguity = []
            params['AnsjAmbiguity'].each do |i|
              dictinfo_tmp = DictInfo.new
              dictinfo_tmp.deserialize(i)
              @AnsjAmbiguity << dictinfo_tmp
            end
          end
          unless params['AnsjSynonyms'].nil?
            @AnsjSynonyms = []
            params['AnsjSynonyms'].each do |i|
              dictinfo_tmp = DictInfo.new
              dictinfo_tmp.deserialize(i)
              @AnsjSynonyms << dictinfo_tmp
            end
          end
        end
      end

      # ES公网访问控制信息
      class EsPublicAcl < TencentCloud::Common::AbstractModel
        # @param BlackIpList: 访问黑名单
        # @type BlackIpList: Array
        # @param WhiteIpList: 访问白名单
        # @type WhiteIpList: Array

        attr_accessor :BlackIpList, :WhiteIpList

        def initialize(blackiplist=nil, whiteiplist=nil)
          @BlackIpList = blackiplist
          @WhiteIpList = whiteiplist
        end

        def deserialize(params)
          @BlackIpList = params['BlackIpList']
          @WhiteIpList = params['WhiteIpList']
        end
      end

      # 事件详情
      class EventDataDetail < TencentCloud::Common::AbstractModel
        # @param EventName: <p>事件名称</p>
        # @type EventName: String
        # @param EventImportance: <p>事件重要程度;0: 一般  1: 重要</p>
        # @type EventImportance: Integer
        # @param EventContent: <p>事件内容</p>
        # @type EventContent: String
        # @param InstanceId: <p>ES集群id</p>
        # @type InstanceId: String
        # @param InstanceName: <p>集群名称</p>
        # @type InstanceName: String
        # @param NodeId: <p>节点Id</p>
        # @type NodeId: String
        # @param NodeRole: <p>节点类型</p>
        # @type NodeRole: String
        # @param EventStatus: <p>事件状态,0:待处理，1:处理中，2:处理完成</p>
        # @type EventStatus: Integer
        # @param EventType: <p>事件类型;1：硬件异常；2：用户变更；3：智能运维</p>
        # @type EventType: Integer
        # @param EventTaskId: <p>事件任务id</p>
        # @type EventTaskId: Integer
        # @param EventIsolationStatus: <p>节点隔离状态，0:未隔离；1:已隔离</p>
        # @type EventIsolationStatus: Integer
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: String
        # @param SubEventType: <p>子事件异常类型</p>
        # @type SubEventType: Integer
        # @param CvmRepairId: <p>cvm维修任务Id</p>
        # @type CvmRepairId: String
        # @param ProcessType: <p>处理类型</p>
        # @type ProcessType: String
        # @param SubEventName: <p>子事件名称</p>
        # @type SubEventName: String

        attr_accessor :EventName, :EventImportance, :EventContent, :InstanceId, :InstanceName, :NodeId, :NodeRole, :EventStatus, :EventType, :EventTaskId, :EventIsolationStatus, :StartTime, :EndTime, :SubEventType, :CvmRepairId, :ProcessType, :SubEventName

        def initialize(eventname=nil, eventimportance=nil, eventcontent=nil, instanceid=nil, instancename=nil, nodeid=nil, noderole=nil, eventstatus=nil, eventtype=nil, eventtaskid=nil, eventisolationstatus=nil, starttime=nil, endtime=nil, subeventtype=nil, cvmrepairid=nil, processtype=nil, subeventname=nil)
          @EventName = eventname
          @EventImportance = eventimportance
          @EventContent = eventcontent
          @InstanceId = instanceid
          @InstanceName = instancename
          @NodeId = nodeid
          @NodeRole = noderole
          @EventStatus = eventstatus
          @EventType = eventtype
          @EventTaskId = eventtaskid
          @EventIsolationStatus = eventisolationstatus
          @StartTime = starttime
          @EndTime = endtime
          @SubEventType = subeventtype
          @CvmRepairId = cvmrepairid
          @ProcessType = processtype
          @SubEventName = subeventname
        end

        def deserialize(params)
          @EventName = params['EventName']
          @EventImportance = params['EventImportance']
          @EventContent = params['EventContent']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @NodeId = params['NodeId']
          @NodeRole = params['NodeRole']
          @EventStatus = params['EventStatus']
          @EventType = params['EventType']
          @EventTaskId = params['EventTaskId']
          @EventIsolationStatus = params['EventIsolationStatus']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @SubEventType = params['SubEventType']
          @CvmRepairId = params['CvmRepairId']
          @ProcessType = params['ProcessType']
          @SubEventName = params['SubEventName']
        end
      end

      # 事件中心记录信息
      class EventDataInfoOverview < TencentCloud::Common::AbstractModel
        # @param EventType: <p>1：硬件异常；2：用户变更；3：智能运维</p>
        # @type EventType: Integer
        # @param EventTaskId: <p>事件任务Id</p>
        # @type EventTaskId: Integer
        # @param EventName: <p>事件名称</p>
        # @type EventName: String
        # @param EventImportance: <p>事件重要程度;0: 一般  1: 重要</p>
        # @type EventImportance: Integer
        # @param EventContent: <p>事件内容</p>
        # @type EventContent: String
        # @param InstanceId: <p>ES集群Id</p>
        # @type InstanceId: String
        # @param InstanceName: <p>集群名称</p>
        # @type InstanceName: String
        # @param NodeId: <p>ES集群节点id</p>
        # @type NodeId: String
        # @param NodeRole: <p>节点类型</p>
        # @type NodeRole: String
        # @param EventStatus: <p>事件状态：0:待处理，1:处理中，2:处理完成</p>
        # @type EventStatus: Integer
        # @param StartTime: <p>事件发生时间</p>
        # @type StartTime: String
        # @param EndTime: <p>事件结束时间</p>
        # @type EndTime: String
        # @param SubEventType: <p>子事件类型</p>
        # @type SubEventType: Integer
        # @param SubEventName: <p>子事件名称</p>
        # @type SubEventName: String
        # @param EventScope: <p>事件范围</p><p>枚举值：</p><ul><li>0： 实例级</li><li>1： 账号级</li></ul>
        # @type EventScope: Integer
        # @param ExpandDetail: <p>展开详情</p>
        # @type ExpandDetail: String

        attr_accessor :EventType, :EventTaskId, :EventName, :EventImportance, :EventContent, :InstanceId, :InstanceName, :NodeId, :NodeRole, :EventStatus, :StartTime, :EndTime, :SubEventType, :SubEventName, :EventScope, :ExpandDetail

        def initialize(eventtype=nil, eventtaskid=nil, eventname=nil, eventimportance=nil, eventcontent=nil, instanceid=nil, instancename=nil, nodeid=nil, noderole=nil, eventstatus=nil, starttime=nil, endtime=nil, subeventtype=nil, subeventname=nil, eventscope=nil, expanddetail=nil)
          @EventType = eventtype
          @EventTaskId = eventtaskid
          @EventName = eventname
          @EventImportance = eventimportance
          @EventContent = eventcontent
          @InstanceId = instanceid
          @InstanceName = instancename
          @NodeId = nodeid
          @NodeRole = noderole
          @EventStatus = eventstatus
          @StartTime = starttime
          @EndTime = endtime
          @SubEventType = subeventtype
          @SubEventName = subeventname
          @EventScope = eventscope
          @ExpandDetail = expanddetail
        end

        def deserialize(params)
          @EventType = params['EventType']
          @EventTaskId = params['EventTaskId']
          @EventName = params['EventName']
          @EventImportance = params['EventImportance']
          @EventContent = params['EventContent']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @NodeId = params['NodeId']
          @NodeRole = params['NodeRole']
          @EventStatus = params['EventStatus']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @SubEventType = params['SubEventType']
          @SubEventName = params['SubEventName']
          @EventScope = params['EventScope']
          @ExpandDetail = params['ExpandDetail']
        end
      end

      # 事件类型详情结构
      class EventTypeInfo < TencentCloud::Common::AbstractModel
        # @param EventType: <p>事件类型</p>
        # @type EventType: Integer
        # @param EventTypeName: <p>事件名称</p>
        # @type EventTypeName: String

        attr_accessor :EventType, :EventTypeName

        def initialize(eventtype=nil, eventtypename=nil)
          @EventType = eventtype
          @EventTypeName = eventtypename
        end

        def deserialize(params)
          @EventType = params['EventType']
          @EventTypeName = params['EventTypeName']
        end
      end

      # ExportIpTraceLog请求参数结构体
      class ExportIpTraceLogRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>ES集群ID</p>
        # @type InstanceId: String
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: String
        # @param Offset: <p>起始偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>数据条数</p>
        # @type Limit: Integer
        # @param RemoteIp: <p>访问IP</p>
        # @type RemoteIp: Array
        # @param TraceType: <p>Request/Response 请求/返回, 非必填</p>
        # @type TraceType: Array
        # @param NetType: <p>Public/Private 公网访问/内网访问, 非必填</p>
        # @type NetType: Array
        # @param ReqTypeOrRspStatus: <p>POST/GET/PUT/DELETE/HEAD/OPTIONS/PATCH/CONNECT/TRACE/CONNECT等, 非必填</p>
        # @type ReqTypeOrRspStatus: Array
        # @param SearchKey: <p>关键字模糊查询，支持Lucene Query String</p>
        # @type SearchKey: String
        # @param Uri: <p>uri搜索</p>
        # @type Uri: String
        # @param NodeIp: <p>集群节点IP</p>
        # @type NodeIp: Array

        attr_accessor :InstanceId, :StartTime, :EndTime, :Offset, :Limit, :RemoteIp, :TraceType, :NetType, :ReqTypeOrRspStatus, :SearchKey, :Uri, :NodeIp

        def initialize(instanceid=nil, starttime=nil, endtime=nil, offset=nil, limit=nil, remoteip=nil, tracetype=nil, nettype=nil, reqtypeorrspstatus=nil, searchkey=nil, uri=nil, nodeip=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
          @RemoteIp = remoteip
          @TraceType = tracetype
          @NetType = nettype
          @ReqTypeOrRspStatus = reqtypeorrspstatus
          @SearchKey = searchkey
          @Uri = uri
          @NodeIp = nodeip
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @RemoteIp = params['RemoteIp']
          @TraceType = params['TraceType']
          @NetType = params['NetType']
          @ReqTypeOrRspStatus = params['ReqTypeOrRspStatus']
          @SearchKey = params['SearchKey']
          @Uri = params['Uri']
          @NodeIp = params['NodeIp']
        end
      end

      # ExportIpTraceLog返回参数结构体
      class ExportIpTraceLogResponse < TencentCloud::Common::AbstractModel
        # @param IpTraceList: <p>IP时间列表</p>
        # @type IpTraceList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IpTraceList, :RequestId

        def initialize(iptracelist=nil, requestid=nil)
          @IpTraceList = iptracelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['IpTraceList'].nil?
            @IpTraceList = []
            params['IpTraceList'].each do |i|
              iptimepair_tmp = IpTimePair.new
              iptimepair_tmp.deserialize(i)
              @IpTraceList << iptimepair_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 索引备份失败的数据结构
      class Failures < TencentCloud::Common::AbstractModel
        # @param Index: 备份失败的索引名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Index: String
        # @param ShardId: 快照失败的分片号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShardId: Integer
        # @param Reason: 快照失败的原因
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Reason: String
        # @param Status: 快照失败的状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String

        attr_accessor :Index, :ShardId, :Reason, :Status

        def initialize(index=nil, shardid=nil, reason=nil, status=nil)
          @Index = index
          @ShardId = shardid
          @Reason = reason
          @Status = status
        end

        def deserialize(params)
          @Index = params['Index']
          @ShardId = params['ShardId']
          @Reason = params['Reason']
          @Status = params['Status']
        end
      end

      # 机型族下单个机型族的资源可用性明细
      class FamilyResourceStat < TencentCloud::Common::AbstractModel
        # @param InsFamily: <p>机型族，如 &quot;SA5&quot;</p>
        # @type InsFamily: String
        # @param CvmAvailable: <p>CVM资源是否有货</p>
        # @type CvmAvailable: Boolean
        # @param SysDiskAvailable: <p>系统盘资源是否有货</p>
        # @type SysDiskAvailable: Boolean
        # @param DiskAvailable: <p>该盘型数据盘资源是否有货</p>
        # @type DiskAvailable: Boolean
        # @param Purchasable: <p>三类资源是否全部有货(可直接购买)</p>
        # @type Purchasable: Boolean
        # @param MissingResources: <p>缺少的资源，取值 CVM/SYSDISK/DISK；为空表示不缺</p>
        # @type MissingResources: Array

        attr_accessor :InsFamily, :CvmAvailable, :SysDiskAvailable, :DiskAvailable, :Purchasable, :MissingResources

        def initialize(insfamily=nil, cvmavailable=nil, sysdiskavailable=nil, diskavailable=nil, purchasable=nil, missingresources=nil)
          @InsFamily = insfamily
          @CvmAvailable = cvmavailable
          @SysDiskAvailable = sysdiskavailable
          @DiskAvailable = diskavailable
          @Purchasable = purchasable
          @MissingResources = missingresources
        end

        def deserialize(params)
          @InsFamily = params['InsFamily']
          @CvmAvailable = params['CvmAvailable']
          @SysDiskAvailable = params['SysDiskAvailable']
          @DiskAvailable = params['DiskAvailable']
          @Purchasable = params['Purchasable']
          @MissingResources = params['MissingResources']
        end
      end

      # GetDiagnoseSettings请求参数结构体
      class GetDiagnoseSettingsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES实例ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # GetDiagnoseSettings返回参数结构体
      class GetDiagnoseSettingsResponse < TencentCloud::Common::AbstractModel
        # @param DiagnoseJobMetas: 智能运维诊断项和元信息
        # @type DiagnoseJobMetas: Array
        # @param Status: 0：开启智能运维；-1：关闭智能运维
        # @type Status: Integer
        # @param CronTime: 智能运维每天定时巡检时间
        # @type CronTime: String
        # @param Count: 智能运维当天已手动触发诊断次数
        # @type Count: Integer
        # @param MaxCount: 智能运维每天最大可手动触发次数
        # @type MaxCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DiagnoseJobMetas, :Status, :CronTime, :Count, :MaxCount, :RequestId

        def initialize(diagnosejobmetas=nil, status=nil, crontime=nil, count=nil, maxcount=nil, requestid=nil)
          @DiagnoseJobMetas = diagnosejobmetas
          @Status = status
          @CronTime = crontime
          @Count = count
          @MaxCount = maxcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DiagnoseJobMetas'].nil?
            @DiagnoseJobMetas = []
            params['DiagnoseJobMetas'].each do |i|
              diagnosejobmeta_tmp = DiagnoseJobMeta.new
              diagnosejobmeta_tmp.deserialize(i)
              @DiagnoseJobMetas << diagnosejobmeta_tmp
            end
          end
          @Status = params['Status']
          @CronTime = params['CronTime']
          @Count = params['Count']
          @MaxCount = params['MaxCount']
          @RequestId = params['RequestId']
        end
      end

      # GetIpTraceStatus请求参数结构体
      class GetIpTraceStatusRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群ID</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # GetIpTraceStatus返回参数结构体
      class GetIpTraceStatusResponse < TencentCloud::Common::AbstractModel
        # @param OpenIpTrace: <p>是否开启IP溯源</p>
        # @type OpenIpTrace: Boolean
        # @param DurationTime: <p>IP溯源开启持续时间，单位：秒</p>
        # @type DurationTime: Integer
        # @param IpTraceConfig: <p>IP溯源配置</p>
        # @type IpTraceConfig: :class:`Tencentcloud::Es.v20180416.models.IpTraceConfig`
        # @param LastStartTime: <p>上次执行时间</p>
        # @type LastStartTime: String
        # @param LastEndTime: <p>上次关闭时间</p>
        # @type LastEndTime: String
        # @param FilterKibanaIp: <p>是否过滤Kibana节点IP</p>
        # @type FilterKibanaIp: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OpenIpTrace, :DurationTime, :IpTraceConfig, :LastStartTime, :LastEndTime, :FilterKibanaIp, :RequestId

        def initialize(openiptrace=nil, durationtime=nil, iptraceconfig=nil, laststarttime=nil, lastendtime=nil, filterkibanaip=nil, requestid=nil)
          @OpenIpTrace = openiptrace
          @DurationTime = durationtime
          @IpTraceConfig = iptraceconfig
          @LastStartTime = laststarttime
          @LastEndTime = lastendtime
          @FilterKibanaIp = filterkibanaip
          @RequestId = requestid
        end

        def deserialize(params)
          @OpenIpTrace = params['OpenIpTrace']
          @DurationTime = params['DurationTime']
          unless params['IpTraceConfig'].nil?
            @IpTraceConfig = IpTraceConfig.new
            @IpTraceConfig.deserialize(params['IpTraceConfig'])
          end
          @LastStartTime = params['LastStartTime']
          @LastEndTime = params['LastEndTime']
          @FilterKibanaIp = params['FilterKibanaIp']
          @RequestId = params['RequestId']
        end
      end

      # GetRequestTargetNodeTypes请求参数结构体
      class GetRequestTargetNodeTypesRequest < TencentCloud::Common::AbstractModel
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

      # GetRequestTargetNodeTypes返回参数结构体
      class GetRequestTargetNodeTypesResponse < TencentCloud::Common::AbstractModel
        # @param TargetNodeTypes: 接收请求的目标节点类型列表
        # @type TargetNodeTypes: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TargetNodeTypes, :RequestId

        def initialize(targetnodetypes=nil, requestid=nil)
          @TargetNodeTypes = targetnodetypes
          @RequestId = requestid
        end

        def deserialize(params)
          @TargetNodeTypes = params['TargetNodeTypes']
          @RequestId = params['RequestId']
        end
      end

      # 节点Gpu信息
      class GpuInfo < TencentCloud::Common::AbstractModel
        # @param GpuCount: Gpu块数
        # @type GpuCount: Integer
        # @param GpuType: Gpu类型
        # @type GpuType: String

        attr_accessor :GpuCount, :GpuType

        def initialize(gpucount=nil, gputype=nil)
          @GpuCount = gpucount
          @GpuType = gputype
        end

        def deserialize(params)
          @GpuCount = params['GpuCount']
          @GpuType = params['GpuType']
        end
      end

      # 灰度计划中的一个执行批次。
      class GrayBatch < TencentCloud::Common::AbstractModel
        # @param BatchIndex: <p>灰度批次</p>
        # @type BatchIndex: Integer
        # @param Nodes: <p>节点灰度状态</p>
        # @type Nodes: Array

        attr_accessor :BatchIndex, :Nodes

        def initialize(batchindex=nil, nodes=nil)
          @BatchIndex = batchindex
          @Nodes = nodes
        end

        def deserialize(params)
          @BatchIndex = params['BatchIndex']
          unless params['Nodes'].nil?
            @Nodes = []
            params['Nodes'].each do |i|
              graynodestate_tmp = GrayNodeState.new
              graynodestate_tmp.deserialize(i)
              @Nodes << graynodestate_tmp
            end
          end
        end
      end

      # 单个节点在灰度流程中的灰度状态。
      class GrayNodeState < TencentCloud::Common::AbstractModel
        # @param NodeId: <p>节点ID</p>
        # @type NodeId: String
        # @param Status: <p>节点灰度状态</p><p>枚举值：</p><ul><li>todo： 待开始</li><li>running： 进行中</li><li>done： 已完成</li><li>failed： 失败</li></ul>
        # @type Status: String

        attr_accessor :NodeId, :Status

        def initialize(nodeid=nil, status=nil)
          @NodeId = nodeid
          @Status = status
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @Status = params['Status']
        end
      end

      # 灰度升级流程详情
      class GrayUpgradeOperation < TencentCloud::Common::AbstractModel
        # @param Status: <p>灰度升级流程状态</p><p>枚举值：</p><ul><li>rolling： 滚动中</li><li>waiting_decision： 待决策</li><li>rolling_back： 回滚中</li><li>succeeded： 已成功</li><li>rolled_back： 已回滚</li><li>failed： 失败</li></ul>
        # @type Status: String
        # @param AvailableActions: <p>灰度流程当前节点可执行动作</p><p>枚举值：</p><ul><li>continue： 继续</li><li>replace： 下线并补扩恢复</li><li>pause： 暂停</li></ul>
        # @type AvailableActions: Array
        # @param Batches: <p>灰度批次详情</p>
        # @type Batches: Array

        attr_accessor :Status, :AvailableActions, :Batches

        def initialize(status=nil, availableactions=nil, batches=nil)
          @Status = status
          @AvailableActions = availableactions
          @Batches = batches
        end

        def deserialize(params)
          @Status = params['Status']
          @AvailableActions = params['AvailableActions']
          unless params['Batches'].nil?
            @Batches = []
            params['Batches'].each do |i|
              graybatch_tmp = GrayBatch.new
              graybatch_tmp.deserialize(i)
              @Batches << graybatch_tmp
            end
          end
        end
      end

      # 索引元数据字段
      class IndexMetaField < TencentCloud::Common::AbstractModel
        # @param IndexType: <p>索引类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexType: String
        # @param IndexName: <p>索引名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexName: String
        # @param IndexMetaJson: <p>索引元数据JSON</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexMetaJson: String
        # @param IndexStatus: <p>索引状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexStatus: String
        # @param IndexStorage: <p>索引存储大小，单位Byte</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexStorage: Integer
        # @param IndexCreateTime: <p>索引创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexCreateTime: String
        # @param BackingIndices: <p>后备索引</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackingIndices: Array
        # @param ClusterId: <p>索引所属集群ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param ClusterName: <p>索引所属集群名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterName: String
        # @param ClusterVersion: <p>索引所属集群版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterVersion: String
        # @param IndexPolicyField: <p>索引生命周期字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexPolicyField: :class:`Tencentcloud::Es.v20180416.models.IndexPolicyField`
        # @param IndexOptionsField: <p>索引自治字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexOptionsField: :class:`Tencentcloud::Es.v20180416.models.IndexOptionsField`
        # @param IndexSettingsField: <p>索引配置字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexSettingsField: :class:`Tencentcloud::Es.v20180416.models.IndexSettingsField`
        # @param IndexAliasesField: <p>索引别名字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexAliasesField: Array
        # @param AppId: <p>索引所属集群APP ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param IndexDocs: <p>索引文档数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexDocs: Integer
        # @param FieldCount: <p>当前字段数</p>
        # @type FieldCount: Integer
        # @param FieldLimit: <p>当前上限</p>
        # @type FieldLimit: Integer
        # @param FieldUsageRatio: <p>使用率</p>
        # @type FieldUsageRatio: String
        # @param OccupiedShards: <p>占用分片数</p>
        # @type OccupiedShards: Integer
        # @param IndexOpenStatus: <p>索引开启状态</p>
        # @type IndexOpenStatus: String
        # @param FieldLimitHardCap: <p>索引字段数硬上限</p>
        # @type FieldLimitHardCap: Integer
        # @param FieldLimitMin: <p>上限可调整最小值</p>
        # @type FieldLimitMin: Integer
        # @param FieldAutoAdjustRemaining: <p>剩余调整次数</p>
        # @type FieldAutoAdjustRemaining: Integer

        attr_accessor :IndexType, :IndexName, :IndexMetaJson, :IndexStatus, :IndexStorage, :IndexCreateTime, :BackingIndices, :ClusterId, :ClusterName, :ClusterVersion, :IndexPolicyField, :IndexOptionsField, :IndexSettingsField, :IndexAliasesField, :AppId, :IndexDocs, :FieldCount, :FieldLimit, :FieldUsageRatio, :OccupiedShards, :IndexOpenStatus, :FieldLimitHardCap, :FieldLimitMin, :FieldAutoAdjustRemaining

        def initialize(indextype=nil, indexname=nil, indexmetajson=nil, indexstatus=nil, indexstorage=nil, indexcreatetime=nil, backingindices=nil, clusterid=nil, clustername=nil, clusterversion=nil, indexpolicyfield=nil, indexoptionsfield=nil, indexsettingsfield=nil, indexaliasesfield=nil, appid=nil, indexdocs=nil, fieldcount=nil, fieldlimit=nil, fieldusageratio=nil, occupiedshards=nil, indexopenstatus=nil, fieldlimithardcap=nil, fieldlimitmin=nil, fieldautoadjustremaining=nil)
          @IndexType = indextype
          @IndexName = indexname
          @IndexMetaJson = indexmetajson
          @IndexStatus = indexstatus
          @IndexStorage = indexstorage
          @IndexCreateTime = indexcreatetime
          @BackingIndices = backingindices
          @ClusterId = clusterid
          @ClusterName = clustername
          @ClusterVersion = clusterversion
          @IndexPolicyField = indexpolicyfield
          @IndexOptionsField = indexoptionsfield
          @IndexSettingsField = indexsettingsfield
          @IndexAliasesField = indexaliasesfield
          @AppId = appid
          @IndexDocs = indexdocs
          @FieldCount = fieldcount
          @FieldLimit = fieldlimit
          @FieldUsageRatio = fieldusageratio
          @OccupiedShards = occupiedshards
          @IndexOpenStatus = indexopenstatus
          @FieldLimitHardCap = fieldlimithardcap
          @FieldLimitMin = fieldlimitmin
          @FieldAutoAdjustRemaining = fieldautoadjustremaining
        end

        def deserialize(params)
          @IndexType = params['IndexType']
          @IndexName = params['IndexName']
          @IndexMetaJson = params['IndexMetaJson']
          @IndexStatus = params['IndexStatus']
          @IndexStorage = params['IndexStorage']
          @IndexCreateTime = params['IndexCreateTime']
          unless params['BackingIndices'].nil?
            @BackingIndices = []
            params['BackingIndices'].each do |i|
              backingindexmetafield_tmp = BackingIndexMetaField.new
              backingindexmetafield_tmp.deserialize(i)
              @BackingIndices << backingindexmetafield_tmp
            end
          end
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @ClusterVersion = params['ClusterVersion']
          unless params['IndexPolicyField'].nil?
            @IndexPolicyField = IndexPolicyField.new
            @IndexPolicyField.deserialize(params['IndexPolicyField'])
          end
          unless params['IndexOptionsField'].nil?
            @IndexOptionsField = IndexOptionsField.new
            @IndexOptionsField.deserialize(params['IndexOptionsField'])
          end
          unless params['IndexSettingsField'].nil?
            @IndexSettingsField = IndexSettingsField.new
            @IndexSettingsField.deserialize(params['IndexSettingsField'])
          end
          @IndexAliasesField = params['IndexAliasesField']
          @AppId = params['AppId']
          @IndexDocs = params['IndexDocs']
          @FieldCount = params['FieldCount']
          @FieldLimit = params['FieldLimit']
          @FieldUsageRatio = params['FieldUsageRatio']
          @OccupiedShards = params['OccupiedShards']
          @IndexOpenStatus = params['IndexOpenStatus']
          @FieldLimitHardCap = params['FieldLimitHardCap']
          @FieldLimitMin = params['FieldLimitMin']
          @FieldAutoAdjustRemaining = params['FieldAutoAdjustRemaining']
        end
      end

      # 索引自治字段
      class IndexOptionsField < TencentCloud::Common::AbstractModel
        # @param ExpireMaxAge: <p>过期时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireMaxAge: String
        # @param ExpireMaxSize: <p>过期大小</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireMaxSize: String
        # @param RolloverMaxAge: <p>滚动周期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RolloverMaxAge: String
        # @param RolloverDynamic: <p>是否开启动态滚动</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RolloverDynamic: String
        # @param ShardNumDynamic: <p>是否开启动态分片</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShardNumDynamic: String
        # @param TimestampField: <p>时间分区字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimestampField: String
        # @param WriteMode: <p>写入模式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WriteMode: String
        # @param FullOffloadedEnable: <p>是否开启完全卸载</p><p>枚举值：</p><ul><li>true： 开启完全卸载</li><li>false： 关闭完全卸载</li></ul>
        # @type FullOffloadedEnable: String
        # @param FullOffloadedMaxAge: <p>完全卸载生命周期</p>
        # @type FullOffloadedMaxAge: String
        # @param FullOffloadedRetrieveMaxAge: <p>完全卸载后备索引取回后生命周期</p>
        # @type FullOffloadedRetrieveMaxAge: String

        attr_accessor :ExpireMaxAge, :ExpireMaxSize, :RolloverMaxAge, :RolloverDynamic, :ShardNumDynamic, :TimestampField, :WriteMode, :FullOffloadedEnable, :FullOffloadedMaxAge, :FullOffloadedRetrieveMaxAge

        def initialize(expiremaxage=nil, expiremaxsize=nil, rollovermaxage=nil, rolloverdynamic=nil, shardnumdynamic=nil, timestampfield=nil, writemode=nil, fulloffloadedenable=nil, fulloffloadedmaxage=nil, fulloffloadedretrievemaxage=nil)
          @ExpireMaxAge = expiremaxage
          @ExpireMaxSize = expiremaxsize
          @RolloverMaxAge = rollovermaxage
          @RolloverDynamic = rolloverdynamic
          @ShardNumDynamic = shardnumdynamic
          @TimestampField = timestampfield
          @WriteMode = writemode
          @FullOffloadedEnable = fulloffloadedenable
          @FullOffloadedMaxAge = fulloffloadedmaxage
          @FullOffloadedRetrieveMaxAge = fulloffloadedretrievemaxage
        end

        def deserialize(params)
          @ExpireMaxAge = params['ExpireMaxAge']
          @ExpireMaxSize = params['ExpireMaxSize']
          @RolloverMaxAge = params['RolloverMaxAge']
          @RolloverDynamic = params['RolloverDynamic']
          @ShardNumDynamic = params['ShardNumDynamic']
          @TimestampField = params['TimestampField']
          @WriteMode = params['WriteMode']
          @FullOffloadedEnable = params['FullOffloadedEnable']
          @FullOffloadedMaxAge = params['FullOffloadedMaxAge']
          @FullOffloadedRetrieveMaxAge = params['FullOffloadedRetrieveMaxAge']
        end
      end

      # 索引生命周期字段
      class IndexPolicyField < TencentCloud::Common::AbstractModel
        # @param WarmEnable: 是否开启warm阶段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarmEnable: String
        # @param WarmMinAge: warm阶段转入时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarmMinAge: String
        # @param ColdEnable: 是否开启cold阶段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColdEnable: String
        # @param ColdMinAge: cold阶段转入时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColdMinAge: String
        # @param FrozenEnable: 是否开启frozen阶段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrozenEnable: String
        # @param FrozenMinAge: frozen阶段转入时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrozenMinAge: String
        # @param ColdAction: /
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColdAction: String

        attr_accessor :WarmEnable, :WarmMinAge, :ColdEnable, :ColdMinAge, :FrozenEnable, :FrozenMinAge, :ColdAction

        def initialize(warmenable=nil, warmminage=nil, coldenable=nil, coldminage=nil, frozenenable=nil, frozenminage=nil, coldaction=nil)
          @WarmEnable = warmenable
          @WarmMinAge = warmminage
          @ColdEnable = coldenable
          @ColdMinAge = coldminage
          @FrozenEnable = frozenenable
          @FrozenMinAge = frozenminage
          @ColdAction = coldaction
        end

        def deserialize(params)
          @WarmEnable = params['WarmEnable']
          @WarmMinAge = params['WarmMinAge']
          @ColdEnable = params['ColdEnable']
          @ColdMinAge = params['ColdMinAge']
          @FrozenEnable = params['FrozenEnable']
          @FrozenMinAge = params['FrozenMinAge']
          @ColdAction = params['ColdAction']
        end
      end

      # 索引配置字段
      class IndexSettingsField < TencentCloud::Common::AbstractModel
        # @param NumberOfShards: <p>索引主分片数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NumberOfShards: String
        # @param NumberOfReplicas: <p>索引副本分片数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NumberOfReplicas: String
        # @param RefreshInterval: <p>索引刷新频率</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RefreshInterval: String
        # @param Dynamic: <p>动态字段识别开关</p>
        # @type Dynamic: String
        # @param TotalFieldsLimit: <p>索引字段数上限</p>
        # @type TotalFieldsLimit: String

        attr_accessor :NumberOfShards, :NumberOfReplicas, :RefreshInterval, :Dynamic, :TotalFieldsLimit

        def initialize(numberofshards=nil, numberofreplicas=nil, refreshinterval=nil, dynamic=nil, totalfieldslimit=nil)
          @NumberOfShards = numberofshards
          @NumberOfReplicas = numberofreplicas
          @RefreshInterval = refreshinterval
          @Dynamic = dynamic
          @TotalFieldsLimit = totalfieldslimit
        end

        def deserialize(params)
          @NumberOfShards = params['NumberOfShards']
          @NumberOfReplicas = params['NumberOfReplicas']
          @RefreshInterval = params['RefreshInterval']
          @Dynamic = params['Dynamic']
          @TotalFieldsLimit = params['TotalFieldsLimit']
        end
      end

      # InquirePriceRenewInstance请求参数结构体
      class InquirePriceRenewInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例Id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # InquirePriceRenewInstance返回参数结构体
      class InquirePriceRenewInstanceResponse < TencentCloud::Common::AbstractModel
        # @param OriginalPrice: 刊例价，即集群原始价格
        # @type OriginalPrice: Float
        # @param DiscountPrice: 折后价
        # @type DiscountPrice: Float
        # @param Discount: 折扣，如65折
        # @type Discount: Float
        # @param Currency: 货币，如CNY代表人民币
        # @type Currency: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OriginalPrice, :DiscountPrice, :Discount, :Currency, :RequestId

        def initialize(originalprice=nil, discountprice=nil, discount=nil, currency=nil, requestid=nil)
          @OriginalPrice = originalprice
          @DiscountPrice = discountprice
          @Discount = discount
          @Currency = currency
          @RequestId = requestid
        end

        def deserialize(params)
          @OriginalPrice = params['OriginalPrice']
          @DiscountPrice = params['DiscountPrice']
          @Discount = params['Discount']
          @Currency = params['Currency']
          @RequestId = params['RequestId']
        end
      end

      # InstallInstanceModel请求参数结构体
      class InstallInstanceModelRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param UsrCosModelUrlList: 客户上传到cos的模型地址，单次请求限制一个。cos文件为压缩文件，格式包括：zip、tgz和tar.gz
        # @type UsrCosModelUrlList: Array
        # @param ModelNames: 客户指定安装的模型名称，可为空，默认为模型文件名
        # @type ModelNames: Array
        # @param TaskTypes: 模型使用的任务类型，包括：fill_mask, ner, question_answering, text_classification, text_embedding, text_expansion, text_similarity和zero_shot_classification，默认为text_embedding
        # @type TaskTypes: Array
        # @param HuggingFaceModelNames: HuggingFace模型名称
        # @type HuggingFaceModelNames: Array
        # @param ModelDescription: 模型描述
        # @type ModelDescription: String
        # @param ModelSourceType: 模型来源：UserModel、HuggingFace和PlatformModel
        # @type ModelSourceType: String
        # @param UploadedCosPaths: 已上传的模型路径
        # @type UploadedCosPaths: Array

        attr_accessor :InstanceId, :UsrCosModelUrlList, :ModelNames, :TaskTypes, :HuggingFaceModelNames, :ModelDescription, :ModelSourceType, :UploadedCosPaths

        def initialize(instanceid=nil, usrcosmodelurllist=nil, modelnames=nil, tasktypes=nil, huggingfacemodelnames=nil, modeldescription=nil, modelsourcetype=nil, uploadedcospaths=nil)
          @InstanceId = instanceid
          @UsrCosModelUrlList = usrcosmodelurllist
          @ModelNames = modelnames
          @TaskTypes = tasktypes
          @HuggingFaceModelNames = huggingfacemodelnames
          @ModelDescription = modeldescription
          @ModelSourceType = modelsourcetype
          @UploadedCosPaths = uploadedcospaths
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @UsrCosModelUrlList = params['UsrCosModelUrlList']
          @ModelNames = params['ModelNames']
          @TaskTypes = params['TaskTypes']
          @HuggingFaceModelNames = params['HuggingFaceModelNames']
          @ModelDescription = params['ModelDescription']
          @ModelSourceType = params['ModelSourceType']
          @UploadedCosPaths = params['UploadedCosPaths']
        end
      end

      # InstallInstanceModel返回参数结构体
      class InstallInstanceModelResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 发起异步流程的flowId
        # @type FlowId: String
        # @param ErrMsg: 调用接口的错误信息
        # @type ErrMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :ErrMsg, :RequestId

        def initialize(flowid=nil, errmsg=nil, requestid=nil)
          @FlowId = flowid
          @ErrMsg = errmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @ErrMsg = params['ErrMsg']
          @RequestId = params['RequestId']
        end
      end

      # 实例详细信息
      class InstanceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param AppId: <p>用户ID</p>
        # @type AppId: Integer
        # @param Uin: <p>用户UIN</p>
        # @type Uin: String
        # @param VpcUid: <p>实例所属VPC的UID</p>
        # @type VpcUid: String
        # @param SubnetUid: <p>实例所属子网的UID</p>
        # @type SubnetUid: String
        # @param Status: <p>实例状态，0:处理中,1:正常,-1:停止,-2:销毁中,-3:已销毁, -4:隔离中,2:创建集群时初始化中</p>
        # @type Status: Integer
        # @param RenewFlag: <p>自动续费标识。取值范围：<br>RENEW_FLAG_AUTO：自动续费<br>RENEW_FLAG_MANUAL：不自动续费<br>默认取值：<br>RENEW_FLAG_DEFAULT：不自动续费<br>若该参数指定为 RENEW_FLAG_AUTO，在账户余额充足的情况下，实例到期后将按月自动续费。</p>
        # @type RenewFlag: String
        # @param ChargeType: <p>实例计费模式。取值范围：  PREPAID：表示预付费，即包年包月  POSTPAID_BY_HOUR：表示后付费，即按量计费  CDHPAID：CDH付费，即只对CDH计费，不对CDH上的实例计费。</p>
        # @type ChargeType: String
        # @param ChargePeriod: <p>包年包月购买时长,单位:月</p>
        # @type ChargePeriod: Integer
        # @param NodeType: <p>节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li></p>
        # @type NodeType: String
        # @param NodeNum: <p>节点个数</p>
        # @type NodeNum: Integer
        # @param CpuNum: <p>节点CPU核数</p>
        # @type CpuNum: Integer
        # @param MemSize: <p>节点内存大小，单位GB</p>
        # @type MemSize: Integer
        # @param DiskType: <p>节点磁盘类型</p>
        # @type DiskType: String
        # @param DiskSize: <p>节点磁盘大小，单位GB</p>
        # @type DiskSize: Integer
        # @param EsDomain: <p>ES域名</p>
        # @type EsDomain: String
        # @param EsVip: <p>ES VIP</p>
        # @type EsVip: String
        # @param EsPort: <p>ES端口</p>
        # @type EsPort: Integer
        # @param KibanaUrl: <p>Kibana访问url</p>
        # @type KibanaUrl: String
        # @param EsVersion: <p>ES版本号</p>
        # @type EsVersion: String
        # @param EsConfig: <p>ES配置项</p>
        # @type EsConfig: String
        # @param EsAcl: <p>Kibana访问控制配置</p>
        # @type EsAcl: :class:`Tencentcloud::Es.v20180416.models.EsAcl`
        # @param CreateTime: <p>实例创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>实例最后修改操作时间</p>
        # @type UpdateTime: String
        # @param Deadline: <p>实例到期时间</p>
        # @type Deadline: String
        # @param InstanceType: <p>实例类型（实例类型标识，当前只有1,2两种）</p>
        # @type InstanceType: Integer
        # @param IkConfig: <p>Ik分词器配置</p>
        # @type IkConfig: :class:`Tencentcloud::Es.v20180416.models.EsDictionaryInfo`
        # @param MasterNodeInfo: <p>专用主节点配置</p>
        # @type MasterNodeInfo: :class:`Tencentcloud::Es.v20180416.models.MasterNodeInfo`
        # @param CosBackup: <p>cos自动备份配置</p>
        # @type CosBackup: :class:`Tencentcloud::Es.v20180416.models.CosBackup`
        # @param AllowCosBackup: <p>是否允许cos自动备份</p>
        # @type AllowCosBackup: Boolean
        # @param TagList: <p>实例拥有的标签列表</p>
        # @type TagList: Array
        # @param LicenseType: <p>License类型<li>oss：开源版</li><li>basic：基础版</li><li>platinum：白金版</li>默认值platinum</p>
        # @type LicenseType: String
        # @param RealLicenseType: <p>License类型<li>oss：开源版</li><li>basic：基础版</li><li>platinum：白金版</li><li>enterprise：企业版</li>默认值platinum</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RealLicenseType: String
        # @param EnableHotWarmMode: <p>是否为冷热集群<li>true: 冷热集群</li><li>false: 非冷热集群</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableHotWarmMode: Boolean
        # @param WarmNodeType: <p>温节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarmNodeType: String
        # @param WarmNodeNum: <p>温节点个数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarmNodeNum: Integer
        # @param WarmCpuNum: <p>温节点CPU核数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarmCpuNum: Integer
        # @param WarmMemSize: <p>温节点内存内存大小，单位GB</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarmMemSize: Integer
        # @param WarmDiskType: <p>温节点磁盘类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarmDiskType: String
        # @param WarmDiskSize: <p>温节点磁盘大小，单位GB</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarmDiskSize: Integer
        # @param NodeInfoList: <p>集群节点信息列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeInfoList: Array
        # @param EsPublicUrl: <p>Es公网地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsPublicUrl: String
        # @param MultiZoneInfo: <p>多可用区网络信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MultiZoneInfo: Array
        # @param DeployMode: <p>部署模式<li>0：单可用区</li><li>1：多可用区，北京、上海、上海金融、广州、南京、香港、新加坡、法兰克福（白名单控制）</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeployMode: Integer
        # @param PublicAccess: <p>ES公网访问状态<li>OPEN：开启</li><li>CLOSE：关闭</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicAccess: String
        # @param EsPublicAcl: <p>ES公网访问控制配置</p>
        # @type EsPublicAcl: :class:`Tencentcloud::Es.v20180416.models.EsAcl`
        # @param KibanaPrivateUrl: <p>Kibana内网地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaPrivateUrl: String
        # @param KibanaPublicAccess: <p>Kibana公网访问状态<li>OPEN：开启</li><li>CLOSE：关闭</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaPublicAccess: String
        # @param KibanaPrivateAccess: <p>Kibana内网访问状态<li>OPEN：开启</li><li>CLOSE：关闭</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaPrivateAccess: String
        # @param SecurityType: <p>6.8（及以上版本）基础版是否开启xpack security认证<li>1：不开启</li><li>2：开启</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecurityType: Integer
        # @param SceneType: <p>场景化模板类型：0、不开启；1、通用场景；2、日志场景；3、搜索场景</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SceneType: Integer
        # @param KibanaConfig: <p>Kibana配置项</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaConfig: String
        # @param KibanaNodeInfo: <p>Kibana节点信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaNodeInfo: :class:`Tencentcloud::Es.v20180416.models.KibanaNodeInfo`
        # @param WebNodeTypeInfo: <p>可视化节点配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WebNodeTypeInfo: :class:`Tencentcloud::Es.v20180416.models.WebNodeTypeInfo`
        # @param Jdk: <p>JDK类型，oracle或kona</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Jdk: String
        # @param Protocol: <p>集群网络通讯协议</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Protocol: String
        # @param SecurityGroups: <p>安全组id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecurityGroups: Array
        # @param ColdNodeType: <p>冷节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColdNodeType: String
        # @param ColdNodeNum: <p>冷节点个数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColdNodeNum: Integer
        # @param ColdCpuNum: <p>冷节点CPU核数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColdCpuNum: Integer
        # @param ColdMemSize: <p>冷节点内存大小，单位GB</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColdMemSize: Integer
        # @param ColdDiskType: <p>冷节点磁盘类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColdDiskType: String
        # @param ColdDiskSize: <p>冷节点磁盘大小，单位GB</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColdDiskSize: Integer
        # @param FrozenNodeType: <p>冻节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrozenNodeType: String
        # @param FrozenNodeNum: <p>冻节点个数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrozenNodeNum: Integer
        # @param FrozenCpuNum: <p>冻节点CPU核数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrozenCpuNum: Integer
        # @param FrozenMemSize: <p>冻节点内存大小，单位GB</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrozenMemSize: Integer
        # @param FrozenDiskType: <p>冻节点磁盘类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrozenDiskType: String
        # @param FrozenDiskSize: <p>冻节点磁盘大小，单位GB</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrozenDiskSize: Integer
        # @param HealthStatus: <p>集群健康状态 -1 未知；0 Green; 1 Yellow; 2 Red</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HealthStatus: Integer
        # @param EsPrivateUrl: <p>https集群内网url</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsPrivateUrl: String
        # @param EsPrivateDomain: <p>https集群内网域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsPrivateDomain: String
        # @param EsConfigSets: <p>集群的配置组信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsConfigSets: Array
        # @param OperationDuration: <p>集群可维护时间段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperationDuration: :class:`Tencentcloud::Es.v20180416.models.OperationDuration`
        # @param OptionalWebServiceInfos: <p>web节点列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OptionalWebServiceInfos: Array
        # @param AutoIndexEnabled: <p>自治索引开关</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoIndexEnabled: Boolean
        # @param EnableHybridStorage: <p>是否支持存储计算分离</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableHybridStorage: Boolean
        # @param ProcessPercent: <p>流程进度</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessPercent: Float
        # @param KibanaAlteringPublicAccess: <p>Kibana的alerting外网告警策略<li>OPEN：开启</li><li>CLOSE：关闭</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaAlteringPublicAccess: String
        # @param HasKernelUpgrade: <p>本月是否有内核可以更新：false-无，true-有</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HasKernelUpgrade: Boolean
        # @param CdcId: <p>cdcId，使用cdc子网时传递</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CdcId: String
        # @param KibanaPrivateVip: <p>kibana内网vip</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaPrivateVip: String
        # @param CustomKibanaPrivateUrl: <p>自定义kibana内网url</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomKibanaPrivateUrl: String
        # @param OutboundPublicAcls: <p>节点出站访问详细信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OutboundPublicAcls: Array
        # @param NetConnectScheme: <p>网络连接方案</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NetConnectScheme: String
        # @param DisasterRecoverGroupAffinity: <p>置放群组相关参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisasterRecoverGroupAffinity: Integer
        # @param SubProductCode: <p>子产品ID枚举值： 开源版：&quot;sp_es_io2&quot;， 基础版：&quot;sp_es_basic&quot;，白金版：&quot;sp_es_platinum&quot;，AI搜索增强版：&quot;sp_es_aisearch&quot;，企业版：&quot;sp_es_enterprise&quot;，CDC白金版：&quot;sp_es_cdc_platinum&quot;，日志增强版：&quot;sp_es_enlogging&quot;，tsearch：&quot;sp_tsearch_io2&quot;，logstash：&quot;sp_es_logstash&quot; ，可以为空，为空的时候后台取LicenseType映射该字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubProductCode: String
        # @param CosBucketStorageSize: <p>存算分离cos用量，单位M</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosBucketStorageSize: Integer
        # @param ReadWriteMode: <p>读写分离模式：0-不开启，1-本地读写分离，2-远端读写分离</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReadWriteMode: Integer
        # @param EnableScheduleRecoverGroup: <p>是否有置放群组异步调度任务</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableScheduleRecoverGroup: Boolean
        # @param EnableScheduleOperationDuration: <p>异步调度任务的时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableScheduleOperationDuration: :class:`Tencentcloud::Es.v20180416.models.EnableScheduleOperationDuration`
        # @param EnableDestroyProtection: <p>开启集群保护：OPEN-开启，CLOSE-关闭</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableDestroyProtection: String
        # @param ShowKibanaIpPort: <p>kibana内网访问地址</p>
        # @type ShowKibanaIpPort: String
        # @param IsCdzLite: <p>是否为CDZLite可用区</p>
        # @type IsCdzLite: Boolean
        # @param EsPrivateTcpUrl: <p>集群内网tcp地址</p>
        # @type EsPrivateTcpUrl: String
        # @param IsInRecycleBin: <p>是否在回收站内</p><p>默认值：false</p>
        # @type IsInRecycleBin: Boolean
        # @param RecycleLockEnabled: <p>回收站内是否锁定</p><p>默认值：false</p>
        # @type RecycleLockEnabled: Boolean
        # @param MayDestroyPoint: <p>预计销毁的时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type MayDestroyPoint: String
        # @param DelayDestroyInterval: <p>延迟销毁的时间</p><p>单位：天</p>
        # @type DelayDestroyInterval: Integer
        # @param EnableAutoReplace: <p>开启异常节点自动替换，0关闭，1开启</p>
        # @type EnableAutoReplace: Integer
        # @param OpenMTLS: <p>开启mtls，0关闭，1开启</p>
        # @type OpenMTLS: Integer
        # @param ServerCertSource: <p>证书类型</p>
        # @type ServerCertSource: String
        # @param OldEsVip: <p>集群待迁移的VIP</p>
        # @type OldEsVip: String
        # @param OldEsPrivateTcpUrl: <p>集群待迁移的TCP地址</p>
        # @type OldEsPrivateTcpUrl: String
        # @param NeedOfflineOldNodesNotify: <p>是否需要从VIP下线旧节点</p>
        # @type NeedOfflineOldNodesNotify: Boolean
        # @param LvmStatus: <p>0 未开启 / 1 已开启 / 2 切换中</p>
        # @type LvmStatus: Integer
        # @param LvmSwitchFlowId: <p>仅 LvmStatus=2 时返回，值为流程id</p>
        # @type LvmSwitchFlowId: Integer
        # @param TlsVersion: <p>TLS版本</p>
        # @type TlsVersion: String

        attr_accessor :InstanceId, :InstanceName, :Region, :Zone, :AppId, :Uin, :VpcUid, :SubnetUid, :Status, :RenewFlag, :ChargeType, :ChargePeriod, :NodeType, :NodeNum, :CpuNum, :MemSize, :DiskType, :DiskSize, :EsDomain, :EsVip, :EsPort, :KibanaUrl, :EsVersion, :EsConfig, :EsAcl, :CreateTime, :UpdateTime, :Deadline, :InstanceType, :IkConfig, :MasterNodeInfo, :CosBackup, :AllowCosBackup, :TagList, :LicenseType, :RealLicenseType, :EnableHotWarmMode, :WarmNodeType, :WarmNodeNum, :WarmCpuNum, :WarmMemSize, :WarmDiskType, :WarmDiskSize, :NodeInfoList, :EsPublicUrl, :MultiZoneInfo, :DeployMode, :PublicAccess, :EsPublicAcl, :KibanaPrivateUrl, :KibanaPublicAccess, :KibanaPrivateAccess, :SecurityType, :SceneType, :KibanaConfig, :KibanaNodeInfo, :WebNodeTypeInfo, :Jdk, :Protocol, :SecurityGroups, :ColdNodeType, :ColdNodeNum, :ColdCpuNum, :ColdMemSize, :ColdDiskType, :ColdDiskSize, :FrozenNodeType, :FrozenNodeNum, :FrozenCpuNum, :FrozenMemSize, :FrozenDiskType, :FrozenDiskSize, :HealthStatus, :EsPrivateUrl, :EsPrivateDomain, :EsConfigSets, :OperationDuration, :OptionalWebServiceInfos, :AutoIndexEnabled, :EnableHybridStorage, :ProcessPercent, :KibanaAlteringPublicAccess, :HasKernelUpgrade, :CdcId, :KibanaPrivateVip, :CustomKibanaPrivateUrl, :OutboundPublicAcls, :NetConnectScheme, :DisasterRecoverGroupAffinity, :SubProductCode, :CosBucketStorageSize, :ReadWriteMode, :EnableScheduleRecoverGroup, :EnableScheduleOperationDuration, :EnableDestroyProtection, :ShowKibanaIpPort, :IsCdzLite, :EsPrivateTcpUrl, :IsInRecycleBin, :RecycleLockEnabled, :MayDestroyPoint, :DelayDestroyInterval, :EnableAutoReplace, :OpenMTLS, :ServerCertSource, :OldEsVip, :OldEsPrivateTcpUrl, :NeedOfflineOldNodesNotify, :LvmStatus, :LvmSwitchFlowId, :TlsVersion

        def initialize(instanceid=nil, instancename=nil, region=nil, zone=nil, appid=nil, uin=nil, vpcuid=nil, subnetuid=nil, status=nil, renewflag=nil, chargetype=nil, chargeperiod=nil, nodetype=nil, nodenum=nil, cpunum=nil, memsize=nil, disktype=nil, disksize=nil, esdomain=nil, esvip=nil, esport=nil, kibanaurl=nil, esversion=nil, esconfig=nil, esacl=nil, createtime=nil, updatetime=nil, deadline=nil, instancetype=nil, ikconfig=nil, masternodeinfo=nil, cosbackup=nil, allowcosbackup=nil, taglist=nil, licensetype=nil, reallicensetype=nil, enablehotwarmmode=nil, warmnodetype=nil, warmnodenum=nil, warmcpunum=nil, warmmemsize=nil, warmdisktype=nil, warmdisksize=nil, nodeinfolist=nil, espublicurl=nil, multizoneinfo=nil, deploymode=nil, publicaccess=nil, espublicacl=nil, kibanaprivateurl=nil, kibanapublicaccess=nil, kibanaprivateaccess=nil, securitytype=nil, scenetype=nil, kibanaconfig=nil, kibananodeinfo=nil, webnodetypeinfo=nil, jdk=nil, protocol=nil, securitygroups=nil, coldnodetype=nil, coldnodenum=nil, coldcpunum=nil, coldmemsize=nil, colddisktype=nil, colddisksize=nil, frozennodetype=nil, frozennodenum=nil, frozencpunum=nil, frozenmemsize=nil, frozendisktype=nil, frozendisksize=nil, healthstatus=nil, esprivateurl=nil, esprivatedomain=nil, esconfigsets=nil, operationduration=nil, optionalwebserviceinfos=nil, autoindexenabled=nil, enablehybridstorage=nil, processpercent=nil, kibanaalteringpublicaccess=nil, haskernelupgrade=nil, cdcid=nil, kibanaprivatevip=nil, customkibanaprivateurl=nil, outboundpublicacls=nil, netconnectscheme=nil, disasterrecovergroupaffinity=nil, subproductcode=nil, cosbucketstoragesize=nil, readwritemode=nil, enableschedulerecovergroup=nil, enablescheduleoperationduration=nil, enabledestroyprotection=nil, showkibanaipport=nil, iscdzlite=nil, esprivatetcpurl=nil, isinrecyclebin=nil, recyclelockenabled=nil, maydestroypoint=nil, delaydestroyinterval=nil, enableautoreplace=nil, openmtls=nil, servercertsource=nil, oldesvip=nil, oldesprivatetcpurl=nil, needofflineoldnodesnotify=nil, lvmstatus=nil, lvmswitchflowid=nil, tlsversion=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Region = region
          @Zone = zone
          @AppId = appid
          @Uin = uin
          @VpcUid = vpcuid
          @SubnetUid = subnetuid
          @Status = status
          @RenewFlag = renewflag
          @ChargeType = chargetype
          @ChargePeriod = chargeperiod
          @NodeType = nodetype
          @NodeNum = nodenum
          @CpuNum = cpunum
          @MemSize = memsize
          @DiskType = disktype
          @DiskSize = disksize
          @EsDomain = esdomain
          @EsVip = esvip
          @EsPort = esport
          @KibanaUrl = kibanaurl
          @EsVersion = esversion
          @EsConfig = esconfig
          @EsAcl = esacl
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Deadline = deadline
          @InstanceType = instancetype
          @IkConfig = ikconfig
          @MasterNodeInfo = masternodeinfo
          @CosBackup = cosbackup
          @AllowCosBackup = allowcosbackup
          @TagList = taglist
          @LicenseType = licensetype
          @RealLicenseType = reallicensetype
          @EnableHotWarmMode = enablehotwarmmode
          @WarmNodeType = warmnodetype
          @WarmNodeNum = warmnodenum
          @WarmCpuNum = warmcpunum
          @WarmMemSize = warmmemsize
          @WarmDiskType = warmdisktype
          @WarmDiskSize = warmdisksize
          @NodeInfoList = nodeinfolist
          @EsPublicUrl = espublicurl
          @MultiZoneInfo = multizoneinfo
          @DeployMode = deploymode
          @PublicAccess = publicaccess
          @EsPublicAcl = espublicacl
          @KibanaPrivateUrl = kibanaprivateurl
          @KibanaPublicAccess = kibanapublicaccess
          @KibanaPrivateAccess = kibanaprivateaccess
          @SecurityType = securitytype
          @SceneType = scenetype
          @KibanaConfig = kibanaconfig
          @KibanaNodeInfo = kibananodeinfo
          @WebNodeTypeInfo = webnodetypeinfo
          @Jdk = jdk
          @Protocol = protocol
          @SecurityGroups = securitygroups
          @ColdNodeType = coldnodetype
          @ColdNodeNum = coldnodenum
          @ColdCpuNum = coldcpunum
          @ColdMemSize = coldmemsize
          @ColdDiskType = colddisktype
          @ColdDiskSize = colddisksize
          @FrozenNodeType = frozennodetype
          @FrozenNodeNum = frozennodenum
          @FrozenCpuNum = frozencpunum
          @FrozenMemSize = frozenmemsize
          @FrozenDiskType = frozendisktype
          @FrozenDiskSize = frozendisksize
          @HealthStatus = healthstatus
          @EsPrivateUrl = esprivateurl
          @EsPrivateDomain = esprivatedomain
          @EsConfigSets = esconfigsets
          @OperationDuration = operationduration
          @OptionalWebServiceInfos = optionalwebserviceinfos
          @AutoIndexEnabled = autoindexenabled
          @EnableHybridStorage = enablehybridstorage
          @ProcessPercent = processpercent
          @KibanaAlteringPublicAccess = kibanaalteringpublicaccess
          @HasKernelUpgrade = haskernelupgrade
          @CdcId = cdcid
          @KibanaPrivateVip = kibanaprivatevip
          @CustomKibanaPrivateUrl = customkibanaprivateurl
          @OutboundPublicAcls = outboundpublicacls
          @NetConnectScheme = netconnectscheme
          @DisasterRecoverGroupAffinity = disasterrecovergroupaffinity
          @SubProductCode = subproductcode
          @CosBucketStorageSize = cosbucketstoragesize
          @ReadWriteMode = readwritemode
          @EnableScheduleRecoverGroup = enableschedulerecovergroup
          @EnableScheduleOperationDuration = enablescheduleoperationduration
          @EnableDestroyProtection = enabledestroyprotection
          @ShowKibanaIpPort = showkibanaipport
          @IsCdzLite = iscdzlite
          @EsPrivateTcpUrl = esprivatetcpurl
          @IsInRecycleBin = isinrecyclebin
          @RecycleLockEnabled = recyclelockenabled
          @MayDestroyPoint = maydestroypoint
          @DelayDestroyInterval = delaydestroyinterval
          @EnableAutoReplace = enableautoreplace
          @OpenMTLS = openmtls
          @ServerCertSource = servercertsource
          @OldEsVip = oldesvip
          @OldEsPrivateTcpUrl = oldesprivatetcpurl
          @NeedOfflineOldNodesNotify = needofflineoldnodesnotify
          @LvmStatus = lvmstatus
          @LvmSwitchFlowId = lvmswitchflowid
          @TlsVersion = tlsversion
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Region = params['Region']
          @Zone = params['Zone']
          @AppId = params['AppId']
          @Uin = params['Uin']
          @VpcUid = params['VpcUid']
          @SubnetUid = params['SubnetUid']
          @Status = params['Status']
          @RenewFlag = params['RenewFlag']
          @ChargeType = params['ChargeType']
          @ChargePeriod = params['ChargePeriod']
          @NodeType = params['NodeType']
          @NodeNum = params['NodeNum']
          @CpuNum = params['CpuNum']
          @MemSize = params['MemSize']
          @DiskType = params['DiskType']
          @DiskSize = params['DiskSize']
          @EsDomain = params['EsDomain']
          @EsVip = params['EsVip']
          @EsPort = params['EsPort']
          @KibanaUrl = params['KibanaUrl']
          @EsVersion = params['EsVersion']
          @EsConfig = params['EsConfig']
          unless params['EsAcl'].nil?
            @EsAcl = EsAcl.new
            @EsAcl.deserialize(params['EsAcl'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Deadline = params['Deadline']
          @InstanceType = params['InstanceType']
          unless params['IkConfig'].nil?
            @IkConfig = EsDictionaryInfo.new
            @IkConfig.deserialize(params['IkConfig'])
          end
          unless params['MasterNodeInfo'].nil?
            @MasterNodeInfo = MasterNodeInfo.new
            @MasterNodeInfo.deserialize(params['MasterNodeInfo'])
          end
          unless params['CosBackup'].nil?
            @CosBackup = CosBackup.new
            @CosBackup.deserialize(params['CosBackup'])
          end
          @AllowCosBackup = params['AllowCosBackup']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
          @LicenseType = params['LicenseType']
          @RealLicenseType = params['RealLicenseType']
          @EnableHotWarmMode = params['EnableHotWarmMode']
          @WarmNodeType = params['WarmNodeType']
          @WarmNodeNum = params['WarmNodeNum']
          @WarmCpuNum = params['WarmCpuNum']
          @WarmMemSize = params['WarmMemSize']
          @WarmDiskType = params['WarmDiskType']
          @WarmDiskSize = params['WarmDiskSize']
          unless params['NodeInfoList'].nil?
            @NodeInfoList = []
            params['NodeInfoList'].each do |i|
              nodeinfo_tmp = NodeInfo.new
              nodeinfo_tmp.deserialize(i)
              @NodeInfoList << nodeinfo_tmp
            end
          end
          @EsPublicUrl = params['EsPublicUrl']
          unless params['MultiZoneInfo'].nil?
            @MultiZoneInfo = []
            params['MultiZoneInfo'].each do |i|
              zonedetail_tmp = ZoneDetail.new
              zonedetail_tmp.deserialize(i)
              @MultiZoneInfo << zonedetail_tmp
            end
          end
          @DeployMode = params['DeployMode']
          @PublicAccess = params['PublicAccess']
          unless params['EsPublicAcl'].nil?
            @EsPublicAcl = EsAcl.new
            @EsPublicAcl.deserialize(params['EsPublicAcl'])
          end
          @KibanaPrivateUrl = params['KibanaPrivateUrl']
          @KibanaPublicAccess = params['KibanaPublicAccess']
          @KibanaPrivateAccess = params['KibanaPrivateAccess']
          @SecurityType = params['SecurityType']
          @SceneType = params['SceneType']
          @KibanaConfig = params['KibanaConfig']
          unless params['KibanaNodeInfo'].nil?
            @KibanaNodeInfo = KibanaNodeInfo.new
            @KibanaNodeInfo.deserialize(params['KibanaNodeInfo'])
          end
          unless params['WebNodeTypeInfo'].nil?
            @WebNodeTypeInfo = WebNodeTypeInfo.new
            @WebNodeTypeInfo.deserialize(params['WebNodeTypeInfo'])
          end
          @Jdk = params['Jdk']
          @Protocol = params['Protocol']
          @SecurityGroups = params['SecurityGroups']
          @ColdNodeType = params['ColdNodeType']
          @ColdNodeNum = params['ColdNodeNum']
          @ColdCpuNum = params['ColdCpuNum']
          @ColdMemSize = params['ColdMemSize']
          @ColdDiskType = params['ColdDiskType']
          @ColdDiskSize = params['ColdDiskSize']
          @FrozenNodeType = params['FrozenNodeType']
          @FrozenNodeNum = params['FrozenNodeNum']
          @FrozenCpuNum = params['FrozenCpuNum']
          @FrozenMemSize = params['FrozenMemSize']
          @FrozenDiskType = params['FrozenDiskType']
          @FrozenDiskSize = params['FrozenDiskSize']
          @HealthStatus = params['HealthStatus']
          @EsPrivateUrl = params['EsPrivateUrl']
          @EsPrivateDomain = params['EsPrivateDomain']
          unless params['EsConfigSets'].nil?
            @EsConfigSets = []
            params['EsConfigSets'].each do |i|
              esconfigsetinfo_tmp = EsConfigSetInfo.new
              esconfigsetinfo_tmp.deserialize(i)
              @EsConfigSets << esconfigsetinfo_tmp
            end
          end
          unless params['OperationDuration'].nil?
            @OperationDuration = OperationDuration.new
            @OperationDuration.deserialize(params['OperationDuration'])
          end
          unless params['OptionalWebServiceInfos'].nil?
            @OptionalWebServiceInfos = []
            params['OptionalWebServiceInfos'].each do |i|
              optionalwebserviceinfo_tmp = OptionalWebServiceInfo.new
              optionalwebserviceinfo_tmp.deserialize(i)
              @OptionalWebServiceInfos << optionalwebserviceinfo_tmp
            end
          end
          @AutoIndexEnabled = params['AutoIndexEnabled']
          @EnableHybridStorage = params['EnableHybridStorage']
          @ProcessPercent = params['ProcessPercent']
          @KibanaAlteringPublicAccess = params['KibanaAlteringPublicAccess']
          @HasKernelUpgrade = params['HasKernelUpgrade']
          @CdcId = params['CdcId']
          @KibanaPrivateVip = params['KibanaPrivateVip']
          @CustomKibanaPrivateUrl = params['CustomKibanaPrivateUrl']
          unless params['OutboundPublicAcls'].nil?
            @OutboundPublicAcls = []
            params['OutboundPublicAcls'].each do |i|
              outboundpublicacl_tmp = OutboundPublicAcl.new
              outboundpublicacl_tmp.deserialize(i)
              @OutboundPublicAcls << outboundpublicacl_tmp
            end
          end
          @NetConnectScheme = params['NetConnectScheme']
          @DisasterRecoverGroupAffinity = params['DisasterRecoverGroupAffinity']
          @SubProductCode = params['SubProductCode']
          @CosBucketStorageSize = params['CosBucketStorageSize']
          @ReadWriteMode = params['ReadWriteMode']
          @EnableScheduleRecoverGroup = params['EnableScheduleRecoverGroup']
          unless params['EnableScheduleOperationDuration'].nil?
            @EnableScheduleOperationDuration = EnableScheduleOperationDuration.new
            @EnableScheduleOperationDuration.deserialize(params['EnableScheduleOperationDuration'])
          end
          @EnableDestroyProtection = params['EnableDestroyProtection']
          @ShowKibanaIpPort = params['ShowKibanaIpPort']
          @IsCdzLite = params['IsCdzLite']
          @EsPrivateTcpUrl = params['EsPrivateTcpUrl']
          @IsInRecycleBin = params['IsInRecycleBin']
          @RecycleLockEnabled = params['RecycleLockEnabled']
          @MayDestroyPoint = params['MayDestroyPoint']
          @DelayDestroyInterval = params['DelayDestroyInterval']
          @EnableAutoReplace = params['EnableAutoReplace']
          @OpenMTLS = params['OpenMTLS']
          @ServerCertSource = params['ServerCertSource']
          @OldEsVip = params['OldEsVip']
          @OldEsPrivateTcpUrl = params['OldEsPrivateTcpUrl']
          @NeedOfflineOldNodesNotify = params['NeedOfflineOldNodesNotify']
          @LvmStatus = params['LvmStatus']
          @LvmSwitchFlowId = params['LvmSwitchFlowId']
          @TlsVersion = params['TlsVersion']
        end
      end

      # ES集群日志详细信息
      class InstanceLog < TencentCloud::Common::AbstractModel
        # @param Time: 日志时间
        # @type Time: String
        # @param Level: 日志级别
        # @type Level: String
        # @param Ip: 集群节点ip
        # @type Ip: String
        # @param Message: 日志内容
        # @type Message: String
        # @param NodeID: 集群节点ID
        # @type NodeID: String
        # @param IndexName: 慢日志索引名
        # @type IndexName: String
        # @param Shard: 慢日志索引分片
        # @type Shard: String
        # @param QueryCost: 慢日志索引查询耗时
        # @type QueryCost: String

        attr_accessor :Time, :Level, :Ip, :Message, :NodeID, :IndexName, :Shard, :QueryCost

        def initialize(time=nil, level=nil, ip=nil, message=nil, nodeid=nil, indexname=nil, shard=nil, querycost=nil)
          @Time = time
          @Level = level
          @Ip = ip
          @Message = message
          @NodeID = nodeid
          @IndexName = indexname
          @Shard = shard
          @QueryCost = querycost
        end

        def deserialize(params)
          @Time = params['Time']
          @Level = params['Level']
          @Ip = params['Ip']
          @Message = params['Message']
          @NodeID = params['NodeID']
          @IndexName = params['IndexName']
          @Shard = params['Shard']
          @QueryCost = params['QueryCost']
        end
      end

      # 节点IP、访问IP、访问时间
      class IpTimePair < TencentCloud::Common::AbstractModel
        # @param Ip: IP地址
        # @type Ip: String
        # @param Timestamp: 时间戳，毫秒
        # @type Timestamp: Integer
        # @param NodeIp: 集群节点IP
        # @type NodeIp: String

        attr_accessor :Ip, :Timestamp, :NodeIp

        def initialize(ip=nil, timestamp=nil, nodeip=nil)
          @Ip = ip
          @Timestamp = timestamp
          @NodeIp = nodeip
        end

        def deserialize(params)
          @Ip = params['Ip']
          @Timestamp = params['Timestamp']
          @NodeIp = params['NodeIp']
        end
      end

      # IP溯源配置
      class IpTraceConfig < TencentCloud::Common::AbstractModel
        # @param EnableRequest: 请求溯源开关
        # @type EnableRequest: Boolean
        # @param EnableResponse: 返回溯源开关
        # @type EnableResponse: Boolean
        # @param EnableRequestBody: 请求消息体溯源开关
        # @type EnableRequestBody: Boolean
        # @param EnableResponseBody: 返回消息体溯源开关
        # @type EnableResponseBody: Boolean
        # @param RemoteIpInclude: 排除IP
        # @type RemoteIpInclude: Array
        # @param RemoteIpExclude: 包含IP
        # @type RemoteIpExclude: Array
        # @param UriInclude: 排除uri
        # @type UriInclude: Array
        # @param UriExclude: 包含uri
        # @type UriExclude: Array

        attr_accessor :EnableRequest, :EnableResponse, :EnableRequestBody, :EnableResponseBody, :RemoteIpInclude, :RemoteIpExclude, :UriInclude, :UriExclude

        def initialize(enablerequest=nil, enableresponse=nil, enablerequestbody=nil, enableresponsebody=nil, remoteipinclude=nil, remoteipexclude=nil, uriinclude=nil, uriexclude=nil)
          @EnableRequest = enablerequest
          @EnableResponse = enableresponse
          @EnableRequestBody = enablerequestbody
          @EnableResponseBody = enableresponsebody
          @RemoteIpInclude = remoteipinclude
          @RemoteIpExclude = remoteipexclude
          @UriInclude = uriinclude
          @UriExclude = uriexclude
        end

        def deserialize(params)
          @EnableRequest = params['EnableRequest']
          @EnableResponse = params['EnableResponse']
          @EnableRequestBody = params['EnableRequestBody']
          @EnableResponseBody = params['EnableResponseBody']
          @RemoteIpInclude = params['RemoteIpInclude']
          @RemoteIpExclude = params['RemoteIpExclude']
          @UriInclude = params['UriInclude']
          @UriExclude = params['UriExclude']
        end
      end

      # IP溯源日志
      class IpTraceLogEntry < TencentCloud::Common::AbstractModel
        # @param Timestamp: 时间
        # @type Timestamp: String
        # @param RemoteIp: 访问IP
        # @type RemoteIp: String
        # @param TraceType: 溯源类型rsp/req
        # @type TraceType: String
        # @param NetType: 访问网络类型，公网/私网
        # @type NetType: String
        # @param Message: 原始消息
        # @type Message: String
        # @param Uri: 访问uri
        # @type Uri: String
        # @param PublicIp: 公网IP
        # @type PublicIp: String
        # @param ReqTypeOrRspStatus: 请求类型或返回状态
        # @type ReqTypeOrRspStatus: String
        # @param NodeIp: 集群节点IP
        # @type NodeIp: String

        attr_accessor :Timestamp, :RemoteIp, :TraceType, :NetType, :Message, :Uri, :PublicIp, :ReqTypeOrRspStatus, :NodeIp

        def initialize(timestamp=nil, remoteip=nil, tracetype=nil, nettype=nil, message=nil, uri=nil, publicip=nil, reqtypeorrspstatus=nil, nodeip=nil)
          @Timestamp = timestamp
          @RemoteIp = remoteip
          @TraceType = tracetype
          @NetType = nettype
          @Message = message
          @Uri = uri
          @PublicIp = publicip
          @ReqTypeOrRspStatus = reqtypeorrspstatus
          @NodeIp = nodeip
        end

        def deserialize(params)
          @Timestamp = params['Timestamp']
          @RemoteIp = params['RemoteIp']
          @TraceType = params['TraceType']
          @NetType = params['NetType']
          @Message = params['Message']
          @Uri = params['Uri']
          @PublicIp = params['PublicIp']
          @ReqTypeOrRspStatus = params['ReqTypeOrRspStatus']
          @NodeIp = params['NodeIp']
        end
      end

      # 智能运维诊断参数
      class JobParam < TencentCloud::Common::AbstractModel
        # @param Jobs: 诊断项列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Jobs: Array
        # @param Indices: 诊断索引
        # @type Indices: String
        # @param Interval: 历史诊断时间
        # @type Interval: Integer

        attr_accessor :Jobs, :Indices, :Interval

        def initialize(jobs=nil, indices=nil, interval=nil)
          @Jobs = jobs
          @Indices = indices
          @Interval = interval
        end

        def deserialize(params)
          @Jobs = params['Jobs']
          @Indices = params['Indices']
          @Interval = params['Interval']
        end
      end

      # OperationDetail使用此结构的数组描述新旧配置
      class KeyValue < TencentCloud::Common::AbstractModel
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

      # 实例Kibana节点相关信息
      class KibanaNodeInfo < TencentCloud::Common::AbstractModel
        # @param KibanaNodeType: Kibana节点规格
        # @type KibanaNodeType: String
        # @param KibanaNodeNum: Kibana节点个数
        # @type KibanaNodeNum: Integer
        # @param KibanaNodeCpuNum: Kibana节点CPU数
        # @type KibanaNodeCpuNum: Integer
        # @param KibanaNodeMemSize: Kibana节点内存GB
        # @type KibanaNodeMemSize: Integer
        # @param KibanaNodeDiskType: Kibana节点磁盘类型
        # @type KibanaNodeDiskType: String
        # @param KibanaNodeDiskSize: Kibana节点磁盘大小
        # @type KibanaNodeDiskSize: Integer

        attr_accessor :KibanaNodeType, :KibanaNodeNum, :KibanaNodeCpuNum, :KibanaNodeMemSize, :KibanaNodeDiskType, :KibanaNodeDiskSize

        def initialize(kibananodetype=nil, kibananodenum=nil, kibananodecpunum=nil, kibananodememsize=nil, kibananodedisktype=nil, kibananodedisksize=nil)
          @KibanaNodeType = kibananodetype
          @KibanaNodeNum = kibananodenum
          @KibanaNodeCpuNum = kibananodecpunum
          @KibanaNodeMemSize = kibananodememsize
          @KibanaNodeDiskType = kibananodedisktype
          @KibanaNodeDiskSize = kibananodedisksize
        end

        def deserialize(params)
          @KibanaNodeType = params['KibanaNodeType']
          @KibanaNodeNum = params['KibanaNodeNum']
          @KibanaNodeCpuNum = params['KibanaNodeCpuNum']
          @KibanaNodeMemSize = params['KibanaNodeMemSize']
          @KibanaNodeDiskType = params['KibanaNodeDiskType']
          @KibanaNodeDiskSize = params['KibanaNodeDiskSize']
        end
      end

      # kibana公网域名白名单参数
      class KibanaPublicAcl < TencentCloud::Common::AbstractModel
        # @param WhiteIpList: kibana访问白名单
        # @type WhiteIpList: Array

        attr_accessor :WhiteIpList

        def initialize(whiteiplist=nil)
          @WhiteIpList = whiteiplist
        end

        def deserialize(params)
          @WhiteIpList = params['WhiteIpList']
        end
      end

      # Kibana视图数据
      class KibanaView < TencentCloud::Common::AbstractModel
        # @param Ip: <p>Kibana节点IP</p>
        # @type Ip: String
        # @param DiskSize: <p>节点总磁盘大小</p>
        # @type DiskSize: Integer
        # @param DiskUsage: <p>磁盘使用率</p>
        # @type DiskUsage: Float
        # @param MemSize: <p>节点内存大小</p>
        # @type MemSize: Integer
        # @param MemUsage: <p>内存使用率</p>
        # @type MemUsage: Float
        # @param CpuNum: <p>节点cpu个数</p>
        # @type CpuNum: Integer
        # @param CpuUsage: <p>cpu使用率</p>
        # @type CpuUsage: Float
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param NodeId: <p>ts-0noqayxu-az6-hot-03222010-0</p>
        # @type NodeId: String
        # @param UserIp: <p>客户侧Ip信息</p>
        # @type UserIp: String

        attr_accessor :Ip, :DiskSize, :DiskUsage, :MemSize, :MemUsage, :CpuNum, :CpuUsage, :Zone, :NodeId, :UserIp

        def initialize(ip=nil, disksize=nil, diskusage=nil, memsize=nil, memusage=nil, cpunum=nil, cpuusage=nil, zone=nil, nodeid=nil, userip=nil)
          @Ip = ip
          @DiskSize = disksize
          @DiskUsage = diskusage
          @MemSize = memsize
          @MemUsage = memusage
          @CpuNum = cpunum
          @CpuUsage = cpuusage
          @Zone = zone
          @NodeId = nodeid
          @UserIp = userip
        end

        def deserialize(params)
          @Ip = params['Ip']
          @DiskSize = params['DiskSize']
          @DiskUsage = params['DiskUsage']
          @MemSize = params['MemSize']
          @MemUsage = params['MemUsage']
          @CpuNum = params['CpuNum']
          @CpuUsage = params['CpuUsage']
          @Zone = params['Zone']
          @NodeId = params['NodeId']
          @UserIp = params['UserIp']
        end
      end

      # 节点本地盘信息
      class LocalDiskInfo < TencentCloud::Common::AbstractModel
        # @param LocalDiskType: 本地盘类型<li>LOCAL_SATA：大数据型</li><li>NVME_SSD：高IO型</li>
        # @type LocalDiskType: String
        # @param LocalDiskSize: 本地盘单盘大小
        # @type LocalDiskSize: Integer
        # @param LocalDiskCount: 本地盘块数
        # @type LocalDiskCount: Integer

        attr_accessor :LocalDiskType, :LocalDiskSize, :LocalDiskCount

        def initialize(localdisktype=nil, localdisksize=nil, localdiskcount=nil)
          @LocalDiskType = localdisktype
          @LocalDiskSize = localdisksize
          @LocalDiskCount = localdiskcount
        end

        def deserialize(params)
          @LocalDiskType = params['LocalDiskType']
          @LocalDiskSize = params['LocalDiskSize']
          @LocalDiskCount = params['LocalDiskCount']
        end
      end

      # 智能运维日志详情
      class LogDetail < TencentCloud::Common::AbstractModel
        # @param Key: 日志异常名
        # @type Key: String
        # @param Advise: 日志异常处理建议
        # @type Advise: String
        # @param Count: 日志异常名出现次数
        # @type Count: Integer

        attr_accessor :Key, :Advise, :Count

        def initialize(key=nil, advise=nil, count=nil)
          @Key = key
          @Advise = advise
          @Count = count
        end

        def deserialize(params)
          @Key = params['Key']
          @Advise = params['Advise']
          @Count = params['Count']
        end
      end

      # Logstash绑定的ES集群信息
      class LogstashBindedES < TencentCloud::Common::AbstractModel
        # @param ESInstanceId: ES集群ID
        # @type ESInstanceId: String
        # @param ESUserName: ES集群用户名
        # @type ESUserName: String
        # @param ESPassword: ES集群密码
        # @type ESPassword: String

        attr_accessor :ESInstanceId, :ESUserName, :ESPassword

        def initialize(esinstanceid=nil, esusername=nil, espassword=nil)
          @ESInstanceId = esinstanceid
          @ESUserName = esusername
          @ESPassword = espassword
        end

        def deserialize(params)
          @ESInstanceId = params['ESInstanceId']
          @ESUserName = params['ESUserName']
          @ESPassword = params['ESPassword']
        end
      end

      # Logstash扩展文件信息
      class LogstashExtendedFile < TencentCloud::Common::AbstractModel
        # @param Name: 扩展文件名称
        # @type Name: String
        # @param Size: 扩展文件大小，单位B
        # @type Size: Integer

        attr_accessor :Name, :Size

        def initialize(name=nil, size=nil)
          @Name = name
          @Size = size
        end

        def deserialize(params)
          @Name = params['Name']
          @Size = params['Size']
        end
      end

      # Logstash实例详细信息
      class LogstashInstanceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param Region: 地域
        # @type Region: String
        # @param Zone: 可用区
        # @type Zone: String
        # @param AppId: 用户ID
        # @type AppId: Integer
        # @param Uin: 用户UIN
        # @type Uin: String
        # @param VpcId: 实例所属VPC的ID
        # @type VpcId: String
        # @param SubnetId: 实例所属子网的ID
        # @type SubnetId: String
        # @param Status: 实例状态，0:处理中,1:正常,-1停止,-2:销毁中,-3:已销毁
        # @type Status: Integer
        # @param ChargeType: 实例计费模式。取值范围：  PREPAID：表示预付费，即包年包月  POSTPAID_BY_HOUR：表示后付费，即按量计费  CDHPAID：CDH付费，即只对CDH计费，不对CDH上的实例计费。
        # @type ChargeType: String
        # @param ChargePeriod: 包年包月购买时长,单位:月
        # @type ChargePeriod: Integer
        # @param RenewFlag: 自动续费标识。取值范围：  NOTIFY_AND_AUTO_RENEW：通知过期且自动续费  NOTIFY_AND_MANUAL_RENEW：通知过期不自动续费  DISABLE_NOTIFY_AND_MANUAL_RENEW：不通知过期不自动续费  默认取值：NOTIFY_AND_AUTO_RENEW。若该参数指定为NOTIFY_AND_AUTO_RENEW，在账户余额充足的情况下，实例到期后将按月自动续费。
        # @type RenewFlag: String
        # @param NodeType: 节点规格<li>LOGSTASH.S1.SMALL2：1核2G</li><li>LOGSTASH.S1.MEDIUM4：2核4G</li><li>LOGSTASH.S1.MEDIUM8：2核8G</li><li>LOGSTASH.S1.LARGE16：4核16G</li><li>LOGSTASH.S1.2XLARGE32：8核32G</li><li>LOGSTASH.S1.4XLARGE32：16核32G</li><li>LOGSTASH.S1.4XLARGE64：16核64G</li>
        # @type NodeType: String
        # @param NodeNum: 节点个数
        # @type NodeNum: Integer
        # @param DiskType: 节点磁盘类型
        # @type DiskType: String
        # @param DiskSize: 节点磁盘大小，单位GB
        # @type DiskSize: Integer
        # @param LogstashVersion: Logstash版本号
        # @type LogstashVersion: String
        # @param LicenseType: License类型<li>oss：开源版</li><li>xpack：基础版</li>默认值xpack
        # @type LicenseType: String
        # @param CreateTime: 实例创建时间
        # @type CreateTime: String
        # @param UpdateTime: 实例最后修改操作时间
        # @type UpdateTime: String
        # @param Deadline: 实例到期时间
        # @type Deadline: String
        # @param Nodes: 实例节点类型
        # @type Nodes: Array
        # @param BindedESInstanceId: 实例绑定的ES集群ID
        # @type BindedESInstanceId: String
        # @param YMLConfig: 实例的YML配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type YMLConfig: String
        # @param ExtendedFiles: 扩展文件列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtendedFiles: Array
        # @param OperationDuration: 可维护时间段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperationDuration: :class:`Tencentcloud::Es.v20180416.models.OperationDuration`
        # @param CpuNum: CPU数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CpuNum: Integer
        # @param TagList: 实例标签信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagList: Array
        # @param MemSize: 内存大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MemSize: Integer
        # @param DeployMode: 部署模式，0：单可用区、1：多可用区
        # @type DeployMode: Integer
        # @param MultiZoneInfo: 多可用区部署时可用区的详细信息
        # @type MultiZoneInfo: Array
        # @param UserDnsIp: 客户自定义dns配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserDnsIp: String

        attr_accessor :InstanceId, :InstanceName, :Region, :Zone, :AppId, :Uin, :VpcId, :SubnetId, :Status, :ChargeType, :ChargePeriod, :RenewFlag, :NodeType, :NodeNum, :DiskType, :DiskSize, :LogstashVersion, :LicenseType, :CreateTime, :UpdateTime, :Deadline, :Nodes, :BindedESInstanceId, :YMLConfig, :ExtendedFiles, :OperationDuration, :CpuNum, :TagList, :MemSize, :DeployMode, :MultiZoneInfo, :UserDnsIp

        def initialize(instanceid=nil, instancename=nil, region=nil, zone=nil, appid=nil, uin=nil, vpcid=nil, subnetid=nil, status=nil, chargetype=nil, chargeperiod=nil, renewflag=nil, nodetype=nil, nodenum=nil, disktype=nil, disksize=nil, logstashversion=nil, licensetype=nil, createtime=nil, updatetime=nil, deadline=nil, nodes=nil, bindedesinstanceid=nil, ymlconfig=nil, extendedfiles=nil, operationduration=nil, cpunum=nil, taglist=nil, memsize=nil, deploymode=nil, multizoneinfo=nil, userdnsip=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Region = region
          @Zone = zone
          @AppId = appid
          @Uin = uin
          @VpcId = vpcid
          @SubnetId = subnetid
          @Status = status
          @ChargeType = chargetype
          @ChargePeriod = chargeperiod
          @RenewFlag = renewflag
          @NodeType = nodetype
          @NodeNum = nodenum
          @DiskType = disktype
          @DiskSize = disksize
          @LogstashVersion = logstashversion
          @LicenseType = licensetype
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Deadline = deadline
          @Nodes = nodes
          @BindedESInstanceId = bindedesinstanceid
          @YMLConfig = ymlconfig
          @ExtendedFiles = extendedfiles
          @OperationDuration = operationduration
          @CpuNum = cpunum
          @TagList = taglist
          @MemSize = memsize
          @DeployMode = deploymode
          @MultiZoneInfo = multizoneinfo
          @UserDnsIp = userdnsip
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Region = params['Region']
          @Zone = params['Zone']
          @AppId = params['AppId']
          @Uin = params['Uin']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Status = params['Status']
          @ChargeType = params['ChargeType']
          @ChargePeriod = params['ChargePeriod']
          @RenewFlag = params['RenewFlag']
          @NodeType = params['NodeType']
          @NodeNum = params['NodeNum']
          @DiskType = params['DiskType']
          @DiskSize = params['DiskSize']
          @LogstashVersion = params['LogstashVersion']
          @LicenseType = params['LicenseType']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Deadline = params['Deadline']
          unless params['Nodes'].nil?
            @Nodes = []
            params['Nodes'].each do |i|
              logstashnodeinfo_tmp = LogstashNodeInfo.new
              logstashnodeinfo_tmp.deserialize(i)
              @Nodes << logstashnodeinfo_tmp
            end
          end
          @BindedESInstanceId = params['BindedESInstanceId']
          @YMLConfig = params['YMLConfig']
          unless params['ExtendedFiles'].nil?
            @ExtendedFiles = []
            params['ExtendedFiles'].each do |i|
              logstashextendedfile_tmp = LogstashExtendedFile.new
              logstashextendedfile_tmp.deserialize(i)
              @ExtendedFiles << logstashextendedfile_tmp
            end
          end
          unless params['OperationDuration'].nil?
            @OperationDuration = OperationDuration.new
            @OperationDuration.deserialize(params['OperationDuration'])
          end
          @CpuNum = params['CpuNum']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
          @MemSize = params['MemSize']
          @DeployMode = params['DeployMode']
          unless params['MultiZoneInfo'].nil?
            @MultiZoneInfo = []
            params['MultiZoneInfo'].each do |i|
              zonedetail_tmp = ZoneDetail.new
              zonedetail_tmp.deserialize(i)
              @MultiZoneInfo << zonedetail_tmp
            end
          end
          @UserDnsIp = params['UserDnsIp']
        end
      end

      # Logstash节点信息
      class LogstashNodeInfo < TencentCloud::Common::AbstractModel
        # @param NodeId: 节点ID
        # @type NodeId: String
        # @param Ip: 节点IP
        # @type Ip: String
        # @param Port: 节点端口
        # @type Port: Integer
        # @param Zone: 节点所在zone
        # @type Zone: String

        attr_accessor :NodeId, :Ip, :Port, :Zone

        def initialize(nodeid=nil, ip=nil, port=nil, zone=nil)
          @NodeId = nodeid
          @Ip = ip
          @Port = port
          @Zone = zone
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @Ip = params['Ip']
          @Port = params['Port']
          @Zone = params['Zone']
        end
      end

      # Logstash节点规格资源描述
      class LogstashNodeTypeResource < TencentCloud::Common::AbstractModel
        # @param NodeTypeName: <p>规格名称</p>
        # @type NodeTypeName: String
        # @param Available: <p>是否可售</p>
        # @type Available: Boolean
        # @param NodeTypeInfo: <p>规格信息</p>
        # @type NodeTypeInfo: :class:`Tencentcloud::Es.v20180416.models.NodeTypeInfo`
        # @param SsdAvailable: <p>SSD盘是否可售</p>
        # @type SsdAvailable: Boolean
        # @param SsdDiskSizeRange: <p>SSD磁盘取值范围</p>
        # @type SsdDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param SsdSoldOutDetail: <p>SSD云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SsdSoldOutDetail: Array
        # @param SataAvailable: <p>SATA盘是否可售</p>
        # @type SataAvailable: Boolean
        # @param SataDiskSizeRange: <p>SATA磁盘取值范围</p>
        # @type SataDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param SsdSoldOutReason: <p>SSD机型售罄原因</p>
        # @type SsdSoldOutReason: String
        # @param SataSoldOutReason: <p>SATA机型售罄原因</p>
        # @type SataSoldOutReason: String
        # @param SataSoldOutDetail: <p>高性能云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SataSoldOutDetail: Array
        # @param LocalDiskInfo: <p>本地盘信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LocalDiskInfo: :class:`Tencentcloud::Es.v20180416.models.LocalDiskInfo`
        # @param DiskCountRange: <p>云盘块数取值范围</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskCountRange: :class:`Tencentcloud::Es.v20180416.models.DiskCountRange`
        # @param HSsdAvailable: <p>增强型SSD是否可用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HSsdAvailable: Boolean
        # @param HSsdSoldOutReason: <p>增强型SSD机型售罄原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HSsdSoldOutReason: String
        # @param HSsdSoldOutDetail: <p>增强型SSD售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HSsdSoldOutDetail: Array
        # @param HSsdDiskSizeRange: <p>增强型SSD磁盘取值范围</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HSsdDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param ThroughputAvailable: <p>吞吐型云盘是否可用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThroughputAvailable: Boolean
        # @param ThroughputSoldOutReason: <p>吞吐型云盘售罄原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThroughputSoldOutReason: String
        # @param ThroughputSoldOutDetail: <p>吞吐型云硬盘售罄</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThroughputSoldOutDetail: Array
        # @param ThroughputDiskSizeRange: <p>吞吐型云盘取值范围</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThroughputDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param BigDataAvailable: <p>BigData盘是否可售</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDataAvailable: Boolean
        # @param BigDataSoldOutReason: <p>BigData盘售罄原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDataSoldOutReason: String
        # @param BigDataSoldOutDetail: <p>大数据型云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDataSoldOutDetail: Array
        # @param BigDataDiskSizeRange: <p>BigData磁盘取值范围</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDataDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param HighIOAvailable: <p>HighIO盘是否可售</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HighIOAvailable: Boolean
        # @param HighIOSoldOutReason: <p>HighIO盘售罄原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HighIOSoldOutReason: String
        # @param HighIOSoldOutDetail: <p>高IO型云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HighIOSoldOutDetail: Array
        # @param HighIODiskSizeRange: <p>HighIO磁盘取值范围</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HighIODiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param BssdAvailable: <p>Bssd盘是否可售</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BssdAvailable: Boolean
        # @param BssdSoldOutReason: <p>Bssd盘售罄原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BssdSoldOutReason: String
        # @param BssdDiskSizeRange: <p>Bssd盘取值范围</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BssdDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param BssdSoldOutDetail: <p>通用型SSD云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BssdSoldOutDetail: Array
        # @param GpuInfo: <p>GpuInfo</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GpuInfo: :class:`Tencentcloud::Es.v20180416.models.GpuInfo`

        attr_accessor :NodeTypeName, :Available, :NodeTypeInfo, :SsdAvailable, :SsdDiskSizeRange, :SsdSoldOutDetail, :SataAvailable, :SataDiskSizeRange, :SsdSoldOutReason, :SataSoldOutReason, :SataSoldOutDetail, :LocalDiskInfo, :DiskCountRange, :HSsdAvailable, :HSsdSoldOutReason, :HSsdSoldOutDetail, :HSsdDiskSizeRange, :ThroughputAvailable, :ThroughputSoldOutReason, :ThroughputSoldOutDetail, :ThroughputDiskSizeRange, :BigDataAvailable, :BigDataSoldOutReason, :BigDataSoldOutDetail, :BigDataDiskSizeRange, :HighIOAvailable, :HighIOSoldOutReason, :HighIOSoldOutDetail, :HighIODiskSizeRange, :BssdAvailable, :BssdSoldOutReason, :BssdDiskSizeRange, :BssdSoldOutDetail, :GpuInfo

        def initialize(nodetypename=nil, available=nil, nodetypeinfo=nil, ssdavailable=nil, ssddisksizerange=nil, ssdsoldoutdetail=nil, sataavailable=nil, satadisksizerange=nil, ssdsoldoutreason=nil, satasoldoutreason=nil, satasoldoutdetail=nil, localdiskinfo=nil, diskcountrange=nil, hssdavailable=nil, hssdsoldoutreason=nil, hssdsoldoutdetail=nil, hssddisksizerange=nil, throughputavailable=nil, throughputsoldoutreason=nil, throughputsoldoutdetail=nil, throughputdisksizerange=nil, bigdataavailable=nil, bigdatasoldoutreason=nil, bigdatasoldoutdetail=nil, bigdatadisksizerange=nil, highioavailable=nil, highiosoldoutreason=nil, highiosoldoutdetail=nil, highiodisksizerange=nil, bssdavailable=nil, bssdsoldoutreason=nil, bssddisksizerange=nil, bssdsoldoutdetail=nil, gpuinfo=nil)
          @NodeTypeName = nodetypename
          @Available = available
          @NodeTypeInfo = nodetypeinfo
          @SsdAvailable = ssdavailable
          @SsdDiskSizeRange = ssddisksizerange
          @SsdSoldOutDetail = ssdsoldoutdetail
          @SataAvailable = sataavailable
          @SataDiskSizeRange = satadisksizerange
          @SsdSoldOutReason = ssdsoldoutreason
          @SataSoldOutReason = satasoldoutreason
          @SataSoldOutDetail = satasoldoutdetail
          @LocalDiskInfo = localdiskinfo
          @DiskCountRange = diskcountrange
          @HSsdAvailable = hssdavailable
          @HSsdSoldOutReason = hssdsoldoutreason
          @HSsdSoldOutDetail = hssdsoldoutdetail
          @HSsdDiskSizeRange = hssddisksizerange
          @ThroughputAvailable = throughputavailable
          @ThroughputSoldOutReason = throughputsoldoutreason
          @ThroughputSoldOutDetail = throughputsoldoutdetail
          @ThroughputDiskSizeRange = throughputdisksizerange
          @BigDataAvailable = bigdataavailable
          @BigDataSoldOutReason = bigdatasoldoutreason
          @BigDataSoldOutDetail = bigdatasoldoutdetail
          @BigDataDiskSizeRange = bigdatadisksizerange
          @HighIOAvailable = highioavailable
          @HighIOSoldOutReason = highiosoldoutreason
          @HighIOSoldOutDetail = highiosoldoutdetail
          @HighIODiskSizeRange = highiodisksizerange
          @BssdAvailable = bssdavailable
          @BssdSoldOutReason = bssdsoldoutreason
          @BssdDiskSizeRange = bssddisksizerange
          @BssdSoldOutDetail = bssdsoldoutdetail
          @GpuInfo = gpuinfo
        end

        def deserialize(params)
          @NodeTypeName = params['NodeTypeName']
          @Available = params['Available']
          unless params['NodeTypeInfo'].nil?
            @NodeTypeInfo = NodeTypeInfo.new
            @NodeTypeInfo.deserialize(params['NodeTypeInfo'])
          end
          @SsdAvailable = params['SsdAvailable']
          unless params['SsdDiskSizeRange'].nil?
            @SsdDiskSizeRange = DiskSizeRange.new
            @SsdDiskSizeRange.deserialize(params['SsdDiskSizeRange'])
          end
          unless params['SsdSoldOutDetail'].nil?
            @SsdSoldOutDetail = []
            params['SsdSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @SsdSoldOutDetail << familyresourcestat_tmp
            end
          end
          @SataAvailable = params['SataAvailable']
          unless params['SataDiskSizeRange'].nil?
            @SataDiskSizeRange = DiskSizeRange.new
            @SataDiskSizeRange.deserialize(params['SataDiskSizeRange'])
          end
          @SsdSoldOutReason = params['SsdSoldOutReason']
          @SataSoldOutReason = params['SataSoldOutReason']
          unless params['SataSoldOutDetail'].nil?
            @SataSoldOutDetail = []
            params['SataSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @SataSoldOutDetail << familyresourcestat_tmp
            end
          end
          unless params['LocalDiskInfo'].nil?
            @LocalDiskInfo = LocalDiskInfo.new
            @LocalDiskInfo.deserialize(params['LocalDiskInfo'])
          end
          unless params['DiskCountRange'].nil?
            @DiskCountRange = DiskCountRange.new
            @DiskCountRange.deserialize(params['DiskCountRange'])
          end
          @HSsdAvailable = params['HSsdAvailable']
          @HSsdSoldOutReason = params['HSsdSoldOutReason']
          unless params['HSsdSoldOutDetail'].nil?
            @HSsdSoldOutDetail = []
            params['HSsdSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @HSsdSoldOutDetail << familyresourcestat_tmp
            end
          end
          unless params['HSsdDiskSizeRange'].nil?
            @HSsdDiskSizeRange = DiskSizeRange.new
            @HSsdDiskSizeRange.deserialize(params['HSsdDiskSizeRange'])
          end
          @ThroughputAvailable = params['ThroughputAvailable']
          @ThroughputSoldOutReason = params['ThroughputSoldOutReason']
          unless params['ThroughputSoldOutDetail'].nil?
            @ThroughputSoldOutDetail = []
            params['ThroughputSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @ThroughputSoldOutDetail << familyresourcestat_tmp
            end
          end
          unless params['ThroughputDiskSizeRange'].nil?
            @ThroughputDiskSizeRange = DiskSizeRange.new
            @ThroughputDiskSizeRange.deserialize(params['ThroughputDiskSizeRange'])
          end
          @BigDataAvailable = params['BigDataAvailable']
          @BigDataSoldOutReason = params['BigDataSoldOutReason']
          unless params['BigDataSoldOutDetail'].nil?
            @BigDataSoldOutDetail = []
            params['BigDataSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @BigDataSoldOutDetail << familyresourcestat_tmp
            end
          end
          unless params['BigDataDiskSizeRange'].nil?
            @BigDataDiskSizeRange = DiskSizeRange.new
            @BigDataDiskSizeRange.deserialize(params['BigDataDiskSizeRange'])
          end
          @HighIOAvailable = params['HighIOAvailable']
          @HighIOSoldOutReason = params['HighIOSoldOutReason']
          unless params['HighIOSoldOutDetail'].nil?
            @HighIOSoldOutDetail = []
            params['HighIOSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @HighIOSoldOutDetail << familyresourcestat_tmp
            end
          end
          unless params['HighIODiskSizeRange'].nil?
            @HighIODiskSizeRange = DiskSizeRange.new
            @HighIODiskSizeRange.deserialize(params['HighIODiskSizeRange'])
          end
          @BssdAvailable = params['BssdAvailable']
          @BssdSoldOutReason = params['BssdSoldOutReason']
          unless params['BssdDiskSizeRange'].nil?
            @BssdDiskSizeRange = DiskSizeRange.new
            @BssdDiskSizeRange.deserialize(params['BssdDiskSizeRange'])
          end
          unless params['BssdSoldOutDetail'].nil?
            @BssdSoldOutDetail = []
            params['BssdSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @BssdSoldOutDetail << familyresourcestat_tmp
            end
          end
          unless params['GpuInfo'].nil?
            @GpuInfo = GpuInfo.new
            @GpuInfo.deserialize(params['GpuInfo'])
          end
        end
      end

      # Logstash节点维度视图数据
      class LogstashNodeView < TencentCloud::Common::AbstractModel
        # @param NodeId: 节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeId: String
        # @param NodeIp: 节点IP
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeIp: String
        # @param NodeHttpIp: 节点HTTP IP
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeHttpIp: String
        # @param Zone: 可用区
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String
        # @param DiskSize: 节点总磁盘大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskSize: Integer
        # @param DiskUsage: 磁盘使用率
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskUsage: Float
        # @param MemSize: 节点内存大小，单位GB
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MemSize: Integer
        # @param MemUsage: 内存使用率
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MemUsage: Float
        # @param JvmMemUsage: JVM内存使用率
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JvmMemUsage: Float
        # @param CpuNum: 节点cpu个数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CpuNum: Integer
        # @param CpuUsage: cpu使用率
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CpuUsage: Float

        attr_accessor :NodeId, :NodeIp, :NodeHttpIp, :Zone, :DiskSize, :DiskUsage, :MemSize, :MemUsage, :JvmMemUsage, :CpuNum, :CpuUsage

        def initialize(nodeid=nil, nodeip=nil, nodehttpip=nil, zone=nil, disksize=nil, diskusage=nil, memsize=nil, memusage=nil, jvmmemusage=nil, cpunum=nil, cpuusage=nil)
          @NodeId = nodeid
          @NodeIp = nodeip
          @NodeHttpIp = nodehttpip
          @Zone = zone
          @DiskSize = disksize
          @DiskUsage = diskusage
          @MemSize = memsize
          @MemUsage = memusage
          @JvmMemUsage = jvmmemusage
          @CpuNum = cpunum
          @CpuUsage = cpuusage
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @NodeIp = params['NodeIp']
          @NodeHttpIp = params['NodeHttpIp']
          @Zone = params['Zone']
          @DiskSize = params['DiskSize']
          @DiskUsage = params['DiskUsage']
          @MemSize = params['MemSize']
          @MemUsage = params['MemUsage']
          @JvmMemUsage = params['JvmMemUsage']
          @CpuNum = params['CpuNum']
          @CpuUsage = params['CpuUsage']
        end
      end

      # Logstash管道信息
      class LogstashPipeline < TencentCloud::Common::AbstractModel
        # @param PipelineId: 管道ID
        # @type PipelineId: String
        # @param PipelineDesc: 管道描述信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PipelineDesc: String
        # @param Config: 管道配置内容
        # @type Config: String
        # @param Workers: 管道的Worker数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Workers: Integer
        # @param BatchSize: 管道批处理大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BatchSize: Integer
        # @param BatchDelay: 管道批处理延迟
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BatchDelay: Integer
        # @param QueueType: 管道缓冲队列类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueType: String
        # @param QueueMaxBytes: 管道缓冲队列大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueMaxBytes: String
        # @param QueueCheckPointWrites: 管道缓冲队列检查点写入数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueCheckPointWrites: Integer

        attr_accessor :PipelineId, :PipelineDesc, :Config, :Workers, :BatchSize, :BatchDelay, :QueueType, :QueueMaxBytes, :QueueCheckPointWrites

        def initialize(pipelineid=nil, pipelinedesc=nil, config=nil, workers=nil, batchsize=nil, batchdelay=nil, queuetype=nil, queuemaxbytes=nil, queuecheckpointwrites=nil)
          @PipelineId = pipelineid
          @PipelineDesc = pipelinedesc
          @Config = config
          @Workers = workers
          @BatchSize = batchsize
          @BatchDelay = batchdelay
          @QueueType = queuetype
          @QueueMaxBytes = queuemaxbytes
          @QueueCheckPointWrites = queuecheckpointwrites
        end

        def deserialize(params)
          @PipelineId = params['PipelineId']
          @PipelineDesc = params['PipelineDesc']
          @Config = params['Config']
          @Workers = params['Workers']
          @BatchSize = params['BatchSize']
          @BatchDelay = params['BatchDelay']
          @QueueType = params['QueueType']
          @QueueMaxBytes = params['QueueMaxBytes']
          @QueueCheckPointWrites = params['QueueCheckPointWrites']
        end
      end

      # Logstash管道信息
      class LogstashPipelineInfo < TencentCloud::Common::AbstractModel
        # @param PipelineId: 管道ID
        # @type PipelineId: String
        # @param PipelineDesc: 管道描述信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PipelineDesc: String
        # @param Config: 管道配置内容
        # @type Config: String
        # @param Status: 管道状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param Workers: 管道的Worker数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Workers: Integer
        # @param BatchSize: 管道批处理大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BatchSize: Integer
        # @param BatchDelay: 管道批处理延迟
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BatchDelay: Integer
        # @param QueueType: 管道缓冲队列类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueType: String
        # @param QueueMaxBytes: 管道缓冲队列大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueMaxBytes: String
        # @param QueueCheckPointWrites: 管道缓冲队列检查点写入数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueCheckPointWrites: Integer
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String

        attr_accessor :PipelineId, :PipelineDesc, :Config, :Status, :Workers, :BatchSize, :BatchDelay, :QueueType, :QueueMaxBytes, :QueueCheckPointWrites, :CreateTime, :UpdateTime

        def initialize(pipelineid=nil, pipelinedesc=nil, config=nil, status=nil, workers=nil, batchsize=nil, batchdelay=nil, queuetype=nil, queuemaxbytes=nil, queuecheckpointwrites=nil, createtime=nil, updatetime=nil)
          @PipelineId = pipelineid
          @PipelineDesc = pipelinedesc
          @Config = config
          @Status = status
          @Workers = workers
          @BatchSize = batchsize
          @BatchDelay = batchdelay
          @QueueType = queuetype
          @QueueMaxBytes = queuemaxbytes
          @QueueCheckPointWrites = queuecheckpointwrites
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @PipelineId = params['PipelineId']
          @PipelineDesc = params['PipelineDesc']
          @Config = params['Config']
          @Status = params['Status']
          @Workers = params['Workers']
          @BatchSize = params['BatchSize']
          @BatchDelay = params['BatchDelay']
          @QueueType = params['QueueType']
          @QueueMaxBytes = params['QueueMaxBytes']
          @QueueCheckPointWrites = params['QueueCheckPointWrites']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # Logstash可用区资源描述
      class LogstashZoneResource < TencentCloud::Common::AbstractModel
        # @param ZoneName: 可用区名称
        # @type ZoneName: String
        # @param Available: 是否可售
        # @type Available: Boolean
        # @param NodeTypeList: 节点规格资源列表
        # @type NodeTypeList: Array
        # @param AvailNodeFamilies: 可用节点机型族列表
        # @type AvailNodeFamilies: Array

        attr_accessor :ZoneName, :Available, :NodeTypeList, :AvailNodeFamilies

        def initialize(zonename=nil, available=nil, nodetypelist=nil, availnodefamilies=nil)
          @ZoneName = zonename
          @Available = available
          @NodeTypeList = nodetypelist
          @AvailNodeFamilies = availnodefamilies
        end

        def deserialize(params)
          @ZoneName = params['ZoneName']
          @Available = params['Available']
          unless params['NodeTypeList'].nil?
            @NodeTypeList = []
            params['NodeTypeList'].each do |i|
              logstashnodetyperesource_tmp = LogstashNodeTypeResource.new
              logstashnodetyperesource_tmp.deserialize(i)
              @NodeTypeList << logstashnodetyperesource_tmp
            end
          end
          @AvailNodeFamilies = params['AvailNodeFamilies']
        end
      end

      # 实例专用主节点相关信息
      class MasterNodeInfo < TencentCloud::Common::AbstractModel
        # @param EnableDedicatedMaster: 是否启用了专用主节点
        # @type EnableDedicatedMaster: Boolean
        # @param MasterNodeType: 专用主节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li>
        # @type MasterNodeType: String
        # @param MasterNodeNum: 专用主节点个数
        # @type MasterNodeNum: Integer
        # @param MasterNodeCpuNum: 专用主节点CPU核数
        # @type MasterNodeCpuNum: Integer
        # @param MasterNodeMemSize: 专用主节点内存大小，单位GB
        # @type MasterNodeMemSize: Integer
        # @param MasterNodeDiskSize: 专用主节点磁盘大小，单位GB
        # @type MasterNodeDiskSize: Integer
        # @param MasterNodeDiskType: 专用主节点磁盘类型
        # @type MasterNodeDiskType: String

        attr_accessor :EnableDedicatedMaster, :MasterNodeType, :MasterNodeNum, :MasterNodeCpuNum, :MasterNodeMemSize, :MasterNodeDiskSize, :MasterNodeDiskType

        def initialize(enablededicatedmaster=nil, masternodetype=nil, masternodenum=nil, masternodecpunum=nil, masternodememsize=nil, masternodedisksize=nil, masternodedisktype=nil)
          @EnableDedicatedMaster = enablededicatedmaster
          @MasterNodeType = masternodetype
          @MasterNodeNum = masternodenum
          @MasterNodeCpuNum = masternodecpunum
          @MasterNodeMemSize = masternodememsize
          @MasterNodeDiskSize = masternodedisksize
          @MasterNodeDiskType = masternodedisktype
        end

        def deserialize(params)
          @EnableDedicatedMaster = params['EnableDedicatedMaster']
          @MasterNodeType = params['MasterNodeType']
          @MasterNodeNum = params['MasterNodeNum']
          @MasterNodeCpuNum = params['MasterNodeCpuNum']
          @MasterNodeMemSize = params['MasterNodeMemSize']
          @MasterNodeDiskSize = params['MasterNodeDiskSize']
          @MasterNodeDiskType = params['MasterNodeDiskType']
        end
      end

      # 智能运维指标
      class Metric < TencentCloud::Common::AbstractModel
        # @param Dimensions: 指标维度族
        # @type Dimensions: Array
        # @param Value: 指标值
        # @type Value: Float

        attr_accessor :Dimensions, :Value

        def initialize(dimensions=nil, value=nil)
          @Dimensions = dimensions
          @Value = value
        end

        def deserialize(params)
          unless params['Dimensions'].nil?
            @Dimensions = []
            params['Dimensions'].each do |i|
              dimension_tmp = Dimension.new
              dimension_tmp.deserialize(i)
              @Dimensions << dimension_tmp
            end
          end
          @Value = params['Value']
        end
      end

      # 全部指标数据
      class MetricAllData < TencentCloud::Common::AbstractModel
        # @param IndexTraffic: 索引流量
        # @type IndexTraffic: Float
        # @param Storage: 存储大小
        # @type Storage: Float
        # @param ReadReqTimes: 读请求次数
        # @type ReadReqTimes: Integer
        # @param WriteReqTimes: 写请求次数
        # @type WriteReqTimes: Integer
        # @param DocCount: 文档数量
        # @type DocCount: Integer

        attr_accessor :IndexTraffic, :Storage, :ReadReqTimes, :WriteReqTimes, :DocCount

        def initialize(indextraffic=nil, storage=nil, readreqtimes=nil, writereqtimes=nil, doccount=nil)
          @IndexTraffic = indextraffic
          @Storage = storage
          @ReadReqTimes = readreqtimes
          @WriteReqTimes = writereqtimes
          @DocCount = doccount
        end

        def deserialize(params)
          @IndexTraffic = params['IndexTraffic']
          @Storage = params['Storage']
          @ReadReqTimes = params['ReadReqTimes']
          @WriteReqTimes = params['WriteReqTimes']
          @DocCount = params['DocCount']
        end
      end

      # 智能运维指标详情
      class MetricDetail < TencentCloud::Common::AbstractModel
        # @param Key: 指标详情名
        # @type Key: String
        # @param Metrics: 指标详情值
        # @type Metrics: Array

        attr_accessor :Key, :Metrics

        def initialize(key=nil, metrics=nil)
          @Key = key
          @Metrics = metrics
        end

        def deserialize(params)
          @Key = params['Key']
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              metric_tmp = Metric.new
              metric_tmp.deserialize(i)
              @Metrics << metric_tmp
            end
          end
        end
      end

      # 指标数据map
      class MetricMapByIndexId < TencentCloud::Common::AbstractModel
        # @param IndexId: 实例id
        # @type IndexId: String
        # @param MetricAllData: 指标数据
        # @type MetricAllData: :class:`Tencentcloud::Es.v20180416.models.MetricAllData`

        attr_accessor :IndexId, :MetricAllData

        def initialize(indexid=nil, metricalldata=nil)
          @IndexId = indexid
          @MetricAllData = metricalldata
        end

        def deserialize(params)
          @IndexId = params['IndexId']
          unless params['MetricAllData'].nil?
            @MetricAllData = MetricAllData.new
            @MetricAllData.deserialize(params['MetricAllData'])
          end
        end
      end

      # ModifyAutoBackUpCommonInfo请求参数结构体
      class ModifyAutoBackUpCommonInfoRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ModifyAutoBackUpCommonInfo返回参数结构体
      class ModifyAutoBackUpCommonInfoResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyAutoBackUpStrategy请求参数结构体
      class ModifyAutoBackUpStrategyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例名称
        # @type InstanceId: String
        # @param StrategyName: 当前策略名称
        # @type StrategyName: String
        # @param CosBackup: 策略信息
        # @type CosBackup: :class:`Tencentcloud::Es.v20180416.models.CosBackup`

        attr_accessor :InstanceId, :StrategyName, :CosBackup

        def initialize(instanceid=nil, strategyname=nil, cosbackup=nil)
          @InstanceId = instanceid
          @StrategyName = strategyname
          @CosBackup = cosbackup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StrategyName = params['StrategyName']
          unless params['CosBackup'].nil?
            @CosBackup = CosBackup.new
            @CosBackup.deserialize(params['CosBackup'])
          end
        end
      end

      # ModifyAutoBackUpStrategy返回参数结构体
      class ModifyAutoBackUpStrategyResponse < TencentCloud::Common::AbstractModel
        # @param Status: true 成功; false 失败
        # @type Status: Boolean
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

      # ModifyAutoScaleDiskInfo请求参数结构体
      class ModifyAutoScaleDiskInfoRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例名称
        # @type InstanceId: String
        # @param AutoScaleDiskInfoList: 自动扩盘参数列表
        # @type AutoScaleDiskInfoList: Array
        # @param DeleteNodeTypeList: 需要删除的自动扩盘节点类型
        # @type DeleteNodeTypeList: Array

        attr_accessor :InstanceId, :AutoScaleDiskInfoList, :DeleteNodeTypeList

        def initialize(instanceid=nil, autoscalediskinfolist=nil, deletenodetypelist=nil)
          @InstanceId = instanceid
          @AutoScaleDiskInfoList = autoscalediskinfolist
          @DeleteNodeTypeList = deletenodetypelist
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['AutoScaleDiskInfoList'].nil?
            @AutoScaleDiskInfoList = []
            params['AutoScaleDiskInfoList'].each do |i|
              autoscalediskinfo_tmp = AutoScaleDiskInfo.new
              autoscalediskinfo_tmp.deserialize(i)
              @AutoScaleDiskInfoList << autoscalediskinfo_tmp
            end
          end
          @DeleteNodeTypeList = params['DeleteNodeTypeList']
        end
      end

      # ModifyAutoScaleDiskInfo返回参数结构体
      class ModifyAutoScaleDiskInfoResponse < TencentCloud::Common::AbstractModel
        # @param Status: true 成功; false 失败
        # @type Status: Boolean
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

      # ModifyEsVipSecurityGroup请求参数结构体
      class ModifyEsVipSecurityGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: es集群的实例id
        # @type InstanceId: String
        # @param SecurityGroupIds: 安全组id列表
        # @type SecurityGroupIds: Array

        attr_accessor :InstanceId, :SecurityGroupIds

        def initialize(instanceid=nil, securitygroupids=nil)
          @InstanceId = instanceid
          @SecurityGroupIds = securitygroupids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SecurityGroupIds = params['SecurityGroupIds']
        end
      end

      # ModifyEsVipSecurityGroup返回参数结构体
      class ModifyEsVipSecurityGroupResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # TKE命名空间
      class Namespaces < TencentCloud::Common::AbstractModel
        # @param Include: 包含的命名空间的列表，单个命名空间支持小写字母、数字、连接符-、下划线_，最多支持63个字符
        # @type Include: Array
        # @param Exclude: 不包含的命名空间列表，单个命名空间支持小写字母、数字、连接符-、下划线_，最多支持63个字符
        # @type Exclude: Array

        attr_accessor :Include, :Exclude

        def initialize(include=nil, exclude=nil)
          @Include = include
          @Exclude = exclude
        end

        def deserialize(params)
          @Include = params['Include']
          @Exclude = params['Exclude']
        end
      end

      # 集群中一种节点类型（如热数据节点，冷数据节点，专用主节点等）的规格描述信息，包括节点类型，节点个数，节点规格，磁盘类型，磁盘大小等, Type不指定时默认为热数据节点；如果节点为master节点，则DiskType和DiskSize参数会被忽略（主节点无数据盘）
      class NodeInfo < TencentCloud::Common::AbstractModel
        # @param NodeNum: <p>节点数量</p>
        # @type NodeNum: Integer
        # @param NodeType: <p>节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li></p>
        # @type NodeType: String
        # @param Type: <p>节点类型</p><p>枚举值：</p><ul><li>hotData： 热数据节点</li><li>warmData： 冷数据节点</li><li>dedicatedMaster： 专用主节点</li><li>dedicatedCoordinating： 专用协调节点</li><li>dedicatedMl： 专用机器学习节点</li></ul>
        # @type Type: String
        # @param DiskType: <p>节点磁盘类型<li>CLOUD_SSD：SSD云硬盘</li><li>CLOUD_PREMIUM：高硬能云硬盘</li>默认值CLOUD_SSD</p>
        # @type DiskType: String
        # @param DiskSize: <p>节点磁盘容量（单位GB）</p>
        # @type DiskSize: Integer
        # @param LocalDiskInfo: <p>节点本地盘信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LocalDiskInfo: :class:`Tencentcloud::Es.v20180416.models.LocalDiskInfo`
        # @param DiskCount: <p>节点磁盘块数</p>
        # @type DiskCount: Integer
        # @param DiskEncrypt: <p>节点磁盘是否加密 0: 不加密，1: 加密；默认不加密</p>
        # @type DiskEncrypt: Integer
        # @param KmsKeyId: <p>自定义加密密钥id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KmsKeyId: String
        # @param KmsKeyName: <p>自定义加密密钥name</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KmsKeyName: String
        # @param CpuNum: <p>cpu数目</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CpuNum: Integer
        # @param MemSize: <p>内存大小，单位GB</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MemSize: Integer
        # @param DiskEnhance: <p>硬盘额外性能</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskEnhance: Integer
        # @param GpuInfo: <p>节点Gpu信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GpuInfo: :class:`Tencentcloud::Es.v20180416.models.GpuInfo`

        attr_accessor :NodeNum, :NodeType, :Type, :DiskType, :DiskSize, :LocalDiskInfo, :DiskCount, :DiskEncrypt, :KmsKeyId, :KmsKeyName, :CpuNum, :MemSize, :DiskEnhance, :GpuInfo

        def initialize(nodenum=nil, nodetype=nil, type=nil, disktype=nil, disksize=nil, localdiskinfo=nil, diskcount=nil, diskencrypt=nil, kmskeyid=nil, kmskeyname=nil, cpunum=nil, memsize=nil, diskenhance=nil, gpuinfo=nil)
          @NodeNum = nodenum
          @NodeType = nodetype
          @Type = type
          @DiskType = disktype
          @DiskSize = disksize
          @LocalDiskInfo = localdiskinfo
          @DiskCount = diskcount
          @DiskEncrypt = diskencrypt
          @KmsKeyId = kmskeyid
          @KmsKeyName = kmskeyname
          @CpuNum = cpunum
          @MemSize = memsize
          @DiskEnhance = diskenhance
          @GpuInfo = gpuinfo
        end

        def deserialize(params)
          @NodeNum = params['NodeNum']
          @NodeType = params['NodeType']
          @Type = params['Type']
          @DiskType = params['DiskType']
          @DiskSize = params['DiskSize']
          unless params['LocalDiskInfo'].nil?
            @LocalDiskInfo = LocalDiskInfo.new
            @LocalDiskInfo.deserialize(params['LocalDiskInfo'])
          end
          @DiskCount = params['DiskCount']
          @DiskEncrypt = params['DiskEncrypt']
          @KmsKeyId = params['KmsKeyId']
          @KmsKeyName = params['KmsKeyName']
          @CpuNum = params['CpuNum']
          @MemSize = params['MemSize']
          @DiskEnhance = params['DiskEnhance']
          unless params['GpuInfo'].nil?
            @GpuInfo = GpuInfo.new
            @GpuInfo.deserialize(params['GpuInfo'])
          end
        end
      end

      # 磁盘上下限
      class NodeTypeDiskSizeRange < TencentCloud::Common::AbstractModel
        # @param NodeType: 机器类型
        # @type NodeType: String
        # @param Type: 节点类型
        # @type Type: String
        # @param DiskType: 磁盘类型
        # @type DiskType: String
        # @param Min: 磁盘最小值
        # @type Min: Integer
        # @param Med: 中刻度值
        # @type Med: Integer
        # @param Max: 磁盘最大值
        # @type Max: Integer
        # @param DiskCountMin: 磁盘最小个数
        # @type DiskCountMin: Integer
        # @param DiskCountMax: 磁盘最大个数
        # @type DiskCountMax: Integer
        # @param DiskEncrypt: 是否加密盘
        # @type DiskEncrypt: Integer
        # @param DiskEnhance: 是否增强
        # @type DiskEnhance: Integer
        # @param IsLvm: 是否lvm
        # @type IsLvm: Integer
        # @param IsLocalDiskType: 是否本地盘
        # @type IsLocalDiskType: Boolean

        attr_accessor :NodeType, :Type, :DiskType, :Min, :Med, :Max, :DiskCountMin, :DiskCountMax, :DiskEncrypt, :DiskEnhance, :IsLvm, :IsLocalDiskType

        def initialize(nodetype=nil, type=nil, disktype=nil, min=nil, med=nil, max=nil, diskcountmin=nil, diskcountmax=nil, diskencrypt=nil, diskenhance=nil, islvm=nil, islocaldisktype=nil)
          @NodeType = nodetype
          @Type = type
          @DiskType = disktype
          @Min = min
          @Med = med
          @Max = max
          @DiskCountMin = diskcountmin
          @DiskCountMax = diskcountmax
          @DiskEncrypt = diskencrypt
          @DiskEnhance = diskenhance
          @IsLvm = islvm
          @IsLocalDiskType = islocaldisktype
        end

        def deserialize(params)
          @NodeType = params['NodeType']
          @Type = params['Type']
          @DiskType = params['DiskType']
          @Min = params['Min']
          @Med = params['Med']
          @Max = params['Max']
          @DiskCountMin = params['DiskCountMin']
          @DiskCountMax = params['DiskCountMax']
          @DiskEncrypt = params['DiskEncrypt']
          @DiskEnhance = params['DiskEnhance']
          @IsLvm = params['IsLvm']
          @IsLocalDiskType = params['IsLocalDiskType']
        end
      end

      # 节点规格信息
      class NodeTypeInfo < TencentCloud::Common::AbstractModel
        # @param Cpu: CPU核数
        # @type Cpu: Integer
        # @param Mem: 内存大小，单位GB
        # @type Mem: Integer
        # @param Desc: 规格描述
        # @type Desc: String

        attr_accessor :Cpu, :Mem, :Desc

        def initialize(cpu=nil, mem=nil, desc=nil)
          @Cpu = cpu
          @Mem = mem
          @Desc = desc
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @Desc = params['Desc']
        end
      end

      # 节点规格资源描述
      class NodeTypeResource < TencentCloud::Common::AbstractModel
        # @param NodeTypeName: <p>规格名称</p>
        # @type NodeTypeName: String
        # @param Available: <p>是否可售</p>
        # @type Available: Boolean
        # @param NodeTypeInfo: <p>规格信息</p>
        # @type NodeTypeInfo: :class:`Tencentcloud::Es.v20180416.models.NodeTypeInfo`
        # @param SsdAvailable: <p>SSD盘是否可售</p>
        # @type SsdAvailable: Boolean
        # @param SsdDiskSizeRange: <p>SSD磁盘取值范围</p>
        # @type SsdDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param SsdSoldOutReason: <p>SSD机型售罄原因</p>
        # @type SsdSoldOutReason: String
        # @param SsdSoldOutDetail: <p>SSD云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SsdSoldOutDetail: Array
        # @param SataAvailable: <p>SATA盘是否可售</p>
        # @type SataAvailable: Boolean
        # @param SataDiskSizeRange: <p>SATA磁盘取值范围</p>
        # @type SataDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param SataSoldOutReason: <p>SATA机型售罄原因</p>
        # @type SataSoldOutReason: String
        # @param SataSoldOutDetail: <p>高性能云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SataSoldOutDetail: Array
        # @param LocalDiskInfo: <p>本地盘信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LocalDiskInfo: :class:`Tencentcloud::Es.v20180416.models.LocalDiskInfo`
        # @param DiskCountRange: <p>云盘块数取值范围</p>
        # @type DiskCountRange: :class:`Tencentcloud::Es.v20180416.models.DiskCountRange`
        # @param HSsdAvailable: <p>HSSD盘是否可售</p>
        # @type HSsdAvailable: Boolean
        # @param HSsdDiskSizeRange: <p>HSSD磁盘取值范围</p>
        # @type HSsdDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param HSsdSoldOutReason: <p>HSSD机型售罄原因</p>
        # @type HSsdSoldOutReason: String
        # @param HSsdSoldOutDetail: <p>增强型SSD售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HSsdSoldOutDetail: Array
        # @param ThroughputAvailable: <p>Throughput盘是否可售</p>
        # @type ThroughputAvailable: Boolean
        # @param ThroughputDiskSizeRange: <p>Throughput磁盘取值范围</p>
        # @type ThroughputDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param ThroughputSoldOutReason: <p>Throughput机型售罄原因</p>
        # @type ThroughputSoldOutReason: String
        # @param ThroughputSoldOutDetail: <p>吞吐型云硬盘售罄</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThroughputSoldOutDetail: Array
        # @param BigDataAvailable: <p>BigData盘是否可售</p>
        # @type BigDataAvailable: Boolean
        # @param BigDataDiskSizeRange: <p>BigData磁盘取值范围</p>
        # @type BigDataDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param BigDataSoldOutReason: <p>BigData盘售罄原因</p>
        # @type BigDataSoldOutReason: String
        # @param BigDataSoldOutDetail: <p>大数据型云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BigDataSoldOutDetail: Array
        # @param HighIOAvailable: <p>HighIO盘是否可售</p>
        # @type HighIOAvailable: Boolean
        # @param HighIOSoldOutReason: <p>HighIO盘售罄原因</p>
        # @type HighIOSoldOutReason: String
        # @param HighIODiskSizeRange: <p>HighIO磁盘取值范围</p>
        # @type HighIODiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param HighIOSoldOutDetail: <p>高IO型云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HighIOSoldOutDetail: Array
        # @param BssdAvailable: <p>Bssd盘是否可售</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BssdAvailable: Boolean
        # @param BssdDiskSizeRange: <p>Bssd盘取值范围</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BssdDiskSizeRange: :class:`Tencentcloud::Es.v20180416.models.DiskSizeRange`
        # @param BssdSoldOutReason: <p>Bssd盘售罄原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BssdSoldOutReason: String
        # @param BssdSoldOutDetail: <p>通用型SSD云硬盘售罄明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BssdSoldOutDetail: Array
        # @param GpuInfo: <p>节点Gpu信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GpuInfo: :class:`Tencentcloud::Es.v20180416.models.GpuInfo`

        attr_accessor :NodeTypeName, :Available, :NodeTypeInfo, :SsdAvailable, :SsdDiskSizeRange, :SsdSoldOutReason, :SsdSoldOutDetail, :SataAvailable, :SataDiskSizeRange, :SataSoldOutReason, :SataSoldOutDetail, :LocalDiskInfo, :DiskCountRange, :HSsdAvailable, :HSsdDiskSizeRange, :HSsdSoldOutReason, :HSsdSoldOutDetail, :ThroughputAvailable, :ThroughputDiskSizeRange, :ThroughputSoldOutReason, :ThroughputSoldOutDetail, :BigDataAvailable, :BigDataDiskSizeRange, :BigDataSoldOutReason, :BigDataSoldOutDetail, :HighIOAvailable, :HighIOSoldOutReason, :HighIODiskSizeRange, :HighIOSoldOutDetail, :BssdAvailable, :BssdDiskSizeRange, :BssdSoldOutReason, :BssdSoldOutDetail, :GpuInfo

        def initialize(nodetypename=nil, available=nil, nodetypeinfo=nil, ssdavailable=nil, ssddisksizerange=nil, ssdsoldoutreason=nil, ssdsoldoutdetail=nil, sataavailable=nil, satadisksizerange=nil, satasoldoutreason=nil, satasoldoutdetail=nil, localdiskinfo=nil, diskcountrange=nil, hssdavailable=nil, hssddisksizerange=nil, hssdsoldoutreason=nil, hssdsoldoutdetail=nil, throughputavailable=nil, throughputdisksizerange=nil, throughputsoldoutreason=nil, throughputsoldoutdetail=nil, bigdataavailable=nil, bigdatadisksizerange=nil, bigdatasoldoutreason=nil, bigdatasoldoutdetail=nil, highioavailable=nil, highiosoldoutreason=nil, highiodisksizerange=nil, highiosoldoutdetail=nil, bssdavailable=nil, bssddisksizerange=nil, bssdsoldoutreason=nil, bssdsoldoutdetail=nil, gpuinfo=nil)
          @NodeTypeName = nodetypename
          @Available = available
          @NodeTypeInfo = nodetypeinfo
          @SsdAvailable = ssdavailable
          @SsdDiskSizeRange = ssddisksizerange
          @SsdSoldOutReason = ssdsoldoutreason
          @SsdSoldOutDetail = ssdsoldoutdetail
          @SataAvailable = sataavailable
          @SataDiskSizeRange = satadisksizerange
          @SataSoldOutReason = satasoldoutreason
          @SataSoldOutDetail = satasoldoutdetail
          @LocalDiskInfo = localdiskinfo
          @DiskCountRange = diskcountrange
          @HSsdAvailable = hssdavailable
          @HSsdDiskSizeRange = hssddisksizerange
          @HSsdSoldOutReason = hssdsoldoutreason
          @HSsdSoldOutDetail = hssdsoldoutdetail
          @ThroughputAvailable = throughputavailable
          @ThroughputDiskSizeRange = throughputdisksizerange
          @ThroughputSoldOutReason = throughputsoldoutreason
          @ThroughputSoldOutDetail = throughputsoldoutdetail
          @BigDataAvailable = bigdataavailable
          @BigDataDiskSizeRange = bigdatadisksizerange
          @BigDataSoldOutReason = bigdatasoldoutreason
          @BigDataSoldOutDetail = bigdatasoldoutdetail
          @HighIOAvailable = highioavailable
          @HighIOSoldOutReason = highiosoldoutreason
          @HighIODiskSizeRange = highiodisksizerange
          @HighIOSoldOutDetail = highiosoldoutdetail
          @BssdAvailable = bssdavailable
          @BssdDiskSizeRange = bssddisksizerange
          @BssdSoldOutReason = bssdsoldoutreason
          @BssdSoldOutDetail = bssdsoldoutdetail
          @GpuInfo = gpuinfo
        end

        def deserialize(params)
          @NodeTypeName = params['NodeTypeName']
          @Available = params['Available']
          unless params['NodeTypeInfo'].nil?
            @NodeTypeInfo = NodeTypeInfo.new
            @NodeTypeInfo.deserialize(params['NodeTypeInfo'])
          end
          @SsdAvailable = params['SsdAvailable']
          unless params['SsdDiskSizeRange'].nil?
            @SsdDiskSizeRange = DiskSizeRange.new
            @SsdDiskSizeRange.deserialize(params['SsdDiskSizeRange'])
          end
          @SsdSoldOutReason = params['SsdSoldOutReason']
          unless params['SsdSoldOutDetail'].nil?
            @SsdSoldOutDetail = []
            params['SsdSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @SsdSoldOutDetail << familyresourcestat_tmp
            end
          end
          @SataAvailable = params['SataAvailable']
          unless params['SataDiskSizeRange'].nil?
            @SataDiskSizeRange = DiskSizeRange.new
            @SataDiskSizeRange.deserialize(params['SataDiskSizeRange'])
          end
          @SataSoldOutReason = params['SataSoldOutReason']
          unless params['SataSoldOutDetail'].nil?
            @SataSoldOutDetail = []
            params['SataSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @SataSoldOutDetail << familyresourcestat_tmp
            end
          end
          unless params['LocalDiskInfo'].nil?
            @LocalDiskInfo = LocalDiskInfo.new
            @LocalDiskInfo.deserialize(params['LocalDiskInfo'])
          end
          unless params['DiskCountRange'].nil?
            @DiskCountRange = DiskCountRange.new
            @DiskCountRange.deserialize(params['DiskCountRange'])
          end
          @HSsdAvailable = params['HSsdAvailable']
          unless params['HSsdDiskSizeRange'].nil?
            @HSsdDiskSizeRange = DiskSizeRange.new
            @HSsdDiskSizeRange.deserialize(params['HSsdDiskSizeRange'])
          end
          @HSsdSoldOutReason = params['HSsdSoldOutReason']
          unless params['HSsdSoldOutDetail'].nil?
            @HSsdSoldOutDetail = []
            params['HSsdSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @HSsdSoldOutDetail << familyresourcestat_tmp
            end
          end
          @ThroughputAvailable = params['ThroughputAvailable']
          unless params['ThroughputDiskSizeRange'].nil?
            @ThroughputDiskSizeRange = DiskSizeRange.new
            @ThroughputDiskSizeRange.deserialize(params['ThroughputDiskSizeRange'])
          end
          @ThroughputSoldOutReason = params['ThroughputSoldOutReason']
          unless params['ThroughputSoldOutDetail'].nil?
            @ThroughputSoldOutDetail = []
            params['ThroughputSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @ThroughputSoldOutDetail << familyresourcestat_tmp
            end
          end
          @BigDataAvailable = params['BigDataAvailable']
          unless params['BigDataDiskSizeRange'].nil?
            @BigDataDiskSizeRange = DiskSizeRange.new
            @BigDataDiskSizeRange.deserialize(params['BigDataDiskSizeRange'])
          end
          @BigDataSoldOutReason = params['BigDataSoldOutReason']
          unless params['BigDataSoldOutDetail'].nil?
            @BigDataSoldOutDetail = []
            params['BigDataSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @BigDataSoldOutDetail << familyresourcestat_tmp
            end
          end
          @HighIOAvailable = params['HighIOAvailable']
          @HighIOSoldOutReason = params['HighIOSoldOutReason']
          unless params['HighIODiskSizeRange'].nil?
            @HighIODiskSizeRange = DiskSizeRange.new
            @HighIODiskSizeRange.deserialize(params['HighIODiskSizeRange'])
          end
          unless params['HighIOSoldOutDetail'].nil?
            @HighIOSoldOutDetail = []
            params['HighIOSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @HighIOSoldOutDetail << familyresourcestat_tmp
            end
          end
          @BssdAvailable = params['BssdAvailable']
          unless params['BssdDiskSizeRange'].nil?
            @BssdDiskSizeRange = DiskSizeRange.new
            @BssdDiskSizeRange.deserialize(params['BssdDiskSizeRange'])
          end
          @BssdSoldOutReason = params['BssdSoldOutReason']
          unless params['BssdSoldOutDetail'].nil?
            @BssdSoldOutDetail = []
            params['BssdSoldOutDetail'].each do |i|
              familyresourcestat_tmp = FamilyResourceStat.new
              familyresourcestat_tmp.deserialize(i)
              @BssdSoldOutDetail << familyresourcestat_tmp
            end
          end
          unless params['GpuInfo'].nil?
            @GpuInfo = GpuInfo.new
            @GpuInfo.deserialize(params['GpuInfo'])
          end
        end
      end

      # 节点维度视图数据
      class NodeView < TencentCloud::Common::AbstractModel
        # @param NodeId: 节点ID
        # @type NodeId: String
        # @param NodeIp: 节点IP
        # @type NodeIp: String
        # @param Visible: 节点是否可见
        # @type Visible: Float
        # @param Break: 是否熔断
        # @type Break: Float
        # @param DiskSize: 节点总磁盘大小
        # @type DiskSize: Integer
        # @param DiskUsage: 磁盘使用率
        # @type DiskUsage: Float
        # @param MemSize: 节点内存大小，单位GB
        # @type MemSize: Integer
        # @param MemUsage: 内存使用率
        # @type MemUsage: Float
        # @param CpuNum: 节点cpu个数
        # @type CpuNum: Integer
        # @param CpuUsage: cpu使用率
        # @type CpuUsage: Float
        # @param Zone: 可用区
        # @type Zone: String
        # @param NodeRole: 节点角色
        # @type NodeRole: String
        # @param NodeHttpIp: 节点HTTP IP
        # @type NodeHttpIp: String
        # @param JvmMemUsage: JVM内存使用率
        # @type JvmMemUsage: Float
        # @param ShardNum: 节点分片数
        # @type ShardNum: Integer
        # @param DiskIds: 节点上磁盘ID列表
        # @type DiskIds: Array
        # @param Hidden: 是否为隐藏可用区
        # @type Hidden: Boolean
        # @param IsCoordinationNode: 是否充当协调节点的角色
        # @type IsCoordinationNode: Boolean
        # @param CVMStatus: CVM运行状态
        # @type CVMStatus: String
        # @param CVMDisasterRecoverGroupId: cvm绑定的置放群组的id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CVMDisasterRecoverGroupId: String
        # @param CVMDisasterRecoverGroupStatus: cvm绑定置放群组的状态。2: 已绑定；1: 绑定中；0: 未开启
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CVMDisasterRecoverGroupStatus: Integer

        attr_accessor :NodeId, :NodeIp, :Visible, :Break, :DiskSize, :DiskUsage, :MemSize, :MemUsage, :CpuNum, :CpuUsage, :Zone, :NodeRole, :NodeHttpIp, :JvmMemUsage, :ShardNum, :DiskIds, :Hidden, :IsCoordinationNode, :CVMStatus, :CVMDisasterRecoverGroupId, :CVMDisasterRecoverGroupStatus

        def initialize(nodeid=nil, nodeip=nil, visible=nil, _break=nil, disksize=nil, diskusage=nil, memsize=nil, memusage=nil, cpunum=nil, cpuusage=nil, zone=nil, noderole=nil, nodehttpip=nil, jvmmemusage=nil, shardnum=nil, diskids=nil, hidden=nil, iscoordinationnode=nil, cvmstatus=nil, cvmdisasterrecovergroupid=nil, cvmdisasterrecovergroupstatus=nil)
          @NodeId = nodeid
          @NodeIp = nodeip
          @Visible = visible
          @Break = _break
          @DiskSize = disksize
          @DiskUsage = diskusage
          @MemSize = memsize
          @MemUsage = memusage
          @CpuNum = cpunum
          @CpuUsage = cpuusage
          @Zone = zone
          @NodeRole = noderole
          @NodeHttpIp = nodehttpip
          @JvmMemUsage = jvmmemusage
          @ShardNum = shardnum
          @DiskIds = diskids
          @Hidden = hidden
          @IsCoordinationNode = iscoordinationnode
          @CVMStatus = cvmstatus
          @CVMDisasterRecoverGroupId = cvmdisasterrecovergroupid
          @CVMDisasterRecoverGroupStatus = cvmdisasterrecovergroupstatus
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @NodeIp = params['NodeIp']
          @Visible = params['Visible']
          @Break = params['Break']
          @DiskSize = params['DiskSize']
          @DiskUsage = params['DiskUsage']
          @MemSize = params['MemSize']
          @MemUsage = params['MemUsage']
          @CpuNum = params['CpuNum']
          @CpuUsage = params['CpuUsage']
          @Zone = params['Zone']
          @NodeRole = params['NodeRole']
          @NodeHttpIp = params['NodeHttpIp']
          @JvmMemUsage = params['JvmMemUsage']
          @ShardNum = params['ShardNum']
          @DiskIds = params['DiskIds']
          @Hidden = params['Hidden']
          @IsCoordinationNode = params['IsCoordinationNode']
          @CVMStatus = params['CVMStatus']
          @CVMDisasterRecoverGroupId = params['CVMDisasterRecoverGroupId']
          @CVMDisasterRecoverGroupStatus = params['CVMDisasterRecoverGroupStatus']
        end
      end

      # ES集群操作详细信息
      class Operation < TencentCloud::Common::AbstractModel
        # @param Id: <p>操作唯一id</p>
        # @type Id: Integer
        # @param StartTime: <p>操作开始时间</p>
        # @type StartTime: String
        # @param Type: <p>操作类型</p>
        # @type Type: String
        # @param Detail: <p>操作详情</p>
        # @type Detail: :class:`Tencentcloud::Es.v20180416.models.OperationDetail`
        # @param Result: <p>操作结果</p>
        # @type Result: String
        # @param Tasks: <p>流程任务信息</p>
        # @type Tasks: Array
        # @param Progress: <p>操作进度</p>
        # @type Progress: Float
        # @param RollbackTag: <p>回滚标记， 0未回滚 ，1回滚中，2已回滚</p>
        # @type RollbackTag: Integer
        # @param SubAccountUin: <p>操作者Uin</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubAccountUin: String
        # @param AutoScaleTag: <p>自动扩容标识：0-非自动，1-自动</p>
        # @type AutoScaleTag: Integer
        # @param SuspendedReason: <p>流程异常原因</p>
        # @type SuspendedReason: String
        # @param GrayUpgrade: <p>灰度升级详情</p>
        # @type GrayUpgrade: :class:`Tencentcloud::Es.v20180416.models.GrayUpgradeOperation`

        attr_accessor :Id, :StartTime, :Type, :Detail, :Result, :Tasks, :Progress, :RollbackTag, :SubAccountUin, :AutoScaleTag, :SuspendedReason, :GrayUpgrade

        def initialize(id=nil, starttime=nil, type=nil, detail=nil, result=nil, tasks=nil, progress=nil, rollbacktag=nil, subaccountuin=nil, autoscaletag=nil, suspendedreason=nil, grayupgrade=nil)
          @Id = id
          @StartTime = starttime
          @Type = type
          @Detail = detail
          @Result = result
          @Tasks = tasks
          @Progress = progress
          @RollbackTag = rollbacktag
          @SubAccountUin = subaccountuin
          @AutoScaleTag = autoscaletag
          @SuspendedReason = suspendedreason
          @GrayUpgrade = grayupgrade
        end

        def deserialize(params)
          @Id = params['Id']
          @StartTime = params['StartTime']
          @Type = params['Type']
          unless params['Detail'].nil?
            @Detail = OperationDetail.new
            @Detail.deserialize(params['Detail'])
          end
          @Result = params['Result']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              taskdetail_tmp = TaskDetail.new
              taskdetail_tmp.deserialize(i)
              @Tasks << taskdetail_tmp
            end
          end
          @Progress = params['Progress']
          @RollbackTag = params['RollbackTag']
          @SubAccountUin = params['SubAccountUin']
          @AutoScaleTag = params['AutoScaleTag']
          @SuspendedReason = params['SuspendedReason']
          unless params['GrayUpgrade'].nil?
            @GrayUpgrade = GrayUpgradeOperation.new
            @GrayUpgrade.deserialize(params['GrayUpgrade'])
          end
        end
      end

      # 操作详情
      class OperationDetail < TencentCloud::Common::AbstractModel
        # @param OldInfo: 实例原始配置信息
        # @type OldInfo: Array
        # @param NewInfo: 实例更新后配置信息
        # @type NewInfo: Array

        attr_accessor :OldInfo, :NewInfo

        def initialize(oldinfo=nil, newinfo=nil)
          @OldInfo = oldinfo
          @NewInfo = newinfo
        end

        def deserialize(params)
          unless params['OldInfo'].nil?
            @OldInfo = []
            params['OldInfo'].each do |i|
              keyvalue_tmp = KeyValue.new
              keyvalue_tmp.deserialize(i)
              @OldInfo << keyvalue_tmp
            end
          end
          unless params['NewInfo'].nil?
            @NewInfo = []
            params['NewInfo'].each do |i|
              keyvalue_tmp = KeyValue.new
              keyvalue_tmp.deserialize(i)
              @NewInfo << keyvalue_tmp
            end
          end
        end
      end

      # 集群可运维时间
      class OperationDuration < TencentCloud::Common::AbstractModel
        # @param Periods: 维护周期，表示周一到周日，可取值[0, 6]
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Periods: Array
        # @param TimeStart: 维护开始时间
        # @type TimeStart: String
        # @param TimeEnd: 维护结束时间
        # @type TimeEnd: String
        # @param TimeZone: 时区，以UTC形式表示
        # @type TimeZone: String

        attr_accessor :Periods, :TimeStart, :TimeEnd, :TimeZone

        def initialize(periods=nil, timestart=nil, timeend=nil, timezone=nil)
          @Periods = periods
          @TimeStart = timestart
          @TimeEnd = timeend
          @TimeZone = timezone
        end

        def deserialize(params)
          @Periods = params['Periods']
          @TimeStart = params['TimeStart']
          @TimeEnd = params['TimeEnd']
          @TimeZone = params['TimeZone']
        end
      end

      # 集群可运维时间
      class OperationDurationUpdated < TencentCloud::Common::AbstractModel
        # @param Periods: 维护周期，表示周一到周日，可取值[0, 6]
        # @type Periods: Array
        # @param TimeStart: 维护开始时间
        # @type TimeStart: String
        # @param TimeEnd: 维护结束时间
        # @type TimeEnd: String
        # @param TimeZone: 时区，以UTC形式表示
        # @type TimeZone: String
        # @param MoreInstances: ES集群ID数组
        # @type MoreInstances: Array

        attr_accessor :Periods, :TimeStart, :TimeEnd, :TimeZone, :MoreInstances

        def initialize(periods=nil, timestart=nil, timeend=nil, timezone=nil, moreinstances=nil)
          @Periods = periods
          @TimeStart = timestart
          @TimeEnd = timeend
          @TimeZone = timezone
          @MoreInstances = moreinstances
        end

        def deserialize(params)
          @Periods = params['Periods']
          @TimeStart = params['TimeStart']
          @TimeEnd = params['TimeEnd']
          @TimeZone = params['TimeZone']
          @MoreInstances = params['MoreInstances']
        end
      end

      # 可选web组件信息
      class OptionalWebServiceInfo < TencentCloud::Common::AbstractModel
        # @param Type: 类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Status: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param PublicUrl: 公网url
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicUrl: String
        # @param PrivateUrl: 内网url
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrivateUrl: String
        # @param PublicAccess: 公网访问权限
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicAccess: String
        # @param PrivateAccess: 内网访问权限
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrivateAccess: String
        # @param Version: 版本号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param PrivateVip: web服务内网vip
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrivateVip: String
        # @param CustomPrivateUrl: 自定义cerebro内网url
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomPrivateUrl: String

        attr_accessor :Type, :Status, :PublicUrl, :PrivateUrl, :PublicAccess, :PrivateAccess, :Version, :PrivateVip, :CustomPrivateUrl

        def initialize(type=nil, status=nil, publicurl=nil, privateurl=nil, publicaccess=nil, privateaccess=nil, version=nil, privatevip=nil, customprivateurl=nil)
          @Type = type
          @Status = status
          @PublicUrl = publicurl
          @PrivateUrl = privateurl
          @PublicAccess = publicaccess
          @PrivateAccess = privateaccess
          @Version = version
          @PrivateVip = privatevip
          @CustomPrivateUrl = customprivateurl
        end

        def deserialize(params)
          @Type = params['Type']
          @Status = params['Status']
          @PublicUrl = params['PublicUrl']
          @PrivateUrl = params['PrivateUrl']
          @PublicAccess = params['PublicAccess']
          @PrivateAccess = params['PrivateAccess']
          @Version = params['Version']
          @PrivateVip = params['PrivateVip']
          @CustomPrivateUrl = params['CustomPrivateUrl']
        end
      end

      # updateInstance使用的额外的EsConfig和JvmHeapConfig
      class OtherConfig < TencentCloud::Common::AbstractModel
        # @param EsConfig: es的yml额外配置
        # @type EsConfig: String
        # @param JvmHeapConfig: es的jvm heap config
        # @type JvmHeapConfig: String

        attr_accessor :EsConfig, :JvmHeapConfig

        def initialize(esconfig=nil, jvmheapconfig=nil)
          @EsConfig = esconfig
          @JvmHeapConfig = jvmheapconfig
        end

        def deserialize(params)
          @EsConfig = params['EsConfig']
          @JvmHeapConfig = params['JvmHeapConfig']
        end
      end

      # 节点出站访问信息
      class OutboundPublicAcl < TencentCloud::Common::AbstractModel
        # @param NodeType: 允许节点出站访问的节点类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeType: String
        # @param WhiteHostList: 允许节点出站访问的白名单
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WhiteHostList: Array

        attr_accessor :NodeType, :WhiteHostList

        def initialize(nodetype=nil, whitehostlist=nil)
          @NodeType = nodetype
          @WhiteHostList = whitehostlist
        end

        def deserialize(params)
          @NodeType = params['NodeType']
          @WhiteHostList = params['WhiteHostList']
        end
      end

      # Pod标签
      class PodLabel < TencentCloud::Common::AbstractModel
        # @param LabelKey: 标签键，支持大小写字母、数字、以及-_./，最多支持63个字符
        # @type LabelKey: String
        # @param LabelValue: 标签值，支持大小写字母、数字、以及-_./，最多支持63个字符
        # @type LabelValue: String

        attr_accessor :LabelKey, :LabelValue

        def initialize(labelkey=nil, labelvalue=nil)
          @LabelKey = labelkey
          @LabelValue = labelvalue
        end

        def deserialize(params)
          @LabelKey = params['LabelKey']
          @LabelValue = params['LabelValue']
        end
      end

      # 任务进度详情
      class ProcessDetail < TencentCloud::Common::AbstractModel
        # @param Completed: <p>已完成数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Completed: Integer
        # @param Remain: <p>剩余数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remain: Integer
        # @param Total: <p>总数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param TaskType: <p>任务类型：<br>60：重启型任务<br>70：分片迁移型任务<br>80：节点变配任务</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskType: Integer
        # @param EstimatedTimeRemaining: <p>预估剩余时间</p><p>单位：秒</p>
        # @type EstimatedTimeRemaining: Integer

        attr_accessor :Completed, :Remain, :Total, :TaskType, :EstimatedTimeRemaining

        def initialize(completed=nil, remain=nil, total=nil, tasktype=nil, estimatedtimeremaining=nil)
          @Completed = completed
          @Remain = remain
          @Total = total
          @TaskType = tasktype
          @EstimatedTimeRemaining = estimatedtimeremaining
        end

        def deserialize(params)
          @Completed = params['Completed']
          @Remain = params['Remain']
          @Total = params['Total']
          @TaskType = params['TaskType']
          @EstimatedTimeRemaining = params['EstimatedTimeRemaining']
        end
      end

      # QueryIpTraceLog请求参数结构体
      class QueryIpTraceLogRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>ES集群ID</p>
        # @type InstanceId: String
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: String
        # @param Offset: <p>起始偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>数据条数</p>
        # @type Limit: Integer
        # @param RemoteIp: <p>访问IP</p>
        # @type RemoteIp: Array
        # @param TraceType: <p>Request/Response 请求/返回, 非必填</p>
        # @type TraceType: Array
        # @param NetType: <p>Public/Private 公网访问/内网访问, 非必填</p>
        # @type NetType: Array
        # @param ReqTypeOrRspStatus: <p>POST/GET/PUT/DELETE/HEAD/OPTIONS/PATCH/CONNECT/TRACE/CONNECT等, 非必填</p>
        # @type ReqTypeOrRspStatus: Array
        # @param SearchKey: <p>关键字模糊查询，支持Lucene Query String</p>
        # @type SearchKey: String
        # @param Uri: <p>Uri搜索</p>
        # @type Uri: String
        # @param NodeIp: <p>集群节点IP</p>
        # @type NodeIp: Array

        attr_accessor :InstanceId, :StartTime, :EndTime, :Offset, :Limit, :RemoteIp, :TraceType, :NetType, :ReqTypeOrRspStatus, :SearchKey, :Uri, :NodeIp

        def initialize(instanceid=nil, starttime=nil, endtime=nil, offset=nil, limit=nil, remoteip=nil, tracetype=nil, nettype=nil, reqtypeorrspstatus=nil, searchkey=nil, uri=nil, nodeip=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
          @RemoteIp = remoteip
          @TraceType = tracetype
          @NetType = nettype
          @ReqTypeOrRspStatus = reqtypeorrspstatus
          @SearchKey = searchkey
          @Uri = uri
          @NodeIp = nodeip
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @RemoteIp = params['RemoteIp']
          @TraceType = params['TraceType']
          @NetType = params['NetType']
          @ReqTypeOrRspStatus = params['ReqTypeOrRspStatus']
          @SearchKey = params['SearchKey']
          @Uri = params['Uri']
          @NodeIp = params['NodeIp']
        end
      end

      # QueryIpTraceLog返回参数结构体
      class QueryIpTraceLogResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param IpTraceLogList: <p>IP溯源日志列表</p>
        # @type IpTraceLogList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :IpTraceLogList, :RequestId

        def initialize(total=nil, iptraceloglist=nil, requestid=nil)
          @Total = total
          @IpTraceLogList = iptraceloglist
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['IpTraceLogList'].nil?
            @IpTraceLogList = []
            params['IpTraceLogList'].each do |i|
              iptracelogentry_tmp = IpTraceLogEntry.new
              iptracelogentry_tmp.deserialize(i)
              @IpTraceLogList << iptracelogentry_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # QueryZoneResourceForLogstash请求参数结构体
      class QueryZoneResourceForLogstashRequest < TencentCloud::Common::AbstractModel
        # @param Zones: 要检查的可用区
        # @type Zones: Array
        # @param ChargeType: 计费类型<li>PREPAID：预付费，即包年包月</li><li>POSTPAID_BY_HOUR：按小时后付费</li>
        # @type ChargeType: String

        attr_accessor :Zones, :ChargeType

        def initialize(zones=nil, chargetype=nil)
          @Zones = zones
          @ChargeType = chargetype
        end

        def deserialize(params)
          @Zones = params['Zones']
          @ChargeType = params['ChargeType']
        end
      end

      # QueryZoneResourceForLogstash返回参数结构体
      class QueryZoneResourceForLogstashResponse < TencentCloud::Common::AbstractModel
        # @param ZoneResources: 可用区资源描述列表
        # @type ZoneResources: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ZoneResources, :RequestId

        def initialize(zoneresources=nil, requestid=nil)
          @ZoneResources = zoneresources
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ZoneResources'].nil?
            @ZoneResources = []
            params['ZoneResources'].each do |i|
              logstashzoneresource_tmp = LogstashZoneResource.new
              logstashzoneresource_tmp.deserialize(i)
              @ZoneResources << logstashzoneresource_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # QueryZoneResource请求参数结构体
      class QueryZoneResourceRequest < TencentCloud::Common::AbstractModel
        # @param Zones: 要检查的可用区
        # @type Zones: Array
        # @param OptType: 操作类型（create数据节点创建，masterCreate专用主节点创建，scaleUp数据节点纵向扩容，masterAdd添加专用主节点，masterScaleUp专用主节点纵向扩容）
        # @type OptType: String
        # @param InstanceId: 实例ID(变配检查需要传递)
        # @type InstanceId: String
        # @param DeployMode: 集群部署方式
        # <li>0, 单可用区部署</li>
        # <li>1, 多可用区部署</li>
        # @type DeployMode: Integer
        # @param ChargeType: 计费类型<li>PREPAID：预付费，即包年包月</li><li>POSTPAID_BY_HOUR：按小时后付费</li>
        # @type ChargeType: String
        # @param EsVersion: ES版本号如5.6.4，6.4.3，6.8.2，7.5.1
        # @type EsVersion: String
        # @param CdcId: cdcId，使用cdc子网时传递
        # @type CdcId: String

        attr_accessor :Zones, :OptType, :InstanceId, :DeployMode, :ChargeType, :EsVersion, :CdcId

        def initialize(zones=nil, opttype=nil, instanceid=nil, deploymode=nil, chargetype=nil, esversion=nil, cdcid=nil)
          @Zones = zones
          @OptType = opttype
          @InstanceId = instanceid
          @DeployMode = deploymode
          @ChargeType = chargetype
          @EsVersion = esversion
          @CdcId = cdcid
        end

        def deserialize(params)
          @Zones = params['Zones']
          @OptType = params['OptType']
          @InstanceId = params['InstanceId']
          @DeployMode = params['DeployMode']
          @ChargeType = params['ChargeType']
          @EsVersion = params['EsVersion']
          @CdcId = params['CdcId']
        end
      end

      # QueryZoneResource返回参数结构体
      class QueryZoneResourceResponse < TencentCloud::Common::AbstractModel
        # @param ZoneResources: 可用区资源描述列表
        # @type ZoneResources: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ZoneResources, :RequestId

        def initialize(zoneresources=nil, requestid=nil)
          @ZoneResources = zoneresources
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ZoneResources'].nil?
            @ZoneResources = []
            params['ZoneResources'].each do |i|
              zoneresource_tmp = ZoneResource.new
              zoneresource_tmp.deserialize(i)
              @ZoneResources << zoneresource_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 支持的地域名
      class RegionsData < TencentCloud::Common::AbstractModel
        # @param Region: 地域英文名
        # @type Region: String
        # @param RegionName: 地域中文名
        # @type RegionName: String

        attr_accessor :Region, :RegionName

        def initialize(region=nil, regionname=nil)
          @Region = region
          @RegionName = regionname
        end

        def deserialize(params)
          @Region = params['Region']
          @RegionName = params['RegionName']
        end
      end

      # RequestInstancesByGet请求参数结构体
      class RequestInstancesByGetRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群id</p>
        # @type InstanceId: String
        # @param Uri: <p>请求路径</p>
        # @type Uri: String
        # @param Caller: <p>调用方</p>
        # @type Caller: String

        attr_accessor :InstanceId, :Uri, :Caller

        def initialize(instanceid=nil, uri=nil, caller=nil)
          @InstanceId = instanceid
          @Uri = uri
          @Caller = caller
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Uri = params['Uri']
          @Caller = params['Caller']
        end
      end

      # RequestInstancesByGet返回参数结构体
      class RequestInstancesByGetResponse < TencentCloud::Common::AbstractModel
        # @param Detail: <p>集群返回信息</p>
        # @type Detail: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Detail, :RequestId

        def initialize(detail=nil, requestid=nil)
          @Detail = detail
          @RequestId = requestid
        end

        def deserialize(params)
          @Detail = params['Detail']
          @RequestId = params['RequestId']
        end
      end

      # RequestInstances请求参数结构体
      class RequestInstancesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # RequestInstances返回参数结构体
      class RequestInstancesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # RestartInstance请求参数结构体
      class RestartInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param ForceRestart: <p>是否强制重启<li>true：强制重启</li><li>false：不强制重启</li>默认false</p>
        # @type ForceRestart: Boolean
        # @param RestartMode: <p>重启模式：0 滚动重启； 1 全量重启</p>
        # @type RestartMode: Integer
        # @param UpgradeKernel: <p>重启时选择是否升级内核patch版本</p>
        # @type UpgradeKernel: Boolean
        # @param EnableGrayUpgrade: <p>是否启用灰度升级功能</p>
        # @type EnableGrayUpgrade: Boolean
        # @param AcceptUnhealthyRisk: <p>是否接受灰度流程导致集群不健康风险，如yellow状态</p>
        # @type AcceptUnhealthyRisk: Boolean

        attr_accessor :InstanceId, :ForceRestart, :RestartMode, :UpgradeKernel, :EnableGrayUpgrade, :AcceptUnhealthyRisk

        def initialize(instanceid=nil, forcerestart=nil, restartmode=nil, upgradekernel=nil, enablegrayupgrade=nil, acceptunhealthyrisk=nil)
          @InstanceId = instanceid
          @ForceRestart = forcerestart
          @RestartMode = restartmode
          @UpgradeKernel = upgradekernel
          @EnableGrayUpgrade = enablegrayupgrade
          @AcceptUnhealthyRisk = acceptunhealthyrisk
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ForceRestart = params['ForceRestart']
          @RestartMode = params['RestartMode']
          @UpgradeKernel = params['UpgradeKernel']
          @EnableGrayUpgrade = params['EnableGrayUpgrade']
          @AcceptUnhealthyRisk = params['AcceptUnhealthyRisk']
        end
      end

      # RestartInstance返回参数结构体
      class RestartInstanceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # RestartKibana请求参数结构体
      class RestartKibanaRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES实例ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # RestartKibana返回参数结构体
      class RestartKibanaResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # RestartLogstashInstance请求参数结构体
      class RestartLogstashInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Type: 重启类型，0全量重启，1滚动重启
        # @type Type: Integer

        attr_accessor :InstanceId, :Type

        def initialize(instanceid=nil, type=nil)
          @InstanceId = instanceid
          @Type = type
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Type = params['Type']
        end
      end

      # RestartLogstashInstance返回参数结构体
      class RestartLogstashInstanceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # RestartNodes请求参数结构体
      class RestartNodesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例ID
        # @type InstanceId: String
        # @param NodeNames: 节点名称列表
        # @type NodeNames: Array
        # @param ForceRestart: 是否强制重启
        # @type ForceRestart: Boolean
        # @param RestartMode: 可选重启模式"in-place","blue-green"，分别表示重启，蓝绿重启；默认值为"in-place"
        # @type RestartMode: String
        # @param IsOffline: 节点状态，在蓝绿模式中使用；离线节点蓝绿有风险
        # @type IsOffline: Boolean
        # @param CvmDelayOnlineTime: cvm延迟上架时间
        # @type CvmDelayOnlineTime: Integer
        # @param ShardAllocationConcurrents: 分片迁移并发数
        # @type ShardAllocationConcurrents: Integer
        # @param ShardAllocationBytes: 分片迁移并发速度
        # @type ShardAllocationBytes: Integer
        # @param EnableScheduleRecoverGroup: 是否开启置放群组异步任务
        # @type EnableScheduleRecoverGroup: Boolean
        # @param EnableScheduleOperationDuration: 置放群组异步任务时间段
        # @type EnableScheduleOperationDuration: :class:`Tencentcloud::Es.v20180416.models.EnableScheduleOperationDuration`
        # @param EventTypeIds: 事件id列表
        # @type EventTypeIds: Array

        attr_accessor :InstanceId, :NodeNames, :ForceRestart, :RestartMode, :IsOffline, :CvmDelayOnlineTime, :ShardAllocationConcurrents, :ShardAllocationBytes, :EnableScheduleRecoverGroup, :EnableScheduleOperationDuration, :EventTypeIds

        def initialize(instanceid=nil, nodenames=nil, forcerestart=nil, restartmode=nil, isoffline=nil, cvmdelayonlinetime=nil, shardallocationconcurrents=nil, shardallocationbytes=nil, enableschedulerecovergroup=nil, enablescheduleoperationduration=nil, eventtypeids=nil)
          @InstanceId = instanceid
          @NodeNames = nodenames
          @ForceRestart = forcerestart
          @RestartMode = restartmode
          @IsOffline = isoffline
          @CvmDelayOnlineTime = cvmdelayonlinetime
          @ShardAllocationConcurrents = shardallocationconcurrents
          @ShardAllocationBytes = shardallocationbytes
          @EnableScheduleRecoverGroup = enableschedulerecovergroup
          @EnableScheduleOperationDuration = enablescheduleoperationduration
          @EventTypeIds = eventtypeids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @NodeNames = params['NodeNames']
          @ForceRestart = params['ForceRestart']
          @RestartMode = params['RestartMode']
          @IsOffline = params['IsOffline']
          @CvmDelayOnlineTime = params['CvmDelayOnlineTime']
          @ShardAllocationConcurrents = params['ShardAllocationConcurrents']
          @ShardAllocationBytes = params['ShardAllocationBytes']
          @EnableScheduleRecoverGroup = params['EnableScheduleRecoverGroup']
          unless params['EnableScheduleOperationDuration'].nil?
            @EnableScheduleOperationDuration = EnableScheduleOperationDuration.new
            @EnableScheduleOperationDuration.deserialize(params['EnableScheduleOperationDuration'])
          end
          @EventTypeIds = params['EventTypeIds']
        end
      end

      # RestartNodes返回参数结构体
      class RestartNodesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # RestoreClusterSnapshot请求参数结构体
      class RestoreClusterSnapshotRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群实例Id，格式：es-xxxx</p>
        # @type InstanceId: String
        # @param RepositoryName: <p>仓库名称</p>
        # @type RepositoryName: String
        # @param SnapshotName: <p>集群快照名称</p>
        # @type SnapshotName: String
        # @param TargetInstanceId: <p>目标集群实例Id，格式：es-xxxx，如果是恢复到本地，则和InstanceId一致</p>
        # @type TargetInstanceId: String
        # @param Password: <p>elastic用户名对应的密码信息</p>
        # @type Password: String
        # @param IndexSettings: <p>要在所有恢复的索引中添加或更改的设置的逗号分隔列表。使用此参数可以在恢复快照时覆盖索引设置。</p>
        # @type IndexSettings: String
        # @param IncludeGlobalState: <p>不应从快照还原的以逗号分隔的索引设置列表。</p>
        # @type IncludeGlobalState: Array
        # @param Indices: <p>需要恢复的索引名称，非必填，为空则表示恢复所有</p><p>支持传多个索引名称</p>
        # @type Indices: String
        # @param Partial: <p>如果为 false，则如果快照中包含的一个或多个索引没有所有主分片可用，则整个恢复操作将失败。默认为 false,</p><p>如果为 true，则允许恢复具有不可用分片的索引的部分快照。只有成功包含在快照中的分片才会被恢复。所有丢失的碎片将被重新创建为空</p>
        # @type Partial: String
        # @param MaxRestorePerSec: <p>快照恢复速率（单位mb）</p>
        # @type MaxRestorePerSec: String

        attr_accessor :InstanceId, :RepositoryName, :SnapshotName, :TargetInstanceId, :Password, :IndexSettings, :IncludeGlobalState, :Indices, :Partial, :MaxRestorePerSec

        def initialize(instanceid=nil, repositoryname=nil, snapshotname=nil, targetinstanceid=nil, password=nil, indexsettings=nil, includeglobalstate=nil, indices=nil, partial=nil, maxrestorepersec=nil)
          @InstanceId = instanceid
          @RepositoryName = repositoryname
          @SnapshotName = snapshotname
          @TargetInstanceId = targetinstanceid
          @Password = password
          @IndexSettings = indexsettings
          @IncludeGlobalState = includeglobalstate
          @Indices = indices
          @Partial = partial
          @MaxRestorePerSec = maxrestorepersec
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @RepositoryName = params['RepositoryName']
          @SnapshotName = params['SnapshotName']
          @TargetInstanceId = params['TargetInstanceId']
          @Password = params['Password']
          @IndexSettings = params['IndexSettings']
          @IncludeGlobalState = params['IncludeGlobalState']
          @Indices = params['Indices']
          @Partial = params['Partial']
          @MaxRestorePerSec = params['MaxRestorePerSec']
        end
      end

      # RestoreClusterSnapshot返回参数结构体
      class RestoreClusterSnapshotResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群实例id</p>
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

      # SaveAndDeployLogstashPipeline请求参数结构体
      class SaveAndDeployLogstashPipelineRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Pipeline: 实例管道信息
        # @type Pipeline: :class:`Tencentcloud::Es.v20180416.models.LogstashPipeline`
        # @param OpType: 操作类型<li>1：只保存</li><li>2：保存并部署</li>
        # @type OpType: Integer

        attr_accessor :InstanceId, :Pipeline, :OpType

        def initialize(instanceid=nil, pipeline=nil, optype=nil)
          @InstanceId = instanceid
          @Pipeline = pipeline
          @OpType = optype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Pipeline'].nil?
            @Pipeline = LogstashPipeline.new
            @Pipeline.deserialize(params['Pipeline'])
          end
          @OpType = params['OpType']
        end
      end

      # SaveAndDeployLogstashPipeline返回参数结构体
      class SaveAndDeployLogstashPipelineResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # SearchServerlessSpaceData请求参数结构体
      class SearchServerlessSpaceDataRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>space空间id</p>
        # @type SpaceId: String
        # @param Uri: <p>请求url</p>
        # @type Uri: String
        # @param Method: <p>method</p><p>枚举值：</p><ul><li>GET： get请求</li><li>POST： post请求</li><li>PUT： put请求</li></ul>
        # @type Method: String
        # @param Body: <p>请求体</p>
        # @type Body: String

        attr_accessor :SpaceId, :Uri, :Method, :Body

        def initialize(spaceid=nil, uri=nil, method=nil, body=nil)
          @SpaceId = spaceid
          @Uri = uri
          @Method = method
          @Body = body
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @Uri = params['Uri']
          @Method = params['Method']
          @Body = params['Body']
        end
      end

      # SearchServerlessSpaceData返回参数结构体
      class SearchServerlessSpaceDataResponse < TencentCloud::Common::AbstractModel
        # @param HttpStatus: <p>请求状态</p>
        # @type HttpStatus: Integer
        # @param Result: <p>返回结果</p>
        # @type Result: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :HttpStatus, :Result, :RequestId

        def initialize(httpstatus=nil, result=nil, requestid=nil)
          @HttpStatus = httpstatus
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @HttpStatus = params['HttpStatus']
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # 创建serverless索引时创建数据接入
      class ServerlessDi < TencentCloud::Common::AbstractModel
        # @param DiSourceType: 数据链路采集源类型，如cvm_collector、tke_collector
        # @type DiSourceType: String
        # @param DiSourceCvm: cvm数据源
        # @type DiSourceCvm: :class:`Tencentcloud::Es.v20180416.models.DiSourceCvm`
        # @param DiSourceTke: tke数据源
        # @type DiSourceTke: :class:`Tencentcloud::Es.v20180416.models.DiSourceTke`

        attr_accessor :DiSourceType, :DiSourceCvm, :DiSourceTke

        def initialize(disourcetype=nil, disourcecvm=nil, disourcetke=nil)
          @DiSourceType = disourcetype
          @DiSourceCvm = disourcecvm
          @DiSourceTke = disourcetke
        end

        def deserialize(params)
          @DiSourceType = params['DiSourceType']
          unless params['DiSourceCvm'].nil?
            @DiSourceCvm = DiSourceCvm.new
            @DiSourceCvm.deserialize(params['DiSourceCvm'])
          end
          unless params['DiSourceTke'].nil?
            @DiSourceTke = DiSourceTke.new
            @DiSourceTke.deserialize(params['DiSourceTke'])
          end
        end
      end

      # 索引元数据字段
      class ServerlessIndexMetaField < TencentCloud::Common::AbstractModel
        # @param AppId: 索引所属集群APP ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param IndexName: 索引名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexName: String
        # @param IndexMetaJson: 索引元数据JSON
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexMetaJson: String
        # @param IndexDocs: 索引文档数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexDocs: Integer
        # @param IndexStorage: 索引存储大小，单位Byte
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexStorage: Integer
        # @param IndexCreateTime: 索引创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexCreateTime: String
        # @param InstanceId: 索引实例ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param IndexOptionsField: 索引自治字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexOptionsField: :class:`Tencentcloud::Es.v20180416.models.ServerlessIndexOptionsField`
        # @param IndexSettingsField: 索引配置字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexSettingsField: :class:`Tencentcloud::Es.v20180416.models.ServerlessIndexSettingsField`
        # @param IndexNetworkField: 索引所属连接相关信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexNetworkField: :class:`Tencentcloud::Es.v20180416.models.ServerlessIndexNetworkField`
        # @param KibanaUrl: Kibana公网域名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaUrl: String
        # @param KibanaPrivateUrl: Kibana内网域名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaPrivateUrl: String
        # @param IndexAccessUrl: 索引内网访问地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexAccessUrl: String
        # @param Status: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param SpaceId: 索引空间ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpaceId: String
        # @param SpaceName: 索引空间名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpaceName: String
        # @param StorageType: 存储类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: Integer
        # @param TagList: 标签信息
        # @type TagList: Array
        # @param IndexTraffic: 索引流量，单位byte
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexTraffic: Float

        attr_accessor :AppId, :IndexName, :IndexMetaJson, :IndexDocs, :IndexStorage, :IndexCreateTime, :InstanceId, :IndexOptionsField, :IndexSettingsField, :IndexNetworkField, :KibanaUrl, :KibanaPrivateUrl, :IndexAccessUrl, :Status, :SpaceId, :SpaceName, :StorageType, :TagList, :IndexTraffic

        def initialize(appid=nil, indexname=nil, indexmetajson=nil, indexdocs=nil, indexstorage=nil, indexcreatetime=nil, instanceid=nil, indexoptionsfield=nil, indexsettingsfield=nil, indexnetworkfield=nil, kibanaurl=nil, kibanaprivateurl=nil, indexaccessurl=nil, status=nil, spaceid=nil, spacename=nil, storagetype=nil, taglist=nil, indextraffic=nil)
          @AppId = appid
          @IndexName = indexname
          @IndexMetaJson = indexmetajson
          @IndexDocs = indexdocs
          @IndexStorage = indexstorage
          @IndexCreateTime = indexcreatetime
          @InstanceId = instanceid
          @IndexOptionsField = indexoptionsfield
          @IndexSettingsField = indexsettingsfield
          @IndexNetworkField = indexnetworkfield
          @KibanaUrl = kibanaurl
          @KibanaPrivateUrl = kibanaprivateurl
          @IndexAccessUrl = indexaccessurl
          @Status = status
          @SpaceId = spaceid
          @SpaceName = spacename
          @StorageType = storagetype
          @TagList = taglist
          @IndexTraffic = indextraffic
        end

        def deserialize(params)
          @AppId = params['AppId']
          @IndexName = params['IndexName']
          @IndexMetaJson = params['IndexMetaJson']
          @IndexDocs = params['IndexDocs']
          @IndexStorage = params['IndexStorage']
          @IndexCreateTime = params['IndexCreateTime']
          @InstanceId = params['InstanceId']
          unless params['IndexOptionsField'].nil?
            @IndexOptionsField = ServerlessIndexOptionsField.new
            @IndexOptionsField.deserialize(params['IndexOptionsField'])
          end
          unless params['IndexSettingsField'].nil?
            @IndexSettingsField = ServerlessIndexSettingsField.new
            @IndexSettingsField.deserialize(params['IndexSettingsField'])
          end
          unless params['IndexNetworkField'].nil?
            @IndexNetworkField = ServerlessIndexNetworkField.new
            @IndexNetworkField.deserialize(params['IndexNetworkField'])
          end
          @KibanaUrl = params['KibanaUrl']
          @KibanaPrivateUrl = params['KibanaPrivateUrl']
          @IndexAccessUrl = params['IndexAccessUrl']
          @Status = params['Status']
          @SpaceId = params['SpaceId']
          @SpaceName = params['SpaceName']
          @StorageType = params['StorageType']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
          @IndexTraffic = params['IndexTraffic']
        end
      end

      # Serverless实例，网络、索引、kibana等连接信息
      class ServerlessIndexNetworkField < TencentCloud::Common::AbstractModel
        # @param Region: 地域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param Zone: 区域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String
        # @param VpcUid: vpc唯一ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcUid: String
        # @param SubnetUid: 子网唯一ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetUid: String
        # @param Username: 用户名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Username: String
        # @param Password: 密码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Password: String

        attr_accessor :Region, :Zone, :VpcUid, :SubnetUid, :Username, :Password

        def initialize(region=nil, zone=nil, vpcuid=nil, subnetuid=nil, username=nil, password=nil)
          @Region = region
          @Zone = zone
          @VpcUid = vpcuid
          @SubnetUid = subnetuid
          @Username = username
          @Password = password
        end

        def deserialize(params)
          @Region = params['Region']
          @Zone = params['Zone']
          @VpcUid = params['VpcUid']
          @SubnetUid = params['SubnetUid']
          @Username = params['Username']
          @Password = params['Password']
        end
      end

      # 索引自治字段
      class ServerlessIndexOptionsField < TencentCloud::Common::AbstractModel
        # @param ExpireMaxAge: 过期时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireMaxAge: String
        # @param TimestampField: 时间分区字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimestampField: String
        # @param SinkCycleAge: 标准存储时长
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SinkCycleAge: String
        # @param StandardStorageAge: 标准存储时长
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StandardStorageAge: String

        attr_accessor :ExpireMaxAge, :TimestampField, :SinkCycleAge, :StandardStorageAge

        def initialize(expiremaxage=nil, timestampfield=nil, sinkcycleage=nil, standardstorageage=nil)
          @ExpireMaxAge = expiremaxage
          @TimestampField = timestampfield
          @SinkCycleAge = sinkcycleage
          @StandardStorageAge = standardstorageage
        end

        def deserialize(params)
          @ExpireMaxAge = params['ExpireMaxAge']
          @TimestampField = params['TimestampField']
          @SinkCycleAge = params['SinkCycleAge']
          @StandardStorageAge = params['StandardStorageAge']
        end
      end

      # 索引配置字段
      class ServerlessIndexSettingsField < TencentCloud::Common::AbstractModel
        # @param NumberOfShards: 索引主分片数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NumberOfShards: String
        # @param RefreshInterval: 索引刷新频率
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RefreshInterval: String
        # @param CustomSetting: 自定义参数
        # @type CustomSetting: String

        attr_accessor :NumberOfShards, :RefreshInterval, :CustomSetting

        def initialize(numberofshards=nil, refreshinterval=nil, customsetting=nil)
          @NumberOfShards = numberofshards
          @RefreshInterval = refreshinterval
          @CustomSetting = customsetting
        end

        def deserialize(params)
          @NumberOfShards = params['NumberOfShards']
          @RefreshInterval = params['RefreshInterval']
          @CustomSetting = params['CustomSetting']
        end
      end

      # Serverless索引空间信息
      class ServerlessSpace < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>Serverless索引空间ID</p>
        # @type SpaceId: String
        # @param SpaceName: <p>Serverless索引空间名</p>
        # @type SpaceName: String
        # @param Status: <p>Serverless索引空间状态</p><p>枚举值：</p><ul><li>0： 创建中</li><li>1： 正常</li><li>2： 流程中</li><li>-3： 已删除</li><li>-4： 隔离中</li></ul>
        # @type Status: Integer
        # @param CreateTime: <p>创建日期</p>
        # @type CreateTime: String
        # @param IndexCount: <p>空间内索引数量</p>
        # @type IndexCount: Integer
        # @param KibanaUrl: <p>kibana公网uri</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaUrl: String
        # @param KibanaPrivateUrl: <p>kibana内网url</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaPrivateUrl: String
        # @param IndexAccessUrl: <p>空间内网访问地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexAccessUrl: String
        # @param KibanaPublicAcl: <p>空间白名单</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaPublicAcl: :class:`Tencentcloud::Es.v20180416.models.EsAcl`
        # @param KibanaEmbedUrl: <p>空间检索分析域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaEmbedUrl: String
        # @param DiDataList: <p>数据联路</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiDataList: :class:`Tencentcloud::Es.v20180416.models.DiData`
        # @param VpcInfo: <p>空间vpc信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcInfo: Array
        # @param Region: <p>地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param Zone: <p>可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String
        # @param EnableKibanaPublicAccess: <p>kibana公网开关，0关闭，1开启</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableKibanaPublicAccess: Integer
        # @param EnableKibanaPrivateAccess: <p>kibana内网开关，0关闭，1开启</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableKibanaPrivateAccess: Integer
        # @param AppId: <p>空间所属appid</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param KibanaLanguage: <p>//默认en， 可选zh-CN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KibanaLanguage: String
        # @param ClusterType: <p>0</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterType: Integer
        # @param TagList: <p>空间标签信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagList: Array
        # @param EnableMcpAccess: <p>是否开启mcp服务</p>
        # @type EnableMcpAccess: Integer
        # @param McpAccess: <p>mcp的访问地址</p>
        # @type McpAccess: String

        attr_accessor :SpaceId, :SpaceName, :Status, :CreateTime, :IndexCount, :KibanaUrl, :KibanaPrivateUrl, :IndexAccessUrl, :KibanaPublicAcl, :KibanaEmbedUrl, :DiDataList, :VpcInfo, :Region, :Zone, :EnableKibanaPublicAccess, :EnableKibanaPrivateAccess, :AppId, :KibanaLanguage, :ClusterType, :TagList, :EnableMcpAccess, :McpAccess

        def initialize(spaceid=nil, spacename=nil, status=nil, createtime=nil, indexcount=nil, kibanaurl=nil, kibanaprivateurl=nil, indexaccessurl=nil, kibanapublicacl=nil, kibanaembedurl=nil, didatalist=nil, vpcinfo=nil, region=nil, zone=nil, enablekibanapublicaccess=nil, enablekibanaprivateaccess=nil, appid=nil, kibanalanguage=nil, clustertype=nil, taglist=nil, enablemcpaccess=nil, mcpaccess=nil)
          @SpaceId = spaceid
          @SpaceName = spacename
          @Status = status
          @CreateTime = createtime
          @IndexCount = indexcount
          @KibanaUrl = kibanaurl
          @KibanaPrivateUrl = kibanaprivateurl
          @IndexAccessUrl = indexaccessurl
          @KibanaPublicAcl = kibanapublicacl
          @KibanaEmbedUrl = kibanaembedurl
          @DiDataList = didatalist
          @VpcInfo = vpcinfo
          @Region = region
          @Zone = zone
          @EnableKibanaPublicAccess = enablekibanapublicaccess
          @EnableKibanaPrivateAccess = enablekibanaprivateaccess
          @AppId = appid
          @KibanaLanguage = kibanalanguage
          @ClusterType = clustertype
          @TagList = taglist
          @EnableMcpAccess = enablemcpaccess
          @McpAccess = mcpaccess
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @SpaceName = params['SpaceName']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @IndexCount = params['IndexCount']
          @KibanaUrl = params['KibanaUrl']
          @KibanaPrivateUrl = params['KibanaPrivateUrl']
          @IndexAccessUrl = params['IndexAccessUrl']
          unless params['KibanaPublicAcl'].nil?
            @KibanaPublicAcl = EsAcl.new
            @KibanaPublicAcl.deserialize(params['KibanaPublicAcl'])
          end
          @KibanaEmbedUrl = params['KibanaEmbedUrl']
          unless params['DiDataList'].nil?
            @DiDataList = DiData.new
            @DiDataList.deserialize(params['DiDataList'])
          end
          unless params['VpcInfo'].nil?
            @VpcInfo = []
            params['VpcInfo'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @VpcInfo << vpcinfo_tmp
            end
          end
          @Region = params['Region']
          @Zone = params['Zone']
          @EnableKibanaPublicAccess = params['EnableKibanaPublicAccess']
          @EnableKibanaPrivateAccess = params['EnableKibanaPrivateAccess']
          @AppId = params['AppId']
          @KibanaLanguage = params['KibanaLanguage']
          @ClusterType = params['ClusterType']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagList << taginfo_tmp
            end
          end
          @EnableMcpAccess = params['EnableMcpAccess']
          @McpAccess = params['McpAccess']
        end
      end

      # ServerlessSpaceUser
      class ServerlessSpaceUser < TencentCloud::Common::AbstractModel
        # @param Username: 用户名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Username: String
        # @param Password: 用户密码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Password: String
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param Status: 用户状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param IndicesScope: 有权限的索引数组
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndicesScope: Array
        # @param PrivilegeType: 权限类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrivilegeType: Integer

        attr_accessor :Username, :Password, :CreateTime, :Status, :IndicesScope, :PrivilegeType

        def initialize(username=nil, password=nil, createtime=nil, status=nil, indicesscope=nil, privilegetype=nil)
          @Username = username
          @Password = password
          @CreateTime = createtime
          @Status = status
          @IndicesScope = indicesscope
          @PrivilegeType = privilegetype
        end

        def deserialize(params)
          @Username = params['Username']
          @Password = params['Password']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          @IndicesScope = params['IndicesScope']
          @PrivilegeType = params['PrivilegeType']
        end
      end

      # 智能运维集群配置详情
      class SettingDetail < TencentCloud::Common::AbstractModel
        # @param Key: 配置key
        # @type Key: String
        # @param Value: 配置当前值
        # @type Value: String
        # @param Advise: 配置处理建议
        # @type Advise: String

        attr_accessor :Key, :Value, :Advise

        def initialize(key=nil, value=nil, advise=nil)
          @Key = key
          @Value = value
          @Advise = advise
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @Advise = params['Advise']
        end
      end

      # 集群快照数据结构
      class Snapshots < TencentCloud::Common::AbstractModel
        # @param SnapshotName: <p>快照名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SnapshotName: String
        # @param Uuid: <p>快照Uuid</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uuid: String
        # @param Repository: <p>仓库名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Repository: String
        # @param Version: <p>该快照所属集群的版本号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param Indices: <p>备份的索引列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Indices: Array
        # @param DataStreams: <p>备份的datastream列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataStreams: Array
        # @param State: <p>备份的状态</p><p>FAILED            备份失败</p><p>IN_PROGRESS 备份执行中</p><p>PARTIAL          备份部分成功，部分失败，备份失败的索引和原因会在Failures字段中展示</p><p>SUCCESS     备份成功</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String
        # @param StartTime: <p>快照备份的开始时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>快照备份的结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param DurationInMillis: <p>快照备份的耗时时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DurationInMillis: Integer
        # @param TotalShards: <p>备份的总分片数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalShards: Integer
        # @param FailedShards: <p>备份失败的分片数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailedShards: Integer
        # @param SuccessfulShards: <p>备份成功的分片数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SuccessfulShards: Integer
        # @param Failures: <p>备份失败的索引分片和失败原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Failures: Array
        # @param UserBackUp: <p>是否用户备份</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserBackUp: String
        # @param EsRepositoryType: <p>0 腾讯云仓库; 1 客户仓库</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsRepositoryType: Integer
        # @param PaasEsRepository: <p>托管快照仓库名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PaasEsRepository: String
        # @param UserEsRepository: <p>客户快照仓库名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserEsRepository: String
        # @param StorageDuration: <p>快照存储周期 单位天，范围[0, INF), 如果没有设置则默认7天</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageDuration: Integer
        # @param AutoBackupInterval: <p>自动备份频率, 如果是0,则等效24</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoBackupInterval: Integer
        # @param CosRetention: <p>备份锁定 0 不锁定; 1 锁定</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosRetention: Integer
        # @param RetainUntilDate: <p>锁定截止日期 2022-12-10T08:34:48.000Z</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RetainUntilDate: String
        # @param RetentionGraceTime: <p>锁定宽限期,单位天</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RetentionGraceTime: Integer
        # @param IsLocked: <p>是否已经备份锁定 0 不锁定; 1 锁定</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsLocked: Integer
        # @param RemoteCos: <p>跨地域备份 0 不跨地域; 1 跨地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RemoteCos: Integer
        # @param RemoteCosRegion: <p>跨地域备份地域名称 ap-guangzhou</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RemoteCosRegion: String
        # @param CosEncryption: <p>备份加密 0 不加密; 1 加密</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosEncryption: Integer
        # @param KmsKey: <p>kms密钥</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KmsKey: String
        # @param StrategyName: <p>策略名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StrategyName: String
        # @param MultiAz: <p>cos多AZ备份 0 单AZ; 1 多AZ</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MultiAz: Integer
        # @param MaxSnapshotPerSec: <p>每节点写入仓库的最大速度 max_snapshot_bytes_per_sec, 默认40m</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxSnapshotPerSec: String
        # @param InstanceId: <p>实例ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String

        attr_accessor :SnapshotName, :Uuid, :Repository, :Version, :Indices, :DataStreams, :State, :StartTime, :EndTime, :DurationInMillis, :TotalShards, :FailedShards, :SuccessfulShards, :Failures, :UserBackUp, :EsRepositoryType, :PaasEsRepository, :UserEsRepository, :StorageDuration, :AutoBackupInterval, :CosRetention, :RetainUntilDate, :RetentionGraceTime, :IsLocked, :RemoteCos, :RemoteCosRegion, :CosEncryption, :KmsKey, :StrategyName, :MultiAz, :MaxSnapshotPerSec, :InstanceId

        def initialize(snapshotname=nil, uuid=nil, repository=nil, version=nil, indices=nil, datastreams=nil, state=nil, starttime=nil, endtime=nil, durationinmillis=nil, totalshards=nil, failedshards=nil, successfulshards=nil, failures=nil, userbackup=nil, esrepositorytype=nil, paasesrepository=nil, useresrepository=nil, storageduration=nil, autobackupinterval=nil, cosretention=nil, retainuntildate=nil, retentiongracetime=nil, islocked=nil, remotecos=nil, remotecosregion=nil, cosencryption=nil, kmskey=nil, strategyname=nil, multiaz=nil, maxsnapshotpersec=nil, instanceid=nil)
          @SnapshotName = snapshotname
          @Uuid = uuid
          @Repository = repository
          @Version = version
          @Indices = indices
          @DataStreams = datastreams
          @State = state
          @StartTime = starttime
          @EndTime = endtime
          @DurationInMillis = durationinmillis
          @TotalShards = totalshards
          @FailedShards = failedshards
          @SuccessfulShards = successfulshards
          @Failures = failures
          @UserBackUp = userbackup
          @EsRepositoryType = esrepositorytype
          @PaasEsRepository = paasesrepository
          @UserEsRepository = useresrepository
          @StorageDuration = storageduration
          @AutoBackupInterval = autobackupinterval
          @CosRetention = cosretention
          @RetainUntilDate = retainuntildate
          @RetentionGraceTime = retentiongracetime
          @IsLocked = islocked
          @RemoteCos = remotecos
          @RemoteCosRegion = remotecosregion
          @CosEncryption = cosencryption
          @KmsKey = kmskey
          @StrategyName = strategyname
          @MultiAz = multiaz
          @MaxSnapshotPerSec = maxsnapshotpersec
          @InstanceId = instanceid
        end

        def deserialize(params)
          @SnapshotName = params['SnapshotName']
          @Uuid = params['Uuid']
          @Repository = params['Repository']
          @Version = params['Version']
          @Indices = params['Indices']
          @DataStreams = params['DataStreams']
          @State = params['State']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @DurationInMillis = params['DurationInMillis']
          @TotalShards = params['TotalShards']
          @FailedShards = params['FailedShards']
          @SuccessfulShards = params['SuccessfulShards']
          unless params['Failures'].nil?
            @Failures = []
            params['Failures'].each do |i|
              failures_tmp = Failures.new
              failures_tmp.deserialize(i)
              @Failures << failures_tmp
            end
          end
          @UserBackUp = params['UserBackUp']
          @EsRepositoryType = params['EsRepositoryType']
          @PaasEsRepository = params['PaasEsRepository']
          @UserEsRepository = params['UserEsRepository']
          @StorageDuration = params['StorageDuration']
          @AutoBackupInterval = params['AutoBackupInterval']
          @CosRetention = params['CosRetention']
          @RetainUntilDate = params['RetainUntilDate']
          @RetentionGraceTime = params['RetentionGraceTime']
          @IsLocked = params['IsLocked']
          @RemoteCos = params['RemoteCos']
          @RemoteCosRegion = params['RemoteCosRegion']
          @CosEncryption = params['CosEncryption']
          @KmsKey = params['KmsKey']
          @StrategyName = params['StrategyName']
          @MultiAz = params['MultiAz']
          @MaxSnapshotPerSec = params['MaxSnapshotPerSec']
          @InstanceId = params['InstanceId']
        end
      end

      # StartLogstashPipelines请求参数结构体
      class StartLogstashPipelinesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param PipelineIds: 管道ID列表
        # @type PipelineIds: Array

        attr_accessor :InstanceId, :PipelineIds

        def initialize(instanceid=nil, pipelineids=nil)
          @InstanceId = instanceid
          @PipelineIds = pipelineids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @PipelineIds = params['PipelineIds']
        end
      end

      # StartLogstashPipelines返回参数结构体
      class StartLogstashPipelinesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # StopLogstashPipelines请求参数结构体
      class StopLogstashPipelinesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param PipelineIds: 管道ID列表
        # @type PipelineIds: Array

        attr_accessor :InstanceId, :PipelineIds

        def initialize(instanceid=nil, pipelineids=nil)
          @InstanceId = instanceid
          @PipelineIds = pipelineids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @PipelineIds = params['PipelineIds']
        end
      end

      # StopLogstashPipelines返回参数结构体
      class StopLogstashPipelinesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 实例操作记录流程任务中的子任务信息（如升级检查任务中的各个检查项）
      class SubTaskDetail < TencentCloud::Common::AbstractModel
        # @param Name: 子任务名
        # @type Name: String
        # @param Result: 子任务结果
        # @type Result: Boolean
        # @param ErrMsg: 子任务错误信息
        # @type ErrMsg: String
        # @param Type: 子任务类型
        # @type Type: String
        # @param Status: 子任务状态，0处理中 1成功 -1失败
        # @type Status: Integer
        # @param FailedIndices: 升级检查失败的索引名
        # @type FailedIndices: Array
        # @param FinishTime: 子任务结束时间
        # @type FinishTime: String
        # @param Level: 子任务等级，1警告 2失败
        # @type Level: Integer

        attr_accessor :Name, :Result, :ErrMsg, :Type, :Status, :FailedIndices, :FinishTime, :Level

        def initialize(name=nil, result=nil, errmsg=nil, type=nil, status=nil, failedindices=nil, finishtime=nil, level=nil)
          @Name = name
          @Result = result
          @ErrMsg = errmsg
          @Type = type
          @Status = status
          @FailedIndices = failedindices
          @FinishTime = finishtime
          @Level = level
        end

        def deserialize(params)
          @Name = params['Name']
          @Result = params['Result']
          @ErrMsg = params['ErrMsg']
          @Type = params['Type']
          @Status = params['Status']
          @FailedIndices = params['FailedIndices']
          @FinishTime = params['FinishTime']
          @Level = params['Level']
        end
      end

      # 实例标签信息
      class TagInfo < TencentCloud::Common::AbstractModel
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

      # 实例操作记录中的流程任务信息
      class TaskDetail < TencentCloud::Common::AbstractModel
        # @param Name: 任务名
        # @type Name: String
        # @param Progress: 任务进度
        # @type Progress: Float
        # @param FinishTime: 任务完成时间
        # @type FinishTime: String
        # @param SubTasks: 子任务
        # @type SubTasks: Array
        # @param ElapsedTime: 任务花费时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ElapsedTime: Integer
        # @param ProcessInfo: 任务进度详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessInfo: :class:`Tencentcloud::Es.v20180416.models.ProcessDetail`

        attr_accessor :Name, :Progress, :FinishTime, :SubTasks, :ElapsedTime, :ProcessInfo

        def initialize(name=nil, progress=nil, finishtime=nil, subtasks=nil, elapsedtime=nil, processinfo=nil)
          @Name = name
          @Progress = progress
          @FinishTime = finishtime
          @SubTasks = subtasks
          @ElapsedTime = elapsedtime
          @ProcessInfo = processinfo
        end

        def deserialize(params)
          @Name = params['Name']
          @Progress = params['Progress']
          @FinishTime = params['FinishTime']
          unless params['SubTasks'].nil?
            @SubTasks = []
            params['SubTasks'].each do |i|
              subtaskdetail_tmp = SubTaskDetail.new
              subtaskdetail_tmp.deserialize(i)
              @SubTasks << subtaskdetail_tmp
            end
          end
          @ElapsedTime = params['ElapsedTime']
          unless params['ProcessInfo'].nil?
            @ProcessInfo = ProcessDetail.new
            @ProcessInfo.deserialize(params['ProcessInfo'])
          end
        end
      end

      # UpdateDiagnoseSettings请求参数结构体
      class UpdateDiagnoseSettingsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES实例ID
        # @type InstanceId: String
        # @param Status: 0：开启智能运维；-1：关闭智能运维
        # @type Status: Integer
        # @param CronTime: 智能运维每天定时巡检时间，时间格式为HH:00:00，例如15:00:00
        # @type CronTime: String

        attr_accessor :InstanceId, :Status, :CronTime

        def initialize(instanceid=nil, status=nil, crontime=nil)
          @InstanceId = instanceid
          @Status = status
          @CronTime = crontime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Status = params['Status']
          @CronTime = params['CronTime']
        end
      end

      # UpdateDiagnoseSettings返回参数结构体
      class UpdateDiagnoseSettingsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateDictionaries请求参数结构体
      class UpdateDictionariesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES实例ID
        # @type InstanceId: String
        # @param IkMainDicts: 安装时填IK分词主词典COS地址，删除时填词典名如test.dic
        # @type IkMainDicts: Array
        # @param IkStopwords: 安装时填IK分词停用词词典COS地址，删除时填词典名如test.dic
        # @type IkStopwords: Array
        # @param Synonym: 安装时填同义词词典COS地址，删除时填词典名如test.dic
        # @type Synonym: Array
        # @param QQDict: 安装时填QQ分词词典COS地址，删除时填词典名如test.dic
        # @type QQDict: Array
        # @param UpdateType: 0：安装；1：删除。默认值0
        # @type UpdateType: Integer
        # @param ForceRestart: 是否强制重启集群。默认值false
        # @type ForceRestart: Boolean

        attr_accessor :InstanceId, :IkMainDicts, :IkStopwords, :Synonym, :QQDict, :UpdateType, :ForceRestart

        def initialize(instanceid=nil, ikmaindicts=nil, ikstopwords=nil, synonym=nil, qqdict=nil, updatetype=nil, forcerestart=nil)
          @InstanceId = instanceid
          @IkMainDicts = ikmaindicts
          @IkStopwords = ikstopwords
          @Synonym = synonym
          @QQDict = qqdict
          @UpdateType = updatetype
          @ForceRestart = forcerestart
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @IkMainDicts = params['IkMainDicts']
          @IkStopwords = params['IkStopwords']
          @Synonym = params['Synonym']
          @QQDict = params['QQDict']
          @UpdateType = params['UpdateType']
          @ForceRestart = params['ForceRestart']
        end
      end

      # UpdateDictionaries返回参数结构体
      class UpdateDictionariesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateIndex请求参数结构体
      class UpdateIndexRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>ES集群ID</p>
        # @type InstanceId: String
        # @param IndexType: <p>更新的索引类型。auto：自治索引；normal：普通索引</p>
        # @type IndexType: String
        # @param IndexName: <p>更新的索引名</p>
        # @type IndexName: String
        # @param UpdateMetaJson: <p>更新的索引元数据JSON，如mappings、settings</p>
        # @type UpdateMetaJson: String
        # @param Username: <p>集群访问用户名</p>
        # @type Username: String
        # @param Password: <p>集群访问密码</p>
        # @type Password: String
        # @param RolloverBackingIndex: <p>是否滚动后备索引</p>
        # @type RolloverBackingIndex: Boolean
        # @param MountIndex: <p>是否为取回完全卸载索引</p>
        # @type MountIndex: Boolean
        # @param IndexUuid: <p>索引Uuid</p>
        # @type IndexUuid: String
        # @param BackingIndexName: <p>后备索引名</p>
        # @type BackingIndexName: String

        attr_accessor :InstanceId, :IndexType, :IndexName, :UpdateMetaJson, :Username, :Password, :RolloverBackingIndex, :MountIndex, :IndexUuid, :BackingIndexName

        def initialize(instanceid=nil, indextype=nil, indexname=nil, updatemetajson=nil, username=nil, password=nil, rolloverbackingindex=nil, mountindex=nil, indexuuid=nil, backingindexname=nil)
          @InstanceId = instanceid
          @IndexType = indextype
          @IndexName = indexname
          @UpdateMetaJson = updatemetajson
          @Username = username
          @Password = password
          @RolloverBackingIndex = rolloverbackingindex
          @MountIndex = mountindex
          @IndexUuid = indexuuid
          @BackingIndexName = backingindexname
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @IndexType = params['IndexType']
          @IndexName = params['IndexName']
          @UpdateMetaJson = params['UpdateMetaJson']
          @Username = params['Username']
          @Password = params['Password']
          @RolloverBackingIndex = params['RolloverBackingIndex']
          @MountIndex = params['MountIndex']
          @IndexUuid = params['IndexUuid']
          @BackingIndexName = params['BackingIndexName']
        end
      end

      # UpdateIndex返回参数结构体
      class UpdateIndexResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateInstancePublicAccess请求参数结构体
      class UpdateInstancePublicAccessRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名称（1-50 个英文、汉字、数字、连接线-或下划线_）
        # @type InstanceName: String
        # @param NodeNum: 已废弃请使用NodeInfoList
        # 节点个数（2-50个）
        # @type NodeNum: Integer
        # @param EsConfig: ES配置项（JSON格式字符串）
        # @type EsConfig: String
        # @param Password: 默认用户elastic的密码（8到16位，至少包括两项（[a-z,A-Z],[0-9]和[-!@#$%&^*+=_:;,.?]的特殊符号）
        # @type Password: String
        # @param EsAcl: 访问控制列表
        # @type EsAcl: :class:`Tencentcloud::Es.v20180416.models.EsAcl`
        # @param DiskSize: 已废弃请使用NodeInfoList
        # 磁盘大小（单位GB）
        # @type DiskSize: Integer
        # @param NodeType: 已废弃请使用NodeInfoList
        # 节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li>
        # @type NodeType: String
        # @param MasterNodeNum: 已废弃请使用NodeInfoList
        # 专用主节点个数（只支持3个或5个）
        # @type MasterNodeNum: Integer
        # @param MasterNodeType: 已废弃请使用NodeInfoList
        # 专用主节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li>
        # @type MasterNodeType: String
        # @param MasterNodeDiskSize: 已废弃请使用NodeInfoList
        # 专用主节点磁盘大小（单位GB系统默认配置为50GB,暂不支持自定义）
        # @type MasterNodeDiskSize: Integer
        # @param ForceRestart: 更新配置时是否强制重启<li>true强制重启</li><li>false不强制重启</li>当前仅更新EsConfig时需要设置，默认值为false
        # @type ForceRestart: Boolean
        # @param CosBackup: COS自动备份信息
        # @type CosBackup: :class:`Tencentcloud::Es.v20180416.models.CosBackup`
        # @param NodeInfoList: 节点信息列表，可以只传递要更新的节点及其对应的规格信息。支持的操作包括<li>修改一种节点的个数</li><li>修改一种节点的节点规格及磁盘大小</li><li>增加一种节点类型（需要同时指定该节点的类型，个数，规格，磁盘等信息）</li>上述操作一次只能进行一种，且磁盘类型不支持修改
        # @type NodeInfoList: Array
        # @param PublicAccess: 公网访问状态
        # @type PublicAccess: String
        # @param EsPublicAcl: 公网访问控制列表
        # @type EsPublicAcl: :class:`Tencentcloud::Es.v20180416.models.EsPublicAcl`
        # @param KibanaPublicAccess: Kibana公网访问状态
        # @type KibanaPublicAccess: String
        # @param KibanaPrivateAccess: Kibana内网访问状态
        # @type KibanaPrivateAccess: String
        # @param BasicSecurityType: ES 6.8及以上版本基础版开启或关闭用户认证
        # @type BasicSecurityType: Integer
        # @param KibanaPrivatePort: Kibana内网端口
        # @type KibanaPrivatePort: Integer
        # @param ScaleType: 0: 蓝绿变更方式扩容，集群不重启 （默认） 1: 磁盘解挂载扩容，集群滚动重启
        # @type ScaleType: Integer
        # @param MultiZoneInfo: 多可用区部署
        # @type MultiZoneInfo: Array
        # @param SceneType: 场景化模板类型 -1：不启用 1：通用 2：日志 3：搜索
        # @type SceneType: Integer
        # @param KibanaConfig: Kibana配置项（JSON格式字符串）
        # @type KibanaConfig: String
        # @param WebNodeTypeInfo: 可视化节点配置
        # @type WebNodeTypeInfo: :class:`Tencentcloud::Es.v20180416.models.WebNodeTypeInfo`
        # @param SwitchPrivateLink: 切换到新网络架构
        # @type SwitchPrivateLink: String
        # @param EnableCerebro: 启用Cerebro
        # @type EnableCerebro: Boolean
        # @param CerebroPublicAccess: Cerebro公网访问状态
        # @type CerebroPublicAccess: String
        # @param CerebroPrivateAccess: Cerebro内网访问状态
        # @type CerebroPrivateAccess: String
        # @param EsConfigSet: 新增或修改的配置组信息
        # @type EsConfigSet: :class:`Tencentcloud::Es.v20180416.models.EsConfigSetInfo`
        # @param OperationDuration: 可维护时间段
        # @type OperationDuration: :class:`Tencentcloud::Es.v20180416.models.OperationDurationUpdated`
        # @param KibanaAlteringPublicAccess: 是否开启Altering 外网告警输出
        # @type KibanaAlteringPublicAccess: Array

        attr_accessor :InstanceId, :InstanceName, :NodeNum, :EsConfig, :Password, :EsAcl, :DiskSize, :NodeType, :MasterNodeNum, :MasterNodeType, :MasterNodeDiskSize, :ForceRestart, :CosBackup, :NodeInfoList, :PublicAccess, :EsPublicAcl, :KibanaPublicAccess, :KibanaPrivateAccess, :BasicSecurityType, :KibanaPrivatePort, :ScaleType, :MultiZoneInfo, :SceneType, :KibanaConfig, :WebNodeTypeInfo, :SwitchPrivateLink, :EnableCerebro, :CerebroPublicAccess, :CerebroPrivateAccess, :EsConfigSet, :OperationDuration, :KibanaAlteringPublicAccess

        def initialize(instanceid=nil, instancename=nil, nodenum=nil, esconfig=nil, password=nil, esacl=nil, disksize=nil, nodetype=nil, masternodenum=nil, masternodetype=nil, masternodedisksize=nil, forcerestart=nil, cosbackup=nil, nodeinfolist=nil, publicaccess=nil, espublicacl=nil, kibanapublicaccess=nil, kibanaprivateaccess=nil, basicsecuritytype=nil, kibanaprivateport=nil, scaletype=nil, multizoneinfo=nil, scenetype=nil, kibanaconfig=nil, webnodetypeinfo=nil, switchprivatelink=nil, enablecerebro=nil, cerebropublicaccess=nil, cerebroprivateaccess=nil, esconfigset=nil, operationduration=nil, kibanaalteringpublicaccess=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @NodeNum = nodenum
          @EsConfig = esconfig
          @Password = password
          @EsAcl = esacl
          @DiskSize = disksize
          @NodeType = nodetype
          @MasterNodeNum = masternodenum
          @MasterNodeType = masternodetype
          @MasterNodeDiskSize = masternodedisksize
          @ForceRestart = forcerestart
          @CosBackup = cosbackup
          @NodeInfoList = nodeinfolist
          @PublicAccess = publicaccess
          @EsPublicAcl = espublicacl
          @KibanaPublicAccess = kibanapublicaccess
          @KibanaPrivateAccess = kibanaprivateaccess
          @BasicSecurityType = basicsecuritytype
          @KibanaPrivatePort = kibanaprivateport
          @ScaleType = scaletype
          @MultiZoneInfo = multizoneinfo
          @SceneType = scenetype
          @KibanaConfig = kibanaconfig
          @WebNodeTypeInfo = webnodetypeinfo
          @SwitchPrivateLink = switchprivatelink
          @EnableCerebro = enablecerebro
          @CerebroPublicAccess = cerebropublicaccess
          @CerebroPrivateAccess = cerebroprivateaccess
          @EsConfigSet = esconfigset
          @OperationDuration = operationduration
          @KibanaAlteringPublicAccess = kibanaalteringpublicaccess
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @NodeNum = params['NodeNum']
          @EsConfig = params['EsConfig']
          @Password = params['Password']
          unless params['EsAcl'].nil?
            @EsAcl = EsAcl.new
            @EsAcl.deserialize(params['EsAcl'])
          end
          @DiskSize = params['DiskSize']
          @NodeType = params['NodeType']
          @MasterNodeNum = params['MasterNodeNum']
          @MasterNodeType = params['MasterNodeType']
          @MasterNodeDiskSize = params['MasterNodeDiskSize']
          @ForceRestart = params['ForceRestart']
          unless params['CosBackup'].nil?
            @CosBackup = CosBackup.new
            @CosBackup.deserialize(params['CosBackup'])
          end
          unless params['NodeInfoList'].nil?
            @NodeInfoList = []
            params['NodeInfoList'].each do |i|
              nodeinfo_tmp = NodeInfo.new
              nodeinfo_tmp.deserialize(i)
              @NodeInfoList << nodeinfo_tmp
            end
          end
          @PublicAccess = params['PublicAccess']
          unless params['EsPublicAcl'].nil?
            @EsPublicAcl = EsPublicAcl.new
            @EsPublicAcl.deserialize(params['EsPublicAcl'])
          end
          @KibanaPublicAccess = params['KibanaPublicAccess']
          @KibanaPrivateAccess = params['KibanaPrivateAccess']
          @BasicSecurityType = params['BasicSecurityType']
          @KibanaPrivatePort = params['KibanaPrivatePort']
          @ScaleType = params['ScaleType']
          unless params['MultiZoneInfo'].nil?
            @MultiZoneInfo = []
            params['MultiZoneInfo'].each do |i|
              zonedetail_tmp = ZoneDetail.new
              zonedetail_tmp.deserialize(i)
              @MultiZoneInfo << zonedetail_tmp
            end
          end
          @SceneType = params['SceneType']
          @KibanaConfig = params['KibanaConfig']
          unless params['WebNodeTypeInfo'].nil?
            @WebNodeTypeInfo = WebNodeTypeInfo.new
            @WebNodeTypeInfo.deserialize(params['WebNodeTypeInfo'])
          end
          @SwitchPrivateLink = params['SwitchPrivateLink']
          @EnableCerebro = params['EnableCerebro']
          @CerebroPublicAccess = params['CerebroPublicAccess']
          @CerebroPrivateAccess = params['CerebroPrivateAccess']
          unless params['EsConfigSet'].nil?
            @EsConfigSet = EsConfigSetInfo.new
            @EsConfigSet.deserialize(params['EsConfigSet'])
          end
          unless params['OperationDuration'].nil?
            @OperationDuration = OperationDurationUpdated.new
            @OperationDuration.deserialize(params['OperationDuration'])
          end
          @KibanaAlteringPublicAccess = params['KibanaAlteringPublicAccess']
        end
      end

      # UpdateInstancePublicAccess返回参数结构体
      class UpdateInstancePublicAccessResponse < TencentCloud::Common::AbstractModel
        # @param DealName: 订单号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealName, :RequestId

        def initialize(dealname=nil, requestid=nil)
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # UpdateInstance请求参数结构体
      class UpdateInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称（1-50 个英文、汉字、数字、连接线-或下划线_）</p>
        # @type InstanceName: String
        # @param NodeNum: <p>已废弃请使用NodeInfoList<br>节点个数（2-50个）</p>
        # @type NodeNum: Integer
        # @param EsConfig: <p>ES配置项（JSON格式字符串）</p>
        # @type EsConfig: String
        # @param Password: <p>默认用户elastic的密码（8到16位，至少包括两项（[a-z,A-Z],[0-9]和[-!@#$%&amp;^*+=_:;,.?]的特殊符号）</p>
        # @type Password: String
        # @param EsAcl: <p>可视化组件（Kibana、Cerebro）的公网访问策略</p>
        # @type EsAcl: :class:`Tencentcloud::Es.v20180416.models.EsAcl`
        # @param DiskSize: <p>已废弃请使用NodeInfoList<br>磁盘大小（单位GB）</p>
        # @type DiskSize: Integer
        # @param NodeType: <p>已废弃请使用NodeInfoList<br>节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li></p>
        # @type NodeType: String
        # @param MasterNodeNum: <p>已废弃请使用NodeInfoList<br>专用主节点个数（只支持3个或5个）</p>
        # @type MasterNodeNum: Integer
        # @param MasterNodeType: <p>已废弃请使用NodeInfoList<br>专用主节点规格<li>ES.S1.SMALL2：1核2G</li><li>ES.S1.MEDIUM4：2核4G</li><li>ES.S1.MEDIUM8：2核8G</li><li>ES.S1.LARGE16：4核16G</li><li>ES.S1.2XLARGE32：8核32G</li><li>ES.S1.4XLARGE32：16核32G</li><li>ES.S1.4XLARGE64：16核64G</li></p>
        # @type MasterNodeType: String
        # @param MasterNodeDiskSize: <p>已废弃请使用NodeInfoList<br>专用主节点磁盘大小（单位GB系统默认配置为50GB,暂不支持自定义）</p>
        # @type MasterNodeDiskSize: Integer
        # @param ForceRestart: <p>更新配置时是否强制重启<li>true强制重启</li><li>false不强制重启</li>当前仅更新EsConfig时需要设置，默认值为false</p>
        # @type ForceRestart: Boolean
        # @param CosBackup: <p>COS自动备份信息</p>
        # @type CosBackup: :class:`Tencentcloud::Es.v20180416.models.CosBackup`
        # @param NodeInfoList: <p>节点信息列表，可以只传递要更新的节点及其对应的规格信息。支持的操作包括<li>修改一种节点的个数</li><li>修改一种节点的节点规格及磁盘大小</li><li>增加一种节点类型（需要同时指定该节点的类型，个数，规格，磁盘等信息）</li>上述操作一次只能进行一种，且磁盘类型不支持修改</p>
        # @type NodeInfoList: Array
        # @param PublicAccess: <p>ES集群公网访问状态<br>OPEN 开启<br>CLOSE 关闭</p>
        # @type PublicAccess: String
        # @param EsPublicAcl: <p>公网访问控制列表</p>
        # @type EsPublicAcl: :class:`Tencentcloud::Es.v20180416.models.EsPublicAcl`
        # @param KibanaPublicAccess: <p>Kibana公网访问状态<br>OPEN 开启<br>CLOSE 关闭</p>
        # @type KibanaPublicAccess: String
        # @param KibanaPrivateAccess: <p>Kibana内网访问状态<br>OPEN 开启<br>CLOSE 关闭</p>
        # @type KibanaPrivateAccess: String
        # @param BasicSecurityType: <p>ES 6.8及以上版本基础版开启或关闭用户认证</p>
        # @type BasicSecurityType: Integer
        # @param KibanaPrivatePort: <p>Kibana内网端口</p>
        # @type KibanaPrivatePort: Integer
        # @param ScaleType: <p>0: 蓝绿变更方式扩容，集群不重启 （默认） 1: 磁盘解挂载扩容，集群滚动重启</p>
        # @type ScaleType: Integer
        # @param MultiZoneInfo: <p>多可用区部署</p>
        # @type MultiZoneInfo: Array
        # @param SceneType: <p>场景化模板类型 -1：不启用 1：通用 2：日志 3：搜索</p>
        # @type SceneType: Integer
        # @param KibanaConfig: <p>Kibana配置项（JSON格式字符串）</p>
        # @type KibanaConfig: String
        # @param WebNodeTypeInfo: <p>可视化节点配置</p>
        # @type WebNodeTypeInfo: :class:`Tencentcloud::Es.v20180416.models.WebNodeTypeInfo`
        # @param SwitchPrivateLink: <p>切换到新网络架构</p>
        # @type SwitchPrivateLink: String
        # @param EnableCerebro: <p>启用Cerebro</p>
        # @type EnableCerebro: Boolean
        # @param CerebroPublicAccess: <p>Cerebro公网访问状态<br>OPEN 开启<br>CLOSE 关闭</p>
        # @type CerebroPublicAccess: String
        # @param CerebroPrivateAccess: <p>Cerebro内网访问状态<br>OPEN 开启<br>CLOSE 关闭</p>
        # @type CerebroPrivateAccess: String
        # @param EsConfigSet: <p>新增或修改的配置组信息</p>
        # @type EsConfigSet: :class:`Tencentcloud::Es.v20180416.models.EsConfigSetInfo`
        # @param OperationDuration: <p>可维护时间段</p>
        # @type OperationDuration: :class:`Tencentcloud::Es.v20180416.models.OperationDurationUpdated`
        # @param KibanaAlteringPublicAccess: <p>是否开启Alerting 外网告警输出：<br>OPEN 开启<br>CLOSE 关闭</p>
        # @type KibanaAlteringPublicAccess: String
        # @param KibanaPrivateDomain: <p>kibana内网自定义域名</p>
        # @type KibanaPrivateDomain: String
        # @param CerebroPrivateDomain: <p>cerebro内网自定义域名</p>
        # @type CerebroPrivateDomain: String
        # @param Protocol: <p>变更为https集群，默认是http</p>
        # @type Protocol: String
        # @param OutboundPublicAcls: <p>节点出站访问详细信息</p>
        # @type OutboundPublicAcls: Array
        # @param OutboundPublicAccess: <p>节点出站访问操作<br>OPEN 开启<br>CLOSE 关闭</p>
        # @type OutboundPublicAccess: String
        # @param CvmDelayOnlineTime: <p>cvm延迟上架参数</p>
        # @type CvmDelayOnlineTime: Integer
        # @param ShardAllocationConcurrents: <p>分片迁移并发数</p>
        # @type ShardAllocationConcurrents: Integer
        # @param ShardAllocationBytes: <p>分片迁移并发速度</p>
        # @type ShardAllocationBytes: Integer
        # @param ReadWriteMode: <p>读写分离模式：-1-不开启，1-本地读写分离，2-远端读写分离</p>
        # @type ReadWriteMode: Integer
        # @param EnableScheduleRecoverGroup: <p>是否开启置放群组异步任务</p>
        # @type EnableScheduleRecoverGroup: Boolean
        # @param EnableScheduleOperationDuration: <p>置放群组异步任务可维护时间段</p>
        # @type EnableScheduleOperationDuration: :class:`Tencentcloud::Es.v20180416.models.EnableScheduleOperationDuration`
        # @param EnableDestroyProtection: <p>开启集群保护：OPEN-开启，CLOSE-关闭</p>
        # @type EnableDestroyProtection: String
        # @param AutoScaleDiskInfoList: <p>自动扩盘参数</p>
        # @type AutoScaleDiskInfoList: Array
        # @param AutoScaleDiskDeleteNodeTypeList: <p>自动扩盘删除参数</p>
        # @type AutoScaleDiskDeleteNodeTypeList: Array
        # @param OtherConfig: <p>其他附加配置，jvm或者yml</p>
        # @type OtherConfig: :class:`Tencentcloud::Es.v20180416.models.OtherConfig`
        # @param WaitGreen: <p>滚动升降配时是否等待集群恢复Green再滚动下一个节点</p>
        # @type WaitGreen: String

        attr_accessor :InstanceId, :InstanceName, :NodeNum, :EsConfig, :Password, :EsAcl, :DiskSize, :NodeType, :MasterNodeNum, :MasterNodeType, :MasterNodeDiskSize, :ForceRestart, :CosBackup, :NodeInfoList, :PublicAccess, :EsPublicAcl, :KibanaPublicAccess, :KibanaPrivateAccess, :BasicSecurityType, :KibanaPrivatePort, :ScaleType, :MultiZoneInfo, :SceneType, :KibanaConfig, :WebNodeTypeInfo, :SwitchPrivateLink, :EnableCerebro, :CerebroPublicAccess, :CerebroPrivateAccess, :EsConfigSet, :OperationDuration, :KibanaAlteringPublicAccess, :KibanaPrivateDomain, :CerebroPrivateDomain, :Protocol, :OutboundPublicAcls, :OutboundPublicAccess, :CvmDelayOnlineTime, :ShardAllocationConcurrents, :ShardAllocationBytes, :ReadWriteMode, :EnableScheduleRecoverGroup, :EnableScheduleOperationDuration, :EnableDestroyProtection, :AutoScaleDiskInfoList, :AutoScaleDiskDeleteNodeTypeList, :OtherConfig, :WaitGreen

        def initialize(instanceid=nil, instancename=nil, nodenum=nil, esconfig=nil, password=nil, esacl=nil, disksize=nil, nodetype=nil, masternodenum=nil, masternodetype=nil, masternodedisksize=nil, forcerestart=nil, cosbackup=nil, nodeinfolist=nil, publicaccess=nil, espublicacl=nil, kibanapublicaccess=nil, kibanaprivateaccess=nil, basicsecuritytype=nil, kibanaprivateport=nil, scaletype=nil, multizoneinfo=nil, scenetype=nil, kibanaconfig=nil, webnodetypeinfo=nil, switchprivatelink=nil, enablecerebro=nil, cerebropublicaccess=nil, cerebroprivateaccess=nil, esconfigset=nil, operationduration=nil, kibanaalteringpublicaccess=nil, kibanaprivatedomain=nil, cerebroprivatedomain=nil, protocol=nil, outboundpublicacls=nil, outboundpublicaccess=nil, cvmdelayonlinetime=nil, shardallocationconcurrents=nil, shardallocationbytes=nil, readwritemode=nil, enableschedulerecovergroup=nil, enablescheduleoperationduration=nil, enabledestroyprotection=nil, autoscalediskinfolist=nil, autoscalediskdeletenodetypelist=nil, otherconfig=nil, waitgreen=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @NodeNum = nodenum
          @EsConfig = esconfig
          @Password = password
          @EsAcl = esacl
          @DiskSize = disksize
          @NodeType = nodetype
          @MasterNodeNum = masternodenum
          @MasterNodeType = masternodetype
          @MasterNodeDiskSize = masternodedisksize
          @ForceRestart = forcerestart
          @CosBackup = cosbackup
          @NodeInfoList = nodeinfolist
          @PublicAccess = publicaccess
          @EsPublicAcl = espublicacl
          @KibanaPublicAccess = kibanapublicaccess
          @KibanaPrivateAccess = kibanaprivateaccess
          @BasicSecurityType = basicsecuritytype
          @KibanaPrivatePort = kibanaprivateport
          @ScaleType = scaletype
          @MultiZoneInfo = multizoneinfo
          @SceneType = scenetype
          @KibanaConfig = kibanaconfig
          @WebNodeTypeInfo = webnodetypeinfo
          @SwitchPrivateLink = switchprivatelink
          @EnableCerebro = enablecerebro
          @CerebroPublicAccess = cerebropublicaccess
          @CerebroPrivateAccess = cerebroprivateaccess
          @EsConfigSet = esconfigset
          @OperationDuration = operationduration
          @KibanaAlteringPublicAccess = kibanaalteringpublicaccess
          @KibanaPrivateDomain = kibanaprivatedomain
          @CerebroPrivateDomain = cerebroprivatedomain
          @Protocol = protocol
          @OutboundPublicAcls = outboundpublicacls
          @OutboundPublicAccess = outboundpublicaccess
          @CvmDelayOnlineTime = cvmdelayonlinetime
          @ShardAllocationConcurrents = shardallocationconcurrents
          @ShardAllocationBytes = shardallocationbytes
          @ReadWriteMode = readwritemode
          @EnableScheduleRecoverGroup = enableschedulerecovergroup
          @EnableScheduleOperationDuration = enablescheduleoperationduration
          @EnableDestroyProtection = enabledestroyprotection
          @AutoScaleDiskInfoList = autoscalediskinfolist
          @AutoScaleDiskDeleteNodeTypeList = autoscalediskdeletenodetypelist
          @OtherConfig = otherconfig
          @WaitGreen = waitgreen
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @NodeNum = params['NodeNum']
          @EsConfig = params['EsConfig']
          @Password = params['Password']
          unless params['EsAcl'].nil?
            @EsAcl = EsAcl.new
            @EsAcl.deserialize(params['EsAcl'])
          end
          @DiskSize = params['DiskSize']
          @NodeType = params['NodeType']
          @MasterNodeNum = params['MasterNodeNum']
          @MasterNodeType = params['MasterNodeType']
          @MasterNodeDiskSize = params['MasterNodeDiskSize']
          @ForceRestart = params['ForceRestart']
          unless params['CosBackup'].nil?
            @CosBackup = CosBackup.new
            @CosBackup.deserialize(params['CosBackup'])
          end
          unless params['NodeInfoList'].nil?
            @NodeInfoList = []
            params['NodeInfoList'].each do |i|
              nodeinfo_tmp = NodeInfo.new
              nodeinfo_tmp.deserialize(i)
              @NodeInfoList << nodeinfo_tmp
            end
          end
          @PublicAccess = params['PublicAccess']
          unless params['EsPublicAcl'].nil?
            @EsPublicAcl = EsPublicAcl.new
            @EsPublicAcl.deserialize(params['EsPublicAcl'])
          end
          @KibanaPublicAccess = params['KibanaPublicAccess']
          @KibanaPrivateAccess = params['KibanaPrivateAccess']
          @BasicSecurityType = params['BasicSecurityType']
          @KibanaPrivatePort = params['KibanaPrivatePort']
          @ScaleType = params['ScaleType']
          unless params['MultiZoneInfo'].nil?
            @MultiZoneInfo = []
            params['MultiZoneInfo'].each do |i|
              zonedetail_tmp = ZoneDetail.new
              zonedetail_tmp.deserialize(i)
              @MultiZoneInfo << zonedetail_tmp
            end
          end
          @SceneType = params['SceneType']
          @KibanaConfig = params['KibanaConfig']
          unless params['WebNodeTypeInfo'].nil?
            @WebNodeTypeInfo = WebNodeTypeInfo.new
            @WebNodeTypeInfo.deserialize(params['WebNodeTypeInfo'])
          end
          @SwitchPrivateLink = params['SwitchPrivateLink']
          @EnableCerebro = params['EnableCerebro']
          @CerebroPublicAccess = params['CerebroPublicAccess']
          @CerebroPrivateAccess = params['CerebroPrivateAccess']
          unless params['EsConfigSet'].nil?
            @EsConfigSet = EsConfigSetInfo.new
            @EsConfigSet.deserialize(params['EsConfigSet'])
          end
          unless params['OperationDuration'].nil?
            @OperationDuration = OperationDurationUpdated.new
            @OperationDuration.deserialize(params['OperationDuration'])
          end
          @KibanaAlteringPublicAccess = params['KibanaAlteringPublicAccess']
          @KibanaPrivateDomain = params['KibanaPrivateDomain']
          @CerebroPrivateDomain = params['CerebroPrivateDomain']
          @Protocol = params['Protocol']
          unless params['OutboundPublicAcls'].nil?
            @OutboundPublicAcls = []
            params['OutboundPublicAcls'].each do |i|
              outboundpublicacl_tmp = OutboundPublicAcl.new
              outboundpublicacl_tmp.deserialize(i)
              @OutboundPublicAcls << outboundpublicacl_tmp
            end
          end
          @OutboundPublicAccess = params['OutboundPublicAccess']
          @CvmDelayOnlineTime = params['CvmDelayOnlineTime']
          @ShardAllocationConcurrents = params['ShardAllocationConcurrents']
          @ShardAllocationBytes = params['ShardAllocationBytes']
          @ReadWriteMode = params['ReadWriteMode']
          @EnableScheduleRecoverGroup = params['EnableScheduleRecoverGroup']
          unless params['EnableScheduleOperationDuration'].nil?
            @EnableScheduleOperationDuration = EnableScheduleOperationDuration.new
            @EnableScheduleOperationDuration.deserialize(params['EnableScheduleOperationDuration'])
          end
          @EnableDestroyProtection = params['EnableDestroyProtection']
          unless params['AutoScaleDiskInfoList'].nil?
            @AutoScaleDiskInfoList = []
            params['AutoScaleDiskInfoList'].each do |i|
              autoscalediskinfo_tmp = AutoScaleDiskInfo.new
              autoscalediskinfo_tmp.deserialize(i)
              @AutoScaleDiskInfoList << autoscalediskinfo_tmp
            end
          end
          @AutoScaleDiskDeleteNodeTypeList = params['AutoScaleDiskDeleteNodeTypeList']
          unless params['OtherConfig'].nil?
            @OtherConfig = OtherConfig.new
            @OtherConfig.deserialize(params['OtherConfig'])
          end
          @WaitGreen = params['WaitGreen']
        end
      end

      # UpdateInstance返回参数结构体
      class UpdateInstanceResponse < TencentCloud::Common::AbstractModel
        # @param DealName: <p>订单号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealName, :RequestId

        def initialize(dealname=nil, requestid=nil)
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # UpdateIpTraceStatus请求参数结构体
      class UpdateIpTraceStatusRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群ID。该字段为必填字段。</p>
        # @type InstanceId: String
        # @param OpenIpTrace: <p>IP溯源配置开关。该字段为必填字段。</p>
        # @type OpenIpTrace: Boolean
        # @param DurationTime: <p>IP溯源开启持续时间，单位：秒。该字段为必填字段。</p>
        # @type DurationTime: Integer
        # @param IpTraceConfig: <p>IP溯源配置。该字段为必填字段。</p>
        # @type IpTraceConfig: :class:`Tencentcloud::Es.v20180416.models.IpTraceConfig`
        # @param FilterKibanaIp: <p>是否过滤kibana节点IP。</p>
        # @type FilterKibanaIp: Boolean

        attr_accessor :InstanceId, :OpenIpTrace, :DurationTime, :IpTraceConfig, :FilterKibanaIp

        def initialize(instanceid=nil, openiptrace=nil, durationtime=nil, iptraceconfig=nil, filterkibanaip=nil)
          @InstanceId = instanceid
          @OpenIpTrace = openiptrace
          @DurationTime = durationtime
          @IpTraceConfig = iptraceconfig
          @FilterKibanaIp = filterkibanaip
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @OpenIpTrace = params['OpenIpTrace']
          @DurationTime = params['DurationTime']
          unless params['IpTraceConfig'].nil?
            @IpTraceConfig = IpTraceConfig.new
            @IpTraceConfig.deserialize(params['IpTraceConfig'])
          end
          @FilterKibanaIp = params['FilterKibanaIp']
        end
      end

      # UpdateIpTraceStatus返回参数结构体
      class UpdateIpTraceStatusResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateJdk请求参数结构体
      class UpdateJdkRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ES实例ID
        # @type InstanceId: String
        # @param Jdk: Jdk类型，支持kona和oracle
        # @type Jdk: String
        # @param Gc: Gc类型，支持g1和cms
        # @type Gc: String
        # @param ForceRestart: 是否强制重启
        # @type ForceRestart: Boolean

        attr_accessor :InstanceId, :Jdk, :Gc, :ForceRestart

        def initialize(instanceid=nil, jdk=nil, gc=nil, forcerestart=nil)
          @InstanceId = instanceid
          @Jdk = jdk
          @Gc = gc
          @ForceRestart = forcerestart
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Jdk = params['Jdk']
          @Gc = params['Gc']
          @ForceRestart = params['ForceRestart']
        end
      end

      # UpdateJdk返回参数结构体
      class UpdateJdkResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateLogstashInstance请求参数结构体
      class UpdateLogstashInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param NodeNum: 实例节点数量
        # @type NodeNum: Integer
        # @param YMLConfig: 实例YML配置
        # @type YMLConfig: String
        # @param UserDnsIp: 客户自定义dns配置
        # @type UserDnsIp: String
        # @param BindedES: 实例绑定的ES集群信息
        # @type BindedES: :class:`Tencentcloud::Es.v20180416.models.LogstashBindedES`
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param ExtendedFiles: 扩展文件列表
        # @type ExtendedFiles: Array
        # @param NodeType: 实例规格
        # @type NodeType: String
        # @param DiskSize: 节点磁盘容量
        # @type DiskSize: Integer
        # @param OperationDuration: 可维护时间段
        # @type OperationDuration: :class:`Tencentcloud::Es.v20180416.models.OperationDurationUpdated`
        # @param MultiZoneInfo: 多可用区部署
        # @type MultiZoneInfo: Array

        attr_accessor :InstanceId, :NodeNum, :YMLConfig, :UserDnsIp, :BindedES, :InstanceName, :ExtendedFiles, :NodeType, :DiskSize, :OperationDuration, :MultiZoneInfo

        def initialize(instanceid=nil, nodenum=nil, ymlconfig=nil, userdnsip=nil, bindedes=nil, instancename=nil, extendedfiles=nil, nodetype=nil, disksize=nil, operationduration=nil, multizoneinfo=nil)
          @InstanceId = instanceid
          @NodeNum = nodenum
          @YMLConfig = ymlconfig
          @UserDnsIp = userdnsip
          @BindedES = bindedes
          @InstanceName = instancename
          @ExtendedFiles = extendedfiles
          @NodeType = nodetype
          @DiskSize = disksize
          @OperationDuration = operationduration
          @MultiZoneInfo = multizoneinfo
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @NodeNum = params['NodeNum']
          @YMLConfig = params['YMLConfig']
          @UserDnsIp = params['UserDnsIp']
          unless params['BindedES'].nil?
            @BindedES = LogstashBindedES.new
            @BindedES.deserialize(params['BindedES'])
          end
          @InstanceName = params['InstanceName']
          unless params['ExtendedFiles'].nil?
            @ExtendedFiles = []
            params['ExtendedFiles'].each do |i|
              logstashextendedfile_tmp = LogstashExtendedFile.new
              logstashextendedfile_tmp.deserialize(i)
              @ExtendedFiles << logstashextendedfile_tmp
            end
          end
          @NodeType = params['NodeType']
          @DiskSize = params['DiskSize']
          unless params['OperationDuration'].nil?
            @OperationDuration = OperationDurationUpdated.new
            @OperationDuration.deserialize(params['OperationDuration'])
          end
          unless params['MultiZoneInfo'].nil?
            @MultiZoneInfo = []
            params['MultiZoneInfo'].each do |i|
              zonedetail_tmp = ZoneDetail.new
              zonedetail_tmp.deserialize(i)
              @MultiZoneInfo << zonedetail_tmp
            end
          end
        end
      end

      # UpdateLogstashInstance返回参数结构体
      class UpdateLogstashInstanceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateLogstashPipelineDesc请求参数结构体
      class UpdateLogstashPipelineDescRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param PipelineId: 实例管道ID
        # @type PipelineId: String
        # @param PipelineDesc: 管道描述信息
        # @type PipelineDesc: String

        attr_accessor :InstanceId, :PipelineId, :PipelineDesc

        def initialize(instanceid=nil, pipelineid=nil, pipelinedesc=nil)
          @InstanceId = instanceid
          @PipelineId = pipelineid
          @PipelineDesc = pipelinedesc
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @PipelineId = params['PipelineId']
          @PipelineDesc = params['PipelineDesc']
        end
      end

      # UpdateLogstashPipelineDesc返回参数结构体
      class UpdateLogstashPipelineDescResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdatePlugins请求参数结构体
      class UpdatePluginsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstallPluginList: 需要安装的插件名列表
        # @type InstallPluginList: Array
        # @param RemovePluginList: 需要卸载的插件名列表
        # @type RemovePluginList: Array
        # @param ForceRestart: 是否强制重启，默认值false
        # @type ForceRestart: Boolean
        # @param ForceUpdate: 是否重新安装，默认值false
        # @type ForceUpdate: Boolean
        # @param PluginType: 0：系统插件
        # @type PluginType: Integer

        attr_accessor :InstanceId, :InstallPluginList, :RemovePluginList, :ForceRestart, :ForceUpdate, :PluginType

        def initialize(instanceid=nil, installpluginlist=nil, removepluginlist=nil, forcerestart=nil, forceupdate=nil, plugintype=nil)
          @InstanceId = instanceid
          @InstallPluginList = installpluginlist
          @RemovePluginList = removepluginlist
          @ForceRestart = forcerestart
          @ForceUpdate = forceupdate
          @PluginType = plugintype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstallPluginList = params['InstallPluginList']
          @RemovePluginList = params['RemovePluginList']
          @ForceRestart = params['ForceRestart']
          @ForceUpdate = params['ForceUpdate']
          @PluginType = params['PluginType']
        end
      end

      # UpdatePlugins返回参数结构体
      class UpdatePluginsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateRequestTargetNodeTypes请求参数结构体
      class UpdateRequestTargetNodeTypesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param TargetNodeTypes: 接收请求的目标节点类型列表
        # @type TargetNodeTypes: Array

        attr_accessor :InstanceId, :TargetNodeTypes

        def initialize(instanceid=nil, targetnodetypes=nil)
          @InstanceId = instanceid
          @TargetNodeTypes = targetnodetypes
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @TargetNodeTypes = params['TargetNodeTypes']
        end
      end

      # UpdateRequestTargetNodeTypes返回参数结构体
      class UpdateRequestTargetNodeTypesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateServerlessDi请求参数结构体
      class UpdateServerlessDiRequest < TencentCloud::Common::AbstractModel
        # @param DiId: 数据接入id
        # @type DiId: String
        # @param DiSourceCvm: 变更cvm数据源配置
        # @type DiSourceCvm: :class:`Tencentcloud::Es.v20180416.models.DiSourceCvm`
        # @param DiSourceTke: 变更tke数据源配置
        # @type DiSourceTke: :class:`Tencentcloud::Es.v20180416.models.DiSourceTke`
        # @param DiSinkServerless: 目的端serverless
        # @type DiSinkServerless: :class:`Tencentcloud::Es.v20180416.models.DiSinkServerless`
        # @param ServerlessId: 目的端serverless索引id
        # @type ServerlessId: String

        attr_accessor :DiId, :DiSourceCvm, :DiSourceTke, :DiSinkServerless, :ServerlessId

        def initialize(diid=nil, disourcecvm=nil, disourcetke=nil, disinkserverless=nil, serverlessid=nil)
          @DiId = diid
          @DiSourceCvm = disourcecvm
          @DiSourceTke = disourcetke
          @DiSinkServerless = disinkserverless
          @ServerlessId = serverlessid
        end

        def deserialize(params)
          @DiId = params['DiId']
          unless params['DiSourceCvm'].nil?
            @DiSourceCvm = DiSourceCvm.new
            @DiSourceCvm.deserialize(params['DiSourceCvm'])
          end
          unless params['DiSourceTke'].nil?
            @DiSourceTke = DiSourceTke.new
            @DiSourceTke.deserialize(params['DiSourceTke'])
          end
          unless params['DiSinkServerless'].nil?
            @DiSinkServerless = DiSinkServerless.new
            @DiSinkServerless.deserialize(params['DiSinkServerless'])
          end
          @ServerlessId = params['ServerlessId']
        end
      end

      # UpdateServerlessDi返回参数结构体
      class UpdateServerlessDiResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateServerlessInstance请求参数结构体
      class UpdateServerlessInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: Serveless实例ID
        # @type InstanceId: String
        # @param UpdateMetaJson: 更新的索引元数据JSON，如mappings、settings
        # @type UpdateMetaJson: String
        # @param Password: 实例访问密码
        # @type Password: String
        # @param KibanaPrivateAccess: 开启kibana内网访问，如OPEN、CLOSE
        # @type KibanaPrivateAccess: String
        # @param KibanaPublicAccess: 开启kibana外网访问，如OPEN、CLOSE
        # @type KibanaPublicAccess: String
        # @param KibanaPublicAcl: 访问控制列表
        # @type KibanaPublicAcl: :class:`Tencentcloud::Es.v20180416.models.KibanaPublicAcl`

        attr_accessor :InstanceId, :UpdateMetaJson, :Password, :KibanaPrivateAccess, :KibanaPublicAccess, :KibanaPublicAcl

        def initialize(instanceid=nil, updatemetajson=nil, password=nil, kibanaprivateaccess=nil, kibanapublicaccess=nil, kibanapublicacl=nil)
          @InstanceId = instanceid
          @UpdateMetaJson = updatemetajson
          @Password = password
          @KibanaPrivateAccess = kibanaprivateaccess
          @KibanaPublicAccess = kibanapublicaccess
          @KibanaPublicAcl = kibanapublicacl
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @UpdateMetaJson = params['UpdateMetaJson']
          @Password = params['Password']
          @KibanaPrivateAccess = params['KibanaPrivateAccess']
          @KibanaPublicAccess = params['KibanaPublicAccess']
          unless params['KibanaPublicAcl'].nil?
            @KibanaPublicAcl = KibanaPublicAcl.new
            @KibanaPublicAcl.deserialize(params['KibanaPublicAcl'])
          end
        end
      end

      # UpdateServerlessInstance返回参数结构体
      class UpdateServerlessInstanceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateServerlessSpace请求参数结构体
      class UpdateServerlessSpaceRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: Serveless索引空间ID
        # @type SpaceId: String
        # @param SpaceName: Serveless索引空间名
        # @type SpaceName: String
        # @param KibanaPrivateAccess: kibana内网开关
        # @type KibanaPrivateAccess: String
        # @param KibanaPublicAccess: kibana公网开关
        # @type KibanaPublicAccess: String
        # @param KibanaPublicAcl: kibana公网白名单
        # @type KibanaPublicAcl: :class:`Tencentcloud::Es.v20180416.models.EsAcl`

        attr_accessor :SpaceId, :SpaceName, :KibanaPrivateAccess, :KibanaPublicAccess, :KibanaPublicAcl

        def initialize(spaceid=nil, spacename=nil, kibanaprivateaccess=nil, kibanapublicaccess=nil, kibanapublicacl=nil)
          @SpaceId = spaceid
          @SpaceName = spacename
          @KibanaPrivateAccess = kibanaprivateaccess
          @KibanaPublicAccess = kibanapublicaccess
          @KibanaPublicAcl = kibanapublicacl
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @SpaceName = params['SpaceName']
          @KibanaPrivateAccess = params['KibanaPrivateAccess']
          @KibanaPublicAccess = params['KibanaPublicAccess']
          unless params['KibanaPublicAcl'].nil?
            @KibanaPublicAcl = EsAcl.new
            @KibanaPublicAcl.deserialize(params['KibanaPublicAcl'])
          end
        end
      end

      # UpdateServerlessSpace返回参数结构体
      class UpdateServerlessSpaceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpgradeInstance请求参数结构体
      class UpgradeInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param EsVersion: <p>目标ES版本，支持：”6.4.3“, &quot;6.8.2&quot;，&quot;7.5.1&quot;, &quot;7.10.1&quot;, &quot;7.14.2&quot;</p>
        # @type EsVersion: String
        # @param CheckOnly: <p>是否只做升级检查，默认值为false</p>
        # @type CheckOnly: Boolean
        # @param LicenseType: <p>目标商业特性版本：<li>oss 开源版</li><li>basic 基础版</li>当前仅在5.6.4升级6.x版本时使用，默认值为basic</p>
        # @type LicenseType: String
        # @param BasicSecurityType: <p>6.8（及以上版本）基础版是否开启xpack security认证<li>1：不开启</li><li>2：开启</li></p>
        # @type BasicSecurityType: Integer
        # @param UpgradeMode: <p>升级方式：<li>scale 蓝绿变更</li><li>restart 滚动重启</li>默认值为scale</p>
        # @type UpgradeMode: String
        # @param CosBackup: <p>升级版本前是否对集群进行备份，默认不备份</p>
        # @type CosBackup: Boolean
        # @param SkipCheckForceRestart: <p>滚动模式时，是否跳过检查，进行强制重启。默认值为false</p>
        # @type SkipCheckForceRestart: Boolean
        # @param CvmDelayOnlineTime: <p>cvm延迟上架参数</p>
        # @type CvmDelayOnlineTime: Integer
        # @param ShardAllocationConcurrents: <p>分片迁移并发数</p>
        # @type ShardAllocationConcurrents: Integer
        # @param ShardAllocationBytes: <p>分片迁移并发速度</p>
        # @type ShardAllocationBytes: Integer
        # @param EnableScheduleRecoverGroup: <p>是否开启置放群组异步任务</p>
        # @type EnableScheduleRecoverGroup: Boolean
        # @param EnableScheduleOperationDuration: <p>置放群组异步任务时间段</p>
        # @type EnableScheduleOperationDuration: :class:`Tencentcloud::Es.v20180416.models.EnableScheduleOperationDuration`
        # @param EnableGrayUpgrade: <p>是否启用灰度升级功能</p>
        # @type EnableGrayUpgrade: Boolean
        # @param AcceptUnhealthyRisk: <p>是否接受灰度流程导致集群不健康风险，如yellow状态</p>
        # @type AcceptUnhealthyRisk: Boolean

        attr_accessor :InstanceId, :EsVersion, :CheckOnly, :LicenseType, :BasicSecurityType, :UpgradeMode, :CosBackup, :SkipCheckForceRestart, :CvmDelayOnlineTime, :ShardAllocationConcurrents, :ShardAllocationBytes, :EnableScheduleRecoverGroup, :EnableScheduleOperationDuration, :EnableGrayUpgrade, :AcceptUnhealthyRisk

        def initialize(instanceid=nil, esversion=nil, checkonly=nil, licensetype=nil, basicsecuritytype=nil, upgrademode=nil, cosbackup=nil, skipcheckforcerestart=nil, cvmdelayonlinetime=nil, shardallocationconcurrents=nil, shardallocationbytes=nil, enableschedulerecovergroup=nil, enablescheduleoperationduration=nil, enablegrayupgrade=nil, acceptunhealthyrisk=nil)
          @InstanceId = instanceid
          @EsVersion = esversion
          @CheckOnly = checkonly
          @LicenseType = licensetype
          @BasicSecurityType = basicsecuritytype
          @UpgradeMode = upgrademode
          @CosBackup = cosbackup
          @SkipCheckForceRestart = skipcheckforcerestart
          @CvmDelayOnlineTime = cvmdelayonlinetime
          @ShardAllocationConcurrents = shardallocationconcurrents
          @ShardAllocationBytes = shardallocationbytes
          @EnableScheduleRecoverGroup = enableschedulerecovergroup
          @EnableScheduleOperationDuration = enablescheduleoperationduration
          @EnableGrayUpgrade = enablegrayupgrade
          @AcceptUnhealthyRisk = acceptunhealthyrisk
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @EsVersion = params['EsVersion']
          @CheckOnly = params['CheckOnly']
          @LicenseType = params['LicenseType']
          @BasicSecurityType = params['BasicSecurityType']
          @UpgradeMode = params['UpgradeMode']
          @CosBackup = params['CosBackup']
          @SkipCheckForceRestart = params['SkipCheckForceRestart']
          @CvmDelayOnlineTime = params['CvmDelayOnlineTime']
          @ShardAllocationConcurrents = params['ShardAllocationConcurrents']
          @ShardAllocationBytes = params['ShardAllocationBytes']
          @EnableScheduleRecoverGroup = params['EnableScheduleRecoverGroup']
          unless params['EnableScheduleOperationDuration'].nil?
            @EnableScheduleOperationDuration = EnableScheduleOperationDuration.new
            @EnableScheduleOperationDuration.deserialize(params['EnableScheduleOperationDuration'])
          end
          @EnableGrayUpgrade = params['EnableGrayUpgrade']
          @AcceptUnhealthyRisk = params['AcceptUnhealthyRisk']
        end
      end

      # UpgradeInstance返回参数结构体
      class UpgradeInstanceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpgradeLicense请求参数结构体
      class UpgradeLicenseRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param LicenseType: License类型<li>oss：开源版</li><li>basic：基础版</li><li>platinum：白金版</li>默认值platinum
        # @type LicenseType: String
        # @param AutoVoucher: 是否自动使用代金券<li>0：不自动使用</li><li>1：自动使用</li>默认值0
        # @type AutoVoucher: Integer
        # @param VoucherIds: 代金券ID列表（目前仅支持指定一张代金券）
        # @type VoucherIds: Array
        # @param BasicSecurityType: 6.8（及以上版本）基础版是否开启xpack security认证<li>1：不开启</li><li>2：开启</li><li>不传参时会默认维持原状，传参时需注意只能由不开启变为开启，无法由开启变为不开启</li>
        # @type BasicSecurityType: Integer
        # @param ForceRestart: 是否强制重启<li>true强制重启</li><li>false不强制重启</li> 默认值false
        # @type ForceRestart: Boolean

        attr_accessor :InstanceId, :LicenseType, :AutoVoucher, :VoucherIds, :BasicSecurityType, :ForceRestart

        def initialize(instanceid=nil, licensetype=nil, autovoucher=nil, voucherids=nil, basicsecuritytype=nil, forcerestart=nil)
          @InstanceId = instanceid
          @LicenseType = licensetype
          @AutoVoucher = autovoucher
          @VoucherIds = voucherids
          @BasicSecurityType = basicsecuritytype
          @ForceRestart = forcerestart
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LicenseType = params['LicenseType']
          @AutoVoucher = params['AutoVoucher']
          @VoucherIds = params['VoucherIds']
          @BasicSecurityType = params['BasicSecurityType']
          @ForceRestart = params['ForceRestart']
        end
      end

      # UpgradeLicense返回参数结构体
      class UpgradeLicenseResponse < TencentCloud::Common::AbstractModel
        # @param DealName: 订单号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealName, :RequestId

        def initialize(dealname=nil, requestid=nil)
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # vpc信息
      class VpcInfo < TencentCloud::Common::AbstractModel
        # @param VpcId: vpcId信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: SubnetId信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param VpcUid: VpcUid信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcUid: Integer
        # @param SubnetUid: SubnetUid 信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetUid: Integer
        # @param AvailableIpAddressCount: 可用ip数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AvailableIpAddressCount: Integer

        attr_accessor :VpcId, :SubnetId, :VpcUid, :SubnetUid, :AvailableIpAddressCount

        def initialize(vpcid=nil, subnetid=nil, vpcuid=nil, subnetuid=nil, availableipaddresscount=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @VpcUid = vpcuid
          @SubnetUid = subnetuid
          @AvailableIpAddressCount = availableipaddresscount
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @VpcUid = params['VpcUid']
          @SubnetUid = params['SubnetUid']
          @AvailableIpAddressCount = params['AvailableIpAddressCount']
        end
      end

      # 可视化节点配置
      class WebNodeTypeInfo < TencentCloud::Common::AbstractModel
        # @param NodeNum: 可视化节点个数，固定为1
        # @type NodeNum: Integer
        # @param NodeType: 可视化节点规格
        # @type NodeType: String

        attr_accessor :NodeNum, :NodeType

        def initialize(nodenum=nil, nodetype=nil)
          @NodeNum = nodenum
          @NodeType = nodetype
        end

        def deserialize(params)
          @NodeNum = params['NodeNum']
          @NodeType = params['NodeType']
        end
      end

      # 多可用区部署时可用区的详细信息
      class ZoneDetail < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param Hidden: 是否为隐藏可用区
        # @type Hidden: Boolean

        attr_accessor :Zone, :SubnetId, :Hidden

        def initialize(zone=nil, subnetid=nil, hidden=nil)
          @Zone = zone
          @SubnetId = subnetid
          @Hidden = hidden
        end

        def deserialize(params)
          @Zone = params['Zone']
          @SubnetId = params['SubnetId']
          @Hidden = params['Hidden']
        end
      end

      # 可用区资源描述
      class ZoneResource < TencentCloud::Common::AbstractModel
        # @param ZoneName: 可用区名称
        # @type ZoneName: String
        # @param Available: 是否可售
        # @type Available: Boolean
        # @param NodeTypeList: 节点规格资源列表
        # @type NodeTypeList: Array
        # @param AvailNodeFamilies: 可用节点机型族列表
        # @type AvailNodeFamilies: Array

        attr_accessor :ZoneName, :Available, :NodeTypeList, :AvailNodeFamilies

        def initialize(zonename=nil, available=nil, nodetypelist=nil, availnodefamilies=nil)
          @ZoneName = zonename
          @Available = available
          @NodeTypeList = nodetypelist
          @AvailNodeFamilies = availnodefamilies
        end

        def deserialize(params)
          @ZoneName = params['ZoneName']
          @Available = params['Available']
          unless params['NodeTypeList'].nil?
            @NodeTypeList = []
            params['NodeTypeList'].each do |i|
              nodetyperesource_tmp = NodeTypeResource.new
              nodetyperesource_tmp.deserialize(i)
              @NodeTypeList << nodetyperesource_tmp
            end
          end
          @AvailNodeFamilies = params['AvailNodeFamilies']
        end
      end

    end
  end
end

