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
  module Redis
    module V20180412
      # 子账号信息
      class Account < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。</p>
        # @type InstanceId: String
        # @param AccountName: <p>账号名称。</p>
        # @type AccountName: String
        # @param Remark: <p>账号描述信息。</p>
        # @type Remark: String
        # @param Privilege: <p>读写权限策略。- r：只读。- w：只写。- rw：读写。</p>
        # @type Privilege: String
        # @param ReadonlyPolicy: <p>只读路由策略。- master：主节点。- replication：从节点。</p>
        # @type ReadonlyPolicy: Array
        # @param Status: <p>子账号状态.- 1：账号变更中。- 2：账号有效。- 4：账号已删除。</p>
        # @type Status: Integer
        # @param CreateTime: <p>账号创建时间。</p><p>若该参数为空字符串，说明该账号创建于早期版本，未支持创建时间记录功能。</p>
        # @type CreateTime: String
        # @param PasswordLastModifiedTime: <p>账号最后修改密码的时间。</p><p>若该参数为空字符串，说明该账号创建于早期版本，未支持密码修改时间记录功能。</p>
        # @type PasswordLastModifiedTime: String

        attr_accessor :InstanceId, :AccountName, :Remark, :Privilege, :ReadonlyPolicy, :Status, :CreateTime, :PasswordLastModifiedTime

        def initialize(instanceid=nil, accountname=nil, remark=nil, privilege=nil, readonlypolicy=nil, status=nil, createtime=nil, passwordlastmodifiedtime=nil)
          @InstanceId = instanceid
          @AccountName = accountname
          @Remark = remark
          @Privilege = privilege
          @ReadonlyPolicy = readonlypolicy
          @Status = status
          @CreateTime = createtime
          @PasswordLastModifiedTime = passwordlastmodifiedtime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AccountName = params['AccountName']
          @Remark = params['Remark']
          @Privilege = params['Privilege']
          @ReadonlyPolicy = params['ReadonlyPolicy']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @PasswordLastModifiedTime = params['PasswordLastModifiedTime']
        end
      end

      # AddReplicationInstance请求参数结构体
      class AddReplicationInstanceRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 复制组ID。请登录[Redis控制台的全球复制](https://console.cloud.tencent.com/redis/replication)页面获取复制组 ID。
        # @type GroupId: String
        # @param InstanceId: 实例ID。
        # - 添加复制组实例有地域与可用区限制。具体信息，请参见[使用限制](https://cloud.tencent.com/document/product/239/71934)。
        # - 当前仅4.0、5.0 Redis 版集群架构的实例支持加入复制组。
        # - 请登录 [Redis 控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制需加入复制组的实例 ID。
        # @type InstanceId: String
        # @param InstanceRole: 给复制组添加的实例分配角色。<ul><li>rw：可读写。</li><li>r：只读。</li></ul>
        # @type InstanceRole: String

        attr_accessor :GroupId, :InstanceId, :InstanceRole

        def initialize(groupid=nil, instanceid=nil, instancerole=nil)
          @GroupId = groupid
          @InstanceId = instanceid
          @InstanceRole = instancerole
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @InstanceId = params['InstanceId']
          @InstanceRole = params['InstanceRole']
        end
      end

      # AddReplicationInstance返回参数结构体
      class AddReplicationInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步流程ID。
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

      # AllocateWanAddress请求参数结构体
      class AllocateWanAddressRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # AllocateWanAddress返回参数结构体
      class AllocateWanAddressResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步流程ID
        # @type FlowId: Integer
        # @param WanStatus: 开通外网的状态
        # @type WanStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :WanStatus, :RequestId

        def initialize(flowid=nil, wanstatus=nil, requestid=nil)
          @FlowId = flowid
          @WanStatus = wanstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @WanStatus = params['WanStatus']
          @RequestId = params['RequestId']
        end
      end

      # ApplyParamsTemplate请求参数结构体
      class ApplyParamsTemplateRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: 实例 ID 列表，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceIds: Array
        # @param TemplateId: 应用的参数模板ID。
        # - 请通过接口 [DescribeParamTemplateInfo](https://cloud.tencent.com/document/product/239/58748) 的返回参数 **TemplateId** 获取参数模板 ID。
        # - 仅当参数模板版本与目标实例的架构版本一致时，操作才能成功执行。版本不匹配将触发执行错误。
        # @type TemplateId: String

        attr_accessor :InstanceIds, :TemplateId

        def initialize(instanceids=nil, templateid=nil)
          @InstanceIds = instanceids
          @TemplateId = templateid
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
          @TemplateId = params['TemplateId']
        end
      end

      # ApplyParamsTemplate返回参数结构体
      class ApplyParamsTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TaskIds: 任务ID
        # @type TaskIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskIds, :RequestId

        def initialize(taskids=nil, requestid=nil)
          @TaskIds = taskids
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskIds = params['TaskIds']
          @RequestId = params['RequestId']
        end
      end

      # AssociateSecurityGroups请求参数结构体
      class AssociateSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param Product: 数据库引擎名称，本接口取值：redis。
        # @type Product: String
        # @param SecurityGroupId: 要绑定的安全组ID，请在[控制台安全组](https://console.cloud.tencent.com/vpc/security-group)页面获取安全组 ID。
        # @type SecurityGroupId: String
        # @param InstanceIds: 被绑定的实例ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID，支持指定多个实例。
        # @type InstanceIds: Array

        attr_accessor :Product, :SecurityGroupId, :InstanceIds

        def initialize(product=nil, securitygroupid=nil, instanceids=nil)
          @Product = product
          @SecurityGroupId = securitygroupid
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @Product = params['Product']
          @SecurityGroupId = params['SecurityGroupId']
          @InstanceIds = params['InstanceIds']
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

      # 可使用的地域信息
      class AvailableRegion < TencentCloud::Common::AbstractModel
        # @param Region: 地域
        # @type Region: String
        # @param AvailableZones: 可用区信息
        # @type AvailableZones: Array

        attr_accessor :Region, :AvailableZones

        def initialize(region=nil, availablezones=nil)
          @Region = region
          @AvailableZones = availablezones
        end

        def deserialize(params)
          @Region = params['Region']
          @AvailableZones = params['AvailableZones']
        end
      end

      # 备份文件下载信息
      class BackupDownloadInfo < TencentCloud::Common::AbstractModel
        # @param FileName: 备份文件名称。
        # @type FileName: String
        # @param FileSize: 备份文件大小，单位B，如果为0，表示无效。
        # @type FileSize: Integer
        # @param DownloadUrl: 备份文件外网下载地址。下载地址的有效时长为6小时，过期后请重新获取。
        # @type DownloadUrl: String
        # @param InnerDownloadUrl: 备份文件内网下载地址。下载地址的有效时长为6小时，过期后请重新获取。
        # @type InnerDownloadUrl: String

        attr_accessor :FileName, :FileSize, :DownloadUrl, :InnerDownloadUrl

        def initialize(filename=nil, filesize=nil, downloadurl=nil, innerdownloadurl=nil)
          @FileName = filename
          @FileSize = filesize
          @DownloadUrl = downloadurl
          @InnerDownloadUrl = innerdownloadurl
        end

        def deserialize(params)
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @DownloadUrl = params['DownloadUrl']
          @InnerDownloadUrl = params['InnerDownloadUrl']
        end
      end

      # 已配置的备份文件下载地址对应的 VPC 信息。
      class BackupLimitVpcItem < TencentCloud::Common::AbstractModel
        # @param Region: 备份文件的下载地址对应VPC 所属的地域。
        # @type Region: String
        # @param VpcList: 备份文件下载地址的 VPC 列表。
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

      # 大Key详情
      class BigKeyInfo < TencentCloud::Common::AbstractModel
        # @param DB: 所属的database
        # @type DB: Integer
        # @param Key: 大Key
        # @type Key: String
        # @param Type: 类型
        # @type Type: String
        # @param Size: 大小
        # @type Size: Integer
        # @param Updatetime: 数据时间戳
        # @type Updatetime: Integer

        attr_accessor :DB, :Key, :Type, :Size, :Updatetime

        def initialize(db=nil, key=nil, type=nil, size=nil, updatetime=nil)
          @DB = db
          @Key = key
          @Type = type
          @Size = size
          @Updatetime = updatetime
        end

        def deserialize(params)
          @DB = params['DB']
          @Key = params['Key']
          @Type = params['Type']
          @Size = params['Size']
          @Updatetime = params['Updatetime']
        end
      end

      # 大Key类型分布详情
      class BigKeyTypeInfo < TencentCloud::Common::AbstractModel
        # @param Type: 类型
        # @type Type: String
        # @param Count: 数量
        # @type Count: Integer
        # @param Size: 大小
        # @type Size: Integer
        # @param Updatetime: 时间戳
        # @type Updatetime: Integer

        attr_accessor :Type, :Count, :Size, :Updatetime

        def initialize(type=nil, count=nil, size=nil, updatetime=nil)
          @Type = type
          @Count = count
          @Size = size
          @Updatetime = updatetime
        end

        def deserialize(params)
          @Type = params['Type']
          @Count = params['Count']
          @Size = params['Size']
          @Updatetime = params['Updatetime']
        end
      end

      # redis独享集群详细信息
      class CDCResource < TencentCloud::Common::AbstractModel
        # @param AppId: 用户的Appid
        # @type AppId: Integer
        # @param RegionId: 地域id
        # @type RegionId: Integer
        # @param ZoneId: 可用区id
        # @type ZoneId: Integer
        # @param RedisClusterId: redis独享集群id
        # @type RedisClusterId: String
        # @param PayMode: 计费模式，1-包年包月，0-按量计费
        # @type PayMode: Integer
        # @param ProjectId: 项目id
        # @type ProjectId: Integer
        # @param AutoRenewFlag: 自动续费标识，0 - 默认状态（手动续费）；1 - 自动续费；2 - 明确不自动续费
        # @type AutoRenewFlag: Integer
        # @param ClusterName: 独享集群名称
        # @type ClusterName: String
        # @param StartTime: 实例创建时间
        # @type StartTime: String
        # @param EndTime: 实例到期时间
        # @type EndTime: String
        # @param Status: 集群状态：1-流程中，2-运行中，3-已隔离
        # @type Status: Integer
        # @param BaseBundles: 基础管控资源包
        # @type BaseBundles: Array
        # @param ResourceBundles: 资源包列表
        # @type ResourceBundles: Array
        # @param DedicatedClusterId: 所属本地专有集群id
        # @type DedicatedClusterId: String

        attr_accessor :AppId, :RegionId, :ZoneId, :RedisClusterId, :PayMode, :ProjectId, :AutoRenewFlag, :ClusterName, :StartTime, :EndTime, :Status, :BaseBundles, :ResourceBundles, :DedicatedClusterId

        def initialize(appid=nil, regionid=nil, zoneid=nil, redisclusterid=nil, paymode=nil, projectid=nil, autorenewflag=nil, clustername=nil, starttime=nil, endtime=nil, status=nil, basebundles=nil, resourcebundles=nil, dedicatedclusterid=nil)
          @AppId = appid
          @RegionId = regionid
          @ZoneId = zoneid
          @RedisClusterId = redisclusterid
          @PayMode = paymode
          @ProjectId = projectid
          @AutoRenewFlag = autorenewflag
          @ClusterName = clustername
          @StartTime = starttime
          @EndTime = endtime
          @Status = status
          @BaseBundles = basebundles
          @ResourceBundles = resourcebundles
          @DedicatedClusterId = dedicatedclusterid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @RegionId = params['RegionId']
          @ZoneId = params['ZoneId']
          @RedisClusterId = params['RedisClusterId']
          @PayMode = params['PayMode']
          @ProjectId = params['ProjectId']
          @AutoRenewFlag = params['AutoRenewFlag']
          @ClusterName = params['ClusterName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Status = params['Status']
          unless params['BaseBundles'].nil?
            @BaseBundles = []
            params['BaseBundles'].each do |i|
              resourcebundle_tmp = ResourceBundle.new
              resourcebundle_tmp.deserialize(i)
              @BaseBundles << resourcebundle_tmp
            end
          end
          unless params['ResourceBundles'].nil?
            @ResourceBundles = []
            params['ResourceBundles'].each do |i|
              resourcebundle_tmp = ResourceBundle.new
              resourcebundle_tmp.deserialize(i)
              @ResourceBundles << resourcebundle_tmp
            end
          end
          @DedicatedClusterId = params['DedicatedClusterId']
        end
      end

      # ChangeInstanceRole请求参数结构体
      class ChangeInstanceRoleRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 复制组ID。请登录[Redis控制台的全球复制](https://console.cloud.tencent.com/redis/replication)页面获取复制组 ID。
        # @type GroupId: String
        # @param InstanceId: 实例ID。请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param InstanceRole: 实例角色。
        # - rw：可读写。
        # - r：只读。
        # @type InstanceRole: String

        attr_accessor :GroupId, :InstanceId, :InstanceRole

        def initialize(groupid=nil, instanceid=nil, instancerole=nil)
          @GroupId = groupid
          @InstanceId = instanceid
          @InstanceRole = instancerole
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @InstanceId = params['InstanceId']
          @InstanceRole = params['InstanceRole']
        end
      end

      # ChangeInstanceRole返回参数结构体
      class ChangeInstanceRoleResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步流程ID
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

      # ChangeMasterInstance请求参数结构体
      class ChangeMasterInstanceRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 复制组ID。创建复制组时，系统自动分配的 ID，是复制组的唯一标识。例如：crs-rpl-m3zt****，请登录[Redis 控制台](https://console.cloud.tencent.com/redis/replication)的全球复制组列表获取复制组 ID。
        # @type GroupId: String
        # @param InstanceId: 指定待提升为主实例的只读实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。

        # @type InstanceId: String
        # @param ForceSwitch: 标识是否强制提主。
        # - true：强制提主。
        # - false：不强制提主。
        # @type ForceSwitch: Boolean

        attr_accessor :GroupId, :InstanceId, :ForceSwitch

        def initialize(groupid=nil, instanceid=nil, forceswitch=nil)
          @GroupId = groupid
          @InstanceId = instanceid
          @ForceSwitch = forceswitch
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @InstanceId = params['InstanceId']
          @ForceSwitch = params['ForceSwitch']
        end
      end

      # ChangeMasterInstance返回参数结构体
      class ChangeMasterInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步流程ID。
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

      # ChangeReplicaToMaster请求参数结构体
      class ChangeReplicaToMasterRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param GroupId: <p>副本节点组 ID，请通过接口<a href="https://cloud.tencent.com/document/product/239/50312">DescribeInstanceZoneInfo</a>获取多 AZ备节点组的 ID 信息。单 AZ，则无需配置该参数。</p>
        # @type GroupId: Integer
        # @param Emergency: <p>紧急模式。</p><p>枚举值：</p><ul><li>false： 标准模式（安全推荐）</li><li>true： 极速模式：（高危加速）跳过校验、极速提主。高位操作，极易在异常情况下产生单主节点。</li></ul><p>默认值：false</p>
        # @type Emergency: Boolean

        attr_accessor :InstanceId, :GroupId, :Emergency

        def initialize(instanceid=nil, groupid=nil, emergency=nil)
          @InstanceId = instanceid
          @GroupId = groupid
          @Emergency = emergency
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @GroupId = params['GroupId']
          @Emergency = params['Emergency']
        end
      end

      # ChangeReplicaToMaster返回参数结构体
      class ChangeReplicaToMasterResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>异步任务ID。</p>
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

      # CleanUpInstance请求参数结构体
      class CleanUpInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录 [Redis 控制台回收站](https://console.cloud.tencent.com/redis/recycle)的实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # CleanUpInstance返回参数结构体
      class CleanUpInstanceResponse < TencentCloud::Common::AbstractModel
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

      # ClearInstance请求参数结构体
      class ClearInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Password: 实例访问密码。
        # - 免密访问：无需配置。
        # - 密码认证：必须配置。字符个数为[8,64]，至少包含小写字母、大写字母、数字和字符 ()`~!@#$%^&*-+=_|{}[]:;<>,.?/ 中的2种，不能以"/"开头。
        # @type Password: String
        # @param EncryptPassword: 是否加密密码
        # @type EncryptPassword: Boolean

        attr_accessor :InstanceId, :Password, :EncryptPassword

        def initialize(instanceid=nil, password=nil, encryptpassword=nil)
          @InstanceId = instanceid
          @Password = password
          @EncryptPassword = encryptpassword
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Password = params['Password']
          @EncryptPassword = params['EncryptPassword']
        end
      end

      # ClearInstance返回参数结构体
      class ClearInstanceResponse < TencentCloud::Common::AbstractModel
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

      # 克隆实例接口选择克隆账号配置
      class CloneCustomAccountPasswordConfig < TencentCloud::Common::AbstractModel
        # @param AccountName: <p>自定义账号名称</p>
        # @type AccountName: String
        # @param AccountPassword: <p>自定义账号密码</p>
        # @type AccountPassword: String

        attr_accessor :AccountName, :AccountPassword

        def initialize(accountname=nil, accountpassword=nil)
          @AccountName = accountname
          @AccountPassword = accountpassword
        end

        def deserialize(params)
          @AccountName = params['AccountName']
          @AccountPassword = params['AccountPassword']
        end
      end

      # CloneInstances请求参数结构体
      class CloneInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定待克隆的源实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param GoodsNum: <p>单次克隆实例的数量。</p><ul><li>包年包月每次购买最大数量为100。</li><li>按量计费每次购买最大数量为30。</li></ul>
        # @type GoodsNum: Integer
        # @param ZoneId: <p>克隆实例所属的可用区ID。当前所支持的可用区 ID，请参见<a href="https://cloud.tencent.com/document/product/239/4106">地域和可用区</a> 。</p>
        # @type ZoneId: Integer
        # @param BillingMode: <p>付费方式。<ul><li>0：按量计费。</li><li>1：包年包月。</li></ul></p>
        # @type BillingMode: Integer
        # @param Period: <p>购买实例时长。<ul><li>单位：月。</li><li>付费方式选择包年包月计费时，取值范围为[1,2,3,4,5,6,7,8,9,10,11,12,24,36,48,60]。</li><li>付费方式选择按量计费时，设置为1。</li></ul></p>
        # @type Period: Integer
        # @param SecurityGroupIdList: <p>安全组ID。请通过 <a href="https://cloud.tencent.com/document/product/239/34447">DescribeInstanceSecurityGroup</a> 接口获取实例的安全组 ID。</p>
        # @type SecurityGroupIdList: Array
        # @param BackupId: <p>克隆实例使用的备份ID。请通过接口<a href="https://cloud.tencent.com/document/product/239/20011">DescribeInstanceBackups</a>获取备份ID。</p>
        # @type BackupId: String
        # @param NoAuth: <p>配置克隆实例是否支持免密访问。开启 SSL 与外网均不支持免密访问。<ul><li>true：免密实例，</li><li>false：非免密实例。默认为非免密实例。</li></ul></p>
        # @type NoAuth: Boolean
        # @param VpcId: <p>配置克隆实例的私有网络ID。如果未配置该参数，默认选择基础网络。</p>
        # @type VpcId: String
        # @param SubnetId: <p>配置克隆实例所属私有网络的子网。基础网络时该参数无需配置。</p>
        # @type SubnetId: String
        # @param InstanceName: <p>克隆实例的名称。<br>仅支持长度小于60的中文、英文或者数字，短划线&quot;-&quot;、下划线&quot;_&quot;。<br></p>
        # @type InstanceName: String
        # @param Password: <p>克隆实例的访问密码。<ul><li>当输入参数<b>NoAuth</b>为<b>true</b>时，可不设置该参数。</li><li>当实例为Redis2.8、4.0和5.0时，其密码格式为：8-30个字符，至少包含小写字母、大写字母、数字和字符 ()`~!@#$%^&amp;*-+=_|{}[]:;&lt;&gt;,.?/ 中的2种，不能以&quot;/&quot;开头；</li><li>当实例为CKV 3.2时，其密码格式为：8-30个字符，必须包含字母和数字，且不包含其他字符。</li></ul></p>
        # @type Password: String
        # @param AutoRenew: <p>自动续费标识。<ul><li>0：默认状态，手动续费。</li><li>1：自动续费。</li><li>2：不自动续费，到期自动隔离。</li></ul></p>
        # @type AutoRenew: Integer
        # @param VPort: <p>用户自定义的端口，默认为6379，取值范围[1024,65535]。</p>
        # @type VPort: Integer
        # @param NodeSet: <p>实例的节点信息。<ul><li>目前支持配置节点的类型（主节点或者副本节点），及其节点的可用区信息。具体信息，请参见<a href="https://cloud.tencent.com/document/product/239/20022#RedisNodeInfo">RedisNodeInfo</a>。</li><li>单可用区部署可不配置该参数。</li></ul></p>
        # @type NodeSet: Array
        # @param ProjectId: <p>项目 ID。登录<a href="https://console.cloud.tencent.com/redis#/">Redis 控制台</a>，可在右上角的<b>账号中心</b> &gt; <b>项目管理</b>中查找项目ID。</p>
        # @type ProjectId: Integer
        # @param ResourceTags: <p>克隆实例需绑定的标签。</p>
        # @type ResourceTags: Array
        # @param TemplateId: <p>指定克隆实例相关的参数模板 ID。</p><ul><li>若不配置该参数，则系统会依据所选择的兼容版本及架构，自动适配对应的默认模板。</li><li>请通过<a href="https://cloud.tencent.com/document/product/239/58750">DescribeParamTemplates</a>接口，查询实例的参数模板列表，获取模板 ID 编号。</li></ul>
        # @type TemplateId: String
        # @param AlarmPolicyList: <p>指定克隆实例的告警策略 ID。请登录<a href="https://console.cloud.tencent.com/monitor/alarm2/policy">腾讯云可观测平台控制台</a>，在 <b>告警管理</b> &gt; <b>策略管理</b>页面获取策略 ID 信息。</p>
        # @type AlarmPolicyList: Array
        # @param CloneTime: <p>克隆指定恢复数据的时间。<br>仅支持已开通秒级备份的实例</p>
        # @type CloneTime: String
        # @param EncryptPassword: <p>是否加密密码</p>
        # @type EncryptPassword: Boolean
        # @param PasswordPolicy: <p>实例密码复杂度策略</p><p>入参限制：未传或 Enabled=false 视为不启用，按默认规则校验</p>
        # @type PasswordPolicy: :class:`Tencentcloud::Redis.v20180412.models.PasswordPolicy`
        # @param EnableSSL: <p>是否开启 SSL 加密传输。</p><p>枚举值：</p><ul><li>true： 开启。</li><li>false： 关闭（默认值）。</li></ul><p>默认值：false</p>
        # @type EnableSSL: Boolean
        # @param SSLBindPrivateIPv4: <p>开启 SSL 时，是否将实例的内网 IPv4 地址写入证书的域名别名（SAN）中。仅在 EnableSSL 为 true 时生效。</p><p>枚举值：</p><ul><li>true： 允许使用内网 IP 进行 SSL 证书校验。</li><li>false： 不添加证书的 SAN 扩展信息。</li></ul><p>默认值：false</p>
        # @type SSLBindPrivateIPv4: Boolean
        # @param ProductVersion: <p>指实例类型</p><p>枚举值：</p><ul><li>local： 通用 I 型</li><li>localv2： 通用 II 型</li></ul><p>不传则默认和原实例类型保持一致</p>
        # @type ProductVersion: String
        # @param CloneCustomAccounts: <p>是否同步自定义账号和权限</p><p>默认值：false</p>
        # @type CloneCustomAccounts: Boolean
        # @param CustomAccountPasswordMode: <p>密码模式：inherit（继承源密码）或 reset（统一重置）</p><p>枚举值：</p><ul><li>inherit： 继承源密码</li><li>reset： 统一重置</li></ul>
        # @type CustomAccountPasswordMode: String
        # @param CustomAccountPasswordConfigs: <p>逐账号密码配置</p>
        # @type CustomAccountPasswordConfigs: Array

        attr_accessor :InstanceId, :GoodsNum, :ZoneId, :BillingMode, :Period, :SecurityGroupIdList, :BackupId, :NoAuth, :VpcId, :SubnetId, :InstanceName, :Password, :AutoRenew, :VPort, :NodeSet, :ProjectId, :ResourceTags, :TemplateId, :AlarmPolicyList, :CloneTime, :EncryptPassword, :PasswordPolicy, :EnableSSL, :SSLBindPrivateIPv4, :ProductVersion, :CloneCustomAccounts, :CustomAccountPasswordMode, :CustomAccountPasswordConfigs

        def initialize(instanceid=nil, goodsnum=nil, zoneid=nil, billingmode=nil, period=nil, securitygroupidlist=nil, backupid=nil, noauth=nil, vpcid=nil, subnetid=nil, instancename=nil, password=nil, autorenew=nil, vport=nil, nodeset=nil, projectid=nil, resourcetags=nil, templateid=nil, alarmpolicylist=nil, clonetime=nil, encryptpassword=nil, passwordpolicy=nil, enablessl=nil, sslbindprivateipv4=nil, productversion=nil, clonecustomaccounts=nil, customaccountpasswordmode=nil, customaccountpasswordconfigs=nil)
          @InstanceId = instanceid
          @GoodsNum = goodsnum
          @ZoneId = zoneid
          @BillingMode = billingmode
          @Period = period
          @SecurityGroupIdList = securitygroupidlist
          @BackupId = backupid
          @NoAuth = noauth
          @VpcId = vpcid
          @SubnetId = subnetid
          @InstanceName = instancename
          @Password = password
          @AutoRenew = autorenew
          @VPort = vport
          @NodeSet = nodeset
          @ProjectId = projectid
          @ResourceTags = resourcetags
          @TemplateId = templateid
          @AlarmPolicyList = alarmpolicylist
          @CloneTime = clonetime
          @EncryptPassword = encryptpassword
          @PasswordPolicy = passwordpolicy
          @EnableSSL = enablessl
          @SSLBindPrivateIPv4 = sslbindprivateipv4
          @ProductVersion = productversion
          @CloneCustomAccounts = clonecustomaccounts
          @CustomAccountPasswordMode = customaccountpasswordmode
          @CustomAccountPasswordConfigs = customaccountpasswordconfigs
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @GoodsNum = params['GoodsNum']
          @ZoneId = params['ZoneId']
          @BillingMode = params['BillingMode']
          @Period = params['Period']
          @SecurityGroupIdList = params['SecurityGroupIdList']
          @BackupId = params['BackupId']
          @NoAuth = params['NoAuth']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @InstanceName = params['InstanceName']
          @Password = params['Password']
          @AutoRenew = params['AutoRenew']
          @VPort = params['VPort']
          unless params['NodeSet'].nil?
            @NodeSet = []
            params['NodeSet'].each do |i|
              redisnodeinfo_tmp = RedisNodeInfo.new
              redisnodeinfo_tmp.deserialize(i)
              @NodeSet << redisnodeinfo_tmp
            end
          end
          @ProjectId = params['ProjectId']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              resourcetag_tmp = ResourceTag.new
              resourcetag_tmp.deserialize(i)
              @ResourceTags << resourcetag_tmp
            end
          end
          @TemplateId = params['TemplateId']
          @AlarmPolicyList = params['AlarmPolicyList']
          @CloneTime = params['CloneTime']
          @EncryptPassword = params['EncryptPassword']
          unless params['PasswordPolicy'].nil?
            @PasswordPolicy = PasswordPolicy.new
            @PasswordPolicy.deserialize(params['PasswordPolicy'])
          end
          @EnableSSL = params['EnableSSL']
          @SSLBindPrivateIPv4 = params['SSLBindPrivateIPv4']
          @ProductVersion = params['ProductVersion']
          @CloneCustomAccounts = params['CloneCustomAccounts']
          @CustomAccountPasswordMode = params['CustomAccountPasswordMode']
          unless params['CustomAccountPasswordConfigs'].nil?
            @CustomAccountPasswordConfigs = []
            params['CustomAccountPasswordConfigs'].each do |i|
              clonecustomaccountpasswordconfig_tmp = CloneCustomAccountPasswordConfig.new
              clonecustomaccountpasswordconfig_tmp.deserialize(i)
              @CustomAccountPasswordConfigs << clonecustomaccountpasswordconfig_tmp
            end
          end
        end
      end

      # CloneInstances返回参数结构体
      class CloneInstancesResponse < TencentCloud::Common::AbstractModel
        # @param DealId: <p>交易的ID。</p>
        # @type DealId: String
        # @param InstanceIds: <p>克隆实例的 ID。</p>
        # @type InstanceIds: Array
        # @param DealName: <p>订单号。</p>
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealId, :InstanceIds, :DealName, :RequestId
        extend Gem::Deprecate
        deprecate :DealId, :none, 2026, 12
        deprecate :DealId=, :none, 2026, 12

        def initialize(dealid=nil, instanceids=nil, dealname=nil, requestid=nil)
          @DealId = dealid
          @InstanceIds = instanceids
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @DealId = params['DealId']
          @InstanceIds = params['InstanceIds']
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # CloseLog请求参数结构体
      class CloseLogRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param LogType: <p>日志类型</p>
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

      # CloseLog返回参数结构体
      class CloseLogResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CloseSSL请求参数结构体
      class CloseSSLRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param AddressType: <p>SSL地址类型。</p><p>枚举值：</p><ul><li>0：  不限。</li><li>1： 内网IPv4。</li><li>2：  内网IPv6。</li><li>3： 外网。</li><li>-1： 未指定。</li></ul><p>默认值：0</p>
        # @type AddressType: Integer

        attr_accessor :InstanceId, :AddressType

        def initialize(instanceid=nil, addresstype=nil)
          @InstanceId = instanceid
          @AddressType = addresstype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AddressType = params['AddressType']
        end
      end

      # CloseSSL返回参数结构体
      class CloseSSLResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID。</p>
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

      # 命令耗时
      class CommandTake < TencentCloud::Common::AbstractModel
        # @param Cmd: 命令名。
        # @type Cmd: String
        # @param Took: 耗时时长。单位：ms。
        # @type Took: Integer

        attr_accessor :Cmd, :Took

        def initialize(cmd=nil, took=nil)
          @Cmd = cmd
          @Took = took
        end

        def deserialize(params)
          @Cmd = params['Cmd']
          @Took = params['Took']
        end
      end

      # CreateExportTask请求参数结构体
      class CreateExportTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param LogType: <p>日志类型。</p><p>枚举值：</p><ul><li>auditLog： 审计日志。</li></ul>
        # @type LogType: String
        # @param StartTime: <p>日志检索的起始时间。</p><p>参数格式：YYYY-MM-DD HH:mm:ss，例如 2026-03-06 00:00:00。返回结果中仅包含该时间点及之后的日志。</p>
        # @type StartTime: String
        # @param EndTime: <p>日志检索的结束时间。</p><p>参数格式：YYYY-MM-DD HH:mm:ss，例如 2026-03-06 23:59:59。返回结果中仅包含该时间点及之前的日志。</p>
        # @type EndTime: String
        # @param LogFilter: <p>设置日志筛选字段，过滤并下载符合条件的日志。</p>
        # @type LogFilter: Array
        # @param ColumnFilter: <p>自定义下载的日志字段，多个字段以逗号分隔，例如 &quot;timestamp,operation,user&quot;。指定后仅下载所选字段的数据。不传该参数时，默认下载所有字段。</p>
        # @type ColumnFilter: Array

        attr_accessor :InstanceId, :LogType, :StartTime, :EndTime, :LogFilter, :ColumnFilter

        def initialize(instanceid=nil, logtype=nil, starttime=nil, endtime=nil, logfilter=nil, columnfilter=nil)
          @InstanceId = instanceid
          @LogType = logtype
          @StartTime = starttime
          @EndTime = endtime
          @LogFilter = logfilter
          @ColumnFilter = columnfilter
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LogType = params['LogType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['LogFilter'].nil?
            @LogFilter = []
            params['LogFilter'].each do |i|
              logfilter_tmp = LogFilter.new
              logfilter_tmp.deserialize(i)
              @LogFilter << logfilter_tmp
            end
          end
          @ColumnFilter = params['ColumnFilter']
        end
      end

      # CreateExportTask返回参数结构体
      class CreateExportTaskResponse < TencentCloud::Common::AbstractModel
        # @param FileName: <p>文件名称</p>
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

      # CreateInstanceAccount请求参数结构体
      class CreateInstanceAccountRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID，请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param AccountName: <p>自定义的访问数据库的账号名称。</p><ul><li>仅由字母、数字、下划线、中划线组成。</li><li>长度不能大于32位。</li></ul>
        # @type AccountName: String
        # @param AccountPassword: <p>设置自定义账号的密码。密码复杂度要求如下：</p><ul><li>字符个数为[8,64]。</li><li>至少包含小写字母、大写字母、数字和字符 ()`~!@#$%^&amp;*-+=_|{}[]:;&lt;&gt;,.?/ 中的两种。</li><li>不能以&quot;/&quot;开头。</li></ul>
        # @type AccountPassword: String
        # @param ReadonlyPolicy: <p>指定账号的读请求路由分发至主节点或副本节点。未开启副本只读，不支持选择副本节点。</p><ul><li>master：主节点</li><li>replication：副本节点</li></ul>
        # @type ReadonlyPolicy: Array
        # @param Privilege: <p>账户读写权限，支持选择只读与读写权限。</p><ul><li>r：只读。</li><li>rw: 读写。</li></ul>
        # @type Privilege: String
        # @param Remark: <p>账号备注描述信息，长度为[0,64] 字节，支持中文。</p>
        # @type Remark: String
        # @param EncryptPassword: <p>是否启用密码加密传输。</p><ul><li>true：加密。</li><li>false：不加密（默认值）。</li></ul>
        # @type EncryptPassword: Boolean

        attr_accessor :InstanceId, :AccountName, :AccountPassword, :ReadonlyPolicy, :Privilege, :Remark, :EncryptPassword

        def initialize(instanceid=nil, accountname=nil, accountpassword=nil, readonlypolicy=nil, privilege=nil, remark=nil, encryptpassword=nil)
          @InstanceId = instanceid
          @AccountName = accountname
          @AccountPassword = accountpassword
          @ReadonlyPolicy = readonlypolicy
          @Privilege = privilege
          @Remark = remark
          @EncryptPassword = encryptpassword
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AccountName = params['AccountName']
          @AccountPassword = params['AccountPassword']
          @ReadonlyPolicy = params['ReadonlyPolicy']
          @Privilege = params['Privilege']
          @Remark = params['Remark']
          @EncryptPassword = params['EncryptPassword']
        end
      end

      # CreateInstanceAccount返回参数结构体
      class CreateInstanceAccountResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID。</p>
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

      # CreateInstances请求参数结构体
      class CreateInstancesRequest < TencentCloud::Common::AbstractModel
        # @param TypeId: <p>实例类型。</p><ul><li>2：Redis 2.8 内存版（标准架构）。</li><li>3：CKV 3.2 内存版（标准架构）。</li><li>4：CKV 3.2 内存版（集群架构）。</li><li>6：Redis 4.0 内存版（标准架构）。</li><li>7：Redis 4.0 内存版（集群架构）。</li><li>8：Redis 5.0 内存版（标准架构）。</li><li>9：Redis 5.0 内存版（集群架构）。</li><li>15：Redis 6.2 内存版（标准架构）。</li><li>16：Redis 6.2 内存版（集群架构）。</li><li>17：Redis 7.0 内存版（标准架构）。</li><li>18：Redis 7.0 内存版（集群架构）。</li><li>19：Valkey 8.0 内存版（标准架构）。</li><li>20：Valkey 8.0 内存版（集群架构）。</li><li>21：Valkey 9.0 内存版（标准架构）。</li><li>22：Valkey 9.0 内存版（集群架构）。</li><li>200：Memcached 1.6 内存版（集群架构）。<br><strong>说明</strong>：CKV 版本当前有存量用户使用，暂时保留。</li></ul>
        # @type TypeId: Integer
        # @param MemSize: <p>内存容量，单位为MB， 数值需为1024的整数倍。具体规格，请通过 <a href="https://cloud.tencent.com/document/api/239/30600">DescribeProductInfo</a> 接口查询全地域的售卖规格。</p><ul><li><strong>TypeId</strong>为标准架构时，<strong>MemSize</strong>是实例总内存容量；</li><li><strong>TypeId</strong>为集群架构时，<strong>MemSize</strong>是单分片内存容量。</li></ul>
        # @type MemSize: Integer
        # @param GoodsNum: <p>实例数量，单次购买实例数量。具体信息，请通过 <a href="https://cloud.tencent.com/document/api/239/30600">DescribeProductInfo</a> 接口查询全地域的售卖规格。</p>
        # @type GoodsNum: Integer
        # @param Period: <p>购买实例的时长。</p><ul><li>若 <strong>BillingMode</strong>为<strong>1</strong>，即计费方式为包年包月时，需设置该参数，指定所购买实例的时长。单位：月，取值范围 [1,2,3,4,5,6,7,8,9,10,11,12,24,36]。</li><li>若 <strong>BillingMode</strong>为<strong>0</strong>，即计费方式为按量计费时，该参数配置为1。</li></ul>
        # @type Period: Integer
        # @param BillingMode: <p>计费方式。</p><ul><li>0：按量计费。</li><li>1：包年包月。</li></ul>
        # @type BillingMode: Integer
        # @param ZoneId: <p>实例所属的可用区ID，可参考<a href="https://cloud.tencent.com/document/product/239/4106">地域和可用区</a>  。</p>
        # @type ZoneId: Integer
        # @param Password: <p>访问实例的密码。</p><ul><li>当输入参数<strong>NoAuth</strong>为<strong>true</strong>时，指设置实例为免密码访问，Password可不用配置，否则Password为必填参数。</li><li>当实例类型<strong>TypeId</strong>为Redis 2.8 内存版标准架构、Redis 4.0、5.0、6.2、7.0内存版标准架构或集群架构时，其密码复杂度要求为：8-64个字符，至少包含小写字母、大写字母、数字和字符()`~!@#$%^&amp;*-+=_|{}[]:;&lt;&gt;,.?/ 中的2种，不能以&quot;/&quot;开头。</li><li>当实例类型<strong>TypeId</strong>为CKV 3.2 内存版标准架构或集群架构时，其密码复杂度为：8-30个字符，必须包含字母和数字，且不包含其他字符。</li></ul>
        # @type Password: String
        # @param VpcId: <p>私有网络ID。如果不配置该参数则默认选择基础网络。请登录 <a href="https://console.cloud.tencent.com/vpc">私有网络</a>控制台查询具体的ID。</p>
        # @type VpcId: String
        # @param SubnetId: <p>私有网络VPC的子网。基础网络下， 该参数无需配置。请登录 <a href="https://console.cloud.tencent.com/vpc">私有网络</a>控制台查询子网列表获取具体的 ID。</p>
        # @type SubnetId: String
        # @param ProjectId: <p>项目 ID。请登录<a href="https://console.cloud.tencent.com/redis#/">Redis控制台</a>，在右上角的账户信息菜单中，选择<strong>项目管理</strong>查询项目 ID。</p>
        # @type ProjectId: Integer
        # @param AutoRenew: <p>自动续费标识。</p><ul><li>0：默认状态（手动续费）。</li><li>1：自动续费。</li><li>2：到期不续费。</li></ul>
        # @type AutoRenew: Integer
        # @param SecurityGroupIdList: <p>安全组 ID 数组。</p><ul><li>安全组是一种虚拟防火墙，对云数据库实例的网络访问进行控制。创建实例时，建议绑定相应的安全组。</li><li>请通过 <a href="https://cloud.tencent.com/document/product/239/34447">DescribeInstanceSecurityGroup</a> 接口获取实例的安全组 ID。</li></ul>
        # @type SecurityGroupIdList: Array
        # @param VPort: <p>用户自定义的网络端口。默认为6379，范围为 [1024,65535]。</p>
        # @type VPort: Integer
        # @param RedisShardNum: <p>实例分片数量。</p><ul><li>标准版实例无需配置该参数。</li><li>集群版实例，分片数量范围为：[1、3、5、8、12、16、24、32、40、48、64、80、96、128]。</li></ul>
        # @type RedisShardNum: Integer
        # @param RedisReplicasNum: <p>实例副本数量。</p><ul><li>Redis 内存版 4.0、5.0、6.2、7.0 标准架构和集群架构支持副本数量范围为[1,5]。</li><li>Redis 2.8标准版、CKV标准版只支持1副本。</li></ul>
        # @type RedisReplicasNum: Integer
        # @param ReplicasReadonly: <p>标识实例是否需支持副本只读。</p><ul><li>Redis 2.8 标准版、CKV标准版不支持副本只读。</li><li>开启副本只读，实例将自动读写分离，写请求路由到主节点，读请求路由到副本节点。</li><li>如需开启副本只读，建议副本数量大于等于2。</li></ul>
        # @type ReplicasReadonly: Boolean
        # @param InstanceName: <p>实例名称。命名要求：仅支持长度小于60的中文、英文或者数字，短划线&quot;-&quot;、下划线&quot;_&quot;。</p>
        # @type InstanceName: String
        # @param NoAuth: <p>配置实例是否支持免密码访问。</p><ul><li>true：免密访问实例。</li><li>false：非免密访问实例。默认为非免密方式，仅VPC网络的实例支持免密码访问。</li></ul>
        # @type NoAuth: Boolean
        # @param NodeSet: <p>实例的节点信息，包含节点 ID、节点类型、节点可用区 ID等。具体信息，请参见<a href="https://cloud.tencent.com/document/product/239/20022">RedisNodeInfo </a>。<br>目前支持传入节点的类型（主节点或者副本节点），节点的可用区。未指定该参数时，在支持多可用区部署的地域，系统将默认创建多可用区架构实例。</p>
        # @type NodeSet: Array
        # @param ResourceTags: <p>给实例设定标签。</p>
        # @type ResourceTags: Array
        # @param ZoneName: <p>指定实例所属的可用区名称。具体信息，请参见<a href="https://cloud.tencent.com/document/product/239/4106">地域和可用区</a>  。</p>
        # @type ZoneName: String
        # @param TemplateId: <p>指定实例相关的参数模板 ID。</p><ul><li>若不配置该参数，则系统会依据所选择的兼容版本及架构，自动适配对应的默认模板。</li><li>请通过<a href="https://cloud.tencent.com/document/product/239/58750">DescribeParamTemplates</a>接口，查询实例的参数模板列表，获取模板 ID 编号。</li></ul>
        # @type TemplateId: String
        # @param DryRun: <p>内部参数，标识创建实例是否需要检查。</p><ul><li>false ：默认值。发送正常请求，通过检查后直接创建实例。</li><li>true：发送检查请求，不会创建实例。</li></ul>
        # @type DryRun: Boolean
        # @param ProductVersion: <p>指实例部署类型。</p><p>枚举值：</p><ul><li>local： 通用 I 型。</li><li>localv2： 通用 II 型。</li><li>cdc： 独享集群型。</li><li>cloud： 云原生，当前已暂停售卖。</li></ul>
        # @type ProductVersion: String
        # @param RedisClusterId: <p>独享集群 ID。</p><ul><li>当 <strong>ProductVersion</strong> 设置为 <strong>cdc</strong> 时，该参数必须设置。</li><li>请通过接口<a href="https://cloud.tencent.com/document/product/239/109628"> DescribeRedisClusters</a> 获取集群 ID。</li></ul>
        # @type RedisClusterId: String
        # @param AlarmPolicyList: <p>告警策略 ID 数组。</p><ul><li>请登录<a href="https://console.cloud.tencent.com/monitor/alarm/policy">腾讯云可观测平台-告警管理-策略管理</a>获取告警策略 ID。</li><li>若不配置该参数，则绑定默认告警策略。默认告警策略具体信息，请登录<a href="https://console.cloud.tencent.com/monitor/alarm/policy">腾讯云可观测平台-告警管理-策略管理</a>查看。</li></ul>
        # @type AlarmPolicyList: Array
        # @param EncryptPassword: <p>是否启用密码加密传输。</p><ul><li>true：加密。</li><li>false：不加密（默认值）。</li></ul>
        # @type EncryptPassword: Boolean
        # @param PasswordPolicy: <p>实例级密码复杂度策略。未传入或 Enabled=false 时，视为不启用策略，按系统默认规则校验。</p>
        # @type PasswordPolicy: :class:`Tencentcloud::Redis.v20180412.models.PasswordPolicy`
        # @param EnableSSL: <p>是否开启 SSL 加密传输。</p><ul><li>true：开启。</li><li>false：关闭（默认值）。</li></ul>
        # @type EnableSSL: Boolean
        # @param SSLBindPrivateIPv4: <p>开启 SSL 时，是否将实例的内网 IPv4 地址写入证书的域名别名（SAN）中。仅在 EnableSSL 为 true 时生效。</p><ul><li>true：允许使用内网 IP 进行 SSL 证书校验。</li><li>false：不添加证书的 SAN 扩展信息。</li></ul>
        # @type SSLBindPrivateIPv4: Boolean
        # @param ConnectionMode: <p>实例连接访问模式。</p><ul><li>0：代理模式（Proxy Mode，默认值）。</li><li>1：直连模式（Direct Connect Mode）。</li></ul>
        # @type ConnectionMode: Integer

        attr_accessor :TypeId, :MemSize, :GoodsNum, :Period, :BillingMode, :ZoneId, :Password, :VpcId, :SubnetId, :ProjectId, :AutoRenew, :SecurityGroupIdList, :VPort, :RedisShardNum, :RedisReplicasNum, :ReplicasReadonly, :InstanceName, :NoAuth, :NodeSet, :ResourceTags, :ZoneName, :TemplateId, :DryRun, :ProductVersion, :RedisClusterId, :AlarmPolicyList, :EncryptPassword, :PasswordPolicy, :EnableSSL, :SSLBindPrivateIPv4, :ConnectionMode

        def initialize(typeid=nil, memsize=nil, goodsnum=nil, period=nil, billingmode=nil, zoneid=nil, password=nil, vpcid=nil, subnetid=nil, projectid=nil, autorenew=nil, securitygroupidlist=nil, vport=nil, redisshardnum=nil, redisreplicasnum=nil, replicasreadonly=nil, instancename=nil, noauth=nil, nodeset=nil, resourcetags=nil, zonename=nil, templateid=nil, dryrun=nil, productversion=nil, redisclusterid=nil, alarmpolicylist=nil, encryptpassword=nil, passwordpolicy=nil, enablessl=nil, sslbindprivateipv4=nil, connectionmode=nil)
          @TypeId = typeid
          @MemSize = memsize
          @GoodsNum = goodsnum
          @Period = period
          @BillingMode = billingmode
          @ZoneId = zoneid
          @Password = password
          @VpcId = vpcid
          @SubnetId = subnetid
          @ProjectId = projectid
          @AutoRenew = autorenew
          @SecurityGroupIdList = securitygroupidlist
          @VPort = vport
          @RedisShardNum = redisshardnum
          @RedisReplicasNum = redisreplicasnum
          @ReplicasReadonly = replicasreadonly
          @InstanceName = instancename
          @NoAuth = noauth
          @NodeSet = nodeset
          @ResourceTags = resourcetags
          @ZoneName = zonename
          @TemplateId = templateid
          @DryRun = dryrun
          @ProductVersion = productversion
          @RedisClusterId = redisclusterid
          @AlarmPolicyList = alarmpolicylist
          @EncryptPassword = encryptpassword
          @PasswordPolicy = passwordpolicy
          @EnableSSL = enablessl
          @SSLBindPrivateIPv4 = sslbindprivateipv4
          @ConnectionMode = connectionmode
        end

        def deserialize(params)
          @TypeId = params['TypeId']
          @MemSize = params['MemSize']
          @GoodsNum = params['GoodsNum']
          @Period = params['Period']
          @BillingMode = params['BillingMode']
          @ZoneId = params['ZoneId']
          @Password = params['Password']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @ProjectId = params['ProjectId']
          @AutoRenew = params['AutoRenew']
          @SecurityGroupIdList = params['SecurityGroupIdList']
          @VPort = params['VPort']
          @RedisShardNum = params['RedisShardNum']
          @RedisReplicasNum = params['RedisReplicasNum']
          @ReplicasReadonly = params['ReplicasReadonly']
          @InstanceName = params['InstanceName']
          @NoAuth = params['NoAuth']
          unless params['NodeSet'].nil?
            @NodeSet = []
            params['NodeSet'].each do |i|
              redisnodeinfo_tmp = RedisNodeInfo.new
              redisnodeinfo_tmp.deserialize(i)
              @NodeSet << redisnodeinfo_tmp
            end
          end
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              resourcetag_tmp = ResourceTag.new
              resourcetag_tmp.deserialize(i)
              @ResourceTags << resourcetag_tmp
            end
          end
          @ZoneName = params['ZoneName']
          @TemplateId = params['TemplateId']
          @DryRun = params['DryRun']
          @ProductVersion = params['ProductVersion']
          @RedisClusterId = params['RedisClusterId']
          @AlarmPolicyList = params['AlarmPolicyList']
          @EncryptPassword = params['EncryptPassword']
          unless params['PasswordPolicy'].nil?
            @PasswordPolicy = PasswordPolicy.new
            @PasswordPolicy.deserialize(params['PasswordPolicy'])
          end
          @EnableSSL = params['EnableSSL']
          @SSLBindPrivateIPv4 = params['SSLBindPrivateIPv4']
          @ConnectionMode = params['ConnectionMode']
        end
      end

      # CreateInstances返回参数结构体
      class CreateInstancesResponse < TencentCloud::Common::AbstractModel
        # @param DealId: <p>交易的ID。</p>
        # @type DealId: String
        # @param InstanceIds: <p>实例ID。</p>
        # @type InstanceIds: Array
        # @param DealName: <p>订单号。</p>
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealId, :InstanceIds, :DealName, :RequestId
        extend Gem::Deprecate
        deprecate :DealId, :none, 2026, 12
        deprecate :DealId=, :none, 2026, 12

        def initialize(dealid=nil, instanceids=nil, dealname=nil, requestid=nil)
          @DealId = dealid
          @InstanceIds = instanceids
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @DealId = params['DealId']
          @InstanceIds = params['InstanceIds']
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # CreateParamTemplate请求参数结构体
      class CreateParamTemplateRequest < TencentCloud::Common::AbstractModel
        # @param Name: 参数模板名称。字符长度要求为[2,64]。
        # @type Name: String
        # @param Description: 参数模板描述。
        # @type Description: String
        # @param ProductType: 产品类型。
        # - 6：Redis 4.0 内存版（标准架构）。
        # - 7：Redis 4.0 内存版（集群架构）。
        # - 8：Redis 5.0 内存版（标准架构）。
        # - 9：Redis 5.0 内存版（集群架构）。
        # - 15：Redis 6.2 内存版（标准架构）。
        # - 16：Redis 6.2 内存版（集群架构）。
        # - 17：Redis 7.0 内存版（标准架构）。
        # - 18：Redis 7.0 内存版（集群架构）。
        # @type ProductType: Integer
        # @param TemplateId: 源参数模板 ID。
        # @type TemplateId: String
        # @param ParamList: 参数列表。
        # @type ParamList: Array

        attr_accessor :Name, :Description, :ProductType, :TemplateId, :ParamList

        def initialize(name=nil, description=nil, producttype=nil, templateid=nil, paramlist=nil)
          @Name = name
          @Description = description
          @ProductType = producttype
          @TemplateId = templateid
          @ParamList = paramlist
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @ProductType = params['ProductType']
          @TemplateId = params['TemplateId']
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              instanceparam_tmp = InstanceParam.new
              instanceparam_tmp.deserialize(i)
              @ParamList << instanceparam_tmp
            end
          end
        end
      end

      # CreateParamTemplate返回参数结构体
      class CreateParamTemplateResponse < TencentCloud::Common::AbstractModel
        # @param TemplateId: 参数模板 ID。
        # @type TemplateId: String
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

      # CreateReplicationGroup请求参数结构体
      class CreateReplicationGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定复制组中的主实例ID。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param GroupName: 配置复制组名称。仅支持长度为2-64个字符的中文、英文、数字、下划线_、分隔符-。
        # @type GroupName: String
        # @param Remark: 备注信息。
        # @type Remark: String

        attr_accessor :InstanceId, :GroupName, :Remark

        def initialize(instanceid=nil, groupname=nil, remark=nil)
          @InstanceId = instanceid
          @GroupName = groupname
          @Remark = remark
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @GroupName = params['GroupName']
          @Remark = params['Remark']
        end
      end

      # CreateReplicationGroup返回参数结构体
      class CreateReplicationGroupResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步流程ID。
        # @type TaskId: Integer
        # @param GroupId: 复制组string型id
        # @type GroupId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :GroupId, :RequestId

        def initialize(taskid=nil, groupid=nil, requestid=nil)
          @TaskId = taskid
          @GroupId = groupid
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @GroupId = params['GroupId']
          @RequestId = params['RequestId']
        end
      end

      # 延时分布详情
      class DelayDistribution < TencentCloud::Common::AbstractModel
        # @param Ladder: 指延时分布阶梯，其与延时区间的对应关系如下所示。
        # - 1：[0ms,1ms]。
        # - 5： [1ms,5ms]。
        # - 10： [5ms,10ms]。
        # - 50： [10ms,50ms]。
        # - 200：[50ms,200ms]。
        # - -1： [200ms,∞]。
        # @type Ladder: Integer
        # @param Size: 延时处于当前分布阶梯的命令数量，单位：个。
        # @type Size: Integer
        # @param Updatetime: 修改时间。
        # @type Updatetime: Integer

        attr_accessor :Ladder, :Size, :Updatetime

        def initialize(ladder=nil, size=nil, updatetime=nil)
          @Ladder = ladder
          @Size = size
          @Updatetime = updatetime
        end

        def deserialize(params)
          @Ladder = params['Ladder']
          @Size = params['Size']
          @Updatetime = params['Updatetime']
        end
      end

      # DeleteExportTask请求参数结构体
      class DeleteExportTaskRequest < TencentCloud::Common::AbstractModel
        # @param LogType: <p>指定删除的日志类型。</p><p>枚举值：</p><ul><li>auditLog： 审计日志。</li></ul>
        # @type LogType: String
        # @param FileName: <p>指定删除日志的文件名。</p>
        # @type FileName: String
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String

        attr_accessor :LogType, :FileName, :InstanceId

        def initialize(logtype=nil, filename=nil, instanceid=nil)
          @LogType = logtype
          @FileName = filename
          @InstanceId = instanceid
        end

        def deserialize(params)
          @LogType = params['LogType']
          @FileName = params['FileName']
          @InstanceId = params['InstanceId']
        end
      end

      # DeleteExportTask返回参数结构体
      class DeleteExportTaskResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteInstanceAccount请求参数结构体
      class DeleteInstanceAccountRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param AccountName: 子账号名称。请登录[Redis控制台](https://console.cloud.tencent.com/redis)，切换至**账号管理**页面获取。具体信息，请参见[管理账号](https://cloud.tencent.com/document/product/239/36710)。
        # @type AccountName: String

        attr_accessor :InstanceId, :AccountName

        def initialize(instanceid=nil, accountname=nil)
          @InstanceId = instanceid
          @AccountName = accountname
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AccountName = params['AccountName']
        end
      end

      # DeleteInstanceAccount返回参数结构体
      class DeleteInstanceAccountResponse < TencentCloud::Common::AbstractModel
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

      # DeleteParamTemplate请求参数结构体
      class DeleteParamTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 参数模板 ID。请登录 [Redis 控制台的参数模板](https://console.cloud.tencent.com/redis/templates)页面获取模板 ID。
        # @type TemplateId: String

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

      # DeleteReplicationInstance请求参数结构体
      class DeleteReplicationInstanceRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 复制组ID。请登录[Redis控制台的全球复制](https://console.cloud.tencent.com/redis/replication)页面获取复制组 ID。
        # @type GroupId: String
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param SyncType: 数据同步类型。
        # - true：需要数据强同步。
        # - false：不需要强同步，仅限删除主实例。
        # @type SyncType: Boolean

        attr_accessor :GroupId, :InstanceId, :SyncType

        def initialize(groupid=nil, instanceid=nil, synctype=nil)
          @GroupId = groupid
          @InstanceId = instanceid
          @SyncType = synctype
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @InstanceId = params['InstanceId']
          @SyncType = params['SyncType']
        end
      end

      # DeleteReplicationInstance返回参数结构体
      class DeleteReplicationInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步任务ID
        # @type TaskId: Float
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

      # 投递信息
      class DeliverSummary < TencentCloud::Common::AbstractModel
        # @param DeliverType: <p>投递类型，store（存储类），mq（消息通道）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeliverType: String
        # @param DeliverSubType: <p>投递子类型：cls，ckafka。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeliverSubType: String
        # @param DeliverConsumer: <p>投递订阅者</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeliverConsumer: String
        # @param DeliverConsumerName: <p>投递订阅者名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeliverConsumerName: String
        # @param DeliverError: <p>投递</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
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

      # DescribeAutoBackupConfig请求参数结构体
      class DescribeAutoBackupConfigRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeAutoBackupConfig返回参数结构体
      class DescribeAutoBackupConfigResponse < TencentCloud::Common::AbstractModel
        # @param AutoBackupType: <p>该参数因兼容性问题暂时保留，请忽略。</p>
        # @type AutoBackupType: Integer
        # @param WeekDays: <p>备份周期，默认为每天自动备份，Monday，Tuesday，Wednesday，Thursday，Friday，Saturday，Sunday。</p>
        # @type WeekDays: Array
        # @param TimePeriod: <p>备份任务发起时间段。</p>
        # @type TimePeriod: String
        # @param BackupStorageDays: <p>全量备份文件保存天数。默认为7天。如需保存更多天数，请<a href="https://console.cloud.tencent.com/workorder/category">提交工单</a>申请。</p>
        # @type BackupStorageDays: Integer
        # @param BinlogStorageDays: <p>该参数不再使用，请忽略。</p>
        # @type BinlogStorageDays: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoBackupType, :WeekDays, :TimePeriod, :BackupStorageDays, :BinlogStorageDays, :RequestId

        def initialize(autobackuptype=nil, weekdays=nil, timeperiod=nil, backupstoragedays=nil, binlogstoragedays=nil, requestid=nil)
          @AutoBackupType = autobackuptype
          @WeekDays = weekdays
          @TimePeriod = timeperiod
          @BackupStorageDays = backupstoragedays
          @BinlogStorageDays = binlogstoragedays
          @RequestId = requestid
        end

        def deserialize(params)
          @AutoBackupType = params['AutoBackupType']
          @WeekDays = params['WeekDays']
          @TimePeriod = params['TimePeriod']
          @BackupStorageDays = params['BackupStorageDays']
          @BinlogStorageDays = params['BinlogStorageDays']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupDetail请求参数结构体
      class DescribeBackupDetailRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID，请登录<a href="https://console.cloud.tencent.com/redis/instance/list">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param BackupId: <p>备份 ID，可通过接口 <a href="https://cloud.tencent.com/document/product/239/20011">DescribeInstanceBackups</a> 返回的参数 <strong>RedisBackupSet</strong> 获取。</p>
        # @type BackupId: String

        attr_accessor :InstanceId, :BackupId

        def initialize(instanceid=nil, backupid=nil)
          @InstanceId = instanceid
          @BackupId = backupid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackupId = params['BackupId']
        end
      end

      # DescribeBackupDetail返回参数结构体
      class DescribeBackupDetailResponse < TencentCloud::Common::AbstractModel
        # @param BackupId: <p>备份 ID。</p>
        # @type BackupId: String
        # @param StartTime: <p>备份开始时间。</p>
        # @type StartTime: String
        # @param EndTime: <p>备份结束时间。</p>
        # @type EndTime: String
        # @param BackupType: <p>备份方式。 </p><ul><li>1：手动备份。</li><li>0：自动备份。</li></ul>
        # @type BackupType: String
        # @param Status: <p>备份状态。 </p><ul><li>1：备份被其它流程锁定。</li><li>2：备份正常，没有被任何流程锁定。</li><li>-1：备份已过期。</li><li>3：备份正在被导出。</li><li>4：备份导出成功。</li></ul>
        # @type Status: Integer
        # @param Remark: <p>备份的备注信息。</p>
        # @type Remark: String
        # @param Locked: <p>备份是否被锁定。</p><ul><li>0：未被锁定。</li><li>1：已被锁定。</li></ul>
        # @type Locked: Integer
        # @param BackupSize: <p>备份文件大小。单位：Byte。</p>
        # @type BackupSize: Integer
        # @param InstanceType: <p>实例类型。</p>
        # @type InstanceType: Integer
        # @param MemSize: <p>单分片内存规格大小，单位：MB。</p>
        # @type MemSize: Integer
        # @param ShardNum: <p>分片数量。</p>
        # @type ShardNum: Integer
        # @param ReplicasNum: <p>副本数量。</p>
        # @type ReplicasNum: Integer
        # @param Encrypted: <p>是否已加密。</p><p>枚举值：</p><ul><li>true： 已加密</li><li>false： 未加密</li></ul>
        # @type Encrypted: Boolean
        # @param DecryptKey: <p>解密密钥。</p>
        # @type DecryptKey: String
        # @param KmsKeyId: <p>KMS的密钥ID。</p>
        # @type KmsKeyId: String
        # @param KeyAlgorithm: <p>加密该备份文件的加密算法。</p><p>枚举值：</p><ul><li>AES-256-CBC： 当前仅支持AES-256-CBC</li></ul>
        # @type KeyAlgorithm: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackupId, :StartTime, :EndTime, :BackupType, :Status, :Remark, :Locked, :BackupSize, :InstanceType, :MemSize, :ShardNum, :ReplicasNum, :Encrypted, :DecryptKey, :KmsKeyId, :KeyAlgorithm, :RequestId

        def initialize(backupid=nil, starttime=nil, endtime=nil, backuptype=nil, status=nil, remark=nil, locked=nil, backupsize=nil, instancetype=nil, memsize=nil, shardnum=nil, replicasnum=nil, encrypted=nil, decryptkey=nil, kmskeyid=nil, keyalgorithm=nil, requestid=nil)
          @BackupId = backupid
          @StartTime = starttime
          @EndTime = endtime
          @BackupType = backuptype
          @Status = status
          @Remark = remark
          @Locked = locked
          @BackupSize = backupsize
          @InstanceType = instancetype
          @MemSize = memsize
          @ShardNum = shardnum
          @ReplicasNum = replicasnum
          @Encrypted = encrypted
          @DecryptKey = decryptkey
          @KmsKeyId = kmskeyid
          @KeyAlgorithm = keyalgorithm
          @RequestId = requestid
        end

        def deserialize(params)
          @BackupId = params['BackupId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @BackupType = params['BackupType']
          @Status = params['Status']
          @Remark = params['Remark']
          @Locked = params['Locked']
          @BackupSize = params['BackupSize']
          @InstanceType = params['InstanceType']
          @MemSize = params['MemSize']
          @ShardNum = params['ShardNum']
          @ReplicasNum = params['ReplicasNum']
          @Encrypted = params['Encrypted']
          @DecryptKey = params['DecryptKey']
          @KmsKeyId = params['KmsKeyId']
          @KeyAlgorithm = params['KeyAlgorithm']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupDownloadRestriction请求参数结构体
      class DescribeBackupDownloadRestrictionRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeBackupDownloadRestriction返回参数结构体
      class DescribeBackupDownloadRestrictionResponse < TencentCloud::Common::AbstractModel
        # @param LimitType: 下载备份文件的网络限制类型：

        # - NoLimit：不限制，腾讯云内外网均可以下载备份文件。
        # -  LimitOnlyIntranet：仅腾讯云自动分配的内网地址可下载备份文件。
        # - Customize：指用户自定义的私有网络可下载备份文件。
        # @type LimitType: String
        # @param VpcComparisonSymbol: 该参数仅支持输入 In，表示自定义的**LimitVpc**可以下载备份文件。
        # @type VpcComparisonSymbol: String
        # @param IpComparisonSymbol: 标识自定义的 LimitIp 地址是否可下载备份文件。

        # - In: 自定义的 IP 地址可以下载。
        # - NotIn: 自定义的 IP 不可以下载。
        # @type IpComparisonSymbol: String
        # @param LimitVpc: 自定义的可下载备份文件的 VPC ID。当参数**LimitType**为**Customize **时，显示该参数。
        # @type LimitVpc: Array
        # @param LimitIp: 自定义的可下载备份文件的 VPC IP 地址。当参数**LimitType**为**Customize **时，显示该参数。
        # @type LimitIp: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LimitType, :VpcComparisonSymbol, :IpComparisonSymbol, :LimitVpc, :LimitIp, :RequestId

        def initialize(limittype=nil, vpccomparisonsymbol=nil, ipcomparisonsymbol=nil, limitvpc=nil, limitip=nil, requestid=nil)
          @LimitType = limittype
          @VpcComparisonSymbol = vpccomparisonsymbol
          @IpComparisonSymbol = ipcomparisonsymbol
          @LimitVpc = limitvpc
          @LimitIp = limitip
          @RequestId = requestid
        end

        def deserialize(params)
          @LimitType = params['LimitType']
          @VpcComparisonSymbol = params['VpcComparisonSymbol']
          @IpComparisonSymbol = params['IpComparisonSymbol']
          unless params['LimitVpc'].nil?
            @LimitVpc = []
            params['LimitVpc'].each do |i|
              backuplimitvpcitem_tmp = BackupLimitVpcItem.new
              backuplimitvpcitem_tmp.deserialize(i)
              @LimitVpc << backuplimitvpcitem_tmp
            end
          end
          @LimitIp = params['LimitIp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupEncryptConfig请求参数结构体
      class DescribeBackupEncryptConfigRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID，请登录<a href="https://console.cloud.tencent.com/redis/instance/list">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeBackupEncryptConfig返回参数结构体
      class DescribeBackupEncryptConfigResponse < TencentCloud::Common::AbstractModel
        # @param BackupEncrypt: <p>备份是否加密</p><p>枚举值：</p><ul><li>true： 加密</li><li>false： 不加密</li></ul>
        # @type BackupEncrypt: Boolean
        # @param EncryptKeyType: <p>加密密钥类型。</p><p>枚举值：</p><ul><li>0： 腾讯云托管（默认）</li><li>1： 用户自定义 KMS 密钥</li></ul>
        # @type EncryptKeyType: Integer
        # @param KmsKeyId: <p>KMS的密钥ID。</p><p>参数格式：xxxxxxx-xxxx-xxxx-xxxx-xxxxxxx</p>
        # @type KmsKeyId: String
        # @param KmsRegion: <p>KMS地域信息。</p><p>参数格式：ap-xxxx</p>
        # @type KmsRegion: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackupEncrypt, :EncryptKeyType, :KmsKeyId, :KmsRegion, :RequestId

        def initialize(backupencrypt=nil, encryptkeytype=nil, kmskeyid=nil, kmsregion=nil, requestid=nil)
          @BackupEncrypt = backupencrypt
          @EncryptKeyType = encryptkeytype
          @KmsKeyId = kmskeyid
          @KmsRegion = kmsregion
          @RequestId = requestid
        end

        def deserialize(params)
          @BackupEncrypt = params['BackupEncrypt']
          @EncryptKeyType = params['EncryptKeyType']
          @KmsKeyId = params['KmsKeyId']
          @KmsRegion = params['KmsRegion']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBackupUrl请求参数结构体
      class DescribeBackupUrlRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param BackupId: 备份 ID，可通过 [DescribeInstanceBackups ](https://cloud.tencent.com/document/product/239/20011)接口返回的参数 RedisBackupSet 获取。
        # @type BackupId: String
        # @param LimitType: 下载备份文件的网络限制类型，如果不配置该参数，则使用用户自定义的配置。
        # - NoLimit：不限制，腾讯云内外网均可以下载备份文件。
        # -  LimitOnlyIntranet：仅腾讯云自动分配的内网地址可下载备份文件。
        # - Customize：指用户自定义的私有网络可下载备份文件。
        # @type LimitType: String
        # @param VpcComparisonSymbol: 该参数仅支持输入 In，表示自定义的**LimitVpc**可以下载备份文件。
        # @type VpcComparisonSymbol: String
        # @param IpComparisonSymbol: 标识自定义的 LimitIp 地址是否可下载备份文件。
        # - In: 自定义的 IP 地址可以下载。默认为 In。
        # - NotIn: 自定义的 IP 不可以下载。
        # @type IpComparisonSymbol: String
        # @param LimitVpc: 自定义的可下载备份文件的 VPC ID。当参数**LimitType**为**Customize **时，需配置该参数。
        # @type LimitVpc: Array
        # @param LimitIp: 自定义的可下载备份文件的 VPC IP 地址。当参数**LimitType**为**Customize **时，需配置该参数。
        # @type LimitIp: Array

        attr_accessor :InstanceId, :BackupId, :LimitType, :VpcComparisonSymbol, :IpComparisonSymbol, :LimitVpc, :LimitIp

        def initialize(instanceid=nil, backupid=nil, limittype=nil, vpccomparisonsymbol=nil, ipcomparisonsymbol=nil, limitvpc=nil, limitip=nil)
          @InstanceId = instanceid
          @BackupId = backupid
          @LimitType = limittype
          @VpcComparisonSymbol = vpccomparisonsymbol
          @IpComparisonSymbol = ipcomparisonsymbol
          @LimitVpc = limitvpc
          @LimitIp = limitip
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackupId = params['BackupId']
          @LimitType = params['LimitType']
          @VpcComparisonSymbol = params['VpcComparisonSymbol']
          @IpComparisonSymbol = params['IpComparisonSymbol']
          unless params['LimitVpc'].nil?
            @LimitVpc = []
            params['LimitVpc'].each do |i|
              backuplimitvpcitem_tmp = BackupLimitVpcItem.new
              backuplimitvpcitem_tmp.deserialize(i)
              @LimitVpc << backuplimitvpcitem_tmp
            end
          end
          @LimitIp = params['LimitIp']
        end
      end

      # DescribeBackupUrl返回参数结构体
      class DescribeBackupUrlResponse < TencentCloud::Common::AbstractModel
        # @param DownloadUrl: 外网下载地址（6小时内链接有效），该字段正在逐步废弃中。
        # @type DownloadUrl: Array
        # @param InnerDownloadUrl: 内网下载地址（6小时内链接有效），该字段正在逐步废弃中。
        # @type InnerDownloadUrl: Array
        # @param Filenames: 文件名称，该字段正在逐步废弃中。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Filenames: Array
        # @param BackupInfos: 备份文件信息列表。
        # @type BackupInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DownloadUrl, :InnerDownloadUrl, :Filenames, :BackupInfos, :RequestId
        extend Gem::Deprecate
        deprecate :DownloadUrl, :none, 2026, 12
        deprecate :DownloadUrl=, :none, 2026, 12
        deprecate :InnerDownloadUrl, :none, 2026, 12
        deprecate :InnerDownloadUrl=, :none, 2026, 12
        deprecate :Filenames, :none, 2026, 12
        deprecate :Filenames=, :none, 2026, 12

        def initialize(downloadurl=nil, innerdownloadurl=nil, filenames=nil, backupinfos=nil, requestid=nil)
          @DownloadUrl = downloadurl
          @InnerDownloadUrl = innerdownloadurl
          @Filenames = filenames
          @BackupInfos = backupinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @DownloadUrl = params['DownloadUrl']
          @InnerDownloadUrl = params['InnerDownloadUrl']
          @Filenames = params['Filenames']
          unless params['BackupInfos'].nil?
            @BackupInfos = []
            params['BackupInfos'].each do |i|
              backupdownloadinfo_tmp = BackupDownloadInfo.new
              backupdownloadinfo_tmp.deserialize(i)
              @BackupInfos << backupdownloadinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBandwidthRange请求参数结构体
      class DescribeBandwidthRangeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID，请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeBandwidthRange返回参数结构体
      class DescribeBandwidthRangeResponse < TencentCloud::Common::AbstractModel
        # @param BaseBandwidth: <p>标准带宽。指购买实例时，系统为每个节点分配的带宽。</p>单位： MB/s。
        # @type BaseBandwidth: Integer
        # @param AddBandwidth: <p>指实例的附加带宽。标准带宽不满足需求的情况下，用户可自行增加的带宽。</p><ul><li>开启副本只读时，实例总带宽 = 附加带宽 * 分片数 + 标准带宽 * 分片数 * Max ([只读副本数量, 1])，标准架构的分片数 = 1。</li><li>没有开启副本只读时，实例总带宽 = 附加带宽 * 分片数 + 标准带宽 * 分片数，标准架构的分片数 = 1。</li></ul>单位： MB/s。
        # @type AddBandwidth: Integer
        # @param MinAddBandwidth: <p>附加带宽设置下限。</p>单位： MB/s。
        # @type MinAddBandwidth: Integer
        # @param MaxAddBandwidth: <p>附加带宽设置上限。</p>单位： MB/s。
        # @type MaxAddBandwidth: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BaseBandwidth, :AddBandwidth, :MinAddBandwidth, :MaxAddBandwidth, :RequestId

        def initialize(basebandwidth=nil, addbandwidth=nil, minaddbandwidth=nil, maxaddbandwidth=nil, requestid=nil)
          @BaseBandwidth = basebandwidth
          @AddBandwidth = addbandwidth
          @MinAddBandwidth = minaddbandwidth
          @MaxAddBandwidth = maxaddbandwidth
          @RequestId = requestid
        end

        def deserialize(params)
          @BaseBandwidth = params['BaseBandwidth']
          @AddBandwidth = params['AddBandwidth']
          @MinAddBandwidth = params['MinAddBandwidth']
          @MaxAddBandwidth = params['MaxAddBandwidth']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCommonDBInstances请求参数结构体
      class DescribeCommonDBInstancesRequest < TencentCloud::Common::AbstractModel
        # @param VpcIds: vpc网络ID信息列表
        # @type VpcIds: Array
        # @param SubnetIds: 子网ID信息列表
        # @type SubnetIds: Array
        # @param PayMode: 计费类型过滤列表；0表示包年包月，1表示按量计费
        # @type PayMode: Integer
        # @param InstanceIds: 实例ID过滤信息列表，数组最大长度限制为100
        # @type InstanceIds: Array
        # @param InstanceNames: 实例名称过滤信息列表
        # @type InstanceNames: Array
        # @param Status: 实例状态信息过滤列表
        # @type Status: Array
        # @param OrderBy: 排序字段
        # @type OrderBy: String
        # @param OrderByType: 排序方式
        # @type OrderByType: String
        # @param Vips: 实例vip信息列表
        # @type Vips: Array
        # @param UniqVpcIds: vpc网络ID信息列表
        # @type UniqVpcIds: Array
        # @param UniqSubnetIds: 子网统一ID列表
        # @type UniqSubnetIds: Array
        # @param Limit: 数量限制，默认推荐100
        # @type Limit: Integer
        # @param Offset: 偏移量，默认0
        # @type Offset: Integer

        attr_accessor :VpcIds, :SubnetIds, :PayMode, :InstanceIds, :InstanceNames, :Status, :OrderBy, :OrderByType, :Vips, :UniqVpcIds, :UniqSubnetIds, :Limit, :Offset

        def initialize(vpcids=nil, subnetids=nil, paymode=nil, instanceids=nil, instancenames=nil, status=nil, orderby=nil, orderbytype=nil, vips=nil, uniqvpcids=nil, uniqsubnetids=nil, limit=nil, offset=nil)
          @VpcIds = vpcids
          @SubnetIds = subnetids
          @PayMode = paymode
          @InstanceIds = instanceids
          @InstanceNames = instancenames
          @Status = status
          @OrderBy = orderby
          @OrderByType = orderbytype
          @Vips = vips
          @UniqVpcIds = uniqvpcids
          @UniqSubnetIds = uniqsubnetids
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @VpcIds = params['VpcIds']
          @SubnetIds = params['SubnetIds']
          @PayMode = params['PayMode']
          @InstanceIds = params['InstanceIds']
          @InstanceNames = params['InstanceNames']
          @Status = params['Status']
          @OrderBy = params['OrderBy']
          @OrderByType = params['OrderByType']
          @Vips = params['Vips']
          @UniqVpcIds = params['UniqVpcIds']
          @UniqSubnetIds = params['UniqSubnetIds']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeCommonDBInstances返回参数结构体
      class DescribeCommonDBInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例数
        # @type TotalCount: Integer
        # @param InstanceDetails: 实例信息
        # @type InstanceDetails: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceDetails, :RequestId

        def initialize(totalcount=nil, instancedetails=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceDetails = instancedetails
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceDetails'].nil?
            @InstanceDetails = []
            params['InstanceDetails'].each do |i|
              rediscommoninstancelist_tmp = RedisCommonInstanceList.new
              rediscommoninstancelist_tmp.deserialize(i)
              @InstanceDetails << rediscommoninstancelist_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDBSecurityGroups请求参数结构体
      class DescribeDBSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param Product: 数据库引擎名称，本接口取值：redis。
        # @type Product: String
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :Product, :InstanceId

        def initialize(product=nil, instanceid=nil)
          @Product = product
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Product = params['Product']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeDBSecurityGroups返回参数结构体
      class DescribeDBSecurityGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Groups: 安全组规则。
        # @type Groups: Array
        # @param VIP: 实例内网IPv4地址。
        # @type VIP: String
        # @param VPort: 内网端口。
        # @type VPort: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Groups, :VIP, :VPort, :RequestId

        def initialize(groups=nil, vip=nil, vport=nil, requestid=nil)
          @Groups = groups
          @VIP = vip
          @VPort = vport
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
          @VIP = params['VIP']
          @VPort = params['VPort']
          @RequestId = params['RequestId']
        end
      end

      # DescribeExportTasks请求参数结构体
      class DescribeExportTasksRequest < TencentCloud::Common::AbstractModel
        # @param LogType: <p>日志类型。</p><p>枚举值：</p><ul><li>auditLog： 审计日志。</li></ul>
        # @type LogType: String
        # @param Limit: <p>每页输出的任务列表大小。</p><ul><li>默认值：20。</li><li>取值范围：[1,100]。</li></ul>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移量。</p><ul><li>默认值：0。</li><li>取值：Limit 整数倍。计算公式：offset=limit*(页码-1)。</li></ul>
        # @type Offset: Integer
        # @param InstanceId: <p>指定查询的实例 ID。请登录<a href="https://console.cloud.tencent.com/redis">Redis 控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String

        attr_accessor :LogType, :Limit, :Offset, :InstanceId

        def initialize(logtype=nil, limit=nil, offset=nil, instanceid=nil)
          @LogType = logtype
          @Limit = limit
          @Offset = offset
          @InstanceId = instanceid
        end

        def deserialize(params)
          @LogType = params['LogType']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeExportTasks返回参数结构体
      class DescribeExportTasksResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>查询日志记录的总数目。</p>
        # @type TotalCount: Integer
        # @param Items: <p>日志文件属性信息，包含：文件名、文件大小、下载地址等。</p>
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
              exportfile_tmp = ExportFile.new
              exportfile_tmp.deserialize(i)
              @Items << exportfile_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGlobalReplicationArea请求参数结构体
      class DescribeGlobalReplicationAreaRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeGlobalReplicationArea返回参数结构体
      class DescribeGlobalReplicationAreaResponse < TencentCloud::Common::AbstractModel
        # @param AvailableRegions: 可用地域信息
        # @type AvailableRegions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AvailableRegions, :RequestId

        def initialize(availableregions=nil, requestid=nil)
          @AvailableRegions = availableregions
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AvailableRegions'].nil?
            @AvailableRegions = []
            params['AvailableRegions'].each do |i|
              availableregion_tmp = AvailableRegion.new
              availableregion_tmp.deserialize(i)
              @AvailableRegions << availableregion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceAccount请求参数结构体
      class DescribeInstanceAccountRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param Limit: <p>分页大小。默认值为20，最小值为1，最大值为100。</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移量。</p><ul><li>参数取值：Limit 的整数倍，offset=limit*(页码-1)。</li><li>默认值：0。</li></ul>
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

      # DescribeInstanceAccount返回参数结构体
      class DescribeInstanceAccountResponse < TencentCloud::Common::AbstractModel
        # @param Accounts: <p>账号详细信息。</p>
        # @type Accounts: Array
        # @param TotalCount: <p>账号个数。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Accounts, :TotalCount, :RequestId

        def initialize(accounts=nil, totalcount=nil, requestid=nil)
          @Accounts = accounts
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Accounts'].nil?
            @Accounts = []
            params['Accounts'].each do |i|
              account_tmp = Account.new
              account_tmp.deserialize(i)
              @Accounts << account_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceBackups请求参数结构体
      class DescribeInstanceBackupsRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页输出的备份列表大小。默认大小为20，最大值为 100。</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移量，取Limit整数倍。计算公式：offset=limit*(页码-1)。</p>
        # @type Offset: Integer
        # @param InstanceId: <p>待操作的实例ID，可通过 DescribeInstance 接口返回值中的 InstanceId 获取。</p>
        # @type InstanceId: String
        # @param BeginTime: <p>开始时间，格式如：2017-02-08 16:46:34。查询实例在 [beginTime, endTime] 时间段内开始备份的备份列表，查询时间最大跨度30天。</p>
        # @type BeginTime: String
        # @param EndTime: <p>结束时间，格式如：2017-02-08 19:09:26。查询实例在 [beginTime, endTime] 时间段内开始备份的备份列表，查询时间最大跨度30天。</p>
        # @type EndTime: String
        # @param Status: <p>备份的状态：</p><p>枚举值：</p><ul><li>1： 备份在流程中。</li><li>2： 备份正常。</li></ul><p>默认值：2</p>
        # @type Status: Array
        # @param InstanceName: <p>实例名称，支持根据实例名称模糊搜索。</p>
        # @type InstanceName: String

        attr_accessor :Limit, :Offset, :InstanceId, :BeginTime, :EndTime, :Status, :InstanceName

        def initialize(limit=nil, offset=nil, instanceid=nil, begintime=nil, endtime=nil, status=nil, instancename=nil)
          @Limit = limit
          @Offset = offset
          @InstanceId = instanceid
          @BeginTime = begintime
          @EndTime = endtime
          @Status = status
          @InstanceName = instancename
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @InstanceId = params['InstanceId']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @Status = params['Status']
          @InstanceName = params['InstanceName']
        end
      end

      # DescribeInstanceBackups返回参数结构体
      class DescribeInstanceBackupsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>备份总数。</p>
        # @type TotalCount: Integer
        # @param BackupSet: <p>实例的备份数组。</p>
        # @type BackupSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :BackupSet, :RequestId

        def initialize(totalcount=nil, backupset=nil, requestid=nil)
          @TotalCount = totalcount
          @BackupSet = backupset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['BackupSet'].nil?
            @BackupSet = []
            params['BackupSet'].each do |i|
              redisbackupset_tmp = RedisBackupSet.new
              redisbackupset_tmp.deserialize(i)
              @BackupSet << redisbackupset_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceDTSInfo请求参数结构体
      class DescribeInstanceDTSInfoRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceDTSInfo返回参数结构体
      class DescribeInstanceDTSInfoResponse < TencentCloud::Common::AbstractModel
        # @param JobId: DTS任务ID
        # @type JobId: String
        # @param JobName: DTS任务名称
        # @type JobName: String
        # @param Status: 任务状态,取值为：1-创建中(Creating),3-校验中(Checking)4-校验通过(CheckPass),5-校验不通过（CheckNotPass）,7-任务运行(Running),8-准备完成（ReadyComplete）,9-任务成功（Success）,10-任务失败（Failed）,11-撤销中（Stopping）,12-完成中（Completing）
        # @type Status: Integer
        # @param StatusDesc: 状态描述
        # @type StatusDesc: String
        # @param Offset: 同步时延，单位：字节
        # @type Offset: Integer
        # @param CutDownTime: 断开时间
        # @type CutDownTime: String
        # @param SrcInfo: 源实例信息
        # @type SrcInfo: :class:`Tencentcloud::Redis.v20180412.models.DescribeInstanceDTSInstanceInfo`
        # @param DstInfo: 目标实例信息
        # @type DstInfo: :class:`Tencentcloud::Redis.v20180412.models.DescribeInstanceDTSInstanceInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobId, :JobName, :Status, :StatusDesc, :Offset, :CutDownTime, :SrcInfo, :DstInfo, :RequestId

        def initialize(jobid=nil, jobname=nil, status=nil, statusdesc=nil, offset=nil, cutdowntime=nil, srcinfo=nil, dstinfo=nil, requestid=nil)
          @JobId = jobid
          @JobName = jobname
          @Status = status
          @StatusDesc = statusdesc
          @Offset = offset
          @CutDownTime = cutdowntime
          @SrcInfo = srcinfo
          @DstInfo = dstinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @JobName = params['JobName']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @Offset = params['Offset']
          @CutDownTime = params['CutDownTime']
          unless params['SrcInfo'].nil?
            @SrcInfo = DescribeInstanceDTSInstanceInfo.new
            @SrcInfo.deserialize(params['SrcInfo'])
          end
          unless params['DstInfo'].nil?
            @DstInfo = DescribeInstanceDTSInstanceInfo.new
            @DstInfo.deserialize(params['DstInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 详细DTS实例信息
      class DescribeInstanceDTSInstanceInfo < TencentCloud::Common::AbstractModel
        # @param RegionId: 地域 ID。
        # @type RegionId: Integer
        # @param InstanceId: 实例 ID。
        # @type InstanceId: String
        # @param SetId: 仓库ID。
        # @type SetId: Integer
        # @param ZoneId: 可用区ID。
        # @type ZoneId: Integer
        # @param Type: 实例类型。
        # @type Type: Integer
        # @param InstanceName: 实例名称。
        # @type InstanceName: String
        # @param Vip: 实例访问地址。
        # @type Vip: String
        # @param Status: 状态。
        # @type Status: Integer

        attr_accessor :RegionId, :InstanceId, :SetId, :ZoneId, :Type, :InstanceName, :Vip, :Status

        def initialize(regionid=nil, instanceid=nil, setid=nil, zoneid=nil, type=nil, instancename=nil, vip=nil, status=nil)
          @RegionId = regionid
          @InstanceId = instanceid
          @SetId = setid
          @ZoneId = zoneid
          @Type = type
          @InstanceName = instancename
          @Vip = vip
          @Status = status
        end

        def deserialize(params)
          @RegionId = params['RegionId']
          @InstanceId = params['InstanceId']
          @SetId = params['SetId']
          @ZoneId = params['ZoneId']
          @Type = params['Type']
          @InstanceName = params['InstanceName']
          @Vip = params['Vip']
          @Status = params['Status']
        end
      end

      # DescribeInstanceDealDetail请求参数结构体
      class DescribeInstanceDealDetailRequest < TencentCloud::Common::AbstractModel
        # @param DealIds: 订单号，即 [CreateInstances](https://cloud.tencent.com/document/api/239/20026) 的输出参数DealId。数组最大长度限制为10
        # @type DealIds: Array
        # @param DealName: 订单号，即 [CreateInstances](https://cloud.tencent.com/document/api/239/20026) 的输出参数DealName。数组最大长度限制为10
        # @type DealName: String

        attr_accessor :DealIds, :DealName
        extend Gem::Deprecate
        deprecate :DealIds, :none, 2026, 12
        deprecate :DealIds=, :none, 2026, 12

        def initialize(dealids=nil, dealname=nil)
          @DealIds = dealids
          @DealName = dealname
        end

        def deserialize(params)
          @DealIds = params['DealIds']
          @DealName = params['DealName']
        end
      end

      # DescribeInstanceDealDetail返回参数结构体
      class DescribeInstanceDealDetailResponse < TencentCloud::Common::AbstractModel
        # @param DealDetails: 订单详细信息。
        # @type DealDetails: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealDetails, :RequestId

        def initialize(dealdetails=nil, requestid=nil)
          @DealDetails = dealdetails
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DealDetails'].nil?
            @DealDetails = []
            params['DealDetails'].each do |i|
              tradedealdetail_tmp = TradeDealDetail.new
              tradedealdetail_tmp.deserialize(i)
              @DealDetails << tradedealdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceEvents请求参数结构体
      class DescribeInstanceEventsRequest < TencentCloud::Common::AbstractModel
        # @param ExecutionStartDate: 配置查询事件执行计划的起始日期，查询日期最大跨度30天。
        # @type ExecutionStartDate: String
        # @param ExecutionEndDate: 配置查询事件执行计划的结束日期，查询日期最大跨度30天。
        # @type ExecutionEndDate: String
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param PageSize: 输出每页显示事件的数量。
        # - 默认值：10。
        # - 取值范围：[1,100]。
        # @type PageSize: Integer
        # @param PageNo: 配置查询事件的输出页码，即支持根据PageNo（页码）与 PageSize （每页输出数量）查询某一页的事件。
        # - 默认值：1。
        # - 取值范围：大于0 的正整数。
        # @type PageNo: Integer
        # @param Status: 事件当前状态。
        # - Waiting：未到达执行日期或不在维护时间窗内的事件。
        # - Running：在维护时间窗内，正在执行维护的事件。
        # - Finished：已全部完成维护的事件。
        # - Canceled：已取消执行的事件。
        # @type Status: Array
        # @param EventTypes: 事件类型，当前仅支持配置实例迁移、资源腾挪、机房裁撤相关的运维操作。该参数仅支持配置为 **InstanceMigration**。
        # @type EventTypes: Array
        # @param Grades: 配置查询事件等级。事件等级根据其影响严重程度和紧急程度进行分级，由重至轻依次为关键、重要、中等、一般。
        # - Critical：关键
        # - High：重要
        # - Middle：中等
        # - Low：一般
        # @type Grades: Array

        attr_accessor :ExecutionStartDate, :ExecutionEndDate, :InstanceId, :PageSize, :PageNo, :Status, :EventTypes, :Grades

        def initialize(executionstartdate=nil, executionenddate=nil, instanceid=nil, pagesize=nil, pageno=nil, status=nil, eventtypes=nil, grades=nil)
          @ExecutionStartDate = executionstartdate
          @ExecutionEndDate = executionenddate
          @InstanceId = instanceid
          @PageSize = pagesize
          @PageNo = pageno
          @Status = status
          @EventTypes = eventtypes
          @Grades = grades
        end

        def deserialize(params)
          @ExecutionStartDate = params['ExecutionStartDate']
          @ExecutionEndDate = params['ExecutionEndDate']
          @InstanceId = params['InstanceId']
          @PageSize = params['PageSize']
          @PageNo = params['PageNo']
          @Status = params['Status']
          @EventTypes = params['EventTypes']
          @Grades = params['Grades']
        end
      end

      # DescribeInstanceEvents返回参数结构体
      class DescribeInstanceEventsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param RedisInstanceEvents: 实例事件信息
        # @type RedisInstanceEvents: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RedisInstanceEvents, :RequestId

        def initialize(totalcount=nil, redisinstanceevents=nil, requestid=nil)
          @TotalCount = totalcount
          @RedisInstanceEvents = redisinstanceevents
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['RedisInstanceEvents'].nil?
            @RedisInstanceEvents = []
            params['RedisInstanceEvents'].each do |i|
              redisinstanceevent_tmp = RedisInstanceEvent.new
              redisinstanceevent_tmp.deserialize(i)
              @RedisInstanceEvents << redisinstanceevent_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceLogDelivery请求参数结构体
      class DescribeInstanceLogDeliveryRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID。请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceLogDelivery返回参数结构体
      class DescribeInstanceLogDeliveryResponse < TencentCloud::Common::AbstractModel
        # @param SlowLog: 实例慢日志投递信息。
        # @type SlowLog: :class:`Tencentcloud::Redis.v20180412.models.LogDeliveryInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SlowLog, :RequestId

        def initialize(slowlog=nil, requestid=nil)
          @SlowLog = slowlog
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SlowLog'].nil?
            @SlowLog = LogDeliveryInfo.new
            @SlowLog.deserialize(params['SlowLog'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceMonitorBigKey请求参数结构体
      class DescribeInstanceMonitorBigKeyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例Id
        # @type InstanceId: String
        # @param ReqType: 请求类型：1——string类型，2——所有类型
        # @type ReqType: Integer
        # @param Date: 时间；例如："20190219"
        # @type Date: String

        attr_accessor :InstanceId, :ReqType, :Date

        def initialize(instanceid=nil, reqtype=nil, date=nil)
          @InstanceId = instanceid
          @ReqType = reqtype
          @Date = date
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ReqType = params['ReqType']
          @Date = params['Date']
        end
      end

      # DescribeInstanceMonitorBigKey返回参数结构体
      class DescribeInstanceMonitorBigKeyResponse < TencentCloud::Common::AbstractModel
        # @param Data: 大Key详细信息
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
              bigkeyinfo_tmp = BigKeyInfo.new
              bigkeyinfo_tmp.deserialize(i)
              @Data << bigkeyinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceMonitorBigKeySizeDist请求参数结构体
      class DescribeInstanceMonitorBigKeySizeDistRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例Id
        # @type InstanceId: String
        # @param Date: 时间；例如："20190219"
        # @type Date: String

        attr_accessor :InstanceId, :Date

        def initialize(instanceid=nil, date=nil)
          @InstanceId = instanceid
          @Date = date
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Date = params['Date']
        end
      end

      # DescribeInstanceMonitorBigKeySizeDist返回参数结构体
      class DescribeInstanceMonitorBigKeySizeDistResponse < TencentCloud::Common::AbstractModel
        # @param Data: 大Key大小分布详情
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
              delaydistribution_tmp = DelayDistribution.new
              delaydistribution_tmp.deserialize(i)
              @Data << delaydistribution_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceMonitorBigKeyTypeDist请求参数结构体
      class DescribeInstanceMonitorBigKeyTypeDistRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例Id
        # @type InstanceId: String
        # @param Date: 时间；例如："20190219"
        # @type Date: String

        attr_accessor :InstanceId, :Date

        def initialize(instanceid=nil, date=nil)
          @InstanceId = instanceid
          @Date = date
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Date = params['Date']
        end
      end

      # DescribeInstanceMonitorBigKeyTypeDist返回参数结构体
      class DescribeInstanceMonitorBigKeyTypeDistResponse < TencentCloud::Common::AbstractModel
        # @param Data: 大Key类型分布详细信息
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
              bigkeytypeinfo_tmp = BigKeyTypeInfo.new
              bigkeytypeinfo_tmp.deserialize(i)
              @Data << bigkeytypeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceMonitorHotKey请求参数结构体
      class DescribeInstanceMonitorHotKeyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param SpanType: 查询时间范围。
        # - 1：实时。
        # - 2：近30分钟。
        # - 3：近6小时。
        # - 4：近24小时。
        # @type SpanType: Integer

        attr_accessor :InstanceId, :SpanType

        def initialize(instanceid=nil, spantype=nil)
          @InstanceId = instanceid
          @SpanType = spantype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SpanType = params['SpanType']
        end
      end

      # DescribeInstanceMonitorHotKey返回参数结构体
      class DescribeInstanceMonitorHotKeyResponse < TencentCloud::Common::AbstractModel
        # @param Data: 热 Key 详细信息。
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
              hotkeyinfo_tmp = HotKeyInfo.new
              hotkeyinfo_tmp.deserialize(i)
              @Data << hotkeyinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceMonitorSIP请求参数结构体
      class DescribeInstanceMonitorSIPRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceMonitorSIP返回参数结构体
      class DescribeInstanceMonitorSIPResponse < TencentCloud::Common::AbstractModel
        # @param Data: 访问来源信息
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
              sourceinfo_tmp = SourceInfo.new
              sourceinfo_tmp.deserialize(i)
              @Data << sourceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceMonitorTookDist请求参数结构体
      class DescribeInstanceMonitorTookDistRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Date: 查询时间日期。
        # @type Date: String
        # @param SpanType: 时间范围。
        # - 1：实时。
        # - 2：近30分钟。
        # - 3：近6小时。
        # - 4：近24小时。
        # @type SpanType: Integer

        attr_accessor :InstanceId, :Date, :SpanType

        def initialize(instanceid=nil, date=nil, spantype=nil)
          @InstanceId = instanceid
          @Date = date
          @SpanType = spantype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Date = params['Date']
          @SpanType = params['SpanType']
        end
      end

      # DescribeInstanceMonitorTookDist返回参数结构体
      class DescribeInstanceMonitorTookDistResponse < TencentCloud::Common::AbstractModel
        # @param Data: 时延分布信息。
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
              delaydistribution_tmp = DelayDistribution.new
              delaydistribution_tmp.deserialize(i)
              @Data << delaydistribution_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceMonitorTopNCmd请求参数结构体
      class DescribeInstanceMonitorTopNCmdRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param SpanType: 时间范围。
        # - 1：实时。
        # - 2：近30分钟。
        # - 3：近6小时。
        # - 4：近24小时。
        # @type SpanType: Integer

        attr_accessor :InstanceId, :SpanType

        def initialize(instanceid=nil, spantype=nil)
          @InstanceId = instanceid
          @SpanType = spantype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SpanType = params['SpanType']
        end
      end

      # DescribeInstanceMonitorTopNCmd返回参数结构体
      class DescribeInstanceMonitorTopNCmdResponse < TencentCloud::Common::AbstractModel
        # @param Data: 访问命令信息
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
              sourcecommand_tmp = SourceCommand.new
              sourcecommand_tmp.deserialize(i)
              @Data << sourcecommand_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceMonitorTopNCmdTook请求参数结构体
      class DescribeInstanceMonitorTopNCmdTookRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param SpanType: 查询时间范围。
        # - 1：实时。
        # - 2：近30分钟。
        # - 3：近6小时。
        # - 4：近24小时。
        # @type SpanType: Integer

        attr_accessor :InstanceId, :SpanType

        def initialize(instanceid=nil, spantype=nil)
          @InstanceId = instanceid
          @SpanType = spantype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SpanType = params['SpanType']
        end
      end

      # DescribeInstanceMonitorTopNCmdTook返回参数结构体
      class DescribeInstanceMonitorTopNCmdTookResponse < TencentCloud::Common::AbstractModel
        # @param Data: 耗时详细信息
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
              commandtake_tmp = CommandTake.new
              commandtake_tmp.deserialize(i)
              @Data << commandtake_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceNodeInfo请求参数结构体
      class DescribeInstanceNodeInfoRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Limit: 列表大小。每页输出的节点信息大小。默认为 20，最多输出1000条。该字段已不再使用，请忽略。
        # @type Limit: Integer
        # @param Offset: 分页偏移量，取Limit整数倍。计算公式：offset=limit*(页码-1)。该字段已不再使用，请忽略。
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

      # DescribeInstanceNodeInfo返回参数结构体
      class DescribeInstanceNodeInfoResponse < TencentCloud::Common::AbstractModel
        # @param ProxyCount: Proxy节点数量。
        # @type ProxyCount: Integer
        # @param Proxy: Proxy节点信息。
        # @type Proxy: Array
        # @param RedisCount: Redis节点数量。
        # @type RedisCount: Integer
        # @param Redis: Redis节点信息。
        # @type Redis: Array
        # @param TendisCount: 该参数不再使用，请忽略。
        # @type TendisCount: Integer
        # @param Tendis: 该参数不再使用，请忽略。
        # @type Tendis: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProxyCount, :Proxy, :RedisCount, :Redis, :TendisCount, :Tendis, :RequestId

        def initialize(proxycount=nil, proxy=nil, rediscount=nil, redis=nil, tendiscount=nil, tendis=nil, requestid=nil)
          @ProxyCount = proxycount
          @Proxy = proxy
          @RedisCount = rediscount
          @Redis = redis
          @TendisCount = tendiscount
          @Tendis = tendis
          @RequestId = requestid
        end

        def deserialize(params)
          @ProxyCount = params['ProxyCount']
          unless params['Proxy'].nil?
            @Proxy = []
            params['Proxy'].each do |i|
              proxynodes_tmp = ProxyNodes.new
              proxynodes_tmp.deserialize(i)
              @Proxy << proxynodes_tmp
            end
          end
          @RedisCount = params['RedisCount']
          unless params['Redis'].nil?
            @Redis = []
            params['Redis'].each do |i|
              redisnodes_tmp = RedisNodes.new
              redisnodes_tmp.deserialize(i)
              @Redis << redisnodes_tmp
            end
          end
          @TendisCount = params['TendisCount']
          unless params['Tendis'].nil?
            @Tendis = []
            params['Tendis'].each do |i|
              tendisnodes_tmp = TendisNodes.new
              tendisnodes_tmp.deserialize(i)
              @Tendis << tendisnodes_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceParamRecords请求参数结构体
      class DescribeInstanceParamRecordsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID 。请登录 [Redis 控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Limit: 分页大小。默认为100，最大值为 200。
        # @type Limit: Integer
        # @param Offset: 偏移量，取Limit整数倍，默认值为0。计算公式：offset=limit*(页码-1)。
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

      # DescribeInstanceParamRecords返回参数结构体
      class DescribeInstanceParamRecordsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总的修改历史记录数。
        # @type TotalCount: Integer
        # @param InstanceParamHistory: 修改历史记录信息。
        # @type InstanceParamHistory: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceParamHistory, :RequestId

        def initialize(totalcount=nil, instanceparamhistory=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceParamHistory = instanceparamhistory
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceParamHistory'].nil?
            @InstanceParamHistory = []
            params['InstanceParamHistory'].each do |i|
              instanceparamhistory_tmp = InstanceParamHistory.new
              instanceparamhistory_tmp.deserialize(i)
              @InstanceParamHistory << instanceparamhistory_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceParams请求参数结构体
      class DescribeInstanceParamsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceParams返回参数结构体
      class DescribeInstanceParamsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 参数列表总数量。
        # @type TotalCount: Integer
        # @param InstanceEnumParam: 实例枚举类型参数。
        # @type InstanceEnumParam: Array
        # @param InstanceIntegerParam: 实例整型参数。
        # @type InstanceIntegerParam: Array
        # @param InstanceTextParam: 实例字符型参数。
        # @type InstanceTextParam: Array
        # @param InstanceMultiParam: 实例多选项型参数。
        # @type InstanceMultiParam: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceEnumParam, :InstanceIntegerParam, :InstanceTextParam, :InstanceMultiParam, :RequestId

        def initialize(totalcount=nil, instanceenumparam=nil, instanceintegerparam=nil, instancetextparam=nil, instancemultiparam=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceEnumParam = instanceenumparam
          @InstanceIntegerParam = instanceintegerparam
          @InstanceTextParam = instancetextparam
          @InstanceMultiParam = instancemultiparam
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceEnumParam'].nil?
            @InstanceEnumParam = []
            params['InstanceEnumParam'].each do |i|
              instanceenumparam_tmp = InstanceEnumParam.new
              instanceenumparam_tmp.deserialize(i)
              @InstanceEnumParam << instanceenumparam_tmp
            end
          end
          unless params['InstanceIntegerParam'].nil?
            @InstanceIntegerParam = []
            params['InstanceIntegerParam'].each do |i|
              instanceintegerparam_tmp = InstanceIntegerParam.new
              instanceintegerparam_tmp.deserialize(i)
              @InstanceIntegerParam << instanceintegerparam_tmp
            end
          end
          unless params['InstanceTextParam'].nil?
            @InstanceTextParam = []
            params['InstanceTextParam'].each do |i|
              instancetextparam_tmp = InstanceTextParam.new
              instancetextparam_tmp.deserialize(i)
              @InstanceTextParam << instancetextparam_tmp
            end
          end
          unless params['InstanceMultiParam'].nil?
            @InstanceMultiParam = []
            params['InstanceMultiParam'].each do |i|
              instancemultiparam_tmp = InstanceMultiParam.new
              instancemultiparam_tmp.deserialize(i)
              @InstanceMultiParam << instancemultiparam_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstancePasswordPolicy请求参数结构体
      class DescribeInstancePasswordPolicyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。请登录 <a href="https://console.cloud.tencent.com/redis">Redis 控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstancePasswordPolicy返回参数结构体
      class DescribeInstancePasswordPolicyResponse < TencentCloud::Common::AbstractModel
        # @param PasswordPolicy: <p>实例密码复杂度策略。</p>
        # @type PasswordPolicy: :class:`Tencentcloud::Redis.v20180412.models.PasswordPolicy`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PasswordPolicy, :RequestId

        def initialize(passwordpolicy=nil, requestid=nil)
          @PasswordPolicy = passwordpolicy
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PasswordPolicy'].nil?
            @PasswordPolicy = PasswordPolicy.new
            @PasswordPolicy.deserialize(params['PasswordPolicy'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceSecurityGroup请求参数结构体
      class DescribeInstanceSecurityGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: 实例 ID 列表，数组长度限制[0,100]。请登录 [Redis 控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceIds: Array

        attr_accessor :InstanceIds

        def initialize(instanceids=nil)
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
        end
      end

      # DescribeInstanceSecurityGroup返回参数结构体
      class DescribeInstanceSecurityGroupResponse < TencentCloud::Common::AbstractModel
        # @param InstanceSecurityGroupsDetail: 实例安全组信息。
        # @type InstanceSecurityGroupsDetail: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceSecurityGroupsDetail, :RequestId

        def initialize(instancesecuritygroupsdetail=nil, requestid=nil)
          @InstanceSecurityGroupsDetail = instancesecuritygroupsdetail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstanceSecurityGroupsDetail'].nil?
            @InstanceSecurityGroupsDetail = []
            params['InstanceSecurityGroupsDetail'].each do |i|
              instancesecuritygroupdetail_tmp = InstanceSecurityGroupDetail.new
              instancesecuritygroupdetail_tmp.deserialize(i)
              @InstanceSecurityGroupsDetail << instancesecuritygroupdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceShards请求参数结构体
      class DescribeInstanceShardsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param FilterSlave: 指定是否过滤掉从节信息。
        # - true；过滤从节点。
        # - false：不过滤。默认为 false。
        # @type FilterSlave: Boolean

        attr_accessor :InstanceId, :FilterSlave

        def initialize(instanceid=nil, filterslave=nil)
          @InstanceId = instanceid
          @FilterSlave = filterslave
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FilterSlave = params['FilterSlave']
        end
      end

      # DescribeInstanceShards返回参数结构体
      class DescribeInstanceShardsResponse < TencentCloud::Common::AbstractModel
        # @param InstanceShards: 实例分片列表信息，包括：节点信息、节点ID、Key数量、使用容量、容量倾斜率等信息。
        # @type InstanceShards: Array
        # @param TotalCount: 实例分片节点数量。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceShards, :TotalCount, :RequestId

        def initialize(instanceshards=nil, totalcount=nil, requestid=nil)
          @InstanceShards = instanceshards
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InstanceShards'].nil?
            @InstanceShards = []
            params['InstanceShards'].each do |i|
              instanceclustershard_tmp = InstanceClusterShard.new
              instanceclustershard_tmp.deserialize(i)
              @InstanceShards << instanceclustershard_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceSpecBandwidth请求参数结构体
      class DescribeInstanceSpecBandwidthRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。请登录 <a href="https://console.cloud.tencent.com/redis">Redis控制台</a> 在实例列表复制实例 ID。同时，InstanceId 与规格参数不能同时为空，至少提供一种。</p><ul><li>若仅指定 InstanceId：查询该实例当前规格的带宽。</li><li>若指定 InstanceId + 至少一个规格参数（ShardSize、ShardNum 或 ReplicateNum）：计算变更规格后的带宽。</li><li>若指定部分或所有规格参数（ShardSize、ShardNum、ReplicateNum 与 Type），而不指定 InstanceId：根据规格组合查询理论带宽。</li></ul>
        # @type InstanceId: String
        # @param ShardSize: <p>分片大小。单位：MB。</p>
        # @type ShardSize: Integer
        # @param ShardNum: <p>分片数量。</p>
        # @type ShardNum: Integer
        # @param ReplicateNum: <p>复制组数量。</p>
        # @type ReplicateNum: Integer
        # @param ReadOnlyWeight: <p>只读权重。- 100：开启从只读。- 0：关闭从只读。</p>
        # @type ReadOnlyWeight: Integer
        # @param Type: <p>实例类型，同 <a href="https://cloud.tencent.com/document/api/239/20026">CreateInstances</a> 的Type。</p>
        # @type Type: Integer

        attr_accessor :InstanceId, :ShardSize, :ShardNum, :ReplicateNum, :ReadOnlyWeight, :Type

        def initialize(instanceid=nil, shardsize=nil, shardnum=nil, replicatenum=nil, readonlyweight=nil, type=nil)
          @InstanceId = instanceid
          @ShardSize = shardsize
          @ShardNum = shardnum
          @ReplicateNum = replicatenum
          @ReadOnlyWeight = readonlyweight
          @Type = type
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ShardSize = params['ShardSize']
          @ShardNum = params['ShardNum']
          @ReplicateNum = params['ReplicateNum']
          @ReadOnlyWeight = params['ReadOnlyWeight']
          @Type = params['Type']
        end
      end

      # DescribeInstanceSpecBandwidth返回参数结构体
      class DescribeInstanceSpecBandwidthResponse < TencentCloud::Common::AbstractModel
        # @param Bandwidth: <p>基础带宽。</p>
        # @type Bandwidth: Integer
        # @param ClientLimit: <p>链接限制。</p>
        # @type ClientLimit: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Bandwidth, :ClientLimit, :RequestId

        def initialize(bandwidth=nil, clientlimit=nil, requestid=nil)
          @Bandwidth = bandwidth
          @ClientLimit = clientlimit
          @RequestId = requestid
        end

        def deserialize(params)
          @Bandwidth = params['Bandwidth']
          @ClientLimit = params['ClientLimit']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceSupportFeature请求参数结构体
      class DescribeInstanceSupportFeatureRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。请登录[Redis控制台](https://console.cloud.tencent.com/redis#/)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param FeatureName: 支持查询的功能特性如下所示。
        # - read-local-node-only：就近接入。
        # - multi-account：多账号管理。
        # - auto-failback：故障恢复场景，主节点是否开启自动回切。
        # @type FeatureName: String

        attr_accessor :InstanceId, :FeatureName

        def initialize(instanceid=nil, featurename=nil)
          @InstanceId = instanceid
          @FeatureName = featurename
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FeatureName = params['FeatureName']
        end
      end

      # DescribeInstanceSupportFeature返回参数结构体
      class DescribeInstanceSupportFeatureResponse < TencentCloud::Common::AbstractModel
        # @param Support: 是否支持
        # @type Support: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Support, :RequestId

        def initialize(support=nil, requestid=nil)
          @Support = support
          @RequestId = requestid
        end

        def deserialize(params)
          @Support = params['Support']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceZoneInfo请求参数结构体
      class DescribeInstanceZoneInfoRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceZoneInfo返回参数结构体
      class DescribeInstanceZoneInfoResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 实例节点组的个数。
        # @type TotalCount: Integer
        # @param ReplicaGroups: 实例节点组列表。
        # @type ReplicaGroups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ReplicaGroups, :RequestId

        def initialize(totalcount=nil, replicagroups=nil, requestid=nil)
          @TotalCount = totalcount
          @ReplicaGroups = replicagroups
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ReplicaGroups'].nil?
            @ReplicaGroups = []
            params['ReplicaGroups'].each do |i|
              replicagroup_tmp = ReplicaGroup.new
              replicagroup_tmp.deserialize(i)
              @ReplicaGroups << replicagroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstances请求参数结构体
      class DescribeInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页输出实例的数量，参数默认值20，最大值为1000。</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移量，取Limit整数倍。计算公式：offset=limit*(页码-1)。</p>
        # @type Offset: Integer
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param OrderBy: <p>实例列表排序依据，枚举值如下所示：</p><ul><li>projectId：依据项目ID排序。</li><li>createtime：依据实例创建时间排序。</li><li>instancename：依据实例名称排序。</li><li>type：依据实例类型排序。</li><li>curDeadline：依据实例到期时间排序。</li></ul>
        # @type OrderBy: String
        # @param OrderType: <p>实例排序方式，默认为倒序排序。</p><ul><li>1：倒序。</li><li>0：顺序。</li></ul>
        # @type OrderType: Integer
        # @param VpcIds: <p>私有网络 ID 数组。如果不配置该参数或设置数组为空则默认选择基础网络。例如47525。该参数暂时保留，可忽略。请根据 UniqVpcIds 参数格式设置私有网络ID数组。</p>
        # @type VpcIds: Array
        # @param SubnetIds: <p>私有网络所属子网 ID 数组，例如：56854。该参数暂时保留，可忽略。请根据 UniqSubnetIds 参数格式设置私有网络子网 ID 数组。</p>
        # @type SubnetIds: Array
        # @param SearchKey: <p>设置模糊查询关键字段，仅实例名称支持模糊查询。</p>
        # @type SearchKey: String
        # @param ProjectIds: <p>项目 ID 组成的数组。</p>
        # @type ProjectIds: Array
        # @param InstanceName: <p>实例名称。</p>
        # @type InstanceName: String
        # @param UniqVpcIds: <p>私有网络 ID 数组。如果不配置该参数或者设置数组为空则默认选择基础网络，如：vpc-sad23jfdfk。</p>
        # @type UniqVpcIds: Array
        # @param UniqSubnetIds: <p>私有网络所属子网 ID 数组，如：subnet-fdj24n34j2。</p>
        # @type UniqSubnetIds: Array
        # @param RegionIds: <p>地域 ID 数组，该参数已经弃用，可通过公共参数Region查询对应地域。</p>
        # @type RegionIds: Array
        # @param Status: <p>实例状态。</p><ul><li>0：待初始化。</li><li>1：流程中。</li><li>2：运行中。</li><li>-2：已隔离。</li><li>-3：待删除。</li></ul>
        # @type Status: Array
        # @param TypeVersion: <p>实例架构版本。</p><ul><li>1：单机版。</li><li>2：主从版。</li><li>3：集群版。</li></ul>
        # @type TypeVersion: Integer
        # @param EngineName: <p>存储引擎信息。可设置为Redis-2.8、Redis-4.0、Redis-5.0、Redis-6.0 或者 CKV。</p>
        # @type EngineName: String
        # @param AutoRenew: <p>续费模式。</p><ul><li>0：手动续费。</li><li>1：自动续费。</li><li>2：到期不再续费。</li></ul>
        # @type AutoRenew: Array
        # @param BillingMode: <p>计费模式。</p><ul><li>postpaid：按量计费。</li><li>prepaid：包年包月。</li></ul>
        # @type BillingMode: String
        # @param Type: <p>实例类型。</p><ul><li>2：Redis 2.8 内存版（标准架构）。</li><li>3：CKV 3.2 内存版（标准架构）。</li><li>4：CKV 3.2 内存版（集群架构）。</li><li>5：Redis 2.8 内存版（单机）。</li><li>6：Redis 4.0 内存版（标准架构）。</li><li>7：Redis 4.0 内存版（集群架构）。</li><li>8：Redis 5.0 内存版（标准架构）。</li><li>9：Redis 5.0 内存版（集群架构）。</li><li>15：Redis 6.2 内存版（标准架构）。</li><li>16：Redis 6.2 内存版（集群架构）。</li><li>17：Redis 7.0 内存版（标准架构）。</li><li>18：Redis 7.0 内存版（集群架构）。</li><li>200:Memcached 1.6 内存版（集群架构）。</li></ul>
        # @type Type: Integer
        # @param SearchKeys: <p>该参数为数组类型，支持配置实例名称、实例 ID、IP地址，其中实例名称为模糊匹配，实例 ID 和 IP 地址精确匹配。</p><ul><li>数组中每一个元素取并集进行匹配查询。</li><li><strong>InstanceId</strong> 与 <strong>SearchKeys</strong> 同时配置，则取二者交集进行匹配查询。</li></ul>
        # @type SearchKeys: Array
        # @param TypeList: <p>内部参数，用户可忽略。</p>
        # @type TypeList: Array
        # @param MonitorVersion: <p>内部参数，用户可忽略。</p>
        # @type MonitorVersion: String
        # @param InstanceTags: <p>根据标签的 Key 和 Value 筛选资源。该参数不配置或者数组设置为空值，则不根据标签进行过滤。</p>
        # @type InstanceTags: Array
        # @param TagKeys: <p>根据标签的 Key 筛选资源，该参数不配置或者数组设置为空值，则不根据标签Key进行过滤。</p>
        # @type TagKeys: Array
        # @param ProductVersions: <p>实例的部署类型。如果该参数不配置或者数组设置为空值，则默认不依据此参数过滤实例。</p><p>枚举值：</p><ul><li>local： 通用 I 型。</li><li>localv2： 通用 II 型。</li><li>cdc： 独享集群型。</li></ul>
        # @type ProductVersions: Array
        # @param InstanceIds: <p>批量查询指定的实例 ID，返回结果已 Limit 限制为主。</p>
        # @type InstanceIds: Array
        # @param AzMode: <p>可用区模式。</p><ul><li>singleaz：单可用区。</li><li>multiaz：多可用区。</li></ul>
        # @type AzMode: String

        attr_accessor :Limit, :Offset, :InstanceId, :OrderBy, :OrderType, :VpcIds, :SubnetIds, :SearchKey, :ProjectIds, :InstanceName, :UniqVpcIds, :UniqSubnetIds, :RegionIds, :Status, :TypeVersion, :EngineName, :AutoRenew, :BillingMode, :Type, :SearchKeys, :TypeList, :MonitorVersion, :InstanceTags, :TagKeys, :ProductVersions, :InstanceIds, :AzMode

        def initialize(limit=nil, offset=nil, instanceid=nil, orderby=nil, ordertype=nil, vpcids=nil, subnetids=nil, searchkey=nil, projectids=nil, instancename=nil, uniqvpcids=nil, uniqsubnetids=nil, regionids=nil, status=nil, typeversion=nil, enginename=nil, autorenew=nil, billingmode=nil, type=nil, searchkeys=nil, typelist=nil, monitorversion=nil, instancetags=nil, tagkeys=nil, productversions=nil, instanceids=nil, azmode=nil)
          @Limit = limit
          @Offset = offset
          @InstanceId = instanceid
          @OrderBy = orderby
          @OrderType = ordertype
          @VpcIds = vpcids
          @SubnetIds = subnetids
          @SearchKey = searchkey
          @ProjectIds = projectids
          @InstanceName = instancename
          @UniqVpcIds = uniqvpcids
          @UniqSubnetIds = uniqsubnetids
          @RegionIds = regionids
          @Status = status
          @TypeVersion = typeversion
          @EngineName = enginename
          @AutoRenew = autorenew
          @BillingMode = billingmode
          @Type = type
          @SearchKeys = searchkeys
          @TypeList = typelist
          @MonitorVersion = monitorversion
          @InstanceTags = instancetags
          @TagKeys = tagkeys
          @ProductVersions = productversions
          @InstanceIds = instanceids
          @AzMode = azmode
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @InstanceId = params['InstanceId']
          @OrderBy = params['OrderBy']
          @OrderType = params['OrderType']
          @VpcIds = params['VpcIds']
          @SubnetIds = params['SubnetIds']
          @SearchKey = params['SearchKey']
          @ProjectIds = params['ProjectIds']
          @InstanceName = params['InstanceName']
          @UniqVpcIds = params['UniqVpcIds']
          @UniqSubnetIds = params['UniqSubnetIds']
          @RegionIds = params['RegionIds']
          @Status = params['Status']
          @TypeVersion = params['TypeVersion']
          @EngineName = params['EngineName']
          @AutoRenew = params['AutoRenew']
          @BillingMode = params['BillingMode']
          @Type = params['Type']
          @SearchKeys = params['SearchKeys']
          @TypeList = params['TypeList']
          @MonitorVersion = params['MonitorVersion']
          unless params['InstanceTags'].nil?
            @InstanceTags = []
            params['InstanceTags'].each do |i|
              instancetaginfo_tmp = InstanceTagInfo.new
              instancetaginfo_tmp.deserialize(i)
              @InstanceTags << instancetaginfo_tmp
            end
          end
          @TagKeys = params['TagKeys']
          @ProductVersions = params['ProductVersions']
          @InstanceIds = params['InstanceIds']
          @AzMode = params['AzMode']
        end
      end

      # DescribeInstances返回参数结构体
      class DescribeInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>实例总数量。</p>
        # @type TotalCount: Integer
        # @param InstanceSet: <p>实例详细信息列表。</p>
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
              instanceset_tmp = InstanceSet.new
              instanceset_tmp.deserialize(i)
              @InstanceSet << instanceset_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogInstanceList请求参数结构体
      class DescribeLogInstanceListRequest < TencentCloud::Common::AbstractModel
        # @param LogType: <p>日志类型。</p><p>枚举值：</p><ul><li>auditLog： 审计日志。</li></ul>
        # @type LogType: String
        # @param Limit: <p>每页输出的任务列表大小。</p><ul><li>取值范围：[1,100]。</li><li>默认值：20。</li></ul>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移量。默认为0。取值为 Limit 整数倍。计算公式：offset=limit*(页码-1)。</p>
        # @type Offset: Integer
        # @param Filters: <p>设置日志筛选字段，过滤并返回符合条件的日志。</p>
        # @type Filters: Array
        # @param LogSubType: <p>日志子类型。</p><p>枚举值：</p><ul><li>write： 写日志。</li><li>read： 读日志。</li><li>all： 读写日志。</li></ul>
        # @type LogSubType: String
        # @param LogSwitch: <p>日志开关。</p><p>枚举值：</p><ul><li>on： 开启</li><li>off： 关闭</li></ul><p>默认值：off</p>
        # @type LogSwitch: String

        attr_accessor :LogType, :Limit, :Offset, :Filters, :LogSubType, :LogSwitch

        def initialize(logtype=nil, limit=nil, offset=nil, filters=nil, logsubtype=nil, logswitch=nil)
          @LogType = logtype
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @LogSubType = logsubtype
          @LogSwitch = logswitch
        end

        def deserialize(params)
          @LogType = params['LogType']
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
          @LogSubType = params['LogSubType']
          @LogSwitch = params['LogSwitch']
        end
      end

      # DescribeLogInstanceList返回参数结构体
      class DescribeLogInstanceListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>查询到的日志的数量。</p>
        # @type TotalCount: Integer
        # @param Items: <p>日志平台实例信息。</p>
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
              loginstance_tmp = LogInstance.new
              loginstance_tmp.deserialize(i)
              @Items << loginstance_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogs请求参数结构体
      class DescribeLogsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param StartTime: <p>日志检索的起始时间。</p><p>参数格式：YYYY-MM-DD HH:mm:ss，例如 2026-03-06 00:00:00。返回结果中仅包含该时间点及之后的日志。</p>
        # @type StartTime: String
        # @param EndTime: <p>日志检索的结束时间。</p><p>参数格式：YYYY-MM-DD HH:mm:ss，例如 2026-03-06 23:59:59。返回结果中仅包含该时间点及之前的日志。</p>
        # @type EndTime: String
        # @param LogType: <p>日志类型。</p><p>枚举值：</p><ul><li>auditLog： 审计日志。</li></ul>
        # @type LogType: String
        # @param LogFilter: <p>过滤条件</p>
        # @type LogFilter: Array
        # @param Limit: <p>每页返回的日志列表大小。</p><ul><li>默认值：20。</li><li>取值范围：[1,100]。</li></ul>
        # @type Limit: Integer
        # @param Offset: <p>分页的起始偏移量。</p><ul><li>默认：0。</li><li>取值：Limit 整数倍。计算公式：offset=limit*(页码-1)。</li></ul>
        # @type Offset: Integer
        # @param Order: <p>日志排序方式，默认值为 DESC。取值如下：</p><ul><li>ASC：按时间升序排列，最早的日志在前。</li><li>DESC：按时间降序排列，最新的日志在前。</li></ul>
        # @type Order: String
        # @param OrderBy: <p>排序字段，指定按哪个字段对日志进行排序。</p>
        # @type OrderBy: String

        attr_accessor :InstanceId, :StartTime, :EndTime, :LogType, :LogFilter, :Limit, :Offset, :Order, :OrderBy

        def initialize(instanceid=nil, starttime=nil, endtime=nil, logtype=nil, logfilter=nil, limit=nil, offset=nil, order=nil, orderby=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
          @LogType = logtype
          @LogFilter = logfilter
          @Limit = limit
          @Offset = offset
          @Order = order
          @OrderBy = orderby
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @LogType = params['LogType']
          unless params['LogFilter'].nil?
            @LogFilter = []
            params['LogFilter'].each do |i|
              logfilter_tmp = LogFilter.new
              logfilter_tmp.deserialize(i)
              @LogFilter << logfilter_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @OrderBy = params['OrderBy']
        end
      end

      # DescribeLogs返回参数结构体
      class DescribeLogsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>查询的日志总数量。</p>
        # @type TotalCount: Integer
        # @param Items: <p>日志详情。</p>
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
              logresult_tmp = LogResult.new
              logresult_tmp.deserialize(i)
              @Items << logresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMaintenanceWindow请求参数结构体
      class DescribeMaintenanceWindowRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeMaintenanceWindow返回参数结构体
      class DescribeMaintenanceWindowResponse < TencentCloud::Common::AbstractModel
        # @param StartTime: 维护时间窗开始时间。取值范围为"00:00-23:00"的任意时间点，如03:24。
        # @type StartTime: String
        # @param EndTime: 维护时间窗结束时间。
        # - 取值范围为"00:00-23:00"的任意时间点，如：04:24。
        # - 维护时间持续时长最小为30分钟，最大为3小时。
        # - 结束时间务必是基于开始时间向后的时间。
        # @type EndTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StartTime, :EndTime, :RequestId

        def initialize(starttime=nil, endtime=nil, requestid=nil)
          @StartTime = starttime
          @EndTime = endtime
          @RequestId = requestid
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeModules请求参数结构体
      class DescribeModulesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeModules返回参数结构体
      class DescribeModulesResponse < TencentCloud::Common::AbstractModel
        # @param Modules: <p>实例的扩展模块列表，包括模块的支持状态（是否支持）、启用状态（是否已启用）等信息。</p>
        # @type Modules: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Modules, :RequestId

        def initialize(modules=nil, requestid=nil)
          @Modules = modules
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Modules'].nil?
            @Modules = []
            params['Modules'].each do |i|
              module_tmp = Module.new
              module_tmp.deserialize(i)
              @Modules << module_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeParamTemplateInfo请求参数结构体
      class DescribeParamTemplateInfoRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 指定查询的参数模板 ID。请通过接口[DescribeParamTemplates](https://cloud.tencent.com/document/product/239/58750)获取参数模板列表信息。
        # @type TemplateId: String

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeParamTemplateInfo返回参数结构体
      class DescribeParamTemplateInfoResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 参数模板的参数数量。
        # @type TotalCount: Integer
        # @param TemplateId: 参数模板 ID。
        # @type TemplateId: String
        # @param Name: 参数模板名称。
        # @type Name: String
        # @param ProductType: 产品类型。
        # - 2：Redis 2.8 内存版（标准架构）。
        # - 3：CKV 3.2 内存版（标准架构）。
        # - 4：CKV 3.2 内存版（集群架构）。
        # - 5：Redis 2.8 内存版（单机）。
        # - 6：Redis 4.0 内存版（标准架构）。
        # - 7：Redis 4.0 内存版（集群架构）。
        # - 8：Redis 5.0 内存版（标准架构）。
        # - 9：Redis 5.0 内存版（集群架构）。
        # - 15：Redis 6.2 内存版（标准架构）。
        # - 16：Redis 6.2 内存版（集群架构）。
        # - 17：Redis 7.0 内存版（标准架构）。
        # - 18：Redis 7.0 内存版（集群架构）。
        # @type ProductType: Integer
        # @param Description: 参数模板描述。
        # @type Description: String
        # @param Items: 参数详情。包含：参数的名称，当前运行值，默认值，最大值、最小值、枚举值等信息。
        # @type Items: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TemplateId, :Name, :ProductType, :Description, :Items, :RequestId

        def initialize(totalcount=nil, templateid=nil, name=nil, producttype=nil, description=nil, items=nil, requestid=nil)
          @TotalCount = totalcount
          @TemplateId = templateid
          @Name = name
          @ProductType = producttype
          @Description = description
          @Items = items
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @TemplateId = params['TemplateId']
          @Name = params['Name']
          @ProductType = params['ProductType']
          @Description = params['Description']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              parameterdetail_tmp = ParameterDetail.new
              parameterdetail_tmp.deserialize(i)
              @Items << parameterdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeParamTemplates请求参数结构体
      class DescribeParamTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param ProductTypes: <p>指定查询的产品版本与架构。</p><ul><li>6：Redis 4.0 标准架构。</li><li>7：Redis 4.0 集群架构。</li><li>8：Redis 5.0 标准架构。</li><li>9：Redis 5.0 集群架构。</li><li>15：Redis 6.2 标准架构。</li><li>16：Redis 6.2 集群架构。</li><li>17：Redis 7.0 标准架构。</li><li>18：Redis 7.0 集群架构。</li><li>19：ValKey 8.0 标准架构。</li><li>20：ValKey 8.0 集群架构。</li></ul>
        # @type ProductTypes: Array
        # @param TemplateNames: <p>指定查询的参数模板名称。</p><ul><li>数据类型：字符串数组，最大长度限制为50。</li><li>获取方式：请通过 <a href="https://console.cloud.tencent.com/redis/templates">Redis 控制台的参数模版</a> 页面复制自定义模板或系统默认模板的模板名称。</li></ul>
        # @type TemplateNames: Array
        # @param TemplateIds: <p>指定查询的参数模板 ID。</p><ul><li>数据类型：字符串数组，最大长度限制为50。</li><li>获取方式：请通过 <a href="https://console.cloud.tencent.com/redis/templates">Redis 控制台的参数模版</a> 页面复制自定义模板或系统默认模板的模板 ID。</li></ul>
        # @type TemplateIds: Array
        # @param Limit: <p>指定查询结果的分页大小，即每页返回的记录数量。</p><ul><li>取值范围：0～200。</li><li>默认值：200。</li></ul>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移量，用于指定查询结果的起始位置。</p><ul><li>取值：必须为 Limit 的整数倍，默认值为 0。</li><li>计算公式：offset=limit*(页码-1)。</li></ul>
        # @type Offset: Integer

        attr_accessor :ProductTypes, :TemplateNames, :TemplateIds, :Limit, :Offset

        def initialize(producttypes=nil, templatenames=nil, templateids=nil, limit=nil, offset=nil)
          @ProductTypes = producttypes
          @TemplateNames = templatenames
          @TemplateIds = templateids
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @ProductTypes = params['ProductTypes']
          @TemplateNames = params['TemplateNames']
          @TemplateIds = params['TemplateIds']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeParamTemplates返回参数结构体
      class DescribeParamTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>该用户的参数模板数量。</p>
        # @type TotalCount: Integer
        # @param Items: <p>参数模板详情。</p>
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
              paramtemplateinfo_tmp = ParamTemplateInfo.new
              paramtemplateinfo_tmp.deserialize(i)
              @Items << paramtemplateinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProductInfo请求参数结构体
      class DescribeProductInfoRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeProductInfo返回参数结构体
      class DescribeProductInfoResponse < TencentCloud::Common::AbstractModel
        # @param RegionSet: 地域售卖信息。即使指定具体地域，也返回所有地域的售卖信息。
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
              regionconf_tmp = RegionConf.new
              regionconf_tmp.deserialize(i)
              @RegionSet << regionconf_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProjectSecurityGroup请求参数结构体
      class DescribeProjectSecurityGroupRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 指定查询的项目 ID。
        # - 0：默认项目。
        # - -1：所有项目。
        # - 大于0：特定项目。请登录[Redis控制台的项目管理](https://console.cloud.tencent.com/project)页面，在**项目名称**中复制项目 ID。
        # @type ProjectId: Integer
        # @param SecurityGroupId: 安全组 ID，通过接口[DescribeInstanceSecurityGroup](https://cloud.tencent.com/document/product/239/34447)的返回参数 **InstanceSecurityGroupsDetail** 的子参数 **SecurityGroupId** 获取。
        # @type SecurityGroupId: String

        attr_accessor :ProjectId, :SecurityGroupId

        def initialize(projectid=nil, securitygroupid=nil)
          @ProjectId = projectid
          @SecurityGroupId = securitygroupid
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @SecurityGroupId = params['SecurityGroupId']
        end
      end

      # DescribeProjectSecurityGroup返回参数结构体
      class DescribeProjectSecurityGroupResponse < TencentCloud::Common::AbstractModel
        # @param SecurityGroupDetails: 项目安全组
        # @type SecurityGroupDetails: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SecurityGroupDetails, :RequestId

        def initialize(securitygroupdetails=nil, requestid=nil)
          @SecurityGroupDetails = securitygroupdetails
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SecurityGroupDetails'].nil?
            @SecurityGroupDetails = []
            params['SecurityGroupDetails'].each do |i|
              securitygroupdetail_tmp = SecurityGroupDetail.new
              securitygroupdetail_tmp.deserialize(i)
              @SecurityGroupDetails << securitygroupdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProjectSecurityGroups请求参数结构体
      class DescribeProjectSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param Product: 数据库引擎名称，本接口取值：redis。
        # @type Product: String
        # @param ProjectId: 项目 ID，请登录[Redis控制台的项目管理](https://console.cloud.tencent.com/project)页面，在**项目名称**中复制项目 ID。
        # @type ProjectId: Integer
        # @param Offset: 偏移量，取值为Limit的整数倍。
        # @type Offset: Integer
        # @param Limit: 拉取数量限制，默认 20。
        # @type Limit: Integer
        # @param SearchKey: 搜索条件，支持安全组 ID 或者安全组名称。
        # @type SearchKey: String

        attr_accessor :Product, :ProjectId, :Offset, :Limit, :SearchKey

        def initialize(product=nil, projectid=nil, offset=nil, limit=nil, searchkey=nil)
          @Product = product
          @ProjectId = projectid
          @Offset = offset
          @Limit = limit
          @SearchKey = searchkey
        end

        def deserialize(params)
          @Product = params['Product']
          @ProjectId = params['ProjectId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @SearchKey = params['SearchKey']
        end
      end

      # DescribeProjectSecurityGroups返回参数结构体
      class DescribeProjectSecurityGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Groups: 安全组规则。
        # @type Groups: Array
        # @param Total: 符合条件的安全组总数量。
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

      # DescribeProxySlowLog请求参数结构体
      class DescribeProxySlowLogRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param BeginTime: 慢查询的开始时间，查询时间最大跨度30天。
        # @type BeginTime: String
        # @param EndTime: 慢查询的结束时间，查询时间最大跨度30天。
        # @type EndTime: String
        # @param MinQueryTime: 慢查询阈值。取值为大于0 的正整数。单位：毫秒。
        # @type MinQueryTime: Integer
        # @param Limit: 每页输出的任务列表大小。默认值为20，最小值为1，最大值为100。
        # @type Limit: Integer
        # @param Offset: 分页偏移量。默认为0。取值为 Limit 整数倍。计算公式：offset=limit*(页码-1)。
        # @type Offset: Integer

        attr_accessor :InstanceId, :BeginTime, :EndTime, :MinQueryTime, :Limit, :Offset

        def initialize(instanceid=nil, begintime=nil, endtime=nil, minquerytime=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @BeginTime = begintime
          @EndTime = endtime
          @MinQueryTime = minquerytime
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @MinQueryTime = params['MinQueryTime']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeProxySlowLog返回参数结构体
      class DescribeProxySlowLogResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 慢查询总数。
        # @type TotalCount: Integer
        # @param InstanceProxySlowLogDetail: 慢查询详情，注意：TotalCount大于1W，即慢日志超过1万条，不支持返回日志详情，返回数据为空。 建议缩小BeginTime和EndTime的时间间隔，多次查询。
        # @type InstanceProxySlowLogDetail: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceProxySlowLogDetail, :RequestId

        def initialize(totalcount=nil, instanceproxyslowlogdetail=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceProxySlowLogDetail = instanceproxyslowlogdetail
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceProxySlowLogDetail'].nil?
            @InstanceProxySlowLogDetail = []
            params['InstanceProxySlowLogDetail'].each do |i|
              instanceproxyslowlogdetail_tmp = InstanceProxySlowlogDetail.new
              instanceproxyslowlogdetail_tmp.deserialize(i)
              @InstanceProxySlowLogDetail << instanceproxyslowlogdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisClusterOverview请求参数结构体
      class DescribeRedisClusterOverviewRequest < TencentCloud::Common::AbstractModel
        # @param DedicatedClusterId: 本地专用集群 ID，请登录[专用集群控制台](https://console.cloud.tencent.com/cdc/dedicatedcluster/index?rid=1
        # )实例列表获取集群 ID。
        # @type DedicatedClusterId: String

        attr_accessor :DedicatedClusterId

        def initialize(dedicatedclusterid=nil)
          @DedicatedClusterId = dedicatedclusterid
        end

        def deserialize(params)
          @DedicatedClusterId = params['DedicatedClusterId']
        end
      end

      # DescribeRedisClusterOverview返回参数结构体
      class DescribeRedisClusterOverviewResponse < TencentCloud::Common::AbstractModel
        # @param TotalBundle: 资源包总数
        # @type TotalBundle: Integer
        # @param TotalMemory: 资源包总内存大小，单位：GB
        # @type TotalMemory: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalBundle, :TotalMemory, :RequestId

        def initialize(totalbundle=nil, totalmemory=nil, requestid=nil)
          @TotalBundle = totalbundle
          @TotalMemory = totalmemory
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalBundle = params['TotalBundle']
          @TotalMemory = params['TotalMemory']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRedisClusters请求参数结构体
      class DescribeRedisClustersRequest < TencentCloud::Common::AbstractModel
        # @param RedisClusterIds: Redis独享集群 ID。请登录[专用集群控制台](https://console.cloud.tencent.com/cdc/dedicatedcluster/index?rid=1
        # )切换至**云服务管理**页面，在下拉框选择**云数据库 Redis**，可获取独享集群ID。
        # @type RedisClusterIds: Array
        # @param Status: 集群状态。
        # - 1：流程。
        # - 2：运行中。
        # - 3：已隔离。
        # @type Status: Array
        # @param ProjectIds: 项目ID数组。请登录[项目管理](https://console.cloud.tencent.com/project)页面，在**项目名称**中复制项目 ID。
        # @type ProjectIds: Array
        # @param AutoRenewFlag: 续费模式。
        # - 0：默认状态，手动续费。
        # - 1：自动续费。
        # - 2：明确不自动续费。
        # @type AutoRenewFlag: Array
        # @param ClusterName: Redis 独享集群名称。
        # @type ClusterName: String
        # @param SearchKey: 搜索关键词：支持集群 ID、集群名称。
        # @type SearchKey: String
        # @param Limit: 分页限制返回大小，不传则默认为20。
        # @type Limit: Integer
        # @param Offset: 偏移量，取Limit整数倍
        # @type Offset: Integer
        # @param DedicatedClusterId: 本地专用集群 ID，请登录[专用集群控制台](https://console.cloud.tencent.com/cdc/dedicatedcluster/index?rid=1
        # )实例列表获取集群 ID。
        # @type DedicatedClusterId: String

        attr_accessor :RedisClusterIds, :Status, :ProjectIds, :AutoRenewFlag, :ClusterName, :SearchKey, :Limit, :Offset, :DedicatedClusterId

        def initialize(redisclusterids=nil, status=nil, projectids=nil, autorenewflag=nil, clustername=nil, searchkey=nil, limit=nil, offset=nil, dedicatedclusterid=nil)
          @RedisClusterIds = redisclusterids
          @Status = status
          @ProjectIds = projectids
          @AutoRenewFlag = autorenewflag
          @ClusterName = clustername
          @SearchKey = searchkey
          @Limit = limit
          @Offset = offset
          @DedicatedClusterId = dedicatedclusterid
        end

        def deserialize(params)
          @RedisClusterIds = params['RedisClusterIds']
          @Status = params['Status']
          @ProjectIds = params['ProjectIds']
          @AutoRenewFlag = params['AutoRenewFlag']
          @ClusterName = params['ClusterName']
          @SearchKey = params['SearchKey']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @DedicatedClusterId = params['DedicatedClusterId']
        end
      end

      # DescribeRedisClusters返回参数结构体
      class DescribeRedisClustersResponse < TencentCloud::Common::AbstractModel
        # @param Total: 集群总数
        # @type Total: Integer
        # @param Resources: CDC集群资源列表
        # @type Resources: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Resources, :RequestId

        def initialize(total=nil, resources=nil, requestid=nil)
          @Total = total
          @Resources = resources
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              cdcresource_tmp = CDCResource.new
              cdcresource_tmp.deserialize(i)
              @Resources << cdcresource_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeReplicationGroupInstance请求参数结构体
      class DescribeReplicationGroupInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeReplicationGroupInstance返回参数结构体
      class DescribeReplicationGroupInstanceResponse < TencentCloud::Common::AbstractModel
        # @param AppId: AppID。
        # @type AppId: Integer
        # @param RegionId: 地域数字编号。
        # @type RegionId: Integer
        # @param GroupId: 复制组字符串ID。
        # @type GroupId: String
        # @param GroupName: 复制组名称。
        # @type GroupName: String
        # @param InstanceRole: 实例复制组角色。
        # - r:  备实例
        # - rw: 主实例
        # @type InstanceRole: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AppId, :RegionId, :GroupId, :GroupName, :InstanceRole, :RequestId

        def initialize(appid=nil, regionid=nil, groupid=nil, groupname=nil, instancerole=nil, requestid=nil)
          @AppId = appid
          @RegionId = regionid
          @GroupId = groupid
          @GroupName = groupname
          @InstanceRole = instancerole
          @RequestId = requestid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @RegionId = params['RegionId']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @InstanceRole = params['InstanceRole']
          @RequestId = params['RequestId']
        end
      end

      # DescribeReplicationGroup请求参数结构体
      class DescribeReplicationGroupRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 每页输出实例列表的大小。取值为大于0 的正整数，默认为20。
        # @type Limit: Integer
        # @param Offset: 分页偏移量，取Limit整数倍。计算公式：offset=limit*(页码-1)。
        # @type Offset: Integer
        # @param GroupId: 指定复制组 ID。例如：crs-rpl-m3zt****。请登录[Redis 控制台](https://console.cloud.tencent.com/redis/replication)的全球复制组列表获取复制组 ID。
        # @type GroupId: String
        # @param SearchKey: 模糊查询的关键字，可以设置为复制组ID或复制组名称进行模糊查询。请登录[Redis 控制台](https://console.cloud.tencent.com/redis/replication)的全球复制组列表获取复制组 ID及名称。
        # @type SearchKey: String

        attr_accessor :Limit, :Offset, :GroupId, :SearchKey

        def initialize(limit=nil, offset=nil, groupid=nil, searchkey=nil)
          @Limit = limit
          @Offset = offset
          @GroupId = groupid
          @SearchKey = searchkey
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @GroupId = params['GroupId']
          @SearchKey = params['SearchKey']
        end
      end

      # DescribeReplicationGroup返回参数结构体
      class DescribeReplicationGroupResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 复制组数量。
        # @type TotalCount: Integer
        # @param Groups: 复制组信息。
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
              groups_tmp = Groups.new
              groups_tmp.deserialize(i)
              @Groups << groups_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSSLStatus请求参数结构体
      class DescribeSSLStatusRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。请登录 <a href="https://console.cloud.tencent.com/redis/instance/list">Redis 控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param ServiceType: <p>证书下载格式类型，不传时默认 nginx。仅对自定义证书（CertSource=1）生效</p><p>枚举值：</p><ul><li>nginx： nginx可用</li><li>apache： apache可用</li><li>tomcat： tomcat可用</li><li>iis： iis可用</li></ul>
        # @type ServiceType: String

        attr_accessor :InstanceId, :ServiceType

        def initialize(instanceid=nil, servicetype=nil)
          @InstanceId = instanceid
          @ServiceType = servicetype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ServiceType = params['ServiceType']
        end
      end

      # DescribeSSLStatus返回参数结构体
      class DescribeSSLStatusResponse < TencentCloud::Common::AbstractModel
        # @param CertDownloadUrl: <p>SSL 证书下载地址。</p>
        # @type CertDownloadUrl: String
        # @param UrlExpiredTime: <p>证书下载链接到期时间。</p>
        # @type UrlExpiredTime: String
        # @param SSLConfig: <p>标识实例开启 SSL 功能。</p><ul><li>true：开启 。</li><li>false：关闭。</li></ul>
        # @type SSLConfig: Boolean
        # @param FeatureSupport: <p>标识实例是否支持 SSL特性。</p><ul><li>true：支持。</li><li>false：不支持。</li></ul>
        # @type FeatureSupport: Boolean
        # @param Status: <p>说明配置 SSL 的状态。</p><ul><li>1: 配置中。</li><li>2：配置成功。</li></ul>
        # @type Status: Integer
        # @param AddressType: <p>地址类型</p><p>枚举值：</p><ul><li>0： 不限</li><li>1： 内网IPv4</li><li>2： 内网IPv6</li><li>3： 外网</li><li>-1： 未指定</li></ul>
        # @type AddressType: Integer
        # @param EncryptAddress: <p>当前加密连接地址</p>
        # @type EncryptAddress: String
        # @param CertSource: <p>密钥来源</p><p>枚举值：</p><ul><li>0： 腾讯云提供</li><li>1： 自定义证书</li></ul>
        # @type CertSource: Integer
        # @param CertStatus: <p>证书有效性</p><p>枚举值：</p><ul><li>0： 有效</li><li>1： 即将过期（30天内）</li><li>2： 已过期</li><li>404： 证书已被删除</li><li>500： 查询异常</li></ul>
        # @type CertStatus: Integer
        # @param CertId: <p>SSL 证书服务的证书 ID，CertSource=1 时必填</p>
        # @type CertId: String
        # @param CertAlias: <p>证书别名</p>
        # @type CertAlias: String
        # @param CertExpireTime: <p>证书到期时间</p><p>参数格式：时间格式YYYY-MM-DD hh:mm:ss</p>
        # @type CertExpireTime: String
        # @param Domain: <p>证书关联域名（SAN）</p><p>包括了IP</p>
        # @type Domain: String
        # @param SSLMinVersion: <p>最低 TLS 版本</p><p>枚举值：</p><ul><li>TLSv1.0： TLSv1.0</li><li>TLSv1.1： TLSv1.1</li><li>TLSv1.2： TLSv1.2</li></ul>
        # @type SSLMinVersion: String
        # @param EncryptionMode: <p>当前加密模式</p><p>枚举值：</p><ul><li>required： 强制加密</li><li>flexible： 兼容模式</li></ul>
        # @type EncryptionMode: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CertDownloadUrl, :UrlExpiredTime, :SSLConfig, :FeatureSupport, :Status, :AddressType, :EncryptAddress, :CertSource, :CertStatus, :CertId, :CertAlias, :CertExpireTime, :Domain, :SSLMinVersion, :EncryptionMode, :RequestId

        def initialize(certdownloadurl=nil, urlexpiredtime=nil, sslconfig=nil, featuresupport=nil, status=nil, addresstype=nil, encryptaddress=nil, certsource=nil, certstatus=nil, certid=nil, certalias=nil, certexpiretime=nil, domain=nil, sslminversion=nil, encryptionmode=nil, requestid=nil)
          @CertDownloadUrl = certdownloadurl
          @UrlExpiredTime = urlexpiredtime
          @SSLConfig = sslconfig
          @FeatureSupport = featuresupport
          @Status = status
          @AddressType = addresstype
          @EncryptAddress = encryptaddress
          @CertSource = certsource
          @CertStatus = certstatus
          @CertId = certid
          @CertAlias = certalias
          @CertExpireTime = certexpiretime
          @Domain = domain
          @SSLMinVersion = sslminversion
          @EncryptionMode = encryptionmode
          @RequestId = requestid
        end

        def deserialize(params)
          @CertDownloadUrl = params['CertDownloadUrl']
          @UrlExpiredTime = params['UrlExpiredTime']
          @SSLConfig = params['SSLConfig']
          @FeatureSupport = params['FeatureSupport']
          @Status = params['Status']
          @AddressType = params['AddressType']
          @EncryptAddress = params['EncryptAddress']
          @CertSource = params['CertSource']
          @CertStatus = params['CertStatus']
          @CertId = params['CertId']
          @CertAlias = params['CertAlias']
          @CertExpireTime = params['CertExpireTime']
          @Domain = params['Domain']
          @SSLMinVersion = params['SSLMinVersion']
          @EncryptionMode = params['EncryptionMode']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSecondLevelBackupInfo请求参数结构体
      class DescribeSecondLevelBackupInfoRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。请登录 [Redis 控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param BackupTimestamp: 秒级备份时间戳。
        # - 设置范围：支持7天内任意秒级时间点。
        # -  时间戳格式：Unix 时间戳。
        # @type BackupTimestamp: Integer

        attr_accessor :InstanceId, :BackupTimestamp

        def initialize(instanceid=nil, backuptimestamp=nil)
          @InstanceId = instanceid
          @BackupTimestamp = backuptimestamp
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackupTimestamp = params['BackupTimestamp']
        end
      end

      # DescribeSecondLevelBackupInfo返回参数结构体
      class DescribeSecondLevelBackupInfoResponse < TencentCloud::Common::AbstractModel
        # @param BackupId: 备份记录ID。
        # @type BackupId: String
        # @param BackupTimestamp: 备份时间戳。
        # @type BackupTimestamp: Integer
        # @param MissingTimestamps: 备份不存在的时间戳范围。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MissingTimestamps: Array
        # @param StartTimestamp: 实例开启秒级备份的时间戳。
        # @type StartTimestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BackupId, :BackupTimestamp, :MissingTimestamps, :StartTimestamp, :RequestId

        def initialize(backupid=nil, backuptimestamp=nil, missingtimestamps=nil, starttimestamp=nil, requestid=nil)
          @BackupId = backupid
          @BackupTimestamp = backuptimestamp
          @MissingTimestamps = missingtimestamps
          @StartTimestamp = starttimestamp
          @RequestId = requestid
        end

        def deserialize(params)
          @BackupId = params['BackupId']
          @BackupTimestamp = params['BackupTimestamp']
          unless params['MissingTimestamps'].nil?
            @MissingTimestamps = []
            params['MissingTimestamps'].each do |i|
              secondlevelbackupmissingtimestamps_tmp = SecondLevelBackupMissingTimestamps.new
              secondlevelbackupmissingtimestamps_tmp.deserialize(i)
              @MissingTimestamps << secondlevelbackupmissingtimestamps_tmp
            end
          end
          @StartTimestamp = params['StartTimestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSlowLog请求参数结构体
      class DescribeSlowLogRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param BeginTime: 预查询慢日志的起始时间，查询时间最大跨度30天。
        # @type BeginTime: String
        # @param EndTime: 预查询慢日志的结束时间，查询时间最大跨度30天
        # @type EndTime: String
        # @param MinQueryTime: 慢查询平均执行时间阈值。取值为大于0 的正整数。单位：毫秒。
        # @type MinQueryTime: Integer
        # @param Limit: 每个页面展示的慢查询条数，默认值为20，最小值为1，最大值为100。
        # @type Limit: Integer
        # @param Offset: 慢查询条数的偏移量。默认为0。取Limit整数倍。计算公式：offset=limit*(页码-1)。
        # @type Offset: Integer
        # @param Role: 节点所属角色。
        # - master：主节点。
        # - slave：从节点。
        # @type Role: String

        attr_accessor :InstanceId, :BeginTime, :EndTime, :MinQueryTime, :Limit, :Offset, :Role

        def initialize(instanceid=nil, begintime=nil, endtime=nil, minquerytime=nil, limit=nil, offset=nil, role=nil)
          @InstanceId = instanceid
          @BeginTime = begintime
          @EndTime = endtime
          @MinQueryTime = minquerytime
          @Limit = limit
          @Offset = offset
          @Role = role
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @MinQueryTime = params['MinQueryTime']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Role = params['Role']
        end
      end

      # DescribeSlowLog返回参数结构体
      class DescribeSlowLogResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 慢查询总数。
        # @type TotalCount: Integer
        # @param InstanceSlowlogDetail: 已废弃，该参数存在命名不规范问题，后续用参数InstanceSlowLogDetail取代。慢查询详情。
        # @type InstanceSlowlogDetail: Array
        # @param InstanceSlowLogDetail: 慢查询详情，注意：TotalCount大于1W，即慢日志超过1万条，不支持返回日志详情，返回数据为空。 建议缩小BeginTime和EndTime的时间间隔，多次查询。
        # @type InstanceSlowLogDetail: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceSlowlogDetail, :InstanceSlowLogDetail, :RequestId
        extend Gem::Deprecate
        deprecate :InstanceSlowlogDetail, :none, 2026, 12
        deprecate :InstanceSlowlogDetail=, :none, 2026, 12

        def initialize(totalcount=nil, instanceslowlogdetail=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceSlowLogDetail = instanceslowlogdetail
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceSlowLogDetail'].nil?
            @InstanceSlowLogDetail = []
            params['InstanceSlowLogDetail'].each do |i|
              instanceslowlogdetail_tmp = InstanceSlowlogDetail.new
              instanceslowlogdetail_tmp.deserialize(i)
              @InstanceSlowLogDetail << instanceslowlogdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTaskInfo请求参数结构体
      class DescribeTaskInfoRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 ID, 请通过接口[DescribeTaskList](https://cloud.tencent.com/document/product/239/39374) 的返回参数 **Tasks** 的子参数 **TaskId** 获取。
        # @type TaskId: Integer

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeTaskInfo返回参数结构体
      class DescribeTaskInfoResponse < TencentCloud::Common::AbstractModel
        # @param Status: 任务状态。
        # - preparing：待执行。
        # - running：执行中。
        # - succeed：成功。
        # - failed：失败。
        # - error：执行出错。
        # @type Status: String
        # @param StartTime: 任务开始时间。
        # @type StartTime: String
        # @param TaskType: 任务类型。常见的类型包含：新建类型、配置变更、关闭实例、清空实例、重置密码、版本升级、备份实例、改变网络类型、实例可用区迁移、手动提主等。
        # @type TaskType: String
        # @param InstanceId: 实例的 ID。
        # @type InstanceId: String
        # @param TaskMessage: 任务执行返回的信息，执行错误时显示错误信息。执行中或执行成功则为空。
        # @type TaskMessage: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :StartTime, :TaskType, :InstanceId, :TaskMessage, :RequestId

        def initialize(status=nil, starttime=nil, tasktype=nil, instanceid=nil, taskmessage=nil, requestid=nil)
          @Status = status
          @StartTime = starttime
          @TaskType = tasktype
          @InstanceId = instanceid
          @TaskMessage = taskmessage
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @StartTime = params['StartTime']
          @TaskType = params['TaskType']
          @InstanceId = params['InstanceId']
          @TaskMessage = params['TaskMessage']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTaskList请求参数结构体
      class DescribeTaskListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param InstanceName: 实例名称。请登录 [Redis 控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例名称。
        # @type InstanceName: String
        # @param Limit: 每页输出的任务列表大小。默认为 20，最多输出100条。
        # @type Limit: Integer
        # @param Offset: 分页偏移量。取值需为 Limit 的整数倍：offset=limit*(页码-1)，默认值为0。
        # @type Offset: Integer
        # @param ProjectIds: 该字段已废弃, 请忽略, 项目 ID
        # @type ProjectIds: Array
        # @param TaskTypes: 任务类型。

        # - FLOW_CREATE: "001"，新建实例。
        # - FLOW_RESIZE ： "002"，配置变更。
        # - FLOW_CLOSE："003"，关闭实例。
        # - FLOW_CLEAN： "004"，清空实例。
        # - FLOW_STARTUP："005"，实例启用。
        # - FLOW_DELETE："006"，删除实例。
        # - FLOW_SETPWD："007"，重置密码。
        # - FLOW_EXPORTBACKUP："009"，导出备份文件。
        # - FLOW_RESTOREBACKUP："010"，恢复备份。
        # - FLOW_BACKUPINSTANCE："012"，备份实例。
        # - FLOW_MIGRATEINSTANCE："013"，迁移实例。
        # - FLOW_DELBACKUP："014"，删除备份。
        # - FLOW_EXCHANGEINSTANCE： "016"，切换实例流程。
        # - FLOW_AUTOBACKUP："017"，自动备份实例。
        # - FLOW_MIGRATECHECK： "022"，迁移参数校验。
        # - FLOW_MIGRATETASK："023"，数据迁移中。
        # - FLOW_CLEANDB："025"，清空某个数据库。
        # - FLOW_CLONEBACKUP："026"，克隆备份。
        # - FLOW_CHANGEVIP： "027"，改变vip地址。
        # - FLOW_EXPORSHR ："028"，扩缩容。
        # - FLOW_ADDNODES："029"，加（减）节点。
        # - FLOW_CHANGENET："031"，改变网络类型。
        # - FLOW_MODIFYINSTACEREADONLY："033"，只读策略变更。
        # - FLOW_MODIFYINSTANCEPARAMS："034"，修改实例参数。
        # - FLOW_MODIFYINSTANCEPASSWORDFREE："035"，设置免密。
        # - FLOW_SWITCHINSTANCEVIP："036"，实例VIP切换。
        # - FLOW_MODIFYINSTANCEACCOUNT："037"，实例账号变更。
        # - FLOW_MODIFYINSTANCEBANDWIDTH："038"，实例带宽变更。
        # - FLOW_ENABLEINSTANCE_REPLICATE："039"，开启副本只读。
        # - FLOW_DISABLEINSTANCE_REPLICATE："040"，关闭副本只读。
        # - FLOW_UpgradeArch："041"，实例架构升级，主从升集群。
        # - FLOW_DowngradeArch： "042"，实例架构降级，集群降主从。
        # - FLOW_UpgradeVersion： "043"，版本升级。
        # - FLOW_MODIFYCONNECTIONCONFIG："044"，带宽连接数调整，
        # - FLOW_CLEARNETWORK："045"，更换网络，
        # - FLOW_REMOVE_BACKUP_FILE："046"，删除备份。
        # - FLOW_UPGRADE_SUPPORT_MULTI_AZ："047"，升级实例支持多可用区。
        # - FLOW_SHUTDOWN_MASTER："048"，模拟故障。
        # - FLOW_CHANGE_REPLICA_TO_MASTER："049"，手动提主。
        # - FLOW_CODE_ADD_REPLICATION_INSTANCE："050"，新增复制组。
        # - FLOW_OPEN_WAN："052"，开通外网。
        # - FLOW_CLOSE_WAN："053"，关闭外网FLOW_UPDATE_WAN："054"，更新外网。
        # - FLOW_CODE_DELETE_REPLICATION_INSTANCE："055"，解绑复制组。
        # - FLOW_CODE_CHANGE_MASTER_INSTANCE："056"，复制组实例切主。
        # - FLOW_CODE_CHANGE_INSTANCE_ROLE： "057"，更改复制组实例角色。
        # - FLOW_MIGRATE_NODE："058"，迁移节点。
        # - FLOW_SWITCH_NODE："059"，切换节点。
        # - FLOW_UPGRADE_SMALL_VERSION："060"，升级 Redis版本。
        # - FLOW_UPGRADE_PROXY_VERSION："061"，升级 Proxy 版本。
        # - FLOW_MODIFY_INSTANCE_NETWORK： "062"，实例修改网络。
        # - FLOW_MIGRATE_PROXY_NODE："063"，迁移proxy节点。
        # - FLOW_MIGRATION_INSTANCE_ZONE："066"，实例可用区迁移中。
        # - FLOW_UPGRADE_INSTANCE_CACHE_AND_PROXY： "067"，实例版本升级中。
        # - FLOW_MODIFY_PROXY_NUM："069"，加（减）Proxy 节点。
        # - FLOW_MODIFYBACKUPMOD："070"，变更实例备份模式。
        # @type TaskTypes: Array
        # @param BeginTime: 任务执行的起始时间，格式如：2021-12-30 00:00:00，支持查询近30天内数据。
        # @type BeginTime: String
        # @param EndTime: 任务运行的终止时间。格式如：2021-12-30 20:59:35，支持查询近30天内数据。
        # @type EndTime: String
        # @param TaskStatus: 该参数为内部使用，请忽略。
        # @type TaskStatus: Array
        # @param Result: 任务执行状态。
        # - 0：任务初始化。
        # - 1：执行中。
        # - 2：完成。
        # - 4：失败。
        # @type Result: Array
        # @param OperatorUin: 该字段已废弃，使用OperateUin代替，请忽略。
        # @type OperatorUin: Array
        # @param OperateUin: 操作者账号 ID，UIN。
        # @type OperateUin: Array

        attr_accessor :InstanceId, :InstanceName, :Limit, :Offset, :ProjectIds, :TaskTypes, :BeginTime, :EndTime, :TaskStatus, :Result, :OperatorUin, :OperateUin
        extend Gem::Deprecate
        deprecate :ProjectIds, :none, 2026, 12
        deprecate :ProjectIds=, :none, 2026, 12
        deprecate :OperatorUin, :none, 2026, 12
        deprecate :OperatorUin=, :none, 2026, 12

        def initialize(instanceid=nil, instancename=nil, limit=nil, offset=nil, projectids=nil, tasktypes=nil, begintime=nil, endtime=nil, taskstatus=nil, result=nil, operatoruin=nil, operateuin=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Limit = limit
          @Offset = offset
          @ProjectIds = projectids
          @TaskTypes = tasktypes
          @BeginTime = begintime
          @EndTime = endtime
          @TaskStatus = taskstatus
          @Result = result
          @OperatorUin = operatoruin
          @OperateUin = operateuin
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @ProjectIds = params['ProjectIds']
          @TaskTypes = params['TaskTypes']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @TaskStatus = params['TaskStatus']
          @Result = params['Result']
          @OperatorUin = params['OperatorUin']
          @OperateUin = params['OperateUin']
        end
      end

      # DescribeTaskList返回参数结构体
      class DescribeTaskListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 任务总数。
        # @type TotalCount: Integer
        # @param Tasks: 任务详细信息。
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
              taskinfodetail_tmp = TaskInfoDetail.new
              taskinfodetail_tmp.deserialize(i)
              @Tasks << taskinfodetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTendisSlowLog请求参数结构体
      class DescribeTendisSlowLogRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Tendis控制台](https://console.cloud.tencent.com/tendis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param BeginTime: 开始时间：2019-09-08 12:12:41，查询时间最大跨度30天。
        # @type BeginTime: String
        # @param EndTime: 结束时间：2019-09-09 12:12:41，查询时间最大跨度30天。
        # @type EndTime: String
        # @param MinQueryTime: 慢查询阈值，取值为大于0的正整数，单位：毫秒。
        # @type MinQueryTime: Integer
        # @param Limit: 页面大小。默认为20，最小为1，最大为100。
        # @type Limit: Integer
        # @param Offset: 分页偏移量。默认为0，取值为 Limit 整数倍，计算公式：offset=limit*(页码-1)。
        # @type Offset: Integer

        attr_accessor :InstanceId, :BeginTime, :EndTime, :MinQueryTime, :Limit, :Offset

        def initialize(instanceid=nil, begintime=nil, endtime=nil, minquerytime=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @BeginTime = begintime
          @EndTime = endtime
          @MinQueryTime = minquerytime
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @MinQueryTime = params['MinQueryTime']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeTendisSlowLog返回参数结构体
      class DescribeTendisSlowLogResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 慢查询总数
        # @type TotalCount: Integer
        # @param TendisSlowLogDetail: 慢查询详情，注意：TotalCount大于1W，即慢日志超过1万条，不支持返回日志详情，返回数据为空。 建议缩小BeginTime和EndTime的时间间隔，多次查询。
        # @type TendisSlowLogDetail: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TendisSlowLogDetail, :RequestId

        def initialize(totalcount=nil, tendisslowlogdetail=nil, requestid=nil)
          @TotalCount = totalcount
          @TendisSlowLogDetail = tendisslowlogdetail
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['TendisSlowLogDetail'].nil?
            @TendisSlowLogDetail = []
            params['TendisSlowLogDetail'].each do |i|
              tendisslowlogdetail_tmp = TendisSlowLogDetail.new
              tendisslowlogdetail_tmp.deserialize(i)
              @TendisSlowLogDetail << tendisslowlogdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DestroyPostpaidInstance请求参数结构体
      class DestroyPostpaidInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制按量计费的实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DestroyPostpaidInstance返回参数结构体
      class DestroyPostpaidInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务Id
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

      # DestroyPrepaidInstance请求参数结构体
      class DestroyPrepaidInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DestroyPrepaidInstance返回参数结构体
      class DestroyPrepaidInstanceResponse < TencentCloud::Common::AbstractModel
        # @param DealId: 订单Id
        # @type DealId: String
        # @param DealName: 订单号。
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealId, :DealName, :RequestId
        extend Gem::Deprecate
        deprecate :DealId, :none, 2026, 12
        deprecate :DealId=, :none, 2026, 12

        def initialize(dealid=nil, dealname=nil, requestid=nil)
          @DealId = dealid
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @DealId = params['DealId']
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # DisableReplicaReadonly请求参数结构体
      class DisableReplicaReadonlyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DisableReplicaReadonly返回参数结构体
      class DisableReplicaReadonlyResponse < TencentCloud::Common::AbstractModel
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

      # DisassociateSecurityGroups请求参数结构体
      class DisassociateSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param Product: 数据库引擎名称，本接口取值：redis。
        # @type Product: String
        # @param SecurityGroupId: 安全组 ID，请通过接口[DescribeInstanceSecurityGroup](https://cloud.tencent.com/document/product/239/34447)的返回参数InstanceSecurityGroupsDetail 的子参数**SecurityGroupId**获取。
        # @type SecurityGroupId: String
        # @param InstanceIds: 实例ID列表，一个或者多个实例 ID 组成的数组。请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceIds: Array

        attr_accessor :Product, :SecurityGroupId, :InstanceIds

        def initialize(product=nil, securitygroupid=nil, instanceids=nil)
          @Product = product
          @SecurityGroupId = securitygroupid
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @Product = params['Product']
          @SecurityGroupId = params['SecurityGroupId']
          @InstanceIds = params['InstanceIds']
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

      # EnableReplicaReadonly请求参数结构体
      class EnableReplicaReadonlyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param ReadonlyPolicy: 只读路由策略。
        # - master：表示只读路由至主节点。
        # - replication：表示只读路由至从节点。默认值为：replication。
        # @type ReadonlyPolicy: Array

        attr_accessor :InstanceId, :ReadonlyPolicy

        def initialize(instanceid=nil, readonlypolicy=nil)
          @InstanceId = instanceid
          @ReadonlyPolicy = readonlypolicy
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ReadonlyPolicy = params['ReadonlyPolicy']
        end
      end

      # EnableReplicaReadonly返回参数结构体
      class EnableReplicaReadonlyResponse < TencentCloud::Common::AbstractModel
        # @param Status: 错误：ERROR，正确OK（已废弃）
        # @type Status: String
        # @param TaskId: 任务ID
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :TaskId, :RequestId
        extend Gem::Deprecate
        deprecate :Status, :none, 2026, 12
        deprecate :Status=, :none, 2026, 12

        def initialize(status=nil, taskid=nil, requestid=nil)
          @Status = status
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # 导出文件
      class ExportFile < TencentCloud::Common::AbstractModel
        # @param FileName: <p>文件名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileName: String
        # @param Status: <p>状态值。</p><p>枚举值：</p><ul><li>creating： 文件创建中。</li><li>success： 文件已生成。</li><li>failed： 文件生成失败。</li><li>deleted： 文件已删除。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param FileSize: <p>文件大小，单位：byte。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileSize: Integer
        # @param CreateTime: <p>文件创建时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param DownloadUrl: <p>文件下载地址。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DownloadUrl: String
        # @param ErrMsg: <p>导出文件的错误信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrMsg: String
        # @param Progress: <p>导出文件的进度。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Progress: Integer
        # @param FinishTime: <p>导出文件的完成时间。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinishTime: String
        # @param AsyncRequestId: <p>异步请求 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AsyncRequestId: Integer

        attr_accessor :FileName, :Status, :FileSize, :CreateTime, :DownloadUrl, :ErrMsg, :Progress, :FinishTime, :AsyncRequestId

        def initialize(filename=nil, status=nil, filesize=nil, createtime=nil, downloadurl=nil, errmsg=nil, progress=nil, finishtime=nil, asyncrequestid=nil)
          @FileName = filename
          @Status = status
          @FileSize = filesize
          @CreateTime = createtime
          @DownloadUrl = downloadurl
          @ErrMsg = errmsg
          @Progress = progress
          @FinishTime = finishtime
          @AsyncRequestId = asyncrequestid
        end

        def deserialize(params)
          @FileName = params['FileName']
          @Status = params['Status']
          @FileSize = params['FileSize']
          @CreateTime = params['CreateTime']
          @DownloadUrl = params['DownloadUrl']
          @ErrMsg = params['ErrMsg']
          @Progress = params['Progress']
          @FinishTime = params['FinishTime']
          @AsyncRequestId = params['AsyncRequestId']
        end
      end

      # 转换失败的实例信息
      class FailedInstance < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>失败实例ID</p>
        # @type InstanceId: String
        # @param Message: <p>失败信息</p>
        # @type Message: String

        attr_accessor :InstanceId, :Message

        def initialize(instanceid=nil, message=nil)
          @InstanceId = instanceid
          @Message = message
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Message = params['Message']
        end
      end

      # 业务侧实例过滤参数
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤字段。</p><p>枚举值：</p><ul><li>InstanceId： 实例 ID。</li><li>InstanceName： 实例名称。</li><li>TagKey： 标签键。</li><li>InstanceTags： 实例标签键值，标签key值&amp;标签value值。</li></ul>
        # @type Name: String
        # @param Values: <p>过滤字段的值。</p>
        # @type Values: Array
        # @param ExactMatch: <p>精确匹配开关。</p><ul><li>false：关闭。</li><li>true：开启。</li></ul>
        # @type ExactMatch: Boolean

        attr_accessor :Name, :Values, :ExactMatch

        def initialize(name=nil, values=nil, exactmatch=nil)
          @Name = name
          @Values = values
          @ExactMatch = exactmatch
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
          @ExactMatch = params['ExactMatch']
        end
      end

      # 复制组信息
      class Groups < TencentCloud::Common::AbstractModel
        # @param AppId: 用户 APPID。APPID是与账号ID有唯一对应关系的应用 ID，部分腾讯云产品会使用此 APPID。
        # @type AppId: Integer
        # @param RegionId: 地域ID 。
        # - 1：广州
        # - 4：上海
        # - 5：中国香港
        # - 7：上海金融
        # - 8：北京
        # - 9：新加坡
        # - 11：深圳金融
        # - 15：美西（硅谷）
        # - 16：成都
        # - 17：德国
        # - 18：韩国
        # - 19：重庆
        # - 22：美东（弗吉尼亚）
        # - 23：泰国
        # - 25：日本
        # @type RegionId: Integer
        # @param GroupId: 复制组 ID。格式如：crs-rpl-deind****。
        # @type GroupId: String
        # @param GroupName: 复制组名称。
        # @type GroupName: String
        # @param Status: 复制组状态。
        # - 37：绑定复制组中。
        # - 38：复制组重连中。
        # - 51：解绑复制组中。
        # - 52：复制组实例切主中。
        # - 53：角色变更中。
        # @type Status: Integer
        # @param InstanceCount: 复制组数量。
        # @type InstanceCount: Integer
        # @param Instances: 复制组中的实例信息。
        # @type Instances: Array
        # @param Remark: 备注信息。
        # @type Remark: String

        attr_accessor :AppId, :RegionId, :GroupId, :GroupName, :Status, :InstanceCount, :Instances, :Remark

        def initialize(appid=nil, regionid=nil, groupid=nil, groupname=nil, status=nil, instancecount=nil, instances=nil, remark=nil)
          @AppId = appid
          @RegionId = regionid
          @GroupId = groupid
          @GroupName = groupname
          @Status = status
          @InstanceCount = instancecount
          @Instances = instances
          @Remark = remark
        end

        def deserialize(params)
          @AppId = params['AppId']
          @RegionId = params['RegionId']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @Status = params['Status']
          @InstanceCount = params['InstanceCount']
          unless params['Instances'].nil?
            @Instances = []
            params['Instances'].each do |i|
              instances_tmp = Instances.new
              instances_tmp.deserialize(i)
              @Instances << instances_tmp
            end
          end
          @Remark = params['Remark']
        end
      end

      # 热Key详细信息
      class HotKeyInfo < TencentCloud::Common::AbstractModel
        # @param Key: 热 Key 的名称。
        # @type Key: String
        # @param Type: Key 类型。
        # @type Type: String
        # @param Count: 某段时间内热 Key 的访问次数
        # @type Count: Integer

        attr_accessor :Key, :Type, :Count

        def initialize(key=nil, type=nil, count=nil)
          @Key = key
          @Type = type
          @Count = count
        end

        def deserialize(params)
          @Key = params['Key']
          @Type = params['Type']
          @Count = params['Count']
        end
      end

      # 安全组入站规则
      class Inbound < TencentCloud::Common::AbstractModel
        # @param Action: 策略，ACCEPT或者DROP。
        # @type Action: String
        # @param AddressModule: 地址组id代表的地址集合。
        # @type AddressModule: String
        # @param CidrIp: 来源Ip或Ip段，例如192.168.0.0/16。
        # @type CidrIp: String
        # @param Desc: 描述。
        # @type Desc: String
        # @param IpProtocol: 网络协议，支持udp、tcp等。
        # @type IpProtocol: String
        # @param PortRange: 端口。
        # @type PortRange: String
        # @param ServiceModule: 服务组id代表的协议和端口集合。
        # @type ServiceModule: String
        # @param Id: 安全组id代表的地址集合。
        # @type Id: String

        attr_accessor :Action, :AddressModule, :CidrIp, :Desc, :IpProtocol, :PortRange, :ServiceModule, :Id

        def initialize(action=nil, addressmodule=nil, cidrip=nil, desc=nil, ipprotocol=nil, portrange=nil, servicemodule=nil, id=nil)
          @Action = action
          @AddressModule = addressmodule
          @CidrIp = cidrip
          @Desc = desc
          @IpProtocol = ipprotocol
          @PortRange = portrange
          @ServiceModule = servicemodule
          @Id = id
        end

        def deserialize(params)
          @Action = params['Action']
          @AddressModule = params['AddressModule']
          @CidrIp = params['CidrIp']
          @Desc = params['Desc']
          @IpProtocol = params['IpProtocol']
          @PortRange = params['PortRange']
          @ServiceModule = params['ServiceModule']
          @Id = params['Id']
        end
      end

      # InquiryPriceCreateInstance请求参数结构体
      class InquiryPriceCreateInstanceRequest < TencentCloud::Common::AbstractModel
        # @param TypeId: <p>实例类型。- 2：Redis 2.8 内存版（标准架构）。- 6：Redis 4.0 内存版（标准架构）。- 7：Redis 4.0 内存版（集群架构）。- 8：Redis 5.0 内存版（标准架构）。- 9：Redis 5.0 内存版（集群架构）。- 15：Redis 6.2 内存版（标准架构）。- 16：Redis 6.2 内存版（集群架构）。- 17：Redis 7.0 内存版（标准架构）。- 18：Redis 7.0 内存版（集群架构）。- 200:Memcached 1.6 内存版（集群架构）。</p>
        # @type TypeId: Integer
        # @param MemSize: <p>内存容量，单位为MB， 数值需为1024的整数倍，具体规格以 <a href="https://cloud.tencent.com/document/api/239/30600">查询产品售卖规格</a> 返回的规格为准。TypeId为标准架构时，MemSize是实例总内存容量；TypeId为集群架构时，MemSize是单分片内存容量。</p>
        # @type MemSize: Integer
        # @param GoodsNum: <p>实例数量，单次购买实例数量以 <a href="https://cloud.tencent.com/document/api/239/30600">查询产品售卖规格</a> 返回的规格为准。</p>
        # @type GoodsNum: Integer
        # @param Period: <p>购买时长，在创建包年包月实例的时候需要填写，按量计费实例填1即可，单位：月，取值范围 [1,2,3,4,5,6,7,8,9,10,11,12,24,36]。</p>
        # @type Period: Integer
        # @param BillingMode: <p>付费方式。- 0：按量计费。- 1：包年包月。</p>
        # @type BillingMode: Integer
        # @param ZoneId: <p>实例所属的可用区 ID，可参考<a href="https://cloud.tencent.com/document/product/239/4106">地域和可用区</a>  。<strong>说明</strong>：请在 <strong>ZoneId</strong> 与 <strong>ZoneName</strong> 中至少指定一个参数。</p>
        # @type ZoneId: Integer
        # @param RedisShardNum: <p>实例分片数量。- 标准架构需要配置分片数量为1。- 集群架构分片数量支持设置为1、3、5、8、12、16、24、32、40、48、64、80、96、128。</p>
        # @type RedisShardNum: Integer
        # @param RedisReplicasNum: <p>实例副本数量。取值范围为：1、2、3、4、5。</p>
        # @type RedisReplicasNum: Integer
        # @param ReplicasReadonly: <p>是否支持副本只读。Redis2.8标准架构、CKV标准架构无需填写。- true：无需支持副本只读。- false：需支持。</p>
        # @type ReplicasReadonly: Boolean
        # @param ZoneName: <p>实例所属的可用区名称，可参考<a href="https://cloud.tencent.com/document/product/239/4106">地域和可用区</a>  。<strong>说明</strong>：请在 <strong>ZoneId</strong> 与 <strong>ZoneName</strong> 中至少指定一个参数。</p>
        # @type ZoneName: String
        # @param ProductVersion: <p>部署方式。- local：本地盘版，默认为 local。- cloud：云盘版。- cdc：独享集群版。</p>
        # @type ProductVersion: String

        attr_accessor :TypeId, :MemSize, :GoodsNum, :Period, :BillingMode, :ZoneId, :RedisShardNum, :RedisReplicasNum, :ReplicasReadonly, :ZoneName, :ProductVersion

        def initialize(typeid=nil, memsize=nil, goodsnum=nil, period=nil, billingmode=nil, zoneid=nil, redisshardnum=nil, redisreplicasnum=nil, replicasreadonly=nil, zonename=nil, productversion=nil)
          @TypeId = typeid
          @MemSize = memsize
          @GoodsNum = goodsnum
          @Period = period
          @BillingMode = billingmode
          @ZoneId = zoneid
          @RedisShardNum = redisshardnum
          @RedisReplicasNum = redisreplicasnum
          @ReplicasReadonly = replicasreadonly
          @ZoneName = zonename
          @ProductVersion = productversion
        end

        def deserialize(params)
          @TypeId = params['TypeId']
          @MemSize = params['MemSize']
          @GoodsNum = params['GoodsNum']
          @Period = params['Period']
          @BillingMode = params['BillingMode']
          @ZoneId = params['ZoneId']
          @RedisShardNum = params['RedisShardNum']
          @RedisReplicasNum = params['RedisReplicasNum']
          @ReplicasReadonly = params['ReplicasReadonly']
          @ZoneName = params['ZoneName']
          @ProductVersion = params['ProductVersion']
        end
      end

      # InquiryPriceCreateInstance返回参数结构体
      class InquiryPriceCreateInstanceResponse < TencentCloud::Common::AbstractModel
        # @param Price: <p>折扣后价格</p>
        # @type Price: Float
        # @param HighPrecisionPrice: <p>高精度折扣后价格</p>
        # @type HighPrecisionPrice: Float
        # @param OriginalPrice: <p>原价</p>
        # @type OriginalPrice: Float
        # @param HighPrecisionOriginalPrice: <p>高精度原价</p>
        # @type HighPrecisionOriginalPrice: Float
        # @param Currency: <p>币种</p>
        # @type Currency: String
        # @param AmountUnit: <p>价格金额单位</p><ul><li>pent: 分</li><li>microPent: 微分</li></ul>
        # @type AmountUnit: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Price, :HighPrecisionPrice, :OriginalPrice, :HighPrecisionOriginalPrice, :Currency, :AmountUnit, :RequestId

        def initialize(price=nil, highprecisionprice=nil, originalprice=nil, highprecisionoriginalprice=nil, currency=nil, amountunit=nil, requestid=nil)
          @Price = price
          @HighPrecisionPrice = highprecisionprice
          @OriginalPrice = originalprice
          @HighPrecisionOriginalPrice = highprecisionoriginalprice
          @Currency = currency
          @AmountUnit = amountunit
          @RequestId = requestid
        end

        def deserialize(params)
          @Price = params['Price']
          @HighPrecisionPrice = params['HighPrecisionPrice']
          @OriginalPrice = params['OriginalPrice']
          @HighPrecisionOriginalPrice = params['HighPrecisionOriginalPrice']
          @Currency = params['Currency']
          @AmountUnit = params['AmountUnit']
          @RequestId = params['RequestId']
        end
      end

      # InquiryPriceRenewInstance请求参数结构体
      class InquiryPriceRenewInstanceRequest < TencentCloud::Common::AbstractModel
        # @param Period: <p>包年包月实例的购买时长。- 单位：月。- 取值范围 [1,2,3,4,5,6,7,8,9,10,11,12,24,36]。</p>
        # @type Period: Integer
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录 <a href="https://console.cloud.tencent.com/redis">Redis 控制台</a>在实例列表复制包年包月实例 ID。</p>
        # @type InstanceId: String

        attr_accessor :Period, :InstanceId

        def initialize(period=nil, instanceid=nil)
          @Period = period
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Period = params['Period']
          @InstanceId = params['InstanceId']
        end
      end

      # InquiryPriceRenewInstance返回参数结构体
      class InquiryPriceRenewInstanceResponse < TencentCloud::Common::AbstractModel
        # @param Price: <p>折扣后价格</p>
        # @type Price: Float
        # @param HighPrecisionPrice: <p>高精度折扣后价格</p>
        # @type HighPrecisionPrice: Float
        # @param OriginalPrice: <p>原价</p>
        # @type OriginalPrice: Float
        # @param HighPrecisionOriginalPrice: <p>高精度原价</p>
        # @type HighPrecisionOriginalPrice: Float
        # @param Currency: <p>币种</p>
        # @type Currency: String
        # @param AmountUnit: <p>价格金额单位</p><ul><li>pent: 分</li><li>microPent: 微分</li></ul>
        # @type AmountUnit: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Price, :HighPrecisionPrice, :OriginalPrice, :HighPrecisionOriginalPrice, :Currency, :AmountUnit, :RequestId

        def initialize(price=nil, highprecisionprice=nil, originalprice=nil, highprecisionoriginalprice=nil, currency=nil, amountunit=nil, requestid=nil)
          @Price = price
          @HighPrecisionPrice = highprecisionprice
          @OriginalPrice = originalprice
          @HighPrecisionOriginalPrice = highprecisionoriginalprice
          @Currency = currency
          @AmountUnit = amountunit
          @RequestId = requestid
        end

        def deserialize(params)
          @Price = params['Price']
          @HighPrecisionPrice = params['HighPrecisionPrice']
          @OriginalPrice = params['OriginalPrice']
          @HighPrecisionOriginalPrice = params['HighPrecisionOriginalPrice']
          @Currency = params['Currency']
          @AmountUnit = params['AmountUnit']
          @RequestId = params['RequestId']
        end
      end

      # InquiryPriceUpgradeInstance请求参数结构体
      class InquiryPriceUpgradeInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID，请登录<a href="https://console.cloud.tencent.com/redis/instance/list">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param MemSize: <p>分片大小，单位：MB。</p>
        # @type MemSize: Integer
        # @param RedisShardNum: <p>分片数量。- 实例为标准架构，RedisShardNum 默认为1。- Redis 2.8主从版、CKV主从版和 Redis 2.8单机版不需要填写。</p>
        # @type RedisShardNum: Integer
        # @param RedisReplicasNum: <p>副本数量，Redis2.8主从版、CKV主从版和Redis2.8单机版不需要填写。</p>
        # @type RedisReplicasNum: Integer

        attr_accessor :InstanceId, :MemSize, :RedisShardNum, :RedisReplicasNum

        def initialize(instanceid=nil, memsize=nil, redisshardnum=nil, redisreplicasnum=nil)
          @InstanceId = instanceid
          @MemSize = memsize
          @RedisShardNum = redisshardnum
          @RedisReplicasNum = redisreplicasnum
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @MemSize = params['MemSize']
          @RedisShardNum = params['RedisShardNum']
          @RedisReplicasNum = params['RedisReplicasNum']
        end
      end

      # InquiryPriceUpgradeInstance返回参数结构体
      class InquiryPriceUpgradeInstanceResponse < TencentCloud::Common::AbstractModel
        # @param Price: <p>折扣后价格</p>
        # @type Price: Float
        # @param HighPrecisionPrice: <p>高精度折扣后价格</p>
        # @type HighPrecisionPrice: Float
        # @param OriginalPrice: <p>原价</p>
        # @type OriginalPrice: Float
        # @param HighPrecisionOriginalPrice: <p>高精度原价</p>
        # @type HighPrecisionOriginalPrice: Float
        # @param Currency: <p>币种</p>
        # @type Currency: String
        # @param AmountUnit: <p>价格金额单位</p><ul><li>pent: 分</li><li>microPent: 微分</li></ul>
        # @type AmountUnit: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Price, :HighPrecisionPrice, :OriginalPrice, :HighPrecisionOriginalPrice, :Currency, :AmountUnit, :RequestId

        def initialize(price=nil, highprecisionprice=nil, originalprice=nil, highprecisionoriginalprice=nil, currency=nil, amountunit=nil, requestid=nil)
          @Price = price
          @HighPrecisionPrice = highprecisionprice
          @OriginalPrice = originalprice
          @HighPrecisionOriginalPrice = highprecisionoriginalprice
          @Currency = currency
          @AmountUnit = amountunit
          @RequestId = requestid
        end

        def deserialize(params)
          @Price = params['Price']
          @HighPrecisionPrice = params['HighPrecisionPrice']
          @OriginalPrice = params['OriginalPrice']
          @HighPrecisionOriginalPrice = params['HighPrecisionOriginalPrice']
          @Currency = params['Currency']
          @AmountUnit = params['AmountUnit']
          @RequestId = params['RequestId']
        end
      end

      # 实例节点类型
      class InstanceClusterNode < TencentCloud::Common::AbstractModel
        # @param Name: 节点组名称。
        # @type Name: String
        # @param RunId: 实例运行时节点 ID。
        # @type RunId: String
        # @param Role: 集群角色。
        # - 0：master。
        # - 1：slave。
        # @type Role: Integer
        # @param Status: 节点状态。
        # - 0：readwrite,。
        # - 1：read。
        # - 2：backup。
        # @type Status: Integer
        # @param Connected: 服务状态。
        # 0-down。
        # 1-on
        # @type Connected: Integer
        # @param CreateTime: 节点创建时间。
        # @type CreateTime: String
        # @param DownTime: 节点下线时间。
        # @type DownTime: String
        # @param Slots: 节点 Slot 分布区间。
        # @type Slots: String
        # @param Keys: 节点 Key分布。
        # @type Keys: Integer
        # @param Qps: 节点 QPS。分片节点每秒执行次数。单位：次/秒。
        # @type Qps: Integer
        # @param QpsSlope: 节点 QPS 倾斜度。
        # @type QpsSlope: Float
        # @param Storage: 节点存储。
        # @type Storage: Integer
        # @param StorageSlope: 节点存储倾斜度。
        # @type StorageSlope: Float

        attr_accessor :Name, :RunId, :Role, :Status, :Connected, :CreateTime, :DownTime, :Slots, :Keys, :Qps, :QpsSlope, :Storage, :StorageSlope

        def initialize(name=nil, runid=nil, role=nil, status=nil, connected=nil, createtime=nil, downtime=nil, slots=nil, keys=nil, qps=nil, qpsslope=nil, storage=nil, storageslope=nil)
          @Name = name
          @RunId = runid
          @Role = role
          @Status = status
          @Connected = connected
          @CreateTime = createtime
          @DownTime = downtime
          @Slots = slots
          @Keys = keys
          @Qps = qps
          @QpsSlope = qpsslope
          @Storage = storage
          @StorageSlope = storageslope
        end

        def deserialize(params)
          @Name = params['Name']
          @RunId = params['RunId']
          @Role = params['Role']
          @Status = params['Status']
          @Connected = params['Connected']
          @CreateTime = params['CreateTime']
          @DownTime = params['DownTime']
          @Slots = params['Slots']
          @Keys = params['Keys']
          @Qps = params['Qps']
          @QpsSlope = params['QpsSlope']
          @Storage = params['Storage']
          @StorageSlope = params['StorageSlope']
        end
      end

      # 实例分片列表信息
      class InstanceClusterShard < TencentCloud::Common::AbstractModel
        # @param ShardName: 分片节点名称。
        # @type ShardName: String
        # @param ShardId: 分片节点序号。
        # @type ShardId: String
        # @param Role: 分片节点的角色。
        # - 0：主节点。
        # - 1：副本节点。
        # @type Role: Integer
        # @param Keys: Key数量。
        # @type Keys: Integer
        # @param Slots: Slot信息。
        # @type Slots: String
        # @param Storage: 已使用容量。
        # @type Storage: Integer
        # @param StorageSlope: 容量倾斜率。
        # @type StorageSlope: Float
        # @param Runid: 该字段因拼写不规范问题，建议使用RunId取代。含义：实例运行时节点 ID。
        # @type Runid: String
        # @param RunId: 实例运行时节点 ID。
        # @type RunId: String
        # @param Connected: 服务状态。
        # - 0：down。
        # - 1：on。
        # @type Connected: Integer
        # @param ZoneId: 可用区信息。
        # @type ZoneId: String
        # @param ReplicasNodeId: 节点组 ID。
        # @type ReplicasNodeId: Integer

        attr_accessor :ShardName, :ShardId, :Role, :Keys, :Slots, :Storage, :StorageSlope, :Runid, :RunId, :Connected, :ZoneId, :ReplicasNodeId

        def initialize(shardname=nil, shardid=nil, role=nil, keys=nil, slots=nil, storage=nil, storageslope=nil, runid=nil, runid=nil, connected=nil, zoneid=nil, replicasnodeid=nil)
          @ShardName = shardname
          @ShardId = shardid
          @Role = role
          @Keys = keys
          @Slots = slots
          @Storage = storage
          @StorageSlope = storageslope
          @Runid = runid
          @RunId = runid
          @Connected = connected
          @ZoneId = zoneid
          @ReplicasNodeId = replicasnodeid
        end

        def deserialize(params)
          @ShardName = params['ShardName']
          @ShardId = params['ShardId']
          @Role = params['Role']
          @Keys = params['Keys']
          @Slots = params['Slots']
          @Storage = params['Storage']
          @StorageSlope = params['StorageSlope']
          @Runid = params['Runid']
          @RunId = params['RunId']
          @Connected = params['Connected']
          @ZoneId = params['ZoneId']
          @ReplicasNodeId = params['ReplicasNodeId']
        end
      end

      # 实例枚举类型参数描述
      class InstanceEnumParam < TencentCloud::Common::AbstractModel
        # @param ParamName: <p>参数名称。</p>
        # @type ParamName: String
        # @param ValueType: <p>参数类型，例如：Enum。</p>
        # @type ValueType: String
        # @param NeedRestart: <p>参数值修改后是否需要重启。</p><ul><li>true：需要。</li><li>false：不需要。</li></ul>
        # @type NeedRestart: String
        # @param DefaultValue: <p>参数默认值。</p>
        # @type DefaultValue: String
        # @param CurrentValue: <p>参数当前运行值。</p>
        # @type CurrentValue: String
        # @param Tips: <p>参数说明。</p>
        # @type Tips: String
        # @param EnumValue: <p>参数可取的值。</p>
        # @type EnumValue: Array
        # @param Status: <p>参数修改状态。</p><ul><li>1: 修改中。</li><li>2：修改完成。</li></ul>
        # @type Status: Integer
        # @param ParamType: <p>参数类型</p><p>枚举值：</p><ul><li>redis： cache节点支持的参数</li><li>redis-interface： 代理proxy支持的参数</li><li>tendis： tendis支持的参数</li></ul>
        # @type ParamType: String
        # @param FeatureSupported: <p>当前实例是否支持该特性</p>
        # @type FeatureSupported: Boolean
        # @param NewFeatureOnlineTime: <p>新特性上线日期</p><p>参数格式：时间格式YYYY-MM-DD</p>
        # @type NewFeatureOnlineTime: String
        # @param Pattern: <p>正则校验规则</p>
        # @type Pattern: String
        # @param InputDescription: <p>输入格式描述</p>
        # @type InputDescription: String

        attr_accessor :ParamName, :ValueType, :NeedRestart, :DefaultValue, :CurrentValue, :Tips, :EnumValue, :Status, :ParamType, :FeatureSupported, :NewFeatureOnlineTime, :Pattern, :InputDescription

        def initialize(paramname=nil, valuetype=nil, needrestart=nil, defaultvalue=nil, currentvalue=nil, tips=nil, enumvalue=nil, status=nil, paramtype=nil, featuresupported=nil, newfeatureonlinetime=nil, pattern=nil, inputdescription=nil)
          @ParamName = paramname
          @ValueType = valuetype
          @NeedRestart = needrestart
          @DefaultValue = defaultvalue
          @CurrentValue = currentvalue
          @Tips = tips
          @EnumValue = enumvalue
          @Status = status
          @ParamType = paramtype
          @FeatureSupported = featuresupported
          @NewFeatureOnlineTime = newfeatureonlinetime
          @Pattern = pattern
          @InputDescription = inputdescription
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @ValueType = params['ValueType']
          @NeedRestart = params['NeedRestart']
          @DefaultValue = params['DefaultValue']
          @CurrentValue = params['CurrentValue']
          @Tips = params['Tips']
          @EnumValue = params['EnumValue']
          @Status = params['Status']
          @ParamType = params['ParamType']
          @FeatureSupported = params['FeatureSupported']
          @NewFeatureOnlineTime = params['NewFeatureOnlineTime']
          @Pattern = params['Pattern']
          @InputDescription = params['InputDescription']
        end
      end

      # 实例信息
      class InstanceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceName: <p>实例名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceName: String
        # @param ProjectId: <p>项目ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProjectId: Integer
        # @param Status: <p>实例状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param SubStatus: <p>流程中的实例返回的子状态。</p><p>枚举值：</p><ul><li>0： 磁盘只读，</li></ul>
        # @type SubStatus: Integer
        # @param Region: <p>地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param Zone: <p>区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String
        # @param DegradeStrategy: <p>降级策略，单位：毫秒，实例P99达到降级策略后，审计数据自动丢弃，优先保障业务的可用性,默认值：500毫秒，范围值：300-1000毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DegradeStrategy: Integer
        # @param InstanceTags: <p>标签信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceTags: Array
        # @param Type: <p>架构版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer

        attr_accessor :InstanceName, :ProjectId, :Status, :SubStatus, :Region, :Zone, :DegradeStrategy, :InstanceTags, :Type

        def initialize(instancename=nil, projectid=nil, status=nil, substatus=nil, region=nil, zone=nil, degradestrategy=nil, instancetags=nil, type=nil)
          @InstanceName = instancename
          @ProjectId = projectid
          @Status = status
          @SubStatus = substatus
          @Region = region
          @Zone = zone
          @DegradeStrategy = degradestrategy
          @InstanceTags = instancetags
          @Type = type
        end

        def deserialize(params)
          @InstanceName = params['InstanceName']
          @ProjectId = params['ProjectId']
          @Status = params['Status']
          @SubStatus = params['SubStatus']
          @Region = params['Region']
          @Zone = params['Zone']
          @DegradeStrategy = params['DegradeStrategy']
          unless params['InstanceTags'].nil?
            @InstanceTags = []
            params['InstanceTags'].each do |i|
              instancetaginfo_tmp = InstanceTagInfo.new
              instancetaginfo_tmp.deserialize(i)
              @InstanceTags << instancetaginfo_tmp
            end
          end
          @Type = params['Type']
        end
      end

      # 实例整型参数描述
      class InstanceIntegerParam < TencentCloud::Common::AbstractModel
        # @param ParamName: <p>参数名</p>
        # @type ParamName: String
        # @param ValueType: <p>参数类型：integer</p>
        # @type ValueType: String
        # @param NeedRestart: <p>修改后是否需要重启：true，false</p>
        # @type NeedRestart: String
        # @param DefaultValue: <p>参数默认值</p>
        # @type DefaultValue: String
        # @param CurrentValue: <p>当前运行参数值</p>
        # @type CurrentValue: String
        # @param Tips: <p>参数说明</p>
        # @type Tips: String
        # @param Min: <p>参数最小值</p>
        # @type Min: String
        # @param Max: <p>参数最大值</p>
        # @type Max: String
        # @param Status: <p>参数状态, 1: 修改中， 2：修改完成</p>
        # @type Status: Integer
        # @param Unit: <p>参数单位</p>
        # @type Unit: String
        # @param ParamType: <p>参数类型</p><p>枚举值：</p><ul><li>redis： cache节点支持的参数</li><li>redis-interface： 代理proxy支持的参数</li><li>tendis：  tendis支持的参数</li></ul>
        # @type ParamType: String
        # @param FeatureSupported: <p>当前实例是否支持该特性</p>
        # @type FeatureSupported: Boolean
        # @param NewFeatureOnlineTime: <p>新特性上线日期</p><p>参数格式：时间格式YYYY-MM-DD</p>
        # @type NewFeatureOnlineTime: String
        # @param Pattern: <p>正则校验规则</p>
        # @type Pattern: String
        # @param InputDescription: <p>输入格式描述</p>
        # @type InputDescription: String

        attr_accessor :ParamName, :ValueType, :NeedRestart, :DefaultValue, :CurrentValue, :Tips, :Min, :Max, :Status, :Unit, :ParamType, :FeatureSupported, :NewFeatureOnlineTime, :Pattern, :InputDescription

        def initialize(paramname=nil, valuetype=nil, needrestart=nil, defaultvalue=nil, currentvalue=nil, tips=nil, min=nil, max=nil, status=nil, unit=nil, paramtype=nil, featuresupported=nil, newfeatureonlinetime=nil, pattern=nil, inputdescription=nil)
          @ParamName = paramname
          @ValueType = valuetype
          @NeedRestart = needrestart
          @DefaultValue = defaultvalue
          @CurrentValue = currentvalue
          @Tips = tips
          @Min = min
          @Max = max
          @Status = status
          @Unit = unit
          @ParamType = paramtype
          @FeatureSupported = featuresupported
          @NewFeatureOnlineTime = newfeatureonlinetime
          @Pattern = pattern
          @InputDescription = inputdescription
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @ValueType = params['ValueType']
          @NeedRestart = params['NeedRestart']
          @DefaultValue = params['DefaultValue']
          @CurrentValue = params['CurrentValue']
          @Tips = params['Tips']
          @Min = params['Min']
          @Max = params['Max']
          @Status = params['Status']
          @Unit = params['Unit']
          @ParamType = params['ParamType']
          @FeatureSupported = params['FeatureSupported']
          @NewFeatureOnlineTime = params['NewFeatureOnlineTime']
          @Pattern = params['Pattern']
          @InputDescription = params['InputDescription']
        end
      end

      # 实例多选项类型参数描述
      class InstanceMultiParam < TencentCloud::Common::AbstractModel
        # @param ParamName: <p>参数名称。</p>
        # @type ParamName: String
        # @param ValueType: <p>参数类型。例如：multi。</p>
        # @type ValueType: String
        # @param NeedRestart: <p>参数修改后是否需要重启。</p><ul><li>true：需要。</li><li>false：不需要。</li></ul>
        # @type NeedRestart: String
        # @param DefaultValue: <p>参数默认值。</p>
        # @type DefaultValue: String
        # @param CurrentValue: <p>当前运行参数值。</p>
        # @type CurrentValue: String
        # @param Tips: <p>参数说明。</p>
        # @type Tips: String
        # @param EnumValue: <p>参数枚举值。</p>
        # @type EnumValue: Array
        # @param Status: <p>参数修改的状态。</p><ul><li>1：修改中。</li><li>2：修改完成。</li></ul>
        # @type Status: Integer
        # @param ParamType: <p>参数类型</p><p>枚举值：</p><ul><li>redis： cache节点支持的参数</li><li>redis-interface： 代理proxy支持的参数</li><li>tendis： tendis支持的参数</li></ul>
        # @type ParamType: String
        # @param FeatureSupported: <p>当前实例是否支持该特性</p>
        # @type FeatureSupported: Boolean
        # @param NewFeatureOnlineTime: <p>新特性上线日期</p><p>参数格式：参数格式：时间格式YYYY-MM-DD</p>
        # @type NewFeatureOnlineTime: String
        # @param Pattern: <p>正则校验规则</p>
        # @type Pattern: String
        # @param InputDescription: <p>输入格式描述</p>
        # @type InputDescription: String

        attr_accessor :ParamName, :ValueType, :NeedRestart, :DefaultValue, :CurrentValue, :Tips, :EnumValue, :Status, :ParamType, :FeatureSupported, :NewFeatureOnlineTime, :Pattern, :InputDescription

        def initialize(paramname=nil, valuetype=nil, needrestart=nil, defaultvalue=nil, currentvalue=nil, tips=nil, enumvalue=nil, status=nil, paramtype=nil, featuresupported=nil, newfeatureonlinetime=nil, pattern=nil, inputdescription=nil)
          @ParamName = paramname
          @ValueType = valuetype
          @NeedRestart = needrestart
          @DefaultValue = defaultvalue
          @CurrentValue = currentvalue
          @Tips = tips
          @EnumValue = enumvalue
          @Status = status
          @ParamType = paramtype
          @FeatureSupported = featuresupported
          @NewFeatureOnlineTime = newfeatureonlinetime
          @Pattern = pattern
          @InputDescription = inputdescription
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @ValueType = params['ValueType']
          @NeedRestart = params['NeedRestart']
          @DefaultValue = params['DefaultValue']
          @CurrentValue = params['CurrentValue']
          @Tips = params['Tips']
          @EnumValue = params['EnumValue']
          @Status = params['Status']
          @ParamType = params['ParamType']
          @FeatureSupported = params['FeatureSupported']
          @NewFeatureOnlineTime = params['NewFeatureOnlineTime']
          @Pattern = params['Pattern']
          @InputDescription = params['InputDescription']
        end
      end

      # 实例节点
      class InstanceNode < TencentCloud::Common::AbstractModel
        # @param Id: 实例 ID。
        # @type Id: Integer
        # @param InstanceClusterNode: 节点详细信息。
        # @type InstanceClusterNode: Array

        attr_accessor :Id, :InstanceClusterNode

        def initialize(id=nil, instanceclusternode=nil)
          @Id = id
          @InstanceClusterNode = instanceclusternode
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['InstanceClusterNode'].nil?
            @InstanceClusterNode = []
            params['InstanceClusterNode'].each do |i|
              instanceclusternode_tmp = InstanceClusterNode.new
              instanceclusternode_tmp.deserialize(i)
              @InstanceClusterNode << instanceclusternode_tmp
            end
          end
        end
      end

      # 实例参数
      class InstanceParam < TencentCloud::Common::AbstractModel
        # @param Key: 设置参数的名称。例如timeout。当前支持自定义的参数，请参见<a href="https://cloud.tencent.com/document/product/239/49925">参数配置</a>。
        # @type Key: String
        # @param Value: 设置参数名称对应的运行值。例如timeout对应运行值可设置为120， 单位为秒（s）。指当客户端连接闲置时间达到120 s时，将关闭连接。更多参数取值信息，请参见<a href="https://cloud.tencent.com/document/product/239/49925">参数配置</a>。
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

      # 实例参数修改历史
      class InstanceParamHistory < TencentCloud::Common::AbstractModel
        # @param ParamName: 参数名称。
        # @type ParamName: String
        # @param PreValue: 参数修改之前的值。
        # @type PreValue: String
        # @param NewValue: 参数修改之后的值。
        # @type NewValue: String
        # @param Status: 参数配置状态。
        # - 1：参数配置修改中。
        # - 2：参数配置修改成功。
        # - 3：参数配置修改失败。
        # @type Status: Integer
        # @param ModifyTime: 修改时间。
        # @type ModifyTime: String

        attr_accessor :ParamName, :PreValue, :NewValue, :Status, :ModifyTime

        def initialize(paramname=nil, prevalue=nil, newvalue=nil, status=nil, modifytime=nil)
          @ParamName = paramname
          @PreValue = prevalue
          @NewValue = newvalue
          @Status = status
          @ModifyTime = modifytime
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @PreValue = params['PreValue']
          @NewValue = params['NewValue']
          @Status = params['Status']
          @ModifyTime = params['ModifyTime']
        end
      end

      # 代理慢查询详情
      class InstanceProxySlowlogDetail < TencentCloud::Common::AbstractModel
        # @param Duration: <p>慢查询耗时时长。单位：毫秒。</p>
        # @type Duration: Integer
        # @param Client: <p>客户端地址。</p>
        # @type Client: String
        # @param Command: <p>慢查询的命令。</p>
        # @type Command: String
        # @param CommandLine: <p>慢查询详细命令行信息。</p>
        # @type CommandLine: String
        # @param ExecuteTime: <p>执行时间。</p>
        # @type ExecuteTime: String
        # @param RecvClientEnd: <p>收客户端请求时长(ms)</p>
        # @type RecvClientEnd: Integer
        # @param SendClientEnd: <p>发送客户端请求时长(ms)</p>
        # @type SendClientEnd: Integer
        # @param Node: <p>Proxy节点ID。</p>
        # @type Node: String

        attr_accessor :Duration, :Client, :Command, :CommandLine, :ExecuteTime, :RecvClientEnd, :SendClientEnd, :Node

        def initialize(duration=nil, client=nil, command=nil, commandline=nil, executetime=nil, recvclientend=nil, sendclientend=nil, node=nil)
          @Duration = duration
          @Client = client
          @Command = command
          @CommandLine = commandline
          @ExecuteTime = executetime
          @RecvClientEnd = recvclientend
          @SendClientEnd = sendclientend
          @Node = node
        end

        def deserialize(params)
          @Duration = params['Duration']
          @Client = params['Client']
          @Command = params['Command']
          @CommandLine = params['CommandLine']
          @ExecuteTime = params['ExecuteTime']
          @RecvClientEnd = params['RecvClientEnd']
          @SendClientEnd = params['SendClientEnd']
          @Node = params['Node']
        end
      end

      # 实例安全组信息
      class InstanceSecurityGroupDetail < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID。
        # @type InstanceId: String
        # @param SecurityGroupDetails: 安全组信息，包括：安全组 ID、安全组名称、安全组出入站规则。
        # @type SecurityGroupDetails: Array

        attr_accessor :InstanceId, :SecurityGroupDetails

        def initialize(instanceid=nil, securitygroupdetails=nil)
          @InstanceId = instanceid
          @SecurityGroupDetails = securitygroupdetails
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['SecurityGroupDetails'].nil?
            @SecurityGroupDetails = []
            params['SecurityGroupDetails'].each do |i|
              securitygroupdetail_tmp = SecurityGroupDetail.new
              securitygroupdetail_tmp.deserialize(i)
              @SecurityGroupDetails << securitygroupdetail_tmp
            end
          end
        end
      end

      # 实例详细信息列表。
      class InstanceSet < TencentCloud::Common::AbstractModel
        # @param InstanceName: <p>实例名称。</p>
        # @type InstanceName: String
        # @param InstanceId: <p>实例 ID。</p>
        # @type InstanceId: String
        # @param Appid: <p>用户AppId。AppId是与账号ID有唯一对应关系的应用 ID，部分腾讯云产品会使用此 AppId。</p>
        # @type Appid: Integer
        # @param ProjectId: <p>项目 ID。</p>
        # @type ProjectId: Integer
        # @param RegionId: <p>地域 ID。<ul><li>1：广州。</li><li>4：上海。</li><li>5：中国香港。</li><li>7：上海金融。</li> <li>8：北京。</li> <li>9：新加坡。</li> <li>11：深圳金融。</li> <li>15：美西（硅谷）。</li><li>16：成都。</li><li>17：法兰克福。</li><li>18：首尔。</li><li>19：重庆。</li><li>22：美东（弗吉尼亚）。</li><li>23：曼谷。</li><li>25：东京。</li></ul></p>
        # @type RegionId: Integer
        # @param ZoneId: <p>区域 ID。</p>
        # @type ZoneId: Integer
        # @param VpcId: <p>vpc网络 ID，例如75101。</p>
        # @type VpcId: Integer
        # @param SubnetId: <p>vpc网络下子网ID，如：46315。</p>
        # @type SubnetId: Integer
        # @param Status: <p>实例当前状态。<ul><li>0：待初始化。</li><li>1：实例在流程中。</li><li>2：实例运行中。</li><li>-2：实例已隔离。</li><li>-3：实例待删除。</li></ul></p>
        # @type Status: Integer
        # @param WanIp: <p>实例 VIP。</p>
        # @type WanIp: String
        # @param Port: <p>实例端口号。</p>
        # @type Port: Integer
        # @param Createtime: <p>实例创建时间。格式如：2020-01-15 10:20:00。</p>
        # @type Createtime: String
        # @param Size: <p>实例内存容量大小。单位：MB，1MB=1024KB。</p>
        # @type Size: Float
        # @param SizeUsed: <p>该字段已废弃。请使用腾讯云可观测平台API 接口 <a href="https://cloud.tencent.com/document/product/248/31014">GetMonitorData</a> 获取实例已使用的内存容量。</p>
        # @type SizeUsed: Float
        # @param Type: <p>实例类型。</p><p>枚举值：</p><ul><li>2： Redis 2.8 内存版（标准架构）。</li><li>3： CKV 3.2 内存版（标准架构）。</li><li>4： CKV 3.2 内存版（集群架构）。</li><li>5： Redis 2.8 内存版（单机）。</li><li>6： Redis 4.0 内存版（标准架构）。</li><li>7： Redis 4.0 内存版（集群架构）。</li><li>8： Redis 5.0 内存版（标准架构）。</li><li>9： Redis 5.0 内存版（集群架构）。</li><li>15： Redis 6.2 内存版（标准架构）。</li><li>16： Redis 6.2 内存版（集群架构）。</li><li>17： Redis 7.0 内存版（标准架构）。</li><li>18： Redis 7.0 内存版（集群架构）。</li><li>19： Valkey 8.0 内存版（标准架构）。</li><li>20： Valkey 8.0 内存版（集群架构）。</li><li>21： Valkey 9.0 内存版（标准架构）。</li><li>22： Valkey 9.0 内存版（集群架构）。</li><li>200： Memcached 1.6 内存版（集群架构）。</li></ul>
        # @type Type: Integer
        # @param AutoRenewFlag: <p>实例是否设置自动续费标识。<ul><li>1：设置自动续费。</li><li>0：未设置自动续费。</li></ul></p>
        # @type AutoRenewFlag: Integer
        # @param DeadlineTime: <p>包年包月计费实例到期的时间。</p>
        # @type DeadlineTime: String
        # @param Engine: <p>引擎：社区版Redis、腾讯云CKV。</p>
        # @type Engine: String
        # @param ProductType: <p>产品类型。<ul><li>standalone：标准版。</li><li>cluster ：集群版。</li></ul></p>
        # @type ProductType: String
        # @param UniqVpcId: <p>vpc网络id，例如vpc-fk33jsf43kgv。</p>
        # @type UniqVpcId: String
        # @param UniqSubnetId: <p>vpc网络下子网id，例如：subnet-fd3j6l35mm0。</p>
        # @type UniqSubnetId: String
        # @param BillingMode: <p>计费模式。<ul><li>0：按量计费。</li><li>1：包年包月。</li></ul></p>
        # @type BillingMode: Integer
        # @param InstanceTitle: <p>实例运行状态描述：如”实例运行中“。</p>
        # @type InstanceTitle: String
        # @param OfflineTime: <p>已隔离实例默认下线时间。按量计费实例隔离后默认两小时后下线，包年包月默认7天后下线。格式如：2020-02-15 10:20:00。</p>
        # @type OfflineTime: String
        # @param SubStatus: <p>流程中的实例返回的子状态。</p><ul><li>0：磁盘读写状态。</li><li>1：磁盘超限只读状态。</li></ul>
        # @type SubStatus: Integer
        # @param Tags: <p>反亲和性标签。</p>
        # @type Tags: Array
        # @param InstanceNode: <p>实例节点信息。</p>
        # @type InstanceNode: Array
        # @param RedisShardSize: <p>分片大小。</p>
        # @type RedisShardSize: Integer
        # @param RedisShardNum: <p>分片数量。</p>
        # @type RedisShardNum: Integer
        # @param RedisReplicasNum: <p>副本数量。</p>
        # @type RedisReplicasNum: Integer
        # @param PriceId: <p>计费 ID。</p>
        # @type PriceId: Integer
        # @param CloseTime: <p>实例隔离开始的时间。</p>
        # @type CloseTime: String
        # @param SlaveReadWeight: <p>从节点读取权重。</p><ul><li>0：表示关闭副本只读。</li><li>100：表示开启副本只读。</li></ul>
        # @type SlaveReadWeight: Integer
        # @param InstanceTags: <p>实例关联的标签信息。</p>
        # @type InstanceTags: Array
        # @param ProjectName: <p>项目名称。</p>
        # @type ProjectName: String
        # @param NoAuth: <p>是否为免密实例。<ul><li>true：免密实例。</li><li>false：非免密实例。</li></ul></p>
        # @type NoAuth: Boolean
        # @param ClientLimit: <p>客户端连接数。</p>
        # @type ClientLimit: Integer
        # @param DtsStatus: <p>DTS状态（内部参数，用户可忽略）。</p>
        # @type DtsStatus: Integer
        # @param NetLimit: <p>分片带宽上限，单位MB。</p>
        # @type NetLimit: Integer
        # @param PasswordFree: <p>免密实例标识（内部参数，用户可忽略）。</p>
        # @type PasswordFree: Integer
        # @param Vip6: <p>该参数存在命名不规范问题，建议用参数IPv6取代。内部参数，用户可忽略。</p>
        # @type Vip6: String
        # @param IPv6: <p>内部参数，用户可忽略。</p>
        # @type IPv6: String
        # @param ReadOnly: <p>实例只读标识（内部参数，用户可忽略）。</p>
        # @type ReadOnly: Integer
        # @param RemainBandwidthDuration: <p>内部参数，用户可忽略。</p>
        # @type RemainBandwidthDuration: String
        # @param DiskSize: <p>Redis实例请忽略该参数。</p>
        # @type DiskSize: Integer
        # @param MonitorVersion: <p>监控版本。<ul><li>1m：1分钟粒度监控。目前该监控粒度已下线，具体信息，请参见<a href="https://cloud.tencent.com/document/product/239/80653">云数据库 Redis 1分钟粒度下线公告</a>。</li><li>5s：5秒粒度监控。</li></ul></p>
        # @type MonitorVersion: String
        # @param ClientLimitMin: <p>客户端最大连接数可设置的最小值。</p>
        # @type ClientLimitMin: Integer
        # @param ClientLimitMax: <p>客户端最大连接数可设置的最大值。</p>
        # @type ClientLimitMax: Integer
        # @param NodeSet: <p>实例的节点详细信息。<br>只有多可用区实例会返回。</p>
        # @type NodeSet: Array
        # @param Region: <p>实例所在的地域信息，比如ap-guangzhou。</p>
        # @type Region: String
        # @param WanAddress: <p>外网地址。</p>
        # @type WanAddress: String
        # @param PolarisServer: <p>北极星服务地址，内部使用。</p>
        # @type PolarisServer: String
        # @param RedisClusterId: <p>CDC Redis集群ID。</p>
        # @type RedisClusterId: String
        # @param DedicatedClusterId: <p>CDC 集群ID。</p>
        # @type DedicatedClusterId: String
        # @param ProductVersion: <p>实例的部署类型。</p><p>枚举值：</p><ul><li>local： 通用 I 型。</li><li>localv2： 通用 II 型。</li><li>cdc： 独享集群型。</li></ul>
        # @type ProductVersion: String
        # @param CurrentProxyVersion: <p>实例当前Proxy版本。</p>
        # @type CurrentProxyVersion: String
        # @param CurrentRedisVersion: <p>实例当前Cache小版本。如果实例加入全球复制组，显示全球复制的内核版本。</p>
        # @type CurrentRedisVersion: String
        # @param UpgradeProxyVersion: <p>实例可升级Proxy版本。</p>
        # @type UpgradeProxyVersion: String
        # @param UpgradeRedisVersion: <p>实例可升级Cache小版本。</p>
        # @type UpgradeRedisVersion: String
        # @param BackupMode: <p>备份模式。</p><ul><li>SecondLevelBackup：秒级备份。</li><li>NormalLevelBackup：普通备份。</li></ul>
        # @type BackupMode: String
        # @param DeleteProtectionSwitch: <p>实例销毁保护开关。</p><ul><li>0：关闭。</li><li>1：开启。</li></ul>
        # @type DeleteProtectionSwitch: Integer

        attr_accessor :InstanceName, :InstanceId, :Appid, :ProjectId, :RegionId, :ZoneId, :VpcId, :SubnetId, :Status, :WanIp, :Port, :Createtime, :Size, :SizeUsed, :Type, :AutoRenewFlag, :DeadlineTime, :Engine, :ProductType, :UniqVpcId, :UniqSubnetId, :BillingMode, :InstanceTitle, :OfflineTime, :SubStatus, :Tags, :InstanceNode, :RedisShardSize, :RedisShardNum, :RedisReplicasNum, :PriceId, :CloseTime, :SlaveReadWeight, :InstanceTags, :ProjectName, :NoAuth, :ClientLimit, :DtsStatus, :NetLimit, :PasswordFree, :Vip6, :IPv6, :ReadOnly, :RemainBandwidthDuration, :DiskSize, :MonitorVersion, :ClientLimitMin, :ClientLimitMax, :NodeSet, :Region, :WanAddress, :PolarisServer, :RedisClusterId, :DedicatedClusterId, :ProductVersion, :CurrentProxyVersion, :CurrentRedisVersion, :UpgradeProxyVersion, :UpgradeRedisVersion, :BackupMode, :DeleteProtectionSwitch
        extend Gem::Deprecate
        deprecate :SizeUsed, :none, 2026, 12
        deprecate :SizeUsed=, :none, 2026, 12

        def initialize(instancename=nil, instanceid=nil, appid=nil, projectid=nil, regionid=nil, zoneid=nil, vpcid=nil, subnetid=nil, status=nil, wanip=nil, port=nil, createtime=nil, size=nil, sizeused=nil, type=nil, autorenewflag=nil, deadlinetime=nil, engine=nil, producttype=nil, uniqvpcid=nil, uniqsubnetid=nil, billingmode=nil, instancetitle=nil, offlinetime=nil, substatus=nil, tags=nil, instancenode=nil, redisshardsize=nil, redisshardnum=nil, redisreplicasnum=nil, priceid=nil, closetime=nil, slavereadweight=nil, instancetags=nil, projectname=nil, noauth=nil, clientlimit=nil, dtsstatus=nil, netlimit=nil, passwordfree=nil, vip6=nil, ipv6=nil, readonly=nil, remainbandwidthduration=nil, disksize=nil, monitorversion=nil, clientlimitmin=nil, clientlimitmax=nil, nodeset=nil, region=nil, wanaddress=nil, polarisserver=nil, redisclusterid=nil, dedicatedclusterid=nil, productversion=nil, currentproxyversion=nil, currentredisversion=nil, upgradeproxyversion=nil, upgraderedisversion=nil, backupmode=nil, deleteprotectionswitch=nil)
          @InstanceName = instancename
          @InstanceId = instanceid
          @Appid = appid
          @ProjectId = projectid
          @RegionId = regionid
          @ZoneId = zoneid
          @VpcId = vpcid
          @SubnetId = subnetid
          @Status = status
          @WanIp = wanip
          @Port = port
          @Createtime = createtime
          @Size = size
          @SizeUsed = sizeused
          @Type = type
          @AutoRenewFlag = autorenewflag
          @DeadlineTime = deadlinetime
          @Engine = engine
          @ProductType = producttype
          @UniqVpcId = uniqvpcid
          @UniqSubnetId = uniqsubnetid
          @BillingMode = billingmode
          @InstanceTitle = instancetitle
          @OfflineTime = offlinetime
          @SubStatus = substatus
          @Tags = tags
          @InstanceNode = instancenode
          @RedisShardSize = redisshardsize
          @RedisShardNum = redisshardnum
          @RedisReplicasNum = redisreplicasnum
          @PriceId = priceid
          @CloseTime = closetime
          @SlaveReadWeight = slavereadweight
          @InstanceTags = instancetags
          @ProjectName = projectname
          @NoAuth = noauth
          @ClientLimit = clientlimit
          @DtsStatus = dtsstatus
          @NetLimit = netlimit
          @PasswordFree = passwordfree
          @Vip6 = vip6
          @IPv6 = ipv6
          @ReadOnly = readonly
          @RemainBandwidthDuration = remainbandwidthduration
          @DiskSize = disksize
          @MonitorVersion = monitorversion
          @ClientLimitMin = clientlimitmin
          @ClientLimitMax = clientlimitmax
          @NodeSet = nodeset
          @Region = region
          @WanAddress = wanaddress
          @PolarisServer = polarisserver
          @RedisClusterId = redisclusterid
          @DedicatedClusterId = dedicatedclusterid
          @ProductVersion = productversion
          @CurrentProxyVersion = currentproxyversion
          @CurrentRedisVersion = currentredisversion
          @UpgradeProxyVersion = upgradeproxyversion
          @UpgradeRedisVersion = upgraderedisversion
          @BackupMode = backupmode
          @DeleteProtectionSwitch = deleteprotectionswitch
        end

        def deserialize(params)
          @InstanceName = params['InstanceName']
          @InstanceId = params['InstanceId']
          @Appid = params['Appid']
          @ProjectId = params['ProjectId']
          @RegionId = params['RegionId']
          @ZoneId = params['ZoneId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Status = params['Status']
          @WanIp = params['WanIp']
          @Port = params['Port']
          @Createtime = params['Createtime']
          @Size = params['Size']
          @SizeUsed = params['SizeUsed']
          @Type = params['Type']
          @AutoRenewFlag = params['AutoRenewFlag']
          @DeadlineTime = params['DeadlineTime']
          @Engine = params['Engine']
          @ProductType = params['ProductType']
          @UniqVpcId = params['UniqVpcId']
          @UniqSubnetId = params['UniqSubnetId']
          @BillingMode = params['BillingMode']
          @InstanceTitle = params['InstanceTitle']
          @OfflineTime = params['OfflineTime']
          @SubStatus = params['SubStatus']
          @Tags = params['Tags']
          unless params['InstanceNode'].nil?
            @InstanceNode = []
            params['InstanceNode'].each do |i|
              instancenode_tmp = InstanceNode.new
              instancenode_tmp.deserialize(i)
              @InstanceNode << instancenode_tmp
            end
          end
          @RedisShardSize = params['RedisShardSize']
          @RedisShardNum = params['RedisShardNum']
          @RedisReplicasNum = params['RedisReplicasNum']
          @PriceId = params['PriceId']
          @CloseTime = params['CloseTime']
          @SlaveReadWeight = params['SlaveReadWeight']
          unless params['InstanceTags'].nil?
            @InstanceTags = []
            params['InstanceTags'].each do |i|
              instancetaginfo_tmp = InstanceTagInfo.new
              instancetaginfo_tmp.deserialize(i)
              @InstanceTags << instancetaginfo_tmp
            end
          end
          @ProjectName = params['ProjectName']
          @NoAuth = params['NoAuth']
          @ClientLimit = params['ClientLimit']
          @DtsStatus = params['DtsStatus']
          @NetLimit = params['NetLimit']
          @PasswordFree = params['PasswordFree']
          @Vip6 = params['Vip6']
          @IPv6 = params['IPv6']
          @ReadOnly = params['ReadOnly']
          @RemainBandwidthDuration = params['RemainBandwidthDuration']
          @DiskSize = params['DiskSize']
          @MonitorVersion = params['MonitorVersion']
          @ClientLimitMin = params['ClientLimitMin']
          @ClientLimitMax = params['ClientLimitMax']
          unless params['NodeSet'].nil?
            @NodeSet = []
            params['NodeSet'].each do |i|
              redisnodeinfo_tmp = RedisNodeInfo.new
              redisnodeinfo_tmp.deserialize(i)
              @NodeSet << redisnodeinfo_tmp
            end
          end
          @Region = params['Region']
          @WanAddress = params['WanAddress']
          @PolarisServer = params['PolarisServer']
          @RedisClusterId = params['RedisClusterId']
          @DedicatedClusterId = params['DedicatedClusterId']
          @ProductVersion = params['ProductVersion']
          @CurrentProxyVersion = params['CurrentProxyVersion']
          @CurrentRedisVersion = params['CurrentRedisVersion']
          @UpgradeProxyVersion = params['UpgradeProxyVersion']
          @UpgradeRedisVersion = params['UpgradeRedisVersion']
          @BackupMode = params['BackupMode']
          @DeleteProtectionSwitch = params['DeleteProtectionSwitch']
        end
      end

      # 慢查询详情
      class InstanceSlowlogDetail < TencentCloud::Common::AbstractModel
        # @param Duration: 慢查询耗时
        # @type Duration: Integer
        # @param Client: 客户端地址
        # @type Client: String
        # @param Command: 命令
        # @type Command: String
        # @param CommandLine: 详细命令行信息
        # @type CommandLine: String
        # @param ExecuteTime: 执行时间
        # @type ExecuteTime: String
        # @param Node: 节点ID
        # @type Node: String

        attr_accessor :Duration, :Client, :Command, :CommandLine, :ExecuteTime, :Node

        def initialize(duration=nil, client=nil, command=nil, commandline=nil, executetime=nil, node=nil)
          @Duration = duration
          @Client = client
          @Command = command
          @CommandLine = commandline
          @ExecuteTime = executetime
          @Node = node
        end

        def deserialize(params)
          @Duration = params['Duration']
          @Client = params['Client']
          @Command = params['Command']
          @CommandLine = params['CommandLine']
          @ExecuteTime = params['ExecuteTime']
          @Node = params['Node']
        end
      end

      # 实例标签信息
      class InstanceTagInfo < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签键。
        # @type TagKey: String
        # @param TagValue: 标签值。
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

      # 实例字符型参数描述
      class InstanceTextParam < TencentCloud::Common::AbstractModel
        # @param ParamName: <p>参数名称。</p>
        # @type ParamName: String
        # @param ValueType: <p>参数类型。例如：text。</p>
        # @type ValueType: String
        # @param NeedRestart: <p>参数修改后是否需要重启。</p><ul><li>true：需要。</li><li>false：不需要。</li></ul>
        # @type NeedRestart: String
        # @param DefaultValue: <p>参数默认值。</p>
        # @type DefaultValue: String
        # @param CurrentValue: <p>参数当前运行值。</p>
        # @type CurrentValue: String
        # @param Tips: <p>参数说明。</p>
        # @type Tips: String
        # @param TextValue: <p>参数可取值。</p>
        # @type TextValue: Array
        # @param Status: <p>参数修改状态。</p><ul><li>1: 修改中。</li><li>2：修改完成。</li></ul>
        # @type Status: Integer
        # @param ParamType: <p>参数类型</p><p>枚举值：</p><ul><li>redis： cache节点支持的参数</li><li>redis-interface： 代理proxy支持的参数</li><li>tendis： tendis支持的参数</li></ul>
        # @type ParamType: String
        # @param FeatureSupported: <p>当前实例是否支持该特性</p>
        # @type FeatureSupported: Boolean
        # @param NewFeatureOnlineTime: <p>新特性上线日期</p><p>参数格式：时间格式YYYY-MM-DD</p>
        # @type NewFeatureOnlineTime: String
        # @param Pattern: <p>正则校验规则</p>
        # @type Pattern: String
        # @param InputDescription: <p>输入格式描述</p>
        # @type InputDescription: String

        attr_accessor :ParamName, :ValueType, :NeedRestart, :DefaultValue, :CurrentValue, :Tips, :TextValue, :Status, :ParamType, :FeatureSupported, :NewFeatureOnlineTime, :Pattern, :InputDescription

        def initialize(paramname=nil, valuetype=nil, needrestart=nil, defaultvalue=nil, currentvalue=nil, tips=nil, textvalue=nil, status=nil, paramtype=nil, featuresupported=nil, newfeatureonlinetime=nil, pattern=nil, inputdescription=nil)
          @ParamName = paramname
          @ValueType = valuetype
          @NeedRestart = needrestart
          @DefaultValue = defaultvalue
          @CurrentValue = currentvalue
          @Tips = tips
          @TextValue = textvalue
          @Status = status
          @ParamType = paramtype
          @FeatureSupported = featuresupported
          @NewFeatureOnlineTime = newfeatureonlinetime
          @Pattern = pattern
          @InputDescription = inputdescription
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @ValueType = params['ValueType']
          @NeedRestart = params['NeedRestart']
          @DefaultValue = params['DefaultValue']
          @CurrentValue = params['CurrentValue']
          @Tips = params['Tips']
          @TextValue = params['TextValue']
          @Status = params['Status']
          @ParamType = params['ParamType']
          @FeatureSupported = params['FeatureSupported']
          @NewFeatureOnlineTime = params['NewFeatureOnlineTime']
          @Pattern = params['Pattern']
          @InputDescription = params['InputDescription']
        end
      end

      # 复制组实例
      class Instances < TencentCloud::Common::AbstractModel
        # @param AppId: 用户APPID。APPID是与账号ID有唯一对应关系的应用 ID，部分腾讯云产品会使用此 APPID。
        # @type AppId: Integer
        # @param InstanceId: 实例 ID。
        # @type InstanceId: String
        # @param InstanceName: 实例名称。
        # @type InstanceName: String
        # @param RegionId: 地域ID。<ul><li>1：广州。</li><li>4：上海。</li><li> 5：香港。</li>  <li> 7：上海金融。</li> <li> 8：北京。</li> <li> 9：新加坡。</li> <li> 11：深圳金融。</li> <li> 15：美西（硅谷）。</li> </ul>
        # @type RegionId: Integer
        # @param ZoneId: 区域 ID。
        # @type ZoneId: Integer
        # @param RedisReplicasNum: 副本数量。
        # @type RedisReplicasNum: Integer
        # @param RedisShardNum: 分片数量。
        # @type RedisShardNum: Integer
        # @param RedisShardSize: 分片内存大小。
        # @type RedisShardSize: Integer
        # @param DiskSize: 实例的磁盘大小。
        # @type DiskSize: Integer
        # @param Engine: 引擎：社区版Redis、腾讯云CKV。
        # @type Engine: String
        # @param Role: 实例读写权限。<ul><li>rw：可读写。</li><li>r：只读。</li></ul>
        # @type Role: String
        # @param Vip: 实例 VIP 地址。
        # @type Vip: String
        # @param Vip6: 该参数存在命名不规范问题，建议用参数IPv6取代。内部参数，用户可忽略。
        # @type Vip6: String
        # @param IPv6: 内部参数，用户可忽略。
        # @type IPv6: String
        # @param VpcID: VPC 网络ID，如：75101。
        # @type VpcID: Integer
        # @param VPort: 实例端口。
        # @type VPort: Integer
        # @param Status: 实例状态。<ul><li>0：待初始化。</li><li>1：流程中。</li><li>2：运行中。</li><li>-2：已隔离。</li><li>-3：待删除。</li></ul>
        # @type Status: Integer
        # @param GrocerySysId: 仓库ID。
        # @type GrocerySysId: Integer
        # @param ProductType: 实例类型。
        # - 2：Redis 2.8内存版（标准架构）。
        # - 3：CKV 3.2内存版（标准架构）。
        # - 4：CKV 3.2内存版（集群架构）。
        # - 5：Redis 2.8内存版（单机）。
        # - 6：Redis 4.0内存版（标准架构）。
        # - 7：Redis 4.0内存版（集群架构）。
        # - 8：Redis 5.0内存版（标准架构）。
        # - 9：Redis 5.0内存版（集群架构）。
        # - 15：Redis 6.2内存版（标准架构）。
        # - 16：Redis 6.2内存版（集群架构）。
        # @type ProductType: Integer
        # @param CreateTime: 实例加入复制组的时间。
        # @type CreateTime: String
        # @param UpdateTime: 复制组中实例更新的时间。
        # @type UpdateTime: String

        attr_accessor :AppId, :InstanceId, :InstanceName, :RegionId, :ZoneId, :RedisReplicasNum, :RedisShardNum, :RedisShardSize, :DiskSize, :Engine, :Role, :Vip, :Vip6, :IPv6, :VpcID, :VPort, :Status, :GrocerySysId, :ProductType, :CreateTime, :UpdateTime

        def initialize(appid=nil, instanceid=nil, instancename=nil, regionid=nil, zoneid=nil, redisreplicasnum=nil, redisshardnum=nil, redisshardsize=nil, disksize=nil, engine=nil, role=nil, vip=nil, vip6=nil, ipv6=nil, vpcid=nil, vport=nil, status=nil, grocerysysid=nil, producttype=nil, createtime=nil, updatetime=nil)
          @AppId = appid
          @InstanceId = instanceid
          @InstanceName = instancename
          @RegionId = regionid
          @ZoneId = zoneid
          @RedisReplicasNum = redisreplicasnum
          @RedisShardNum = redisshardnum
          @RedisShardSize = redisshardsize
          @DiskSize = disksize
          @Engine = engine
          @Role = role
          @Vip = vip
          @Vip6 = vip6
          @IPv6 = ipv6
          @VpcID = vpcid
          @VPort = vport
          @Status = status
          @GrocerySysId = grocerysysid
          @ProductType = producttype
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @AppId = params['AppId']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @RegionId = params['RegionId']
          @ZoneId = params['ZoneId']
          @RedisReplicasNum = params['RedisReplicasNum']
          @RedisShardNum = params['RedisShardNum']
          @RedisShardSize = params['RedisShardSize']
          @DiskSize = params['DiskSize']
          @Engine = params['Engine']
          @Role = params['Role']
          @Vip = params['Vip']
          @Vip6 = params['Vip6']
          @IPv6 = params['IPv6']
          @VpcID = params['VpcID']
          @VPort = params['VPort']
          @Status = params['Status']
          @GrocerySysId = params['GrocerySysId']
          @ProductType = params['ProductType']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # KillMasterGroup请求参数结构体
      class KillMasterGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Password: 该参数用于配置指定实例的访问密码。若为免密认证，该参数则无需配置。密码复杂度要求如下所示。
        # - 长度8-30位,推荐使用12位以上的密码
        # - 不能以"/"开头
        # - 至少包含小写字母a-z、大写字母A-Z、数字0-9及其 ()`~!@#$%^&*-+=_|{}[]:;<>,.?/中的两项。
        # @type Password: String
        # @param ShardIds: 分片集群的分片 ID。请通过接口[DescribeInstanceNodeInfo](https://cloud.tencent.com/document/product/239/48603) 的返回参数 **Redis** 中的 **ClusterId** 获取。
        # @type ShardIds: Array

        attr_accessor :InstanceId, :Password, :ShardIds

        def initialize(instanceid=nil, password=nil, shardids=nil)
          @InstanceId = instanceid
          @Password = password
          @ShardIds = shardids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Password = params['Password']
          @ShardIds = params['ShardIds']
        end
      end

      # KillMasterGroup返回参数结构体
      class KillMasterGroupResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步任务ID。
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

      # 日志投递信息
      class LogDeliveryInfo < TencentCloud::Common::AbstractModel
        # @param Enabled: 日志投递开启状态，开启：true，关闭：false
        # @type Enabled: Boolean
        # @param LogsetId: 日志集ID。
        # @type LogsetId: String
        # @param TopicId: 日志主题ID。
        # @type TopicId: String
        # @param LogRegion: 日志集所在地域
        # @type LogRegion: String

        attr_accessor :Enabled, :LogsetId, :TopicId, :LogRegion

        def initialize(enabled=nil, logsetid=nil, topicid=nil, logregion=nil)
          @Enabled = enabled
          @LogsetId = logsetid
          @TopicId = topicid
          @LogRegion = logregion
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
          @LogRegion = params['LogRegion']
        end
      end

      # 日志过滤条件
      class LogFilter < TencentCloud::Common::AbstractModel
        # @param Type: <p>过滤条件名称。</p><p>枚举值：</p><ul><li>Timestamp： 创建时间（格式：2006-01-02 15:04:05.000）</li><li>UserName： 用户名</li><li>CacheCode： 缓存代码，后端redis节点</li><li>ClientAddr： 客户端地址</li><li>CommandDetail： 命令详情</li><li>CommandLatency： 命令延迟（毫秒）</li><li>CommandType： 命令类型</li><li>DBId： 数据库ID</li><li>ErrMsg： 错误信息</li></ul>
        # @type Type: String
        # @param Compare: <p>过滤条件匹配类型。</p><p>枚举值：</p><ul><li>INC： 包含，多个值之前是||的关系</li><li>EXC： 不包含，多个值之前是||的关系</li><li>EQS： 等于，多个值之前是||的关系</li><li>NEQ： 不等于，多个值之前是&amp;&amp;的关系</li><li>RA： 范围</li></ul>
        # @type Compare: String
        # @param Value: <p>过滤条件匹配值。当Compare=RA时，例如：[&quot;1-100&quot;,&quot;200-300&quot;]。</p>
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

      # 实例
      class LogInstance < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Status: <p>日志状态，create：创建中；normal：开启；close：关闭中。</p>
        # @type Status: String
        # @param EnableQuery: <p>是否可以切换日志查询-取值：yes-可以，no-不可以。该参数主要为控制存量日志迁移到日志平台做查询使用，只有为yes状态才可以调用查询日志接口。</p>
        # @type EnableQuery: String
        # @param CreateAt: <p>开启时间</p>
        # @type CreateAt: String
        # @param HighLogExpireDay: <p>高频存储天数</p>
        # @type HighLogExpireDay: Integer
        # @param LowLogExpireDay: <p>低频存储天数</p>
        # @type LowLogExpireDay: Integer
        # @param LogExpireDay: <p>总存储时长</p>
        # @type LogExpireDay: Integer
        # @param HighStorage: <p>高频存储量，单位：MB</p>
        # @type HighStorage: Float
        # @param LowStorage: <p>低频存储量，单位：MB</p>
        # @type LowStorage: Float
        # @param LogStorage: <p>总存储量</p>
        # @type LogStorage: Float
        # @param Deliver: <p>是否开启投递：ON，OFF</p>
        # @type Deliver: String
        # @param DeliverSummary: <p>日志投递信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeliverSummary: Array
        # @param InstanceInfo: <p>业务侧实例相关信息，根据业务不同，返回相关信息不同。</p>
        # @type InstanceInfo: :class:`Tencentcloud::Redis.v20180412.models.InstanceInfo`
        # @param LogSubType: <p>审计子类型</p>
        # @type LogSubType: String

        attr_accessor :InstanceId, :Status, :EnableQuery, :CreateAt, :HighLogExpireDay, :LowLogExpireDay, :LogExpireDay, :HighStorage, :LowStorage, :LogStorage, :Deliver, :DeliverSummary, :InstanceInfo, :LogSubType

        def initialize(instanceid=nil, status=nil, enablequery=nil, createat=nil, highlogexpireday=nil, lowlogexpireday=nil, logexpireday=nil, highstorage=nil, lowstorage=nil, logstorage=nil, deliver=nil, deliversummary=nil, instanceinfo=nil, logsubtype=nil)
          @InstanceId = instanceid
          @Status = status
          @EnableQuery = enablequery
          @CreateAt = createat
          @HighLogExpireDay = highlogexpireday
          @LowLogExpireDay = lowlogexpireday
          @LogExpireDay = logexpireday
          @HighStorage = highstorage
          @LowStorage = lowstorage
          @LogStorage = logstorage
          @Deliver = deliver
          @DeliverSummary = deliversummary
          @InstanceInfo = instanceinfo
          @LogSubType = logsubtype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Status = params['Status']
          @EnableQuery = params['EnableQuery']
          @CreateAt = params['CreateAt']
          @HighLogExpireDay = params['HighLogExpireDay']
          @LowLogExpireDay = params['LowLogExpireDay']
          @LogExpireDay = params['LogExpireDay']
          @HighStorage = params['HighStorage']
          @LowStorage = params['LowStorage']
          @LogStorage = params['LogStorage']
          @Deliver = params['Deliver']
          unless params['DeliverSummary'].nil?
            @DeliverSummary = []
            params['DeliverSummary'].each do |i|
              deliversummary_tmp = DeliverSummary.new
              deliversummary_tmp.deserialize(i)
              @DeliverSummary << deliversummary_tmp
            end
          end
          unless params['InstanceInfo'].nil?
            @InstanceInfo = InstanceInfo.new
            @InstanceInfo.deserialize(params['InstanceInfo'])
          end
          @LogSubType = params['LogSubType']
        end
      end

      # 日志结果
      class LogResult < TencentCloud::Common::AbstractModel
        # @param DBId: <p>数据库ID</p>
        # @type DBId: Integer
        # @param CommandLatency: <p>命令延迟（毫秒）</p>
        # @type CommandLatency: Integer
        # @param Timestamp: <p>创建时间（格式：2006-01-02 15:04:05.000）</p>
        # @type Timestamp: String
        # @param ClientAddr: <p>客户端地址</p>
        # @type ClientAddr: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param CommandType: <p>命令类型</p>
        # @type CommandType: String
        # @param CacheCode: <p>缓存代码，后端redis节点</p>
        # @type CacheCode: String
        # @param CommandDetail: <p>命令详情</p>
        # @type CommandDetail: String
        # @param ErrMsg: <p>错误信息</p>
        # @type ErrMsg: String
        # @param Node: <p>proxy的节点ID</p>
        # @type Node: String

        attr_accessor :DBId, :CommandLatency, :Timestamp, :ClientAddr, :UserName, :CommandType, :CacheCode, :CommandDetail, :ErrMsg, :Node

        def initialize(dbid=nil, commandlatency=nil, timestamp=nil, clientaddr=nil, username=nil, commandtype=nil, cachecode=nil, commanddetail=nil, errmsg=nil, node=nil)
          @DBId = dbid
          @CommandLatency = commandlatency
          @Timestamp = timestamp
          @ClientAddr = clientaddr
          @UserName = username
          @CommandType = commandtype
          @CacheCode = cachecode
          @CommandDetail = commanddetail
          @ErrMsg = errmsg
          @Node = node
        end

        def deserialize(params)
          @DBId = params['DBId']
          @CommandLatency = params['CommandLatency']
          @Timestamp = params['Timestamp']
          @ClientAddr = params['ClientAddr']
          @UserName = params['UserName']
          @CommandType = params['CommandType']
          @CacheCode = params['CacheCode']
          @CommandDetail = params['CommandDetail']
          @ErrMsg = params['ErrMsg']
          @Node = params['Node']
        end
      end

      # ManualBackupInstance请求参数结构体
      class ManualBackupInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Remark: 手动备份任务的备注信息。
        # @type Remark: String
        # @param StorageDays: 备份数据的保存天数。
        # - 单位：天；默认值为7天；取值范围：[0.1825]。如果超过 7天，请[提交工单](https://console.cloud.tencent.com/workorder/category)申请。
        # - 如果不配置该参数，默认与自动备份的保留时间一致。
        # - 如果未设置自动备份，默认为7天。
        # @type StorageDays: Integer

        attr_accessor :InstanceId, :Remark, :StorageDays

        def initialize(instanceid=nil, remark=nil, storagedays=nil)
          @InstanceId = instanceid
          @Remark = remark
          @StorageDays = storagedays
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Remark = params['Remark']
          @StorageDays = params['StorageDays']
        end
      end

      # ManualBackupInstance返回参数结构体
      class ManualBackupInstanceResponse < TencentCloud::Common::AbstractModel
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

      # ModfiyInstancePassword请求参数结构体
      class ModfiyInstancePasswordRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param OldPassword: 实例旧密码。
        # @type OldPassword: String
        # @param Password: 实例新密码。密码复杂度要求如下：
        # - 长度8 - 64位, 推荐使用12位以上的密码。
        # - 不能以"/"开头。
        # - 至少包含小写字母a - z、大写字母A - Z、数字0 - 9、特殊字符 ()~!@#$%^&*-+=_|{}[]:;<>,.?/中的两项。
        # @type Password: String
        # @param EncryptPassword: 是否加密密码
        # @type EncryptPassword: Boolean

        attr_accessor :InstanceId, :OldPassword, :Password, :EncryptPassword

        def initialize(instanceid=nil, oldpassword=nil, password=nil, encryptpassword=nil)
          @InstanceId = instanceid
          @OldPassword = oldpassword
          @Password = password
          @EncryptPassword = encryptpassword
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @OldPassword = params['OldPassword']
          @Password = params['Password']
          @EncryptPassword = params['EncryptPassword']
        end
      end

      # ModfiyInstancePassword返回参数结构体
      class ModfiyInstancePasswordResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 ID。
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

      # ModifyAutoBackupConfig请求参数结构体
      class ModifyAutoBackupConfigRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param WeekDays: <p>设置自动备份周期。可设置为Monday，Tuesday，Wednesday，Thursday，Friday，Saturday，Sunday。该参数暂不支持修改。</p>
        # @type WeekDays: Array
        # @param TimePeriod: <p>备份时间段。可设置为每个整点。格式如：00:00-01:00, 01:00-02:00...... 23:00-00:00。</p>
        # @type TimePeriod: String
        # @param AutoBackupType: <p>自动备份类型。目前仅能配置为：1 ，指定时备份。</p>
        # @type AutoBackupType: Integer
        # @param BackupStorageDays: <p>全量备份文件保存天数。 仅支持设置为 7，单位：天。如需更长天数，请<a href="https://console.cloud.tencent.com/workorder/category">提交工单</a>申请。</p>
        # @type BackupStorageDays: Integer

        attr_accessor :InstanceId, :WeekDays, :TimePeriod, :AutoBackupType, :BackupStorageDays

        def initialize(instanceid=nil, weekdays=nil, timeperiod=nil, autobackuptype=nil, backupstoragedays=nil)
          @InstanceId = instanceid
          @WeekDays = weekdays
          @TimePeriod = timeperiod
          @AutoBackupType = autobackuptype
          @BackupStorageDays = backupstoragedays
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @WeekDays = params['WeekDays']
          @TimePeriod = params['TimePeriod']
          @AutoBackupType = params['AutoBackupType']
          @BackupStorageDays = params['BackupStorageDays']
        end
      end

      # ModifyAutoBackupConfig返回参数结构体
      class ModifyAutoBackupConfigResponse < TencentCloud::Common::AbstractModel
        # @param AutoBackupType: <p>自动备份类型。目前仅能配置为：1 ，指定时备份。</p>
        # @type AutoBackupType: Integer
        # @param WeekDays: <p>自动备份周期。取值为：Monday，Tuesday，Wednesday，Thursday，Friday，Saturday，Sunday。</p>
        # @type WeekDays: Array
        # @param TimePeriod: <p>自动定时备份时间段。格式如：00:00-01:00, 01:00-02:00...... 23:00-00:00。</p>
        # @type TimePeriod: String
        # @param BackupStorageDays: <p>全量备份文件保存天数,单位：天。</p>
        # @type BackupStorageDays: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoBackupType, :WeekDays, :TimePeriod, :BackupStorageDays, :RequestId

        def initialize(autobackuptype=nil, weekdays=nil, timeperiod=nil, backupstoragedays=nil, requestid=nil)
          @AutoBackupType = autobackuptype
          @WeekDays = weekdays
          @TimePeriod = timeperiod
          @BackupStorageDays = backupstoragedays
          @RequestId = requestid
        end

        def deserialize(params)
          @AutoBackupType = params['AutoBackupType']
          @WeekDays = params['WeekDays']
          @TimePeriod = params['TimePeriod']
          @BackupStorageDays = params['BackupStorageDays']
          @RequestId = params['RequestId']
        end
      end

      # ModifyBackupDownloadRestriction请求参数结构体
      class ModifyBackupDownloadRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param LimitType: 下载备份文件的网络限制类型：

        # - NoLimit：不限制，腾讯云内外网均可以下载备份文件。
        # -  LimitOnlyIntranet：仅腾讯云自动分配的内网地址可下载备份文件。
        # - Customize：指用户自定义的私有网络可下载备份文件。
        # @type LimitType: String
        # @param VpcComparisonSymbol: 该参数仅支持输入 In，表示自定义的**LimitVpc**可以下载备份文件。
        # @type VpcComparisonSymbol: String
        # @param IpComparisonSymbol: 标识自定义的 LimitIp 地址是否可下载备份文件。

        # - In: 自定义的 IP 地址可以下载。
        # - NotIn: 自定义的 IP 不可以下载。
        # @type IpComparisonSymbol: String
        # @param LimitVpc: 自定义的可下载备份文件的 VPC ID。当参数**LimitType**为**Customize **时，需配置该参数。
        # @type LimitVpc: Array
        # @param LimitIp: 自定义的可下载备份文件的 VPC IP 地址。当参数**LimitType**为**Customize **时，需配置该参数。
        # @type LimitIp: Array

        attr_accessor :LimitType, :VpcComparisonSymbol, :IpComparisonSymbol, :LimitVpc, :LimitIp

        def initialize(limittype=nil, vpccomparisonsymbol=nil, ipcomparisonsymbol=nil, limitvpc=nil, limitip=nil)
          @LimitType = limittype
          @VpcComparisonSymbol = vpccomparisonsymbol
          @IpComparisonSymbol = ipcomparisonsymbol
          @LimitVpc = limitvpc
          @LimitIp = limitip
        end

        def deserialize(params)
          @LimitType = params['LimitType']
          @VpcComparisonSymbol = params['VpcComparisonSymbol']
          @IpComparisonSymbol = params['IpComparisonSymbol']
          unless params['LimitVpc'].nil?
            @LimitVpc = []
            params['LimitVpc'].each do |i|
              backuplimitvpcitem_tmp = BackupLimitVpcItem.new
              backuplimitvpcitem_tmp.deserialize(i)
              @LimitVpc << backuplimitvpcitem_tmp
            end
          end
          @LimitIp = params['LimitIp']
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

      # ModifyBackupEncrypt请求参数结构体
      class ModifyBackupEncryptRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID，请登录Redis控制台在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param BackupEncrypt: <p>是否开启备份加密。</p><p>默认值：false</p>
        # @type BackupEncrypt: Boolean
        # @param EncryptKeyType: <p>加密密钥类型。</p><p>枚举值：</p><ul><li>0： 腾讯云托管（默认）</li><li>1： 用户自定义 KMS 密钥</li></ul><p>默认值：0</p>
        # @type EncryptKeyType: Integer
        # @param KmsKeyId: <p>KMS的密钥ID。</p><p>参数格式：xxxxxxx-xxxx-xxxx-xxxx-xxxxxxx</p>
        # @type KmsKeyId: String
        # @param KmsRegion: <p>地域信息。</p><p>参数格式：ap-xxxx</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/573/34406#.E5.9C.B0.E5.9F.9F.E5.88.97.E8.A1.A8">KMS支持的地域列表</a></p>
        # @type KmsRegion: String

        attr_accessor :InstanceId, :BackupEncrypt, :EncryptKeyType, :KmsKeyId, :KmsRegion

        def initialize(instanceid=nil, backupencrypt=nil, encryptkeytype=nil, kmskeyid=nil, kmsregion=nil)
          @InstanceId = instanceid
          @BackupEncrypt = backupencrypt
          @EncryptKeyType = encryptkeytype
          @KmsKeyId = kmskeyid
          @KmsRegion = kmsregion
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackupEncrypt = params['BackupEncrypt']
          @EncryptKeyType = params['EncryptKeyType']
          @KmsKeyId = params['KmsKeyId']
          @KmsRegion = params['KmsRegion']
        end
      end

      # ModifyBackupEncrypt返回参数结构体
      class ModifyBackupEncryptResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyConnectionConfig请求参数结构体
      class ModifyConnectionConfigRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Bandwidth: 附加带宽，大于0，单位MB。
        # **说明**：Bandwidth 和 ClientLimit 参数不能同时为空，您必须至少选择其中一个进行配置。
        # @type Bandwidth: Integer
        # @param ClientLimit: 单分片的总连接数。
        # - 未开启副本只读时，下限为10000，上限为40000。
        # - 开启副本只读时，下限为10000，上限为10000×(只读副本数+3)。
        # **说明**：Bandwidth 和 ClientLimit 参数不能同时为空，您必须至少选择其中一个进行配置。
        # @type ClientLimit: Integer

        attr_accessor :InstanceId, :Bandwidth, :ClientLimit

        def initialize(instanceid=nil, bandwidth=nil, clientlimit=nil)
          @InstanceId = instanceid
          @Bandwidth = bandwidth
          @ClientLimit = clientlimit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Bandwidth = params['Bandwidth']
          @ClientLimit = params['ClientLimit']
        end
      end

      # ModifyConnectionConfig返回参数结构体
      class ModifyConnectionConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDBInstanceSecurityGroups请求参数结构体
      class ModifyDBInstanceSecurityGroupsRequest < TencentCloud::Common::AbstractModel
        # @param Product: 数据库引擎名称，本接口取值：redis。
        # @type Product: String
        # @param SecurityGroupIds: 更换为新的安全组 ID 列表，即一个或者多个安全组 ID 组成的数组。
        # - 若实例第一次配置安全组，请使用接口[AssociateSecurityGroups](https://cloud.tencent.com/document/product/239/41260)先绑定安全组。
        # - 更换安全组，请在[控制台安全组](https://console.cloud.tencent.com/vpc/security-group)页面获取安全组 ID。
        #   **注意：**该入参会全量替换存量已有集合，非增量更新。修改需传入预期的全量集合。
        # @type SecurityGroupIds: Array
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :Product, :SecurityGroupIds, :InstanceId

        def initialize(product=nil, securitygroupids=nil, instanceid=nil)
          @Product = product
          @SecurityGroupIds = securitygroupids
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Product = params['Product']
          @SecurityGroupIds = params['SecurityGroupIds']
          @InstanceId = params['InstanceId']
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

      # ModifyInstanceAccount请求参数结构体
      class ModifyInstanceAccountRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID，请登录<a href="https://console.cloud.tencent.com/redis/instance/list">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param AccountName: <p>指定需修改的账号。</p><ul><li>root：指在创建 Redis 数据库实例时自动生成的账号。用户无法修改其读写权限，仅可修改其请求路由策略。</li><li>自定义的账号：用户在实例创建成功后手动创建的账号。用户可以随时修改其读写权限与请求路由策略。</li></ul>
        # @type AccountName: String
        # @param AccountPassword: <p>指定所修改账号访问的密码。</p>
        # @type AccountPassword: String
        # @param Remark: <p>账号描述信息</p>
        # @type Remark: String
        # @param ReadonlyPolicy: <p>指定所修改账号读写请求路由的策略。</p><ul><li>master：表示读写请求路由至主节点。</li><li>replication：表示读写请求路由至从节点。</li></ul>
        # @type ReadonlyPolicy: Array
        # @param Privilege: <p>指定所修改账号的读写权限。</p><ul><li>r：只读。</li><li>w：只写。</li><li>rw：读写。</li></ul>
        # @type Privilege: String
        # @param NoAuth: <p>指定是否将默认账号（root）设置为免密账号。自定义账号不支持免密访问。</p><ul><li>true：默认账号（root）设置为免密账号。</li><li>false：默认账号（root）不设置为免密账号。</li></ul>
        # @type NoAuth: Boolean
        # @param EncryptPassword: <p>是否启用密码加密传输。</p><ul><li>true：加密。</li><li>false：不加密（默认值）。</li></ul>
        # @type EncryptPassword: Boolean
        # @param DisableCommands: <p>账号维度的禁用命令配置。</p><ul><li>默认值：[]（空数组，即不禁用任何命令）</li><li>入参限制：仅支持配置以下指定的数据库命令（支持多选）<br>flushall, flushdb, keys, hgetall, eval, evalsha, script, scan, psetex, set, hmset, hset, lpush, rpush, sadd, zadd, del, mget, mset, bitop, exists, msetnx, blpop, brpop, rpoplpush, brpoplpush, smove, sunion, sinter, sdiff, sunionstore, sinterstore, sdiffstore, zunionstore, zinterstore, pfmerge, pfcount, pfadd。</li></ul><p>默认值：&quot;&quot;</p>
        # @type DisableCommands: Array
        # @param ModifyDisableCommands: <p>是否修改账号维度的禁用命令配置。仅在需要更新禁用命令列表时传入。</p><ul><li>true：修改（将根据传入的新命令列表进行覆盖更新）。</li><li>false：不修改（默认值）。</li></ul>
        # @type ModifyDisableCommands: Boolean

        attr_accessor :InstanceId, :AccountName, :AccountPassword, :Remark, :ReadonlyPolicy, :Privilege, :NoAuth, :EncryptPassword, :DisableCommands, :ModifyDisableCommands

        def initialize(instanceid=nil, accountname=nil, accountpassword=nil, remark=nil, readonlypolicy=nil, privilege=nil, noauth=nil, encryptpassword=nil, disablecommands=nil, modifydisablecommands=nil)
          @InstanceId = instanceid
          @AccountName = accountname
          @AccountPassword = accountpassword
          @Remark = remark
          @ReadonlyPolicy = readonlypolicy
          @Privilege = privilege
          @NoAuth = noauth
          @EncryptPassword = encryptpassword
          @DisableCommands = disablecommands
          @ModifyDisableCommands = modifydisablecommands
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AccountName = params['AccountName']
          @AccountPassword = params['AccountPassword']
          @Remark = params['Remark']
          @ReadonlyPolicy = params['ReadonlyPolicy']
          @Privilege = params['Privilege']
          @NoAuth = params['NoAuth']
          @EncryptPassword = params['EncryptPassword']
          @DisableCommands = params['DisableCommands']
          @ModifyDisableCommands = params['ModifyDisableCommands']
        end
      end

      # ModifyInstanceAccount返回参数结构体
      class ModifyInstanceAccountResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID。</p>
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

      # ModifyInstanceAvailabilityZones请求参数结构体
      class ModifyInstanceAvailabilityZonesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****，请登录[Redis控制台](https://console.cloud.tencent.com/redis#/)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param SwitchOption: 切换时间。
        # - 1：维护时间窗切换。
        # - 2：立即切换。
        # @type SwitchOption: Integer
        # @param NodeSet: 实例的节点信息，包含节点 ID、节点类型、节点可用区 ID等。具体信息，请参见[RedisNodeInfo ](https://cloud.tencent.com/document/product/239/20022)。
        # 单可用区实例无需传NodeId，多可用区实例NodeId必传
        # @type NodeSet: Array

        attr_accessor :InstanceId, :SwitchOption, :NodeSet

        def initialize(instanceid=nil, switchoption=nil, nodeset=nil)
          @InstanceId = instanceid
          @SwitchOption = switchoption
          @NodeSet = nodeset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SwitchOption = params['SwitchOption']
          unless params['NodeSet'].nil?
            @NodeSet = []
            params['NodeSet'].each do |i|
              redisnodeinfo_tmp = RedisNodeInfo.new
              redisnodeinfo_tmp.deserialize(i)
              @NodeSet << redisnodeinfo_tmp
            end
          end
        end
      end

      # ModifyInstanceAvailabilityZones返回参数结构体
      class ModifyInstanceAvailabilityZonesResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID。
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

      # ModifyInstanceBackupMode请求参数结构体
      class ModifyInstanceBackupModeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例的ID。请登录 [Redis 控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param BackupMode: 备份模式：
        # - SecondLevelBackup   秒级备份。
        # - NormalLevelBackup    普通备份。
        # @type BackupMode: String

        attr_accessor :InstanceId, :BackupMode

        def initialize(instanceid=nil, backupmode=nil)
          @InstanceId = instanceid
          @BackupMode = backupmode
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackupMode = params['BackupMode']
        end
      end

      # ModifyInstanceBackupMode返回参数结构体
      class ModifyInstanceBackupModeResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 ID。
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

      # ModifyInstanceChargeType请求参数结构体
      class ModifyInstanceChargeTypeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: <p>实例ID数组</p><p>入参限制：批量操作数组长度不超过20</p>
        # @type InstanceIds: Array
        # @param InstanceChargeType: <p>修改计费模式的操作类型</p><p>枚举值：</p><ul><li>PREPAID： 按量计费转包年包月</li><li>POSTPAID： 包年包月转按量计费</li></ul>
        # @type InstanceChargeType: String
        # @param Period: <p>购买时长，仅当InstanceChargeType=PREPAID时需要传</p><p>取值范围：[1, 36]</p><p>单位：月</p>
        # @type Period: Integer

        attr_accessor :InstanceIds, :InstanceChargeType, :Period

        def initialize(instanceids=nil, instancechargetype=nil, period=nil)
          @InstanceIds = instanceids
          @InstanceChargeType = instancechargetype
          @Period = period
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
          @InstanceChargeType = params['InstanceChargeType']
          @Period = params['Period']
        end
      end

      # ModifyInstanceChargeType返回参数结构体
      class ModifyInstanceChargeTypeResponse < TencentCloud::Common::AbstractModel
        # @param FailedInstanceIds: <p>修改失败的实例信息汇总</p>
        # @type FailedInstanceIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailedInstanceIds, :RequestId

        def initialize(failedinstanceids=nil, requestid=nil)
          @FailedInstanceIds = failedinstanceids
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['FailedInstanceIds'].nil?
            @FailedInstanceIds = []
            params['FailedInstanceIds'].each do |i|
              failedinstance_tmp = FailedInstance.new
              failedinstance_tmp.deserialize(i)
              @FailedInstanceIds << failedinstance_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstanceEvent请求参数结构体
      class ModifyInstanceEventRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis#/)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param EventId: 事件 ID。请通过 [DescribeInstanceEvents](https://cloud.tencent.com/document/product/239/104779) 获取需修改的事件 ID。
        # @type EventId: Integer
        # @param StartTime: 修改事件执行的计划开始时间。
        # @type StartTime: String
        # @param EndTime: 修改事件计划执行的结束时间。开始时间配置之后，结束时间只能选择在开始时间之后的 30 分钟、1 小时、1.5 小时、2 小时和 3 小时之内。
        # @type EndTime: String
        # @param ExecutionDate: 修改事件执行计划的开始日期。
        # @type ExecutionDate: String
        # @param Status: 修改事件的运行状态。该参数当前仅支持设置为 **Canceled**， 即取消执行当前事件。可通过 DescribeInstanceEvents 接口查询当前事件的运行状态与事件级别。
        # - 事件级别为Critical（关键）或 High（重要）类事件不支持取消。即严重的事件必须执行，不可取消。
        # - 仅运行状态为 Waiting （待执行的事件）的事件，才能执行取消操作。
        # @type Status: String

        attr_accessor :InstanceId, :EventId, :StartTime, :EndTime, :ExecutionDate, :Status

        def initialize(instanceid=nil, eventid=nil, starttime=nil, endtime=nil, executiondate=nil, status=nil)
          @InstanceId = instanceid
          @EventId = eventid
          @StartTime = starttime
          @EndTime = endtime
          @ExecutionDate = executiondate
          @Status = status
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @EventId = params['EventId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ExecutionDate = params['ExecutionDate']
          @Status = params['Status']
        end
      end

      # ModifyInstanceEvent返回参数结构体
      class ModifyInstanceEventResponse < TencentCloud::Common::AbstractModel
        # @param EventId: 事件 ID。
        # @type EventId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EventId, :RequestId

        def initialize(eventid=nil, requestid=nil)
          @EventId = eventid
          @RequestId = requestid
        end

        def deserialize(params)
          @EventId = params['EventId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstanceLogDelivery请求参数结构体
      class ModifyInstanceLogDeliveryRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param LogType: 日志类型。当前仅支持设置为slowlog，指慢查询日志。
        # @type LogType: String
        # @param Enabled: 日志投递开启状态。
        # - true：开启。
        # - false：关闭。
        # @type Enabled: Boolean
        # @param LogsetId: 投递的日志集ID。通过接口[DescribeLogsets](https://cloud.tencent.com/document/api/614/58624)获取到日志集ID。
        # @type LogsetId: String
        # @param TopicId: 投递的日志主题ID。通过接口[DescribeTopics](https://cloud.tencent.com/document/api/614/56454)获取到日志主题ID。
        # @type TopicId: String
        # @param LogsetName: 日志集名称。**LogsetId**为空时必传，系统会以LogsetName为名称来创建新的日志集并投递日志。
        # @type LogsetName: String
        # @param TopicName: 日志主题名称。**TopicId**为空时必传，系统会以TopicName为名称来创建新的日志主题并投递日志。
        # @type TopicName: String
        # @param LogRegion: 日志集所在地域，不传默认使用实例所在地域。
        # @type LogRegion: String
        # @param Period: 日志存储时间，默认为30天，可选范围1-3600天。
        # @type Period: Integer
        # @param CreateIndex: 创建日志主题时，是否创建索引。
        # @type CreateIndex: Boolean

        attr_accessor :InstanceId, :LogType, :Enabled, :LogsetId, :TopicId, :LogsetName, :TopicName, :LogRegion, :Period, :CreateIndex

        def initialize(instanceid=nil, logtype=nil, enabled=nil, logsetid=nil, topicid=nil, logsetname=nil, topicname=nil, logregion=nil, period=nil, createindex=nil)
          @InstanceId = instanceid
          @LogType = logtype
          @Enabled = enabled
          @LogsetId = logsetid
          @TopicId = topicid
          @LogsetName = logsetname
          @TopicName = topicname
          @LogRegion = logregion
          @Period = period
          @CreateIndex = createindex
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LogType = params['LogType']
          @Enabled = params['Enabled']
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
          @LogsetName = params['LogsetName']
          @TopicName = params['TopicName']
          @LogRegion = params['LogRegion']
          @Period = params['Period']
          @CreateIndex = params['CreateIndex']
        end
      end

      # ModifyInstanceLogDelivery返回参数结构体
      class ModifyInstanceLogDeliveryResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstanceParams请求参数结构体
      class ModifyInstanceParamsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param InstanceParams: 实例修改的参数列表。
        # @type InstanceParams: Array

        attr_accessor :InstanceId, :InstanceParams

        def initialize(instanceid=nil, instanceparams=nil)
          @InstanceId = instanceid
          @InstanceParams = instanceparams
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['InstanceParams'].nil?
            @InstanceParams = []
            params['InstanceParams'].each do |i|
              instanceparam_tmp = InstanceParam.new
              instanceparam_tmp.deserialize(i)
              @InstanceParams << instanceparam_tmp
            end
          end
        end
      end

      # ModifyInstanceParams返回参数结构体
      class ModifyInstanceParamsResponse < TencentCloud::Common::AbstractModel
        # @param Changed: 说明修改参数配置是否成功。<br><li>true：指修改成功；</li><li>false：指修改失败。</li>
        # @type Changed: Boolean
        # @param TaskId: 任务ID。
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Changed, :TaskId, :RequestId

        def initialize(changed=nil, taskid=nil, requestid=nil)
          @Changed = changed
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @Changed = params['Changed']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstancePasswordPolicy请求参数结构体
      class ModifyInstancePasswordPolicyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID。请登录 <a href="https://console.cloud.tencent.com/redis">Redis 控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param PasswordPolicy: <p>实例的密码复杂度策略控制对象，包含密码长度及各类字符（字母/数字/特殊符号）最小数量的校验指标。</p>
        # @type PasswordPolicy: :class:`Tencentcloud::Redis.v20180412.models.PasswordPolicy`

        attr_accessor :InstanceId, :PasswordPolicy

        def initialize(instanceid=nil, passwordpolicy=nil)
          @InstanceId = instanceid
          @PasswordPolicy = passwordpolicy
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['PasswordPolicy'].nil?
            @PasswordPolicy = PasswordPolicy.new
            @PasswordPolicy.deserialize(params['PasswordPolicy'])
          end
        end
      end

      # ModifyInstancePasswordPolicy返回参数结构体
      class ModifyInstancePasswordPolicyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstancePassword请求参数结构体
      class ModifyInstancePasswordRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param OldPassword: 实例旧密码。
        # @type OldPassword: String
        # @param Password: 实例新密码。密码复杂度要求如下：
        # - 长度8 - 30位, 推荐使用12位以上的密码。
        # - 不能以"/"开头。
        # - 至少包含小写字母a - z、大写字母A - Z、数字0 - 9、特殊字符 ()~!@#$%^&*-+=_|{}[]:;<>,.?/中的两项。
        # @type Password: String

        attr_accessor :InstanceId, :OldPassword, :Password

        def initialize(instanceid=nil, oldpassword=nil, password=nil)
          @InstanceId = instanceid
          @OldPassword = oldpassword
          @Password = password
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @OldPassword = params['OldPassword']
          @Password = params['Password']
        end
      end

      # ModifyInstancePassword返回参数结构体
      class ModifyInstancePasswordResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 ID。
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

      # ModifyInstanceReadOnly请求参数结构体
      class ModifyInstanceReadOnlyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param InputMode: 实例输入模式。
        # - 0：读写。
        # - 1：只读。
        # @type InputMode: String

        attr_accessor :InstanceId, :InputMode

        def initialize(instanceid=nil, inputmode=nil)
          @InstanceId = instanceid
          @InputMode = inputmode
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InputMode = params['InputMode']
        end
      end

      # ModifyInstanceReadOnly返回参数结构体
      class ModifyInstanceReadOnlyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyInstance请求参数结构体
      class ModifyInstanceRequest < TencentCloud::Common::AbstractModel
        # @param Operation: 修改实例操作。如填写：
        # - rename：表示实例重命名。
        # - modifyProject：修改实例所属项目。
        # - modifyAutoRenew：修改实例续费标记。
        # - modifyDeleteProtectionSwitch：修改实例删除保护。
        # @type Operation: String
        # @param InstanceIds: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。每次请求的实例数量的上限为10。
        # @type InstanceIds: Array
        # @param InstanceNames: 实例的新名称。名称只支持长度为60个字符的中文、英文、数字、下划线_、分隔符-。
        # @type InstanceNames: Array
        # @param ProjectId: 项目 ID，请登录[Redis控制台的项目管理](https://console.cloud.tencent.com/project)页面，在**项目名称**中复制项目 ID。
        # @type ProjectId: Integer
        # @param AutoRenews: 自动续费标识。
        # - 0：默认状态，指手动续费。
        # - 1：自动续费。
        # - 2：明确不自动续费。
        # @type AutoRenews: Array
        # @param DeleteProtectionSwitches: 删除保护开关。- 0：默认状态，指关闭。- 1：开关打开。
        # @type DeleteProtectionSwitches: Array
        # @param InstanceId: 目前在废弃中，存量用户还可以使用，建议新用户使用 InstanceIds。
        # @type InstanceId: String
        # @param InstanceName: 已经废弃
        # @type InstanceName: String
        # @param AutoRenew: 已经废弃。
        # @type AutoRenew: Integer

        attr_accessor :Operation, :InstanceIds, :InstanceNames, :ProjectId, :AutoRenews, :DeleteProtectionSwitches, :InstanceId, :InstanceName, :AutoRenew
        extend Gem::Deprecate
        deprecate :InstanceId, :none, 2026, 12
        deprecate :InstanceId=, :none, 2026, 12
        deprecate :InstanceName, :none, 2026, 12
        deprecate :InstanceName=, :none, 2026, 12
        deprecate :AutoRenew, :none, 2026, 12
        deprecate :AutoRenew=, :none, 2026, 12

        def initialize(operation=nil, instanceids=nil, instancenames=nil, projectid=nil, autorenews=nil, deleteprotectionswitches=nil, instanceid=nil, instancename=nil, autorenew=nil)
          @Operation = operation
          @InstanceIds = instanceids
          @InstanceNames = instancenames
          @ProjectId = projectid
          @AutoRenews = autorenews
          @DeleteProtectionSwitches = deleteprotectionswitches
          @InstanceId = instanceid
          @InstanceName = instancename
          @AutoRenew = autorenew
        end

        def deserialize(params)
          @Operation = params['Operation']
          @InstanceIds = params['InstanceIds']
          @InstanceNames = params['InstanceNames']
          @ProjectId = params['ProjectId']
          @AutoRenews = params['AutoRenews']
          @DeleteProtectionSwitches = params['DeleteProtectionSwitches']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @AutoRenew = params['AutoRenew']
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

      # ModifyLog请求参数结构体
      class ModifyLogRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param LogType: <p>日志类型。</p><p>枚举值：</p><ul><li>auditLog： 审计日志</li></ul>
        # @type LogType: String
        # @param LogSubType: <p>日志子类型。</p><p>枚举值：</p><ul><li>write： 写命令</li><li>read： 读命令</li><li>all： 全部命令</li></ul>
        # @type LogSubType: String
        # @param LogExpireDay: <p>日志过期时间，单位：天。</p><p>枚举值：</p><ul><li>7：  7 天</li><li>30： 30 天</li></ul>
        # @type LogExpireDay: Integer
        # @param HighLogExpireDay: <p>高频日志过期时间，单位：天。</p><p>枚举值：</p><ul><li>7： 7 天</li></ul><p>默认值： 7</p>
        # @type HighLogExpireDay: Integer
        # @param DegradeStrategy: <p>降级策略，单位：毫秒，实例P99达到降级策略后，审计数据自动丢弃，优先保障业务的可用性，默认值：500毫秒。</p><p>取值范围：[300, 1000]</p>
        # @type DegradeStrategy: Integer

        attr_accessor :InstanceId, :LogType, :LogSubType, :LogExpireDay, :HighLogExpireDay, :DegradeStrategy

        def initialize(instanceid=nil, logtype=nil, logsubtype=nil, logexpireday=nil, highlogexpireday=nil, degradestrategy=nil)
          @InstanceId = instanceid
          @LogType = logtype
          @LogSubType = logsubtype
          @LogExpireDay = logexpireday
          @HighLogExpireDay = highlogexpireday
          @DegradeStrategy = degradestrategy
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LogType = params['LogType']
          @LogSubType = params['LogSubType']
          @LogExpireDay = params['LogExpireDay']
          @HighLogExpireDay = params['HighLogExpireDay']
          @DegradeStrategy = params['DegradeStrategy']
        end
      end

      # ModifyLog返回参数结构体
      class ModifyLogResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyMaintenanceWindow请求参数结构体
      class ModifyMaintenanceWindowRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param StartTime: 维护时间窗起始时间，如：17:00。
        # @type StartTime: String
        # @param EndTime: 维护时间窗结束时间，如：19:00。
        # **说明：**维护时间窗时长，当前支持：30分钟、1小时、1.5小时、2小时、3小时。
        # @type EndTime: String

        attr_accessor :InstanceId, :StartTime, :EndTime

        def initialize(instanceid=nil, starttime=nil, endtime=nil)
          @InstanceId = instanceid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # ModifyMaintenanceWindow返回参数结构体
      class ModifyMaintenanceWindowResponse < TencentCloud::Common::AbstractModel
        # @param Status: 修改状态：success 或者 failed
        # @type Status: String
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

      # ModifyModule请求参数结构体
      class ModifyModuleRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Name: 指定待修改的扩展模块。Redis 支持修改如下扩展模块的状态。
        # - Bloom：指 RedisBloom 模块，可以高效地判断一个元素是否存在于集合中。
        # - JSON：指 RedisJSON 模块，允许 Redis 原生支持 JSON 数据格式，方便存储和操作 JSON 对象。
        # - Search：指 RediSearch 模块，提供全文搜索功能，可以对存储在 Redis 中的数据进行高效的搜索操作。
        # - TimeSeries：指 RedisTimeSeries 模块，专门用于处理时间序列数据，适合存储和查询时间相关的数据。
        # @type Name: String
        # @param Status: 设置扩展模块的启用状态。仅支持设置为 ON，启用扩展模块。
        # @type Status: String

        attr_accessor :InstanceId, :Name, :Status

        def initialize(instanceid=nil, name=nil, status=nil)
          @InstanceId = instanceid
          @Name = name
          @Status = status
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @Status = params['Status']
        end
      end

      # ModifyModule返回参数结构体
      class ModifyModuleResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID。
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

      # ModifyNetworkConfig请求参数结构体
      class ModifyNetworkConfigRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Operation: 指预修改网络的类别，包括：
        # - changeVip：指切换私有网络，包含其内网IPv4地址及端口。
        # - changeVpc：指切换私有网络所属子网。
        # - changeBaseToVpc：指基础网络切换为私有网络。
        # - changeVPort：指仅修改实例网络端口。
        # @type Operation: String
        # @param Vip: 指实例私有网络内网 IPv4 地址。当**Operation**为**changeVip**时，需配置该参数。
        # @type Vip: String
        # @param VpcId: 指修改后的私有网络 ID。
        # - 当**Operation**为**changeVpc**或**changeBaseToVpc**时，需配置该参数。
        # - 请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)，切换至**实例详情**页面，在**网络信息**区域，单击所属网络后面的私有网络名称，获取私有网络 ID。
        # @type VpcId: String
        # @param SubnetId: 指修改后的私有网络所属子网 ID。
        # - 当**Operation**为**changeVpc**或**changeBaseToVpc**时，需配置该参数。
        # - 请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)，切换至**实例详情**页面，在**网络信息**区域，单击所属网络后面的子网名称，获取子网ID。
        # @type SubnetId: String
        # @param Recycle: 原内网 IPv4 地址保留时长。
        # - 单位：天。
        # - 取值范围：0、1、2、3、7、15。
        # **说明**：保留时长不设置或者设置为0，原网络地址将立即释放。
        # @type Recycle: Integer
        # @param VPort: 指修改后的网络端口。当**Operation**为**changeVPort**或**changeVip**时，需配置该参数。取值范围为[1024,65535]。
        # @type VPort: Integer

        attr_accessor :InstanceId, :Operation, :Vip, :VpcId, :SubnetId, :Recycle, :VPort

        def initialize(instanceid=nil, operation=nil, vip=nil, vpcid=nil, subnetid=nil, recycle=nil, vport=nil)
          @InstanceId = instanceid
          @Operation = operation
          @Vip = vip
          @VpcId = vpcid
          @SubnetId = subnetid
          @Recycle = recycle
          @VPort = vport
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Operation = params['Operation']
          @Vip = params['Vip']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Recycle = params['Recycle']
          @VPort = params['VPort']
        end
      end

      # ModifyNetworkConfig返回参数结构体
      class ModifyNetworkConfigResponse < TencentCloud::Common::AbstractModel
        # @param Status: 执行状态，请忽略该参数。
        # @type Status: Boolean
        # @param SubnetId: 指实例新私有网络所属子网 ID。
        # @type SubnetId: String
        # @param VpcId: 指实例新的私有网络ID。
        # @type VpcId: String
        # @param Vip: 指实例新的内网 IPv4 地址。
        # @type Vip: String
        # @param TaskId: 任务 ID。获取**taskId**，通过接口 [DescribeTaskInfo](https://cloud.tencent.com/document/product/239/30601) 查询任务执行状态。
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :SubnetId, :VpcId, :Vip, :TaskId, :RequestId

        def initialize(status=nil, subnetid=nil, vpcid=nil, vip=nil, taskid=nil, requestid=nil)
          @Status = status
          @SubnetId = subnetid
          @VpcId = vpcid
          @Vip = vip
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @SubnetId = params['SubnetId']
          @VpcId = params['VpcId']
          @Vip = params['Vip']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyParamTemplate请求参数结构体
      class ModifyParamTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 源参数模板 ID。 请通过接口[DescribeParamTemplateInfo](https://cloud.tencent.com/document/product/239/58748)的返回参数 **TemplateId** 获取参数模板 ID。
        # @type TemplateId: String
        # @param Name: 参数模板修改后的新名称。
        # @type Name: String
        # @param Description: 参数模板修改后的新描述。
        # @type Description: String
        # @param ParamList: 修改后的新参数列表。
        # @type ParamList: Array

        attr_accessor :TemplateId, :Name, :Description, :ParamList

        def initialize(templateid=nil, name=nil, description=nil, paramlist=nil)
          @TemplateId = templateid
          @Name = name
          @Description = description
          @ParamList = paramlist
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @Name = params['Name']
          @Description = params['Description']
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              instanceparam_tmp = InstanceParam.new
              instanceparam_tmp.deserialize(i)
              @ParamList << instanceparam_tmp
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

      # ModifyReplicationGroup请求参数结构体
      class ModifyReplicationGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 复制组ID。请登录[Redis控制台的全球复制](https://console.cloud.tencent.com/redis/replication)页面获取复制组 ID。
        # @type GroupId: String
        # @param GroupName: 修改后的复制组名称。
        # @type GroupName: String
        # @param Remark: 备注描述。
        # @type Remark: String

        attr_accessor :GroupId, :GroupName, :Remark

        def initialize(groupid=nil, groupname=nil, remark=nil)
          @GroupId = groupid
          @GroupName = groupname
          @Remark = remark
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @Remark = params['Remark']
        end
      end

      # ModifyReplicationGroup返回参数结构体
      class ModifyReplicationGroupResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifySSLEncryptionMode请求参数结构体
      class ModifySSLEncryptionModeRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param EncryptionMode: <p>目标加密模式</p><p>枚举值：</p><ul><li>required： 强制加密</li><li>flexible： 兼容模式</li></ul>
        # @type EncryptionMode: String

        attr_accessor :InstanceId, :EncryptionMode

        def initialize(instanceid=nil, encryptionmode=nil)
          @InstanceId = instanceid
          @EncryptionMode = encryptionmode
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @EncryptionMode = params['EncryptionMode']
        end
      end

      # ModifySSLEncryptionMode返回参数结构体
      class ModifySSLEncryptionModeResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID。</p>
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

      # ModifyValkeyModule请求参数结构体
      class ModifyValkeyModuleRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param Name: <p>指定待修改的扩展模块。</p><p>枚举值：</p><ul><li>ValkeyBloom： 指 Bloom 模块，可以高效地判断一个元素是否存在于集合中</li><li>ValkeyJSON： 指 JSON 模块，允许 Redis 原生支持 JSON 数据格式，方便存储和操作 JSON 对象。</li><li>ValkeySearch： 指 Search 模块，提供全文搜索功能，可以对存储在 Redis 中的数据进行高效的搜索操作。</li></ul>
        # @type Name: String
        # @param Status: <p>设置扩展模块的启用状态。仅支持设置为 ON，启用扩展模块。</p>
        # @type Status: String

        attr_accessor :InstanceId, :Name, :Status

        def initialize(instanceid=nil, name=nil, status=nil)
          @InstanceId = instanceid
          @Name = name
          @Status = status
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @Status = params['Status']
        end
      end

      # ModifyValkeyModule返回参数结构体
      class ModifyValkeyModuleResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID。</p>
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

      # Redis 支持的扩展模块信息。
      class Module < TencentCloud::Common::AbstractModel
        # @param Name: <p>Redis 支持的扩展模块，包括 Bloom、JSON、Search 和 TimeSeries，可以为 Redis 提供额外的功能支持。</p><ul><li>Bloom：指 RedisBloom 模块，可以高效地判断一个元素是否存在于集合中。</li><li>JSON：指 RedisJSON 模块，允许 Redis 原生支持 JSON 数据格式，方便存储和操作 JSON 对象。</li><li>Search：指 RediSearch 模块，提供全文搜索功能，可以对存储在 Redis 中的数据进行高效的搜索操作。</li><li>TimeSeries：指 RedisTimeSeries 模块，专门用于处理时间序列数据，适合存储和查询时间相关的数据。</li><li>ValkeyBloom：指Valkey引擎的RedisBloom 模块，可以高效地判断一个元素是否存在于集合中。</li><li>ValkeyJSON：指Valkey引擎的RedisJSON 模块，允许 Redis 原生支持 JSON 数据格式，方便存储和操作 JSON 对象。</li><li>ValkeySearch：指Valkey引擎的RediSearch 模块，提供全文搜索功能，可以对存储在 Redis 中的数据进行高效的搜索操作。</li></ul>
        # @type Name: String
        # @param Status: <p>扩展模块的启用状态。</p><ul><li>ON：启用。</li><li>OFF：关闭。</li></ul>
        # @type Status: String
        # @param IsSupport: <p>实例是否支持参数 Name 对应的扩展模块。</p><ul><li>true：支持。</li><li>false：不支持。</li></ul>
        # @type IsSupport: Boolean

        attr_accessor :Name, :Status, :IsSupport

        def initialize(name=nil, status=nil, issupport=nil)
          @Name = name
          @Status = status
          @IsSupport = issupport
        end

        def deserialize(params)
          @Name = params['Name']
          @Status = params['Status']
          @IsSupport = params['IsSupport']
        end
      end

      # OpenLog请求参数结构体
      class OpenLogRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param LogType: <p>日志类型。</p><p>枚举值：</p><ul><li>auditLog： 审计日志。</li></ul>
        # @type LogType: String
        # @param LogSubType: <p>日志子类型。</p><p>枚举值：</p><ul><li>write： 写命令。</li><li>read： 读命令。</li><li>all： 读写命令。</li></ul>
        # @type LogSubType: String
        # @param LogExpireDay: <p>日志有效期, 单位：天。</p><p>枚举值：</p><ul><li>7：  7 天</li><li>30： 30 天</li></ul><p>默认值：7</p>
        # @type LogExpireDay: Integer
        # @param HighLogExpireDay: <p>高频日志有效期, 单位：天。</p><p>枚举值：</p><ul><li>7： 7天</li></ul><p>默认值：7</p>
        # @type HighLogExpireDay: Integer
        # @param DegradeStrategy: <p>日志降级策略阈值。当实例 P99 延迟达到该阈值后，系统将自动丢弃审计日志数据，以优先保障业务可用性。</p><ul><li>单位：毫秒。</li><li>默认值：500。</li><li>取值范围：[300, 1000]。</li></ul>
        # @type DegradeStrategy: Integer

        attr_accessor :InstanceId, :LogType, :LogSubType, :LogExpireDay, :HighLogExpireDay, :DegradeStrategy

        def initialize(instanceid=nil, logtype=nil, logsubtype=nil, logexpireday=nil, highlogexpireday=nil, degradestrategy=nil)
          @InstanceId = instanceid
          @LogType = logtype
          @LogSubType = logsubtype
          @LogExpireDay = logexpireday
          @HighLogExpireDay = highlogexpireday
          @DegradeStrategy = degradestrategy
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LogType = params['LogType']
          @LogSubType = params['LogSubType']
          @LogExpireDay = params['LogExpireDay']
          @HighLogExpireDay = params['HighLogExpireDay']
          @DegradeStrategy = params['DegradeStrategy']
        end
      end

      # OpenLog返回参数结构体
      class OpenLogResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # OpenSSL请求参数结构体
      class OpenSSLRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID，请登录<a href="https://console.cloud.tencent.com/redis/instance/list">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param AddressType: <p>SSL地址类型。</p><p>枚举值：</p><ul><li>0： 不限。</li><li>1： 内网IPv4。</li><li>2： 内网IPv6。</li><li>3： 外网。</li><li>-1： 未指定。</li></ul><p>默认值：0</p>
        # @type AddressType: Integer
        # @param CertSource: <p>密钥类型。</p><p>枚举值：</p><ul><li>0： 腾讯云提供</li><li>1： 用户自定义证书</li></ul><p>默认值：0</p>
        # @type CertSource: Integer
        # @param SwitchOption: <p>切换时间。（该参数废弃，不再生效）</p><p>枚举值：</p><ul><li>1： 维护时间窗操作：指开启SSL加密在设置的维护时间窗内执行。请通过接口DescribeMaintenanceWindow查询设置的维护时间窗时间段。</li><li>2： 立即操作：操作将立即执行，无需等待维护时间窗。系统默认设置为立即操作。</li></ul>
        # @type SwitchOption: Integer
        # @param CertId: <p>SSL 证书服务的证书 ID，CertSource=1 时必填</p>
        # @type CertId: String
        # @param SSLMinVersion: <p>最低TLS版本</p><p>枚举值：</p><ul><li>TLSv1.0： TLSv1.0</li><li>TLSv1.1： TLSv1.1</li><li>TLSv1.2： TLSv1.2</li></ul>
        # @type SSLMinVersion: String
        # @param EncryptionMode: <p>目标加密模式</p><p>枚举值：</p><ul><li>required： 强制加密</li><li>flexible： 兼容模式</li></ul><p>默认值：flexible</p>
        # @type EncryptionMode: String

        attr_accessor :InstanceId, :AddressType, :CertSource, :SwitchOption, :CertId, :SSLMinVersion, :EncryptionMode
        extend Gem::Deprecate
        deprecate :SwitchOption, :none, 2026, 12
        deprecate :SwitchOption=, :none, 2026, 12

        def initialize(instanceid=nil, addresstype=nil, certsource=nil, switchoption=nil, certid=nil, sslminversion=nil, encryptionmode=nil)
          @InstanceId = instanceid
          @AddressType = addresstype
          @CertSource = certsource
          @SwitchOption = switchoption
          @CertId = certid
          @SSLMinVersion = sslminversion
          @EncryptionMode = encryptionmode
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AddressType = params['AddressType']
          @CertSource = params['CertSource']
          @SwitchOption = params['SwitchOption']
          @CertId = params['CertId']
          @SSLMinVersion = params['SSLMinVersion']
          @EncryptionMode = params['EncryptionMode']
        end
      end

      # OpenSSL返回参数结构体
      class OpenSSLResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID。</p>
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

      # 安全组出站规则
      class Outbound < TencentCloud::Common::AbstractModel
        # @param Action: 策略，ACCEPT或者DROP。
        # @type Action: String
        # @param AddressModule: 地址组id代表的地址集合。
        # @type AddressModule: String
        # @param CidrIp: 来源Ip或Ip段，例如192.168.0.0/16。
        # @type CidrIp: String
        # @param Desc: 描述。
        # @type Desc: String
        # @param IpProtocol: 网络协议，支持udp、tcp等。
        # @type IpProtocol: String
        # @param PortRange: 端口。
        # @type PortRange: String
        # @param ServiceModule: 服务组id代表的协议和端口集合。
        # @type ServiceModule: String
        # @param Id: 安全组id代表的地址集合。
        # @type Id: String

        attr_accessor :Action, :AddressModule, :CidrIp, :Desc, :IpProtocol, :PortRange, :ServiceModule, :Id

        def initialize(action=nil, addressmodule=nil, cidrip=nil, desc=nil, ipprotocol=nil, portrange=nil, servicemodule=nil, id=nil)
          @Action = action
          @AddressModule = addressmodule
          @CidrIp = cidrip
          @Desc = desc
          @IpProtocol = ipprotocol
          @PortRange = portrange
          @ServiceModule = servicemodule
          @Id = id
        end

        def deserialize(params)
          @Action = params['Action']
          @AddressModule = params['AddressModule']
          @CidrIp = params['CidrIp']
          @Desc = params['Desc']
          @IpProtocol = params['IpProtocol']
          @PortRange = params['PortRange']
          @ServiceModule = params['ServiceModule']
          @Id = params['Id']
        end
      end

      # 参数模板信息
      class ParamTemplateInfo < TencentCloud::Common::AbstractModel
        # @param TemplateId: 参数模板 ID。
        # @type TemplateId: String
        # @param Name: 参数模板名称。
        # @type Name: String
        # @param Description: 参数模板描述。
        # @type Description: String
        # @param ProductType: 实例类型。
        # - 2：Redis 2.8内存版（标准架构）。
        # - 3：CKV 3.2内存版（标准架构）。
        # - 4：CKV 3.2内存版（集群架构）。
        # - 5：Redis 2.8内存版（单机）。
        # - 6：Redis 4.0内存版（标准架构）。
        # - 7：Redis 4.0内存版（集群架构）。
        # - 8：Redis 5.0内存版（标准架构）。
        # - 9：Redis 5.0内存版（集群架构）。
        # - 15：Redis 6.2内存版（标准架构）。
        # - 16：Redis 6.2内存版（集群架构）。
        # @type ProductType: Integer

        attr_accessor :TemplateId, :Name, :Description, :ProductType

        def initialize(templateid=nil, name=nil, description=nil, producttype=nil)
          @TemplateId = templateid
          @Name = name
          @Description = description
          @ProductType = producttype
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @Name = params['Name']
          @Description = params['Description']
          @ProductType = params['ProductType']
        end
      end

      # Redis参数模板参数详情
      class ParameterDetail < TencentCloud::Common::AbstractModel
        # @param Name: 参数名称。
        # @type Name: String
        # @param ParamType: 参数类型。
        # @type ParamType: String
        # @param Default: 参数默认值。
        # @type Default: String
        # @param Description: 参数描述。
        # @type Description: String
        # @param CurrentValue: 参数当前值。
        # @type CurrentValue: String
        # @param NeedReboot: 修改参数后，是否需要重启数据库以使参数生效。
        # - 0：不需要重启。
        # - 1：需要重启。
        # @type NeedReboot: Integer
        # @param Max: 参数允许的最大值。
        # @type Max: String
        # @param Min: 参数允许的最小值。
        # @type Min: String
        # @param EnumValue: 参数可选枚举值。如果为非枚举参数，则为空。
        # @type EnumValue: Array

        attr_accessor :Name, :ParamType, :Default, :Description, :CurrentValue, :NeedReboot, :Max, :Min, :EnumValue

        def initialize(name=nil, paramtype=nil, default=nil, description=nil, currentvalue=nil, needreboot=nil, max=nil, min=nil, enumvalue=nil)
          @Name = name
          @ParamType = paramtype
          @Default = default
          @Description = description
          @CurrentValue = currentvalue
          @NeedReboot = needreboot
          @Max = max
          @Min = min
          @EnumValue = enumvalue
        end

        def deserialize(params)
          @Name = params['Name']
          @ParamType = params['ParamType']
          @Default = params['Default']
          @Description = params['Description']
          @CurrentValue = params['CurrentValue']
          @NeedReboot = params['NeedReboot']
          @Max = params['Max']
          @Min = params['Min']
          @EnumValue = params['EnumValue']
        end
      end

      # Redis实例级密码复杂度
      class PasswordPolicy < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否启用实例级密码复杂度策略。</p><ul><li>true：开启。所有密码变动（创建/重置）必须通过下方定义的复杂度校验。</li><li>false：关闭。不进行复杂度过滤。</li></ul><p>默认值：false</p>
        # @type Enabled: Boolean
        # @param MinLetterCount: <p>大小写字母最小字符数。</p><ul><li>取值范围：[1,16]。</li><li>默认值：1。</li></ul>
        # @type MinLetterCount: Integer
        # @param MinDigitCount: <p>数字字符的最小字符数。</p><ul><li>取值范围：[1,16]。</li><li>默认值：1。</li></ul>
        # @type MinDigitCount: Integer
        # @param MinSpecialCount: <p>特殊字符最小字符数。</p><ul><li>取值范围：[1,16]。</li><li>默认值：1。</li></ul>
        # @type MinSpecialCount: Integer
        # @param MinLength: <p>密码的最小总长度（字符数）。</p><ul><li>取值范围：[8, 64]。</li><li>默认值：8。</li><li>约束限制：密码的最小总长度必须大于或等于 MinLetterCount 、MinDigitCount 与 MinSpecialCount 三个参数之和。</li></ul>
        # @type MinLength: Integer

        attr_accessor :Enabled, :MinLetterCount, :MinDigitCount, :MinSpecialCount, :MinLength

        def initialize(enabled=nil, minlettercount=nil, mindigitcount=nil, minspecialcount=nil, minlength=nil)
          @Enabled = enabled
          @MinLetterCount = minlettercount
          @MinDigitCount = mindigitcount
          @MinSpecialCount = minspecialcount
          @MinLength = minlength
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @MinLetterCount = params['MinLetterCount']
          @MinDigitCount = params['MinDigitCount']
          @MinSpecialCount = params['MinSpecialCount']
          @MinLength = params['MinLength']
        end
      end

      # 产品信息
      class ProductConf < TencentCloud::Common::AbstractModel
        # @param Type: 产品类型。
        # - 2：Redis 2.8内存版（标准架构）。
        # - 3：CKV 3.2内存版（标准架构）。
        # - 4：CKV 3.2内存版（集群架构）。
        # - 5：Redis 2.8内存版（单机）。
        # - 6：Redis 4.0内存版（标准架构）。
        # - 7：Redis 4.0内存版（集群架构）。
        # - 8：Redis 5.0内存版（标准架构）。
        # - 9：Redis 5.0内存版（集群架构）。
        # - 15：Redis 6.2内存版（标准架构）。
        # - 16：Redis 6.2内存版（集群架构）。
        # @type Type: Integer
        # @param TypeName: 产品名称。包括：Redis 主从版、CKV 主从版、CKV 集群版、Redis 单机版、Redis 集群版。
        # @type TypeName: String
        # @param MinBuyNum: 购买时的最小数量。
        # @type MinBuyNum: Integer
        # @param MaxBuyNum: 购买时的最大数量。
        # @type MaxBuyNum: Integer
        # @param Saleout: 产品是否售罄。
        # - true：售罄。
        # - false：未售罄。
        # @type Saleout: Boolean
        # @param Engine: 产品引擎。Redis 或者 CKV。
        # @type Engine: String
        # @param Version: 兼容版本。包括：Redis-2.8、Redis-3.2、Redis-4.0、Redis-5.0、Redis-6.2。
        # @type Version: String
        # @param TotalSize: 规格总大小，单位GB。
        # @type TotalSize: Array
        # @param ShardSize: 每个分片大小，单位GB。
        # @type ShardSize: Array
        # @param ReplicaNum: 副本数量。
        # @type ReplicaNum: Array
        # @param ShardNum: 分片数量。
        # @type ShardNum: Array
        # @param PayMode: 支持的计费模式。
        # - 1：包年包月。
        # - 0：按量计费。
        # @type PayMode: String
        # @param EnableRepicaReadOnly: 该参数名因存在拼写不规范的问题，建议使用**EnableReplicaReadOnly**参数取代。其含义为是否支持副本只读。
        # - true：支持副本只读。
        # - false：不支持。
        # @type EnableRepicaReadOnly: Boolean
        # @param EnableReplicaReadOnly: 是否支持副本只读。
        # - true：支持副本只读。
        # - false：不支持。
        # @type EnableReplicaReadOnly: Boolean

        attr_accessor :Type, :TypeName, :MinBuyNum, :MaxBuyNum, :Saleout, :Engine, :Version, :TotalSize, :ShardSize, :ReplicaNum, :ShardNum, :PayMode, :EnableRepicaReadOnly, :EnableReplicaReadOnly
        extend Gem::Deprecate
        deprecate :EnableRepicaReadOnly, :none, 2026, 12
        deprecate :EnableRepicaReadOnly=, :none, 2026, 12

        def initialize(type=nil, typename=nil, minbuynum=nil, maxbuynum=nil, saleout=nil, engine=nil, version=nil, totalsize=nil, shardsize=nil, replicanum=nil, shardnum=nil, paymode=nil, enablerepicareadonly=nil, enablereplicareadonly=nil)
          @Type = type
          @TypeName = typename
          @MinBuyNum = minbuynum
          @MaxBuyNum = maxbuynum
          @Saleout = saleout
          @Engine = engine
          @Version = version
          @TotalSize = totalsize
          @ShardSize = shardsize
          @ReplicaNum = replicanum
          @ShardNum = shardnum
          @PayMode = paymode
          @EnableRepicaReadOnly = enablerepicareadonly
          @EnableReplicaReadOnly = enablereplicareadonly
        end

        def deserialize(params)
          @Type = params['Type']
          @TypeName = params['TypeName']
          @MinBuyNum = params['MinBuyNum']
          @MaxBuyNum = params['MaxBuyNum']
          @Saleout = params['Saleout']
          @Engine = params['Engine']
          @Version = params['Version']
          @TotalSize = params['TotalSize']
          @ShardSize = params['ShardSize']
          @ReplicaNum = params['ReplicaNum']
          @ShardNum = params['ShardNum']
          @PayMode = params['PayMode']
          @EnableRepicaReadOnly = params['EnableRepicaReadOnly']
          @EnableReplicaReadOnly = params['EnableReplicaReadOnly']
        end
      end

      # Proxy节点信息。
      class ProxyNodes < TencentCloud::Common::AbstractModel
        # @param NodeId: 节点 ID。
        # @type NodeId: String
        # @param ZoneId: 可用区 ID。
        # @type ZoneId: Integer

        attr_accessor :NodeId, :ZoneId

        def initialize(nodeid=nil, zoneid=nil)
          @NodeId = nodeid
          @ZoneId = zoneid
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @ZoneId = params['ZoneId']
        end
      end

      # 实例的备份数组
      class RedisBackupSet < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>备份开始时间。</p>
        # @type StartTime: String
        # @param BackupId: <p>备份任务ID。</p>
        # @type BackupId: String
        # @param BackupType: <p>备份类型。</p><p>枚举值：</p><ul><li>0： 用户发起的手动备份</li><li>1： 凌晨系统发起的自动备份</li><li>2： 变配触发的备份</li></ul>
        # @type BackupType: String
        # @param Status: <p>备份状态。 </p><ul><li>1：备份被其它流程锁定。</li><li>2：备份正常，没有被任何流程锁定。</li><li>-1：备份已过期。</li><li>3：备份正在被导出。</li><li>4：备份导出成功。</li></ul>
        # @type Status: Integer
        # @param Remark: <p>备份的备注信息。</p>
        # @type Remark: String
        # @param Locked: <p>备份是否被锁定。</p><ul><li>0：未被锁定。</li><li>1：已被锁定。</li></ul>
        # @type Locked: Integer
        # @param BackupSize: <p>内部字段，用户可忽略。</p>
        # @type BackupSize: Integer
        # @param FullBackup: <p>内部字段，用户可忽略。</p>
        # @type FullBackup: Integer
        # @param InstanceType: <p>内部字段，用户可忽略。</p>
        # @type InstanceType: Integer
        # @param InstanceId: <p>实例 ID。</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称。</p>
        # @type InstanceName: String
        # @param Region: <p>本地备份所在地域。</p>
        # @type Region: String
        # @param EndTime: <p>备份结束时间。</p>
        # @type EndTime: String
        # @param FileType: <p>备份文件类型。</p>
        # @type FileType: String
        # @param ExpireTime: <p>备份文件过期时间。</p>
        # @type ExpireTime: String
        # @param Encrypted: <p>备份文件是否加密</p>
        # @type Encrypted: Boolean

        attr_accessor :StartTime, :BackupId, :BackupType, :Status, :Remark, :Locked, :BackupSize, :FullBackup, :InstanceType, :InstanceId, :InstanceName, :Region, :EndTime, :FileType, :ExpireTime, :Encrypted

        def initialize(starttime=nil, backupid=nil, backuptype=nil, status=nil, remark=nil, locked=nil, backupsize=nil, fullbackup=nil, instancetype=nil, instanceid=nil, instancename=nil, region=nil, endtime=nil, filetype=nil, expiretime=nil, encrypted=nil)
          @StartTime = starttime
          @BackupId = backupid
          @BackupType = backuptype
          @Status = status
          @Remark = remark
          @Locked = locked
          @BackupSize = backupsize
          @FullBackup = fullbackup
          @InstanceType = instancetype
          @InstanceId = instanceid
          @InstanceName = instancename
          @Region = region
          @EndTime = endtime
          @FileType = filetype
          @ExpireTime = expiretime
          @Encrypted = encrypted
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @BackupId = params['BackupId']
          @BackupType = params['BackupType']
          @Status = params['Status']
          @Remark = params['Remark']
          @Locked = params['Locked']
          @BackupSize = params['BackupSize']
          @FullBackup = params['FullBackup']
          @InstanceType = params['InstanceType']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Region = params['Region']
          @EndTime = params['EndTime']
          @FileType = params['FileType']
          @ExpireTime = params['ExpireTime']
          @Encrypted = params['Encrypted']
        end
      end

      # 单个实例信息
      class RedisCommonInstanceList < TencentCloud::Common::AbstractModel
        # @param InstanceName: 实例名称。
        # @type InstanceName: String
        # @param InstanceId: 实例 ID。
        # @type InstanceId: String
        # @param AppId: 用户APPID。APPID是与账号ID有唯一对应关系的应用 ID，部分腾讯云产品会使用此 APPID。
        # @type AppId: Integer
        # @param ProjectId: 实例所属项目 ID。
        # @type ProjectId: Integer
        # @param Region: 实例接入区域。
        # @type Region: String
        # @param Zone: 实例接入可用区。
        # @type Zone: String
        # @param VpcId: 实例私有网络 ID。
        # @type VpcId: String
        # @param SubnetId: 私有网络所属子网 ID。
        # @type SubnetId: String
        # @param Status: 实例状态信息。
        # - 1-流程中。
        # - 2-运行中。
        # - -2-实例已隔离。
        # - -3-实例待回收。
        # - -4-实例已删除。
        # @type Status: String
        # @param Vips: 实例私有网络 IP 地址。
        # @type Vips: Array
        # @param Vport: 实例网络端口。
        # @type Vport: Integer
        # @param Createtime: 实例创建时间。
        # @type Createtime: String
        # @param PayMode: 计费类型。
        # - 0：按量计费。
        # - 1：包年包月。
        # @type PayMode: Integer
        # @param NetType: 网络类型。
        # - 0：基础网络。
        # - 1：VPC 网络。
        # @type NetType: Integer

        attr_accessor :InstanceName, :InstanceId, :AppId, :ProjectId, :Region, :Zone, :VpcId, :SubnetId, :Status, :Vips, :Vport, :Createtime, :PayMode, :NetType

        def initialize(instancename=nil, instanceid=nil, appid=nil, projectid=nil, region=nil, zone=nil, vpcid=nil, subnetid=nil, status=nil, vips=nil, vport=nil, createtime=nil, paymode=nil, nettype=nil)
          @InstanceName = instancename
          @InstanceId = instanceid
          @AppId = appid
          @ProjectId = projectid
          @Region = region
          @Zone = zone
          @VpcId = vpcid
          @SubnetId = subnetid
          @Status = status
          @Vips = vips
          @Vport = vport
          @Createtime = createtime
          @PayMode = paymode
          @NetType = nettype
        end

        def deserialize(params)
          @InstanceName = params['InstanceName']
          @InstanceId = params['InstanceId']
          @AppId = params['AppId']
          @ProjectId = params['ProjectId']
          @Region = params['Region']
          @Zone = params['Zone']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Status = params['Status']
          @Vips = params['Vips']
          @Vport = params['Vport']
          @Createtime = params['Createtime']
          @PayMode = params['PayMode']
          @NetType = params['NetType']
        end
      end

      # 实例事件信息
      class RedisInstanceEvent < TencentCloud::Common::AbstractModel
        # @param ID: 事件 ID。
        # @type ID: Integer
        # @param InstanceId: 实例 ID。
        # @type InstanceId: String
        # @param InstanceName: 实例名称。
        # @type InstanceName: String
        # @param Type: 事件类型，当前仅支持配置实例迁移、资源腾挪、机房裁撤相关的运维操作。该参数仅支持配置为 **InstanceMigration**。
        # @type Type: String
        # @param Grade: 事件等级根据其影响严重程度和紧急程度进行分级，由重至轻依次为关键、重要、中等、一般。
        # - Critical：关键
        # - High：重要
        # - Middle：中等
        # - Low：一般
        # @type Grade: String
        # @param ExecutionDate: 事件计划执行日期。
        # @type ExecutionDate: String
        # @param StartTime: 事件计划执行开始时间。
        # @type StartTime: String
        # @param EndTime: 事件计划执行结束时间。
        # @type EndTime: String
        # @param LatestExecutionDate: 运维事件最迟执行的日期，即该事件必须在该日期之前完成，否则可能会对业务产生影响。
        # @type LatestExecutionDate: String
        # @param Status: 事件当前状态。
        # - Waiting：未到达执行日期或不在维护时间窗内的事件。
        # - Running：在维护时间窗内，正在执行维护的事件。
        # - Finished：已全部完成维护的事件。
        # - Canceled：已取消执行的事件。
        # @type Status: String
        # @param TaskEndTime: 事件执行任务完成时间。
        # @type TaskEndTime: String
        # @param EffectInfo: 事件影响信息。
        # @type EffectInfo: String
        # @param InitialExecutionDate: 事件最初计划执行日期。
        # @type InitialExecutionDate: String

        attr_accessor :ID, :InstanceId, :InstanceName, :Type, :Grade, :ExecutionDate, :StartTime, :EndTime, :LatestExecutionDate, :Status, :TaskEndTime, :EffectInfo, :InitialExecutionDate

        def initialize(id=nil, instanceid=nil, instancename=nil, type=nil, grade=nil, executiondate=nil, starttime=nil, endtime=nil, latestexecutiondate=nil, status=nil, taskendtime=nil, effectinfo=nil, initialexecutiondate=nil)
          @ID = id
          @InstanceId = instanceid
          @InstanceName = instancename
          @Type = type
          @Grade = grade
          @ExecutionDate = executiondate
          @StartTime = starttime
          @EndTime = endtime
          @LatestExecutionDate = latestexecutiondate
          @Status = status
          @TaskEndTime = taskendtime
          @EffectInfo = effectinfo
          @InitialExecutionDate = initialexecutiondate
        end

        def deserialize(params)
          @ID = params['ID']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Type = params['Type']
          @Grade = params['Grade']
          @ExecutionDate = params['ExecutionDate']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @LatestExecutionDate = params['LatestExecutionDate']
          @Status = params['Status']
          @TaskEndTime = params['TaskEndTime']
          @EffectInfo = params['EffectInfo']
          @InitialExecutionDate = params['InitialExecutionDate']
        end
      end

      # Redis节点的运行信息
      class RedisNode < TencentCloud::Common::AbstractModel
        # @param Keys: Redis 节点上 Key 的个数。
        # @type Keys: Integer
        # @param Slot: Redis 节点 Slot 分布范围。例如：0-5460。
        # @type Slot: String
        # @param NodeId: 节点的序列 ID。
        # @type NodeId: String
        # @param Status: 节点的状态。
        # @type Status: String
        # @param Role: 节点角色。
        # @type Role: String

        attr_accessor :Keys, :Slot, :NodeId, :Status, :Role

        def initialize(keys=nil, slot=nil, nodeid=nil, status=nil, role=nil)
          @Keys = keys
          @Slot = slot
          @NodeId = nodeid
          @Status = status
          @Role = role
        end

        def deserialize(params)
          @Keys = params['Keys']
          @Slot = params['Slot']
          @NodeId = params['NodeId']
          @Status = params['Status']
          @Role = params['Role']
        end
      end

      # 描述 Redis 实例的主节点或者副本节点信息。
      class RedisNodeInfo < TencentCloud::Common::AbstractModel
        # @param NodeType: 节点类型。<ul><li>0：为主节点。</li><li>1：为副本节点。</li></ul>
        # @type NodeType: Integer
        # @param NodeId: 主节点或者副本节点的 ID。<ul><li>该参数用于创建 Redis 实例接口[CreateInstances](https://cloud.tencent.com/document/product/239/20026) 并不需要设置，而用于变更实例配置的接口 [UpgradeInstance](https://cloud.tencent.com/document/product/239/20013) 删除副本时才需要设置。</li><li>该参数可使用接口 [DescribeInstances](https://cloud.tencent.com/document/product/239/20018) 获取Integer类型的节点 ID。</li></ul>
        # @type NodeId: Integer
        # @param ZoneId: 主节点或者副本节点的可用区 ID。
        # @type ZoneId: Integer
        # @param ZoneName: 主节点或者副本节点的可用区名称。
        # @type ZoneName: String

        attr_accessor :NodeType, :NodeId, :ZoneId, :ZoneName

        def initialize(nodetype=nil, nodeid=nil, zoneid=nil, zonename=nil)
          @NodeType = nodetype
          @NodeId = nodeid
          @ZoneId = zoneid
          @ZoneName = zonename
        end

        def deserialize(params)
          @NodeType = params['NodeType']
          @NodeId = params['NodeId']
          @ZoneId = params['ZoneId']
          @ZoneName = params['ZoneName']
        end
      end

      # Redis节点信息
      class RedisNodes < TencentCloud::Common::AbstractModel
        # @param NodeId: 节点 ID。
        # @type NodeId: String
        # @param NodeRole: 节点角色。
        # @type NodeRole: String
        # @param ClusterId: 分片 ID。
        # @type ClusterId: Integer
        # @param ZoneId: 可用区 ID。
        # @type ZoneId: Integer

        attr_accessor :NodeId, :NodeRole, :ClusterId, :ZoneId

        def initialize(nodeid=nil, noderole=nil, clusterid=nil, zoneid=nil)
          @NodeId = nodeid
          @NodeRole = noderole
          @ClusterId = clusterid
          @ZoneId = zoneid
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @NodeRole = params['NodeRole']
          @ClusterId = params['ClusterId']
          @ZoneId = params['ZoneId']
        end
      end

      # 地域信息
      class RegionConf < TencentCloud::Common::AbstractModel
        # @param RegionId: 地域ID
        # @type RegionId: String
        # @param RegionName: 地域名称
        # @type RegionName: String
        # @param RegionShortName: 地域简称
        # @type RegionShortName: String
        # @param Area: 地域所在大区名称
        # @type Area: String
        # @param ZoneSet: 可用区信息
        # @type ZoneSet: Array

        attr_accessor :RegionId, :RegionName, :RegionShortName, :Area, :ZoneSet

        def initialize(regionid=nil, regionname=nil, regionshortname=nil, area=nil, zoneset=nil)
          @RegionId = regionid
          @RegionName = regionname
          @RegionShortName = regionshortname
          @Area = area
          @ZoneSet = zoneset
        end

        def deserialize(params)
          @RegionId = params['RegionId']
          @RegionName = params['RegionName']
          @RegionShortName = params['RegionShortName']
          @Area = params['Area']
          unless params['ZoneSet'].nil?
            @ZoneSet = []
            params['ZoneSet'].each do |i|
              zonecapacityconf_tmp = ZoneCapacityConf.new
              zonecapacityconf_tmp.deserialize(i)
              @ZoneSet << zonecapacityconf_tmp
            end
          end
        end
      end

      # ReleaseWanAddress请求参数结构体
      class ReleaseWanAddressRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # ReleaseWanAddress返回参数结构体
      class ReleaseWanAddressResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: 异步流程ID
        # @type FlowId: Integer
        # @param WanStatus: 关闭外网的状态
        # @type WanStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FlowId, :WanStatus, :RequestId

        def initialize(flowid=nil, wanstatus=nil, requestid=nil)
          @FlowId = flowid
          @WanStatus = wanstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @FlowId = params['FlowId']
          @WanStatus = params['WanStatus']
          @RequestId = params['RequestId']
        end
      end

      # RemoveReplicationGroup请求参数结构体
      class RemoveReplicationGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 复制组ID。请登录 [Redis控制台的全球复制](https://console.cloud.tencent.com/redis/replication) 页面获取复制组 ID。
        # @type GroupId: String

        attr_accessor :GroupId

        def initialize(groupid=nil)
          @GroupId = groupid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
        end
      end

      # RemoveReplicationGroup返回参数结构体
      class RemoveReplicationGroupResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # RemoveReplicationInstance请求参数结构体
      class RemoveReplicationInstanceRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 复制组 ID。例如：crs-rpl-m3zt****。请登录[Redis 控制台](https://console.cloud.tencent.com/redis/replication)的全球复制组列表获取复制组 ID。
        # @type GroupId: String
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param SyncType: 数据同步类型。
        # - true：需数据强同步。
        # - false：无需强同步，仅限删除主实例。
        # @type SyncType: Boolean

        attr_accessor :GroupId, :InstanceId, :SyncType

        def initialize(groupid=nil, instanceid=nil, synctype=nil)
          @GroupId = groupid
          @InstanceId = instanceid
          @SyncType = synctype
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @InstanceId = params['InstanceId']
          @SyncType = params['SyncType']
        end
      end

      # RemoveReplicationInstance返回参数结构体
      class RemoveReplicationInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 异步任务ID。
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

      # RenewInstance请求参数结构体
      class RenewInstanceRequest < TencentCloud::Common::AbstractModel
        # @param Period: 购买时长。
        # - 单位：月。
        # - 取值范围 [1,2,3,4,5,6,7,8,9,10,11,12,24,36]。
        # @type Period: Integer
        # @param InstanceId: 实例 ID，请登录 [Redis 控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param ModifyPayMode: 标识是否修改计费模式。
        # - 当前实例计费模式为按量计费方式，预转换为包年包月而续费，请指定该参数为 <b>prepaid</b>。
        # - 当前实例计费模式为包年包月方式，可不设置该参数。
        # @type ModifyPayMode: String

        attr_accessor :Period, :InstanceId, :ModifyPayMode

        def initialize(period=nil, instanceid=nil, modifypaymode=nil)
          @Period = period
          @InstanceId = instanceid
          @ModifyPayMode = modifypaymode
        end

        def deserialize(params)
          @Period = params['Period']
          @InstanceId = params['InstanceId']
          @ModifyPayMode = params['ModifyPayMode']
        end
      end

      # RenewInstance返回参数结构体
      class RenewInstanceResponse < TencentCloud::Common::AbstractModel
        # @param DealId: 交易ID。
        # @type DealId: String
        # @param DealName: 订单号。
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealId, :DealName, :RequestId
        extend Gem::Deprecate
        deprecate :DealId, :none, 2026, 12
        deprecate :DealId=, :none, 2026, 12

        def initialize(dealid=nil, dealname=nil, requestid=nil)
          @DealId = dealid
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @DealId = params['DealId']
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # 实例节点组信息
      class ReplicaGroup < TencentCloud::Common::AbstractModel
        # @param GroupId: 节点组 ID。
        # @type GroupId: Integer
        # @param GroupName: 节点组的名称，主节点为空。
        # @type GroupName: String
        # @param ZoneId: 节点的可用区ID，比如ap-guangzhou-1
        # @type ZoneId: String
        # @param Role: 节点组类型，master为主节点，replica为副本节点。
        # @type Role: String
        # @param RedisNodes: 节点组节点列表
        # @type RedisNodes: Array

        attr_accessor :GroupId, :GroupName, :ZoneId, :Role, :RedisNodes

        def initialize(groupid=nil, groupname=nil, zoneid=nil, role=nil, redisnodes=nil)
          @GroupId = groupid
          @GroupName = groupname
          @ZoneId = zoneid
          @Role = role
          @RedisNodes = redisnodes
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @ZoneId = params['ZoneId']
          @Role = params['Role']
          unless params['RedisNodes'].nil?
            @RedisNodes = []
            params['RedisNodes'].each do |i|
              redisnode_tmp = RedisNode.new
              redisnode_tmp.deserialize(i)
              @RedisNodes << redisnode_tmp
            end
          end
        end
      end

      # ResetPassword请求参数结构体
      class ResetPasswordRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param Password: 重置的密码。若切换为免密实例时，可不配置该参数。
        # - 长度8-32位, 推荐使用12位以上的密码。
        # - 不能以"/"开头。
        # - 至少包含小写字母a- z、大写字母A - Z、数字0 - 9、特殊字符 ()~!@#$%^&*-+=_|{}[]:;<>,.?/中的两项。
        # @type Password: String
        # @param NoAuth: 是否切换免密实例。
        # - false：切换为非免密码实例。默认 false。
        # - true：切换为免密码实例。
        # @type NoAuth: Boolean
        # @param EncryptPassword: 是否加密密码。
        # - false：非加密密码。默认 false。
        # - true：加密密码。
        # @type EncryptPassword: Boolean

        attr_accessor :InstanceId, :Password, :NoAuth, :EncryptPassword

        def initialize(instanceid=nil, password=nil, noauth=nil, encryptpassword=nil)
          @InstanceId = instanceid
          @Password = password
          @NoAuth = noauth
          @EncryptPassword = encryptpassword
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Password = params['Password']
          @NoAuth = params['NoAuth']
          @EncryptPassword = params['EncryptPassword']
        end
      end

      # ResetPassword返回参数结构体
      class ResetPasswordResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID（修改密码时的任务ID，如果时切换免密码或者非免密码实例，则无需关注此返回值）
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

      # redis独享集群资源包
      class ResourceBundle < TencentCloud::Common::AbstractModel
        # @param ResourceBundleName: 资源包名称
        # @type ResourceBundleName: String
        # @param AvailableMemory: 可售卖内存，单位：GB
        # @type AvailableMemory: Integer
        # @param Count: 资源包个数
        # @type Count: Integer

        attr_accessor :ResourceBundleName, :AvailableMemory, :Count

        def initialize(resourcebundlename=nil, availablememory=nil, count=nil)
          @ResourceBundleName = resourcebundlename
          @AvailableMemory = availablememory
          @Count = count
        end

        def deserialize(params)
          @ResourceBundleName = params['ResourceBundleName']
          @AvailableMemory = params['AvailableMemory']
          @Count = params['Count']
        end
      end

      # API购买实例绑定标签
      class ResourceTag < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签Key。
        # @type TagKey: String
        # @param TagValue: 标签 Key 对应的 Value。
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

      # RestoreInstance请求参数结构体
      class RestoreInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 待操作的实例ID，可通过 [DescribeInstances](https://cloud.tencent.com/document/product/239/20018) 接口返回值中的 InstanceId 获取。
        # @type InstanceId: String
        # @param BackupId: 备份ID，可通过 [DescribeInstanceBackups](https://cloud.tencent.com/document/product/239/20011) 接口返回的参数 RedisBackupSet 获取。
        # @type BackupId: String
        # @param Password: 实例密码，恢复实例时，需要校验实例密码（免密实例不需要传密码）
        # @type Password: String

        attr_accessor :InstanceId, :BackupId, :Password

        def initialize(instanceid=nil, backupid=nil, password=nil)
          @InstanceId = instanceid
          @BackupId = backupid
          @Password = password
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @BackupId = params['BackupId']
          @Password = params['Password']
        end
      end

      # RestoreInstance返回参数结构体
      class RestoreInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可通过 DescribeTaskInfo 接口查询任务执行状态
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

      # 秒级备份不存在的时间戳范围
      class SecondLevelBackupMissingTimestamps < TencentCloud::Common::AbstractModel
        # @param StartTimeStamp: 开始时间戳
        # @type StartTimeStamp: Integer
        # @param EndTimeStamp: 结束时间戳
        # @type EndTimeStamp: Integer

        attr_accessor :StartTimeStamp, :EndTimeStamp

        def initialize(starttimestamp=nil, endtimestamp=nil)
          @StartTimeStamp = starttimestamp
          @EndTimeStamp = endtimestamp
        end

        def deserialize(params)
          @StartTimeStamp = params['StartTimeStamp']
          @EndTimeStamp = params['EndTimeStamp']
        end
      end

      # 安全组规则
      class SecurityGroup < TencentCloud::Common::AbstractModel
        # @param CreateTime: 创建时间，时间格式：yyyy-mm-dd hh:mm:ss。
        # @type CreateTime: String
        # @param ProjectId: 项目ID。
        # @type ProjectId: Integer
        # @param SecurityGroupId: 安全组ID。
        # @type SecurityGroupId: String
        # @param SecurityGroupName: 安全组名称。
        # @type SecurityGroupName: String
        # @param SecurityGroupRemark: 安全组备注。
        # @type SecurityGroupRemark: String
        # @param Outbound: 出站规则。
        # @type Outbound: Array
        # @param Inbound: 入站规则。
        # @type Inbound: Array

        attr_accessor :CreateTime, :ProjectId, :SecurityGroupId, :SecurityGroupName, :SecurityGroupRemark, :Outbound, :Inbound

        def initialize(createtime=nil, projectid=nil, securitygroupid=nil, securitygroupname=nil, securitygroupremark=nil, outbound=nil, inbound=nil)
          @CreateTime = createtime
          @ProjectId = projectid
          @SecurityGroupId = securitygroupid
          @SecurityGroupName = securitygroupname
          @SecurityGroupRemark = securitygroupremark
          @Outbound = outbound
          @Inbound = inbound
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @ProjectId = params['ProjectId']
          @SecurityGroupId = params['SecurityGroupId']
          @SecurityGroupName = params['SecurityGroupName']
          @SecurityGroupRemark = params['SecurityGroupRemark']
          unless params['Outbound'].nil?
            @Outbound = []
            params['Outbound'].each do |i|
              outbound_tmp = Outbound.new
              outbound_tmp.deserialize(i)
              @Outbound << outbound_tmp
            end
          end
          unless params['Inbound'].nil?
            @Inbound = []
            params['Inbound'].each do |i|
              inbound_tmp = Inbound.new
              inbound_tmp.deserialize(i)
              @Inbound << inbound_tmp
            end
          end
        end
      end

      # 安全组详情
      class SecurityGroupDetail < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID。
        # @type ProjectId: Integer
        # @param CreateTime: 创建安全组的时间。
        # @type CreateTime: String
        # @param SecurityGroupId: 安全组 ID。
        # @type SecurityGroupId: String
        # @param SecurityGroupName: 安全组名称。
        # @type SecurityGroupName: String
        # @param SecurityGroupRemark: 安全组标记。
        # @type SecurityGroupRemark: String
        # @param InboundRule: 安全组入站规则，即控制访问数据库的来源。
        # @type InboundRule: Array
        # @param OutboundRule: 安全组出站规则。
        # @type OutboundRule: Array

        attr_accessor :ProjectId, :CreateTime, :SecurityGroupId, :SecurityGroupName, :SecurityGroupRemark, :InboundRule, :OutboundRule

        def initialize(projectid=nil, createtime=nil, securitygroupid=nil, securitygroupname=nil, securitygroupremark=nil, inboundrule=nil, outboundrule=nil)
          @ProjectId = projectid
          @CreateTime = createtime
          @SecurityGroupId = securitygroupid
          @SecurityGroupName = securitygroupname
          @SecurityGroupRemark = securitygroupremark
          @InboundRule = inboundrule
          @OutboundRule = outboundrule
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @CreateTime = params['CreateTime']
          @SecurityGroupId = params['SecurityGroupId']
          @SecurityGroupName = params['SecurityGroupName']
          @SecurityGroupRemark = params['SecurityGroupRemark']
          unless params['InboundRule'].nil?
            @InboundRule = []
            params['InboundRule'].each do |i|
              securitygroupsinboundandoutbound_tmp = SecurityGroupsInboundAndOutbound.new
              securitygroupsinboundandoutbound_tmp.deserialize(i)
              @InboundRule << securitygroupsinboundandoutbound_tmp
            end
          end
          unless params['OutboundRule'].nil?
            @OutboundRule = []
            params['OutboundRule'].each do |i|
              securitygroupsinboundandoutbound_tmp = SecurityGroupsInboundAndOutbound.new
              securitygroupsinboundandoutbound_tmp.deserialize(i)
              @OutboundRule << securitygroupsinboundandoutbound_tmp
            end
          end
        end
      end

      # 安全组出入规则
      class SecurityGroupsInboundAndOutbound < TencentCloud::Common::AbstractModel
        # @param Action: 标识出入数据库的IP与端口是否被允许。
        # - ACCEPT：允许。
        # - DROP：不允许。
        # @type Action: String
        # @param Ip: 出入数据库的IP地址
        # @type Ip: String
        # @param Port: 端口号。
        # @type Port: String
        # @param Proto: 协议类型。
        # @type Proto: String

        attr_accessor :Action, :Ip, :Port, :Proto

        def initialize(action=nil, ip=nil, port=nil, proto=nil)
          @Action = action
          @Ip = ip
          @Port = port
          @Proto = proto
        end

        def deserialize(params)
          @Action = params['Action']
          @Ip = params['Ip']
          @Port = params['Port']
          @Proto = params['Proto']
        end
      end

      # 访问命令
      class SourceCommand < TencentCloud::Common::AbstractModel
        # @param Cmd: 命令名称。
        # @type Cmd: String
        # @param Count: 执行次数。
        # @type Count: Integer

        attr_accessor :Cmd, :Count

        def initialize(cmd=nil, count=nil)
          @Cmd = cmd
          @Count = count
        end

        def deserialize(params)
          @Cmd = params['Cmd']
          @Count = params['Count']
        end
      end

      # 访问来源信息
      class SourceInfo < TencentCloud::Common::AbstractModel
        # @param Ip: 来源 IP 地址。
        # @type Ip: String
        # @param Conn: 客户端连接数量。
        # @type Conn: Integer
        # @param Cmd: 命令
        # @type Cmd: Integer

        attr_accessor :Ip, :Conn, :Cmd

        def initialize(ip=nil, conn=nil, cmd=nil)
          @Ip = ip
          @Conn = conn
          @Cmd = cmd
        end

        def deserialize(params)
          @Ip = params['Ip']
          @Conn = params['Conn']
          @Cmd = params['Cmd']
        end
      end

      # StartupInstance请求参数结构体
      class StartupInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在回收站复制需解隔离的实例 ID。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # StartupInstance返回参数结构体
      class StartupInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 该字段已废弃，请通过查询实例接口获取到的状态来判断实例是否已解隔离
        # @type TaskId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :RequestId
        extend Gem::Deprecate
        deprecate :TaskId, :none, 2026, 12
        deprecate :TaskId=, :none, 2026, 12

        def initialize(taskid=nil, requestid=nil)
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # SwitchAccessNewInstance请求参数结构体
      class SwitchAccessNewInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****。请登录[Redis控制台](https://console.cloud.tencent.com/redis#/)在实例列表复制实例 ID。
        # 示例值：crs-asdasdas
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # SwitchAccessNewInstance返回参数结构体
      class SwitchAccessNewInstanceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # SwitchInstanceVip请求参数结构体
      class SwitchInstanceVipRequest < TencentCloud::Common::AbstractModel
        # @param SrcInstanceId: 源实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type SrcInstanceId: String
        # @param DstInstanceId: 目标实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type DstInstanceId: String
        # @param TimeDelay: 单位为秒。源实例与目标实例间DTS已断开时间。如果 DTS 断开时间大于TimeDelay，则不切换VIP，建议尽量根据业务设置一个可接受的值。
        # @type TimeDelay: Integer
        # @param ForceSwitch: 在 DTS 断开的情况下是否强制切换。
        # - 1：强制切换。
        # - 0：不强制切换。
        # @type ForceSwitch: Integer
        # @param SwitchTime: now: 立即切换，syncComplete：等待同步完成后切换
        # @type SwitchTime: String

        attr_accessor :SrcInstanceId, :DstInstanceId, :TimeDelay, :ForceSwitch, :SwitchTime

        def initialize(srcinstanceid=nil, dstinstanceid=nil, timedelay=nil, forceswitch=nil, switchtime=nil)
          @SrcInstanceId = srcinstanceid
          @DstInstanceId = dstinstanceid
          @TimeDelay = timedelay
          @ForceSwitch = forceswitch
          @SwitchTime = switchtime
        end

        def deserialize(params)
          @SrcInstanceId = params['SrcInstanceId']
          @DstInstanceId = params['DstInstanceId']
          @TimeDelay = params['TimeDelay']
          @ForceSwitch = params['ForceSwitch']
          @SwitchTime = params['SwitchTime']
        end
      end

      # SwitchInstanceVip返回参数结构体
      class SwitchInstanceVipResponse < TencentCloud::Common::AbstractModel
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

      # SwitchProxy请求参数结构体
      class SwitchProxyRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param ProxyID: 实例 ProxyID，请通过接口[DescribeInstanceNodeInfo](https://cloud.tencent.com/document/product/239/48603)的返回参数**Proxy**中的**NodeId**获取。
        # @type ProxyID: String
        # @param ProxyIDList: 实例 ProxyID列表，请通过接口[DescribeInstanceNodeInfo](https://cloud.tencent.com/document/product/239/48603)的返回参数**Proxy**中的**NodeId**获取。
        # @type ProxyIDList: Array

        attr_accessor :InstanceId, :ProxyID, :ProxyIDList

        def initialize(instanceid=nil, proxyid=nil, proxyidlist=nil)
          @InstanceId = instanceid
          @ProxyID = proxyid
          @ProxyIDList = proxyidlist
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ProxyID = params['ProxyID']
          @ProxyIDList = params['ProxyIDList']
        end
      end

      # SwitchProxy返回参数结构体
      class SwitchProxyResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID。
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

      # 任务信息详情
      class TaskInfoDetail < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 ID。
        # @type TaskId: Integer
        # @param StartTime: 任务开始时间。
        # @type StartTime: String
        # @param TaskType: 任务类型。
        # - FLOW_CREATE: "001"，新建实例
        # - FLOW_RESIZE ： "002"，配置变更
        # - FLOW_CLOSE："003"，关闭实例
        # - FLOW_CLEAN： "004"，清空实例
        # - FLOW_STARTUP："005"，实例启用。
        # - FLOW_DELETE："006"，删除实例。
        # - FLOW_SETPWD："007"，重置密码。
        # - FLOW_EXPORTBACKUP："009"，导出备份文件。
        # - FLOW_RESTOREBACKUP："010"，恢复备份。
        # - FLOW_BACKUPINSTANCE："012"，备份实例。
        # - FLOW_MIGRATEINSTANCE："013"，迁移实例。
        # - FLOW_DELBACKUP："014"，删除备份。
        # - FLOW_EXCHANGEINSTANCE： "016"，切换实例流程。
        # - FLOW_AUTOBACKUP："017"，自动备份实例。
        # - FLOW_MIGRATECHECK： "022"，迁移参数校验。
        # - FLOW_MIGRATETASK："023"，数据迁移中。
        # - FLOW_CLEANDB："025"，清空数据库。
        # - FLOW_CLONEBACKUP："026"，克隆备份。
        # - FLOW_CHANGEVIP： "027"，改变vip地址。
        # - FLOW_EXPORSHR ："028"，扩缩容。
        # - FLOW_ADDNODES："029"，加（减）节点。
        # - FLOW_CHANGENET："031"，改变网络类型。
        # - FLOW_MODIFYINSTACEREADONLY："033"，只读策略变更。
        # - FLOW_MODIFYINSTANCEPARAMS："034"，修改实例参数。
        # - FLOW_MODIFYINSTANCEPASSWORDFREE："035"，设置免密。
        # - FLOW_SWITCHINSTANCEVIP："036"，实例VIP切换。
        # - FLOW_MODIFYINSTANCEACCOUNT："037"，实例账号变更。
        # - FLOW_MODIFYINSTANCEBANDWIDTH："038"，实例带宽变更。
        # - FLOW_ENABLEINSTANCE_REPLICATE："039"，开启副本只读。
        # - FLOW_DISABLEINSTANCE_REPLICATE："040"，关闭副本只读。
        # - FLOW_UpgradeArch："041"，实例架构升级，主从升集群。
        # - FLOW_DowngradeArch： "042"，实例架构降级，集群降主从。
        # - FLOW_UpgradeVersion： "043"，版本升级。
        # - FLOW_MODIFYCONNECTIONCONFIG："044"，带宽连接数调整。
        # - FLOW_CLEARNETWORK："045"，更换网络，
        # - FLOW_REMOVE_BACKUP_FILE："046"，删除备份。
        # - FLOW_UPGRADE_SUPPORT_MULTI_AZ："047"，升级实例支持多可用区。
        # - FLOW_SHUTDOWN_MASTER："048"，模拟故障。
        # - FLOW_CHANGE_REPLICA_TO_MASTER："049"，手动提主。
        # - FLOW_CODE_ADD_REPLICATION_INSTANCE："050"，新增复制组。
        # - FLOW_OPEN_WAN："052"，开通外网。
        # - FLOW_CLOSE_WAN："053"，关闭外网
        # - FLOW_CODE_DELETE_REPLICATION_INSTANCE："055"，解绑复制组。
        # - FLOW_CODE_CHANGE_MASTER_INSTANCE："056"，复制组实例切主。
        # - FLOW_CODE_CHANGE_INSTANCE_ROLE： "057"，更改复制组实例角色。
        # - FLOW_MIGRATE_NODE："058"，迁移节点。
        # - FLOW_SWITCH_NODE："059"，切换节点。
        # - FLOW_UPGRADE_SMALL_VERSION："060"，升级 Redis版本。
        # - FLOW_UPGRADE_PROXY_VERSION："061"，升级 Proxy 版本。
        # - FLOW_MODIFY_INSTANCE_NETWORK： "062"，实例修改网络。
        # - FLOW_MIGRATE_PROXY_NODE："063"，迁移 proxy节点。
        # - FLOW_MIGRATION_INSTANCE_ZONE："066"，实例可用区迁移中。
        # - FLOW_UPGRADE_INSTANCE_CACHE_AND_PROXY： "067"，实例版本升级中。
        # - FLOW_MODIFY_PROXY_NUM："069"，加（减）Proxy 节点。
        # - FLOW_MODIFYBACKUPMOD："070"，变更实例备份模式。
        # @type TaskType: String
        # @param InstanceName: 实例名称。
        # @type InstanceName: String
        # @param InstanceId: 实例 ID。
        # @type InstanceId: String
        # @param ProjectId: 项目 ID。
        # @type ProjectId: Integer
        # @param Progress: 任务进度。
        # @type Progress: Float
        # @param EndTime: 任务执行结束时间。
        # @type EndTime: String
        # @param Result: 任务执行状态。

        # 0：任务初始化。
        # 1：执行中。
        # 2：完成。
        # 4：失败。
        # @type Result: Integer

        attr_accessor :TaskId, :StartTime, :TaskType, :InstanceName, :InstanceId, :ProjectId, :Progress, :EndTime, :Result

        def initialize(taskid=nil, starttime=nil, tasktype=nil, instancename=nil, instanceid=nil, projectid=nil, progress=nil, endtime=nil, result=nil)
          @TaskId = taskid
          @StartTime = starttime
          @TaskType = tasktype
          @InstanceName = instancename
          @InstanceId = instanceid
          @ProjectId = projectid
          @Progress = progress
          @EndTime = endtime
          @Result = result
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @StartTime = params['StartTime']
          @TaskType = params['TaskType']
          @InstanceName = params['InstanceName']
          @InstanceId = params['InstanceId']
          @ProjectId = params['ProjectId']
          @Progress = params['Progress']
          @EndTime = params['EndTime']
          @Result = params['Result']
        end
      end

      # tendis节点信息
      class TendisNodes < TencentCloud::Common::AbstractModel
        # @param NodeId: 节点ID
        # @type NodeId: String
        # @param NodeRole: 节点角色
        # @type NodeRole: String
        # @param ZoneId: 可用区 ID。
        # @type ZoneId: Integer

        attr_accessor :NodeId, :NodeRole, :ZoneId

        def initialize(nodeid=nil, noderole=nil, zoneid=nil)
          @NodeId = nodeid
          @NodeRole = noderole
          @ZoneId = zoneid
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @NodeRole = params['NodeRole']
          @ZoneId = params['ZoneId']
        end
      end

      # Tendis慢查询详情
      class TendisSlowLogDetail < TencentCloud::Common::AbstractModel
        # @param ExecuteTime: 执行时间
        # @type ExecuteTime: String
        # @param Duration: 慢查询耗时（毫秒）
        # @type Duration: Integer
        # @param Command: 命令
        # @type Command: String
        # @param CommandLine: 详细命令行信息
        # @type CommandLine: String
        # @param Node: 节点ID
        # @type Node: String

        attr_accessor :ExecuteTime, :Duration, :Command, :CommandLine, :Node

        def initialize(executetime=nil, duration=nil, command=nil, commandline=nil, node=nil)
          @ExecuteTime = executetime
          @Duration = duration
          @Command = command
          @CommandLine = commandline
          @Node = node
        end

        def deserialize(params)
          @ExecuteTime = params['ExecuteTime']
          @Duration = params['Duration']
          @Command = params['Command']
          @CommandLine = params['CommandLine']
          @Node = params['Node']
        end
      end

      # 订单交易信息
      class TradeDealDetail < TencentCloud::Common::AbstractModel
        # @param DealId: 订单号ID，调用云API时使用此ID
        # @type DealId: String
        # @param DealName: 长订单ID，反馈订单问题给官方客服使用此ID
        # @type DealName: String
        # @param ZoneId: 可用区id
        # @type ZoneId: Integer
        # @param GoodsNum: 订单关联的实例数
        # @type GoodsNum: Integer
        # @param Creater: 创建用户uin
        # @type Creater: String
        # @param CreatTime: 订单创建时间
        # @type CreatTime: String
        # @param OverdueTime: 订单超时时间
        # @type OverdueTime: String
        # @param EndTime: 订单完成时间
        # @type EndTime: String
        # @param Status: 订单状态 1：未支付 2:已支付，未发货 3:发货中 4:发货成功 5:发货失败 6:已退款 7:已关闭订单 8:订单过期 9:订单已失效 10:产品已失效 11:代付拒绝 12:支付中
        # @type Status: Integer
        # @param Description: 订单状态描述
        # @type Description: String
        # @param Price: 订单实际总价，单位：分
        # @type Price: Integer
        # @param InstanceIds: 实例ID
        # @type InstanceIds: Array

        attr_accessor :DealId, :DealName, :ZoneId, :GoodsNum, :Creater, :CreatTime, :OverdueTime, :EndTime, :Status, :Description, :Price, :InstanceIds
        extend Gem::Deprecate
        deprecate :DealId, :none, 2026, 12
        deprecate :DealId=, :none, 2026, 12

        def initialize(dealid=nil, dealname=nil, zoneid=nil, goodsnum=nil, creater=nil, creattime=nil, overduetime=nil, endtime=nil, status=nil, description=nil, price=nil, instanceids=nil)
          @DealId = dealid
          @DealName = dealname
          @ZoneId = zoneid
          @GoodsNum = goodsnum
          @Creater = creater
          @CreatTime = creattime
          @OverdueTime = overduetime
          @EndTime = endtime
          @Status = status
          @Description = description
          @Price = price
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @DealId = params['DealId']
          @DealName = params['DealName']
          @ZoneId = params['ZoneId']
          @GoodsNum = params['GoodsNum']
          @Creater = params['Creater']
          @CreatTime = params['CreatTime']
          @OverdueTime = params['OverdueTime']
          @EndTime = params['EndTime']
          @Status = params['Status']
          @Description = params['Description']
          @Price = params['Price']
          @InstanceIds = params['InstanceIds']
        end
      end

      # UpdateSSLCert请求参数结构体
      class UpdateSSLCertRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****。请登录<a href="https://console.cloud.tencent.com/redis">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param CertSource: <p>密钥类型。</p><p>枚举值：</p><ul><li>0： 腾讯云提供</li><li>1： 用户自定义KMS</li></ul>
        # @type CertSource: Integer
        # @param SwitchOption: <p>切换时间。（该参数废弃，不再生效）</p><p>枚举值：</p><ul><li>1： 维护时间窗操作：指开启SSL加密在设置的维护时间窗内执行。请通过接口DescribeMaintenanceWindow查询设置的维护时间窗时间段</li><li>2： 立即操作：操作将立即执行，无需等待维护时间窗。系统默认设置为立即操作。</li></ul>
        # @type SwitchOption: Integer
        # @param AddressType: <p>SSL地址类型。</p><p>枚举值：</p><ul><li>0： 不限。</li><li>1： 内网IPv4。</li><li>2： 内网IPv6。</li><li>3： 外网。</li><li>-1： 未指定。</li></ul>
        # @type AddressType: Integer
        # @param KmsKeyId: <p>KMS的密钥ID。（该参数废弃，不再生效）</p><p>参数格式：xxxxxxx-xxxx-xxxx-xxxx-xxxxxxx</p>
        # @type KmsKeyId: String
        # @param KmsRegion: <p>KMS地域信息。（该参数废弃，不再生效）</p><p>参数格式：ap-xxxx</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/573/34406#.E5.9C.B0.E5.9F.9F.E5.88.97.E8.A1.A8">KMS支持的地域列表</a></p>
        # @type KmsRegion: String
        # @param CertId: <p>SSL 证书服务的证书 ID，CertSource=1 时必填</p>
        # @type CertId: String
        # @param SSLMinVersion: <p>最低 TLS 版本</p><p>枚举值：</p><ul><li>TLSv1.0： TLSv1.0</li><li>TLSv1.1： TLSv1.1</li><li>TLSv1.2： TLSv1.2</li></ul>
        # @type SSLMinVersion: String
        # @param EncryptionMode: <p>目标加密模式</p><p>枚举值：</p><ul><li>required： 强制加密</li><li>flexible： 兼容模式</li></ul>
        # @type EncryptionMode: String

        attr_accessor :InstanceId, :CertSource, :SwitchOption, :AddressType, :KmsKeyId, :KmsRegion, :CertId, :SSLMinVersion, :EncryptionMode
        extend Gem::Deprecate
        deprecate :SwitchOption, :none, 2026, 12
        deprecate :SwitchOption=, :none, 2026, 12
        deprecate :KmsKeyId, :none, 2026, 12
        deprecate :KmsKeyId=, :none, 2026, 12
        deprecate :KmsRegion, :none, 2026, 12
        deprecate :KmsRegion=, :none, 2026, 12

        def initialize(instanceid=nil, certsource=nil, switchoption=nil, addresstype=nil, kmskeyid=nil, kmsregion=nil, certid=nil, sslminversion=nil, encryptionmode=nil)
          @InstanceId = instanceid
          @CertSource = certsource
          @SwitchOption = switchoption
          @AddressType = addresstype
          @KmsKeyId = kmskeyid
          @KmsRegion = kmsregion
          @CertId = certid
          @SSLMinVersion = sslminversion
          @EncryptionMode = encryptionmode
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @CertSource = params['CertSource']
          @SwitchOption = params['SwitchOption']
          @AddressType = params['AddressType']
          @KmsKeyId = params['KmsKeyId']
          @KmsRegion = params['KmsRegion']
          @CertId = params['CertId']
          @SSLMinVersion = params['SSLMinVersion']
          @EncryptionMode = params['EncryptionMode']
        end
      end

      # UpdateSSLCert返回参数结构体
      class UpdateSSLCertResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID。</p>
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

      # UpgradeInstanceProductVersion请求参数结构体
      class UpgradeInstanceProductVersionRequest < TencentCloud::Common::AbstractModel
        # @param TargetProductVersion: <p>变更的目标产品类型。</p><p>枚举值：</p><ul><li>localv2： 通用 II 型</li></ul>
        # @type TargetProductVersion: String
        # @param SwitchOption: <p>切换时间。</p><ul><li>1：维护时间窗切换。</li><li>2：立即切换。</li></ul>
        # @type SwitchOption: Integer
        # @param InstanceId: <p>指定实例 ID。例如：crs-xjhsdj****，请登录<a href="https://console.cloud.tencent.com/redis#/">Redis控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String

        attr_accessor :TargetProductVersion, :SwitchOption, :InstanceId

        def initialize(targetproductversion=nil, switchoption=nil, instanceid=nil)
          @TargetProductVersion = targetproductversion
          @SwitchOption = switchoption
          @InstanceId = instanceid
        end

        def deserialize(params)
          @TargetProductVersion = params['TargetProductVersion']
          @SwitchOption = params['SwitchOption']
          @InstanceId = params['InstanceId']
        end
      end

      # UpgradeInstanceProductVersion返回参数结构体
      class UpgradeInstanceProductVersionResponse < TencentCloud::Common::AbstractModel
        # @param DealName: <p>订单号。</p>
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

      # UpgradeInstance请求参数结构体
      class UpgradeInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 待变更实例 ID。请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param MemSize: 指实例每个分片内存变更后的大小。
        # - 单位 MB。
        # - 每次只能修改参数MemSize、RedisShardNum和RedisReplicasNum其中的一个，不能同时修改。且修改其中一个参数时，其他两个参数需输入实例原有的配置规格。
        # - 缩容时，缩容后的规格务必要大于等于使用容量的1.3倍，否则将执行失败。
        # @type MemSize: Integer
        # @param RedisShardNum: 指实例变更后的分片数量。
        # - 标准架构不需要配置该参数，集群架构为必填参数。
        # - 集群架构，每次只能修改参数RedisShardNum、MemSize和RedisReplicasNum其中的一个，不能同时修改。且修改其中一个参数时，其他两个参数需输入实例原有的配置规格。
        # @type RedisShardNum: Integer
        # @param RedisReplicasNum: 指实例变更后的副本数量。
        # - 每次只能修改参数 RedisReplicasNum、MemSize 和 RedisShardNum 其中的一个，不能同时修改。且修改其中一个参数时，其他两个参数需输入实例原有的配置规格。
        # - 多AZ实例修改副本时必须要传入 NodeSet。
        # @type RedisReplicasNum: Integer
        # @param NodeSet: 多AZ实例，增加副本时的节点信息，包括副本的 ID 编号及可用区信息。非多AZ实例不需要配置该参数。
        # @type NodeSet: Array
        # @param SwitchOption: 切换时间。
        # - 1：维护时间窗操作：指升级规格在设置的维护时间窗内执行。请通过接口[DescribeMaintenanceWindow](https://cloud.tencent.com/document/product/239/46336)查询设置的维护时间窗时间段。增减副本、增减分片、扩缩内存均支持在维护时间窗执行操作。维护时间窗升级规格正在分地域逐步测试发布中，部分区域已支持，未覆盖地域若需紧急接入，请[提交工单](https://console.cloud.tencent.com/workorder/category)申请白名单。
        # - 2：立即操作：操作将立即执行，无需等待维护时间窗。系统默认设置为立即操作。
        # @type SwitchOption: Integer

        attr_accessor :InstanceId, :MemSize, :RedisShardNum, :RedisReplicasNum, :NodeSet, :SwitchOption

        def initialize(instanceid=nil, memsize=nil, redisshardnum=nil, redisreplicasnum=nil, nodeset=nil, switchoption=nil)
          @InstanceId = instanceid
          @MemSize = memsize
          @RedisShardNum = redisshardnum
          @RedisReplicasNum = redisreplicasnum
          @NodeSet = nodeset
          @SwitchOption = switchoption
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @MemSize = params['MemSize']
          @RedisShardNum = params['RedisShardNum']
          @RedisReplicasNum = params['RedisReplicasNum']
          unless params['NodeSet'].nil?
            @NodeSet = []
            params['NodeSet'].each do |i|
              redisnodeinfo_tmp = RedisNodeInfo.new
              redisnodeinfo_tmp.deserialize(i)
              @NodeSet << redisnodeinfo_tmp
            end
          end
          @SwitchOption = params['SwitchOption']
        end
      end

      # UpgradeInstance返回参数结构体
      class UpgradeInstanceResponse < TencentCloud::Common::AbstractModel
        # @param DealId: 订单ID。
        # @type DealId: String
        # @param DealName: 订单号。
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealId, :DealName, :RequestId
        extend Gem::Deprecate
        deprecate :DealId, :none, 2026, 12
        deprecate :DealId=, :none, 2026, 12

        def initialize(dealid=nil, dealname=nil, requestid=nil)
          @DealId = dealid
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @DealId = params['DealId']
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # UpgradeInstanceVersion请求参数结构体
      class UpgradeInstanceVersionRequest < TencentCloud::Common::AbstractModel
        # @param TargetInstanceType: 目标实例类型，同 [CreateInstances](https://cloud.tencent.com/document/api/239/20026) 的**TypeId**，即实例要变更的目标类型。
        # - Redis 4.0 及以上的版本，支持相同版本的实例从标准架构升级至集群架构，例如，支持 Redis 4.0 标准架构升级至 Redis 4.0 集群架构。
        # - 不支持跨版本架构升级，例如，Redis 4.0 标准架构升级至 Redis 5.0 集群架构。
        # - 不支持 Redis 2.8 版本升级架构。
        # - 不支持从集群架构降级至标准架构。
        # @type TargetInstanceType: String
        # @param SwitchOption: 切换时间。
        # - 1：维护时间窗切换。
        # - 2：立即切换。
        # @type SwitchOption: Integer
        # @param InstanceId: 指定实例 ID。例如：crs-xjhsdj****，请登录[Redis控制台](https://console.cloud.tencent.com/redis#/)在实例列表复制实例 ID。
        # @type InstanceId: String

        attr_accessor :TargetInstanceType, :SwitchOption, :InstanceId

        def initialize(targetinstancetype=nil, switchoption=nil, instanceid=nil)
          @TargetInstanceType = targetinstancetype
          @SwitchOption = switchoption
          @InstanceId = instanceid
        end

        def deserialize(params)
          @TargetInstanceType = params['TargetInstanceType']
          @SwitchOption = params['SwitchOption']
          @InstanceId = params['InstanceId']
        end
      end

      # UpgradeInstanceVersion返回参数结构体
      class UpgradeInstanceVersionResponse < TencentCloud::Common::AbstractModel
        # @param DealId: 订单ID
        # @type DealId: String
        # @param DealName: 订单号。
        # @type DealName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealId, :DealName, :RequestId
        extend Gem::Deprecate
        deprecate :DealId, :none, 2026, 12
        deprecate :DealId=, :none, 2026, 12

        def initialize(dealid=nil, dealname=nil, requestid=nil)
          @DealId = dealid
          @DealName = dealname
          @RequestId = requestid
        end

        def deserialize(params)
          @DealId = params['DealId']
          @DealName = params['DealName']
          @RequestId = params['RequestId']
        end
      end

      # UpgradeProxyVersion请求参数结构体
      class UpgradeProxyVersionRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param CurrentProxyVersion: 当前 Proxy 版本。请通过 [DescribeInstances](https://cloud.tencent.com/document/product/239/20018) 接口获取实例当前 Proxy 版本。
        # @type CurrentProxyVersion: String
        # @param UpgradeProxyVersion: 可升级的 Redis 版本。请通过 [DescribeInstances](https://cloud.tencent.com/document/product/239/20018) 接口获取实例可升级的 Redis 版本。
        # @type UpgradeProxyVersion: String
        # @param InstanceTypeUpgradeNow: 指定是否立即升级。
        # - 1：立即升级。
        # - 0：维护时间窗口升级。
        # @type InstanceTypeUpgradeNow: Integer

        attr_accessor :InstanceId, :CurrentProxyVersion, :UpgradeProxyVersion, :InstanceTypeUpgradeNow

        def initialize(instanceid=nil, currentproxyversion=nil, upgradeproxyversion=nil, instancetypeupgradenow=nil)
          @InstanceId = instanceid
          @CurrentProxyVersion = currentproxyversion
          @UpgradeProxyVersion = upgradeproxyversion
          @InstanceTypeUpgradeNow = instancetypeupgradenow
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @CurrentProxyVersion = params['CurrentProxyVersion']
          @UpgradeProxyVersion = params['UpgradeProxyVersion']
          @InstanceTypeUpgradeNow = params['InstanceTypeUpgradeNow']
        end
      end

      # UpgradeProxyVersion返回参数结构体
      class UpgradeProxyVersionResponse < TencentCloud::Common::AbstractModel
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

      # UpgradeSmallVersion请求参数结构体
      class UpgradeSmallVersionRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例 ID，请登录[Redis控制台](https://console.cloud.tencent.com/redis/instance/list)在实例列表复制实例 ID。
        # @type InstanceId: String
        # @param CurrentRedisVersion: 当前 Redis 小版本。小版本信息，请参见[升级实例版本](https://cloud.tencent.com/document/product/239/46457)。
        # @type CurrentRedisVersion: String
        # @param UpgradeRedisVersion: 升级后的 Redis 小版本。小版本信息，请参见[升级实例版本](https://cloud.tencent.com/document/product/239/46457)。
        # @type UpgradeRedisVersion: String
        # @param InstanceTypeUpgradeNow: 指定是否立即升级。
        # - 1：立即升级。
        # - 0：维护时间窗口升级。
        # @type InstanceTypeUpgradeNow: Integer

        attr_accessor :InstanceId, :CurrentRedisVersion, :UpgradeRedisVersion, :InstanceTypeUpgradeNow

        def initialize(instanceid=nil, currentredisversion=nil, upgraderedisversion=nil, instancetypeupgradenow=nil)
          @InstanceId = instanceid
          @CurrentRedisVersion = currentredisversion
          @UpgradeRedisVersion = upgraderedisversion
          @InstanceTypeUpgradeNow = instancetypeupgradenow
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @CurrentRedisVersion = params['CurrentRedisVersion']
          @UpgradeRedisVersion = params['UpgradeRedisVersion']
          @InstanceTypeUpgradeNow = params['InstanceTypeUpgradeNow']
        end
      end

      # UpgradeSmallVersion返回参数结构体
      class UpgradeSmallVersionResponse < TencentCloud::Common::AbstractModel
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

      # UpgradeVersionToMultiAvailabilityZones请求参数结构体
      class UpgradeVersionToMultiAvailabilityZonesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID，请登录 <a href="https://console.cloud.tencent.com/redis/instance/list">Redis 控制台</a>在实例列表复制实例 ID。</p>
        # @type InstanceId: String
        # @param UpgradeProxyAndRedisServer: <p>升级多可用区之后是否支持就近访问功能。- true：支持就近访问功能。升级过程，需同时升级 Proxy 版本和 Redis 内核小版本，涉及数据搬迁，可能会长达数小时。- false：无需支持就近访问功能。升级多可用区仅涉及管理元数据迁移，对服务没有影响，升级过程通常在3分钟内完成。默认为 false。</p>
        # @type UpgradeProxyAndRedisServer: Boolean

        attr_accessor :InstanceId, :UpgradeProxyAndRedisServer

        def initialize(instanceid=nil, upgradeproxyandredisserver=nil)
          @InstanceId = instanceid
          @UpgradeProxyAndRedisServer = upgradeproxyandredisserver
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @UpgradeProxyAndRedisServer = params['UpgradeProxyAndRedisServer']
        end
      end

      # UpgradeVersionToMultiAvailabilityZones返回参数结构体
      class UpgradeVersionToMultiAvailabilityZonesResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>任务ID</p>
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

      # 可用区内产品信息
      class ZoneCapacityConf < TencentCloud::Common::AbstractModel
        # @param ZoneId: 可用区ID：如ap-guangzhou-3
        # @type ZoneId: String
        # @param ZoneName: 可用区名称。
        # @type ZoneName: String
        # @param IsSaleout: 可用区是否售罄。
        # @type IsSaleout: Boolean
        # @param IsDefault: 是否为默认可用区。
        # @type IsDefault: Boolean
        # @param NetWorkType: 网络类型。
        # - basenet：基础网络。
        # - vpcnet -- VPC网络。
        # @type NetWorkType: Array
        # @param ProductSet: 可用区内产品规格等信息
        # @type ProductSet: Array
        # @param OldZoneId: 可用区ID：如100003
        # @type OldZoneId: Integer

        attr_accessor :ZoneId, :ZoneName, :IsSaleout, :IsDefault, :NetWorkType, :ProductSet, :OldZoneId

        def initialize(zoneid=nil, zonename=nil, issaleout=nil, isdefault=nil, networktype=nil, productset=nil, oldzoneid=nil)
          @ZoneId = zoneid
          @ZoneName = zonename
          @IsSaleout = issaleout
          @IsDefault = isdefault
          @NetWorkType = networktype
          @ProductSet = productset
          @OldZoneId = oldzoneid
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @ZoneName = params['ZoneName']
          @IsSaleout = params['IsSaleout']
          @IsDefault = params['IsDefault']
          @NetWorkType = params['NetWorkType']
          unless params['ProductSet'].nil?
            @ProductSet = []
            params['ProductSet'].each do |i|
              productconf_tmp = ProductConf.new
              productconf_tmp.deserialize(i)
              @ProductSet << productconf_tmp
            end
          end
          @OldZoneId = params['OldZoneId']
        end
      end

    end
  end
end

