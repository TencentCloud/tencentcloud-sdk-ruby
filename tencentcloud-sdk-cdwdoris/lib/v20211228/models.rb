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
  module Cdwdoris
    module V20211228
      # ActionAlterUser请求参数结构体
      class ActionAlterUserRequest < TencentCloud::Common::AbstractModel
        # @param UserInfo: 用户信息
        # @type UserInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.UserInfo`
        # @param ApiType: api接口类型
        # @type ApiType: String
        # @param UserPrivilege: 用户权限类型 0:普通用户 1:管理员
        # @type UserPrivilege: Integer
        # @param ComputeGroups: 计算组列表
        # @type ComputeGroups: Array
        # @param InstanceId: 集群ID
        # @type InstanceId: String

        attr_accessor :UserInfo, :ApiType, :UserPrivilege, :ComputeGroups, :InstanceId

        def initialize(userinfo=nil, apitype=nil, userprivilege=nil, computegroups=nil, instanceid=nil)
          @UserInfo = userinfo
          @ApiType = apitype
          @UserPrivilege = userprivilege
          @ComputeGroups = computegroups
          @InstanceId = instanceid
        end

        def deserialize(params)
          unless params['UserInfo'].nil?
            @UserInfo = UserInfo.new
            @UserInfo.deserialize(params['UserInfo'])
          end
          @ApiType = params['ApiType']
          @UserPrivilege = params['UserPrivilege']
          @ComputeGroups = params['ComputeGroups']
          @InstanceId = params['InstanceId']
        end
      end

      # ActionAlterUser返回参数结构体
      class ActionAlterUserResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 集群内节点的规格磁盘规格描述
      class AttachCBSSpec < TencentCloud::Common::AbstractModel
        # @param DiskType: 节点磁盘类型，例如“CLOUD_SSD”\"CLOUD_PREMIUM"
        # @type DiskType: String
        # @param DiskSize: 磁盘容量，单位G
        # @type DiskSize: Integer
        # @param DiskCount: 磁盘总数
        # @type DiskCount: Integer
        # @param DiskDesc: 描述
        # @type DiskDesc: String

        attr_accessor :DiskType, :DiskSize, :DiskCount, :DiskDesc

        def initialize(disktype=nil, disksize=nil, diskcount=nil, diskdesc=nil)
          @DiskType = disktype
          @DiskSize = disksize
          @DiskCount = diskcount
          @DiskDesc = diskdesc
        end

        def deserialize(params)
          @DiskType = params['DiskType']
          @DiskSize = params['DiskSize']
          @DiskCount = params['DiskCount']
          @DiskDesc = params['DiskDesc']
        end
      end

      # 备份实例详情
      class BackUpJobDisplay < TencentCloud::Common::AbstractModel
        # @param JobId: <p>备份实例id</p>
        # @type JobId: Integer
        # @param Snapshot: <p>备份实例名</p>
        # @type Snapshot: String
        # @param BackUpSize: <p>备份数据量</p>
        # @type BackUpSize: Integer
        # @param BackUpSingleSize: <p>备份单副本数据量</p>
        # @type BackUpSingleSize: Integer
        # @param BackUpTime: <p>实例创建时间</p>
        # @type BackUpTime: String
        # @param ExpireTime: <p>实例过期时间</p>
        # @type ExpireTime: String
        # @param JobStatus: <p>实例状态</p>
        # @type JobStatus: String
        # @param BackupType: <p>0为默认。1时是对远端的doris进行备份，不周期，一次性</p>
        # @type BackupType: Integer
        # @param BackupTimeType: <p>0为默认。1时是立即备份。2时是迁移</p>
        # @type BackupTimeType: Integer
        # @param DorisSourceInfo: <p>远端doris的连接信息</p>
        # @type DorisSourceInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.DorisSourceInfo`
        # @param JobStatusNum: <p>实例状态对应的数值</p>
        # @type JobStatusNum: Integer
        # @param BackupCosInfo: <p>备份实例中关于cos的信息</p>
        # @type BackupCosInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.BackupCosInfo`
        # @param IsUserDefineBucket: <p>是否使用的自定义桶</p>
        # @type IsUserDefineBucket: Boolean
        # @param ErrorReason: <p>错误原因</p>
        # @type ErrorReason: String
        # @param SnapshotRemainPolicy: <p>快照保留策略</p>
        # @type SnapshotRemainPolicy: :class:`Tencentcloud::Cdwdoris.v20211228.models.SnapshotRemainPolicy`
        # @param IsolationCount: <p>隔离次数</p>
        # @type IsolationCount: Integer
        # @param EnableSecurityLock: <p>是否开启安全锁</p>
        # @type EnableSecurityLock: Integer
        # @param GracePeriod: <p>宽限期天数</p>
        # @type GracePeriod: Integer
        # @param GraceStartTime: <p>宽限期开始时间</p>
        # @type GraceStartTime: String
        # @param IsWithinGracePeriod: <p>是否在宽限期内</p>
        # @type IsWithinGracePeriod: Boolean
        # @param UseManagedBucket: <p>是否使用托管桶</p>
        # @type UseManagedBucket: Boolean
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param InstanceStatus: <p>实例状态</p>
        # @type InstanceStatus: String
        # @param InstanceStatusDesc: <p>实例状态描述</p>
        # @type InstanceStatusDesc: String
        # @param DataRemoteRegion: <p>备份远程桶地域</p>
        # @type DataRemoteRegion: String
        # @param BucketEncryption: <p>桶加密状态信息</p>
        # @type BucketEncryption: :class:`Tencentcloud::Cdwdoris.v20211228.models.BucketEncryptionInfo`
        # @param Encryption: <p>备份任务创建时记录的加密类型：SSE-COS/SSE-KMS/disabled</p>
        # @type Encryption: String
        # @param EncryptionEnabled: <p>是否开通加密存储：0-未开通，1-已开通</p>
        # @type EncryptionEnabled: Boolean
        # @param ScheduleId: <p>任务调度id</p>
        # @type ScheduleId: Integer
        # @param TotalTasks: <p>总任务数（库数）</p>
        # @type TotalTasks: Integer
        # @param CompletedTasks: <p>已完成任务数</p>
        # @type CompletedTasks: Integer
        # @param FailedTasks: <p>失败任务数</p>
        # @type FailedTasks: Integer
        # @param BackupProgress: <p>备份进度描述，如 3/5</p>
        # @type BackupProgress: String

        attr_accessor :JobId, :Snapshot, :BackUpSize, :BackUpSingleSize, :BackUpTime, :ExpireTime, :JobStatus, :BackupType, :BackupTimeType, :DorisSourceInfo, :JobStatusNum, :BackupCosInfo, :IsUserDefineBucket, :ErrorReason, :SnapshotRemainPolicy, :IsolationCount, :EnableSecurityLock, :GracePeriod, :GraceStartTime, :IsWithinGracePeriod, :UseManagedBucket, :InstanceId, :InstanceName, :InstanceStatus, :InstanceStatusDesc, :DataRemoteRegion, :BucketEncryption, :Encryption, :EncryptionEnabled, :ScheduleId, :TotalTasks, :CompletedTasks, :FailedTasks, :BackupProgress

        def initialize(jobid=nil, snapshot=nil, backupsize=nil, backupsinglesize=nil, backuptime=nil, expiretime=nil, jobstatus=nil, backuptype=nil, backuptimetype=nil, dorissourceinfo=nil, jobstatusnum=nil, backupcosinfo=nil, isuserdefinebucket=nil, errorreason=nil, snapshotremainpolicy=nil, isolationcount=nil, enablesecuritylock=nil, graceperiod=nil, gracestarttime=nil, iswithingraceperiod=nil, usemanagedbucket=nil, instanceid=nil, instancename=nil, instancestatus=nil, instancestatusdesc=nil, dataremoteregion=nil, bucketencryption=nil, encryption=nil, encryptionenabled=nil, scheduleid=nil, totaltasks=nil, completedtasks=nil, failedtasks=nil, backupprogress=nil)
          @JobId = jobid
          @Snapshot = snapshot
          @BackUpSize = backupsize
          @BackUpSingleSize = backupsinglesize
          @BackUpTime = backuptime
          @ExpireTime = expiretime
          @JobStatus = jobstatus
          @BackupType = backuptype
          @BackupTimeType = backuptimetype
          @DorisSourceInfo = dorissourceinfo
          @JobStatusNum = jobstatusnum
          @BackupCosInfo = backupcosinfo
          @IsUserDefineBucket = isuserdefinebucket
          @ErrorReason = errorreason
          @SnapshotRemainPolicy = snapshotremainpolicy
          @IsolationCount = isolationcount
          @EnableSecurityLock = enablesecuritylock
          @GracePeriod = graceperiod
          @GraceStartTime = gracestarttime
          @IsWithinGracePeriod = iswithingraceperiod
          @UseManagedBucket = usemanagedbucket
          @InstanceId = instanceid
          @InstanceName = instancename
          @InstanceStatus = instancestatus
          @InstanceStatusDesc = instancestatusdesc
          @DataRemoteRegion = dataremoteregion
          @BucketEncryption = bucketencryption
          @Encryption = encryption
          @EncryptionEnabled = encryptionenabled
          @ScheduleId = scheduleid
          @TotalTasks = totaltasks
          @CompletedTasks = completedtasks
          @FailedTasks = failedtasks
          @BackupProgress = backupprogress
        end

        def deserialize(params)
          @JobId = params['JobId']
          @Snapshot = params['Snapshot']
          @BackUpSize = params['BackUpSize']
          @BackUpSingleSize = params['BackUpSingleSize']
          @BackUpTime = params['BackUpTime']
          @ExpireTime = params['ExpireTime']
          @JobStatus = params['JobStatus']
          @BackupType = params['BackupType']
          @BackupTimeType = params['BackupTimeType']
          unless params['DorisSourceInfo'].nil?
            @DorisSourceInfo = DorisSourceInfo.new
            @DorisSourceInfo.deserialize(params['DorisSourceInfo'])
          end
          @JobStatusNum = params['JobStatusNum']
          unless params['BackupCosInfo'].nil?
            @BackupCosInfo = BackupCosInfo.new
            @BackupCosInfo.deserialize(params['BackupCosInfo'])
          end
          @IsUserDefineBucket = params['IsUserDefineBucket']
          @ErrorReason = params['ErrorReason']
          unless params['SnapshotRemainPolicy'].nil?
            @SnapshotRemainPolicy = SnapshotRemainPolicy.new
            @SnapshotRemainPolicy.deserialize(params['SnapshotRemainPolicy'])
          end
          @IsolationCount = params['IsolationCount']
          @EnableSecurityLock = params['EnableSecurityLock']
          @GracePeriod = params['GracePeriod']
          @GraceStartTime = params['GraceStartTime']
          @IsWithinGracePeriod = params['IsWithinGracePeriod']
          @UseManagedBucket = params['UseManagedBucket']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @InstanceStatus = params['InstanceStatus']
          @InstanceStatusDesc = params['InstanceStatusDesc']
          @DataRemoteRegion = params['DataRemoteRegion']
          unless params['BucketEncryption'].nil?
            @BucketEncryption = BucketEncryptionInfo.new
            @BucketEncryption.deserialize(params['BucketEncryption'])
          end
          @Encryption = params['Encryption']
          @EncryptionEnabled = params['EncryptionEnabled']
          @ScheduleId = params['ScheduleId']
          @TotalTasks = params['TotalTasks']
          @CompletedTasks = params['CompletedTasks']
          @FailedTasks = params['FailedTasks']
          @BackupProgress = params['BackupProgress']
        end
      end

      # 备份实例中关于cos的信息
      class BackupCosInfo < TencentCloud::Common::AbstractModel
        # @param CosBucket: 备份文件所在的cos桶
        # @type CosBucket: String
        # @param CosPath: 备份文件所在的完整cos路径
        # @type CosPath: String
        # @param SnapShotPath: 备份文件名称
        # @type SnapShotPath: String
        # @param Region: cos桶所在地域
        # @type Region: String

        attr_accessor :CosBucket, :CosPath, :SnapShotPath, :Region

        def initialize(cosbucket=nil, cospath=nil, snapshotpath=nil, region=nil)
          @CosBucket = cosbucket
          @CosPath = cospath
          @SnapShotPath = snapshotpath
          @Region = region
        end

        def deserialize(params)
          @CosBucket = params['CosBucket']
          @CosPath = params['CosPath']
          @SnapShotPath = params['SnapShotPath']
          @Region = params['Region']
        end
      end

      # 备份、迁移任务信息
      class BackupScheduleInfo < TencentCloud::Common::AbstractModel
        # @param BackupType: <p>迁移类型：<br>1-远端集群迁移；2-COS迁移</p>
        # @type BackupType: Integer
        # @param ExistCount: <p>当前任务现存实例数</p>
        # @type ExistCount: Integer
        # @param CosSourceInfo: <p>cos信息</p>
        # @type CosSourceInfo: String
        # @param DorisSourceInfo: <p>doris信息</p>
        # @type DorisSourceInfo: String
        # @param RestoreType: <p>恢复类型</p>
        # @type RestoreType: Integer
        # @param SnapshotRemainPolicy: <p>快照保留策略</p>
        # @type SnapshotRemainPolicy: :class:`Tencentcloud::Cdwdoris.v20211228.models.SnapshotRemainPolicy`
        # @param DataRemoteRegion: <p>远程备份地域</p>
        # @type DataRemoteRegion: String
        # @param IsWithinGracePeriod: <p>是否在宽限期内</p>
        # @type IsWithinGracePeriod: Boolean
        # @param GracePeriod: <p>宽限期（天数）</p>
        # @type GracePeriod: Integer
        # @param GraceStartTime: <p>宽限开始时间</p>
        # @type GraceStartTime: String
        # @param BucketType: <p>托管桶类型：standard-标准，多可用区-MAZ</p>
        # @type BucketType: String
        # @param EnableSecurityLock: <p>是否开启安全锁：0-未开启，1-已开启</p>
        # @type EnableSecurityLock: Integer
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名</p>
        # @type InstanceName: String
        # @param InstanceStatus: <p>实例状态</p>
        # @type InstanceStatus: String
        # @param InstanceStatusDesc: <p>实例状态描述</p>
        # @type InstanceStatusDesc: String
        # @param BucketEncryption: <p>桶加密状态信息</p>
        # @type BucketEncryption: :class:`Tencentcloud::Cdwdoris.v20211228.models.BucketEncryptionInfo`

        attr_accessor :BackupType, :ExistCount, :CosSourceInfo, :DorisSourceInfo, :RestoreType, :SnapshotRemainPolicy, :DataRemoteRegion, :IsWithinGracePeriod, :GracePeriod, :GraceStartTime, :BucketType, :EnableSecurityLock, :InstanceId, :InstanceName, :InstanceStatus, :InstanceStatusDesc, :BucketEncryption

        def initialize(backuptype=nil, existcount=nil, cossourceinfo=nil, dorissourceinfo=nil, restoretype=nil, snapshotremainpolicy=nil, dataremoteregion=nil, iswithingraceperiod=nil, graceperiod=nil, gracestarttime=nil, buckettype=nil, enablesecuritylock=nil, instanceid=nil, instancename=nil, instancestatus=nil, instancestatusdesc=nil, bucketencryption=nil)
          @BackupType = backuptype
          @ExistCount = existcount
          @CosSourceInfo = cossourceinfo
          @DorisSourceInfo = dorissourceinfo
          @RestoreType = restoretype
          @SnapshotRemainPolicy = snapshotremainpolicy
          @DataRemoteRegion = dataremoteregion
          @IsWithinGracePeriod = iswithingraceperiod
          @GracePeriod = graceperiod
          @GraceStartTime = gracestarttime
          @BucketType = buckettype
          @EnableSecurityLock = enablesecuritylock
          @InstanceId = instanceid
          @InstanceName = instancename
          @InstanceStatus = instancestatus
          @InstanceStatusDesc = instancestatusdesc
          @BucketEncryption = bucketencryption
        end

        def deserialize(params)
          @BackupType = params['BackupType']
          @ExistCount = params['ExistCount']
          @CosSourceInfo = params['CosSourceInfo']
          @DorisSourceInfo = params['DorisSourceInfo']
          @RestoreType = params['RestoreType']
          unless params['SnapshotRemainPolicy'].nil?
            @SnapshotRemainPolicy = SnapshotRemainPolicy.new
            @SnapshotRemainPolicy.deserialize(params['SnapshotRemainPolicy'])
          end
          @DataRemoteRegion = params['DataRemoteRegion']
          @IsWithinGracePeriod = params['IsWithinGracePeriod']
          @GracePeriod = params['GracePeriod']
          @GraceStartTime = params['GraceStartTime']
          @BucketType = params['BucketType']
          @EnableSecurityLock = params['EnableSecurityLock']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @InstanceStatus = params['InstanceStatus']
          @InstanceStatusDesc = params['InstanceStatusDesc']
          unless params['BucketEncryption'].nil?
            @BucketEncryption = BucketEncryptionInfo.new
            @BucketEncryption.deserialize(params['BucketEncryption'])
          end
        end
      end

      # 备份任务的进度详情
      class BackupStatus < TencentCloud::Common::AbstractModel
        # @param JobId: 备份任务id
        # @type JobId: Integer
        # @param SnapshotName: 快照名称
        # @type SnapshotName: String
        # @param DbName: 库名
        # @type DbName: String
        # @param State: 状态
        # @type State: String
        # @param BackupObjects: 备份对象
        # @type BackupObjects: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param SnapshotFinishedTime: 快照结束时间
        # @type SnapshotFinishedTime: String
        # @param UploadFinishedTime: 上传结束时间
        # @type UploadFinishedTime: String
        # @param FinishedTime: 结束时间
        # @type FinishedTime: String
        # @param UnfinishedTasks: 未完成任务
        # @type UnfinishedTasks: String
        # @param Progress: 进度
        # @type Progress: String
        # @param TaskErrMsg: 错误信息
        # @type TaskErrMsg: String
        # @param Status: 状态
        # @type Status: String
        # @param Timeout: 超时信息
        # @type Timeout: Integer
        # @param BackupJobId: 备份实例id
        # @type BackupJobId: Integer
        # @param TaskId: 实例对应Snapshot的id
        # @type TaskId: Integer
        # @param UploadBytes: 上传大小
        # @type UploadBytes: Integer

        attr_accessor :JobId, :SnapshotName, :DbName, :State, :BackupObjects, :CreateTime, :SnapshotFinishedTime, :UploadFinishedTime, :FinishedTime, :UnfinishedTasks, :Progress, :TaskErrMsg, :Status, :Timeout, :BackupJobId, :TaskId, :UploadBytes

        def initialize(jobid=nil, snapshotname=nil, dbname=nil, state=nil, backupobjects=nil, createtime=nil, snapshotfinishedtime=nil, uploadfinishedtime=nil, finishedtime=nil, unfinishedtasks=nil, progress=nil, taskerrmsg=nil, status=nil, timeout=nil, backupjobid=nil, taskid=nil, uploadbytes=nil)
          @JobId = jobid
          @SnapshotName = snapshotname
          @DbName = dbname
          @State = state
          @BackupObjects = backupobjects
          @CreateTime = createtime
          @SnapshotFinishedTime = snapshotfinishedtime
          @UploadFinishedTime = uploadfinishedtime
          @FinishedTime = finishedtime
          @UnfinishedTasks = unfinishedtasks
          @Progress = progress
          @TaskErrMsg = taskerrmsg
          @Status = status
          @Timeout = timeout
          @BackupJobId = backupjobid
          @TaskId = taskid
          @UploadBytes = uploadbytes
        end

        def deserialize(params)
          @JobId = params['JobId']
          @SnapshotName = params['SnapshotName']
          @DbName = params['DbName']
          @State = params['State']
          @BackupObjects = params['BackupObjects']
          @CreateTime = params['CreateTime']
          @SnapshotFinishedTime = params['SnapshotFinishedTime']
          @UploadFinishedTime = params['UploadFinishedTime']
          @FinishedTime = params['FinishedTime']
          @UnfinishedTasks = params['UnfinishedTasks']
          @Progress = params['Progress']
          @TaskErrMsg = params['TaskErrMsg']
          @Status = params['Status']
          @Timeout = params['Timeout']
          @BackupJobId = params['BackupJobId']
          @TaskId = params['TaskId']
          @UploadBytes = params['UploadBytes']
        end
      end

      # 备份表信息
      class BackupTableContent < TencentCloud::Common::AbstractModel
        # @param Database: 数据库
        # @type Database: String
        # @param Table: 表
        # @type Table: String
        # @param TotalBytes: 表总字节数
        # @type TotalBytes: Integer
        # @param SingleReplicaBytes: 表单个副本的大小
        # @type SingleReplicaBytes: String
        # @param BackupStatus: 备份状态
        # @type BackupStatus: Integer
        # @param BackupErrorMsg: 备份的错误信息
        # @type BackupErrorMsg: String
        # @param IsOpenCoolDown: 该库表是否绑定降冷策略
        # @type IsOpenCoolDown: Boolean

        attr_accessor :Database, :Table, :TotalBytes, :SingleReplicaBytes, :BackupStatus, :BackupErrorMsg, :IsOpenCoolDown

        def initialize(database=nil, table=nil, totalbytes=nil, singlereplicabytes=nil, backupstatus=nil, backuperrormsg=nil, isopencooldown=nil)
          @Database = database
          @Table = table
          @TotalBytes = totalbytes
          @SingleReplicaBytes = singlereplicabytes
          @BackupStatus = backupstatus
          @BackupErrorMsg = backuperrormsg
          @IsOpenCoolDown = isopencooldown
        end

        def deserialize(params)
          @Database = params['Database']
          @Table = params['Table']
          @TotalBytes = params['TotalBytes']
          @SingleReplicaBytes = params['SingleReplicaBytes']
          @BackupStatus = params['BackupStatus']
          @BackupErrorMsg = params['BackupErrorMsg']
          @IsOpenCoolDown = params['IsOpenCoolDown']
        end
      end

      # 资源组绑定的用户信息，需要username和host信息进行授权
      class BindUser < TencentCloud::Common::AbstractModel
        # @param UserName: 用户名
        # @type UserName: String
        # @param Host: 主机信息
        # @type Host: String

        attr_accessor :UserName, :Host

        def initialize(username=nil, host=nil)
          @UserName = username
          @Host = host
        end

        def deserialize(params)
          @UserName = params['UserName']
          @Host = params['Host']
        end
      end

      # 桶加密状态信息
      class BucketEncryptionInfo < TencentCloud::Common::AbstractModel
        # @param IsEncrypted: 是否已加密
        # @type IsEncrypted: Boolean
        # @param EncryptionType: 加密类型：SSE-COS/SSE-KMS/disabled
        # @type EncryptionType: String
        # @param LastOperation: 最后操作类型：enable/disable
        # @type LastOperation: String
        # @param LastUpdateTime: 最后更新时间
        # @type LastUpdateTime: String

        attr_accessor :IsEncrypted, :EncryptionType, :LastOperation, :LastUpdateTime

        def initialize(isencrypted=nil, encryptiontype=nil, lastoperation=nil, lastupdatetime=nil)
          @IsEncrypted = isencrypted
          @EncryptionType = encryptiontype
          @LastOperation = lastoperation
          @LastUpdateTime = lastupdatetime
        end

        def deserialize(params)
          @IsEncrypted = params['IsEncrypted']
          @EncryptionType = params['EncryptionType']
          @LastOperation = params['LastOperation']
          @LastUpdateTime = params['LastUpdateTime']
        end
      end

      # CancelBackupJob请求参数结构体
      class CancelBackupJobRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param BackUpJobId: 需要取消的备份实例id
        # @type BackUpJobId: Integer

        attr_accessor :InstanceId, :BackUpJobId

        def initialize(instanceid=nil, backupjobid=nil)
          @InstanceId = instanceid
          @BackUpJobId = backupjobid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackUpJobId = params['BackUpJobId']
        end
      end

      # CancelBackupJob返回参数结构体
      class CancelBackupJobResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 集群计费相关信息
      class ChargeProperties < TencentCloud::Common::AbstractModel
        # @param ChargeType: 计费类型，“PREPAID” 预付费，“POSTPAID_BY_HOUR” 后付费
        # @type ChargeType: String
        # @param RenewFlag: 是否自动续费，1表示自动续费开启
        # @type RenewFlag: Integer
        # @param TimeSpan: 计费时间长度
        # @type TimeSpan: Integer
        # @param TimeUnit: 计费时间单位，“m”表示月等
        # @type TimeUnit: String

        attr_accessor :ChargeType, :RenewFlag, :TimeSpan, :TimeUnit

        def initialize(chargetype=nil, renewflag=nil, timespan=nil, timeunit=nil)
          @ChargeType = chargetype
          @RenewFlag = renewflag
          @TimeSpan = timespan
          @TimeUnit = timeunit
        end

        def deserialize(params)
          @ChargeType = params['ChargeType']
          @RenewFlag = params['RenewFlag']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
        end
      end

      # CheckCoolDownWorkingVariableConfigCorrect请求参数结构体
      class CheckCoolDownWorkingVariableConfigCorrectRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # CheckCoolDownWorkingVariableConfigCorrect返回参数结构体
      class CheckCoolDownWorkingVariableConfigCorrectResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 集群的配置文件的修改历史
      class ClusterConfigsHistory < TencentCloud::Common::AbstractModel
        # @param ComputeGroupId: 计算组id
        # @type ComputeGroupId: String
        # @param FileName: 配置文件名称
        # @type FileName: String
        # @param NewConfValue: 修改后的配置文件内容，base64编码
        # @type NewConfValue: String
        # @param OldConfValue: 修改前的配置文件内容，base64编码
        # @type OldConfValue: String
        # @param Remark: 修改原因
        # @type Remark: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String
        # @param UserUin: 修改子账号id
        # @type UserUin: String

        attr_accessor :ComputeGroupId, :FileName, :NewConfValue, :OldConfValue, :Remark, :ModifyTime, :UserUin

        def initialize(computegroupid=nil, filename=nil, newconfvalue=nil, oldconfvalue=nil, remark=nil, modifytime=nil, useruin=nil)
          @ComputeGroupId = computegroupid
          @FileName = filename
          @NewConfValue = newconfvalue
          @OldConfValue = oldconfvalue
          @Remark = remark
          @ModifyTime = modifytime
          @UserUin = useruin
        end

        def deserialize(params)
          @ComputeGroupId = params['ComputeGroupId']
          @FileName = params['FileName']
          @NewConfValue = params['NewConfValue']
          @OldConfValue = params['OldConfValue']
          @Remark = params['Remark']
          @ModifyTime = params['ModifyTime']
          @UserUin = params['UserUin']
        end
      end

      # 用于返回XML格式的配置文件和内容以及其他配置文件有关的信息
      class ClusterConfigsInfoFromEMR < TencentCloud::Common::AbstractModel
        # @param ComputeGroupId: 计算组id
        # @type ComputeGroupId: String
        # @param FileName: 配置文件名称
        # @type FileName: String
        # @param FileConf: 配置文件对应的相关属性信息
        # @type FileConf: String
        # @param KeyConf: 配置文件对应的其他属性信息
        # @type KeyConf: String
        # @param OriParam: 配置文件的内容，base64编码
        # @type OriParam: String
        # @param NeedRestart: 用于表示当前配置文件是不是有过修改后没有重启，提醒用户需要重启
        # @type NeedRestart: Integer
        # @param FilePath: 配置文件路径
        # @type FilePath: String
        # @param FileKeyValues: 配置文件kv值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileKeyValues: String
        # @param FileKeyValuesNew: 配置文件kv值
        # @type FileKeyValuesNew: Array

        attr_accessor :ComputeGroupId, :FileName, :FileConf, :KeyConf, :OriParam, :NeedRestart, :FilePath, :FileKeyValues, :FileKeyValuesNew
        extend Gem::Deprecate
        deprecate :FileKeyValues, :none, 2026, 12
        deprecate :FileKeyValues=, :none, 2026, 12

        def initialize(computegroupid=nil, filename=nil, fileconf=nil, keyconf=nil, oriparam=nil, needrestart=nil, filepath=nil, filekeyvalues=nil, filekeyvaluesnew=nil)
          @ComputeGroupId = computegroupid
          @FileName = filename
          @FileConf = fileconf
          @KeyConf = keyconf
          @OriParam = oriparam
          @NeedRestart = needrestart
          @FilePath = filepath
          @FileKeyValues = filekeyvalues
          @FileKeyValuesNew = filekeyvaluesnew
        end

        def deserialize(params)
          @ComputeGroupId = params['ComputeGroupId']
          @FileName = params['FileName']
          @FileConf = params['FileConf']
          @KeyConf = params['KeyConf']
          @OriParam = params['OriParam']
          @NeedRestart = params['NeedRestart']
          @FilePath = params['FilePath']
          @FileKeyValues = params['FileKeyValues']
          unless params['FileKeyValuesNew'].nil?
            @FileKeyValuesNew = []
            params['FileKeyValuesNew'].each do |i|
              configkeyvalue_tmp = ConfigKeyValue.new
              configkeyvalue_tmp.deserialize(i)
              @FileKeyValuesNew << configkeyvalue_tmp
            end
          end
        end
      end

      # 返回配置的文件内容（key-value）
      class ConfigKeyValue < TencentCloud::Common::AbstractModel
        # @param KeyName: key
        # @type KeyName: String
        # @param Value: 值
        # @type Value: String
        # @param Message: 备注
        # @type Message: String
        # @param Display: 1-只读，2-可修改但不可删除，3-可删除
        # @type Display: Integer
        # @param SupportHotUpdate: 0不支持 1支持热更新
        # @type SupportHotUpdate: Integer

        attr_accessor :KeyName, :Value, :Message, :Display, :SupportHotUpdate

        def initialize(keyname=nil, value=nil, message=nil, display=nil, supporthotupdate=nil)
          @KeyName = keyname
          @Value = value
          @Message = message
          @Display = display
          @SupportHotUpdate = supporthotupdate
        end

        def deserialize(params)
          @KeyName = params['KeyName']
          @Value = params['Value']
          @Message = params['Message']
          @Display = params['Display']
          @SupportHotUpdate = params['SupportHotUpdate']
        end
      end

      # 配置文件修改信息
      class ConfigSubmitContext < TencentCloud::Common::AbstractModel
        # @param FileName: 配置文件名称
        # @type FileName: String
        # @param NewConfValue: 配置文件新内容，base64编码
        # @type NewConfValue: String
        # @param OldConfValue: 配置文件旧内容，base64编码
        # @type OldConfValue: String
        # @param FilePath: 文件路径
        # @type FilePath: String

        attr_accessor :FileName, :NewConfValue, :OldConfValue, :FilePath

        def initialize(filename=nil, newconfvalue=nil, oldconfvalue=nil, filepath=nil)
          @FileName = filename
          @NewConfValue = newconfvalue
          @OldConfValue = oldconfvalue
          @FilePath = filepath
        end

        def deserialize(params)
          @FileName = params['FileName']
          @NewConfValue = params['NewConfValue']
          @OldConfValue = params['OldConfValue']
          @FilePath = params['FilePath']
        end
      end

      # 冷热分层backend节点信息
      class CoolDownBackend < TencentCloud::Common::AbstractModel
        # @param Host: 字段：Host
        # @type Host: String
        # @param DataUsedCapacity: 字段：DataUsedCapacity
        # @type DataUsedCapacity: String
        # @param TotalCapacity: 字段：TotalCapacity
        # @type TotalCapacity: String
        # @param RemoteUsedCapacity: 字段：RemoteUsedCapacity
        # @type RemoteUsedCapacity: String

        attr_accessor :Host, :DataUsedCapacity, :TotalCapacity, :RemoteUsedCapacity

        def initialize(host=nil, datausedcapacity=nil, totalcapacity=nil, remoteusedcapacity=nil)
          @Host = host
          @DataUsedCapacity = datausedcapacity
          @TotalCapacity = totalcapacity
          @RemoteUsedCapacity = remoteusedcapacity
        end

        def deserialize(params)
          @Host = params['Host']
          @DataUsedCapacity = params['DataUsedCapacity']
          @TotalCapacity = params['TotalCapacity']
          @RemoteUsedCapacity = params['RemoteUsedCapacity']
        end
      end

      # 冷热分层策略
      class CoolDownPolicyInfo < TencentCloud::Common::AbstractModel
        # @param PolicyName: 策略名称
        # @type PolicyName: String
        # @param CooldownDatetime: cooldown_ttl
        # @type CooldownDatetime: String
        # @param CooldownTtl: cooldown_datetime
        # @type CooldownTtl: String

        attr_accessor :PolicyName, :CooldownDatetime, :CooldownTtl

        def initialize(policyname=nil, cooldowndatetime=nil, cooldownttl=nil)
          @PolicyName = policyname
          @CooldownDatetime = cooldowndatetime
          @CooldownTtl = cooldownttl
        end

        def deserialize(params)
          @PolicyName = params['PolicyName']
          @CooldownDatetime = params['CooldownDatetime']
          @CooldownTtl = params['CooldownTtl']
        end
      end

      # 冷热分层Table数据信息
      class CoolDownTableDataInfo < TencentCloud::Common::AbstractModel
        # @param DatabaseName: 列：DatabaseName
        # @type DatabaseName: String
        # @param TableName: 列：TableName
        # @type TableName: String
        # @param Size: 列：Size
        # @type Size: String
        # @param RemoteSize: 列：RemoteSize
        # @type RemoteSize: String

        attr_accessor :DatabaseName, :TableName, :Size, :RemoteSize

        def initialize(databasename=nil, tablename=nil, size=nil, remotesize=nil)
          @DatabaseName = databasename
          @TableName = tablename
          @Size = size
          @RemoteSize = remotesize
        end

        def deserialize(params)
          @DatabaseName = params['DatabaseName']
          @TableName = params['TableName']
          @Size = params['Size']
          @RemoteSize = params['RemoteSize']
        end
      end

      # 客户提供cos认证信息。
      class CosSourceInfo < TencentCloud::Common::AbstractModel
        # @param SecretId: cos认证中的Id
        # @type SecretId: String
        # @param SecretKey: cos认证中的key
        # @type SecretKey: String
        # @param CosPath: cos认证中的路径
        # @type CosPath: String

        attr_accessor :SecretId, :SecretKey, :CosPath

        def initialize(secretid=nil, secretkey=nil, cospath=nil)
          @SecretId = secretid
          @SecretKey = secretkey
          @CosPath = cospath
        end

        def deserialize(params)
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
          @CosPath = params['CosPath']
        end
      end

      # CreateBackUpSchedule请求参数结构体
      class CreateBackUpScheduleRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param OperationType: 操作类型 create(创建) update(编辑修改)
        # @type OperationType: String
        # @param ScheduleId: 编辑时需要传
        # @type ScheduleId: Integer
        # @param WeekDays: 选择的星期 逗号分隔
        # 废弃：使用ScheduleInfo
        # @type WeekDays: String
        # @param ExecuteHour: 执行小时
        # 废弃：使用ScheduleInfo
        # @type ExecuteHour: Integer
        # @param BackUpTables: 备份表列表
        # @type BackUpTables: Array
        # @param BackupType: 0为默认。1时是对远端的doris进行备份，不周期，一次性
        # @type BackupType: Integer
        # @param DorisSourceInfo: 远端doris集群的连接信息
        # @type DorisSourceInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.DorisSourceInfo`
        # @param BackupTimeType: 0为周期备份。1时是立即备份。3时是定时备份。
        # @type BackupTimeType: Integer
        # @param RestoreType: 0为默认。1时是备份完成后立即恢复
        # @type RestoreType: Integer
        # @param AuthType: 0为默认。1时是提供自定义的secret连接cos
        # @type AuthType: Integer
        # @param CosSourceInfo: cos认证的信息
        # @type CosSourceInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.CosSourceInfo`
        # @param ScheduleName: 调度任务名
        # @type ScheduleName: String
        # @param ScheduleInfo: 调度信息
        # @type ScheduleInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.ScheduleInfo`
        # @param UpdateStatus: 更新任务状态：
        # 3-暂停,
        # 2-删除,
        # 1-启动
        # @type UpdateStatus: Integer
        # @param CosBucket: 当前任务的cos桶信息
        # @type CosBucket: String
        # @param SnapshotRemainPolicy: 快照保留策略
        # @type SnapshotRemainPolicy: :class:`Tencentcloud::Cdwdoris.v20211228.models.SnapshotRemainPolicy`
        # @param DataRemoteRegion: 备份数据所在地域，当前地域应该为空
        # @type DataRemoteRegion: String
        # @param BucketType: 托管桶类型：standard-标准，maz-多可用区
        # @type BucketType: String
        # @param EnableSecurityLock: 是否开启安全锁：0-未开启，1-开启
        # @type EnableSecurityLock: Integer
        # @param GracePeriod: 宽限期（天数）
        # @type GracePeriod: Integer

        attr_accessor :InstanceId, :OperationType, :ScheduleId, :WeekDays, :ExecuteHour, :BackUpTables, :BackupType, :DorisSourceInfo, :BackupTimeType, :RestoreType, :AuthType, :CosSourceInfo, :ScheduleName, :ScheduleInfo, :UpdateStatus, :CosBucket, :SnapshotRemainPolicy, :DataRemoteRegion, :BucketType, :EnableSecurityLock, :GracePeriod
        extend Gem::Deprecate
        deprecate :WeekDays, :none, 2026, 12
        deprecate :WeekDays=, :none, 2026, 12
        deprecate :ExecuteHour, :none, 2026, 12
        deprecate :ExecuteHour=, :none, 2026, 12
        deprecate :BackupType, :none, 2026, 12
        deprecate :BackupType=, :none, 2026, 12
        deprecate :DorisSourceInfo, :none, 2026, 12
        deprecate :DorisSourceInfo=, :none, 2026, 12
        deprecate :RestoreType, :none, 2026, 12
        deprecate :RestoreType=, :none, 2026, 12
        deprecate :AuthType, :none, 2026, 12
        deprecate :AuthType=, :none, 2026, 12
        deprecate :CosSourceInfo, :none, 2026, 12
        deprecate :CosSourceInfo=, :none, 2026, 12

        def initialize(instanceid=nil, operationtype=nil, scheduleid=nil, weekdays=nil, executehour=nil, backuptables=nil, backuptype=nil, dorissourceinfo=nil, backuptimetype=nil, restoretype=nil, authtype=nil, cossourceinfo=nil, schedulename=nil, scheduleinfo=nil, updatestatus=nil, cosbucket=nil, snapshotremainpolicy=nil, dataremoteregion=nil, buckettype=nil, enablesecuritylock=nil, graceperiod=nil)
          @InstanceId = instanceid
          @OperationType = operationtype
          @ScheduleId = scheduleid
          @WeekDays = weekdays
          @ExecuteHour = executehour
          @BackUpTables = backuptables
          @BackupType = backuptype
          @DorisSourceInfo = dorissourceinfo
          @BackupTimeType = backuptimetype
          @RestoreType = restoretype
          @AuthType = authtype
          @CosSourceInfo = cossourceinfo
          @ScheduleName = schedulename
          @ScheduleInfo = scheduleinfo
          @UpdateStatus = updatestatus
          @CosBucket = cosbucket
          @SnapshotRemainPolicy = snapshotremainpolicy
          @DataRemoteRegion = dataremoteregion
          @BucketType = buckettype
          @EnableSecurityLock = enablesecuritylock
          @GracePeriod = graceperiod
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @OperationType = params['OperationType']
          @ScheduleId = params['ScheduleId']
          @WeekDays = params['WeekDays']
          @ExecuteHour = params['ExecuteHour']
          unless params['BackUpTables'].nil?
            @BackUpTables = []
            params['BackUpTables'].each do |i|
              backuptablecontent_tmp = BackupTableContent.new
              backuptablecontent_tmp.deserialize(i)
              @BackUpTables << backuptablecontent_tmp
            end
          end
          @BackupType = params['BackupType']
          unless params['DorisSourceInfo'].nil?
            @DorisSourceInfo = DorisSourceInfo.new
            @DorisSourceInfo.deserialize(params['DorisSourceInfo'])
          end
          @BackupTimeType = params['BackupTimeType']
          @RestoreType = params['RestoreType']
          @AuthType = params['AuthType']
          unless params['CosSourceInfo'].nil?
            @CosSourceInfo = CosSourceInfo.new
            @CosSourceInfo.deserialize(params['CosSourceInfo'])
          end
          @ScheduleName = params['ScheduleName']
          unless params['ScheduleInfo'].nil?
            @ScheduleInfo = ScheduleInfo.new
            @ScheduleInfo.deserialize(params['ScheduleInfo'])
          end
          @UpdateStatus = params['UpdateStatus']
          @CosBucket = params['CosBucket']
          unless params['SnapshotRemainPolicy'].nil?
            @SnapshotRemainPolicy = SnapshotRemainPolicy.new
            @SnapshotRemainPolicy.deserialize(params['SnapshotRemainPolicy'])
          end
          @DataRemoteRegion = params['DataRemoteRegion']
          @BucketType = params['BucketType']
          @EnableSecurityLock = params['EnableSecurityLock']
          @GracePeriod = params['GracePeriod']
        end
      end

      # CreateBackUpSchedule返回参数结构体
      class CreateBackUpScheduleResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # CreateCoolDownPolicy请求参数结构体
      class CreateCoolDownPolicyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param PolicyName: 策略名称
        # @type PolicyName: String
        # @param CoolDownTtl: cooldown_ttl
        # @type CoolDownTtl: String
        # @param CoolDownDatetime: cooldown_datetime
        # @type CoolDownDatetime: String

        attr_accessor :InstanceId, :PolicyName, :CoolDownTtl, :CoolDownDatetime

        def initialize(instanceid=nil, policyname=nil, cooldownttl=nil, cooldowndatetime=nil)
          @InstanceId = instanceid
          @PolicyName = policyname
          @CoolDownTtl = cooldownttl
          @CoolDownDatetime = cooldowndatetime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @PolicyName = params['PolicyName']
          @CoolDownTtl = params['CoolDownTtl']
          @CoolDownDatetime = params['CoolDownDatetime']
        end
      end

      # CreateCoolDownPolicy返回参数结构体
      class CreateCoolDownPolicyResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # CreateInstanceNew请求参数结构体
      class CreateInstanceNewRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param FeSpec: <p>FE规格</p>
        # @type FeSpec: :class:`Tencentcloud::Cdwdoris.v20211228.models.CreateInstanceSpec`
        # @param BeSpec: <p>BE规格</p>
        # @type BeSpec: :class:`Tencentcloud::Cdwdoris.v20211228.models.CreateInstanceSpec`
        # @param HaFlag: <p>是否高可用</p>
        # @type HaFlag: Boolean
        # @param UserVPCId: <p>用户VPCID</p>
        # @type UserVPCId: String
        # @param UserSubnetId: <p>用户子网ID</p>
        # @type UserSubnetId: String
        # @param ProductVersion: <p>产品版本号</p>
        # @type ProductVersion: String
        # @param ChargeProperties: <p>付费类型</p>
        # @type ChargeProperties: :class:`Tencentcloud::Cdwdoris.v20211228.models.ChargeProperties`
        # @param InstanceName: <p>实例名字</p>
        # @type InstanceName: String
        # @param DorisUserPwd: <p>数据库密码</p>
        # @type DorisUserPwd: String
        # @param Tags: <p>标签列表</p>
        # @type Tags: Array
        # @param HaType: <p>高可用类型：<br>0：非高可用（只有1个FE，FeSpec.CreateInstanceSpec.Count=1），<br>1：读高可用（至少需部署3个FE，FeSpec.CreateInstanceSpec.Count&gt;=3，且为奇数），<br>2：读写高可用（至少需部署5个FE，FeSpec.CreateInstanceSpec.Count&gt;=5，且为奇数）。</p>
        # @type HaType: Integer
        # @param CaseSensitive: <p>表名大小写是否敏感，0：敏感；1：不敏感，以小写进行比较；2：不敏感，表名改为以小写存储</p>
        # @type CaseSensitive: Integer
        # @param EnableMultiZones: <p>是否开启多可用区</p>
        # @type EnableMultiZones: Boolean
        # @param UserMultiZoneInfos: <p>开启多可用区后，用户的所有可用区和子网信息</p>
        # @type UserMultiZoneInfos: :class:`Tencentcloud::Cdwdoris.v20211228.models.NetworkInfo`
        # @param UserMultiZoneInfoArr: <p>开启多可用区后，用户的所有可用区和子网信息</p>
        # @type UserMultiZoneInfoArr: Array
        # @param IsSSC: <p>是否存算分离</p>
        # @type IsSSC: Boolean
        # @param SSCCU: <p>CU数</p>
        # @type SSCCU: Integer
        # @param CacheDiskSize: <p>缓存盘大小</p>
        # @type CacheDiskSize: String
        # @param CacheDataDiskSize: <p>缓存盘大小</p>
        # @type CacheDataDiskSize: Integer
        # @param CacheDiskType: <p>缓存盘介质，仅存算分离（IsSSC=true）时有效：CLOUD_HSSD=增强型SSD，ELASTIC_REMOTE_SSD=单副本SSD</p>
        # @type CacheDiskType: String
        # @param DiskEncrypt: <p>磁盘加密</p><p>默认为0不加密，1表示加密</p>
        # @type DiskEncrypt: Integer

        attr_accessor :Zone, :FeSpec, :BeSpec, :HaFlag, :UserVPCId, :UserSubnetId, :ProductVersion, :ChargeProperties, :InstanceName, :DorisUserPwd, :Tags, :HaType, :CaseSensitive, :EnableMultiZones, :UserMultiZoneInfos, :UserMultiZoneInfoArr, :IsSSC, :SSCCU, :CacheDiskSize, :CacheDataDiskSize, :CacheDiskType, :DiskEncrypt
        extend Gem::Deprecate
        deprecate :UserMultiZoneInfos, :none, 2026, 12
        deprecate :UserMultiZoneInfos=, :none, 2026, 12
        deprecate :CacheDiskSize, :none, 2026, 12
        deprecate :CacheDiskSize=, :none, 2026, 12

        def initialize(zone=nil, fespec=nil, bespec=nil, haflag=nil, uservpcid=nil, usersubnetid=nil, productversion=nil, chargeproperties=nil, instancename=nil, dorisuserpwd=nil, tags=nil, hatype=nil, casesensitive=nil, enablemultizones=nil, usermultizoneinfos=nil, usermultizoneinfoarr=nil, isssc=nil, ssccu=nil, cachedisksize=nil, cachedatadisksize=nil, cachedisktype=nil, diskencrypt=nil)
          @Zone = zone
          @FeSpec = fespec
          @BeSpec = bespec
          @HaFlag = haflag
          @UserVPCId = uservpcid
          @UserSubnetId = usersubnetid
          @ProductVersion = productversion
          @ChargeProperties = chargeproperties
          @InstanceName = instancename
          @DorisUserPwd = dorisuserpwd
          @Tags = tags
          @HaType = hatype
          @CaseSensitive = casesensitive
          @EnableMultiZones = enablemultizones
          @UserMultiZoneInfos = usermultizoneinfos
          @UserMultiZoneInfoArr = usermultizoneinfoarr
          @IsSSC = isssc
          @SSCCU = ssccu
          @CacheDiskSize = cachedisksize
          @CacheDataDiskSize = cachedatadisksize
          @CacheDiskType = cachedisktype
          @DiskEncrypt = diskencrypt
        end

        def deserialize(params)
          @Zone = params['Zone']
          unless params['FeSpec'].nil?
            @FeSpec = CreateInstanceSpec.new
            @FeSpec.deserialize(params['FeSpec'])
          end
          unless params['BeSpec'].nil?
            @BeSpec = CreateInstanceSpec.new
            @BeSpec.deserialize(params['BeSpec'])
          end
          @HaFlag = params['HaFlag']
          @UserVPCId = params['UserVPCId']
          @UserSubnetId = params['UserSubnetId']
          @ProductVersion = params['ProductVersion']
          unless params['ChargeProperties'].nil?
            @ChargeProperties = ChargeProperties.new
            @ChargeProperties.deserialize(params['ChargeProperties'])
          end
          @InstanceName = params['InstanceName']
          @DorisUserPwd = params['DorisUserPwd']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @HaType = params['HaType']
          @CaseSensitive = params['CaseSensitive']
          @EnableMultiZones = params['EnableMultiZones']
          unless params['UserMultiZoneInfos'].nil?
            @UserMultiZoneInfos = NetworkInfo.new
            @UserMultiZoneInfos.deserialize(params['UserMultiZoneInfos'])
          end
          unless params['UserMultiZoneInfoArr'].nil?
            @UserMultiZoneInfoArr = []
            params['UserMultiZoneInfoArr'].each do |i|
              networkinfo_tmp = NetworkInfo.new
              networkinfo_tmp.deserialize(i)
              @UserMultiZoneInfoArr << networkinfo_tmp
            end
          end
          @IsSSC = params['IsSSC']
          @SSCCU = params['SSCCU']
          @CacheDiskSize = params['CacheDiskSize']
          @CacheDataDiskSize = params['CacheDataDiskSize']
          @CacheDiskType = params['CacheDiskType']
          @DiskEncrypt = params['DiskEncrypt']
        end
      end

      # CreateInstanceNew返回参数结构体
      class CreateInstanceNewResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>流程ID</p>
        # @type FlowId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param ErrorMsg: <p>错误信息</p>
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :InstanceId, :ErrorMsg, :RequestId

        def initialize(flowid=nil, instanceid=nil, errormsg=nil, requestid=nil)
          @FlowId = flowid
          @InstanceId = instanceid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @InstanceId = params['InstanceId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 集群规格
      class CreateInstanceSpec < TencentCloud::Common::AbstractModel
        # @param SpecName: 规格名字
        # @type SpecName: String
        # @param Count: 数量
        # @type Count: Integer
        # @param DiskSize: 云盘大小
        # @type DiskSize: Integer

        attr_accessor :SpecName, :Count, :DiskSize

        def initialize(specname=nil, count=nil, disksize=nil)
          @SpecName = specname
          @Count = count
          @DiskSize = disksize
        end

        def deserialize(params)
          @SpecName = params['SpecName']
          @Count = params['Count']
          @DiskSize = params['DiskSize']
        end
      end

      # CreateWorkloadGroup请求参数结构体
      class CreateWorkloadGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param WorkloadGroup: 资源组配置
        # @type WorkloadGroup: :class:`Tencentcloud::Cdwdoris.v20211228.models.WorkloadGroupConfig`

        attr_accessor :InstanceId, :WorkloadGroup

        def initialize(instanceid=nil, workloadgroup=nil)
          @InstanceId = instanceid
          @WorkloadGroup = workloadgroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['WorkloadGroup'].nil?
            @WorkloadGroup = WorkloadGroupConfig.new
            @WorkloadGroup.deserialize(params['WorkloadGroup'])
          end
        end
      end

      # CreateWorkloadGroup返回参数结构体
      class CreateWorkloadGroupResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 数据库审计
      class DataBaseAuditRecord < TencentCloud::Common::AbstractModel
        # @param OsUser: 查询用户
        # @type OsUser: String
        # @param InitialQueryId: 查询ID
        # @type InitialQueryId: String
        # @param Sql: SQL语句
        # @type Sql: String
        # @param QueryStartTime: 开始时间
        # @type QueryStartTime: String
        # @param DurationMs: 执行耗时
        # @type DurationMs: Integer
        # @param ReadRows: 读取行数
        # @type ReadRows: Integer
        # @param ResultRows: 读取字节数
        # @type ResultRows: Integer
        # @param ResultBytes: 结果字节数
        # @type ResultBytes: Integer
        # @param MemoryUsage: 内存
        # @type MemoryUsage: Integer
        # @param InitialAddress: 初始查询IP
        # @type InitialAddress: String
        # @param DbName: 数据库
        # @type DbName: String
        # @param SqlType: sql类型
        # @type SqlType: String
        # @param Catalog: catalog名称
        # @type Catalog: String
        # @param State: 状态
        # @type State: String
        # @param IsQuery: 是否是查询
        # @type IsQuery: Boolean
        # @param ComputeGroup: 计算组
        # @type ComputeGroup: String

        attr_accessor :OsUser, :InitialQueryId, :Sql, :QueryStartTime, :DurationMs, :ReadRows, :ResultRows, :ResultBytes, :MemoryUsage, :InitialAddress, :DbName, :SqlType, :Catalog, :State, :IsQuery, :ComputeGroup

        def initialize(osuser=nil, initialqueryid=nil, sql=nil, querystarttime=nil, durationms=nil, readrows=nil, resultrows=nil, resultbytes=nil, memoryusage=nil, initialaddress=nil, dbname=nil, sqltype=nil, catalog=nil, state=nil, isquery=nil, computegroup=nil)
          @OsUser = osuser
          @InitialQueryId = initialqueryid
          @Sql = sql
          @QueryStartTime = querystarttime
          @DurationMs = durationms
          @ReadRows = readrows
          @ResultRows = resultrows
          @ResultBytes = resultbytes
          @MemoryUsage = memoryusage
          @InitialAddress = initialaddress
          @DbName = dbname
          @SqlType = sqltype
          @Catalog = catalog
          @State = state
          @IsQuery = isquery
          @ComputeGroup = computegroup
        end

        def deserialize(params)
          @OsUser = params['OsUser']
          @InitialQueryId = params['InitialQueryId']
          @Sql = params['Sql']
          @QueryStartTime = params['QueryStartTime']
          @DurationMs = params['DurationMs']
          @ReadRows = params['ReadRows']
          @ResultRows = params['ResultRows']
          @ResultBytes = params['ResultBytes']
          @MemoryUsage = params['MemoryUsage']
          @InitialAddress = params['InitialAddress']
          @DbName = params['DbName']
          @SqlType = params['SqlType']
          @Catalog = params['Catalog']
          @State = params['State']
          @IsQuery = params['IsQuery']
          @ComputeGroup = params['ComputeGroup']
        end
      end

      # DeleteBackUpData请求参数结构体
      class DeleteBackUpDataRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param BackUpJobId: 任务id
        # @type BackUpJobId: Integer
        # @param IsDeleteAll: 是否删除所有实例
        # @type IsDeleteAll: Boolean
        # @param IsRecover: true代表恢复删除隔离中的job 默认false就是删除
        # @type IsRecover: Boolean

        attr_accessor :InstanceId, :BackUpJobId, :IsDeleteAll, :IsRecover

        def initialize(instanceid=nil, backupjobid=nil, isdeleteall=nil, isrecover=nil)
          @InstanceId = instanceid
          @BackUpJobId = backupjobid
          @IsDeleteAll = isdeleteall
          @IsRecover = isrecover
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackUpJobId = params['BackUpJobId']
          @IsDeleteAll = params['IsDeleteAll']
          @IsRecover = params['IsRecover']
        end
      end

      # DeleteBackUpData返回参数结构体
      class DeleteBackUpDataResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # DeleteWorkloadGroup请求参数结构体
      class DeleteWorkloadGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群id</p>
        # @type InstanceId: String
        # @param WorkloadGroupName: <p>需要删除的资源组名称</p>
        # @type WorkloadGroupName: String
        # @param ComputeGroup: <p>资源组归属的计算组ID</p>
        # @type ComputeGroup: String

        attr_accessor :InstanceId, :WorkloadGroupName, :ComputeGroup

        def initialize(instanceid=nil, workloadgroupname=nil, computegroup=nil)
          @InstanceId = instanceid
          @WorkloadGroupName = workloadgroupname
          @ComputeGroup = computegroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @WorkloadGroupName = params['WorkloadGroupName']
          @ComputeGroup = params['ComputeGroup']
        end
      end

      # DeleteWorkloadGroup返回参数结构体
      class DeleteWorkloadGroupResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: <p>错误信息</p>
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAreaRegion请求参数结构体
      class DescribeAreaRegionRequest < TencentCloud::Common::AbstractModel
        # @param IsInternationalSite: 是否是国际站
        # @type IsInternationalSite: Boolean

        attr_accessor :IsInternationalSite

        def initialize(isinternationalsite=nil)
          @IsInternationalSite = isinternationalsite
        end

        def deserialize(params)
          @IsInternationalSite = params['IsInternationalSite']
        end
      end

      # DescribeAreaRegion返回参数结构体
      class DescribeAreaRegionResponse < TencentCloud::Common::AbstractModel
        # @param Items: 地域列表
        # @type Items: Array
        # @param FrontEndRules: 前端规则描述
        # @type FrontEndRules: Array
        # @param AvailableWhiteListNames: 返回可用的白名单名称
        # @type AvailableWhiteListNames: Array
        # @param IsolationDays: 隔离天数
        # @type IsolationDays: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Items, :FrontEndRules, :AvailableWhiteListNames, :IsolationDays, :RequestId

        def initialize(items=nil, frontendrules=nil, availablewhitelistnames=nil, isolationdays=nil, requestid=nil)
          @Items = items
          @FrontEndRules = frontendrules
          @AvailableWhiteListNames = availablewhitelistnames
          @IsolationDays = isolationdays
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              regionareainfo_tmp = RegionAreaInfo.new
              regionareainfo_tmp.deserialize(i)
              @Items << regionareainfo_tmp
            end
          end
          unless params['FrontEndRules'].nil?
            @FrontEndRules = []
            params['FrontEndRules'].each do |i|
              frontendrule_tmp = FrontEndRule.new
              frontendrule_tmp.deserialize(i)
              @FrontEndRules << frontendrule_tmp
            end
          end
          @AvailableWhiteListNames = params['AvailableWhiteListNames']
          @IsolationDays = params['IsolationDays']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackUpJobDetail请求参数结构体
      class DescribeBackUpJobDetailRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param BackUpJobId: 任务id
        # @type BackUpJobId: Integer

        attr_accessor :InstanceId, :BackUpJobId

        def initialize(instanceid=nil, backupjobid=nil)
          @InstanceId = instanceid
          @BackUpJobId = backupjobid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackUpJobId = params['BackUpJobId']
        end
      end

      # DescribeBackUpJobDetail返回参数结构体
      class DescribeBackUpJobDetailResponse < TencentCloud::Common::AbstractModel
        # @param TableContents: 备份表详情
        # @type TableContents: Array
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param IsUnknownVersion: 是否是未知版本
        # @type IsUnknownVersion: Boolean
        # @param Msg: 返回对象用字符串表示
        # @type Msg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TableContents, :ErrorMsg, :IsUnknownVersion, :Msg, :RequestId

        def initialize(tablecontents=nil, errormsg=nil, isunknownversion=nil, msg=nil, requestid=nil)
          @TableContents = tablecontents
          @ErrorMsg = errormsg
          @IsUnknownVersion = isunknownversion
          @Msg = msg
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TableContents'].nil?
            @TableContents = []
            params['TableContents'].each do |i|
              backuptablecontent_tmp = BackupTableContent.new
              backuptablecontent_tmp.deserialize(i)
              @TableContents << backuptablecontent_tmp
            end
          end
          @ErrorMsg = params['ErrorMsg']
          @IsUnknownVersion = params['IsUnknownVersion']
          @Msg = params['Msg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackUpJob请求参数结构体
      class DescribeBackUpJobRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群id</p>
        # @type InstanceId: String
        # @param ApplicationType: <p>任务类型：<br>0-不限制，或使用TypeFilters过滤；<br>1-备份恢复（包括周期备份和一次性备份）；<br>2-数据迁移（包括跨集群迁移和cos迁移）</p>
        # @type ApplicationType: Integer
        # @param TypeFilters: <p>任务类型过滤器</p>
        # @type TypeFilters: Array
        # @param StatusFilters: <p>实例状态过滤器</p>
        # @type StatusFilters: Array
        # @param ScheduleNameFilters: <p>任务名称过滤器</p>
        # @type ScheduleNameFilters: String
        # @param OrderType: <p>按照快照生成时间排序，默认DESC：<br>ASC-升序<br>DESC-降序</p>
        # @type OrderType: String
        # @param PageSize: <p>分页大小</p>
        # @type PageSize: Integer
        # @param PageNum: <p>页号</p>
        # @type PageNum: Integer
        # @param BeginTime: <p>开始时间</p>
        # @type BeginTime: String
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: String
        # @param JobIdFiltersStr: <p>jobid的string类型</p>
        # @type JobIdFiltersStr: String
        # @param EncryptionFilters: <p>0-未加密；1-已加密</p>
        # @type EncryptionFilters: Array

        attr_accessor :InstanceId, :ApplicationType, :TypeFilters, :StatusFilters, :ScheduleNameFilters, :OrderType, :PageSize, :PageNum, :BeginTime, :EndTime, :JobIdFiltersStr, :EncryptionFilters

        def initialize(instanceid=nil, applicationtype=nil, typefilters=nil, statusfilters=nil, schedulenamefilters=nil, ordertype=nil, pagesize=nil, pagenum=nil, begintime=nil, endtime=nil, jobidfiltersstr=nil, encryptionfilters=nil)
          @InstanceId = instanceid
          @ApplicationType = applicationtype
          @TypeFilters = typefilters
          @StatusFilters = statusfilters
          @ScheduleNameFilters = schedulenamefilters
          @OrderType = ordertype
          @PageSize = pagesize
          @PageNum = pagenum
          @BeginTime = begintime
          @EndTime = endtime
          @JobIdFiltersStr = jobidfiltersstr
          @EncryptionFilters = encryptionfilters
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ApplicationType = params['ApplicationType']
          @TypeFilters = params['TypeFilters']
          @StatusFilters = params['StatusFilters']
          @ScheduleNameFilters = params['ScheduleNameFilters']
          @OrderType = params['OrderType']
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @JobIdFiltersStr = params['JobIdFiltersStr']
          @EncryptionFilters = params['EncryptionFilters']
        end
      end

      # DescribeBackUpJob返回参数结构体
      class DescribeBackUpJobResponse < TencentCloud::Common::AbstractModel
        # @param BackUpJobs: <p>任务列表</p>
        # @type BackUpJobs: Array
        # @param ErrorMsg: <p>错误信息</p>
        # @type ErrorMsg: String
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param CurrentTime: <p>当前时间</p>
        # @type CurrentTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackUpJobs, :ErrorMsg, :TotalCount, :CurrentTime, :RequestId

        def initialize(backupjobs=nil, errormsg=nil, totalcount=nil, currenttime=nil, requestid=nil)
          @BackUpJobs = backupjobs
          @ErrorMsg = errormsg
          @TotalCount = totalcount
          @CurrentTime = currenttime
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BackUpJobs'].nil?
            @BackUpJobs = []
            params['BackUpJobs'].each do |i|
              backupjobdisplay_tmp = BackUpJobDisplay.new
              backupjobdisplay_tmp.deserialize(i)
              @BackUpJobs << backupjobdisplay_tmp
            end
          end
          @ErrorMsg = params['ErrorMsg']
          @TotalCount = params['TotalCount']
          @CurrentTime = params['CurrentTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackUpSchedules请求参数结构体
      class DescribeBackUpSchedulesRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationType: <p>任务类型<br>0-不限制，或使用TypeFilters过滤；<br>1-备份恢复（包括周期备份和一次性备份）；<br>2-数据迁移（包括跨集群迁移和cos迁移）</p>
        # @type ApplicationType: Integer
        # @param UsersFilters: <p>创建人过滤器</p>
        # @type UsersFilters: Array
        # @param TypeFilters: <p>任务类型过滤器。<br>0-周期；<br>1-一次性；<br>2-数据迁移(即3和4的合集)；<br>3-远端集群迁移；<br>4-COS迁移</p>
        # @type TypeFilters: Array
        # @param StatusFilters: <p>任务状态过滤器</p>
        # @type StatusFilters: Array
        # @param OrderType: <p>排序：<br>DESC-降序<br>ASC-升序</p>
        # @type OrderType: String
        # @param ScheduleNameFilters: <p>任务名过滤器</p>
        # @type ScheduleNameFilters: String
        # @param PageSize: <p>分页大小</p>
        # @type PageSize: Integer
        # @param PageNum: <p>页号</p>
        # @type PageNum: Integer
        # @param EncryptionFilters: <p>0-未加密；1-已加密</p>
        # @type EncryptionFilters: Array
        # @param ScheduleId: <p>调度任务id过滤</p>
        # @type ScheduleId: Integer

        attr_accessor :ApplicationType, :UsersFilters, :TypeFilters, :StatusFilters, :OrderType, :ScheduleNameFilters, :PageSize, :PageNum, :EncryptionFilters, :ScheduleId

        def initialize(applicationtype=nil, usersfilters=nil, typefilters=nil, statusfilters=nil, ordertype=nil, schedulenamefilters=nil, pagesize=nil, pagenum=nil, encryptionfilters=nil, scheduleid=nil)
          @ApplicationType = applicationtype
          @UsersFilters = usersfilters
          @TypeFilters = typefilters
          @StatusFilters = statusfilters
          @OrderType = ordertype
          @ScheduleNameFilters = schedulenamefilters
          @PageSize = pagesize
          @PageNum = pagenum
          @EncryptionFilters = encryptionfilters
          @ScheduleId = scheduleid
        end

        def deserialize(params)
          @ApplicationType = params['ApplicationType']
          @UsersFilters = params['UsersFilters']
          @TypeFilters = params['TypeFilters']
          @StatusFilters = params['StatusFilters']
          @OrderType = params['OrderType']
          @ScheduleNameFilters = params['ScheduleNameFilters']
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
          @EncryptionFilters = params['EncryptionFilters']
          @ScheduleId = params['ScheduleId']
        end
      end

      # DescribeBackUpSchedules返回参数结构体
      class DescribeBackUpSchedulesResponse < TencentCloud::Common::AbstractModel
        # @param BackUpOpened: <p>备份是否开启</p>
        # @type BackUpOpened: Boolean
        # @param CosBucketName: <p>备份桶</p>
        # @type CosBucketName: String
        # @param BackUpStatus: <p>备份的状态</p>
        # @type BackUpStatus: Integer
        # @param BackupScheduleInfos: <p>备份、迁移任务信息</p>
        # @type BackupScheduleInfos: Array
        # @param CurrentTime: <p>当前系统时间</p>
        # @type CurrentTime: String
        # @param BucketEncryption: <p>桶加密状态信息</p>
        # @type BucketEncryption: :class:`Tencentcloud::Cdwdoris.v20211228.models.BucketEncryptionInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackUpOpened, :CosBucketName, :BackUpStatus, :BackupScheduleInfos, :CurrentTime, :BucketEncryption, :RequestId

        def initialize(backupopened=nil, cosbucketname=nil, backupstatus=nil, backupscheduleinfos=nil, currenttime=nil, bucketencryption=nil, requestid=nil)
          @BackUpOpened = backupopened
          @CosBucketName = cosbucketname
          @BackUpStatus = backupstatus
          @BackupScheduleInfos = backupscheduleinfos
          @CurrentTime = currenttime
          @BucketEncryption = bucketencryption
          @RequestId = requestid
        end

        def deserialize(params)
          @BackUpOpened = params['BackUpOpened']
          @CosBucketName = params['CosBucketName']
          @BackUpStatus = params['BackUpStatus']
          unless params['BackupScheduleInfos'].nil?
            @BackupScheduleInfos = []
            params['BackupScheduleInfos'].each do |i|
              backupscheduleinfo_tmp = BackupScheduleInfo.new
              backupscheduleinfo_tmp.deserialize(i)
              @BackupScheduleInfos << backupscheduleinfo_tmp
            end
          end
          @CurrentTime = params['CurrentTime']
          unless params['BucketEncryption'].nil?
            @BucketEncryption = BucketEncryptionInfo.new
            @BucketEncryption.deserialize(params['BucketEncryption'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackUpTables请求参数结构体
      class DescribeBackUpTablesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param BackupType: 0为默认。1时是对远端的doris进行备份，不周期，一次性。2时为cos恢复，一次性
        # @type BackupType: Integer
        # @param DorisSourceInfo: 远端doris集群的连接信息
        # @type DorisSourceInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.DorisSourceInfo`
        # @param CosSourceInfo: cos信息
        # @type CosSourceInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.CosSourceInfo`

        attr_accessor :InstanceId, :BackupType, :DorisSourceInfo, :CosSourceInfo

        def initialize(instanceid=nil, backuptype=nil, dorissourceinfo=nil, cossourceinfo=nil)
          @InstanceId = instanceid
          @BackupType = backuptype
          @DorisSourceInfo = dorissourceinfo
          @CosSourceInfo = cossourceinfo
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackupType = params['BackupType']
          unless params['DorisSourceInfo'].nil?
            @DorisSourceInfo = DorisSourceInfo.new
            @DorisSourceInfo.deserialize(params['DorisSourceInfo'])
          end
          unless params['CosSourceInfo'].nil?
            @CosSourceInfo = CosSourceInfo.new
            @CosSourceInfo.deserialize(params['CosSourceInfo'])
          end
        end
      end

      # DescribeBackUpTables返回参数结构体
      class DescribeBackUpTablesResponse < TencentCloud::Common::AbstractModel
        # @param AvailableTables: 可备份表列表
        # @type AvailableTables: Array
        # @param Msg: msg
        # @type Msg: String
        # @param IsUnknownVersion: 未知version
        # @type IsUnknownVersion: Boolean
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AvailableTables, :Msg, :IsUnknownVersion, :ErrorMsg, :RequestId

        def initialize(availabletables=nil, msg=nil, isunknownversion=nil, errormsg=nil, requestid=nil)
          @AvailableTables = availabletables
          @Msg = msg
          @IsUnknownVersion = isunknownversion
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AvailableTables'].nil?
            @AvailableTables = []
            params['AvailableTables'].each do |i|
              backuptablecontent_tmp = BackupTableContent.new
              backuptablecontent_tmp.deserialize(i)
              @AvailableTables << backuptablecontent_tmp
            end
          end
          @Msg = params['Msg']
          @IsUnknownVersion = params['IsUnknownVersion']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackUpTaskDetail请求参数结构体
      class DescribeBackUpTaskDetailRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param BackUpJobId: 任务id
        # @type BackUpJobId: Integer

        attr_accessor :InstanceId, :BackUpJobId

        def initialize(instanceid=nil, backupjobid=nil)
          @InstanceId = instanceid
          @BackUpJobId = backupjobid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackUpJobId = params['BackUpJobId']
        end
      end

      # DescribeBackUpTaskDetail返回参数结构体
      class DescribeBackUpTaskDetailResponse < TencentCloud::Common::AbstractModel
        # @param BackupStatus: 备份任务进度详情
        # @type BackupStatus: Array
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackupStatus, :ErrorMsg, :RequestId

        def initialize(backupstatus=nil, errormsg=nil, requestid=nil)
          @BackupStatus = backupstatus
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BackupStatus'].nil?
            @BackupStatus = []
            params['BackupStatus'].each do |i|
              backupstatus_tmp = BackupStatus.new
              backupstatus_tmp.deserialize(i)
              @BackupStatus << backupstatus_tmp
            end
          end
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterConfigsHistory请求参数结构体
      class DescribeClusterConfigsHistoryRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id名称
        # @type InstanceId: String
        # @param Offset: 分页参数，第一页为0，第二页为10
        # @type Offset: Integer
        # @param Limit: 分页参数，分页步长，默认为10
        # @type Limit: Integer
        # @param StartTime: 配置修改历史的时间范围开始
        # @type StartTime: String
        # @param EndTime: 配置修改历史的时间范围结束
        # @type EndTime: String
        # @param ConfigFileNames: 需要查询的配置文件名称数组，如果为空则查询全部历史记录。目前支持的配置文件名称有：
        # apache_hdfs_broker.conf、be.conf、fe.conf、core-site.xml、hdfs-site.xml、odbcinst.ini
        # @type ConfigFileNames: Array
        # @param ComputeGroupIds: 需要查询的计算组列表
        # @type ComputeGroupIds: Array

        attr_accessor :InstanceId, :Offset, :Limit, :StartTime, :EndTime, :ConfigFileNames, :ComputeGroupIds

        def initialize(instanceid=nil, offset=nil, limit=nil, starttime=nil, endtime=nil, configfilenames=nil, computegroupids=nil)
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
          @StartTime = starttime
          @EndTime = endtime
          @ConfigFileNames = configfilenames
          @ComputeGroupIds = computegroupids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ConfigFileNames = params['ConfigFileNames']
          @ComputeGroupIds = params['ComputeGroupIds']
        end
      end

      # DescribeClusterConfigsHistory返回参数结构体
      class DescribeClusterConfigsHistoryResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例总数
        # @type TotalCount: Integer
        # @param ClusterConfHistory: 配置文件修改历史
        # @type ClusterConfHistory: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ClusterConfHistory, :RequestId

        def initialize(totalcount=nil, clusterconfhistory=nil, requestid=nil)
          @TotalCount = totalcount
          @ClusterConfHistory = clusterconfhistory
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ClusterConfHistory'].nil?
            @ClusterConfHistory = []
            params['ClusterConfHistory'].each do |i|
              clusterconfigshistory_tmp = ClusterConfigsHistory.new
              clusterconfigshistory_tmp.deserialize(i)
              @ClusterConfHistory << clusterconfigshistory_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterConfigs请求参数结构体
      class DescribeClusterConfigsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例ID
        # @type InstanceId: String
        # @param ConfigType:  0 公有云查询；1青鹅查询，青鹅查询显示所有需要展示的
        # @type ConfigType: Integer
        # @param FileName: 模糊搜索关键字文件
        # @type FileName: String
        # @param ClusterConfigType: 0集群维度 1节点维度 2启动脚本 3计算组维度
        # @type ClusterConfigType: Integer
        # @param IPAddress: eth0的ip地址
        # @type IPAddress: String
        # @param ComputeGroupId: 计算组id
        # @type ComputeGroupId: String

        attr_accessor :InstanceId, :ConfigType, :FileName, :ClusterConfigType, :IPAddress, :ComputeGroupId

        def initialize(instanceid=nil, configtype=nil, filename=nil, clusterconfigtype=nil, ipaddress=nil, computegroupid=nil)
          @InstanceId = instanceid
          @ConfigType = configtype
          @FileName = filename
          @ClusterConfigType = clusterconfigtype
          @IPAddress = ipaddress
          @ComputeGroupId = computegroupid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConfigType = params['ConfigType']
          @FileName = params['FileName']
          @ClusterConfigType = params['ClusterConfigType']
          @IPAddress = params['IPAddress']
          @ComputeGroupId = params['ComputeGroupId']
        end
      end

      # DescribeClusterConfigs返回参数结构体
      class DescribeClusterConfigsResponse < TencentCloud::Common::AbstractModel
        # @param ClusterConfList: 返回实例的配置文件相关的信息
        # @type ClusterConfList: Array
        # @param BuildVersion: 返回当前内核版本 如果不存在则返回空字符串
        # @type BuildVersion: String
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param HasCN: 是否包含CN节点
        # @type HasCN: Boolean
        # @param ExistingJarConfList: 实例已经存在的jar包列表
        # @type ExistingJarConfList: Array
        # @param IPDBFileSizeLimit: ipdb的文件大小 byte
        # @type IPDBFileSizeLimit: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterConfList, :BuildVersion, :ErrorMsg, :HasCN, :ExistingJarConfList, :IPDBFileSizeLimit, :RequestId

        def initialize(clusterconflist=nil, buildversion=nil, errormsg=nil, hascn=nil, existingjarconflist=nil, ipdbfilesizelimit=nil, requestid=nil)
          @ClusterConfList = clusterconflist
          @BuildVersion = buildversion
          @ErrorMsg = errormsg
          @HasCN = hascn
          @ExistingJarConfList = existingjarconflist
          @IPDBFileSizeLimit = ipdbfilesizelimit
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClusterConfList'].nil?
            @ClusterConfList = []
            params['ClusterConfList'].each do |i|
              clusterconfigsinfofromemr_tmp = ClusterConfigsInfoFromEMR.new
              clusterconfigsinfofromemr_tmp.deserialize(i)
              @ClusterConfList << clusterconfigsinfofromemr_tmp
            end
          end
          @BuildVersion = params['BuildVersion']
          @ErrorMsg = params['ErrorMsg']
          @HasCN = params['HasCN']
          unless params['ExistingJarConfList'].nil?
            @ExistingJarConfList = []
            params['ExistingJarConfList'].each do |i|
              clusterconfigsinfofromemr_tmp = ClusterConfigsInfoFromEMR.new
              clusterconfigsinfofromemr_tmp.deserialize(i)
              @ExistingJarConfList << clusterconfigsinfofromemr_tmp
            end
          end
          @IPDBFileSizeLimit = params['IPDBFileSizeLimit']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCoolDownBackends请求参数结构体
      class DescribeCoolDownBackendsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeCoolDownBackends返回参数结构体
      class DescribeCoolDownBackendsResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param List: 节点信息列表
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :List, :RequestId

        def initialize(errormsg=nil, list=nil, requestid=nil)
          @ErrorMsg = errormsg
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              cooldownbackend_tmp = CoolDownBackend.new
              cooldownbackend_tmp.deserialize(i)
              @List << cooldownbackend_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCoolDownPolicies请求参数结构体
      class DescribeCoolDownPoliciesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeCoolDownPolicies返回参数结构体
      class DescribeCoolDownPoliciesResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param List: 冷热分层策略列表
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :List, :RequestId

        def initialize(errormsg=nil, list=nil, requestid=nil)
          @ErrorMsg = errormsg
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              cooldownpolicyinfo_tmp = CoolDownPolicyInfo.new
              cooldownpolicyinfo_tmp.deserialize(i)
              @List << cooldownpolicyinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCoolDownTableData请求参数结构体
      class DescribeCoolDownTableDataRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param DatabaseName: 数据库名称
        # @type DatabaseName: String

        attr_accessor :InstanceId, :DatabaseName

        def initialize(instanceid=nil, databasename=nil)
          @InstanceId = instanceid
          @DatabaseName = databasename
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @DatabaseName = params['DatabaseName']
        end
      end

      # DescribeCoolDownTableData返回参数结构体
      class DescribeCoolDownTableDataResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param List: 冷热分层Table数据列表
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :List, :RequestId

        def initialize(errormsg=nil, list=nil, requestid=nil)
          @ErrorMsg = errormsg
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              cooldowntabledatainfo_tmp = CoolDownTableDataInfo.new
              cooldowntabledatainfo_tmp.deserialize(i)
              @List << cooldowntabledatainfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabaseAuditDownload请求参数结构体
      class DescribeDatabaseAuditDownloadRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param PageSize: 分页
        # @type PageSize: Integer
        # @param PageNum: 分页
        # @type PageNum: Integer
        # @param OrderType: 排序参数
        # @type OrderType: String
        # @param User: 用户
        # @type User: String
        # @param DbName: 数据库
        # @type DbName: String
        # @param SqlType: sql类型
        # @type SqlType: String
        # @param Sql: sql语句
        # @type Sql: String
        # @param Users: 用户 多选
        # @type Users: Array
        # @param DbNames: 数据库 多选
        # @type DbNames: Array
        # @param SqlTypes: sql类型 多选
        # @type SqlTypes: Array
        # @param Catalogs: catalog名称 （多选）
        # @type Catalogs: Array
        # @param IsQuery: 是否是查询
        # @type IsQuery: Array
        # @param ComputeGroups: 计算组列表
        # @type ComputeGroups: Array

        attr_accessor :InstanceId, :StartTime, :EndTime, :PageSize, :PageNum, :OrderType, :User, :DbName, :SqlType, :Sql, :Users, :DbNames, :SqlTypes, :Catalogs, :IsQuery, :ComputeGroups

        def initialize(instanceid=nil, starttime=nil, endtime=nil, pagesize=nil, pagenum=nil, ordertype=nil, user=nil, dbname=nil, sqltype=nil, sql=nil, users=nil, dbnames=nil, sqltypes=nil, catalogs=nil, isquery=nil, computegroups=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @PageSize = pagesize
          @PageNum = pagenum
          @OrderType = ordertype
          @User = user
          @DbName = dbname
          @SqlType = sqltype
          @Sql = sql
          @Users = users
          @DbNames = dbnames
          @SqlTypes = sqltypes
          @Catalogs = catalogs
          @IsQuery = isquery
          @ComputeGroups = computegroups
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
          @OrderType = params['OrderType']
          @User = params['User']
          @DbName = params['DbName']
          @SqlType = params['SqlType']
          @Sql = params['Sql']
          @Users = params['Users']
          @DbNames = params['DbNames']
          @SqlTypes = params['SqlTypes']
          @Catalogs = params['Catalogs']
          @IsQuery = params['IsQuery']
          @ComputeGroups = params['ComputeGroups']
        end
      end

      # DescribeDatabaseAuditDownload返回参数结构体
      class DescribeDatabaseAuditDownloadResponse < TencentCloud::Common::AbstractModel
        # @param CosUrl: 日志的cos地址
        # @type CosUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CosUrl, :RequestId

        def initialize(cosurl=nil, requestid=nil)
          @CosUrl = cosurl
          @RequestId = requestid
        end

        def deserialize(params)
          @CosUrl = params['CosUrl']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabaseAuditRecords请求参数结构体
      class DescribeDatabaseAuditRecordsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param PageSize: 分页
        # @type PageSize: Integer
        # @param PageNum: 分页
        # @type PageNum: Integer
        # @param OrderType: 排序参数
        # @type OrderType: String
        # @param User: 用户
        # @type User: String
        # @param DbName: 数据库
        # @type DbName: String
        # @param SqlType: sql类型
        # @type SqlType: String
        # @param Sql: sql语句
        # @type Sql: String
        # @param Users: 用户 （多选）
        # @type Users: Array
        # @param DbNames: 数据库 （多选）
        # @type DbNames: Array
        # @param SqlTypes: sql类型 （多选）
        # @type SqlTypes: Array
        # @param Catalogs: catalog名称（多选）
        # @type Catalogs: Array
        # @param IsQuery: 是否是查询
        # @type IsQuery: Array
        # @param ComputeGroups: 计算组列表
        # @type ComputeGroups: Array

        attr_accessor :InstanceId, :StartTime, :EndTime, :PageSize, :PageNum, :OrderType, :User, :DbName, :SqlType, :Sql, :Users, :DbNames, :SqlTypes, :Catalogs, :IsQuery, :ComputeGroups

        def initialize(instanceid=nil, starttime=nil, endtime=nil, pagesize=nil, pagenum=nil, ordertype=nil, user=nil, dbname=nil, sqltype=nil, sql=nil, users=nil, dbnames=nil, sqltypes=nil, catalogs=nil, isquery=nil, computegroups=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @PageSize = pagesize
          @PageNum = pagenum
          @OrderType = ordertype
          @User = user
          @DbName = dbname
          @SqlType = sqltype
          @Sql = sql
          @Users = users
          @DbNames = dbnames
          @SqlTypes = sqltypes
          @Catalogs = catalogs
          @IsQuery = isquery
          @ComputeGroups = computegroups
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
          @OrderType = params['OrderType']
          @User = params['User']
          @DbName = params['DbName']
          @SqlType = params['SqlType']
          @Sql = params['Sql']
          @Users = params['Users']
          @DbNames = params['DbNames']
          @SqlTypes = params['SqlTypes']
          @Catalogs = params['Catalogs']
          @IsQuery = params['IsQuery']
          @ComputeGroups = params['ComputeGroups']
        end
      end

      # DescribeDatabaseAuditRecords返回参数结构体
      class DescribeDatabaseAuditRecordsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param SlowQueryRecords: 记录列表
        # @type SlowQueryRecords: :class:`Tencentcloud::Cdwdoris.v20211228.models.DataBaseAuditRecord`
        # @param Records: 记录列表
        # @type Records: Array
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SlowQueryRecords, :Records, :ErrorMsg, :RequestId

        def initialize(totalcount=nil, slowqueryrecords=nil, records=nil, errormsg=nil, requestid=nil)
          @TotalCount = totalcount
          @SlowQueryRecords = slowqueryrecords
          @Records = records
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SlowQueryRecords'].nil?
            @SlowQueryRecords = DataBaseAuditRecord.new
            @SlowQueryRecords.deserialize(params['SlowQueryRecords'])
          end
          unless params['Records'].nil?
            @Records = []
            params['Records'].each do |i|
              databaseauditrecord_tmp = DataBaseAuditRecord.new
              databaseauditrecord_tmp.deserialize(i)
              @Records << databaseauditrecord_tmp
            end
          end
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceNodesInfo请求参数结构体
      class DescribeInstanceNodesInfoRequest < TencentCloud::Common::AbstractModel
        # @param InstanceID: 集群id
        # @type InstanceID: String

        attr_accessor :InstanceID

        def initialize(instanceid=nil)
          @InstanceID = instanceid
        end

        def deserialize(params)
          @InstanceID = params['InstanceID']
        end
      end

      # DescribeInstanceNodesInfo返回参数结构体
      class DescribeInstanceNodesInfoResponse < TencentCloud::Common::AbstractModel
        # @param BeNodes: Be节点
        # @type BeNodes: Array
        # @param FeNodes: Fe节点
        # @type FeNodes: Array
        # @param FeMaster: Fe master节点
        # @type FeMaster: String
        # @param BeNodeInfos: Be节点信息
        # @type BeNodeInfos: Array
        # @param FeNodeInfos: Fe节点信息
        # @type FeNodeInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BeNodes, :FeNodes, :FeMaster, :BeNodeInfos, :FeNodeInfos, :RequestId

        def initialize(benodes=nil, fenodes=nil, femaster=nil, benodeinfos=nil, fenodeinfos=nil, requestid=nil)
          @BeNodes = benodes
          @FeNodes = fenodes
          @FeMaster = femaster
          @BeNodeInfos = benodeinfos
          @FeNodeInfos = fenodeinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @BeNodes = params['BeNodes']
          @FeNodes = params['FeNodes']
          @FeMaster = params['FeMaster']
          unless params['BeNodeInfos'].nil?
            @BeNodeInfos = []
            params['BeNodeInfos'].each do |i|
              nodeinfo_tmp = NodeInfo.new
              nodeinfo_tmp.deserialize(i)
              @BeNodeInfos << nodeinfo_tmp
            end
          end
          unless params['FeNodeInfos'].nil?
            @FeNodeInfos = []
            params['FeNodeInfos'].each do |i|
              nodeinfo_tmp = NodeInfo.new
              nodeinfo_tmp.deserialize(i)
              @FeNodeInfos << nodeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceNodes请求参数结构体
      class DescribeInstanceNodesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例ID
        # @type InstanceId: String
        # @param NodeRole: 集群角色类型，默认为 "data"数据节点
        # @type NodeRole: String
        # @param Offset: 分页参数，第一页为0，第二页为10
        # @type Offset: Integer
        # @param Limit: 分页参数，分页步长，默认为10
        # @type Limit: Integer
        # @param DisplayPolicy: 展现策略，All时显示所有
        # @type DisplayPolicy: String

        attr_accessor :InstanceId, :NodeRole, :Offset, :Limit, :DisplayPolicy

        def initialize(instanceid=nil, noderole=nil, offset=nil, limit=nil, displaypolicy=nil)
          @InstanceId = instanceid
          @NodeRole = noderole
          @Offset = offset
          @Limit = limit
          @DisplayPolicy = displaypolicy
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @NodeRole = params['NodeRole']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @DisplayPolicy = params['DisplayPolicy']
        end
      end

      # DescribeInstanceNodes返回参数结构体
      class DescribeInstanceNodesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param InstanceNodesList: 实例节点总数
        # @type InstanceNodesList: Array
        # @param NodeRoles: 节点类型
        # @type NodeRoles: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceNodesList, :NodeRoles, :RequestId

        def initialize(totalcount=nil, instancenodeslist=nil, noderoles=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceNodesList = instancenodeslist
          @NodeRoles = noderoles
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceNodesList'].nil?
            @InstanceNodesList = []
            params['InstanceNodesList'].each do |i|
              instancenode_tmp = InstanceNode.new
              instancenode_tmp.deserialize(i)
              @InstanceNodesList << instancenode_tmp
            end
          end
          @NodeRoles = params['NodeRoles']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceNodesRole请求参数结构体
      class DescribeInstanceNodesRoleRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param IpFilter: 过滤ip
        # @type IpFilter: String

        attr_accessor :InstanceId, :IpFilter

        def initialize(instanceid=nil, ipfilter=nil)
          @InstanceId = instanceid
          @IpFilter = ipfilter
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @IpFilter = params['IpFilter']
        end
      end

      # DescribeInstanceNodesRole返回参数结构体
      class DescribeInstanceNodesRoleResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误码
        # @type ErrorMsg: String
        # @param TotalCount: 节点总数
        # @type TotalCount: Integer
        # @param NodeInfos: 无
        # @type NodeInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :TotalCount, :NodeInfos, :RequestId

        def initialize(errormsg=nil, totalcount=nil, nodeinfos=nil, requestid=nil)
          @ErrorMsg = errormsg
          @TotalCount = totalcount
          @NodeInfos = nodeinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @TotalCount = params['TotalCount']
          unless params['NodeInfos'].nil?
            @NodeInfos = []
            params['NodeInfos'].each do |i|
              nodeinfos_tmp = NodeInfos.new
              nodeinfos_tmp.deserialize(i)
              @NodeInfos << nodeinfos_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceOperations请求参数结构体
      class DescribeInstanceOperationsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID
        # @type InstanceId: String
        # @param Offset: 分页参数，偏移量，从0开始
        # @type Offset: Integer
        # @param Limit: 分页参数，每页数目，默认为10
        # @type Limit: Integer
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param ComputeGroupId: 计算组ID
        # @type ComputeGroupId: String

        attr_accessor :InstanceId, :Offset, :Limit, :StartTime, :EndTime, :ComputeGroupId

        def initialize(instanceid=nil, offset=nil, limit=nil, starttime=nil, endtime=nil, computegroupid=nil)
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
          @StartTime = starttime
          @EndTime = endtime
          @ComputeGroupId = computegroupid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ComputeGroupId = params['ComputeGroupId']
        end
      end

      # DescribeInstanceOperations返回参数结构体
      class DescribeInstanceOperationsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 操作记录总数
        # @type TotalCount: Integer
        # @param Operations: 操作记录具体数据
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
              instanceoperation_tmp = InstanceOperation.new
              instanceoperation_tmp.deserialize(i)
              @Operations << instanceoperation_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstance请求参数结构体
      class DescribeInstanceRequest < TencentCloud::Common::AbstractModel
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

      # DescribeInstance返回参数结构体
      class DescribeInstanceResponse < TencentCloud::Common::AbstractModel
        # @param InstanceInfo: 实例描述信息
        # @type InstanceInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.InstanceInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceInfo, :RequestId

        def initialize(instanceinfo=nil, requestid=nil)
          @InstanceInfo = instanceinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstanceInfo'].nil?
            @InstanceInfo = InstanceInfo.new
            @InstanceInfo.deserialize(params['InstanceInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceState请求参数结构体
      class DescribeInstanceStateRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例名称
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceState返回参数结构体
      class DescribeInstanceStateResponse < TencentCloud::Common::AbstractModel
        # @param InstanceState: 集群状态
        #  Init  创建中
        # Serving   运行中
        # Isolated   已隔离
        # Changing  变更中
        # @type InstanceState: String
        # @param FlowCreateTime: 集群操作创建时间
        # @type FlowCreateTime: String
        # @param FlowName: 集群操作名称
        # @type FlowName: String
        # @param FlowProgress: 集群操作进度
        # @type FlowProgress: Float
        # @param InstanceStateDesc: 集群状态描述，例如：运行中
        # @type InstanceStateDesc: String
        # @param FlowMsg: 集群流程错误信息，例如：“创建失败，资源不足”
        # @type FlowMsg: String
        # @param ProcessId: 流程ProcessId
        # @type ProcessId: String
        # @param JobName: Job名称
        # @type JobName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceState, :FlowCreateTime, :FlowName, :FlowProgress, :InstanceStateDesc, :FlowMsg, :ProcessId, :JobName, :RequestId

        def initialize(instancestate=nil, flowcreatetime=nil, flowname=nil, flowprogress=nil, instancestatedesc=nil, flowmsg=nil, processid=nil, jobname=nil, requestid=nil)
          @InstanceState = instancestate
          @FlowCreateTime = flowcreatetime
          @FlowName = flowname
          @FlowProgress = flowprogress
          @InstanceStateDesc = instancestatedesc
          @FlowMsg = flowmsg
          @ProcessId = processid
          @JobName = jobname
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceState = params['InstanceState']
          @FlowCreateTime = params['FlowCreateTime']
          @FlowName = params['FlowName']
          @FlowProgress = params['FlowProgress']
          @InstanceStateDesc = params['InstanceStateDesc']
          @FlowMsg = params['FlowMsg']
          @ProcessId = params['ProcessId']
          @JobName = params['JobName']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceUsedSubnets请求参数结构体
      class DescribeInstanceUsedSubnetsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceUsedSubnets返回参数结构体
      class DescribeInstanceUsedSubnetsResponse < TencentCloud::Common::AbstractModel
        # @param VpcId: 集群使用的vpc信息
        # @type VpcId: String
        # @param UsedSubnets: 集群使用的subnet信息
        # @type UsedSubnets: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VpcId, :UsedSubnets, :RequestId

        def initialize(vpcid=nil, usedsubnets=nil, requestid=nil)
          @VpcId = vpcid
          @UsedSubnets = usedsubnets
          @RequestId = requestid
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @UsedSubnets = params['UsedSubnets']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstancesHealthState请求参数结构体
      class DescribeInstancesHealthStateRequest < TencentCloud::Common::AbstractModel
        # @param InstanceID: 集群Id
        # @type InstanceID: String
        # @param Input: 为空：代表当前appId下所有集群 或者  某个集群Id
        # @type Input: String

        attr_accessor :InstanceID, :Input
        extend Gem::Deprecate
        deprecate :InstanceID, :none, 2026, 12
        deprecate :InstanceID=, :none, 2026, 12

        def initialize(instanceid=nil, input=nil)
          @InstanceID = instanceid
          @Input = input
        end

        def deserialize(params)
          @InstanceID = params['InstanceID']
          @Input = params['Input']
        end
      end

      # DescribeInstancesHealthState返回参数结构体
      class DescribeInstancesHealthStateResponse < TencentCloud::Common::AbstractModel
        # @param Data: base64编码后的数据，包含了集群的健康信息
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

      # DescribeInstances请求参数结构体
      class DescribeInstancesRequest < TencentCloud::Common::AbstractModel
        # @param SearchInstanceId: 搜索的集群id名称
        # @type SearchInstanceId: String
        # @param SearchInstanceName: 搜索的集群name
        # @type SearchInstanceName: String
        # @param Offset: 分页参数，第一页为0，第二页为10
        # @type Offset: Integer
        # @param Limit: 分页参数，分页步长，默认为10
        # @type Limit: Integer
        # @param SearchTags: 搜索标签列表，没匹配到则不过滤集群列表
        # @type SearchTags: Array
        # @param InstanceType: 0 : 存算一体,1：存算分离,2:ALL
        # @type InstanceType: Integer

        attr_accessor :SearchInstanceId, :SearchInstanceName, :Offset, :Limit, :SearchTags, :InstanceType

        def initialize(searchinstanceid=nil, searchinstancename=nil, offset=nil, limit=nil, searchtags=nil, instancetype=nil)
          @SearchInstanceId = searchinstanceid
          @SearchInstanceName = searchinstancename
          @Offset = offset
          @Limit = limit
          @SearchTags = searchtags
          @InstanceType = instancetype
        end

        def deserialize(params)
          @SearchInstanceId = params['SearchInstanceId']
          @SearchInstanceName = params['SearchInstanceName']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['SearchTags'].nil?
            @SearchTags = []
            params['SearchTags'].each do |i|
              searchtags_tmp = SearchTags.new
              searchtags_tmp.deserialize(i)
              @SearchTags << searchtags_tmp
            end
          end
          @InstanceType = params['InstanceType']
        end
      end

      # DescribeInstances返回参数结构体
      class DescribeInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例总数
        # @type TotalCount: Integer
        # @param InstancesList: 实例数组
        # @type InstancesList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstancesList, :RequestId

        def initialize(totalcount=nil, instanceslist=nil, requestid=nil)
          @TotalCount = totalcount
          @InstancesList = instanceslist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstancesList'].nil?
            @InstancesList = []
            params['InstancesList'].each do |i|
              instanceinfo_tmp = InstanceInfo.new
              instanceinfo_tmp.deserialize(i)
              @InstancesList << instanceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRestoreTaskDetail请求参数结构体
      class DescribeRestoreTaskDetailRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param BackUpJobId: 任务id
        # @type BackUpJobId: Integer

        attr_accessor :InstanceId, :BackUpJobId

        def initialize(instanceid=nil, backupjobid=nil)
          @InstanceId = instanceid
          @BackUpJobId = backupjobid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackUpJobId = params['BackUpJobId']
        end
      end

      # DescribeRestoreTaskDetail返回参数结构体
      class DescribeRestoreTaskDetailResponse < TencentCloud::Common::AbstractModel
        # @param RestoreStatus: 恢复任务进度详情
        # @type RestoreStatus: Array
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RestoreStatus, :ErrorMsg, :RequestId

        def initialize(restorestatus=nil, errormsg=nil, requestid=nil)
          @RestoreStatus = restorestatus
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RestoreStatus'].nil?
            @RestoreStatus = []
            params['RestoreStatus'].each do |i|
              restorestatus_tmp = RestoreStatus.new
              restorestatus_tmp.deserialize(i)
              @RestoreStatus << restorestatus_tmp
            end
          end
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSlowQueryRecordsDownload请求参数结构体
      class DescribeSlowQueryRecordsDownloadRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param QueryDurationMs: 慢查询时间
        # @type QueryDurationMs: Integer
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param DurationMs: 排序参数
        # @type DurationMs: String
        # @param Sql: 查询sql
        # @type Sql: String
        # @param ReadRows: 排序参数
        # @type ReadRows: String
        # @param ResultBytes: 排序参数
        # @type ResultBytes: String
        # @param MemoryUsage: 排序参数
        # @type MemoryUsage: String
        # @param IsQuery: IsQuery条件
        # @type IsQuery: Integer
        # @param DbName: 数据库名称
        # @type DbName: Array
        # @param CatalogName: catalog名称
        # @type CatalogName: Array
        # @param SortField: 排序字段
        # @type SortField: String
        # @param SortOrder: 排序方式
        # @type SortOrder: String
        # @param UserName: user
        # @type UserName: String
        # @param ComputeGroups: 计算组列表
        # @type ComputeGroups: Array

        attr_accessor :InstanceId, :QueryDurationMs, :StartTime, :EndTime, :DurationMs, :Sql, :ReadRows, :ResultBytes, :MemoryUsage, :IsQuery, :DbName, :CatalogName, :SortField, :SortOrder, :UserName, :ComputeGroups

        def initialize(instanceid=nil, querydurationms=nil, starttime=nil, endtime=nil, durationms=nil, sql=nil, readrows=nil, resultbytes=nil, memoryusage=nil, isquery=nil, dbname=nil, catalogname=nil, sortfield=nil, sortorder=nil, username=nil, computegroups=nil)
          @InstanceId = instanceid
          @QueryDurationMs = querydurationms
          @StartTime = starttime
          @EndTime = endtime
          @DurationMs = durationms
          @Sql = sql
          @ReadRows = readrows
          @ResultBytes = resultbytes
          @MemoryUsage = memoryusage
          @IsQuery = isquery
          @DbName = dbname
          @CatalogName = catalogname
          @SortField = sortfield
          @SortOrder = sortorder
          @UserName = username
          @ComputeGroups = computegroups
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @QueryDurationMs = params['QueryDurationMs']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @DurationMs = params['DurationMs']
          @Sql = params['Sql']
          @ReadRows = params['ReadRows']
          @ResultBytes = params['ResultBytes']
          @MemoryUsage = params['MemoryUsage']
          @IsQuery = params['IsQuery']
          @DbName = params['DbName']
          @CatalogName = params['CatalogName']
          @SortField = params['SortField']
          @SortOrder = params['SortOrder']
          @UserName = params['UserName']
          @ComputeGroups = params['ComputeGroups']
        end
      end

      # DescribeSlowQueryRecordsDownload返回参数结构体
      class DescribeSlowQueryRecordsDownloadResponse < TencentCloud::Common::AbstractModel
        # @param CosUrl: cos地址
        # @type CosUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CosUrl, :RequestId

        def initialize(cosurl=nil, requestid=nil)
          @CosUrl = cosurl
          @RequestId = requestid
        end

        def deserialize(params)
          @CosUrl = params['CosUrl']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSlowQueryRecords请求参数结构体
      class DescribeSlowQueryRecordsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param QueryDurationMs: 慢查询时间
        # @type QueryDurationMs: Integer
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param PageSize: 分页
        # @type PageSize: Integer
        # @param PageNum: 分页
        # @type PageNum: Integer
        # @param DurationMs: 排序参数
        # @type DurationMs: String
        # @param DbName: 数据库名称
        # @type DbName: Array
        # @param IsQuery: 是否是查询，0：否， 1：是
        # @type IsQuery: Integer
        # @param CatalogName: catalog名称
        # @type CatalogName: Array
        # @param Sql: sql名
        # @type Sql: String
        # @param ReadRows: ReadRows排序字段
        # @type ReadRows: String
        # @param ResultBytes: ResultBytes排序字段
        # @type ResultBytes: String
        # @param MemoryUsage: MemoryUsage排序字段
        # @type MemoryUsage: String
        # @param SortField: 排序字段
        # @type SortField: String
        # @param SortOrder: 排序方式
        # @type SortOrder: String
        # @param UserName: user
        # @type UserName: String
        # @param ComputeGroups: 计算组列表
        # @type ComputeGroups: Array

        attr_accessor :InstanceId, :QueryDurationMs, :StartTime, :EndTime, :PageSize, :PageNum, :DurationMs, :DbName, :IsQuery, :CatalogName, :Sql, :ReadRows, :ResultBytes, :MemoryUsage, :SortField, :SortOrder, :UserName, :ComputeGroups

        def initialize(instanceid=nil, querydurationms=nil, starttime=nil, endtime=nil, pagesize=nil, pagenum=nil, durationms=nil, dbname=nil, isquery=nil, catalogname=nil, sql=nil, readrows=nil, resultbytes=nil, memoryusage=nil, sortfield=nil, sortorder=nil, username=nil, computegroups=nil)
          @InstanceId = instanceid
          @QueryDurationMs = querydurationms
          @StartTime = starttime
          @EndTime = endtime
          @PageSize = pagesize
          @PageNum = pagenum
          @DurationMs = durationms
          @DbName = dbname
          @IsQuery = isquery
          @CatalogName = catalogname
          @Sql = sql
          @ReadRows = readrows
          @ResultBytes = resultbytes
          @MemoryUsage = memoryusage
          @SortField = sortfield
          @SortOrder = sortorder
          @UserName = username
          @ComputeGroups = computegroups
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @QueryDurationMs = params['QueryDurationMs']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
          @DurationMs = params['DurationMs']
          @DbName = params['DbName']
          @IsQuery = params['IsQuery']
          @CatalogName = params['CatalogName']
          @Sql = params['Sql']
          @ReadRows = params['ReadRows']
          @ResultBytes = params['ResultBytes']
          @MemoryUsage = params['MemoryUsage']
          @SortField = params['SortField']
          @SortOrder = params['SortOrder']
          @UserName = params['UserName']
          @ComputeGroups = params['ComputeGroups']
        end
      end

      # DescribeSlowQueryRecords返回参数结构体
      class DescribeSlowQueryRecordsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param SlowQueryRecords: 记录列表
        # @type SlowQueryRecords: Array
        # @param DBNameList: 所有数据库名
        # @type DBNameList: Array
        # @param CatalogNameList: 所有catalog名
        # @type CatalogNameList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SlowQueryRecords, :DBNameList, :CatalogNameList, :RequestId

        def initialize(totalcount=nil, slowqueryrecords=nil, dbnamelist=nil, catalognamelist=nil, requestid=nil)
          @TotalCount = totalcount
          @SlowQueryRecords = slowqueryrecords
          @DBNameList = dbnamelist
          @CatalogNameList = catalognamelist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SlowQueryRecords'].nil?
            @SlowQueryRecords = []
            params['SlowQueryRecords'].each do |i|
              slowqueryrecord_tmp = SlowQueryRecord.new
              slowqueryrecord_tmp.deserialize(i)
              @SlowQueryRecords << slowqueryrecord_tmp
            end
          end
          @DBNameList = params['DBNameList']
          @CatalogNameList = params['CatalogNameList']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSpec请求参数结构体
      class DescribeSpecRequest < TencentCloud::Common::AbstractModel
        # @param Zone: 地域信息，例如"ap-guangzhou-1"
        # @type Zone: String
        # @param PayMode: 计费类型，PREPAID 包年包月，POSTPAID_BY_HOUR 按量计费
        # @type PayMode: String
        # @param Zones: 多可用区
        # @type Zones: Array
        # @param SpecName: 机型名称
        # @type SpecName: String
        # @param IsSSC: 是否存算分离
        # @type IsSSC: Boolean

        attr_accessor :Zone, :PayMode, :Zones, :SpecName, :IsSSC

        def initialize(zone=nil, paymode=nil, zones=nil, specname=nil, isssc=nil)
          @Zone = zone
          @PayMode = paymode
          @Zones = zones
          @SpecName = specname
          @IsSSC = isssc
        end

        def deserialize(params)
          @Zone = params['Zone']
          @PayMode = params['PayMode']
          @Zones = params['Zones']
          @SpecName = params['SpecName']
          @IsSSC = params['IsSSC']
        end
      end

      # DescribeSpec返回参数结构体
      class DescribeSpecResponse < TencentCloud::Common::AbstractModel
        # @param MasterSpec: fe节点规格描述
        # @type MasterSpec: Array
        # @param CoreSpec: be节点规格描述
        # @type CoreSpec: Array
        # @param AttachCBSSpec: 云盘列表
        # @type AttachCBSSpec: Array
        # @param CNSpec: cn节点列表
        # @type CNSpec: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MasterSpec, :CoreSpec, :AttachCBSSpec, :CNSpec, :RequestId

        def initialize(masterspec=nil, corespec=nil, attachcbsspec=nil, cnspec=nil, requestid=nil)
          @MasterSpec = masterspec
          @CoreSpec = corespec
          @AttachCBSSpec = attachcbsspec
          @CNSpec = cnspec
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MasterSpec'].nil?
            @MasterSpec = []
            params['MasterSpec'].each do |i|
              resourcespec_tmp = ResourceSpec.new
              resourcespec_tmp.deserialize(i)
              @MasterSpec << resourcespec_tmp
            end
          end
          unless params['CoreSpec'].nil?
            @CoreSpec = []
            params['CoreSpec'].each do |i|
              resourcespec_tmp = ResourceSpec.new
              resourcespec_tmp.deserialize(i)
              @CoreSpec << resourcespec_tmp
            end
          end
          unless params['AttachCBSSpec'].nil?
            @AttachCBSSpec = []
            params['AttachCBSSpec'].each do |i|
              diskspec_tmp = DiskSpec.new
              diskspec_tmp.deserialize(i)
              @AttachCBSSpec << diskspec_tmp
            end
          end
          unless params['CNSpec'].nil?
            @CNSpec = []
            params['CNSpec'].each do |i|
              resourcespec_tmp = ResourceSpec.new
              resourcespec_tmp.deserialize(i)
              @CNSpec << resourcespec_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSqlApis请求参数结构体
      class DescribeSqlApisRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param ApiType: GetUsers：获取用户列表；
        # GetDatabases：获取数据库列表；
        # GetTables：获取数据库表列表；
        # GetUserPrivilegesV2：获取用户下的权限，粒度到表级别；
        # DeleteUser：删除用户；
        # GetCatalog：获取Catalog列表；
        # @type ApiType: String
        # @param UserName: 用户名称
        # @type UserName: String
        # @param WhiteHost: 用户链接来自的 IP
        # @type WhiteHost: String
        # @param Catalog: catalog名称
        # @type Catalog: String
        # @param Catalogs: catalog集合
        # @type Catalogs: Array
        # @param DatabaseName: 数据库名
        # @type DatabaseName: String
        # @param TableName: 表名
        # @type TableName: String
        # @param UserNames: 用户名列表
        # @type UserNames: Array

        attr_accessor :InstanceId, :ApiType, :UserName, :WhiteHost, :Catalog, :Catalogs, :DatabaseName, :TableName, :UserNames

        def initialize(instanceid=nil, apitype=nil, username=nil, whitehost=nil, catalog=nil, catalogs=nil, databasename=nil, tablename=nil, usernames=nil)
          @InstanceId = instanceid
          @ApiType = apitype
          @UserName = username
          @WhiteHost = whitehost
          @Catalog = catalog
          @Catalogs = catalogs
          @DatabaseName = databasename
          @TableName = tablename
          @UserNames = usernames
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ApiType = params['ApiType']
          @UserName = params['UserName']
          @WhiteHost = params['WhiteHost']
          @Catalog = params['Catalog']
          @Catalogs = params['Catalogs']
          @DatabaseName = params['DatabaseName']
          @TableName = params['TableName']
          @UserNames = params['UserNames']
        end
      end

      # DescribeSqlApis返回参数结构体
      class DescribeSqlApisResponse < TencentCloud::Common::AbstractModel
        # @param ReturnData: 返回的查询数据，大部分情况是list，也可能是bool
        # @type ReturnData: String
        # @param ErrorMsg: 错误消息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnData, :ErrorMsg, :RequestId

        def initialize(returndata=nil, errormsg=nil, requestid=nil)
          @ReturnData = returndata
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnData = params['ReturnData']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTableList请求参数结构体
      class DescribeTableListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 资源ID，建表所用的TCHouse-D资源ID。
        # @type InstanceId: String
        # @param DbName: 需要获取表列表的库
        # @type DbName: String
        # @param UserName: 使用该用户进行操作，该用户需要有对应的权限。如果该TCHouse-D集群使用CAM用户注册内核账户，则不需要填写
        # @type UserName: String
        # @param PassWord: 用户对应的密码。如果该TCHouse-D集群使用CAM用户注册内核账户，则不需要填写
        # @type PassWord: String
        # @param CatalogName: 查询库所在的数据源，不填则默认为内部数据源（internal）。
        # @type CatalogName: String

        attr_accessor :InstanceId, :DbName, :UserName, :PassWord, :CatalogName

        def initialize(instanceid=nil, dbname=nil, username=nil, password=nil, catalogname=nil)
          @InstanceId = instanceid
          @DbName = dbname
          @UserName = username
          @PassWord = password
          @CatalogName = catalogname
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @DbName = params['DbName']
          @UserName = params['UserName']
          @PassWord = params['PassWord']
          @CatalogName = params['CatalogName']
        end
      end

      # DescribeTableList返回参数结构体
      class DescribeTableListResponse < TencentCloud::Common::AbstractModel
        # @param TableNames: 表名列表
        # @type TableNames: Array
        # @param Message: 错误信息
        # @type Message: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TableNames, :Message, :RequestId

        def initialize(tablenames=nil, message=nil, requestid=nil)
          @TableNames = tablenames
          @Message = message
          @RequestId = requestid
        end

        def deserialize(params)
          @TableNames = params['TableNames']
          @Message = params['Message']
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserBindWorkloadGroup请求参数结构体
      class DescribeUserBindWorkloadGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeUserBindWorkloadGroup返回参数结构体
      class DescribeUserBindWorkloadGroupResponse < TencentCloud::Common::AbstractModel
        # @param UserBindInfos: 用户绑定资源组信息
        # @type UserBindInfos: Array
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UserBindInfos, :ErrorMsg, :RequestId

        def initialize(userbindinfos=nil, errormsg=nil, requestid=nil)
          @UserBindInfos = userbindinfos
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['UserBindInfos'].nil?
            @UserBindInfos = []
            params['UserBindInfos'].each do |i|
              userworkloadgroup_tmp = UserWorkloadGroup.new
              userworkloadgroup_tmp.deserialize(i)
              @UserBindInfos << userworkloadgroup_tmp
            end
          end
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeWorkloadGroup请求参数结构体
      class DescribeWorkloadGroupRequest < TencentCloud::Common::AbstractModel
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

      # DescribeWorkloadGroup返回参数结构体
      class DescribeWorkloadGroupResponse < TencentCloud::Common::AbstractModel
        # @param WorkloadGroups: <p>资源组信息</p>
        # @type WorkloadGroups: Array
        # @param Status: <p>是否开启资源组：开启-open、关闭-close</p>
        # @type Status: String
        # @param NeedPodRebuild: <p>是否需要重建</p>
        # @type NeedPodRebuild: Boolean
        # @param ErrorMsg: <p>错误信息</p>
        # @type ErrorMsg: String
        # @param MonitorStatus: <p>是否开启监控，0：未开启，1：开启</p>
        # @type MonitorStatus: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WorkloadGroups, :Status, :NeedPodRebuild, :ErrorMsg, :MonitorStatus, :RequestId

        def initialize(workloadgroups=nil, status=nil, needpodrebuild=nil, errormsg=nil, monitorstatus=nil, requestid=nil)
          @WorkloadGroups = workloadgroups
          @Status = status
          @NeedPodRebuild = needpodrebuild
          @ErrorMsg = errormsg
          @MonitorStatus = monitorstatus
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['WorkloadGroups'].nil?
            @WorkloadGroups = []
            params['WorkloadGroups'].each do |i|
              workloadgroupconfig_tmp = WorkloadGroupConfig.new
              workloadgroupconfig_tmp.deserialize(i)
              @WorkloadGroups << workloadgroupconfig_tmp
            end
          end
          @Status = params['Status']
          @NeedPodRebuild = params['NeedPodRebuild']
          @ErrorMsg = params['ErrorMsg']
          @MonitorStatus = params['MonitorStatus']
          @RequestId = params['RequestId']
        end
      end

      # DestroyInstance请求参数结构体
      class DestroyInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DestroyInstance返回参数结构体
      class DestroyInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 流程ID
        # @type FlowId: String
        # @param InstanceId: 集群ID
        # @type InstanceId: String
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :InstanceId, :ErrorMsg, :RequestId

        def initialize(flowid=nil, instanceid=nil, errormsg=nil, requestid=nil)
          @FlowId = flowid
          @InstanceId = instanceid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @InstanceId = params['InstanceId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 磁盘规格描述
      class DiskSpec < TencentCloud::Common::AbstractModel
        # @param DiskType: 磁盘类型，例如“CLOUD_SSD", "LOCAL_SSD"等
        # @type DiskType: String
        # @param DiskDesc: 磁盘类型说明，例如"云SSD", "本地SSD"等
        # @type DiskDesc: String
        # @param MinDiskSize: 磁盘最小规格大小，单位G
        # @type MinDiskSize: Integer
        # @param MaxDiskSize: 磁盘最大规格大小，单位G
        # @type MaxDiskSize: Integer
        # @param DiskCount: 磁盘数目
        # @type DiskCount: Integer

        attr_accessor :DiskType, :DiskDesc, :MinDiskSize, :MaxDiskSize, :DiskCount

        def initialize(disktype=nil, diskdesc=nil, mindisksize=nil, maxdisksize=nil, diskcount=nil)
          @DiskType = disktype
          @DiskDesc = diskdesc
          @MinDiskSize = mindisksize
          @MaxDiskSize = maxdisksize
          @DiskCount = diskcount
        end

        def deserialize(params)
          @DiskType = params['DiskType']
          @DiskDesc = params['DiskDesc']
          @MinDiskSize = params['MinDiskSize']
          @MaxDiskSize = params['MaxDiskSize']
          @DiskCount = params['DiskCount']
        end
      end

      # 外部doris集群的连接信息
      class DorisSourceInfo < TencentCloud::Common::AbstractModel
        # @param Host: doris集群的fe的ip
        # @type Host: String
        # @param Port: doris集群的fe的端口号
        # @type Port: Integer
        # @param User: doris集群的账号
        # @type User: String
        # @param Password: base64编码的doris集群对应用户的密码
        # @type Password: String

        attr_accessor :Host, :Port, :User, :Password

        def initialize(host=nil, port=nil, user=nil, password=nil)
          @Host = host
          @Port = port
          @User = user
          @Password = password
        end

        def deserialize(params)
          @Host = params['Host']
          @Port = params['Port']
          @User = params['User']
          @Password = params['Password']
        end
      end

      # 前端规则描述
      class FrontEndRule < TencentCloud::Common::AbstractModel
        # @param ID: id序列
        # @type ID: Integer
        # @param Name: 规则名称
        # @type Name: String
        # @param Rule: 详细规则
        # @type Rule: String

        attr_accessor :ID, :Name, :Rule

        def initialize(id=nil, name=nil, rule=nil)
          @ID = id
          @Name = name
          @Rule = rule
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @Rule = params['Rule']
        end
      end

      # KV配置
      class InstanceConfigItem < TencentCloud::Common::AbstractModel
        # @param ConfKey: key
        # @type ConfKey: String
        # @param ConfValue: value
        # @type ConfValue: String

        attr_accessor :ConfKey, :ConfValue

        def initialize(confkey=nil, confvalue=nil)
          @ConfKey = confkey
          @ConfValue = confvalue
        end

        def deserialize(params)
          @ConfKey = params['ConfKey']
          @ConfValue = params['ConfValue']
        end
      end

      # Instance表detail字段
      class InstanceDetail < TencentCloud::Common::AbstractModel
        # @param EnableAlarmStrategy: 告警策略是否可用
        # @type EnableAlarmStrategy: Boolean

        attr_accessor :EnableAlarmStrategy

        def initialize(enablealarmstrategy=nil)
          @EnableAlarmStrategy = enablealarmstrategy
        end

        def deserialize(params)
          @EnableAlarmStrategy = params['EnableAlarmStrategy']
        end
      end

      # 实例描述信息
      class InstanceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群实例ID, &quot;cdwdoris-xxxx&quot; 字符串类型</p>
        # @type InstanceId: String
        # @param InstanceName: <p>集群实例名称</p>
        # @type InstanceName: String
        # @param Status: <p>状态,<br>Init  创建中<br>Serving   运行中<br>Isolated   已隔离<br>Changing  变更中</p>
        # @type Status: String
        # @param Version: <p>版本</p>
        # @type Version: String
        # @param Region: <p>地域, ap-guangzhou</p>
        # @type Region: String
        # @param Zone: <p>可用区， ap-guangzhou-3</p>
        # @type Zone: String
        # @param VpcId: <p>私有网络名称</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网名称</p>
        # @type SubnetId: String
        # @param PayMode: <p>付费类型，&quot;hour&quot;, &quot;prepay&quot;</p>
        # @type PayMode: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param ExpireTime: <p>过期时间</p>
        # @type ExpireTime: String
        # @param MasterSummary: <p>数据节点描述信息</p>
        # @type MasterSummary: :class:`Tencentcloud::Cdwdoris.v20211228.models.NodesSummary`
        # @param CoreSummary: <p>zookeeper节点描述信息</p>
        # @type CoreSummary: :class:`Tencentcloud::Cdwdoris.v20211228.models.NodesSummary`
        # @param HA: <p>高可用，&quot;true&quot; &quot;false&quot;</p>
        # @type HA: String
        # @param HaType: <p>高可用类型：<br>0：非高可用<br>1：读高可用<br>2：读写高可用。</p>
        # @type HaType: Integer
        # @param AccessInfo: <p>访问地址，例如 &quot;10.0.0.1:9000&quot;</p>
        # @type AccessInfo: String
        # @param Id: <p>记录ID，数值型</p>
        # @type Id: Integer
        # @param RegionId: <p>regionId, 表示地域</p>
        # @type RegionId: Integer
        # @param ZoneDesc: <p>可用区说明，例如 &quot;广州三区&quot;</p>
        # @type ZoneDesc: String
        # @param FlowMsg: <p>错误流程说明信息</p>
        # @type FlowMsg: String
        # @param StatusDesc: <p>状态描述，例如“运行中”等</p>
        # @type StatusDesc: String
        # @param RenewFlag: <p>自动续费标记</p>
        # @type RenewFlag: Boolean
        # @param Tags: <p>标签列表</p>
        # @type Tags: Array
        # @param Monitor: <p>监控信息</p>
        # @type Monitor: String
        # @param HasClsTopic: <p>是否开通日志</p>
        # @type HasClsTopic: Boolean
        # @param ClsTopicId: <p>日志主题ID</p>
        # @type ClsTopicId: String
        # @param ClsLogSetId: <p>日志集ID</p>
        # @type ClsLogSetId: String
        # @param EnableXMLConfig: <p>是否支持xml配置管理</p>
        # @type EnableXMLConfig: Integer
        # @param RegionDesc: <p>区域</p>
        # @type RegionDesc: String
        # @param Eip: <p>弹性网卡地址</p>
        # @type Eip: String
        # @param CosMoveFactor: <p>冷热分层系数</p>
        # @type CosMoveFactor: Integer
        # @param Kind: <p>external/local/yunti</p>
        # @type Kind: String
        # @param CosBucketName: <p>cos桶</p>
        # @type CosBucketName: String
        # @param CanAttachCbs: <p>cbs</p>
        # @type CanAttachCbs: Boolean
        # @param BuildVersion: <p>小版本</p>
        # @type BuildVersion: String
        # @param Components: <p>组件信息<br>注：这里返回类型实际为map[string]struct类型，并非显示的string类型，可以参考“示例值”进行数据的解析。</p>
        # @type Components: String
        # @param IfExistCatalog: <p>判断审计日志表是否有catalog字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IfExistCatalog: Integer
        # @param Characteristic: <p>页面特性，用于前端屏蔽一些页面入口</p>
        # @type Characteristic: Array
        # @param RestartTimeout: <p>超时时间 单位s</p>
        # @type RestartTimeout: String
        # @param GraceShutdownWaitSeconds: <p>内核优雅重启超时时间，如果为-1说明未设置</p>
        # @type GraceShutdownWaitSeconds: String
        # @param CaseSensitive: <p>表名大小写是否敏感，0：敏感；1：不敏感，以小写进行比较；2：不敏感，表名改为以小写存储</p>
        # @type CaseSensitive: Integer
        # @param IsWhiteSGs: <p>用户是否可以绑定安全组</p>
        # @type IsWhiteSGs: Boolean
        # @param BindSGs: <p>已绑定的安全组信息</p>
        # @type BindSGs: Array
        # @param EnableMultiZones: <p>是否为多可用区</p>
        # @type EnableMultiZones: Boolean
        # @param UserNetworkInfos: <p>用户可用区和子网信息</p>
        # @type UserNetworkInfos: String
        # @param EnableCoolDown: <p>是否启用冷热分层。0：未开启 1：已开启</p>
        # @type EnableCoolDown: Integer
        # @param CoolDownBucket: <p>冷热分层使用COS桶</p>
        # @type CoolDownBucket: String
        # @param Details: <p>实例扩展信息</p>
        # @type Details: :class:`Tencentcloud::Cdwdoris.v20211228.models.InstanceDetail`
        # @param EnableDlc: <p>是否启用DLC 0:关闭 1:开启</p>
        # @type EnableDlc: Integer
        # @param AccountType: <p>账户类型 0:普通用户 1:CAM用户</p>
        # @type AccountType: Integer
        # @param MonitorMode: <p>监控模式 0: 老监控 1：新监控</p>
        # @type MonitorMode: Integer
        # @param CNSummary: <p>cn节点信息</p>
        # @type CNSummary: :class:`Tencentcloud::Cdwdoris.v20211228.models.NodesSummary`
        # @param ComputeGroupCount: <p>计算组个数</p>
        # @type ComputeGroupCount: Integer
        # @param CosStorageSize: <p>存算分离cos存储数据</p>
        # @type CosStorageSize: Float
        # @param IsMasterNonVM: <p>存算分离的指标 当是true 不支持新建计算组</p>
        # @type IsMasterNonVM: Boolean
        # @param CosPkgCapacity: <p>Cos容量包大小</p>
        # @type CosPkgCapacity: Integer
        # @param UseManagedBucket: <p>集群是否使用托管桶</p>
        # @type UseManagedBucket: Boolean
        # @param InstanceType: <p>集群类型</p>
        # @type InstanceType: String
        # @param MasterInstance: <p>对应主集群</p>
        # @type MasterInstance: String
        # @param SlaveInstances: <p>对应备集群</p>
        # @type SlaveInstances: Array
        # @param SyncerIp: <p>ccr服务部署节点ip</p>
        # @type SyncerIp: String
        # @param EnableSqlConv: <p>是否支持sql convertor</p>
        # @type EnableSqlConv: Integer
        # @param TimeZone: <p>集群时区，默认+08:00</p>
        # @type TimeZone: String
        # @param CacheDiskType: <p>缓存盘介质：任一计算组为单副本SSD即ELASTIC_REMOTE_SSD（不支持变配多可用区部署等），否则为默认计算组介质；非存算分离为空</p>
        # @type CacheDiskType: String
        # @param SslFingerprint: <p>SSL指纹</p>
        # @type SslFingerprint: String
        # @param SslExpireTime: <p>SSL过期时间</p>
        # @type SslExpireTime: String
        # @param SslCertSource: <p>SSL证书来源</p>
        # @type SslCertSource: String
        # @param KernelUpgradeInfo: <p>内核升级信息</p>
        # @type KernelUpgradeInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.KernelUpgradeInfo`
        # @param RangerDorisEnabled: <p>集群是否开启内表 Ranger 鉴权</p>
        # @type RangerDorisEnabled: Boolean

        attr_accessor :InstanceId, :InstanceName, :Status, :Version, :Region, :Zone, :VpcId, :SubnetId, :PayMode, :CreateTime, :ExpireTime, :MasterSummary, :CoreSummary, :HA, :HaType, :AccessInfo, :Id, :RegionId, :ZoneDesc, :FlowMsg, :StatusDesc, :RenewFlag, :Tags, :Monitor, :HasClsTopic, :ClsTopicId, :ClsLogSetId, :EnableXMLConfig, :RegionDesc, :Eip, :CosMoveFactor, :Kind, :CosBucketName, :CanAttachCbs, :BuildVersion, :Components, :IfExistCatalog, :Characteristic, :RestartTimeout, :GraceShutdownWaitSeconds, :CaseSensitive, :IsWhiteSGs, :BindSGs, :EnableMultiZones, :UserNetworkInfos, :EnableCoolDown, :CoolDownBucket, :Details, :EnableDlc, :AccountType, :MonitorMode, :CNSummary, :ComputeGroupCount, :CosStorageSize, :IsMasterNonVM, :CosPkgCapacity, :UseManagedBucket, :InstanceType, :MasterInstance, :SlaveInstances, :SyncerIp, :EnableSqlConv, :TimeZone, :CacheDiskType, :SslFingerprint, :SslExpireTime, :SslCertSource, :KernelUpgradeInfo, :RangerDorisEnabled
        extend Gem::Deprecate
        deprecate :IfExistCatalog, :none, 2026, 12
        deprecate :IfExistCatalog=, :none, 2026, 12

        def initialize(instanceid=nil, instancename=nil, status=nil, version=nil, region=nil, zone=nil, vpcid=nil, subnetid=nil, paymode=nil, createtime=nil, expiretime=nil, mastersummary=nil, coresummary=nil, ha=nil, hatype=nil, accessinfo=nil, id=nil, regionid=nil, zonedesc=nil, flowmsg=nil, statusdesc=nil, renewflag=nil, tags=nil, monitor=nil, hasclstopic=nil, clstopicid=nil, clslogsetid=nil, enablexmlconfig=nil, regiondesc=nil, eip=nil, cosmovefactor=nil, kind=nil, cosbucketname=nil, canattachcbs=nil, buildversion=nil, components=nil, ifexistcatalog=nil, characteristic=nil, restarttimeout=nil, graceshutdownwaitseconds=nil, casesensitive=nil, iswhitesgs=nil, bindsgs=nil, enablemultizones=nil, usernetworkinfos=nil, enablecooldown=nil, cooldownbucket=nil, details=nil, enabledlc=nil, accounttype=nil, monitormode=nil, cnsummary=nil, computegroupcount=nil, cosstoragesize=nil, ismasternonvm=nil, cospkgcapacity=nil, usemanagedbucket=nil, instancetype=nil, masterinstance=nil, slaveinstances=nil, syncerip=nil, enablesqlconv=nil, timezone=nil, cachedisktype=nil, sslfingerprint=nil, sslexpiretime=nil, sslcertsource=nil, kernelupgradeinfo=nil, rangerdorisenabled=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Status = status
          @Version = version
          @Region = region
          @Zone = zone
          @VpcId = vpcid
          @SubnetId = subnetid
          @PayMode = paymode
          @CreateTime = createtime
          @ExpireTime = expiretime
          @MasterSummary = mastersummary
          @CoreSummary = coresummary
          @HA = ha
          @HaType = hatype
          @AccessInfo = accessinfo
          @Id = id
          @RegionId = regionid
          @ZoneDesc = zonedesc
          @FlowMsg = flowmsg
          @StatusDesc = statusdesc
          @RenewFlag = renewflag
          @Tags = tags
          @Monitor = monitor
          @HasClsTopic = hasclstopic
          @ClsTopicId = clstopicid
          @ClsLogSetId = clslogsetid
          @EnableXMLConfig = enablexmlconfig
          @RegionDesc = regiondesc
          @Eip = eip
          @CosMoveFactor = cosmovefactor
          @Kind = kind
          @CosBucketName = cosbucketname
          @CanAttachCbs = canattachcbs
          @BuildVersion = buildversion
          @Components = components
          @IfExistCatalog = ifexistcatalog
          @Characteristic = characteristic
          @RestartTimeout = restarttimeout
          @GraceShutdownWaitSeconds = graceshutdownwaitseconds
          @CaseSensitive = casesensitive
          @IsWhiteSGs = iswhitesgs
          @BindSGs = bindsgs
          @EnableMultiZones = enablemultizones
          @UserNetworkInfos = usernetworkinfos
          @EnableCoolDown = enablecooldown
          @CoolDownBucket = cooldownbucket
          @Details = details
          @EnableDlc = enabledlc
          @AccountType = accounttype
          @MonitorMode = monitormode
          @CNSummary = cnsummary
          @ComputeGroupCount = computegroupcount
          @CosStorageSize = cosstoragesize
          @IsMasterNonVM = ismasternonvm
          @CosPkgCapacity = cospkgcapacity
          @UseManagedBucket = usemanagedbucket
          @InstanceType = instancetype
          @MasterInstance = masterinstance
          @SlaveInstances = slaveinstances
          @SyncerIp = syncerip
          @EnableSqlConv = enablesqlconv
          @TimeZone = timezone
          @CacheDiskType = cachedisktype
          @SslFingerprint = sslfingerprint
          @SslExpireTime = sslexpiretime
          @SslCertSource = sslcertsource
          @KernelUpgradeInfo = kernelupgradeinfo
          @RangerDorisEnabled = rangerdorisenabled
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Status = params['Status']
          @Version = params['Version']
          @Region = params['Region']
          @Zone = params['Zone']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @PayMode = params['PayMode']
          @CreateTime = params['CreateTime']
          @ExpireTime = params['ExpireTime']
          unless params['MasterSummary'].nil?
            @MasterSummary = NodesSummary.new
            @MasterSummary.deserialize(params['MasterSummary'])
          end
          unless params['CoreSummary'].nil?
            @CoreSummary = NodesSummary.new
            @CoreSummary.deserialize(params['CoreSummary'])
          end
          @HA = params['HA']
          @HaType = params['HaType']
          @AccessInfo = params['AccessInfo']
          @Id = params['Id']
          @RegionId = params['RegionId']
          @ZoneDesc = params['ZoneDesc']
          @FlowMsg = params['FlowMsg']
          @StatusDesc = params['StatusDesc']
          @RenewFlag = params['RenewFlag']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @Monitor = params['Monitor']
          @HasClsTopic = params['HasClsTopic']
          @ClsTopicId = params['ClsTopicId']
          @ClsLogSetId = params['ClsLogSetId']
          @EnableXMLConfig = params['EnableXMLConfig']
          @RegionDesc = params['RegionDesc']
          @Eip = params['Eip']
          @CosMoveFactor = params['CosMoveFactor']
          @Kind = params['Kind']
          @CosBucketName = params['CosBucketName']
          @CanAttachCbs = params['CanAttachCbs']
          @BuildVersion = params['BuildVersion']
          @Components = params['Components']
          @IfExistCatalog = params['IfExistCatalog']
          @Characteristic = params['Characteristic']
          @RestartTimeout = params['RestartTimeout']
          @GraceShutdownWaitSeconds = params['GraceShutdownWaitSeconds']
          @CaseSensitive = params['CaseSensitive']
          @IsWhiteSGs = params['IsWhiteSGs']
          @BindSGs = params['BindSGs']
          @EnableMultiZones = params['EnableMultiZones']
          @UserNetworkInfos = params['UserNetworkInfos']
          @EnableCoolDown = params['EnableCoolDown']
          @CoolDownBucket = params['CoolDownBucket']
          unless params['Details'].nil?
            @Details = InstanceDetail.new
            @Details.deserialize(params['Details'])
          end
          @EnableDlc = params['EnableDlc']
          @AccountType = params['AccountType']
          @MonitorMode = params['MonitorMode']
          unless params['CNSummary'].nil?
            @CNSummary = NodesSummary.new
            @CNSummary.deserialize(params['CNSummary'])
          end
          @ComputeGroupCount = params['ComputeGroupCount']
          @CosStorageSize = params['CosStorageSize']
          @IsMasterNonVM = params['IsMasterNonVM']
          @CosPkgCapacity = params['CosPkgCapacity']
          @UseManagedBucket = params['UseManagedBucket']
          @InstanceType = params['InstanceType']
          @MasterInstance = params['MasterInstance']
          @SlaveInstances = params['SlaveInstances']
          @SyncerIp = params['SyncerIp']
          @EnableSqlConv = params['EnableSqlConv']
          @TimeZone = params['TimeZone']
          @CacheDiskType = params['CacheDiskType']
          @SslFingerprint = params['SslFingerprint']
          @SslExpireTime = params['SslExpireTime']
          @SslCertSource = params['SslCertSource']
          unless params['KernelUpgradeInfo'].nil?
            @KernelUpgradeInfo = KernelUpgradeInfo.new
            @KernelUpgradeInfo.deserialize(params['KernelUpgradeInfo'])
          end
          @RangerDorisEnabled = params['RangerDorisEnabled']
        end
      end

      # 实例节点描述信息
      class InstanceNode < TencentCloud::Common::AbstractModel
        # @param Ip: IP地址
        # @type Ip: String
        # @param Spec: 机型，如 S1
        # @type Spec: String
        # @param Core: cpu核数
        # @type Core: Integer
        # @param Memory: 内存大小
        # @type Memory: Integer
        # @param DiskType: 磁盘类型
        # @type DiskType: String
        # @param DiskSize: 磁盘大小
        # @type DiskSize: Integer
        # @param Role: 所属clickhouse cluster名称
        # @type Role: String
        # @param Status: 状态
        # @type Status: String
        # @param Rip: rip
        # @type Rip: String
        # @param FeRole: FE节点角色
        # @type FeRole: String
        # @param UUID: UUID
        # @type UUID: String
        # @param Zone: 可用区
        # @type Zone: String
        # @param VirtualZone: 虚拟可用区
        # @type VirtualZone: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ComputeGroupId: 计算组ID
        # @type ComputeGroupId: String

        attr_accessor :Ip, :Spec, :Core, :Memory, :DiskType, :DiskSize, :Role, :Status, :Rip, :FeRole, :UUID, :Zone, :VirtualZone, :CreateTime, :ComputeGroupId

        def initialize(ip=nil, spec=nil, core=nil, memory=nil, disktype=nil, disksize=nil, role=nil, status=nil, rip=nil, ferole=nil, uuid=nil, zone=nil, virtualzone=nil, createtime=nil, computegroupid=nil)
          @Ip = ip
          @Spec = spec
          @Core = core
          @Memory = memory
          @DiskType = disktype
          @DiskSize = disksize
          @Role = role
          @Status = status
          @Rip = rip
          @FeRole = ferole
          @UUID = uuid
          @Zone = zone
          @VirtualZone = virtualzone
          @CreateTime = createtime
          @ComputeGroupId = computegroupid
        end

        def deserialize(params)
          @Ip = params['Ip']
          @Spec = params['Spec']
          @Core = params['Core']
          @Memory = params['Memory']
          @DiskType = params['DiskType']
          @DiskSize = params['DiskSize']
          @Role = params['Role']
          @Status = params['Status']
          @Rip = params['Rip']
          @FeRole = params['FeRole']
          @UUID = params['UUID']
          @Zone = params['Zone']
          @VirtualZone = params['VirtualZone']
          @CreateTime = params['CreateTime']
          @ComputeGroupId = params['ComputeGroupId']
        end
      end

      # 集群操作描述
      class InstanceOperation < TencentCloud::Common::AbstractModel
        # @param Name: 操作名称，例如“create_instance"、“scaleout_instance”等
        # @type Name: String
        # @param Result: 操作结果，“Success"表示成功，”Fail"表示失败
        # @type Result: String
        # @param Desc: 操作名称描述，例如“创建”，“修改集群名称”等
        # @type Desc: String
        # @param Level: 操作级别，例如“Critical", "Normal"等
        # @type Level: String
        # @param LevelDesc: 操作级别描述，例如“高危”，“一般”等
        # @type LevelDesc: String
        # @param StartTime: 操作开始时间
        # @type StartTime: String
        # @param EndTime: 操作结束时间
        # @type EndTime: String
        # @param ResultDesc: 操作结果描述，例如“成功”，“失败”
        # @type ResultDesc: String
        # @param OperateUin: 操作用户ID
        # @type OperateUin: String
        # @param JobId: 操作对应的jobid
        # @type JobId: Integer
        # @param OperationDetail: 操作明细
        # @type OperationDetail: String
        # @param ComputerGroupId: 计算组id
        # @type ComputerGroupId: String

        attr_accessor :Name, :Result, :Desc, :Level, :LevelDesc, :StartTime, :EndTime, :ResultDesc, :OperateUin, :JobId, :OperationDetail, :ComputerGroupId

        def initialize(name=nil, result=nil, desc=nil, level=nil, leveldesc=nil, starttime=nil, endtime=nil, resultdesc=nil, operateuin=nil, jobid=nil, operationdetail=nil, computergroupid=nil)
          @Name = name
          @Result = result
          @Desc = desc
          @Level = level
          @LevelDesc = leveldesc
          @StartTime = starttime
          @EndTime = endtime
          @ResultDesc = resultdesc
          @OperateUin = operateuin
          @JobId = jobid
          @OperationDetail = operationdetail
          @ComputerGroupId = computergroupid
        end

        def deserialize(params)
          @Name = params['Name']
          @Result = params['Result']
          @Desc = params['Desc']
          @Level = params['Level']
          @LevelDesc = params['LevelDesc']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ResultDesc = params['ResultDesc']
          @OperateUin = params['OperateUin']
          @JobId = params['JobId']
          @OperationDetail = params['OperationDetail']
          @ComputerGroupId = params['ComputerGroupId']
        end
      end

      # 实例可升级的内核版本信息及预约升级信息。
      class KernelUpgradeInfo < TencentCloud::Common::AbstractModel
        # @param TargetVersion: <p>目标内核版本号</p>
        # @type TargetVersion: String
        # @param TargetBuildVersion: <p>目标内核完整构建版本号</p>
        # @type TargetBuildVersion: String
        # @param UpgradeContent: <p>内核版本升级内容说明</p>
        # @type UpgradeContent: String
        # @param RiskNotice: <p>升级风险提示</p>
        # @type RiskNotice: String
        # @param TaskId: <p>待执行的预约升级任务 ID</p>
        # @type TaskId: Integer
        # @param ExecuteTime: <p>预约升级时间，格式为 YYYY-MM-DD HH:mm:ss</p>
        # @type ExecuteTime: String

        attr_accessor :TargetVersion, :TargetBuildVersion, :UpgradeContent, :RiskNotice, :TaskId, :ExecuteTime

        def initialize(targetversion=nil, targetbuildversion=nil, upgradecontent=nil, risknotice=nil, taskid=nil, executetime=nil)
          @TargetVersion = targetversion
          @TargetBuildVersion = targetbuildversion
          @UpgradeContent = upgradecontent
          @RiskNotice = risknotice
          @TaskId = taskid
          @ExecuteTime = executetime
        end

        def deserialize(params)
          @TargetVersion = params['TargetVersion']
          @TargetBuildVersion = params['TargetBuildVersion']
          @UpgradeContent = params['UpgradeContent']
          @RiskNotice = params['RiskNotice']
          @TaskId = params['TaskId']
          @ExecuteTime = params['ExecuteTime']
        end
      end

      # ModifyClusterConfigs请求参数结构体
      class ModifyClusterConfigsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID，例如cdwch-xxxx
        # @type InstanceId: String
        # @param ModifyConfContext: 配置文件修改信息
        # @type ModifyConfContext: Array
        # @param Remark: 修改原因
        # @type Remark: String

        attr_accessor :InstanceId, :ModifyConfContext, :Remark

        def initialize(instanceid=nil, modifyconfcontext=nil, remark=nil)
          @InstanceId = instanceid
          @ModifyConfContext = modifyconfcontext
          @Remark = remark
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ModifyConfContext'].nil?
            @ModifyConfContext = []
            params['ModifyConfContext'].each do |i|
              configsubmitcontext_tmp = ConfigSubmitContext.new
              configsubmitcontext_tmp.deserialize(i)
              @ModifyConfContext << configsubmitcontext_tmp
            end
          end
          @Remark = params['Remark']
        end
      end

      # ModifyClusterConfigs返回参数结构体
      class ModifyClusterConfigsResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 流程相关信息
        # @type FlowId: Integer
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :ErrorMsg, :RequestId

        def initialize(flowid=nil, errormsg=nil, requestid=nil)
          @FlowId = flowid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCoolDownPolicy请求参数结构体
      class ModifyCoolDownPolicyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param PolicyName: 策略名称
        # @type PolicyName: String
        # @param CoolDownTtl: cooldown_ttl
        # @type CoolDownTtl: String
        # @param CoolDownDatetime: cooldown_datetime
        # @type CoolDownDatetime: String

        attr_accessor :InstanceId, :PolicyName, :CoolDownTtl, :CoolDownDatetime

        def initialize(instanceid=nil, policyname=nil, cooldownttl=nil, cooldowndatetime=nil)
          @InstanceId = instanceid
          @PolicyName = policyname
          @CoolDownTtl = cooldownttl
          @CoolDownDatetime = cooldowndatetime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @PolicyName = params['PolicyName']
          @CoolDownTtl = params['CoolDownTtl']
          @CoolDownDatetime = params['CoolDownDatetime']
        end
      end

      # ModifyCoolDownPolicy返回参数结构体
      class ModifyCoolDownPolicyResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstanceKeyValConfigs请求参数结构体
      class ModifyInstanceKeyValConfigsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param FileName: 文件名称
        # @type FileName: String
        # @param AddItems: 新增配置列表
        # @type AddItems: Array
        # @param UpdateItems: 更新配置列表
        # @type UpdateItems: Array
        # @param DelItems: 删除配置列表
        # @type DelItems: Array
        # @param Message: 备注（50字以内）
        # @type Message: String
        # @param HotUpdateItems: 热更新列表
        # @type HotUpdateItems: Array
        # @param DeleteItems: 删除配置列表
        # @type DeleteItems: :class:`Tencentcloud::Cdwdoris.v20211228.models.InstanceConfigItem`
        # @param IPAddress: ip地址
        # @type IPAddress: String

        attr_accessor :InstanceId, :FileName, :AddItems, :UpdateItems, :DelItems, :Message, :HotUpdateItems, :DeleteItems, :IPAddress

        def initialize(instanceid=nil, filename=nil, additems=nil, updateitems=nil, delitems=nil, message=nil, hotupdateitems=nil, deleteitems=nil, ipaddress=nil)
          @InstanceId = instanceid
          @FileName = filename
          @AddItems = additems
          @UpdateItems = updateitems
          @DelItems = delitems
          @Message = message
          @HotUpdateItems = hotupdateitems
          @DeleteItems = deleteitems
          @IPAddress = ipaddress
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FileName = params['FileName']
          unless params['AddItems'].nil?
            @AddItems = []
            params['AddItems'].each do |i|
              instanceconfigitem_tmp = InstanceConfigItem.new
              instanceconfigitem_tmp.deserialize(i)
              @AddItems << instanceconfigitem_tmp
            end
          end
          unless params['UpdateItems'].nil?
            @UpdateItems = []
            params['UpdateItems'].each do |i|
              instanceconfigitem_tmp = InstanceConfigItem.new
              instanceconfigitem_tmp.deserialize(i)
              @UpdateItems << instanceconfigitem_tmp
            end
          end
          unless params['DelItems'].nil?
            @DelItems = []
            params['DelItems'].each do |i|
              instanceconfigitem_tmp = InstanceConfigItem.new
              instanceconfigitem_tmp.deserialize(i)
              @DelItems << instanceconfigitem_tmp
            end
          end
          @Message = params['Message']
          unless params['HotUpdateItems'].nil?
            @HotUpdateItems = []
            params['HotUpdateItems'].each do |i|
              instanceconfigitem_tmp = InstanceConfigItem.new
              instanceconfigitem_tmp.deserialize(i)
              @HotUpdateItems << instanceconfigitem_tmp
            end
          end
          unless params['DeleteItems'].nil?
            @DeleteItems = InstanceConfigItem.new
            @DeleteItems.deserialize(params['DeleteItems'])
          end
          @IPAddress = params['IPAddress']
        end
      end

      # ModifyInstanceKeyValConfigs返回参数结构体
      class ModifyInstanceKeyValConfigsResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param FlowId: ID
        # @type FlowId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :FlowId, :RequestId

        def initialize(errormsg=nil, flowid=nil, requestid=nil)
          @ErrorMsg = errormsg
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstance请求参数结构体
      class ModifyInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例Id
        # @type InstanceId: String
        # @param InstanceName: 新修改的实例名称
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

      # ModifyNodeStatus请求参数结构体
      class ModifyNodeStatusRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID，例如cdwch-xxxx
        # @type InstanceId: String
        # @param NodeInfos: 节点信息
        # @type NodeInfos: Array
        # @param OperationCode: 节点操作
        # @type OperationCode: String
        # @param RestartTimeOut: 超时时间（秒）
        # @type RestartTimeOut: String

        attr_accessor :InstanceId, :NodeInfos, :OperationCode, :RestartTimeOut

        def initialize(instanceid=nil, nodeinfos=nil, operationcode=nil, restarttimeout=nil)
          @InstanceId = instanceid
          @NodeInfos = nodeinfos
          @OperationCode = operationcode
          @RestartTimeOut = restarttimeout
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['NodeInfos'].nil?
            @NodeInfos = []
            params['NodeInfos'].each do |i|
              nodeinfos_tmp = NodeInfos.new
              nodeinfos_tmp.deserialize(i)
              @NodeInfos << nodeinfos_tmp
            end
          end
          @OperationCode = params['OperationCode']
          @RestartTimeOut = params['RestartTimeOut']
        end
      end

      # ModifyNodeStatus返回参数结构体
      class ModifyNodeStatusResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 流程相关信息
        # @type FlowId: Integer
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :ErrorMsg, :RequestId

        def initialize(flowid=nil, errormsg=nil, requestid=nil)
          @FlowId = flowid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifySecurityGroups请求参数结构体
      class ModifySecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param OldSecurityGroupIds: 修改前的安全组信息
        # @type OldSecurityGroupIds: Array
        # @param ModifySecurityGroupIds: 修改后的安全组信息
        # @type ModifySecurityGroupIds: Array

        attr_accessor :InstanceId, :OldSecurityGroupIds, :ModifySecurityGroupIds

        def initialize(instanceid=nil, oldsecuritygroupids=nil, modifysecuritygroupids=nil)
          @InstanceId = instanceid
          @OldSecurityGroupIds = oldsecuritygroupids
          @ModifySecurityGroupIds = modifysecuritygroupids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @OldSecurityGroupIds = params['OldSecurityGroupIds']
          @ModifySecurityGroupIds = params['ModifySecurityGroupIds']
        end
      end

      # ModifySecurityGroups返回参数结构体
      class ModifySecurityGroupsResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyUserBindWorkloadGroup请求参数结构体
      class ModifyUserBindWorkloadGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param BindUsers: 需要绑定资源组的用户信息，如果一个账户拥有多个主机信息，需要将这些信息都传入
        # @type BindUsers: Array
        # @param OldWorkloadGroupName: 修改前绑定的资源组名称
        # @type OldWorkloadGroupName: String
        # @param NewWorkloadGroupName: 修改后绑定的资源组名称
        # @type NewWorkloadGroupName: String

        attr_accessor :InstanceId, :BindUsers, :OldWorkloadGroupName, :NewWorkloadGroupName

        def initialize(instanceid=nil, bindusers=nil, oldworkloadgroupname=nil, newworkloadgroupname=nil)
          @InstanceId = instanceid
          @BindUsers = bindusers
          @OldWorkloadGroupName = oldworkloadgroupname
          @NewWorkloadGroupName = newworkloadgroupname
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['BindUsers'].nil?
            @BindUsers = []
            params['BindUsers'].each do |i|
              binduser_tmp = BindUser.new
              binduser_tmp.deserialize(i)
              @BindUsers << binduser_tmp
            end
          end
          @OldWorkloadGroupName = params['OldWorkloadGroupName']
          @NewWorkloadGroupName = params['NewWorkloadGroupName']
        end
      end

      # ModifyUserBindWorkloadGroup返回参数结构体
      class ModifyUserBindWorkloadGroupResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyUserPrivilegesV3请求参数结构体
      class ModifyUserPrivilegesV3Request < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群id</p>
        # @type InstanceId: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param UserPrivileges: <p>用户权限</p>
        # @type UserPrivileges: :class:`Tencentcloud::Cdwdoris.v20211228.models.UpdateUserPrivileges`
        # @param WhiteHost: <p>用户链接来自的 IP</p>
        # @type WhiteHost: String
        # @param UpdateType: <p>更新类型，默认0，1为更新绑定计算组，2为更新默认计算组，4 为 GrantPrivileges, RevokePrivileges 接口专用批量授权</p><p>枚举值：</p><ul><li>0： 默认</li><li>1： 更新绑定计算组</li><li>2： 更新默认计算组</li><li>4： GrantPrivileges, RevokePrivileges 接口专用批量授权</li></ul>
        # @type UpdateType: Integer
        # @param UpdateComputeGroups: <p>需绑定计算组列表</p>
        # @type UpdateComputeGroups: Array
        # @param DefaultComputeGroup: <p>默认计算组</p>
        # @type DefaultComputeGroup: String
        # @param ComputeGroupType: <p>0: 灵活场景 1: 固定场景</p>
        # @type ComputeGroupType: Integer
        # @param GrantPrivileges: <p>本次新增授权的库表，仅 UpdateType=4 时生效</p>
        # @type GrantPrivileges: :class:`Tencentcloud::Cdwdoris.v20211228.models.UpdateUserPrivileges`
        # @param RevokePrivileges: <p>本次取消授权的库表，仅 UpdateType=4 时生效</p>
        # @type RevokePrivileges: :class:`Tencentcloud::Cdwdoris.v20211228.models.UpdateUserPrivileges`

        attr_accessor :InstanceId, :UserName, :UserPrivileges, :WhiteHost, :UpdateType, :UpdateComputeGroups, :DefaultComputeGroup, :ComputeGroupType, :GrantPrivileges, :RevokePrivileges

        def initialize(instanceid=nil, username=nil, userprivileges=nil, whitehost=nil, updatetype=nil, updatecomputegroups=nil, defaultcomputegroup=nil, computegrouptype=nil, grantprivileges=nil, revokeprivileges=nil)
          @InstanceId = instanceid
          @UserName = username
          @UserPrivileges = userprivileges
          @WhiteHost = whitehost
          @UpdateType = updatetype
          @UpdateComputeGroups = updatecomputegroups
          @DefaultComputeGroup = defaultcomputegroup
          @ComputeGroupType = computegrouptype
          @GrantPrivileges = grantprivileges
          @RevokePrivileges = revokeprivileges
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @UserName = params['UserName']
          unless params['UserPrivileges'].nil?
            @UserPrivileges = UpdateUserPrivileges.new
            @UserPrivileges.deserialize(params['UserPrivileges'])
          end
          @WhiteHost = params['WhiteHost']
          @UpdateType = params['UpdateType']
          @UpdateComputeGroups = params['UpdateComputeGroups']
          @DefaultComputeGroup = params['DefaultComputeGroup']
          @ComputeGroupType = params['ComputeGroupType']
          unless params['GrantPrivileges'].nil?
            @GrantPrivileges = UpdateUserPrivileges.new
            @GrantPrivileges.deserialize(params['GrantPrivileges'])
          end
          unless params['RevokePrivileges'].nil?
            @RevokePrivileges = UpdateUserPrivileges.new
            @RevokePrivileges.deserialize(params['RevokePrivileges'])
          end
        end
      end

      # ModifyUserPrivilegesV3返回参数结构体
      class ModifyUserPrivilegesV3Response < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: <p>错误信息，为空就是没有错误</p>
        # @type ErrorMsg: String
        # @param InstanceId: <p>集群id</p>
        # @type InstanceId: String
        # @param SkippedItems: <p>因库/表已删除而被跳过的目标；ErrorMsg 为空时不代表失败，前端需弹窗提示</p>
        # @type SkippedItems: :class:`Tencentcloud::Cdwdoris.v20211228.models.SkippedPrivilegeItem`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :InstanceId, :SkippedItems, :RequestId

        def initialize(errormsg=nil, instanceid=nil, skippeditems=nil, requestid=nil)
          @ErrorMsg = errormsg
          @InstanceId = instanceid
          @SkippedItems = skippeditems
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @InstanceId = params['InstanceId']
          unless params['SkippedItems'].nil?
            @SkippedItems = SkippedPrivilegeItem.new
            @SkippedItems.deserialize(params['SkippedItems'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyWorkloadGroup请求参数结构体
      class ModifyWorkloadGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param WorkloadGroup: 修改的资源组信息
        # @type WorkloadGroup: :class:`Tencentcloud::Cdwdoris.v20211228.models.WorkloadGroupConfig`

        attr_accessor :InstanceId, :WorkloadGroup

        def initialize(instanceid=nil, workloadgroup=nil)
          @InstanceId = instanceid
          @WorkloadGroup = workloadgroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['WorkloadGroup'].nil?
            @WorkloadGroup = WorkloadGroupConfig.new
            @WorkloadGroup.deserialize(params['WorkloadGroup'])
          end
        end
      end

      # ModifyWorkloadGroup返回参数结构体
      class ModifyWorkloadGroupResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyWorkloadGroupStatus请求参数结构体
      class ModifyWorkloadGroupStatusRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群id</p>
        # @type InstanceId: String
        # @param OperationType: <p>是否开启资源组：open-开启、close-关闭</p>
        # @type OperationType: String
        # @param RestartType: <p>rolling_restart滚动\restart立即，存算分离开通时的Pod重建方式，默认滚动</p>
        # @type RestartType: String

        attr_accessor :InstanceId, :OperationType, :RestartType

        def initialize(instanceid=nil, operationtype=nil, restarttype=nil)
          @InstanceId = instanceid
          @OperationType = operationtype
          @RestartType = restarttype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @OperationType = params['OperationType']
          @RestartType = params['RestartType']
        end
      end

      # ModifyWorkloadGroupStatus返回参数结构体
      class ModifyWorkloadGroupStatusResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: <p>错误信息</p>
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 网络信息
      class NetworkInfo < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param SubnetId: 子网id
        # @type SubnetId: String
        # @param SubnetIpNum: 当前子网可用ip数
        # @type SubnetIpNum: Integer

        attr_accessor :Zone, :SubnetId, :SubnetIpNum

        def initialize(zone=nil, subnetid=nil, subnetipnum=nil)
          @Zone = zone
          @SubnetId = subnetid
          @SubnetIpNum = subnetipnum
        end

        def deserialize(params)
          @Zone = params['Zone']
          @SubnetId = params['SubnetId']
          @SubnetIpNum = params['SubnetIpNum']
        end
      end

      # NodeInfo
      class NodeInfo < TencentCloud::Common::AbstractModel
        # @param Ip: 用户IP
        # @type Ip: String
        # @param Status: 节点状态
        # @type Status: Integer
        # @param NodeName: 节点角色名
        # @type NodeName: String
        # @param ComponentName: 组件名
        # @type ComponentName: String
        # @param NodeRole: 节点角色
        # @type NodeRole: String
        # @param LastRestartTime: 节点上次重启的时间
        # @type LastRestartTime: String
        # @param Zone: 节点所在可用区
        # @type Zone: String
        # @param Id: Id
        # @type Id: String
        # @param RIp: RIP
        # @type RIp: String
        # @param ComputeGroupId: 计算组ID
        # @type ComputeGroupId: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param VirtualZone: 虚拟可用区
        # @type VirtualZone: String
        # @param HasFDB: 是否有fdb
        # @type HasFDB: Boolean

        attr_accessor :Ip, :Status, :NodeName, :ComponentName, :NodeRole, :LastRestartTime, :Zone, :Id, :RIp, :ComputeGroupId, :CreateTime, :VirtualZone, :HasFDB

        def initialize(ip=nil, status=nil, nodename=nil, componentname=nil, noderole=nil, lastrestarttime=nil, zone=nil, id=nil, rip=nil, computegroupid=nil, createtime=nil, virtualzone=nil, hasfdb=nil)
          @Ip = ip
          @Status = status
          @NodeName = nodename
          @ComponentName = componentname
          @NodeRole = noderole
          @LastRestartTime = lastrestarttime
          @Zone = zone
          @Id = id
          @RIp = rip
          @ComputeGroupId = computegroupid
          @CreateTime = createtime
          @VirtualZone = virtualzone
          @HasFDB = hasfdb
        end

        def deserialize(params)
          @Ip = params['Ip']
          @Status = params['Status']
          @NodeName = params['NodeName']
          @ComponentName = params['ComponentName']
          @NodeRole = params['NodeRole']
          @LastRestartTime = params['LastRestartTime']
          @Zone = params['Zone']
          @Id = params['Id']
          @RIp = params['RIp']
          @ComputeGroupId = params['ComputeGroupId']
          @CreateTime = params['CreateTime']
          @VirtualZone = params['VirtualZone']
          @HasFDB = params['HasFDB']
        end
      end

      # 节点信息列表
      class NodeInfos < TencentCloud::Common::AbstractModel
        # @param NodeName: 节点名称
        # @type NodeName: String
        # @param Status: 节点状态
        # @type Status: Integer
        # @param Ip: 节点ip
        # @type Ip: String
        # @param NodeRole: 节点角色
        # @type NodeRole: String
        # @param ComponentName: 组件名
        # @type ComponentName: String
        # @param LastRestartTime: 上一次重启时间
        # @type LastRestartTime: String
        # @param Id: id
        # @type Id: String
        # @param Zone: 可用区
        # @type Zone: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ComputeGroupId: 计算组id
        # @type ComputeGroupId: String
        # @param RIp: rip
        # @type RIp: String
        # @param VirtualZone: 虚拟可用区
        # @type VirtualZone: String
        # @param HasFDB: 是否有fdb
        # @type HasFDB: Boolean

        attr_accessor :NodeName, :Status, :Ip, :NodeRole, :ComponentName, :LastRestartTime, :Id, :Zone, :CreateTime, :ComputeGroupId, :RIp, :VirtualZone, :HasFDB

        def initialize(nodename=nil, status=nil, ip=nil, noderole=nil, componentname=nil, lastrestarttime=nil, id=nil, zone=nil, createtime=nil, computegroupid=nil, rip=nil, virtualzone=nil, hasfdb=nil)
          @NodeName = nodename
          @Status = status
          @Ip = ip
          @NodeRole = noderole
          @ComponentName = componentname
          @LastRestartTime = lastrestarttime
          @Id = id
          @Zone = zone
          @CreateTime = createtime
          @ComputeGroupId = computegroupid
          @RIp = rip
          @VirtualZone = virtualzone
          @HasFDB = hasfdb
        end

        def deserialize(params)
          @NodeName = params['NodeName']
          @Status = params['Status']
          @Ip = params['Ip']
          @NodeRole = params['NodeRole']
          @ComponentName = params['ComponentName']
          @LastRestartTime = params['LastRestartTime']
          @Id = params['Id']
          @Zone = params['Zone']
          @CreateTime = params['CreateTime']
          @ComputeGroupId = params['ComputeGroupId']
          @RIp = params['RIp']
          @VirtualZone = params['VirtualZone']
          @HasFDB = params['HasFDB']
        end
      end

      # 节点角色描述信息
      class NodesSummary < TencentCloud::Common::AbstractModel
        # @param Spec: 机型，如 S1
        # @type Spec: String
        # @param NodeSize: 节点数目
        # @type NodeSize: Integer
        # @param Core: cpu核数，单位个
        # @type Core: Integer
        # @param Memory: 内存大小，单位G
        # @type Memory: Integer
        # @param Disk: 磁盘大小，单位G
        # @type Disk: Integer
        # @param DiskType: 磁盘类型
        # @type DiskType: String
        # @param DiskDesc: 磁盘描述
        # @type DiskDesc: String
        # @param AttachCBSSpec: 挂载云盘信息
        # @type AttachCBSSpec: :class:`Tencentcloud::Cdwdoris.v20211228.models.AttachCBSSpec`
        # @param SubProductType: 子产品名称
        # @type SubProductType: String
        # @param SpecCore: 规格核数
        # @type SpecCore: Integer
        # @param SpecMemory: 规格内存
        # @type SpecMemory: Integer
        # @param DiskCount: 磁盘大小
        # @type DiskCount: Integer
        # @param Encrypt: 是否加密
        # @type Encrypt: Integer
        # @param MaxDiskSize: 最大磁盘
        # @type MaxDiskSize: Integer

        attr_accessor :Spec, :NodeSize, :Core, :Memory, :Disk, :DiskType, :DiskDesc, :AttachCBSSpec, :SubProductType, :SpecCore, :SpecMemory, :DiskCount, :Encrypt, :MaxDiskSize

        def initialize(spec=nil, nodesize=nil, core=nil, memory=nil, disk=nil, disktype=nil, diskdesc=nil, attachcbsspec=nil, subproducttype=nil, speccore=nil, specmemory=nil, diskcount=nil, encrypt=nil, maxdisksize=nil)
          @Spec = spec
          @NodeSize = nodesize
          @Core = core
          @Memory = memory
          @Disk = disk
          @DiskType = disktype
          @DiskDesc = diskdesc
          @AttachCBSSpec = attachcbsspec
          @SubProductType = subproducttype
          @SpecCore = speccore
          @SpecMemory = specmemory
          @DiskCount = diskcount
          @Encrypt = encrypt
          @MaxDiskSize = maxdisksize
        end

        def deserialize(params)
          @Spec = params['Spec']
          @NodeSize = params['NodeSize']
          @Core = params['Core']
          @Memory = params['Memory']
          @Disk = params['Disk']
          @DiskType = params['DiskType']
          @DiskDesc = params['DiskDesc']
          unless params['AttachCBSSpec'].nil?
            @AttachCBSSpec = AttachCBSSpec.new
            @AttachCBSSpec.deserialize(params['AttachCBSSpec'])
          end
          @SubProductType = params['SubProductType']
          @SpecCore = params['SpecCore']
          @SpecMemory = params['SpecMemory']
          @DiskCount = params['DiskCount']
          @Encrypt = params['Encrypt']
          @MaxDiskSize = params['MaxDiskSize']
        end
      end

      # OpenCoolDownPolicy请求参数结构体
      class OpenCoolDownPolicyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param DatabaseName: db名称
        # @type DatabaseName: String
        # @param TableName: table名称
        # @type TableName: String
        # @param OperationType: 操作类型
        # @type OperationType: String
        # @param BatchOpenCoolDownTables: 逗号分隔 需要带上db的名字 db1.tb1,db1.tb2,db2.tb1
        # @type BatchOpenCoolDownTables: String
        # @param PolicyName: 绑定的时候用 策略名称
        # @type PolicyName: String
        # @param BatchOpenCoolDownPartitions: 逗号分隔 p1,p2,p3
        # @type BatchOpenCoolDownPartitions: String

        attr_accessor :InstanceId, :DatabaseName, :TableName, :OperationType, :BatchOpenCoolDownTables, :PolicyName, :BatchOpenCoolDownPartitions

        def initialize(instanceid=nil, databasename=nil, tablename=nil, operationtype=nil, batchopencooldowntables=nil, policyname=nil, batchopencooldownpartitions=nil)
          @InstanceId = instanceid
          @DatabaseName = databasename
          @TableName = tablename
          @OperationType = operationtype
          @BatchOpenCoolDownTables = batchopencooldowntables
          @PolicyName = policyname
          @BatchOpenCoolDownPartitions = batchopencooldownpartitions
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @DatabaseName = params['DatabaseName']
          @TableName = params['TableName']
          @OperationType = params['OperationType']
          @BatchOpenCoolDownTables = params['BatchOpenCoolDownTables']
          @PolicyName = params['PolicyName']
          @BatchOpenCoolDownPartitions = params['BatchOpenCoolDownPartitions']
        end
      end

      # OpenCoolDownPolicy返回参数结构体
      class OpenCoolDownPolicyResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param QueryDocument: 返回信息
        # @type QueryDocument: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :QueryDocument, :RequestId

        def initialize(errormsg=nil, querydocument=nil, requestid=nil)
          @ErrorMsg = errormsg
          @QueryDocument = querydocument
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @QueryDocument = params['QueryDocument']
          @RequestId = params['RequestId']
        end
      end

      # OpenCoolDown请求参数结构体
      class OpenCoolDownRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # OpenCoolDown返回参数结构体
      class OpenCoolDownResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # RecoverBackUpJob请求参数结构体
      class RecoverBackUpJobRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param BackUpJobId: 任务id
        # @type BackUpJobId: Integer
        # @param ReplicationNum: 恢复出来的新表副本数
        # @type ReplicationNum: Integer
        # @param ReserveSourceConfig: 恢复是否保持源表中的配置，1时表示保留源表中的配置
        # @type ReserveSourceConfig: Integer
        # @param RecoverType: 0默认 1cos恢复
        # @type RecoverType: Integer
        # @param CosSourceInfo: CosSourceInfo对象
        # @type CosSourceInfo: :class:`Tencentcloud::Cdwdoris.v20211228.models.CosSourceInfo`
        # @param ScheduleType: 0默认 1定期执行
        # @type ScheduleType: Integer
        # @param NextTime: 年-月-日 时:分:秒
        # @type NextTime: String
        # @param ScheduleName: 调度名称
        # @type ScheduleName: String
        # @param OperationType: create update
        # @type OperationType: String
        # @param RecoverScope: 恢复粒度：All全量、Database按库、Table按表
        # @type RecoverScope: String
        # @param RecoverDatabase: 恢复库：如果是按库备份，则需要该字段，库之间用","分割
        # @type RecoverDatabase: String
        # @param ReserveStoragePolicy: 1:恢复后，不保留降冷策略，数据变为热数据；
        # 2:恢复后，沿用备份表的降冷策略；
        # 0:默认值，该版本没有这个配置（2.1版本2.1.8之前；2.0版本2.0.16之前）
        # @type ReserveStoragePolicy: Integer

        attr_accessor :InstanceId, :BackUpJobId, :ReplicationNum, :ReserveSourceConfig, :RecoverType, :CosSourceInfo, :ScheduleType, :NextTime, :ScheduleName, :OperationType, :RecoverScope, :RecoverDatabase, :ReserveStoragePolicy
        extend Gem::Deprecate
        deprecate :RecoverType, :none, 2026, 12
        deprecate :RecoverType=, :none, 2026, 12
        deprecate :CosSourceInfo, :none, 2026, 12
        deprecate :CosSourceInfo=, :none, 2026, 12
        deprecate :ScheduleType, :none, 2026, 12
        deprecate :ScheduleType=, :none, 2026, 12
        deprecate :NextTime, :none, 2026, 12
        deprecate :NextTime=, :none, 2026, 12
        deprecate :ScheduleName, :none, 2026, 12
        deprecate :ScheduleName=, :none, 2026, 12
        deprecate :OperationType, :none, 2026, 12
        deprecate :OperationType=, :none, 2026, 12

        def initialize(instanceid=nil, backupjobid=nil, replicationnum=nil, reservesourceconfig=nil, recovertype=nil, cossourceinfo=nil, scheduletype=nil, nexttime=nil, schedulename=nil, operationtype=nil, recoverscope=nil, recoverdatabase=nil, reservestoragepolicy=nil)
          @InstanceId = instanceid
          @BackUpJobId = backupjobid
          @ReplicationNum = replicationnum
          @ReserveSourceConfig = reservesourceconfig
          @RecoverType = recovertype
          @CosSourceInfo = cossourceinfo
          @ScheduleType = scheduletype
          @NextTime = nexttime
          @ScheduleName = schedulename
          @OperationType = operationtype
          @RecoverScope = recoverscope
          @RecoverDatabase = recoverdatabase
          @ReserveStoragePolicy = reservestoragepolicy
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackUpJobId = params['BackUpJobId']
          @ReplicationNum = params['ReplicationNum']
          @ReserveSourceConfig = params['ReserveSourceConfig']
          @RecoverType = params['RecoverType']
          unless params['CosSourceInfo'].nil?
            @CosSourceInfo = CosSourceInfo.new
            @CosSourceInfo.deserialize(params['CosSourceInfo'])
          end
          @ScheduleType = params['ScheduleType']
          @NextTime = params['NextTime']
          @ScheduleName = params['ScheduleName']
          @OperationType = params['OperationType']
          @RecoverScope = params['RecoverScope']
          @RecoverDatabase = params['RecoverDatabase']
          @ReserveStoragePolicy = params['ReserveStoragePolicy']
        end
      end

      # RecoverBackUpJob返回参数结构体
      class RecoverBackUpJobResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 恢复任务总数量
        # @type TotalCount: Integer
        # @param DuplicateTables: 重复的表名
        # @type DuplicateTables: Array
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DuplicateTables, :ErrorMsg, :RequestId

        def initialize(totalcount=nil, duplicatetables=nil, errormsg=nil, requestid=nil)
          @TotalCount = totalcount
          @DuplicateTables = duplicatetables
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @DuplicateTables = params['DuplicateTables']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # ReduceInstance请求参数结构体
      class ReduceInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID
        # @type InstanceId: String
        # @param DelHosts: 节点列表
        # @type DelHosts: Array
        # @param Type: 角色（MATER/CORE），MASTER 对应 FE，CORE对应BE
        # @type Type: String
        # @param HaType: 缩容后集群高可用类型：0：非高可用，1：读高可用，2：读写高可用。
        # @type HaType: Integer
        # @param CheckAuth: 前端鉴权使用
        # @type CheckAuth: Boolean

        attr_accessor :InstanceId, :DelHosts, :Type, :HaType, :CheckAuth

        def initialize(instanceid=nil, delhosts=nil, type=nil, hatype=nil, checkauth=nil)
          @InstanceId = instanceid
          @DelHosts = delhosts
          @Type = type
          @HaType = hatype
          @CheckAuth = checkauth
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @DelHosts = params['DelHosts']
          @Type = params['Type']
          @HaType = params['HaType']
          @CheckAuth = params['CheckAuth']
        end
      end

      # ReduceInstance返回参数结构体
      class ReduceInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 流程ID
        # @type FlowId: String
        # @param InstanceId: 集群ID
        # @type InstanceId: String
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :InstanceId, :ErrorMsg, :RequestId

        def initialize(flowid=nil, instanceid=nil, errormsg=nil, requestid=nil)
          @FlowId = flowid
          @InstanceId = instanceid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @InstanceId = params['InstanceId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 可用区的地域大类描述
      class RegionAreaInfo < TencentCloud::Common::AbstractModel
        # @param Name: 大类地域信息，如"south_china", "east_china"等
        # @type Name: String
        # @param Desc: 对应Name的描述，例如“华南地区”，“华东地区”等
        # @type Desc: String
        # @param Regions: 具体地域列表1
        # @type Regions: Array

        attr_accessor :Name, :Desc, :Regions

        def initialize(name=nil, desc=nil, regions=nil)
          @Name = name
          @Desc = desc
          @Regions = regions
        end

        def deserialize(params)
          @Name = params['Name']
          @Desc = params['Desc']
          unless params['Regions'].nil?
            @Regions = []
            params['Regions'].each do |i|
              regioninfo_tmp = RegionInfo.new
              regioninfo_tmp.deserialize(i)
              @Regions << regioninfo_tmp
            end
          end
        end
      end

      # 地域描述信息
      class RegionInfo < TencentCloud::Common::AbstractModel
        # @param Name: 地域名称，例如“ap-guangzhou"
        # @type Name: String
        # @param Desc: 地域描述，例如"广州”
        # @type Desc: String
        # @param RegionId: 地域唯一标记
        # @type RegionId: Integer
        # @param Zones: 地域下所有可用区列表
        # @type Zones: Array
        # @param Count: 该地域下集群数目
        # @type Count: Integer
        # @param IsInternationalSite: 0代表是国际站 1代表不是
        # @type IsInternationalSite: Integer
        # @param Bucket: 桶
        # @type Bucket: String
        # @param SSCCount: 存算分离集群数
        # @type SSCCount: Integer
        # @param EnableSSC: 是否开通存算分离
        # @type EnableSSC: Boolean

        attr_accessor :Name, :Desc, :RegionId, :Zones, :Count, :IsInternationalSite, :Bucket, :SSCCount, :EnableSSC

        def initialize(name=nil, desc=nil, regionid=nil, zones=nil, count=nil, isinternationalsite=nil, bucket=nil, ssccount=nil, enablessc=nil)
          @Name = name
          @Desc = desc
          @RegionId = regionid
          @Zones = zones
          @Count = count
          @IsInternationalSite = isinternationalsite
          @Bucket = bucket
          @SSCCount = ssccount
          @EnableSSC = enablessc
        end

        def deserialize(params)
          @Name = params['Name']
          @Desc = params['Desc']
          @RegionId = params['RegionId']
          unless params['Zones'].nil?
            @Zones = []
            params['Zones'].each do |i|
              zoneinfo_tmp = ZoneInfo.new
              zoneinfo_tmp.deserialize(i)
              @Zones << zoneinfo_tmp
            end
          end
          @Count = params['Count']
          @IsInternationalSite = params['IsInternationalSite']
          @Bucket = params['Bucket']
          @SSCCount = params['SSCCount']
          @EnableSSC = params['EnableSSC']
        end
      end

      # ResizeDisk请求参数结构体
      class ResizeDiskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID
        # @type InstanceId: String
        # @param Type: 角色（MATER/CORE），MASTER 对应 FE，CORE对应BE
        # @type Type: String
        # @param DiskSize: 云盘大小
        # @type DiskSize: Integer

        attr_accessor :InstanceId, :Type, :DiskSize

        def initialize(instanceid=nil, type=nil, disksize=nil)
          @InstanceId = instanceid
          @Type = type
          @DiskSize = disksize
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Type = params['Type']
          @DiskSize = params['DiskSize']
        end
      end

      # ResizeDisk返回参数结构体
      class ResizeDiskResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param FlowId: 流程ID
        # @type FlowId: String
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :FlowId, :ErrorMsg, :RequestId

        def initialize(instanceid=nil, flowid=nil, errormsg=nil, requestid=nil)
          @InstanceId = instanceid
          @FlowId = flowid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FlowId = params['FlowId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 资源规格描述信息
      class ResourceSpec < TencentCloud::Common::AbstractModel
        # @param Name: <p>规格名称，例如“SCH1&quot;</p>
        # @type Name: String
        # @param Cpu: <p>cpu核数</p>
        # @type Cpu: Integer
        # @param Mem: <p>内存大小，单位G</p>
        # @type Mem: Integer
        # @param Type: <p>分类标记，STANDARD/BIGDATA/HIGHIO分别表示标准型/大数据型/高IO</p>
        # @type Type: String
        # @param SystemDisk: <p>系统盘描述信息</p>
        # @type SystemDisk: :class:`Tencentcloud::Cdwdoris.v20211228.models.DiskSpec`
        # @param DataDisk: <p>数据盘描述信息</p>
        # @type DataDisk: :class:`Tencentcloud::Cdwdoris.v20211228.models.DiskSpec`
        # @param MaxNodeSize: <p>最大节点数目限制</p>
        # @type MaxNodeSize: Integer
        # @param Available: <p>是否可用，false代表售罄</p>
        # @type Available: Boolean
        # @param ComputeSpecDesc: <p>规格描述信息</p>
        # @type ComputeSpecDesc: String
        # @param InstanceQuota: <p>cvm库存</p>
        # @type InstanceQuota: Integer
        # @param ComputeGroupSuffix: <p>计算组ID自定义后缀。1到8位小写字母、数字或连字符，首尾须为字母或数字；不传则随机生成8位后缀。最终计算组ID格式为实例ID-后缀，同时作为内核计算组名</p>
        # @type ComputeGroupSuffix: String

        attr_accessor :Name, :Cpu, :Mem, :Type, :SystemDisk, :DataDisk, :MaxNodeSize, :Available, :ComputeSpecDesc, :InstanceQuota, :ComputeGroupSuffix

        def initialize(name=nil, cpu=nil, mem=nil, type=nil, systemdisk=nil, datadisk=nil, maxnodesize=nil, available=nil, computespecdesc=nil, instancequota=nil, computegroupsuffix=nil)
          @Name = name
          @Cpu = cpu
          @Mem = mem
          @Type = type
          @SystemDisk = systemdisk
          @DataDisk = datadisk
          @MaxNodeSize = maxnodesize
          @Available = available
          @ComputeSpecDesc = computespecdesc
          @InstanceQuota = instancequota
          @ComputeGroupSuffix = computegroupsuffix
        end

        def deserialize(params)
          @Name = params['Name']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @Type = params['Type']
          unless params['SystemDisk'].nil?
            @SystemDisk = DiskSpec.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['DataDisk'].nil?
            @DataDisk = DiskSpec.new
            @DataDisk.deserialize(params['DataDisk'])
          end
          @MaxNodeSize = params['MaxNodeSize']
          @Available = params['Available']
          @ComputeSpecDesc = params['ComputeSpecDesc']
          @InstanceQuota = params['InstanceQuota']
          @ComputeGroupSuffix = params['ComputeGroupSuffix']
        end
      end

      # RestartClusterForConfigs请求参数结构体
      class RestartClusterForConfigsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群ID，例如cdwch-xxxx</p>
        # @type InstanceId: String
        # @param ConfigName: <p>配置文件名称</p>
        # @type ConfigName: String
        # @param OperationType: <p>grace_restart为优雅滚动重启 不填默认立刻重启</p>
        # @type OperationType: String
        # @param GracefulWaitingTime: <p>滚动重启摘流等待时间，支持60、120、180秒，默认60秒</p>
        # @type GracefulWaitingTime: Integer

        attr_accessor :InstanceId, :ConfigName, :OperationType, :GracefulWaitingTime

        def initialize(instanceid=nil, configname=nil, operationtype=nil, gracefulwaitingtime=nil)
          @InstanceId = instanceid
          @ConfigName = configname
          @OperationType = operationtype
          @GracefulWaitingTime = gracefulwaitingtime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConfigName = params['ConfigName']
          @OperationType = params['OperationType']
          @GracefulWaitingTime = params['GracefulWaitingTime']
        end
      end

      # RestartClusterForConfigs返回参数结构体
      class RestartClusterForConfigsResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>流程相关信息</p>
        # @type FlowId: Integer
        # @param ErrorMsg: <p>错误信息</p>
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :ErrorMsg, :RequestId

        def initialize(flowid=nil, errormsg=nil, requestid=nil)
          @FlowId = flowid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # RestartClusterForNode请求参数结构体
      class RestartClusterForNodeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群ID，例如cdwch-xxxx</p>
        # @type InstanceId: String
        # @param ConfigName: <p>配置文件名称</p>
        # @type ConfigName: String
        # @param BatchSize: <p>每次重启的批次</p>
        # @type BatchSize: Integer
        # @param NodeList: <p>重启节点</p>
        # @type NodeList: Array
        # @param RollingRestart: <p>false表示非滚动重启，true表示滚动重启</p>
        # @type RollingRestart: Boolean
        # @param GracefulWaitingTime: <p>滚动重启摘流等待时间，支持60、120、180秒，默认60秒</p>
        # @type GracefulWaitingTime: Integer

        attr_accessor :InstanceId, :ConfigName, :BatchSize, :NodeList, :RollingRestart, :GracefulWaitingTime

        def initialize(instanceid=nil, configname=nil, batchsize=nil, nodelist=nil, rollingrestart=nil, gracefulwaitingtime=nil)
          @InstanceId = instanceid
          @ConfigName = configname
          @BatchSize = batchsize
          @NodeList = nodelist
          @RollingRestart = rollingrestart
          @GracefulWaitingTime = gracefulwaitingtime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConfigName = params['ConfigName']
          @BatchSize = params['BatchSize']
          @NodeList = params['NodeList']
          @RollingRestart = params['RollingRestart']
          @GracefulWaitingTime = params['GracefulWaitingTime']
        end
      end

      # RestartClusterForNode返回参数结构体
      class RestartClusterForNodeResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>流程相关信息</p>
        # @type FlowId: Integer
        # @param ErrorMsg: <p>错误信息</p>
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :ErrorMsg, :RequestId

        def initialize(flowid=nil, errormsg=nil, requestid=nil)
          @FlowId = flowid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 恢复任务信息
      class RestoreStatus < TencentCloud::Common::AbstractModel
        # @param JobId: 恢复任务id
        # @type JobId: Integer
        # @param Label: 恢复任务标签
        # @type Label: String
        # @param Timestamp: 恢复任务时间戳
        # @type Timestamp: String
        # @param DbName: 恢复任务所在库
        # @type DbName: String
        # @param State: 恢复任务状态
        # @type State: String
        # @param AllowLoad: 恢复时是否允许导入
        # @type AllowLoad: Boolean
        # @param ReplicationNum: 副本数
        # @type ReplicationNum: String
        # @param ReplicaAllocation: 副本数
        # @type ReplicaAllocation: String
        # @param RestoreObjects: 恢复对象
        # @type RestoreObjects: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param MetaPreparedTime: 元数据准备时间
        # @type MetaPreparedTime: String
        # @param SnapshotFinishedTime: 快照结束时间
        # @type SnapshotFinishedTime: String
        # @param DownloadFinishedTime: 下载结束时间
        # @type DownloadFinishedTime: String
        # @param FinishedTime: 结束时间
        # @type FinishedTime: String
        # @param UnfinishedTasks: 未完成任务
        # @type UnfinishedTasks: String
        # @param Progress: 进度
        # @type Progress: String
        # @param TaskErrMsg: 错误信息
        # @type TaskErrMsg: String
        # @param Status: 状态
        # @type Status: String
        # @param Timeout: 作业超时时间
        # @type Timeout: Integer
        # @param ReserveReplica: 是否保持源表中的副本数
        # @type ReserveReplica: Boolean
        # @param ReserveDynamicPartitionEnable: 是否保持源表中的动态分区
        # @type ReserveDynamicPartitionEnable: Boolean
        # @param BackupJobId: 备份实例id
        # @type BackupJobId: Integer
        # @param TaskId: 实例对应snapshot的id
        # @type TaskId: Integer
        # @param ID: 恢复任务id
        # @type ID: Integer

        attr_accessor :JobId, :Label, :Timestamp, :DbName, :State, :AllowLoad, :ReplicationNum, :ReplicaAllocation, :RestoreObjects, :CreateTime, :MetaPreparedTime, :SnapshotFinishedTime, :DownloadFinishedTime, :FinishedTime, :UnfinishedTasks, :Progress, :TaskErrMsg, :Status, :Timeout, :ReserveReplica, :ReserveDynamicPartitionEnable, :BackupJobId, :TaskId, :ID

        def initialize(jobid=nil, label=nil, timestamp=nil, dbname=nil, state=nil, allowload=nil, replicationnum=nil, replicaallocation=nil, restoreobjects=nil, createtime=nil, metapreparedtime=nil, snapshotfinishedtime=nil, downloadfinishedtime=nil, finishedtime=nil, unfinishedtasks=nil, progress=nil, taskerrmsg=nil, status=nil, timeout=nil, reservereplica=nil, reservedynamicpartitionenable=nil, backupjobid=nil, taskid=nil, id=nil)
          @JobId = jobid
          @Label = label
          @Timestamp = timestamp
          @DbName = dbname
          @State = state
          @AllowLoad = allowload
          @ReplicationNum = replicationnum
          @ReplicaAllocation = replicaallocation
          @RestoreObjects = restoreobjects
          @CreateTime = createtime
          @MetaPreparedTime = metapreparedtime
          @SnapshotFinishedTime = snapshotfinishedtime
          @DownloadFinishedTime = downloadfinishedtime
          @FinishedTime = finishedtime
          @UnfinishedTasks = unfinishedtasks
          @Progress = progress
          @TaskErrMsg = taskerrmsg
          @Status = status
          @Timeout = timeout
          @ReserveReplica = reservereplica
          @ReserveDynamicPartitionEnable = reservedynamicpartitionenable
          @BackupJobId = backupjobid
          @TaskId = taskid
          @ID = id
        end

        def deserialize(params)
          @JobId = params['JobId']
          @Label = params['Label']
          @Timestamp = params['Timestamp']
          @DbName = params['DbName']
          @State = params['State']
          @AllowLoad = params['AllowLoad']
          @ReplicationNum = params['ReplicationNum']
          @ReplicaAllocation = params['ReplicaAllocation']
          @RestoreObjects = params['RestoreObjects']
          @CreateTime = params['CreateTime']
          @MetaPreparedTime = params['MetaPreparedTime']
          @SnapshotFinishedTime = params['SnapshotFinishedTime']
          @DownloadFinishedTime = params['DownloadFinishedTime']
          @FinishedTime = params['FinishedTime']
          @UnfinishedTasks = params['UnfinishedTasks']
          @Progress = params['Progress']
          @TaskErrMsg = params['TaskErrMsg']
          @Status = params['Status']
          @Timeout = params['Timeout']
          @ReserveReplica = params['ReserveReplica']
          @ReserveDynamicPartitionEnable = params['ReserveDynamicPartitionEnable']
          @BackupJobId = params['BackupJobId']
          @TaskId = params['TaskId']
          @ID = params['ID']
        end
      end

      # ScaleOutInstance请求参数结构体
      class ScaleOutInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID
        # @type InstanceId: String
        # @param Type: 角色（MATER/CORE），MASTER 对应 FE，CORE对应BE
        # @type Type: String
        # @param NodeCount: 节点数量
        # @type NodeCount: Integer
        # @param HaType: 扩容后集群高可用类型：0：非高可用，1：读高可用，2：读写高可用。
        # @type HaType: Integer
        # @param CheckAuth: 前端鉴权使用
        # @type CheckAuth: Boolean

        attr_accessor :InstanceId, :Type, :NodeCount, :HaType, :CheckAuth

        def initialize(instanceid=nil, type=nil, nodecount=nil, hatype=nil, checkauth=nil)
          @InstanceId = instanceid
          @Type = type
          @NodeCount = nodecount
          @HaType = hatype
          @CheckAuth = checkauth
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Type = params['Type']
          @NodeCount = params['NodeCount']
          @HaType = params['HaType']
          @CheckAuth = params['CheckAuth']
        end
      end

      # ScaleOutInstance返回参数结构体
      class ScaleOutInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 流程ID
        # @type FlowId: String
        # @param InstanceId: 集群ID
        # @type InstanceId: String
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :InstanceId, :ErrorMsg, :RequestId

        def initialize(flowid=nil, instanceid=nil, errormsg=nil, requestid=nil)
          @FlowId = flowid
          @InstanceId = instanceid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @InstanceId = params['InstanceId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # ScaleUpInstance请求参数结构体
      class ScaleUpInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID
        # @type InstanceId: String
        # @param SpecName: 节点规格
        # @type SpecName: String
        # @param Type: 角色（MASTER/CORE），MASTER 对应 FE，CORE对应BE
        # @type Type: String
        # @param CheckAuth: 前端鉴权使用，后端API调用传false，传true不会执行变配
        # @type CheckAuth: Boolean
        # @param RollingRestart: 是否滚动重启
        # @type RollingRestart: Boolean

        attr_accessor :InstanceId, :SpecName, :Type, :CheckAuth, :RollingRestart

        def initialize(instanceid=nil, specname=nil, type=nil, checkauth=nil, rollingrestart=nil)
          @InstanceId = instanceid
          @SpecName = specname
          @Type = type
          @CheckAuth = checkauth
          @RollingRestart = rollingrestart
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SpecName = params['SpecName']
          @Type = params['Type']
          @CheckAuth = params['CheckAuth']
          @RollingRestart = params['RollingRestart']
        end
      end

      # ScaleUpInstance返回参数结构体
      class ScaleUpInstanceResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 流程ID
        # @type FlowId: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :InstanceId, :ErrorMsg, :RequestId

        def initialize(flowid=nil, instanceid=nil, errormsg=nil, requestid=nil)
          @FlowId = flowid
          @InstanceId = instanceid
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @InstanceId = params['InstanceId']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 调度信息
      class ScheduleInfo < TencentCloud::Common::AbstractModel
        # @param EffectivePeriod: 生效周期
        # @type EffectivePeriod: String
        # @param ScheduleType: 调度类型，不传该参数时为立即执行：
        # Day-天
        # Week-周
        # Month-月
        # Quarter-季度
        # Year-年
        # Once-单次
        # @type ScheduleType: String
        # @param ScheduleData: 执行调度的日期。调度类型为周和月时以英文逗号分隔；
        # 调度类型为单次时，该值是个日期
        # @type ScheduleData: String
        # @param ScheduleHour: 执行时间：时
        # @type ScheduleHour: Integer
        # @param ScheduleMin: 执行时间：分
        # @type ScheduleMin: Integer
        # @param BackupScope: 备份粒度：
        # All-全量
        # Database-按库
        # Table-按表
        # @type BackupScope: String
        # @param BackupDatabase: 备份库：如果是按库备份，则需要该字段，库之间用英文逗号分割
        # @type BackupDatabase: String

        attr_accessor :EffectivePeriod, :ScheduleType, :ScheduleData, :ScheduleHour, :ScheduleMin, :BackupScope, :BackupDatabase

        def initialize(effectiveperiod=nil, scheduletype=nil, scheduledata=nil, schedulehour=nil, schedulemin=nil, backupscope=nil, backupdatabase=nil)
          @EffectivePeriod = effectiveperiod
          @ScheduleType = scheduletype
          @ScheduleData = scheduledata
          @ScheduleHour = schedulehour
          @ScheduleMin = schedulemin
          @BackupScope = backupscope
          @BackupDatabase = backupdatabase
        end

        def deserialize(params)
          @EffectivePeriod = params['EffectivePeriod']
          @ScheduleType = params['ScheduleType']
          @ScheduleData = params['ScheduleData']
          @ScheduleHour = params['ScheduleHour']
          @ScheduleMin = params['ScheduleMin']
          @BackupScope = params['BackupScope']
          @BackupDatabase = params['BackupDatabase']
        end
      end

      # 列表页搜索的标记列表
      class SearchTags < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签的键
        # @type TagKey: String
        # @param TagValue: 标签的值
        # @type TagValue: String
        # @param AllValue: 1表示只输入标签的键，没有输入值；非1则表示输入键时且输入值
        # @type AllValue: Integer

        attr_accessor :TagKey, :TagValue, :AllValue

        def initialize(tagkey=nil, tagvalue=nil, allvalue=nil)
          @TagKey = tagkey
          @TagValue = tagvalue
          @AllValue = allvalue
        end

        def deserialize(params)
          @TagKey = params['TagKey']
          @TagValue = params['TagValue']
          @AllValue = params['AllValue']
        end
      end

      # 增量授权（UpdateType=4）时因库/表已被物理删除而被跳过的目标，后端已自动清理其残留权限，前端需弹窗提示用户
      class SkippedPrivilegeItem < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录（catalog）名称</p>
        # @type CatalogName: String
        # @param Database: <p>库名</p>
        # @type Database: String
        # @param Table: <p>表名；库级条目被跳过时该字段为空（Go 定义带 omitempty，为空时响应里整个字段不出现）</p>
        # @type Table: String
        # @param Reason: <p>跳过原因，如 table not found, maybe already dropped、database not found, maybe already dropped、existence check failed, granting  skipped this round, please retry</p>
        # @type Reason: String

        attr_accessor :CatalogName, :Database, :Table, :Reason

        def initialize(catalogname=nil, database=nil, table=nil, reason=nil)
          @CatalogName = catalogname
          @Database = database
          @Table = table
          @Reason = reason
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @Database = params['Database']
          @Table = params['Table']
          @Reason = params['Reason']
        end
      end

      # 慢查询记录
      class SlowQueryRecord < TencentCloud::Common::AbstractModel
        # @param OsUser: 查询用户
        # @type OsUser: String
        # @param InitialQueryId: 查询ID
        # @type InitialQueryId: String
        # @param Sql: SQL语句
        # @type Sql: String
        # @param QueryStartTime: 开始时间
        # @type QueryStartTime: String
        # @param DurationMs: 执行耗时
        # @type DurationMs: Integer
        # @param ReadRows: 读取行数
        # @type ReadRows: Integer
        # @param ResultRows: 读取字节数
        # @type ResultRows: Integer
        # @param ResultBytes: 结果字节数
        # @type ResultBytes: Integer
        # @param MemoryUsage: 内存
        # @type MemoryUsage: Integer
        # @param InitialAddress: 初始查询IP
        # @type InitialAddress: String
        # @param DbName: 数据库名
        # @type DbName: String
        # @param IsQuery: 是否是查询，0：否，1：查询语句
        # @type IsQuery: Integer
        # @param ResultBytesMB: ResultBytes的MB格式
        # @type ResultBytesMB: Float
        # @param MemoryUsageMB: MemoryUsage的MB表示
        # @type MemoryUsageMB: Float
        # @param DurationSec: DurationMs的秒表示
        # @type DurationSec: Float
        # @param State: 状态
        # @type State: String
        # @param CatalogName: Catalog  Name
        # @type CatalogName: String
        # @param CpuTimeMs: cpu执行时间
        # @type CpuTimeMs: Integer
        # @param ComputeGroup: 计算组
        # @type ComputeGroup: String

        attr_accessor :OsUser, :InitialQueryId, :Sql, :QueryStartTime, :DurationMs, :ReadRows, :ResultRows, :ResultBytes, :MemoryUsage, :InitialAddress, :DbName, :IsQuery, :ResultBytesMB, :MemoryUsageMB, :DurationSec, :State, :CatalogName, :CpuTimeMs, :ComputeGroup

        def initialize(osuser=nil, initialqueryid=nil, sql=nil, querystarttime=nil, durationms=nil, readrows=nil, resultrows=nil, resultbytes=nil, memoryusage=nil, initialaddress=nil, dbname=nil, isquery=nil, resultbytesmb=nil, memoryusagemb=nil, durationsec=nil, state=nil, catalogname=nil, cputimems=nil, computegroup=nil)
          @OsUser = osuser
          @InitialQueryId = initialqueryid
          @Sql = sql
          @QueryStartTime = querystarttime
          @DurationMs = durationms
          @ReadRows = readrows
          @ResultRows = resultrows
          @ResultBytes = resultbytes
          @MemoryUsage = memoryusage
          @InitialAddress = initialaddress
          @DbName = dbname
          @IsQuery = isquery
          @ResultBytesMB = resultbytesmb
          @MemoryUsageMB = memoryusagemb
          @DurationSec = durationsec
          @State = state
          @CatalogName = catalogname
          @CpuTimeMs = cputimems
          @ComputeGroup = computegroup
        end

        def deserialize(params)
          @OsUser = params['OsUser']
          @InitialQueryId = params['InitialQueryId']
          @Sql = params['Sql']
          @QueryStartTime = params['QueryStartTime']
          @DurationMs = params['DurationMs']
          @ReadRows = params['ReadRows']
          @ResultRows = params['ResultRows']
          @ResultBytes = params['ResultBytes']
          @MemoryUsage = params['MemoryUsage']
          @InitialAddress = params['InitialAddress']
          @DbName = params['DbName']
          @IsQuery = params['IsQuery']
          @ResultBytesMB = params['ResultBytesMB']
          @MemoryUsageMB = params['MemoryUsageMB']
          @DurationSec = params['DurationSec']
          @State = params['State']
          @CatalogName = params['CatalogName']
          @CpuTimeMs = params['CpuTimeMs']
          @ComputeGroup = params['ComputeGroup']
        end
      end

      # 备份快照保留策略
      class SnapshotRemainPolicy < TencentCloud::Common::AbstractModel
        # @param Type: 0-不主动删除；1-超过指定时间周期自动删除；2-保留指定数据快照
        # @type Type: Integer
        # @param RemainDays: 保留快照的时间
        # @type RemainDays: Integer
        # @param RemainLatestNum: 保留最新快照的数量
        # @type RemainLatestNum: Integer
        # @param RemainDaysUnit: 天数单位
        # 0：天
        # 1：季度
        # 2：年
        # @type RemainDaysUnit: Integer

        attr_accessor :Type, :RemainDays, :RemainLatestNum, :RemainDaysUnit

        def initialize(type=nil, remaindays=nil, remainlatestnum=nil, remaindaysunit=nil)
          @Type = type
          @RemainDays = remaindays
          @RemainLatestNum = remainlatestnum
          @RemainDaysUnit = remaindaysunit
        end

        def deserialize(params)
          @Type = params['Type']
          @RemainDays = params['RemainDays']
          @RemainLatestNum = params['RemainLatestNum']
          @RemainDaysUnit = params['RemainDaysUnit']
        end
      end

      # 标签描述
      class Tag < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签的键
        # @type TagKey: String
        # @param TagValue: 标签的值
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

      # UpdateCoolDown请求参数结构体
      class UpdateCoolDownRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群id
        # @type InstanceId: String
        # @param Enable: 是否启用 0：不启用 1：启用
        # @type Enable: Integer
        # @param Bucket: 用户存放冷热分层数据Cos桶地址
        # @type Bucket: String

        attr_accessor :InstanceId, :Enable, :Bucket

        def initialize(instanceid=nil, enable=nil, bucket=nil)
          @InstanceId = instanceid
          @Enable = enable
          @Bucket = bucket
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Enable = params['Enable']
          @Bucket = params['Bucket']
        end
      end

      # UpdateCoolDown返回参数结构体
      class UpdateCoolDownResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMsg, :RequestId

        def initialize(errormsg=nil, requestid=nil)
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # 更新用户权限结构体
      class UpdateUserPrivileges < TencentCloud::Common::AbstractModel
        # @param IsSetGlobalCatalog: 是否设置catalog权限
        # @type IsSetGlobalCatalog: Boolean

        attr_accessor :IsSetGlobalCatalog

        def initialize(issetglobalcatalog=nil)
          @IsSetGlobalCatalog = issetglobalcatalog
        end

        def deserialize(params)
          @IsSetGlobalCatalog = params['IsSetGlobalCatalog']
        end
      end

      # 新增或是修改用户
      class UserInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群实例id
        # @type InstanceId: String
        # @param UserName: 用户名
        # @type UserName: String
        # @param PassWord: base64加密后的密码
        # @type PassWord: String
        # @param WhiteHost: 用户链接来自的 IP地址
        # @type WhiteHost: String
        # @param OldWhiteHost: 修改前用户链接来自的 IP
        # @type OldWhiteHost: String
        # @param Describe: 描述
        # @type Describe: String
        # @param OldPwd: 旧密码
        # @type OldPwd: String
        # @param CamUin: 绑定的子用户uin
        # @type CamUin: String
        # @param CamRangerGroupIds: ranger group id列表
        # @type CamRangerGroupIds: Array
        # @param ComputeGroupType: 0: 灵活场景 1: 固定场景
        # @type ComputeGroupType: Integer

        attr_accessor :InstanceId, :UserName, :PassWord, :WhiteHost, :OldWhiteHost, :Describe, :OldPwd, :CamUin, :CamRangerGroupIds, :ComputeGroupType

        def initialize(instanceid=nil, username=nil, password=nil, whitehost=nil, oldwhitehost=nil, describe=nil, oldpwd=nil, camuin=nil, camrangergroupids=nil, computegrouptype=nil)
          @InstanceId = instanceid
          @UserName = username
          @PassWord = password
          @WhiteHost = whitehost
          @OldWhiteHost = oldwhitehost
          @Describe = describe
          @OldPwd = oldpwd
          @CamUin = camuin
          @CamRangerGroupIds = camrangergroupids
          @ComputeGroupType = computegrouptype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @UserName = params['UserName']
          @PassWord = params['PassWord']
          @WhiteHost = params['WhiteHost']
          @OldWhiteHost = params['OldWhiteHost']
          @Describe = params['Describe']
          @OldPwd = params['OldPwd']
          @CamUin = params['CamUin']
          @CamRangerGroupIds = params['CamRangerGroupIds']
          @ComputeGroupType = params['ComputeGroupType']
        end
      end

      # 用户绑定资源组信息
      class UserWorkloadGroup < TencentCloud::Common::AbstractModel
        # @param UserName: test
        # @type UserName: String
        # @param WorkloadGroupName: normal
        # @type WorkloadGroupName: String

        attr_accessor :UserName, :WorkloadGroupName

        def initialize(username=nil, workloadgroupname=nil)
          @UserName = username
          @WorkloadGroupName = workloadgroupname
        end

        def deserialize(params)
          @UserName = params['UserName']
          @WorkloadGroupName = params['WorkloadGroupName']
        end
      end

      # 资源组相关配置
      class WorkloadGroupConfig < TencentCloud::Common::AbstractModel
        # @param WorkloadGroupName: <p>资源组名称</p>
        # @type WorkloadGroupName: String
        # @param CpuShare: <p>CPU权重</p>
        # @type CpuShare: Integer
        # @param MemoryLimit: <p>内存限制，所有资源组的内存限制值之和应该小于等于100</p>
        # @type MemoryLimit: Integer
        # @param EnableMemoryOverCommit: <p>是否允许超配分配</p>
        # @type EnableMemoryOverCommit: Boolean
        # @param CpuHardLimit: <p>cpu硬限制</p>
        # @type CpuHardLimit: String
        # @param ComputeGroup: <p>资源组归属的计算组ID</p>
        # @type ComputeGroup: String
        # @param MinCpuPercent: <p>4.1+ 新增；默认值为 0（不预留），根据业务可设为 5/10</p>
        # @type MinCpuPercent: Integer
        # @param MinMemoryPercent: <p>4.1+ 新增；默认值为 0（不预留），根据业务可设为 5/10</p>
        # @type MinMemoryPercent: Integer
        # @param MaxConcurrencyNum: <p>2.1+ 新增；不传走内核默认（Integer.MAX_VALUE=2147483647），建议按业务并发量配置</p>
        # @type MaxConcurrencyNum: Integer
        # @param MaxQueueSize: <p>2.1+ 新增；0=不排队，建议为 MaxConcurrencyNum 的 50%</p>
        # @type MaxQueueSize: Integer
        # @param QueueTimeout: <p>2.1+ 新增；单位 ms，建议 5000（5s）</p>
        # @type QueueTimeout: Integer

        attr_accessor :WorkloadGroupName, :CpuShare, :MemoryLimit, :EnableMemoryOverCommit, :CpuHardLimit, :ComputeGroup, :MinCpuPercent, :MinMemoryPercent, :MaxConcurrencyNum, :MaxQueueSize, :QueueTimeout

        def initialize(workloadgroupname=nil, cpushare=nil, memorylimit=nil, enablememoryovercommit=nil, cpuhardlimit=nil, computegroup=nil, mincpupercent=nil, minmemorypercent=nil, maxconcurrencynum=nil, maxqueuesize=nil, queuetimeout=nil)
          @WorkloadGroupName = workloadgroupname
          @CpuShare = cpushare
          @MemoryLimit = memorylimit
          @EnableMemoryOverCommit = enablememoryovercommit
          @CpuHardLimit = cpuhardlimit
          @ComputeGroup = computegroup
          @MinCpuPercent = mincpupercent
          @MinMemoryPercent = minmemorypercent
          @MaxConcurrencyNum = maxconcurrencynum
          @MaxQueueSize = maxqueuesize
          @QueueTimeout = queuetimeout
        end

        def deserialize(params)
          @WorkloadGroupName = params['WorkloadGroupName']
          @CpuShare = params['CpuShare']
          @MemoryLimit = params['MemoryLimit']
          @EnableMemoryOverCommit = params['EnableMemoryOverCommit']
          @CpuHardLimit = params['CpuHardLimit']
          @ComputeGroup = params['ComputeGroup']
          @MinCpuPercent = params['MinCpuPercent']
          @MinMemoryPercent = params['MinMemoryPercent']
          @MaxConcurrencyNum = params['MaxConcurrencyNum']
          @MaxQueueSize = params['MaxQueueSize']
          @QueueTimeout = params['QueueTimeout']
        end
      end

      # 可用区描述信息
      class ZoneInfo < TencentCloud::Common::AbstractModel
        # @param Name: 可用区名称，例如"ap-guangzhou-1"
        # @type Name: String
        # @param Desc: 可用区描述信息，例如“广州一区”
        # @type Desc: String
        # @param ZoneId: 可用区唯一标记
        # @type ZoneId: Integer
        # @param Encrypt: Encrypted
        # @type Encrypt: Integer
        # @param Main: 是否为主力园区
        # @type Main: Boolean
        # @param ContainerEnabled: 0表示未开通容器化，1表示已开通容器化
        # @type ContainerEnabled: Integer

        attr_accessor :Name, :Desc, :ZoneId, :Encrypt, :Main, :ContainerEnabled

        def initialize(name=nil, desc=nil, zoneid=nil, encrypt=nil, main=nil, containerenabled=nil)
          @Name = name
          @Desc = desc
          @ZoneId = zoneid
          @Encrypt = encrypt
          @Main = main
          @ContainerEnabled = containerenabled
        end

        def deserialize(params)
          @Name = params['Name']
          @Desc = params['Desc']
          @ZoneId = params['ZoneId']
          @Encrypt = params['Encrypt']
          @Main = params['Main']
          @ContainerEnabled = params['ContainerEnabled']
        end
      end

    end
  end
end

