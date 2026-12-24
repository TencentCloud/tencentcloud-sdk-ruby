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
  module Thpc
    module V20230321
      # AddClusterStorageOption请求参数结构体
      class AddClusterStorageOptionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param StorageOption: 集群存储选项；集群已存在的节点和新增节点都会挂载此存储。
        # @type StorageOption: :class:`Tencentcloud::Thpc.v20230321.models.StorageOption`

        attr_accessor :ClusterId, :StorageOption

        def initialize(clusterid=nil, storageoption=nil)
          @ClusterId = clusterid
          @StorageOption = storageoption
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['StorageOption'].nil?
            @StorageOption = StorageOption.new
            @StorageOption.deserialize(params['StorageOption'])
          end
        end
      end

      # AddClusterStorageOption返回参数结构体
      class AddClusterStorageOptionResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # AddNodes请求参数结构体
      class AddNodesRequest < TencentCloud::Common::AbstractModel
        # @param Placement: <p>集群中实例所在的位置。</p>
        # @type Placement: :class:`Tencentcloud::Thpc.v20230321.models.Placement`
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String
        # @param VirtualPrivateCloud: <p>私有网络相关信息配置。</p>
        # @type VirtualPrivateCloud: :class:`Tencentcloud::Thpc.v20230321.models.VirtualPrivateCloud`
        # @param Count: <p>添加节点数量。</p>
        # @type Count: Integer
        # @param ImageId: <p>指定有效的<a href="https://cloud.tencent.com/document/product/213/4940">镜像</a>ID，格式形如<code>img-xxx</code>。目前支持部分公有镜像和自定义镜像。公共镜像请参考<a href="https://cloud.tencent.com/document/product/1527/64818#.E9.95.9C.E5.83.8F">镜像限制</a></p>
        # @type ImageId: String
        # @param InstanceChargeType: <p>节点<a href="https://cloud.tencent.com/document/product/213/2180">计费类型</a>。<br><li>PREPAID：预付费，即包年包月</li><li>POSTPAID_BY_HOUR：按小时后付费</li><li>SPOTPAID：竞价付费</li>默认值：POSTPAID_BY_HOUR。</p>
        # @type InstanceChargeType: String
        # @param InstanceChargePrepaid: <p>预付费模式，即包年包月相关参数设置。通过该参数可以指定包年包月节点的购买时长、是否设置自动续费等属性。若指定节点的付费模式为预付费则该参数必传。</p>
        # @type InstanceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.InstanceChargePrepaid`
        # @param InstanceType: <p>节点机型。不同实例机型指定了不同的资源规格。<br><li>具体取值可通过调用接口<a href="https://cloud.tencent.com/document/api/213/15749">DescribeInstanceTypeConfigs</a>来获得最新的规格表或参见<a href="https://cloud.tencent.com/document/product/213/11518">实例规格</a>描述。</li></p>
        # @type InstanceType: String
        # @param SystemDisk: <p>节点系统盘配置信息。若不指定该参数，则按照系统默认值进行分配。</p>
        # @type SystemDisk: :class:`Tencentcloud::Thpc.v20230321.models.SystemDisk`
        # @param DataDisks: <p>节点数据盘配置信息。若不指定该参数，则默认不购买数据盘。支持购买的时候指定21块数据盘，其中最多包含1块LOCAL_BASIC数据盘或者LOCAL_SSD数据盘，最多包含20块CLOUD_BASIC数据盘、CLOUD_PREMIUM数据盘或者CLOUD_SSD数据盘。</p>
        # @type DataDisks: Array
        # @param InternetAccessible: <p>公网带宽相关信息设置。若不指定该参数，则默认公网带宽为0Mbps。</p>
        # @type InternetAccessible: :class:`Tencentcloud::Thpc.v20230321.models.InternetAccessible`
        # @param InstanceName: <p>节点显示名称。<br>不指定节点显示名称则默认显示‘未命名’。<br>最多支持60个字符。</p>
        # @type InstanceName: String
        # @param LoginSettings: <p>集群登录设置。</p>
        # @type LoginSettings: :class:`Tencentcloud::Thpc.v20230321.models.LoginSettings`
        # @param SecurityGroupIds: <p>集群中实例所属安全组。该参数可以通过调用 <a href="https://cloud.tencent.com/document/api/215/15808">DescribeSecurityGroups</a> 的返回值中的sgId字段来获取。若不指定该参数，则绑定默认安全组。</p>
        # @type SecurityGroupIds: Array
        # @param ClientToken: <p>用于保证请求幂等性的字符串。该字符串由客户生成，需保证不同请求之间唯一，最大值不超过64个ASCII字符。若不指定该参数，则无法保证请求的幂等性。</p>
        # @type ClientToken: String
        # @param QueueName: <p>队列名称。不指定则为默认队列。<li>SLURM默认队列为：compute。</li></p>
        # @type QueueName: String
        # @param NodeRole: <p>添加节点角色。默认值：Compute<br><li>Compute：计算节点。</li><li>Login：登录节点。</li></p>
        # @type NodeRole: String
        # @param DryRun: <p>是否只预检此次请求。<br>true：发送检查请求，不会创建实例。检查项包括是否填写了必需参数，请求格式，业务限制和云服务器库存。<br>如果检查不通过，则返回对应错误码；<br>如果检查通过，则返回RequestId.<br>false（默认）：发送正常请求，通过检查后直接创建实例</p>
        # @type DryRun: Boolean
        # @param NodeType: <p>添加节点类型。默认取值：STATIC。<li>STATIC：静态节点，不会参与弹性伸缩流程。</li><li>DYNAMIC：弹性节点，会被弹性缩容的节点。管控节点和登录节点不支持此参数。</li></p>
        # @type NodeType: String
        # @param ProjectId: <p>实例所属项目ID。该参数可以通过调用 <a href="https://cloud.tencent.com/document/api/651/78725">DescribeProject</a> 的返回值中的 projectId 字段来获取。不填为默认项目。</p>
        # @type ProjectId: Integer
        # @param ResourceType: <p>要新增节点的资源类型。<li>CVM：CVM实例类型资源</li><li>WORKSPACE：工作空间类型实例资源</li>默认值：CVM。</p>
        # @type ResourceType: String

        attr_accessor :Placement, :ClusterId, :VirtualPrivateCloud, :Count, :ImageId, :InstanceChargeType, :InstanceChargePrepaid, :InstanceType, :SystemDisk, :DataDisks, :InternetAccessible, :InstanceName, :LoginSettings, :SecurityGroupIds, :ClientToken, :QueueName, :NodeRole, :DryRun, :NodeType, :ProjectId, :ResourceType

        def initialize(placement=nil, clusterid=nil, virtualprivatecloud=nil, count=nil, imageid=nil, instancechargetype=nil, instancechargeprepaid=nil, instancetype=nil, systemdisk=nil, datadisks=nil, internetaccessible=nil, instancename=nil, loginsettings=nil, securitygroupids=nil, clienttoken=nil, queuename=nil, noderole=nil, dryrun=nil, nodetype=nil, projectid=nil, resourcetype=nil)
          @Placement = placement
          @ClusterId = clusterid
          @VirtualPrivateCloud = virtualprivatecloud
          @Count = count
          @ImageId = imageid
          @InstanceChargeType = instancechargetype
          @InstanceChargePrepaid = instancechargeprepaid
          @InstanceType = instancetype
          @SystemDisk = systemdisk
          @DataDisks = datadisks
          @InternetAccessible = internetaccessible
          @InstanceName = instancename
          @LoginSettings = loginsettings
          @SecurityGroupIds = securitygroupids
          @ClientToken = clienttoken
          @QueueName = queuename
          @NodeRole = noderole
          @DryRun = dryrun
          @NodeType = nodetype
          @ProjectId = projectid
          @ResourceType = resourcetype
        end

        def deserialize(params)
          unless params['Placement'].nil?
            @Placement = Placement.new
            @Placement.deserialize(params['Placement'])
          end
          @ClusterId = params['ClusterId']
          unless params['VirtualPrivateCloud'].nil?
            @VirtualPrivateCloud = VirtualPrivateCloud.new
            @VirtualPrivateCloud.deserialize(params['VirtualPrivateCloud'])
          end
          @Count = params['Count']
          @ImageId = params['ImageId']
          @InstanceChargeType = params['InstanceChargeType']
          unless params['InstanceChargePrepaid'].nil?
            @InstanceChargePrepaid = InstanceChargePrepaid.new
            @InstanceChargePrepaid.deserialize(params['InstanceChargePrepaid'])
          end
          @InstanceType = params['InstanceType']
          unless params['SystemDisk'].nil?
            @SystemDisk = SystemDisk.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['DataDisks'].nil?
            @DataDisks = []
            params['DataDisks'].each do |i|
              datadisk_tmp = DataDisk.new
              datadisk_tmp.deserialize(i)
              @DataDisks << datadisk_tmp
            end
          end
          unless params['InternetAccessible'].nil?
            @InternetAccessible = InternetAccessible.new
            @InternetAccessible.deserialize(params['InternetAccessible'])
          end
          @InstanceName = params['InstanceName']
          unless params['LoginSettings'].nil?
            @LoginSettings = LoginSettings.new
            @LoginSettings.deserialize(params['LoginSettings'])
          end
          @SecurityGroupIds = params['SecurityGroupIds']
          @ClientToken = params['ClientToken']
          @QueueName = params['QueueName']
          @NodeRole = params['NodeRole']
          @DryRun = params['DryRun']
          @NodeType = params['NodeType']
          @ProjectId = params['ProjectId']
          @ResourceType = params['ResourceType']
        end
      end

      # AddNodes返回参数结构体
      class AddNodesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # AddQueue请求参数结构体
      class AddQueueRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param QueueName: 队列名称。<br><li>最多支持32个字符。</li>
        # @type QueueName: String

        attr_accessor :ClusterId, :QueueName

        def initialize(clusterid=nil, queuename=nil)
          @ClusterId = clusterid
          @QueueName = queuename
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
        end
      end

      # AddQueue返回参数结构体
      class AddQueueResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 任务的应用环境配置信息。
      class Application < TencentCloud::Common::AbstractModel
        # @param Commands: 待执行脚本命令。
        # @type Commands: Array
        # @param StorageMounts: 存储目录挂载配置。
        # @type StorageMounts: Array
        # @param EnvVars: 用户自定义环境变量。
        # @type EnvVars: Array
        # @param Docker: 容器配置信息。
        # @type Docker: :class:`Tencentcloud::Thpc.v20230321.models.Docker`
        # @param OutputRedirect: 无
        # @type OutputRedirect: :class:`Tencentcloud::Thpc.v20230321.models.OutputRedirect`
        # @param JobType: 表示所选训练框架，支持可选参数

        # - PyTorch：表示提交PyTorch训练作业
        # - Custom：表示用户自定义作业

        # 默认参数为：Custom
        # @type JobType: String
        # @param TaskType: 表示所选训练框架，支持可选参数

        # - PyTorch：表示提交PyTorch训练作业
        # - Custom：表示用户自定义作业

        # 默认参数为：Custom
        # @type TaskType: String

        attr_accessor :Commands, :StorageMounts, :EnvVars, :Docker, :OutputRedirect, :JobType, :TaskType
        extend Gem::Deprecate
        deprecate :JobType, :none, 2026, 12
        deprecate :JobType=, :none, 2026, 12

        def initialize(commands=nil, storagemounts=nil, envvars=nil, docker=nil, outputredirect=nil, jobtype=nil, tasktype=nil)
          @Commands = commands
          @StorageMounts = storagemounts
          @EnvVars = envvars
          @Docker = docker
          @OutputRedirect = outputredirect
          @JobType = jobtype
          @TaskType = tasktype
        end

        def deserialize(params)
          unless params['Commands'].nil?
            @Commands = []
            params['Commands'].each do |i|
              commanditem_tmp = CommandItem.new
              commanditem_tmp.deserialize(i)
              @Commands << commanditem_tmp
            end
          end
          unless params['StorageMounts'].nil?
            @StorageMounts = []
            params['StorageMounts'].each do |i|
              storagemount_tmp = StorageMount.new
              storagemount_tmp.deserialize(i)
              @StorageMounts << storagemount_tmp
            end
          end
          unless params['EnvVars'].nil?
            @EnvVars = []
            params['EnvVars'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @EnvVars << envvar_tmp
            end
          end
          unless params['Docker'].nil?
            @Docker = Docker.new
            @Docker.deserialize(params['Docker'])
          end
          unless params['OutputRedirect'].nil?
            @OutputRedirect = OutputRedirect.new
            @OutputRedirect.deserialize(params['OutputRedirect'])
          end
          @JobType = params['JobType']
          @TaskType = params['TaskType']
        end
      end

      # AttachNodes请求参数结构体
      class AttachNodesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String
        # @param ResourceSet: <p>节点的实例id列表</p>
        # @type ResourceSet: Array
        # @param QueueName: <p>队列名称。不指定则为默认队列：<br>SLURM默认队列为：compute。</p>
        # @type QueueName: String
        # @param ImageId: <p>指定有效的镜像ID，格式形如img-xxx。目前仅支持公有镜像和特定自定义镜像。如不指定，则该字段是默认镜像。</p>
        # @type ImageId: String
        # @param ResourceType: <p>要新增节点的资源类型。<li>CVM：CVM实例类型资源</li><li>WORKSPACE：工作空间类型实例资源</li>默认值：CVM。</p>
        # @type ResourceType: String
        # @param UserData: <p>提供给实例使用的用户数据，需要以 base64 方式编码，支持的最大数据大小为 16KB。关于获取此参数的详细介绍，请参阅<a href="https://cloud.tencent.com/document/product/213/17526">Windows</a>和<a href="https://cloud.tencent.com/document/product/213/17525">Linux</a>启动时运行命令。</p>
        # @type UserData: String
        # @param SkipResetInstance: <p>控制实例加入集群是否跳过重装系统</p><p>默认值：False</p>
        # @type SkipResetInstance: Boolean

        attr_accessor :ClusterId, :ResourceSet, :QueueName, :ImageId, :ResourceType, :UserData, :SkipResetInstance

        def initialize(clusterid=nil, resourceset=nil, queuename=nil, imageid=nil, resourcetype=nil, userdata=nil, skipresetinstance=nil)
          @ClusterId = clusterid
          @ResourceSet = resourceset
          @QueueName = queuename
          @ImageId = imageid
          @ResourceType = resourcetype
          @UserData = userdata
          @SkipResetInstance = skipresetinstance
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ResourceSet = params['ResourceSet']
          @QueueName = params['QueueName']
          @ImageId = params['ImageId']
          @ResourceType = params['ResourceType']
          @UserData = params['UserData']
          @SkipResetInstance = params['SkipResetInstance']
        end
      end

      # AttachNodes返回参数结构体
      class AttachNodesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # BindClusterVpc请求参数结构体
      class BindClusterVpcRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String
        # @param VpcId: <p>私有网络ID，形如<code>vpc-xxx</code>。可通过调用<a href="https://cloud.tencent.com/document/api/215/15778">DescribeVpcs</a>获取。</p>
        # @type VpcId: String
        # @param SubnetId: <p>私有网络子网ID，形如<code>subnet-xxx</code>。可通过调用<a href="https://cloud.tencent.com/document/api/215/15784">DescribeSubnets</a>获取。</p>
        # @type SubnetId: String

        attr_accessor :ClusterId, :VpcId, :SubnetId

        def initialize(clusterid=nil, vpcid=nil, subnetid=nil)
          @ClusterId = clusterid
          @VpcId = vpcid
          @SubnetId = subnetid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
        end
      end

      # BindClusterVpc返回参数结构体
      class BindClusterVpcResponse < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String
        # @param VpcId: <p>绑定的私有网络ID。</p>
        # @type VpcId: String
        # @param SubnetId: <p>绑定的子网ID。</p>
        # @type SubnetId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterId, :VpcId, :SubnetId, :RequestId

        def initialize(clusterid=nil, vpcid=nil, subnetid=nil, requestid=nil)
          @ClusterId = clusterid
          @VpcId = vpcid
          @SubnetId = subnetid
          @RequestId = requestid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @RequestId = params['RequestId']
        end
      end

      # 描述CFS文件系统版本和挂载信息
      class CFSOption < TencentCloud::Common::AbstractModel
        # @param LocalPath: 文件系统本地挂载路径。
        # @type LocalPath: String
        # @param RemotePath: 文件系统远程挂载ip及路径。
        # @type RemotePath: String
        # @param Protocol: 文件系统协议类型。
        # <li>NFS 3.0</li>
        # <li>NFS 4.0</li>
        # <li>TURBO</li>
        # @type Protocol: String
        # @param StorageType: 文件系统存储类型，默认值SD；其中 SD 为通用标准型标准型存储， HP为通用性能型存储， TB为turbo标准型， TP 为turbo性能型。
        # @type StorageType: String
        # @param MountOption: 文件系统挂载挂载命令参数选项。
        # - NFS 3.0默认值：vers=3,nolock,proto=tcp,noresvport
        # - NFS 4.0默认值：vers=4.0,noresvport
        # - TURBO默认值：user_xattr
        # @type MountOption: String
        # @param FileSystemId: 文件系统ID    文件系统ID通过调用接口[DescribeCfsFileSystems](https://cloud.tencent.com/document/product/582/38170)获取。
        # @type FileSystemId: String

        attr_accessor :LocalPath, :RemotePath, :Protocol, :StorageType, :MountOption, :FileSystemId

        def initialize(localpath=nil, remotepath=nil, protocol=nil, storagetype=nil, mountoption=nil, filesystemid=nil)
          @LocalPath = localpath
          @RemotePath = remotepath
          @Protocol = protocol
          @StorageType = storagetype
          @MountOption = mountoption
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @LocalPath = params['LocalPath']
          @RemotePath = params['RemotePath']
          @Protocol = params['Protocol']
          @StorageType = params['StorageType']
          @MountOption = params['MountOption']
          @FileSystemId = params['FileSystemId']
        end
      end

      # CFS存储选项概览信息。
      class CFSOptionOverview < TencentCloud::Common::AbstractModel
        # @param LocalPath: 文件系统本地挂载路径。
        # @type LocalPath: String
        # @param RemotePath: 文件系统远程挂载ip及路径。
        # @type RemotePath: String
        # @param Protocol: 文件系统协议类型。
        # <li>NFS 3.0。
        # <li>NFS 4.0。
        # <li>TURBO。
        # @type Protocol: String
        # @param StorageType: 文件系统存储类型，默认值SD；其中 SD 为通用标准型标准型存储， HP为通用性能型存储， TB为turbo标准型， TP 为turbo性能型。
        # @type StorageType: String
        # @param MountOption: 文件系统挂载命令参数选项。
        # @type MountOption: String

        attr_accessor :LocalPath, :RemotePath, :Protocol, :StorageType, :MountOption

        def initialize(localpath=nil, remotepath=nil, protocol=nil, storagetype=nil, mountoption=nil)
          @LocalPath = localpath
          @RemotePath = remotepath
          @Protocol = protocol
          @StorageType = storagetype
          @MountOption = mountoption
        end

        def deserialize(params)
          @LocalPath = params['LocalPath']
          @RemotePath = params['RemotePath']
          @Protocol = params['Protocol']
          @StorageType = params['StorageType']
          @MountOption = params['MountOption']
        end
      end

      # 符合条件的集群活动信息。
      class ClusterActivity < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param ActivityId: 集群活动ID。
        # @type ActivityId: String
        # @param ActivityType: 集群活动类型。取值范围：<br><li>CreateAndAddNodes：创建实例并添加进集群</li><br><li>RemoveNodesFromCluster：从集群移除实例</li><br><li>TerminateNodes：销毁实例</li><br><li>MountStorageOption：增加挂载选项并进行挂载</li><br><li>UmountStorageOption：删除集群挂载存储选项并解挂载</li>
        # @type ActivityType: String
        # @param ActivityStatus: 集群活动状态。取值范围：<br><li>PENDING：等待运行</li><br><li>RUNNING：运行中</li><br><li>SUCCESSFUL：活动成功</li><br><li>PARTIALLY_SUCCESSFUL：活动部分成功</li><br><li>FAILED：活动失败</li>
        # @type ActivityStatus: String
        # @param ActivityStatusCode: 集群活动状态码。
        # @type ActivityStatusCode: String
        # @param ResultDetail: 集群活动结果详情。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultDetail: String
        # @param Cause: 集群活动起因。
        # @type Cause: String
        # @param Description: 集群活动描述。
        # @type Description: String
        # @param RelatedNodeActivitySet: 集群活动相关节点活动集合。
        # @type RelatedNodeActivitySet: Array
        # @param StartTime: 集群活动开始时间。
        # @type StartTime: String
        # @param EndTime: 集群活动结束时间。
        # @type EndTime: String
        # @param QueueName: 队列名称。集群级活动（如创建/删除集群）此字段为空，队列级活动（如扩容/缩容）为对应队列名。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueName: String

        attr_accessor :ClusterId, :ActivityId, :ActivityType, :ActivityStatus, :ActivityStatusCode, :ResultDetail, :Cause, :Description, :RelatedNodeActivitySet, :StartTime, :EndTime, :QueueName

        def initialize(clusterid=nil, activityid=nil, activitytype=nil, activitystatus=nil, activitystatuscode=nil, resultdetail=nil, cause=nil, description=nil, relatednodeactivityset=nil, starttime=nil, endtime=nil, queuename=nil)
          @ClusterId = clusterid
          @ActivityId = activityid
          @ActivityType = activitytype
          @ActivityStatus = activitystatus
          @ActivityStatusCode = activitystatuscode
          @ResultDetail = resultdetail
          @Cause = cause
          @Description = description
          @RelatedNodeActivitySet = relatednodeactivityset
          @StartTime = starttime
          @EndTime = endtime
          @QueueName = queuename
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ActivityId = params['ActivityId']
          @ActivityType = params['ActivityType']
          @ActivityStatus = params['ActivityStatus']
          @ActivityStatusCode = params['ActivityStatusCode']
          @ResultDetail = params['ResultDetail']
          @Cause = params['Cause']
          @Description = params['Description']
          unless params['RelatedNodeActivitySet'].nil?
            @RelatedNodeActivitySet = []
            params['RelatedNodeActivitySet'].each do |i|
              nodeactivity_tmp = NodeActivity.new
              nodeactivity_tmp.deserialize(i)
              @RelatedNodeActivitySet << nodeactivity_tmp
            end
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @QueueName = params['QueueName']
        end
      end

      # 集群概览信息。
      class ClusterOverview < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param ClusterStatus: 集群状态。取值范围：<li>PENDING：创建中</li><li>INITING：初始化中</li><li>INIT_FAILED：初始化失败</li><li>RUNNING：运行中</li><li>TERMINATING：销毁中</li>
        # @type ClusterStatus: String
        # @param ClusterName: 集群名称。
        # @type ClusterName: String
        # @param Placement: 集群位置信息。
        # @type Placement: :class:`Tencentcloud::Thpc.v20230321.models.Placement`
        # @param CreateTime: 集群创建时间。
        # @type CreateTime: String
        # @param SchedulerType: 集群调度器。
        # @type SchedulerType: String
        # @param SchedulerVersion: 集群调度器版本。
        # @type SchedulerVersion: String
        # @param ComputeNodeCount: 计算节点数量。
        # @type ComputeNodeCount: Integer
        # @param ComputeNodeSet: 计算节点概览。
        # @type ComputeNodeSet: Array
        # @param ManagerNodeCount: 管控节点数量。
        # @type ManagerNodeCount: Integer
        # @param ManagerNodeSet: 管控节点概览。
        # @type ManagerNodeSet: Array
        # @param LoginNodeSet: 登录节点概览。
        # @type LoginNodeSet: Array
        # @param LoginNodeCount: 登录节点数量。
        # @type LoginNodeCount: Integer
        # @param AutoScalingType: 弹性伸缩类型。
        # @type AutoScalingType: String
        # @param VpcId: 集群所属私有网络ID。
        # @type VpcId: String
        # @param ClusterType: 集群类型
        # @type ClusterType: String
        # @param DeletionProtection: 集群销毁保护开关状态，当前支持参数：

        # - ON: 集群销毁保护打开
        # - OFF: 集群销毁保护关闭
        # @type DeletionProtection: String

        attr_accessor :ClusterId, :ClusterStatus, :ClusterName, :Placement, :CreateTime, :SchedulerType, :SchedulerVersion, :ComputeNodeCount, :ComputeNodeSet, :ManagerNodeCount, :ManagerNodeSet, :LoginNodeSet, :LoginNodeCount, :AutoScalingType, :VpcId, :ClusterType, :DeletionProtection

        def initialize(clusterid=nil, clusterstatus=nil, clustername=nil, placement=nil, createtime=nil, schedulertype=nil, schedulerversion=nil, computenodecount=nil, computenodeset=nil, managernodecount=nil, managernodeset=nil, loginnodeset=nil, loginnodecount=nil, autoscalingtype=nil, vpcid=nil, clustertype=nil, deletionprotection=nil)
          @ClusterId = clusterid
          @ClusterStatus = clusterstatus
          @ClusterName = clustername
          @Placement = placement
          @CreateTime = createtime
          @SchedulerType = schedulertype
          @SchedulerVersion = schedulerversion
          @ComputeNodeCount = computenodecount
          @ComputeNodeSet = computenodeset
          @ManagerNodeCount = managernodecount
          @ManagerNodeSet = managernodeset
          @LoginNodeSet = loginnodeset
          @LoginNodeCount = loginnodecount
          @AutoScalingType = autoscalingtype
          @VpcId = vpcid
          @ClusterType = clustertype
          @DeletionProtection = deletionprotection
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ClusterStatus = params['ClusterStatus']
          @ClusterName = params['ClusterName']
          unless params['Placement'].nil?
            @Placement = Placement.new
            @Placement.deserialize(params['Placement'])
          end
          @CreateTime = params['CreateTime']
          @SchedulerType = params['SchedulerType']
          @SchedulerVersion = params['SchedulerVersion']
          @ComputeNodeCount = params['ComputeNodeCount']
          unless params['ComputeNodeSet'].nil?
            @ComputeNodeSet = []
            params['ComputeNodeSet'].each do |i|
              computenodeoverview_tmp = ComputeNodeOverview.new
              computenodeoverview_tmp.deserialize(i)
              @ComputeNodeSet << computenodeoverview_tmp
            end
          end
          @ManagerNodeCount = params['ManagerNodeCount']
          unless params['ManagerNodeSet'].nil?
            @ManagerNodeSet = []
            params['ManagerNodeSet'].each do |i|
              managernodeoverview_tmp = ManagerNodeOverview.new
              managernodeoverview_tmp.deserialize(i)
              @ManagerNodeSet << managernodeoverview_tmp
            end
          end
          unless params['LoginNodeSet'].nil?
            @LoginNodeSet = []
            params['LoginNodeSet'].each do |i|
              loginnodeoverview_tmp = LoginNodeOverview.new
              loginnodeoverview_tmp.deserialize(i)
              @LoginNodeSet << loginnodeoverview_tmp
            end
          end
          @LoginNodeCount = params['LoginNodeCount']
          @AutoScalingType = params['AutoScalingType']
          @VpcId = params['VpcId']
          @ClusterType = params['ClusterType']
          @DeletionProtection = params['DeletionProtection']
        end
      end

      # 任务执行命令脚本。
      class CommandItem < TencentCloud::Common::AbstractModel
        # @param Command: 脚本命令
        # @type Command: String

        attr_accessor :Command

        def initialize(command=nil)
          @Command = command
        end

        def deserialize(params)
          @Command = params['Command']
        end
      end

      # 计算节点信息。
      class ComputeNode < TencentCloud::Common::AbstractModel
        # @param InstanceChargeType: 节点[计费类型](https://cloud.tencent.com/document/product/213/2180)。<li>PREPAID：预付费，即包年包月</li><li>POSTPAID_BY_HOUR：按小时后付费</li><li>SPOTPAID：竞价付费</li>默认值：POSTPAID_BY_HOUR。
        # @type InstanceChargeType: String
        # @param InstanceChargePrepaid: 预付费模式，即包年包月相关参数设置。通过该参数可以指定包年包月节点的购买时长、是否设置自动续费等属性。若指定节点的付费模式为预付费则该参数必传。
        # @type InstanceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.InstanceChargePrepaid`
        # @param InstanceType: 节点机型。不同实例机型指定了不同的资源规格。<li>具体取值可通过调用接口[DescribeInstanceTypeConfigs](https://cloud.tencent.com/document/api/213/15749)来获得最新的规格表或参见[实例规格](https://cloud.tencent.com/document/product/213/11518)描述。</li>
        # @type InstanceType: String
        # @param SystemDisk: 节点系统盘配置信息。若不指定该参数，则按照系统默认值进行分配。
        # @type SystemDisk: :class:`Tencentcloud::Thpc.v20230321.models.SystemDisk`
        # @param DataDisks: 节点数据盘配置信息。若不指定该参数，则默认不购买数据盘。支持购买的时候指定21块数据盘，其中最多包含1块LOCAL_BASIC数据盘或者LOCAL_SSD数据盘，最多包含20块CLOUD_BASIC数据盘、CLOUD_PREMIUM数据盘或者CLOUD_SSD数据盘。
        # @type DataDisks: Array
        # @param InternetAccessible: 公网带宽相关信息设置。若不指定该参数，则默认公网带宽为0Mbps。
        # @type InternetAccessible: :class:`Tencentcloud::Thpc.v20230321.models.InternetAccessible`
        # @param InstanceName: 节点显示名称。<li>不指定节点显示名称则默认显示‘未命名’。
        # 最多支持60个字符。</li>
        # @type InstanceName: String
        # @param ProjectId: 实例所属项目ID。该参数可以通过调用 [DescribeProject](https://cloud.tencent.com/document/api/651/78725) 的返回值中的 projectId 字段来获取。不填为默认项目。
        # @type ProjectId: Integer
        # @param ResourceType: 实例资源类型，默认是CVM资源
        # @type ResourceType: String

        attr_accessor :InstanceChargeType, :InstanceChargePrepaid, :InstanceType, :SystemDisk, :DataDisks, :InternetAccessible, :InstanceName, :ProjectId, :ResourceType

        def initialize(instancechargetype=nil, instancechargeprepaid=nil, instancetype=nil, systemdisk=nil, datadisks=nil, internetaccessible=nil, instancename=nil, projectid=nil, resourcetype=nil)
          @InstanceChargeType = instancechargetype
          @InstanceChargePrepaid = instancechargeprepaid
          @InstanceType = instancetype
          @SystemDisk = systemdisk
          @DataDisks = datadisks
          @InternetAccessible = internetaccessible
          @InstanceName = instancename
          @ProjectId = projectid
          @ResourceType = resourcetype
        end

        def deserialize(params)
          @InstanceChargeType = params['InstanceChargeType']
          unless params['InstanceChargePrepaid'].nil?
            @InstanceChargePrepaid = InstanceChargePrepaid.new
            @InstanceChargePrepaid.deserialize(params['InstanceChargePrepaid'])
          end
          @InstanceType = params['InstanceType']
          unless params['SystemDisk'].nil?
            @SystemDisk = SystemDisk.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['DataDisks'].nil?
            @DataDisks = []
            params['DataDisks'].each do |i|
              datadisk_tmp = DataDisk.new
              datadisk_tmp.deserialize(i)
              @DataDisks << datadisk_tmp
            end
          end
          unless params['InternetAccessible'].nil?
            @InternetAccessible = InternetAccessible.new
            @InternetAccessible.deserialize(params['InternetAccessible'])
          end
          @InstanceName = params['InstanceName']
          @ProjectId = params['ProjectId']
          @ResourceType = params['ResourceType']
        end
      end

      # 计算节点概览。
      class ComputeNodeOverview < TencentCloud::Common::AbstractModel
        # @param NodeId: 计算节点ID。
        # @type NodeId: String

        attr_accessor :NodeId

        def initialize(nodeid=nil)
          @NodeId = nodeid
        end

        def deserialize(params)
          @NodeId = params['NodeId']
        end
      end

      # COS挂载信息
      class CosOption < TencentCloud::Common::AbstractModel
        # @param LocalPath: <p>文件系统本地挂载路径。</p>
        # @type LocalPath: String
        # @param RemotePath: <p>COS桶地址，可以在COS桶详情页查看。</p>
        # @type RemotePath: String
        # @param MountParamsOption: <p>cosfs2挂载工具支持的参数。</p>
        # @type MountParamsOption: String

        attr_accessor :LocalPath, :RemotePath, :MountParamsOption

        def initialize(localpath=nil, remotepath=nil, mountparamsoption=nil)
          @LocalPath = localpath
          @RemotePath = remotepath
          @MountParamsOption = mountparamsoption
        end

        def deserialize(params)
          @LocalPath = params['LocalPath']
          @RemotePath = params['RemotePath']
          @MountParamsOption = params['MountParamsOption']
        end
      end

      # COS存储选项概览信息。
      class CosOptionOverview < TencentCloud::Common::AbstractModel
        # @param LocalPath: <p>文件系统本地挂载路径。</p>
        # @type LocalPath: String
        # @param RemotePath: <p>COS桶地址。</p>
        # @type RemotePath: String
        # @param MountOption: <p>COS挂载参数</p>
        # @type MountOption: String

        attr_accessor :LocalPath, :RemotePath, :MountOption

        def initialize(localpath=nil, remotepath=nil, mountoption=nil)
          @LocalPath = localpath
          @RemotePath = remotepath
          @MountOption = mountoption
        end

        def deserialize(params)
          @LocalPath = params['LocalPath']
          @RemotePath = params['RemotePath']
          @MountOption = params['MountOption']
        end
      end

      # CreateCluster请求参数结构体
      class CreateClusterRequest < TencentCloud::Common::AbstractModel
        # @param Placement: <p>集群中实例所在的位置。</p>
        # @type Placement: :class:`Tencentcloud::Thpc.v20230321.models.Placement`
        # @param ManagerNode: <p>指定管理节点。</p>
        # @type ManagerNode: :class:`Tencentcloud::Thpc.v20230321.models.ManagerNode`
        # @param ManagerNodeCount: <p>指定管理节点的数量。默认取值：1。取值范围：1～2。</p>
        # @type ManagerNodeCount: Integer
        # @param ComputeNode: <p>指定计算节点。</p>
        # @type ComputeNode: :class:`Tencentcloud::Thpc.v20230321.models.ComputeNode`
        # @param ComputeNodeCount: <p>指定计算节点的数量。默认取值：0。</p>
        # @type ComputeNodeCount: Integer
        # @param SchedulerType: <p>调度器类型。默认取值：SLURM。<li>SLURM：SLURM调度器。</li></p>
        # @type SchedulerType: String
        # @param SchedulerVersion: <p>创建调度器的版本号，可填写版本号为“latest” 和 各调度器支持的版本号；如果是&quot;latest&quot;, 则代表创建的是平台当前支持的该类型调度器最新版本。如果不填写，默认创建的是“latest”版本调度器<br>各调度器支持的集群版本：</p><li>SLURM：21.08.8、23.11.7</li>
        # @type SchedulerVersion: String
        # @param ImageId: <p>指定有效的<a href="https://cloud.tencent.com/document/product/213/4940">镜像</a>ID，格式形如<code>img-xxx</code>。目前支持部分公有镜像和自定义镜像。公共镜像请参考<a href="https://cloud.tencent.com/document/product/1527/64818#.E9.95.9C.E5.83.8F">镜像限制</a></p>
        # @type ImageId: String
        # @param VirtualPrivateCloud: <p>私有网络相关信息配置。</p>
        # @type VirtualPrivateCloud: :class:`Tencentcloud::Thpc.v20230321.models.VirtualPrivateCloud`
        # @param LoginSettings: <p>集群登录设置。</p>
        # @type LoginSettings: :class:`Tencentcloud::Thpc.v20230321.models.LoginSettings`
        # @param SecurityGroupIds: <p>集群中实例所属安全组。该参数可以通过调用 <a href="https://cloud.tencent.com/document/api/215/15808">DescribeSecurityGroups</a> 的返回值中的sgId字段来获取。若不指定该参数，则绑定默认安全组。</p>
        # @type SecurityGroupIds: Array
        # @param ClientToken: <p>用于保证请求幂等性的字符串。该字符串由客户生成，需保证不同请求之间唯一，最大值不超过64个ASCII字符。若不指定该参数，则无法保证请求的幂等性。</p>
        # @type ClientToken: String
        # @param DryRun: <p>是否只预检此次请求。<br>true：发送检查请求，不会创建实例。检查项包括是否填写了必需参数，请求格式，业务限制和云服务器库存。<br>如果检查不通过，则返回对应错误码；<br>如果检查通过，则返回RequestId.<br>false（默认）：发送正常请求，通过检查后直接创建实例</p>
        # @type DryRun: Boolean
        # @param AccountType: <p>域名字服务类型。默认取值：NIS。</p><li>NIS：NIS域名字服务。</li>
        # @type AccountType: String
        # @param ClusterName: <p>集群显示名称。</p>
        # @type ClusterName: String
        # @param StorageOption: <p>集群存储选项</p>
        # @type StorageOption: :class:`Tencentcloud::Thpc.v20230321.models.StorageOption`
        # @param LoginNode: <p>指定登录节点。</p>
        # @type LoginNode: :class:`Tencentcloud::Thpc.v20230321.models.LoginNode`
        # @param LoginNodeCount: <p>指定登录节点的数量。默认取值：0。取值范围：0～10。</p>
        # @type LoginNodeCount: Integer
        # @param Tags: <p>创建集群时同时绑定的标签对说明。</p>
        # @type Tags: Array
        # @param AutoScalingType: <p>弹性伸缩类型。默认值：THPC_AS</p>
        # @type AutoScalingType: String
        # @param InitNodeScripts: <p>节点初始化脚本信息列表。</p>
        # @type InitNodeScripts: Array
        # @param HpcClusterId: <p>高性能计算集群ID。若创建的实例为高性能计算实例，需指定实例放置的集群，否则不可指定。</p>
        # @type HpcClusterId: String

        attr_accessor :Placement, :ManagerNode, :ManagerNodeCount, :ComputeNode, :ComputeNodeCount, :SchedulerType, :SchedulerVersion, :ImageId, :VirtualPrivateCloud, :LoginSettings, :SecurityGroupIds, :ClientToken, :DryRun, :AccountType, :ClusterName, :StorageOption, :LoginNode, :LoginNodeCount, :Tags, :AutoScalingType, :InitNodeScripts, :HpcClusterId

        def initialize(placement=nil, managernode=nil, managernodecount=nil, computenode=nil, computenodecount=nil, schedulertype=nil, schedulerversion=nil, imageid=nil, virtualprivatecloud=nil, loginsettings=nil, securitygroupids=nil, clienttoken=nil, dryrun=nil, accounttype=nil, clustername=nil, storageoption=nil, loginnode=nil, loginnodecount=nil, tags=nil, autoscalingtype=nil, initnodescripts=nil, hpcclusterid=nil)
          @Placement = placement
          @ManagerNode = managernode
          @ManagerNodeCount = managernodecount
          @ComputeNode = computenode
          @ComputeNodeCount = computenodecount
          @SchedulerType = schedulertype
          @SchedulerVersion = schedulerversion
          @ImageId = imageid
          @VirtualPrivateCloud = virtualprivatecloud
          @LoginSettings = loginsettings
          @SecurityGroupIds = securitygroupids
          @ClientToken = clienttoken
          @DryRun = dryrun
          @AccountType = accounttype
          @ClusterName = clustername
          @StorageOption = storageoption
          @LoginNode = loginnode
          @LoginNodeCount = loginnodecount
          @Tags = tags
          @AutoScalingType = autoscalingtype
          @InitNodeScripts = initnodescripts
          @HpcClusterId = hpcclusterid
        end

        def deserialize(params)
          unless params['Placement'].nil?
            @Placement = Placement.new
            @Placement.deserialize(params['Placement'])
          end
          unless params['ManagerNode'].nil?
            @ManagerNode = ManagerNode.new
            @ManagerNode.deserialize(params['ManagerNode'])
          end
          @ManagerNodeCount = params['ManagerNodeCount']
          unless params['ComputeNode'].nil?
            @ComputeNode = ComputeNode.new
            @ComputeNode.deserialize(params['ComputeNode'])
          end
          @ComputeNodeCount = params['ComputeNodeCount']
          @SchedulerType = params['SchedulerType']
          @SchedulerVersion = params['SchedulerVersion']
          @ImageId = params['ImageId']
          unless params['VirtualPrivateCloud'].nil?
            @VirtualPrivateCloud = VirtualPrivateCloud.new
            @VirtualPrivateCloud.deserialize(params['VirtualPrivateCloud'])
          end
          unless params['LoginSettings'].nil?
            @LoginSettings = LoginSettings.new
            @LoginSettings.deserialize(params['LoginSettings'])
          end
          @SecurityGroupIds = params['SecurityGroupIds']
          @ClientToken = params['ClientToken']
          @DryRun = params['DryRun']
          @AccountType = params['AccountType']
          @ClusterName = params['ClusterName']
          unless params['StorageOption'].nil?
            @StorageOption = StorageOption.new
            @StorageOption.deserialize(params['StorageOption'])
          end
          unless params['LoginNode'].nil?
            @LoginNode = LoginNode.new
            @LoginNode.deserialize(params['LoginNode'])
          end
          @LoginNodeCount = params['LoginNodeCount']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @AutoScalingType = params['AutoScalingType']
          unless params['InitNodeScripts'].nil?
            @InitNodeScripts = []
            params['InitNodeScripts'].each do |i|
              nodescript_tmp = NodeScript.new
              nodescript_tmp.deserialize(i)
              @InitNodeScripts << nodescript_tmp
            end
          end
          @HpcClusterId = params['HpcClusterId']
        end
      end

      # CreateCluster返回参数结构体
      class CreateClusterResponse < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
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

      # CreateScheduledAction请求参数结构体
      class CreateScheduledActionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群 ID。</p>
        # @type ClusterId: String
        # @param QueueName: <p>队列名称。</p>
        # @type QueueName: String
        # @param ScheduledActionName: <p>定时伸缩任务名称。</p>
        # @type ScheduledActionName: String
        # @param StartTime: <p>定时伸缩任务生效起始时间，格式：YYYY-MM-DD HH:MM:SS。</p>
        # @type StartTime: String
        # @param DesiredCapacity: <p>定时触发后队列期望节点数。</p>
        # @type DesiredCapacity: Integer
        # @param EndTime: <p>定时伸缩任务生效结束时间，格式：YYYY-MM-DD HH:MM:SS。不传则永久有效。</p>
        # @type EndTime: String
        # @param Recurrence: <p>重复策略，遵循 cron 表达式格式。不传则只执行一次。</p>
        # @type Recurrence: String

        attr_accessor :ClusterId, :QueueName, :ScheduledActionName, :StartTime, :DesiredCapacity, :EndTime, :Recurrence

        def initialize(clusterid=nil, queuename=nil, scheduledactionname=nil, starttime=nil, desiredcapacity=nil, endtime=nil, recurrence=nil)
          @ClusterId = clusterid
          @QueueName = queuename
          @ScheduledActionName = scheduledactionname
          @StartTime = starttime
          @DesiredCapacity = desiredcapacity
          @EndTime = endtime
          @Recurrence = recurrence
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
          @ScheduledActionName = params['ScheduledActionName']
          @StartTime = params['StartTime']
          @DesiredCapacity = params['DesiredCapacity']
          @EndTime = params['EndTime']
          @Recurrence = params['Recurrence']
        end
      end

      # CreateScheduledAction返回参数结构体
      class CreateScheduledActionResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # CreateWorkspaces请求参数结构体
      class CreateWorkspacesRequest < TencentCloud::Common::AbstractModel
        # @param ClientToken: 用于保证请求幂等性的字符串。该字符串由客户生成，需保证不同请求之间唯一，最大值不超过64个ASCII字符。若不指定该参数，则无法保证请求的幂等性。
        # @type ClientToken: String
        # @param Placement: 实例所在的位置。通过该参数可以指定实例所属可用区，所属项目，所属宿主机（在专用宿主机上创建子机时指定）等属性。 <b>注：如果您不指定LaunchTemplate参数，则Placement为必选参数。若同时传递Placement和LaunchTemplate，则默认覆盖LaunchTemplate中对应的Placement的值。</b>
        # @type Placement: :class:`Tencentcloud::Thpc.v20230321.models.SpacePlacement`
        # @param SpaceChargePrepaid: 预付费模式，即包年包月相关参数设置。通过该参数可以指定包年包月实例的购买时长、是否设置自动续费等属性。若指定实例的付费模式为预付费则该参数必传。
        # @type SpaceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.SpaceChargePrepaid`
        # @param SpaceChargeType: 工作空间计费类型，包括：PREPAID，UNDERWRITE。工作空间计费类型，包括：PREPAID，UNDERWRITE。
        # @type SpaceChargeType: String
        # @param SpaceType: 工作空间规格
        # @type SpaceType: String
        # @param ImageId: 镜像ID
        # @type ImageId: String
        # @param SystemDisk: 工作空间系统盘信息
        # @type SystemDisk: :class:`Tencentcloud::Thpc.v20230321.models.SpaceSystemDisk`
        # @param DataDisks: 工作空间数据盘信息
        # @type DataDisks: Array
        # @param VirtualPrivateCloud: 私有网络相关信息
        # @type VirtualPrivateCloud: :class:`Tencentcloud::Thpc.v20230321.models.SpaceVirtualPrivateCloud`
        # @param InternetAccessible: 公网带宽相关信息设置
        # @type InternetAccessible: :class:`Tencentcloud::Thpc.v20230321.models.SpaceInternetAccessible`
        # @param SpaceCount: 购买工作空间实例的数量
        # @type SpaceCount: Integer
        # @param SpaceName: 工作空间显示名称
        # @type SpaceName: String
        # @param LoginSettings: 工作空间登录设置
        # @type LoginSettings: :class:`Tencentcloud::Thpc.v20230321.models.LoginSettings`
        # @param SecurityGroupIds: 工作空间所属安全组
        # @type SecurityGroupIds: Array
        # @param EnhancedService: 增强服务
        # @type EnhancedService: :class:`Tencentcloud::Thpc.v20230321.models.EnhancedService`
        # @param DryRun: 是否只预检此次请求
        # @type DryRun: Boolean
        # @param UserData: 提供给工作空间使用的用户数据
        # @type UserData: String
        # @param DisasterRecoverGroupIds: 置放群组id
        # @type DisasterRecoverGroupIds: Array
        # @param TagSpecification: 标签描述列表
        # @type TagSpecification: Array
        # @param HpcClusterId: 高性能计算集群ID
        # @type HpcClusterId: String
        # @param CamRoleName: CAM角色名称
        # @type CamRoleName: String
        # @param HostName: 实例主机名。<br><li>点号（.）和短横线（-）不能作为 HostName 的首尾字符，不能连续使用。</li><br><li>Windows 实例：主机名名字符长度为[2, 15]，允许字母（不限制大小写）、数字和短横线（-）组成，不支持点号（.），不能全是数字。</li><br><li>其他类型（Linux 等）实例：主机名字符长度为[2, 60]，允许支持多个点号，点之间为一段，每段允许字母（不限制大小写）、数字和短横线（-）组成。</li><br><li>购买多台实例，如果指定模式串`{R:x}`，表示生成数字`[x, x+n-1]`，其中`n`表示购买实例的数量，例如`server{R:3}`，购买1台时，实例主机名为`server3`；购买2台时，实例主机名分别为`server3`，`server4`。支持指定多个模式串`{R:x}`。</li><br><li>购买多台实例，如果不指定模式串，则在实例主机名添加后缀`1、2...n`，其中`n`表示购买实例的数量，例如`server`，购买2台时，实例主机名分别为`server1`，`server2`。</li>
        # @type HostName: String

        attr_accessor :ClientToken, :Placement, :SpaceChargePrepaid, :SpaceChargeType, :SpaceType, :ImageId, :SystemDisk, :DataDisks, :VirtualPrivateCloud, :InternetAccessible, :SpaceCount, :SpaceName, :LoginSettings, :SecurityGroupIds, :EnhancedService, :DryRun, :UserData, :DisasterRecoverGroupIds, :TagSpecification, :HpcClusterId, :CamRoleName, :HostName

        def initialize(clienttoken=nil, placement=nil, spacechargeprepaid=nil, spacechargetype=nil, spacetype=nil, imageid=nil, systemdisk=nil, datadisks=nil, virtualprivatecloud=nil, internetaccessible=nil, spacecount=nil, spacename=nil, loginsettings=nil, securitygroupids=nil, enhancedservice=nil, dryrun=nil, userdata=nil, disasterrecovergroupids=nil, tagspecification=nil, hpcclusterid=nil, camrolename=nil, hostname=nil)
          @ClientToken = clienttoken
          @Placement = placement
          @SpaceChargePrepaid = spacechargeprepaid
          @SpaceChargeType = spacechargetype
          @SpaceType = spacetype
          @ImageId = imageid
          @SystemDisk = systemdisk
          @DataDisks = datadisks
          @VirtualPrivateCloud = virtualprivatecloud
          @InternetAccessible = internetaccessible
          @SpaceCount = spacecount
          @SpaceName = spacename
          @LoginSettings = loginsettings
          @SecurityGroupIds = securitygroupids
          @EnhancedService = enhancedservice
          @DryRun = dryrun
          @UserData = userdata
          @DisasterRecoverGroupIds = disasterrecovergroupids
          @TagSpecification = tagspecification
          @HpcClusterId = hpcclusterid
          @CamRoleName = camrolename
          @HostName = hostname
        end

        def deserialize(params)
          @ClientToken = params['ClientToken']
          unless params['Placement'].nil?
            @Placement = SpacePlacement.new
            @Placement.deserialize(params['Placement'])
          end
          unless params['SpaceChargePrepaid'].nil?
            @SpaceChargePrepaid = SpaceChargePrepaid.new
            @SpaceChargePrepaid.deserialize(params['SpaceChargePrepaid'])
          end
          @SpaceChargeType = params['SpaceChargeType']
          @SpaceType = params['SpaceType']
          @ImageId = params['ImageId']
          unless params['SystemDisk'].nil?
            @SystemDisk = SpaceSystemDisk.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['DataDisks'].nil?
            @DataDisks = []
            params['DataDisks'].each do |i|
              spacedatadisk_tmp = SpaceDataDisk.new
              spacedatadisk_tmp.deserialize(i)
              @DataDisks << spacedatadisk_tmp
            end
          end
          unless params['VirtualPrivateCloud'].nil?
            @VirtualPrivateCloud = SpaceVirtualPrivateCloud.new
            @VirtualPrivateCloud.deserialize(params['VirtualPrivateCloud'])
          end
          unless params['InternetAccessible'].nil?
            @InternetAccessible = SpaceInternetAccessible.new
            @InternetAccessible.deserialize(params['InternetAccessible'])
          end
          @SpaceCount = params['SpaceCount']
          @SpaceName = params['SpaceName']
          unless params['LoginSettings'].nil?
            @LoginSettings = LoginSettings.new
            @LoginSettings.deserialize(params['LoginSettings'])
          end
          @SecurityGroupIds = params['SecurityGroupIds']
          unless params['EnhancedService'].nil?
            @EnhancedService = EnhancedService.new
            @EnhancedService.deserialize(params['EnhancedService'])
          end
          @DryRun = params['DryRun']
          @UserData = params['UserData']
          @DisasterRecoverGroupIds = params['DisasterRecoverGroupIds']
          unless params['TagSpecification'].nil?
            @TagSpecification = []
            params['TagSpecification'].each do |i|
              tagspecification_tmp = TagSpecification.new
              tagspecification_tmp.deserialize(i)
              @TagSpecification << tagspecification_tmp
            end
          end
          @HpcClusterId = params['HpcClusterId']
          @CamRoleName = params['CamRoleName']
          @HostName = params['HostName']
        end
      end

      # CreateWorkspaces返回参数结构体
      class CreateWorkspacesResponse < TencentCloud::Common::AbstractModel
        # @param SpaceIdSet: 工作空间ID
        # @type SpaceIdSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SpaceIdSet, :RequestId

        def initialize(spaceidset=nil, requestid=nil)
          @SpaceIdSet = spaceidset
          @RequestId = requestid
        end

        def deserialize(params)
          @SpaceIdSet = params['SpaceIdSet']
          @RequestId = params['RequestId']
        end
      end

      # 描述了数据盘的信息
      class DataDisk < TencentCloud::Common::AbstractModel
        # @param DiskSize: 数据盘大小，单位：GB。最小调整步长为10G，不同数据盘类型取值范围不同，具体限制详见：[存储概述](https://cloud.tencent.com/document/product/213/4952)。默认值为0，表示不购买数据盘。更多限制详见产品文档。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskSize: Integer
        # @param DiskType: 数据盘类型。数据盘类型限制详见[存储概述](https://cloud.tencent.com/document/product/213/4952)。取值范围：<br><li>LOCAL_NVME：本地NVME硬盘，与InstanceType强相关，不支持指定<br><li>LOCAL_PRO：本地HDD硬盘，与InstanceType强相关，不支持指定<br><li>CLOUD_BASIC：普通云硬盘<br><li>CLOUD_PREMIUM：高性能云硬盘<br><li>CLOUD_SSD：SSD云硬盘<br><li>CLOUD_HSSD：增强型SSD云硬盘<br><li>CLOUD_TSSD：极速型SSD云硬盘<br><li>CLOUD_BSSD：通用型SSD云硬盘
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskType: String

        attr_accessor :DiskSize, :DiskType

        def initialize(disksize=nil, disktype=nil)
          @DiskSize = disksize
          @DiskType = disktype
        end

        def deserialize(params)
          @DiskSize = params['DiskSize']
          @DiskType = params['DiskType']
        end
      end

      # DeleteCluster请求参数结构体
      class DeleteClusterRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DeleteCluster返回参数结构体
      class DeleteClusterResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteClusterStorageOption请求参数结构体
      class DeleteClusterStorageOptionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param LocalPath: 本地挂载路径。
        # @type LocalPath: String

        attr_accessor :ClusterId, :LocalPath

        def initialize(clusterid=nil, localpath=nil)
          @ClusterId = clusterid
          @LocalPath = localpath
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @LocalPath = params['LocalPath']
        end
      end

      # DeleteClusterStorageOption返回参数结构体
      class DeleteClusterStorageOptionResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteJob请求参数结构体
      class DeleteJobRequest < TencentCloud::Common::AbstractModel
        # @param JobId: 作业任务ID
        # @type JobId: String

        attr_accessor :JobId

        def initialize(jobid=nil)
          @JobId = jobid
        end

        def deserialize(params)
          @JobId = params['JobId']
        end
      end

      # DeleteJob返回参数结构体
      class DeleteJobResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteNodes请求参数结构体
      class DeleteNodesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param NodeIds: 节点ID。
        # @type NodeIds: Array

        attr_accessor :ClusterId, :NodeIds

        def initialize(clusterid=nil, nodeids=nil)
          @ClusterId = clusterid
          @NodeIds = nodeids
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @NodeIds = params['NodeIds']
        end
      end

      # DeleteNodes返回参数结构体
      class DeleteNodesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteQueue请求参数结构体
      class DeleteQueueRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param QueueName: 队列名称。<br><li>最多支持32个字符。
        # @type QueueName: String

        attr_accessor :ClusterId, :QueueName

        def initialize(clusterid=nil, queuename=nil)
          @ClusterId = clusterid
          @QueueName = queuename
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
        end
      end

      # DeleteQueue返回参数结构体
      class DeleteQueueResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteScheduledAction请求参数结构体
      class DeleteScheduledActionRequest < TencentCloud::Common::AbstractModel
        # @param ScheduledActionIds: <p>定时伸缩任务 ID 列表，最多 20 个。</p>
        # @type ScheduledActionIds: Array

        attr_accessor :ScheduledActionIds

        def initialize(scheduledactionids=nil)
          @ScheduledActionIds = scheduledactionids
        end

        def deserialize(params)
          @ScheduledActionIds = params['ScheduledActionIds']
        end
      end

      # DeleteScheduledAction返回参数结构体
      class DeleteScheduledActionResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoScalingConfiguration请求参数结构体
      class DescribeAutoScalingConfigurationRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String
        # @param QueueName: <p>队列名称</p>
        # @type QueueName: String

        attr_accessor :ClusterId, :QueueName

        def initialize(clusterid=nil, queuename=nil)
          @ClusterId = clusterid
          @QueueName = queuename
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
        end
      end

      # DescribeAutoScalingConfiguration返回参数结构体
      class DescribeAutoScalingConfigurationResponse < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String
        # @param ExpansionBusyTime: <p>任务连续等待时间，队列的任务处于连续等待的时间。单位秒。</p>
        # @type ExpansionBusyTime: Integer
        # @param ShrinkIdleTime: <p>节点连续空闲（未运行作业）时间，一个节点连续处于空闲状态时间。</p>
        # @type ShrinkIdleTime: Integer
        # @param QueueConfigs: <p>扩容队列配置概览列表。</p>
        # @type QueueConfigs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterId, :ExpansionBusyTime, :ShrinkIdleTime, :QueueConfigs, :RequestId

        def initialize(clusterid=nil, expansionbusytime=nil, shrinkidletime=nil, queueconfigs=nil, requestid=nil)
          @ClusterId = clusterid
          @ExpansionBusyTime = expansionbusytime
          @ShrinkIdleTime = shrinkidletime
          @QueueConfigs = queueconfigs
          @RequestId = requestid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ExpansionBusyTime = params['ExpansionBusyTime']
          @ShrinkIdleTime = params['ShrinkIdleTime']
          unless params['QueueConfigs'].nil?
            @QueueConfigs = []
            params['QueueConfigs'].each do |i|
              queueconfigoverview_tmp = QueueConfigOverview.new
              queueconfigoverview_tmp.deserialize(i)
              @QueueConfigs << queueconfigoverview_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterActivities请求参数结构体
      class DescribeClusterActivitiesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。通过该参数指定需要查询活动历史记录的集群。</p>
        # @type ClusterId: String
        # @param Offset: <p>偏移量，默认为0。关于<code>Offset</code>的更进一步介绍请参考 API <a href="https://cloud.tencent.com/document/api/213/15688">简介</a>中的相关小节。</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认为20，最大值为100。关于<code>Limit</code>的更进一步介绍请参考 API <a href="https://cloud.tencent.com/document/api/213/15688">简介</a>中的相关小节。</p>
        # @type Limit: Integer
        # @param Filters: <li><strong>queue-name</strong></li> <p style="padding-left: 30px;">按照【<strong>队列名称</strong>】进行过滤。队列名称形如：compute。</p><p style="padding-left: 30px;">类型：String</p><p style="padding-left: 30px;">必选：否</p><p style="padding-left: 30px;">每次请求的<code>Filters</code>的上限为10，<code>Filter.Values</code>的上限为5。</p>
        # @type Filters: Array

        attr_accessor :ClusterId, :Offset, :Limit, :Filters

        def initialize(clusterid=nil, offset=nil, limit=nil, filters=nil)
          @ClusterId = clusterid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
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

      # DescribeClusterActivities返回参数结构体
      class DescribeClusterActivitiesResponse < TencentCloud::Common::AbstractModel
        # @param ClusterActivitySet: <p>集群活动历史记录列表。</p>
        # @type ClusterActivitySet: Array
        # @param TotalCount: <p>集群活动历史记录数量。</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterActivitySet, :TotalCount, :RequestId

        def initialize(clusteractivityset=nil, totalcount=nil, requestid=nil)
          @ClusterActivitySet = clusteractivityset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClusterActivitySet'].nil?
            @ClusterActivitySet = []
            params['ClusterActivitySet'].each do |i|
              clusteractivity_tmp = ClusterActivity.new
              clusteractivity_tmp.deserialize(i)
              @ClusterActivitySet << clusteractivity_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterDedicatedProxy请求参数结构体
      class DescribeClusterDedicatedProxyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterDedicatedProxy返回参数结构体
      class DescribeClusterDedicatedProxyResponse < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>代理是否已开通。true表示已开通，false表示从未开通。</p>
        # @type Enabled: Boolean
        # @param EndPointId: <p>终端节点ID。未开通代理时为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndPointId: String
        # @param EndPointVip: <p>终端节点VIP地址。未开通代理时为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndPointVip: String
        # @param EndPointReady: <p>终端节点是否就绪。true表示已就绪可用，false表示未就绪或未开通。</p>
        # @type EndPointReady: Boolean
        # @param EndPointStatus: <p>终端节点状态。取值范围：<li>ACTIVE：已激活</li><li>BINDCHANGE：变更中</li><li>BINDINGCREATE：创建中</li><li>BINDINGDELETE：删除中</li><li>ABNORMAL：异常</li><li>UNKNOWN：未知</li><li>ASSUME_ROLE_FAILED：授权失败</li></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndPointStatus: String
        # @param LastKnownStatus: <p>上次同步的终端节点状态（DB记录值）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastKnownStatus: String
        # @param EndPointServiceId: <p>终端节点服务ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndPointServiceId: String
        # @param VpcId: <p>私有网络ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: <p>子网ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param CreateTime: <p>代理创建时间。未开通时为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param LastSyncTime: <p>上次状态同步时间。cron未同步过时为null。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastSyncTime: String
        # @param RealtimeQueryTime: <p>本次实时查询时间。未开通时为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RealtimeQueryTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Enabled, :EndPointId, :EndPointVip, :EndPointReady, :EndPointStatus, :LastKnownStatus, :EndPointServiceId, :VpcId, :SubnetId, :CreateTime, :LastSyncTime, :RealtimeQueryTime, :RequestId

        def initialize(enabled=nil, endpointid=nil, endpointvip=nil, endpointready=nil, endpointstatus=nil, lastknownstatus=nil, endpointserviceid=nil, vpcid=nil, subnetid=nil, createtime=nil, lastsynctime=nil, realtimequerytime=nil, requestid=nil)
          @Enabled = enabled
          @EndPointId = endpointid
          @EndPointVip = endpointvip
          @EndPointReady = endpointready
          @EndPointStatus = endpointstatus
          @LastKnownStatus = lastknownstatus
          @EndPointServiceId = endpointserviceid
          @VpcId = vpcid
          @SubnetId = subnetid
          @CreateTime = createtime
          @LastSyncTime = lastsynctime
          @RealtimeQueryTime = realtimequerytime
          @RequestId = requestid
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @EndPointId = params['EndPointId']
          @EndPointVip = params['EndPointVip']
          @EndPointReady = params['EndPointReady']
          @EndPointStatus = params['EndPointStatus']
          @LastKnownStatus = params['LastKnownStatus']
          @EndPointServiceId = params['EndPointServiceId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @CreateTime = params['CreateTime']
          @LastSyncTime = params['LastSyncTime']
          @RealtimeQueryTime = params['RealtimeQueryTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterMonitorStatus请求参数结构体
      class DescribeClusterMonitorStatusRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterMonitorStatus返回参数结构体
      class DescribeClusterMonitorStatusResponse < TencentCloud::Common::AbstractModel
        # @param MonitorStatus: <p>集群监控状态</p>
        # @type MonitorStatus: String
        # @param PrometheusId: <p>集群关联的prometheus实例ID</p>
        # @type PrometheusId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MonitorStatus, :PrometheusId, :RequestId

        def initialize(monitorstatus=nil, prometheusid=nil, requestid=nil)
          @MonitorStatus = monitorstatus
          @PrometheusId = prometheusid
          @RequestId = requestid
        end

        def deserialize(params)
          @MonitorStatus = params['MonitorStatus']
          @PrometheusId = params['PrometheusId']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterStorageOption请求参数结构体
      class DescribeClusterStorageOptionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeClusterStorageOption返回参数结构体
      class DescribeClusterStorageOptionResponse < TencentCloud::Common::AbstractModel
        # @param StorageOption: 集群存储选项信息概览。
        # @type StorageOption: :class:`Tencentcloud::Thpc.v20230321.models.StorageOptionOverview`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StorageOption, :RequestId

        def initialize(storageoption=nil, requestid=nil)
          @StorageOption = storageoption
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['StorageOption'].nil?
            @StorageOption = StorageOptionOverview.new
            @StorageOption.deserialize(params['StorageOption'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusters请求参数结构体
      class DescribeClustersRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIds: 集群ID列表。通过该参数可以指定需要查询信息的集群列表。<br>如果您不指定该参数，则返回Limit数量以内的集群信息。
        # @type ClusterIds: Array
        # @param Offset: 偏移量，默认为0。关于`Offset`的更进一步介绍请参考 API [简介](https://cloud.tencent.com/document/api/213/15688)中的相关小节。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为20，最大值为100。关于`Limit`的更进一步介绍请参考 API [简介](https://cloud.tencent.com/document/api/213/15688)中的相关小节。
        # @type Limit: Integer
        # @param Filters: <ul>
        #     <li><strong>cluster-type</strong>
        #         <p style="padding-left: 30px;">按照【<strong>集群类型</strong>】进行过滤</p>
        #         <p style="padding-left: 30px;">类型：String</p>
        #         <p style="padding-left: 30px;">必选：否</p>
        #     </li>
        # </ul>
        # <p style="padding-left: 30px;">每次请求的`Filters`的上限为10，`Filter.Values`的上限为5。</p>
        # @type Filters: Array

        attr_accessor :ClusterIds, :Offset, :Limit, :Filters

        def initialize(clusterids=nil, offset=nil, limit=nil, filters=nil)
          @ClusterIds = clusterids
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @ClusterIds = params['ClusterIds']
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

      # DescribeClusters返回参数结构体
      class DescribeClustersResponse < TencentCloud::Common::AbstractModel
        # @param ClusterSet: 集群概览信息列表。
        # @type ClusterSet: Array
        # @param TotalCount: 集群数量。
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
              clusteroverview_tmp = ClusterOverview.new
              clusteroverview_tmp.deserialize(i)
              @ClusterSet << clusteroverview_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInitNodeScripts请求参数结构体
      class DescribeInitNodeScriptsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DescribeInitNodeScripts返回参数结构体
      class DescribeInitNodeScriptsResponse < TencentCloud::Common::AbstractModel
        # @param InitNodeScriptSet: 节点初始化脚本列表。
        # @type InitNodeScriptSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InitNodeScriptSet, :RequestId

        def initialize(initnodescriptset=nil, requestid=nil)
          @InitNodeScriptSet = initnodescriptset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InitNodeScriptSet'].nil?
            @InitNodeScriptSet = []
            params['InitNodeScriptSet'].each do |i|
              nodescript_tmp = NodeScript.new
              nodescript_tmp.deserialize(i)
              @InitNodeScriptSet << nodescript_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceFamilies请求参数结构体
      class DescribeInstanceFamiliesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群 ID。</p>
        # @type ClusterId: String
        # @param Vendor: <p>GPU 厂商过滤条件。</p>
        # @type Vendor: String

        attr_accessor :ClusterId, :Vendor

        def initialize(clusterid=nil, vendor=nil)
          @ClusterId = clusterid
          @Vendor = vendor
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Vendor = params['Vendor']
        end
      end

      # DescribeInstanceFamilies返回参数结构体
      class DescribeInstanceFamiliesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobSubmitInfo请求参数结构体
      class DescribeJobSubmitInfoRequest < TencentCloud::Common::AbstractModel
        # @param JobId: 作业ID
        # @type JobId: String

        attr_accessor :JobId

        def initialize(jobid=nil)
          @JobId = jobid
        end

        def deserialize(params)
          @JobId = params['JobId']
        end
      end

      # DescribeJobSubmitInfo返回参数结构体
      class DescribeJobSubmitInfoResponse < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param QueueName: 队列名称
        # @type QueueName: String
        # @param Job: 作业信息
        # @type Job: :class:`Tencentcloud::Thpc.v20230321.models.Job`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClusterId, :QueueName, :Job, :RequestId

        def initialize(clusterid=nil, queuename=nil, job=nil, requestid=nil)
          @ClusterId = clusterid
          @QueueName = queuename
          @Job = job
          @RequestId = requestid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
          unless params['Job'].nil?
            @Job = Job.new
            @Job.deserialize(params['Job'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobsOverview请求参数结构体
      class DescribeJobsOverviewRequest < TencentCloud::Common::AbstractModel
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

      # DescribeJobsOverview返回参数结构体
      class DescribeJobsOverviewResponse < TencentCloud::Common::AbstractModel
        # @param JobTotal: <p>作业任务数量</p>
        # @type JobTotal: Integer
        # @param QueuingJobTotal: <p>排队中的作业任务数量</p>
        # @type QueuingJobTotal: Integer
        # @param RunningJobTotal: <p>运行中的作业数量</p>
        # @type RunningJobTotal: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobTotal, :QueuingJobTotal, :RunningJobTotal, :RequestId

        def initialize(jobtotal=nil, queuingjobtotal=nil, runningjobtotal=nil, requestid=nil)
          @JobTotal = jobtotal
          @QueuingJobTotal = queuingjobtotal
          @RunningJobTotal = runningjobtotal
          @RequestId = requestid
        end

        def deserialize(params)
          @JobTotal = params['JobTotal']
          @QueuingJobTotal = params['QueuingJobTotal']
          @RunningJobTotal = params['RunningJobTotal']
          @RequestId = params['RequestId']
        end
      end

      # DescribeJobs请求参数结构体
      class DescribeJobsRequest < TencentCloud::Common::AbstractModel
        # @param JobIds: 作业任务ID列表
        # @type JobIds: Array
        # @param Filters: 过滤列表
        # @type Filters: Array
        # @param Offset: 偏移量，默认为0。 关于`Offset`的更进一步介绍请参考 API [简介](https://cloud.tencent.com/document/api/213/15688)中的相关小节。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为20，最大值为100。关于`Limit`的更进一步介绍请参考 API [简介](https://cloud.tencent.com/document/api/213/15688)中的相关小节。
        # @type Limit: Integer

        attr_accessor :JobIds, :Filters, :Offset, :Limit

        def initialize(jobids=nil, filters=nil, offset=nil, limit=nil)
          @JobIds = jobids
          @Filters = filters
          @Offset = offset
          @Limit = limit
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
        end
      end

      # DescribeJobs返回参数结构体
      class DescribeJobsResponse < TencentCloud::Common::AbstractModel
        # @param JobSet: 作业任务概览列表
        # @type JobSet: Array
        # @param TotalCount: 符合条件的作业任务数量。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobSet, :TotalCount, :RequestId

        def initialize(jobset=nil, totalcount=nil, requestid=nil)
          @JobSet = jobset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['JobSet'].nil?
            @JobSet = []
            params['JobSet'].each do |i|
              jobview_tmp = JobView.new
              jobview_tmp.deserialize(i)
              @JobSet << jobview_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNodes请求参数结构体
      class DescribeNodesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param Filters: <ul>    <li><strong>queue-name</strong>        <p style="padding-left: 30px;">按照【<strong>队列名称</strong>】进行过滤。队列名称形如：compute。</p>        <p style="padding-left: 30px;">类型：String</p>        <p style="padding-left: 30px;">必选：否</p>    </li>    <li><strong>node-role</strong>        <p style="padding-left: 30px;">按照【<strong>节点角色</strong>】进行过滤。节点角色形如：Manager。（Manager：管控节点。Compute：计算节点。Login：登录节点。ManagerBackup：备用管控节点。）</p>        <p style="padding-left: 30px;">类型：String</p>        <p style="padding-left: 30px;">必选：否</p>    </li>    <li><strong>node-type</strong>        <p style="padding-left: 30px;">按照【<strong>节点类型</strong>】进行过滤。节点类型形如：STATIC。(STATIC：静态节点。DYNAMIC：弹性节点。)</p>        <p style="padding-left: 30px;">类型：String</p>        <p style="padding-left: 30px;">必选：否</p>    </li>  <li><strong>instance-id</strong>        <p style="padding-left: 30px;">按照【<strong>CVM实例资源ID</strong>】进行过滤。资源ID名称形如：ins-xxx。</p>        <p style="padding-left: 30px;">类型：String</p>        <p style="padding-left: 30px;">必选：否</p>    </li> </ul><p style="padding-left: 30px;">每次请求的`Filters`的上限为10，`Filter.Values`的上限为100。</p>
        # @type Filters: Array
        # @param Offset: 偏移量，默认为0。关于`Offset`的更进一步介绍请参考 API [简介](https://cloud.tencent.com/document/api/213/15688)中的相关小节。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为20，最大值为100。关于`Limit`的更进一步介绍请参考 API [简介](https://cloud.tencent.com/document/api/213/15688)中的相关小节。
        # @type Limit: Integer

        attr_accessor :ClusterId, :Filters, :Offset, :Limit

        def initialize(clusterid=nil, filters=nil, offset=nil, limit=nil)
          @ClusterId = clusterid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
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

      # DescribeNodes返回参数结构体
      class DescribeNodesResponse < TencentCloud::Common::AbstractModel
        # @param NodeSet: 节点概览信息列表。
        # @type NodeSet: Array
        # @param TotalCount: 符合条件的节点数量。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NodeSet, :TotalCount, :RequestId

        def initialize(nodeset=nil, totalcount=nil, requestid=nil)
          @NodeSet = nodeset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NodeSet'].nil?
            @NodeSet = []
            params['NodeSet'].each do |i|
              nodeoverview_tmp = NodeOverview.new
              nodeoverview_tmp.deserialize(i)
              @NodeSet << nodeoverview_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeQueueAutoScalingOverview请求参数结构体
      class DescribeQueueAutoScalingOverviewRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群 ID。
        # @type ClusterId: String
        # @param QueueNames: 队列名称列表。不传则返回所有队列的弹性伸缩概览信息。
        # @type QueueNames: Array

        attr_accessor :ClusterId, :QueueNames

        def initialize(clusterid=nil, queuenames=nil)
          @ClusterId = clusterid
          @QueueNames = queuenames
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueNames = params['QueueNames']
        end
      end

      # DescribeQueueAutoScalingOverview返回参数结构体
      class DescribeQueueAutoScalingOverviewResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeQueueAutoScaling请求参数结构体
      class DescribeQueueAutoScalingRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群 ID。
        # @type ClusterId: String
        # @param QueueName: 队列名称。不传则返回所有队列的弹性伸缩配置。
        # @type QueueName: String

        attr_accessor :ClusterId, :QueueName

        def initialize(clusterid=nil, queuename=nil)
          @ClusterId = clusterid
          @QueueName = queuename
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
        end
      end

      # DescribeQueueAutoScaling返回参数结构体
      class DescribeQueueAutoScalingResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeQueues请求参数结构体
      class DescribeQueuesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param Offset: 偏移量，默认为0。关于`Offset`的更进一步介绍请参考 API [简介](https://cloud.tencent.com/document/api/213/15688)中的相关小节。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为20，最大值为100。关于`Limit`的更进一步介绍请参考 API [简介](https://cloud.tencent.com/document/api/213/15688)中的相关小节。
        # @type Limit: Integer

        attr_accessor :ClusterId, :Offset, :Limit

        def initialize(clusterid=nil, offset=nil, limit=nil)
          @ClusterId = clusterid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeQueues返回参数结构体
      class DescribeQueuesResponse < TencentCloud::Common::AbstractModel
        # @param QueueSet: 队列概览信息列表。
        # @type QueueSet: Array
        # @param TotalCount: 符合条件的队列数量。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :QueueSet, :TotalCount, :RequestId

        def initialize(queueset=nil, totalcount=nil, requestid=nil)
          @QueueSet = queueset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['QueueSet'].nil?
            @QueueSet = []
            params['QueueSet'].each do |i|
              queueoverview_tmp = QueueOverview.new
              queueoverview_tmp.deserialize(i)
              @QueueSet << queueoverview_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeScheduledActions请求参数结构体
      class DescribeScheduledActionsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群 ID。</p>
        # @type ClusterId: String
        # @param QueueName: <p>队列名称。</p>
        # @type QueueName: String
        # @param ScheduledActionIds: <p>定时伸缩任务 ID 列表。</p>
        # @type ScheduledActionIds: Array
        # @param Status: <p>任务状态过滤条件。</p>
        # @type Status: String

        attr_accessor :ClusterId, :QueueName, :ScheduledActionIds, :Status

        def initialize(clusterid=nil, queuename=nil, scheduledactionids=nil, status=nil)
          @ClusterId = clusterid
          @QueueName = queuename
          @ScheduledActionIds = scheduledactionids
          @Status = status
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
          @ScheduledActionIds = params['ScheduledActionIds']
          @Status = params['Status']
        end
      end

      # DescribeScheduledActions返回参数结构体
      class DescribeScheduledActionsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeWorkspaces请求参数结构体
      class DescribeWorkspacesRequest < TencentCloud::Common::AbstractModel
        # @param SpaceIds: <p>集群ID列表。通过该参数可以指定需要查询信息的集群列表。<br>如果您不指定该参数，则返回Limit数量以内的集群信息。</p>
        # @type SpaceIds: Array
        # @param Offset: <p>偏移量，默认为0。关于<code>Offset</code>的更进一步介绍请参考 API <a href="https://cloud.tencent.com/document/api/213/15688">简介</a>中的相关小节。</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认为20，最大值为100。关于<code>Limit</code>的更进一步介绍请参考 API <a href="https://cloud.tencent.com/document/api/213/15688">简介</a>中的相关小节。</p>
        # @type Limit: Integer
        # @param Filters: <ul>   <li>     <strong>zone</strong>     <p style="padding-left: 30px;">按照【<strong>可用区</strong>】进行过滤</p>     <p style="padding-left: 30px;">类型：String</p>     <p style="padding-left: 30px;">必选：否</p></li>     <li>     <strong>space-id</strong>     <p style="padding-left: 30px;">按照【<strong>工作空间实例ID</strong>】进行过滤</p>     <p style="padding-left: 30px;">类型：String</p>     <p style="padding-left: 30px;">必选：否</p></li>     <li>     <strong>cvm-instance-id</strong>     <p style="padding-left: 30px;">按照【<strong>CVM实例ID</strong>】进行过滤</p>     <p style="padding-left: 30px;">类型：String</p>     <p style="padding-left: 30px;">必选：否</p></li>     <li>     <strong>space-state</strong>     <p style="padding-left: 30px;">按照【<strong>工作空间状态</strong>】进行过滤</p>     <p style="padding-left: 30px;">类型：String</p>     <p style="padding-left: 30px;">必选：否</p></li>     <li>     <strong>space-name</strong>     <p style="padding-left: 30px;">按照【<strong>工作空间别名</strong>】进行过滤</p>     <p style="padding-left: 30px;">类型：String</p>     <p style="padding-left: 30px;">必选：否</p></li>     <li>     <strong>space-charge-type</strong>     <p style="padding-left: 30px;">按照【<strong>工作空间实例付费模式</strong>】进行过滤</p>     <p style="padding-left: 30px;">类型：String</p>     <p style="padding-left: 30px;">必选：否</p></li>     <li>     <strong>tag-key</strong>     <p style="padding-left: 30px;">按照【<strong>标签键</strong>】进行过滤</p>     <p style="padding-left: 30px;">类型：String</p>     <p style="padding-left: 30px;">必选：否</p></li>     <li>     <strong>tag-value</strong>     <p style="padding-left: 30px;">按照【<strong>标签值</strong>】进行过滤</p>     <p style="padding-left: 30px;">类型：String</p>     <p style="padding-left: 30px;">必选：否</p></li> </ul> <p style="padding-left: 30px;">每次请求的<code>Filters</code>的上限为10，<code>Filter.Values</code>的上限为5。</p>
        # @type Filters: Array

        attr_accessor :SpaceIds, :Offset, :Limit, :Filters

        def initialize(spaceids=nil, offset=nil, limit=nil, filters=nil)
          @SpaceIds = spaceids
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @SpaceIds = params['SpaceIds']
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

      # DescribeWorkspaces返回参数结构体
      class DescribeWorkspacesResponse < TencentCloud::Common::AbstractModel
        # @param SpaceSet: <p>集群概览信息列表</p>
        # @type SpaceSet: Array
        # @param TotalCount: <p>集群数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SpaceSet, :TotalCount, :RequestId

        def initialize(spaceset=nil, totalcount=nil, requestid=nil)
          @SpaceSet = spaceset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SpaceSet'].nil?
            @SpaceSet = []
            params['SpaceSet'].each do |i|
              spaceinfo_tmp = SpaceInfo.new
              spaceinfo_tmp.deserialize(i)
              @SpaceSet << spaceinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DetachNodes请求参数结构体
      class DetachNodesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群id</p>
        # @type ClusterId: String
        # @param NodeIds: <p>集群中的节点id</p>
        # @type NodeIds: Array

        attr_accessor :ClusterId, :NodeIds

        def initialize(clusterid=nil, nodeids=nil)
          @ClusterId = clusterid
          @NodeIds = nodeids
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @NodeIds = params['NodeIds']
        end
      end

      # DetachNodes返回参数结构体
      class DetachNodesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DisableClusterDedicatedProxy请求参数结构体
      class DisableClusterDedicatedProxyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DisableClusterDedicatedProxy返回参数结构体
      class DisableClusterDedicatedProxyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DisableClusterMonitor请求参数结构体
      class DisableClusterMonitorRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String

        attr_accessor :ClusterId

        def initialize(clusterid=nil)
          @ClusterId = clusterid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
        end
      end

      # DisableClusterMonitor返回参数结构体
      class DisableClusterMonitorResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 容器配置信息。
      class Docker < TencentCloud::Common::AbstractModel
        # @param Image: 容器镜像地址
        # @type Image: String
        # @param RunArgs: 容器运行参数
        # @type RunArgs: Array

        attr_accessor :Image, :RunArgs

        def initialize(image=nil, runargs=nil)
          @Image = image
          @RunArgs = runargs
        end

        def deserialize(params)
          @Image = params['Image']
          @RunArgs = params['RunArgs']
        end
      end

      # EnableClusterDedicatedProxy请求参数结构体
      class EnableClusterDedicatedProxyRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String
        # @param VpcId: <p>私有网络ID，形如<code>vpc-xxx</code>。可通过调用<a href="https://cloud.tencent.com/document/api/215/15778">DescribeVpcs</a>获取。若不指定，则使用集群已绑定的VPC。</p>
        # @type VpcId: String
        # @param SubnetId: <p>私有网络子网ID，形如<code>subnet-xxx</code>。可通过调用<a href="https://cloud.tencent.com/document/api/215/15784">DescribeSubnets</a>获取。与VpcId需同时指定或同时不指定。</p>
        # @type SubnetId: String

        attr_accessor :ClusterId, :VpcId, :SubnetId

        def initialize(clusterid=nil, vpcid=nil, subnetid=nil)
          @ClusterId = clusterid
          @VpcId = vpcid
          @SubnetId = subnetid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
        end
      end

      # EnableClusterDedicatedProxy返回参数结构体
      class EnableClusterDedicatedProxyResponse < TencentCloud::Common::AbstractModel
        # @param EndPointId: <p>终端节点ID。</p>
        # @type EndPointId: String
        # @param EndPointVip: <p>终端节点VIP地址。</p>
        # @type EndPointVip: String
        # @param EndPointReady: <p>终端节点是否就绪。true表示已就绪，false表示未就绪。</p>
        # @type EndPointReady: Boolean
        # @param EndPointStatus: <p>终端节点状态。取值范围：<li>ACTIVE：已激活</li><li>BINDCHANGE：变更中</li><li>BINDINGCREATE：创建中</li><li>BINDINGDELETE：删除中</li></p>
        # @type EndPointStatus: String
        # @param VpcId: <p>私有网络ID。</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网ID。</p>
        # @type SubnetId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EndPointId, :EndPointVip, :EndPointReady, :EndPointStatus, :VpcId, :SubnetId, :RequestId

        def initialize(endpointid=nil, endpointvip=nil, endpointready=nil, endpointstatus=nil, vpcid=nil, subnetid=nil, requestid=nil)
          @EndPointId = endpointid
          @EndPointVip = endpointvip
          @EndPointReady = endpointready
          @EndPointStatus = endpointstatus
          @VpcId = vpcid
          @SubnetId = subnetid
          @RequestId = requestid
        end

        def deserialize(params)
          @EndPointId = params['EndPointId']
          @EndPointVip = params['EndPointVip']
          @EndPointReady = params['EndPointReady']
          @EndPointStatus = params['EndPointStatus']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @RequestId = params['RequestId']
        end
      end

      # EnableClusterMonitor请求参数结构体
      class EnableClusterMonitorRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String
        # @param PrometheusId: <p>Prometheus实例ID</p>
        # @type PrometheusId: String

        attr_accessor :ClusterId, :PrometheusId

        def initialize(clusterid=nil, prometheusid=nil)
          @ClusterId = clusterid
          @PrometheusId = prometheusid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @PrometheusId = params['PrometheusId']
        end
      end

      # EnableClusterMonitor返回参数结构体
      class EnableClusterMonitorResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 描述了实例的增强服务启用情况与其设置，如云安全，腾讯云可观测平台等实例 Agent
      class EnhancedService < TencentCloud::Common::AbstractModel
        # @param SecurityService: 开启云安全服务。若不指定该参数，则默认开启云安全服务。
        # @type SecurityService: :class:`Tencentcloud::Thpc.v20230321.models.RunSecurityServiceEnabled`
        # @param MonitorService: 开启腾讯云可观测平台服务。若不指定该参数，则默认开启腾讯云可观测平台服务。
        # @type MonitorService: :class:`Tencentcloud::Thpc.v20230321.models.RunMonitorServiceEnabled`
        # @param AutomationService: 开启云自动化助手服务（TencentCloud Automation Tools，TAT）。若不指定该参数，默认开启云自动化助手服务。
        # @type AutomationService: :class:`Tencentcloud::Thpc.v20230321.models.RunAutomationServiceEnabled`

        attr_accessor :SecurityService, :MonitorService, :AutomationService

        def initialize(securityservice=nil, monitorservice=nil, automationservice=nil)
          @SecurityService = securityservice
          @MonitorService = monitorservice
          @AutomationService = automationservice
        end

        def deserialize(params)
          unless params['SecurityService'].nil?
            @SecurityService = RunSecurityServiceEnabled.new
            @SecurityService.deserialize(params['SecurityService'])
          end
          unless params['MonitorService'].nil?
            @MonitorService = RunMonitorServiceEnabled.new
            @MonitorService.deserialize(params['MonitorService'])
          end
          unless params['AutomationService'].nil?
            @AutomationService = RunAutomationServiceEnabled.new
            @AutomationService.deserialize(params['AutomationService'])
          end
        end
      end

      # 用户自定义环境变量。
      class EnvVar < TencentCloud::Common::AbstractModel
        # @param Name: ENV
        # @type Name: String
        # @param Value: test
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

      # 弹性扩容节点配置信息。
      class ExpansionNodeConfig < TencentCloud::Common::AbstractModel
        # @param Placement: 扩容实例所在的位置。
        # @type Placement: :class:`Tencentcloud::Thpc.v20230321.models.Placement`
        # @param InstanceChargeType: 节点[计费类型](https://cloud.tencent.com/document/product/213/2180)。<br><li>PREPAID：预付费，即包年包月</li><br><li>POSTPAID_BY_HOUR：按小时后付费</li><br><li>SPOTPAID：竞价付费<br>默认值：POSTPAID_BY_HOUR。</li>
        # @type InstanceChargeType: String
        # @param InstanceChargePrepaid: 预付费模式，即包年包月相关参数设置。通过该参数可以指定包年包月节点的购买时长、是否设置自动续费等属性。若指定节点的付费模式为预付费则该参数必传。
        # @type InstanceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.InstanceChargePrepaid`
        # @param InstanceType: 节点机型。不同实例机型指定了不同的资源规格。
        # <br><li>具体取值可通过调用接口[DescribeInstanceTypeConfigs](https://cloud.tencent.com/document/api/213/15749)来获得最新的规格表或参见[实例规格](https://cloud.tencent.com/document/product/213/11518)描述。</li>
        # @type InstanceType: String
        # @param VirtualPrivateCloud: 私有网络相关信息配置。
        # @type VirtualPrivateCloud: :class:`Tencentcloud::Thpc.v20230321.models.VirtualPrivateCloud`
        # @param ProjectId: 实例所属项目ID。该参数可以通过调用 [DescribeProject](https://cloud.tencent.com/document/api/651/78725) 的返回值中的 projectId 字段来获取。不填为默认项目。
        # @type ProjectId: Integer

        attr_accessor :Placement, :InstanceChargeType, :InstanceChargePrepaid, :InstanceType, :VirtualPrivateCloud, :ProjectId

        def initialize(placement=nil, instancechargetype=nil, instancechargeprepaid=nil, instancetype=nil, virtualprivatecloud=nil, projectid=nil)
          @Placement = placement
          @InstanceChargeType = instancechargetype
          @InstanceChargePrepaid = instancechargeprepaid
          @InstanceType = instancetype
          @VirtualPrivateCloud = virtualprivatecloud
          @ProjectId = projectid
        end

        def deserialize(params)
          unless params['Placement'].nil?
            @Placement = Placement.new
            @Placement.deserialize(params['Placement'])
          end
          @InstanceChargeType = params['InstanceChargeType']
          unless params['InstanceChargePrepaid'].nil?
            @InstanceChargePrepaid = InstanceChargePrepaid.new
            @InstanceChargePrepaid.deserialize(params['InstanceChargePrepaid'])
          end
          @InstanceType = params['InstanceType']
          unless params['VirtualPrivateCloud'].nil?
            @VirtualPrivateCloud = VirtualPrivateCloud.new
            @VirtualPrivateCloud.deserialize(params['VirtualPrivateCloud'])
          end
          @ProjectId = params['ProjectId']
        end
      end

      # 扩容节点配置信息概览。
      class ExpansionNodeConfigOverview < TencentCloud::Common::AbstractModel
        # @param InstanceType: 节点机型。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceType: String
        # @param Placement: 扩容实例所在的位置。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Placement: :class:`Tencentcloud::Thpc.v20230321.models.Placement`
        # @param InstanceChargeType: 节点[计费类型](https://cloud.tencent.com/document/product/213/2180)。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceChargeType: String
        # @param InstanceChargePrepaid: 预付费模式，即包年包月相关参数设置。通过该参数可以指定包年包月节点的购买时长、是否设置自动续费等属性。若指定节点的付费模式为预付费则该参数必传。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.InstanceChargePrepaid`
        # @param VirtualPrivateCloud: 私有网络相关信息配置。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VirtualPrivateCloud: :class:`Tencentcloud::Thpc.v20230321.models.VirtualPrivateCloud`
        # @param ImageId: 指定有效的[镜像](https://cloud.tencent.com/document/product/213/4940)ID，格式形如`img-xxx`。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageId: String
        # @param InternetAccessible: 公网带宽相关信息设置。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InternetAccessible: :class:`Tencentcloud::Thpc.v20230321.models.InternetAccessible`
        # @param SystemDisk: 节点系统盘配置信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SystemDisk: :class:`Tencentcloud::Thpc.v20230321.models.SystemDisk`
        # @param DataDisks: 节点数据盘配置信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataDisks: Array

        attr_accessor :InstanceType, :Placement, :InstanceChargeType, :InstanceChargePrepaid, :VirtualPrivateCloud, :ImageId, :InternetAccessible, :SystemDisk, :DataDisks

        def initialize(instancetype=nil, placement=nil, instancechargetype=nil, instancechargeprepaid=nil, virtualprivatecloud=nil, imageid=nil, internetaccessible=nil, systemdisk=nil, datadisks=nil)
          @InstanceType = instancetype
          @Placement = placement
          @InstanceChargeType = instancechargetype
          @InstanceChargePrepaid = instancechargeprepaid
          @VirtualPrivateCloud = virtualprivatecloud
          @ImageId = imageid
          @InternetAccessible = internetaccessible
          @SystemDisk = systemdisk
          @DataDisks = datadisks
        end

        def deserialize(params)
          @InstanceType = params['InstanceType']
          unless params['Placement'].nil?
            @Placement = Placement.new
            @Placement.deserialize(params['Placement'])
          end
          @InstanceChargeType = params['InstanceChargeType']
          unless params['InstanceChargePrepaid'].nil?
            @InstanceChargePrepaid = InstanceChargePrepaid.new
            @InstanceChargePrepaid.deserialize(params['InstanceChargePrepaid'])
          end
          unless params['VirtualPrivateCloud'].nil?
            @VirtualPrivateCloud = VirtualPrivateCloud.new
            @VirtualPrivateCloud.deserialize(params['VirtualPrivateCloud'])
          end
          @ImageId = params['ImageId']
          unless params['InternetAccessible'].nil?
            @InternetAccessible = InternetAccessible.new
            @InternetAccessible.deserialize(params['InternetAccessible'])
          end
          unless params['SystemDisk'].nil?
            @SystemDisk = SystemDisk.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['DataDisks'].nil?
            @DataDisks = []
            params['DataDisks'].each do |i|
              datadisk_tmp = DataDisk.new
              datadisk_tmp.deserialize(i)
              @DataDisks << datadisk_tmp
            end
          end
        end
      end

      # 扩容方式配置，定义用什么创建节点。
      class ExpansionPolicy < TencentCloud::Common::AbstractModel
        # @param ExpansionMode: <p>扩容方式。可选值：LAUNCH_TEMPLATE（启动模板）、MULTI_CARD（多卡型混扩）。</p>
        # @type ExpansionMode: String
        # @param LaunchTemplateIds: <p>启动模板 ID 列表，最多 10 个。ExpansionMode=LAUNCH_TEMPLATE 时使用。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LaunchTemplateIds: Array
        # @param ReferenceInstanceId: <p>参考实例 ID，根据已有实例配置生成启动模板。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReferenceInstanceId: String
        # @param TemplateOverrides: <p>启动模板扩容覆盖配置。ExpansionMode=MULTI_CARD 时使用。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TemplateOverrides: :class:`Tencentcloud::Thpc.v20230321.models.TemplateOverrides`
        # @param ExpansionPriority: <p>候选规格排序策略。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpansionPriority: :class:`Tencentcloud::Thpc.v20230321.models.ExpansionPriority`

        attr_accessor :ExpansionMode, :LaunchTemplateIds, :ReferenceInstanceId, :TemplateOverrides, :ExpansionPriority

        def initialize(expansionmode=nil, launchtemplateids=nil, referenceinstanceid=nil, templateoverrides=nil, expansionpriority=nil)
          @ExpansionMode = expansionmode
          @LaunchTemplateIds = launchtemplateids
          @ReferenceInstanceId = referenceinstanceid
          @TemplateOverrides = templateoverrides
          @ExpansionPriority = expansionpriority
        end

        def deserialize(params)
          @ExpansionMode = params['ExpansionMode']
          @LaunchTemplateIds = params['LaunchTemplateIds']
          @ReferenceInstanceId = params['ReferenceInstanceId']
          unless params['TemplateOverrides'].nil?
            @TemplateOverrides = TemplateOverrides.new
            @TemplateOverrides.deserialize(params['TemplateOverrides'])
          end
          unless params['ExpansionPriority'].nil?
            @ExpansionPriority = ExpansionPriority.new
            @ExpansionPriority.deserialize(params['ExpansionPriority'])
          end
        end
      end

      # 候选计算资源规格排序策略。LARGE_FIRST/SMALL_FIRST 表示按规格大小选择候选资源，GPU 场景按卡数判断大小。
      class ExpansionPriority < TencentCloud::Common::AbstractModel
        # @param InstanceSpecPriority: <p>候选规格排序方式。可选值：LARGE_FIRST（大规格优先）、SMALL_FIRST（小规格优先）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceSpecPriority: String

        attr_accessor :InstanceSpecPriority

        def initialize(instancespecpriority=nil)
          @InstanceSpecPriority = instancespecpriority
        end

        def deserialize(params)
          @InstanceSpecPriority = params['InstanceSpecPriority']
        end
      end

      # >描述键值对过滤器，用于条件过滤查询。例如过滤ID、名称、状态等
      # > * 若存在多个`Filter`时，`Filter`间的关系为逻辑与（`AND`）关系。
      # > * 若同一个`Filter`存在多个`Values`，同一`Filter`下`Values`间的关系为逻辑或（`OR`）关系。
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 需要过滤的字段。
        # @type Name: String
        # @param Values: 字段的过滤值。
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

      # GenerateRegisterCode请求参数结构体
      class GenerateRegisterCodeRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String
        # @param QueueName: <p>队列名称。</p>
        # @type QueueName: String
        # @param ExpireSeconds: <p>指定生成的注册码的过期时间, 单位为秒</p><p>取值范围：[1, 604800]</p><p>默认值：604800</p>
        # @type ExpireSeconds: Integer

        attr_accessor :ClusterId, :QueueName, :ExpireSeconds

        def initialize(clusterid=nil, queuename=nil, expireseconds=nil)
          @ClusterId = clusterid
          @QueueName = queuename
          @ExpireSeconds = expireseconds
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
          @ExpireSeconds = params['ExpireSeconds']
        end
      end

      # GenerateRegisterCode返回参数结构体
      class GenerateRegisterCodeResponse < TencentCloud::Common::AbstractModel
        # @param RegisterCode: <p>集群队列的注册码,用于机器注册进入队列时使用</p><p>默认值：无</p>
        # @type RegisterCode: String
        # @param ExpireAt: <p>注册码的过期时间, unix时间戳格式</p>
        # @type ExpireAt: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RegisterCode, :ExpireAt, :RequestId

        def initialize(registercode=nil, expireat=nil, requestid=nil)
          @RegisterCode = registercode
          @ExpireAt = expireat
          @RequestId = requestid
        end

        def deserialize(params)
          @RegisterCode = params['RegisterCode']
          @ExpireAt = params['ExpireAt']
          @RequestId = params['RequestId']
        end
      end

      # GenerateRegisterCommand请求参数结构体
      class GenerateRegisterCommandRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>IDC集群ID，形如<code>hpc-xxxxxxxx</code>。</p>
        # @type ClusterId: String
        # @param Proxy: <p>是否通过内网专线代理连接。</p><li>true：IDC机器需经PrivateLink代理接入</li><li>false：IDC机器可直连（默认值）</li><p></p>
        # @type Proxy: Boolean
        # @param VpcId: <p>私有网络ID，形如<code>vpc-xxx</code>。仅当<code>Proxy=true</code>且集群未绑定VPC时必填。与SubnetId需同时指定或同时不指定。</p>
        # @type VpcId: String
        # @param SubnetId: <p>私有网络子网ID，形如<code>subnet-xxx</code>。仅当<code>Proxy=true</code>且集群未绑定VPC时必填。与VpcId需同时指定或同时不指定。</p>
        # @type SubnetId: String
        # @param QueueName: <p>注册码绑定的队列名称。不指定时由系统取集群默认队列。</p>
        # @type QueueName: String
        # @param ExpireSeconds: <p>注册码有效期，单位：秒。默认值为604800（7天）。</p>
        # @type ExpireSeconds: Integer

        attr_accessor :ClusterId, :Proxy, :VpcId, :SubnetId, :QueueName, :ExpireSeconds

        def initialize(clusterid=nil, proxy=nil, vpcid=nil, subnetid=nil, queuename=nil, expireseconds=nil)
          @ClusterId = clusterid
          @Proxy = proxy
          @VpcId = vpcid
          @SubnetId = subnetid
          @QueueName = queuename
          @ExpireSeconds = expireseconds
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Proxy = params['Proxy']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @QueueName = params['QueueName']
          @ExpireSeconds = params['ExpireSeconds']
        end
      end

      # GenerateRegisterCommand返回参数结构体
      class GenerateRegisterCommandResponse < TencentCloud::Common::AbstractModel
        # @param RegisterCommand: <p>渲染好的节点注册命令，可直接在IDC机器上以root身份执行。</p>
        # @type RegisterCommand: String
        # @param RegisterCode: <p>节点注册码。作为不透明凭证使用，请妥善保管，仅在节点注册纳管时传入。</p>
        # @type RegisterCode: String
        # @param ExpireAt: <p>注册码到期的Unix时间戳，单位：秒。</p>
        # @type ExpireAt: Integer
        # @param Proxy: <p>回显本次是否走内网专线代理。</p>
        # @type Proxy: Boolean
        # @param EndPointVip: <p>代理终端节点VIP地址。当<code>Proxy=true</code>且终端节点就绪时非空。</p>
        # @type EndPointVip: String
        # @param EndPointStatus: <p>终端节点状态。取值范围：</p><li>ACTIVE：已激活</li><li>BINDCHANGE：变更中</li><li>BINDINGCREATE：创建中</li><li>BINDINGDELETE：删除中</li><p></p>
        # @type EndPointStatus: String
        # @param ClusterId: <p>回显集群ID。</p>
        # @type ClusterId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RegisterCommand, :RegisterCode, :ExpireAt, :Proxy, :EndPointVip, :EndPointStatus, :ClusterId, :RequestId

        def initialize(registercommand=nil, registercode=nil, expireat=nil, proxy=nil, endpointvip=nil, endpointstatus=nil, clusterid=nil, requestid=nil)
          @RegisterCommand = registercommand
          @RegisterCode = registercode
          @ExpireAt = expireat
          @Proxy = proxy
          @EndPointVip = endpointvip
          @EndPointStatus = endpointstatus
          @ClusterId = clusterid
          @RequestId = requestid
        end

        def deserialize(params)
          @RegisterCommand = params['RegisterCommand']
          @RegisterCode = params['RegisterCode']
          @ExpireAt = params['ExpireAt']
          @Proxy = params['Proxy']
          @EndPointVip = params['EndPointVip']
          @EndPointStatus = params['EndPointStatus']
          @ClusterId = params['ClusterId']
          @RequestId = params['RequestId']
        end
      end

      # 描述GooseFS挂载信息
      class GooseFSOption < TencentCloud::Common::AbstractModel
        # @param LocalPath: <p>文件系统本地挂载路径。</p>
        # @type LocalPath: String
        # @param RemotePath: <p>文件系统远程挂载路径; 远端路径为GooseFS控制台看到的命名空间的url;命名空间文档参考https://cloud.tencent.com/document/product/1424/117877</p>
        # @type RemotePath: String
        # @param Masters: <p>文件系统master的ip和端口，此参数和FileSystemId互斥。</p>
        # @type Masters: Array
        # @param FileSystemId: <p>GooseFS的文件ID；此参数和Masters 互斥。</p>
        # @type FileSystemId: String

        attr_accessor :LocalPath, :RemotePath, :Masters, :FileSystemId

        def initialize(localpath=nil, remotepath=nil, masters=nil, filesystemid=nil)
          @LocalPath = localpath
          @RemotePath = remotepath
          @Masters = masters
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @LocalPath = params['LocalPath']
          @RemotePath = params['RemotePath']
          @Masters = params['Masters']
          @FileSystemId = params['FileSystemId']
        end
      end

      # GooseFS存储选项概览信息。
      class GooseFSOptionOverview < TencentCloud::Common::AbstractModel
        # @param LocalPath: 文件系统本地挂载路径。
        # @type LocalPath: String
        # @param RemotePath: 文件系统远程挂载路径。
        # @type RemotePath: String
        # @param Masters: 文件系统master的ip和端口。
        # @type Masters: Array

        attr_accessor :LocalPath, :RemotePath, :Masters

        def initialize(localpath=nil, remotepath=nil, masters=nil)
          @LocalPath = localpath
          @RemotePath = remotepath
          @Masters = masters
        end

        def deserialize(params)
          @LocalPath = params['LocalPath']
          @RemotePath = params['RemotePath']
          @Masters = params['Masters']
        end
      end

      # 描述GooseFSx挂载信息
      class GooseFSxOption < TencentCloud::Common::AbstractModel
        # @param Masters: 文件系统master的ip和端口列表。
        # @type Masters: Array
        # @param LocalPath: 文件系统的本地挂载路径。GooseFSx目前只支持挂载在/goosefsx/{文件系统ID}_proxy/目录下。
        # @type LocalPath: String
        # @param FileSystemId: GooseFSx文件系统ID 文件系统ID通过调用接口[DescribeFileSystems](https://cloud.tencent.com/document/api/1424/95789)获取。
        # @type FileSystemId: String

        attr_accessor :Masters, :LocalPath, :FileSystemId

        def initialize(masters=nil, localpath=nil, filesystemid=nil)
          @Masters = masters
          @LocalPath = localpath
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @Masters = params['Masters']
          @LocalPath = params['LocalPath']
          @FileSystemId = params['FileSystemId']
        end
      end

      # GooseFSx存储选项概览信息。
      class GooseFSxOptionOverview < TencentCloud::Common::AbstractModel
        # @param Masters: 文件系统master的ip和端口列表。
        # @type Masters: Array
        # @param LocalPath: 文件系统的本地挂载路径。GooseFSx目前只支持挂载在/goosefsx/{文件系统ID}_proxy/目录下。
        # @type LocalPath: String

        attr_accessor :Masters, :LocalPath

        def initialize(masters=nil, localpath=nil)
          @Masters = masters
          @LocalPath = localpath
        end

        def deserialize(params)
          @Masters = params['Masters']
          @LocalPath = params['LocalPath']
        end
      end

      # InquirePriceCreateWorkspaces请求参数结构体
      class InquirePriceCreateWorkspacesRequest < TencentCloud::Common::AbstractModel
        # @param ClientToken: 用于保证请求幂等性的字符串。该字符串由客户生成，需保证不同请求之间唯一，最大值不超过64个ASCII字符。若不指定该参数，则无法保证请求的幂等性。
        # @type ClientToken: String
        # @param Placement: 实例所在的位置。通过该参数可以指定实例所属可用区，所属项目，所属宿主机（在专用宿主机上创建子机时指定）等属性。 <b>注：如果您不指定LaunchTemplate参数，则Placement为必选参数。若同时传递Placement和LaunchTemplate，则默认覆盖LaunchTemplate中对应的Placement的值。</b>
        # @type Placement: :class:`Tencentcloud::Thpc.v20230321.models.SpacePlacement`
        # @param SpaceChargePrepaid: 预付费模式，即包年包月相关参数设置。通过该参数可以指定包年包月实例的购买时长、是否设置自动续费等属性。若指定实例的付费模式为预付费则该参数必传。
        # @type SpaceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.SpaceChargePrepaid`
        # @param SpaceChargeType: 工作空间计费类型
        # @type SpaceChargeType: String
        # @param SpaceType: 工作空间规格
        # @type SpaceType: String
        # @param ImageId: 镜像ID
        # @type ImageId: String
        # @param SystemDisk: 工作空间系统盘信息
        # @type SystemDisk: :class:`Tencentcloud::Thpc.v20230321.models.SpaceSystemDisk`
        # @param DataDisks: 工作空间数据盘信息
        # @type DataDisks: Array
        # @param VirtualPrivateCloud: 私有网络相关信息
        # @type VirtualPrivateCloud: :class:`Tencentcloud::Thpc.v20230321.models.SpaceVirtualPrivateCloud`
        # @param InternetAccessible: 公网带宽相关信息设置
        # @type InternetAccessible: :class:`Tencentcloud::Thpc.v20230321.models.SpaceInternetAccessible`
        # @param SpaceCount: 购买工作空间数量
        # @type SpaceCount: Integer
        # @param SpaceName: 工作空间显示名称
        # @type SpaceName: String
        # @param LoginSettings: 工作空间登陆设置
        # @type LoginSettings: :class:`Tencentcloud::Thpc.v20230321.models.LoginSettings`
        # @param SecurityGroupIds: 工作空间所属安全组
        # @type SecurityGroupIds: Array
        # @param EnhancedService: 增强服务
        # @type EnhancedService: :class:`Tencentcloud::Thpc.v20230321.models.EnhancedService`
        # @param DryRun: 是否只预检此次请求
        # @type DryRun: Boolean
        # @param UserData: 提供给工作空间使用的用户数据
        # @type UserData: String
        # @param DisasterRecoverGroupIds: 置放群组id
        # @type DisasterRecoverGroupIds: Array
        # @param TagSpecification: 标签描述列表
        # @type TagSpecification: Array
        # @param HpcClusterId: 高性能计算集群ID
        # @type HpcClusterId: String
        # @param CamRoleName: CAM角色名称
        # @type CamRoleName: String
        # @param HostName: 实例主机名。<br><li>点号（.）和短横线（-）不能作为 HostName 的首尾字符，不能连续使用。</li><br><li>Windows 实例：主机名名字符长度为[2, 15]，允许字母（不限制大小写）、数字和短横线（-）组成，不支持点号（.），不能全是数字。</li><br><li>其他类型（Linux 等）实例：主机名字符长度为[2, 60]，允许支持多个点号，点之间为一段，每段允许字母（不限制大小写）、数字和短横线（-）组成。</li><br><li>购买多台实例，如果指定模式串`{R:x}`，表示生成数字`[x, x+n-1]`，其中`n`表示购买实例的数量，例如`server{R:3}`，购买1台时，实例主机名为`server3`；购买2台时，实例主机名分别为`server3`，`server4`。支持指定多个模式串`{R:x}`。</li><br><li>购买多台实例，如果不指定模式串，则在实例主机名添加后缀`1、2...n`，其中`n`表示购买实例的数量，例如`server`，购买2台时，实例主机名分别为`server1`，`server2`。</li>
        # @type HostName: String

        attr_accessor :ClientToken, :Placement, :SpaceChargePrepaid, :SpaceChargeType, :SpaceType, :ImageId, :SystemDisk, :DataDisks, :VirtualPrivateCloud, :InternetAccessible, :SpaceCount, :SpaceName, :LoginSettings, :SecurityGroupIds, :EnhancedService, :DryRun, :UserData, :DisasterRecoverGroupIds, :TagSpecification, :HpcClusterId, :CamRoleName, :HostName

        def initialize(clienttoken=nil, placement=nil, spacechargeprepaid=nil, spacechargetype=nil, spacetype=nil, imageid=nil, systemdisk=nil, datadisks=nil, virtualprivatecloud=nil, internetaccessible=nil, spacecount=nil, spacename=nil, loginsettings=nil, securitygroupids=nil, enhancedservice=nil, dryrun=nil, userdata=nil, disasterrecovergroupids=nil, tagspecification=nil, hpcclusterid=nil, camrolename=nil, hostname=nil)
          @ClientToken = clienttoken
          @Placement = placement
          @SpaceChargePrepaid = spacechargeprepaid
          @SpaceChargeType = spacechargetype
          @SpaceType = spacetype
          @ImageId = imageid
          @SystemDisk = systemdisk
          @DataDisks = datadisks
          @VirtualPrivateCloud = virtualprivatecloud
          @InternetAccessible = internetaccessible
          @SpaceCount = spacecount
          @SpaceName = spacename
          @LoginSettings = loginsettings
          @SecurityGroupIds = securitygroupids
          @EnhancedService = enhancedservice
          @DryRun = dryrun
          @UserData = userdata
          @DisasterRecoverGroupIds = disasterrecovergroupids
          @TagSpecification = tagspecification
          @HpcClusterId = hpcclusterid
          @CamRoleName = camrolename
          @HostName = hostname
        end

        def deserialize(params)
          @ClientToken = params['ClientToken']
          unless params['Placement'].nil?
            @Placement = SpacePlacement.new
            @Placement.deserialize(params['Placement'])
          end
          unless params['SpaceChargePrepaid'].nil?
            @SpaceChargePrepaid = SpaceChargePrepaid.new
            @SpaceChargePrepaid.deserialize(params['SpaceChargePrepaid'])
          end
          @SpaceChargeType = params['SpaceChargeType']
          @SpaceType = params['SpaceType']
          @ImageId = params['ImageId']
          unless params['SystemDisk'].nil?
            @SystemDisk = SpaceSystemDisk.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['DataDisks'].nil?
            @DataDisks = []
            params['DataDisks'].each do |i|
              spacedatadisk_tmp = SpaceDataDisk.new
              spacedatadisk_tmp.deserialize(i)
              @DataDisks << spacedatadisk_tmp
            end
          end
          unless params['VirtualPrivateCloud'].nil?
            @VirtualPrivateCloud = SpaceVirtualPrivateCloud.new
            @VirtualPrivateCloud.deserialize(params['VirtualPrivateCloud'])
          end
          unless params['InternetAccessible'].nil?
            @InternetAccessible = SpaceInternetAccessible.new
            @InternetAccessible.deserialize(params['InternetAccessible'])
          end
          @SpaceCount = params['SpaceCount']
          @SpaceName = params['SpaceName']
          unless params['LoginSettings'].nil?
            @LoginSettings = LoginSettings.new
            @LoginSettings.deserialize(params['LoginSettings'])
          end
          @SecurityGroupIds = params['SecurityGroupIds']
          unless params['EnhancedService'].nil?
            @EnhancedService = EnhancedService.new
            @EnhancedService.deserialize(params['EnhancedService'])
          end
          @DryRun = params['DryRun']
          @UserData = params['UserData']
          @DisasterRecoverGroupIds = params['DisasterRecoverGroupIds']
          unless params['TagSpecification'].nil?
            @TagSpecification = []
            params['TagSpecification'].each do |i|
              tagspecification_tmp = TagSpecification.new
              tagspecification_tmp.deserialize(i)
              @TagSpecification << tagspecification_tmp
            end
          end
          @HpcClusterId = params['HpcClusterId']
          @CamRoleName = params['CamRoleName']
          @HostName = params['HostName']
        end
      end

      # InquirePriceCreateWorkspaces返回参数结构体
      class InquirePriceCreateWorkspacesResponse < TencentCloud::Common::AbstractModel
        # @param Price: 该参数表示对应配置实例的价格
        # @type Price: :class:`Tencentcloud::Thpc.v20230321.models.Price`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Price, :RequestId

        def initialize(price=nil, requestid=nil)
          @Price = price
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Price'].nil?
            @Price = Price.new
            @Price.deserialize(params['Price'])
          end
          @RequestId = params['RequestId']
        end
      end

      # InquirePriceModifyWorkspacesChargeType请求参数结构体
      class InquirePriceModifyWorkspacesChargeTypeRequest < TencentCloud::Common::AbstractModel
        # @param SpaceIds: <p>工作空间 ID 列表。每次请求的工作空间计费模式必须一致。</p>
        # @type SpaceIds: Array
        # @param SpaceChargeType: <p>转换的目标计费模式。当前仅支持 PREPAID（按量计费转包年包月）。</p>
        # @type SpaceChargeType: String
        # @param DryRun: <p>是否只进行参数和资源预检。true：不发起询价、组单或正式下单；false：执行对应操作。默认为 false。</p>
        # @type DryRun: Boolean
        # @param SpaceChargePrepaid: <p>预付费参数。Period 和 RenewFlag 均为可选字段；未传入时后端使用默认值 Period=1、RenewFlag=NOTIFY_AND_MANUAL_RENEW。</p>
        # @type SpaceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.SpaceChargePrepaid`

        attr_accessor :SpaceIds, :SpaceChargeType, :DryRun, :SpaceChargePrepaid

        def initialize(spaceids=nil, spacechargetype=nil, dryrun=nil, spacechargeprepaid=nil)
          @SpaceIds = spaceids
          @SpaceChargeType = spacechargetype
          @DryRun = dryrun
          @SpaceChargePrepaid = spacechargeprepaid
        end

        def deserialize(params)
          @SpaceIds = params['SpaceIds']
          @SpaceChargeType = params['SpaceChargeType']
          @DryRun = params['DryRun']
          unless params['SpaceChargePrepaid'].nil?
            @SpaceChargePrepaid = SpaceChargePrepaid.new
            @SpaceChargePrepaid.deserialize(params['SpaceChargePrepaid'])
          end
        end
      end

      # InquirePriceModifyWorkspacesChargeType返回参数结构体
      class InquirePriceModifyWorkspacesChargeTypeResponse < TencentCloud::Common::AbstractModel
        # @param Price: <p>该参数表示对应规格工作空间的价格</p>
        # @type Price: :class:`Tencentcloud::Thpc.v20230321.models.Price`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Price, :RequestId

        def initialize(price=nil, requestid=nil)
          @Price = price
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Price'].nil?
            @Price = Price.new
            @Price.deserialize(params['Price'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 描述了实例的计费模式
      class InstanceChargePrepaid < TencentCloud::Common::AbstractModel
        # @param Period: 购买实例的时长，单位：月。取值范围：1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 24, 36, 48, 60。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Period: Integer
        # @param RenewFlag: 自动续费标识。取值范围：
        # NOTIFY_AND_AUTO_RENEW：通知过期且自动续费
        # NOTIFY_AND_MANUAL_RENEW：通知过期不自动续费
        # DISABLE_NOTIFY_AND_MANUAL_RENEW：不通知过期不自动续费

        # 默认取值：NOTIFY_AND_MANUAL_RENEW。若该参数指定为NOTIFY_AND_AUTO_RENEW，在账户余额充足的情况下，实例到期后将按月自动续费。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RenewFlag: String

        attr_accessor :Period, :RenewFlag

        def initialize(period=nil, renewflag=nil)
          @Period = period
          @RenewFlag = renewflag
        end

        def deserialize(params)
          @Period = params['Period']
          @RenewFlag = params['RenewFlag']
        end
      end

      # 描述了实例的公网可访问性，声明了实例的公网使用计费模式，最大带宽等
      class InternetAccessible < TencentCloud::Common::AbstractModel
        # @param InternetChargeType: 网络计费类型。取值范围：
        # BANDWIDTH_PREPAID：预付费按带宽结算
        # TRAFFIC_POSTPAID_BY_HOUR：流量按小时后付费
        # BANDWIDTH_POSTPAID_BY_HOUR：带宽按小时后付费
        # BANDWIDTH_PACKAGE：带宽包用户
        # 默认取值：非带宽包用户默认与子机付费类型保持一致。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InternetChargeType: String
        # @param InternetMaxBandwidthOut: 公网出带宽上限，单位：Mbps。默认值：0Mbps。不同机型带宽上限范围不一致，具体限制详见购买网络带宽。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InternetMaxBandwidthOut: Integer

        attr_accessor :InternetChargeType, :InternetMaxBandwidthOut

        def initialize(internetchargetype=nil, internetmaxbandwidthout=nil)
          @InternetChargeType = internetchargetype
          @InternetMaxBandwidthOut = internetmaxbandwidthout
        end

        def deserialize(params)
          @InternetChargeType = params['InternetChargeType']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
        end
      end

      # 描述了单项的价格信息。
      class ItemPrice < TencentCloud::Common::AbstractModel
        # @param OriginalPrice: 预支合计费用的原价，预付费模式使用，单位：元。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OriginalPrice: Float
        # @param DiscountPrice: 预支合计费用的折扣价，预付费模式使用，单位：元。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiscountPrice: Float
        # @param Discount: 折扣，如20.0代表2折。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Discount: Float
        # @param UnitPrice: 后续合计费用的原价，后付费模式使用，单位：元。

        # 如返回了其他时间区间项，如UnitPriceSecondStep，则本项代表时间区间在(0, 96)小时；若未返回其他时间区间项，则本项代表全时段，即(0, ∞)小时
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UnitPrice: Float
        # @param DiscountUnitPrice: 后续合计费用的折扣价，后付费模式使用，单位：元

        # 如返回了其他时间区间项，如DiscountUnitPriceSecondStep，则本项代表时间区间在(0, 96)小时；若未返回其他时间区间项，则本项代表全时段，即(0, ∞)小时
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiscountUnitPrice: Float
        # @param ChargeUnit: 后续计价单元，后付费模式使用，可取值范围：

        # HOUR：表示计价单元是按每小时来计算。当前涉及该计价单元的场景有：实例按小时后付费（POSTPAID_BY_HOUR）、带宽按小时后付费（BANDWIDTH_POSTPAID_BY_HOUR）：
        # GB：表示计价单元是按每GB来计算。当前涉及该计价单元的场景有：流量按小时后付费（TRAFFIC_POSTPAID_BY_HOUR）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChargeUnit: String
        # @param UnitPriceDiscount: 后续合计费用的折扣价，后付费模式使用，单位：元

        # 如返回了其他时间区间项，如UnitPriceDiscount
        # float，则本项代表时间区间在(0, 96)小时；若未返回其他时间区间项，则本项代表全时段，即(0, ∞)小时
        # @type UnitPriceDiscount: Float

        attr_accessor :OriginalPrice, :DiscountPrice, :Discount, :UnitPrice, :DiscountUnitPrice, :ChargeUnit, :UnitPriceDiscount

        def initialize(originalprice=nil, discountprice=nil, discount=nil, unitprice=nil, discountunitprice=nil, chargeunit=nil, unitpricediscount=nil)
          @OriginalPrice = originalprice
          @DiscountPrice = discountprice
          @Discount = discount
          @UnitPrice = unitprice
          @DiscountUnitPrice = discountunitprice
          @ChargeUnit = chargeunit
          @UnitPriceDiscount = unitpricediscount
        end

        def deserialize(params)
          @OriginalPrice = params['OriginalPrice']
          @DiscountPrice = params['DiscountPrice']
          @Discount = params['Discount']
          @UnitPrice = params['UnitPrice']
          @DiscountUnitPrice = params['DiscountUnitPrice']
          @ChargeUnit = params['ChargeUnit']
          @UnitPriceDiscount = params['UnitPriceDiscount']
        end
      end

      # 提交Job作业信息
      class Job < TencentCloud::Common::AbstractModel
        # @param Tasks: 任务配置信息。
        # @type Tasks: Array
        # @param JobName: 作业名称。
        # @type JobName: String
        # @param JobDescription: 作业描述。
        # @type JobDescription: String
        # @param Priority: 作业优先级，数值越大，优先级越高，数值范围1～100。
        # @type Priority: Integer
        # @param TaskDependencies: 描述任务的依赖关系，DAG有向无环图。
        # @type TaskDependencies: Array

        attr_accessor :Tasks, :JobName, :JobDescription, :Priority, :TaskDependencies

        def initialize(tasks=nil, jobname=nil, jobdescription=nil, priority=nil, taskdependencies=nil)
          @Tasks = tasks
          @JobName = jobname
          @JobDescription = jobdescription
          @Priority = priority
          @TaskDependencies = taskdependencies
        end

        def deserialize(params)
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              task_tmp = Task.new
              task_tmp.deserialize(i)
              @Tasks << task_tmp
            end
          end
          @JobName = params['JobName']
          @JobDescription = params['JobDescription']
          @Priority = params['Priority']
          unless params['TaskDependencies'].nil?
            @TaskDependencies = []
            params['TaskDependencies'].each do |i|
              taskdependence_tmp = TaskDependence.new
              taskdependence_tmp.deserialize(i)
              @TaskDependencies << taskdependence_tmp
            end
          end
        end
      end

      # 作业概览信息
      class JobView < TencentCloud::Common::AbstractModel
        # @param JobId: <p>作业ID</p>
        # @type JobId: String
        # @param JobName: <p>作业名称</p>
        # @type JobName: String
        # @param JobDescription: <p>作业描述</p>
        # @type JobDescription: String
        # @param Creator: <p>作业创建者</p>
        # @type Creator: String
        # @param Priority: <p>作业优先级</p>
        # @type Priority: Integer
        # @param JobState: <p>作业状态，包括CREATED, QUEING, STARTNG, RUNING, TERMINATING, TERMINATED, SUCCESS,<br>FAILED</p>
        # @type JobState: String
        # @param ClusterId: <p>作业所属集群ID</p>
        # @type ClusterId: String
        # @param QueueName: <p>作业所属队列名称</p>
        # @type QueueName: String
        # @param OccupyResources: <p>完成作业任务所需资源</p>
        # @type OccupyResources: String
        # @param CreateTime: <p>作业任务创建时间</p>
        # @type CreateTime: String
        # @param EndTime: <p>作业任务结束时间</p>
        # @type EndTime: String

        attr_accessor :JobId, :JobName, :JobDescription, :Creator, :Priority, :JobState, :ClusterId, :QueueName, :OccupyResources, :CreateTime, :EndTime

        def initialize(jobid=nil, jobname=nil, jobdescription=nil, creator=nil, priority=nil, jobstate=nil, clusterid=nil, queuename=nil, occupyresources=nil, createtime=nil, endtime=nil)
          @JobId = jobid
          @JobName = jobname
          @JobDescription = jobdescription
          @Creator = creator
          @Priority = priority
          @JobState = jobstate
          @ClusterId = clusterid
          @QueueName = queuename
          @OccupyResources = occupyresources
          @CreateTime = createtime
          @EndTime = endtime
        end

        def deserialize(params)
          @JobId = params['JobId']
          @JobName = params['JobName']
          @JobDescription = params['JobDescription']
          @Creator = params['Creator']
          @Priority = params['Priority']
          @JobState = params['JobState']
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
          @OccupyResources = params['OccupyResources']
          @CreateTime = params['CreateTime']
          @EndTime = params['EndTime']
        end
      end

      # 登录节点信息。
      class LoginNode < TencentCloud::Common::AbstractModel
        # @param InstanceChargeType: 节点[计费类型](https://cloud.tencent.com/document/product/213/2180)。<br><li>PREPAID：预付费，即包年包月</li><br><li>POSTPAID_BY_HOUR：按小时后付费</li><br><li>SPOTPAID：竞价付费<br>默认值：POSTPAID_BY_HOUR。</li>
        # @type InstanceChargeType: String
        # @param InstanceChargePrepaid: 预付费模式，即包年包月相关参数设置。通过该参数可以指定包年包月节点的购买时长、是否设置自动续费等属性。若指定节点的付费模式为预付费则该参数必传。
        # @type InstanceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.InstanceChargePrepaid`
        # @param InstanceType: 节点机型。不同实例机型指定了不同的资源规格。
        # <br><li>具体取值可通过调用接口[DescribeInstanceTypeConfigs](https://cloud.tencent.com/document/api/213/15749)来获得最新的规格表或参见[实例规格](https://cloud.tencent.com/document/product/213/11518)描述。</li>
        # @type InstanceType: String
        # @param SystemDisk: 节点系统盘配置信息。若不指定该参数，则按照系统默认值进行分配。
        # @type SystemDisk: :class:`Tencentcloud::Thpc.v20230321.models.SystemDisk`
        # @param DataDisks: 节点数据盘配置信息。若不指定该参数，则默认不购买数据盘。支持购买的时候指定21块数据盘，其中最多包含1块LOCAL_BASIC数据盘或者LOCAL_SSD数据盘，最多包含20块CLOUD_BASIC数据盘、CLOUD_PREMIUM数据盘或者CLOUD_SSD数据盘。
        # @type DataDisks: Array
        # @param InternetAccessible: 公网带宽相关信息设置。若不指定该参数，则默认公网带宽为0Mbps。
        # @type InternetAccessible: :class:`Tencentcloud::Thpc.v20230321.models.InternetAccessible`
        # @param InstanceName: 节点显示名称。<br><li>
        # 不指定节点显示名称则默认显示‘未命名’。
        # 最多支持60个字符。</li>
        # @type InstanceName: String
        # @param ProjectId: 实例所属项目ID。该参数可以通过调用 [DescribeProject](https://cloud.tencent.com/document/api/651/78725) 的返回值中的 projectId 字段来获取。不填为默认项目。
        # @type ProjectId: Integer

        attr_accessor :InstanceChargeType, :InstanceChargePrepaid, :InstanceType, :SystemDisk, :DataDisks, :InternetAccessible, :InstanceName, :ProjectId

        def initialize(instancechargetype=nil, instancechargeprepaid=nil, instancetype=nil, systemdisk=nil, datadisks=nil, internetaccessible=nil, instancename=nil, projectid=nil)
          @InstanceChargeType = instancechargetype
          @InstanceChargePrepaid = instancechargeprepaid
          @InstanceType = instancetype
          @SystemDisk = systemdisk
          @DataDisks = datadisks
          @InternetAccessible = internetaccessible
          @InstanceName = instancename
          @ProjectId = projectid
        end

        def deserialize(params)
          @InstanceChargeType = params['InstanceChargeType']
          unless params['InstanceChargePrepaid'].nil?
            @InstanceChargePrepaid = InstanceChargePrepaid.new
            @InstanceChargePrepaid.deserialize(params['InstanceChargePrepaid'])
          end
          @InstanceType = params['InstanceType']
          unless params['SystemDisk'].nil?
            @SystemDisk = SystemDisk.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['DataDisks'].nil?
            @DataDisks = []
            params['DataDisks'].each do |i|
              datadisk_tmp = DataDisk.new
              datadisk_tmp.deserialize(i)
              @DataDisks << datadisk_tmp
            end
          end
          unless params['InternetAccessible'].nil?
            @InternetAccessible = InternetAccessible.new
            @InternetAccessible.deserialize(params['InternetAccessible'])
          end
          @InstanceName = params['InstanceName']
          @ProjectId = params['ProjectId']
        end
      end

      # 登录节点概览。
      class LoginNodeOverview < TencentCloud::Common::AbstractModel
        # @param NodeId: 登录节点ID。
        # @type NodeId: String

        attr_accessor :NodeId

        def initialize(nodeid=nil)
          @NodeId = nodeid
        end

        def deserialize(params)
          @NodeId = params['NodeId']
        end
      end

      # 描述了实例登录相关配置与信息。
      class LoginSettings < TencentCloud::Common::AbstractModel
        # @param Password: 实例登录密码。不同操作系统类型密码复杂度限制不一样，具体如下：<br><li>Linux实例密码必须8到30位，至少包括两项[a-z]，[A-Z]、[0-9] 和 [( ) \` ~ ! @ # $ % ^ & *  - + = | { } [ ] : ; ' , . ? / ]中的特殊符号。</li><br><li>Windows实例密码必须12到30位，至少包括三项[a-z]，[A-Z]，[0-9] 和 [( ) \` ~ ! @ # $ % ^ & * - + = | { } [ ] : ; ' , . ? /]中的特殊符号。</li><br><br>若不指定该参数，则由系统随机生成密码，并通过站内信方式通知到用户。
        # @type Password: String
        # @param KeyIds: 实例登录密钥
        # @type KeyIds: Array

        attr_accessor :Password, :KeyIds

        def initialize(password=nil, keyids=nil)
          @Password = password
          @KeyIds = keyids
        end

        def deserialize(params)
          @Password = params['Password']
          @KeyIds = params['KeyIds']
        end
      end

      # 管控节点信息
      class ManagerNode < TencentCloud::Common::AbstractModel
        # @param InstanceChargeType: <p>节点<a href="https://cloud.tencent.com/document/product/213/2180">计费类型</a>。</p>枚举值：<ul><li> PREPAID： 预付费，即包年包月</li><li> POSTPAID_BY_HOUR： 按小时后付费</li></ul>
        # @type InstanceChargeType: String
        # @param InstanceChargePrepaid: <p>预付费模式，即包年包月相关参数设置。通过该参数可以指定包年包月节点的购买时长、是否设置自动续费等属性。若指定节点的付费模式为预付费则该参数必传。</p>
        # @type InstanceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.InstanceChargePrepaid`
        # @param InstanceType: <p>节点机型。不同实例机型指定了不同的资源规格。 <br><li>具体取值可通过调用接口<a href="https://cloud.tencent.com/document/api/213/15749">DescribeInstanceTypeConfigs</a>来获得最新的规格表或参见<a href="https://cloud.tencent.com/document/product/213/11518">实例规格</a>描述。</li>   </p>
        # @type InstanceType: String
        # @param SystemDisk: <p>节点系统盘配置信息。若不指定该参数，则按照系统默认值进行分配。</p>
        # @type SystemDisk: :class:`Tencentcloud::Thpc.v20230321.models.SystemDisk`
        # @param DataDisks: <p>节点数据盘配置信息。若不指定该参数，则默认不购买数据盘。支持购买的时候指定21块数据盘，其中最多包含1块LOCAL_BASIC数据盘或者LOCAL_SSD数据盘，最多包含20块CLOUD_BASIC数据盘、CLOUD_PREMIUM数据盘或者CLOUD_SSD数据盘。</p>
        # @type DataDisks: Array
        # @param InternetAccessible: <p>公网带宽相关信息设置。若不指定该参数，则默认公网带宽为0Mbps。</p>
        # @type InternetAccessible: :class:`Tencentcloud::Thpc.v20230321.models.InternetAccessible`
        # @param InstanceName: <p>节点显示名称。<br><li> 不指定节点显示名称则默认显示‘未命名’。 </li><li>购买多个节点，如果指定模式串<code>{R:x}</code>，表示生成数字[<code>[x, x+n-1]</code>，其中<code>n</code>表示购买节点的数量，例如<code>server_{R:3}</code>，购买1个时，节点显示名称为<code>server_3</code>；购买2个时，节点显示名称分别为<code>server_3</code>，<code>server_4</code>。支持指定多个模式串<code>{R:x}</code>。 购买多个节点，如果不指定模式串，则在节点显示名称添加后缀<code>1、2...n</code>，其中<code>n</code>表示购买节点的数量，例如<code>server_</code>，购买2个时，节点显示名称分别为<code>server_1</code>，<code>server_2</code>。</li><li> 最多支持60个字符（包含模式串）。</li></p>
        # @type InstanceName: String
        # @param ProjectId: <p>实例所属项目ID。该参数可以通过调用 <a href="https://cloud.tencent.com/document/api/651/78725">DescribeProject</a> 的返回值中的 projectId 字段来获取。不填为默认项目。</p>
        # @type ProjectId: Integer
        # @param EnhancedService: <p>增强服务。通过该参数可以指定是否开启云安全、腾讯云可观测平台等服务。若不指定该参数，则默认开启腾讯云可观测平台、云安全服务、自动化助手服务。</p>
        # @type EnhancedService: :class:`Tencentcloud::Thpc.v20230321.models.EnhancedService`

        attr_accessor :InstanceChargeType, :InstanceChargePrepaid, :InstanceType, :SystemDisk, :DataDisks, :InternetAccessible, :InstanceName, :ProjectId, :EnhancedService

        def initialize(instancechargetype=nil, instancechargeprepaid=nil, instancetype=nil, systemdisk=nil, datadisks=nil, internetaccessible=nil, instancename=nil, projectid=nil, enhancedservice=nil)
          @InstanceChargeType = instancechargetype
          @InstanceChargePrepaid = instancechargeprepaid
          @InstanceType = instancetype
          @SystemDisk = systemdisk
          @DataDisks = datadisks
          @InternetAccessible = internetaccessible
          @InstanceName = instancename
          @ProjectId = projectid
          @EnhancedService = enhancedservice
        end

        def deserialize(params)
          @InstanceChargeType = params['InstanceChargeType']
          unless params['InstanceChargePrepaid'].nil?
            @InstanceChargePrepaid = InstanceChargePrepaid.new
            @InstanceChargePrepaid.deserialize(params['InstanceChargePrepaid'])
          end
          @InstanceType = params['InstanceType']
          unless params['SystemDisk'].nil?
            @SystemDisk = SystemDisk.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['DataDisks'].nil?
            @DataDisks = []
            params['DataDisks'].each do |i|
              datadisk_tmp = DataDisk.new
              datadisk_tmp.deserialize(i)
              @DataDisks << datadisk_tmp
            end
          end
          unless params['InternetAccessible'].nil?
            @InternetAccessible = InternetAccessible.new
            @InternetAccessible.deserialize(params['InternetAccessible'])
          end
          @InstanceName = params['InstanceName']
          @ProjectId = params['ProjectId']
          unless params['EnhancedService'].nil?
            @EnhancedService = EnhancedService.new
            @EnhancedService.deserialize(params['EnhancedService'])
          end
        end
      end

      # 管控节点概览。
      class ManagerNodeOverview < TencentCloud::Common::AbstractModel
        # @param NodeId: 管控节点ID。
        # @type NodeId: String

        attr_accessor :NodeId

        def initialize(nodeid=nil)
          @NodeId = nodeid
        end

        def deserialize(params)
          @NodeId = params['NodeId']
        end
      end

      # ModifyClusterDeletionProtection请求参数结构体
      class ModifyClusterDeletionProtectionRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param DeletionProtection: 集群删除保护开关。
        # 可选值：<li>OFF：关闭集群删除保护。</li><li>ON：打开集群删除保护。</li>
        # @type DeletionProtection: String

        attr_accessor :ClusterId, :DeletionProtection

        def initialize(clusterid=nil, deletionprotection=nil)
          @ClusterId = clusterid
          @DeletionProtection = deletionprotection
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @DeletionProtection = params['DeletionProtection']
        end
      end

      # ModifyClusterDeletionProtection返回参数结构体
      class ModifyClusterDeletionProtectionResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyInitNodeScripts请求参数结构体
      class ModifyInitNodeScriptsRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param InitNodeScripts: 节点初始化脚本信息列表。
        # @type InitNodeScripts: Array

        attr_accessor :ClusterId, :InitNodeScripts

        def initialize(clusterid=nil, initnodescripts=nil)
          @ClusterId = clusterid
          @InitNodeScripts = initnodescripts
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['InitNodeScripts'].nil?
            @InitNodeScripts = []
            params['InitNodeScripts'].each do |i|
              nodescript_tmp = NodeScript.new
              nodescript_tmp.deserialize(i)
              @InitNodeScripts << nodescript_tmp
            end
          end
        end
      end

      # ModifyInitNodeScripts返回参数结构体
      class ModifyInitNodeScriptsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyNodeAttribute请求参数结构体
      class ModifyNodeAttributeRequest < TencentCloud::Common::AbstractModel
        # @param NodeId: <p>节点ID，节点ID通过调用接口 <a href="https://cloud.tencent.com/document/api/1527/89569">DescribeNodes</a>获取。</p>
        # @type NodeId: String
        # @param NodeName: <p>节点别名</p>
        # @type NodeName: String
        # @param NodeAllocateState: <p>资源的分配状态:  - IDLE: 资源空闲 - ISOLATE: 资源隔离</p>
        # @type NodeAllocateState: String
        # @param QueueName: <p>目标队列名</p>
        # @type QueueName: String

        attr_accessor :NodeId, :NodeName, :NodeAllocateState, :QueueName

        def initialize(nodeid=nil, nodename=nil, nodeallocatestate=nil, queuename=nil)
          @NodeId = nodeid
          @NodeName = nodename
          @NodeAllocateState = nodeallocatestate
          @QueueName = queuename
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @NodeName = params['NodeName']
          @NodeAllocateState = params['NodeAllocateState']
          @QueueName = params['QueueName']
        end
      end

      # ModifyNodeAttribute返回参数结构体
      class ModifyNodeAttributeResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyScheduledAction请求参数结构体
      class ModifyScheduledActionRequest < TencentCloud::Common::AbstractModel
        # @param ScheduledActionId: <p>定时伸缩任务 ID。</p>
        # @type ScheduledActionId: String
        # @param ScheduledActionName: <p>定时伸缩任务名称。</p>
        # @type ScheduledActionName: String
        # @param DesiredCapacity: <p>定时触发后队列期望节点数。</p>
        # @type DesiredCapacity: Integer
        # @param Status: <p>任务状态。</p>
        # @type Status: String

        attr_accessor :ScheduledActionId, :ScheduledActionName, :DesiredCapacity, :Status

        def initialize(scheduledactionid=nil, scheduledactionname=nil, desiredcapacity=nil, status=nil)
          @ScheduledActionId = scheduledactionid
          @ScheduledActionName = scheduledactionname
          @DesiredCapacity = desiredcapacity
          @Status = status
        end

        def deserialize(params)
          @ScheduledActionId = params['ScheduledActionId']
          @ScheduledActionName = params['ScheduledActionName']
          @DesiredCapacity = params['DesiredCapacity']
          @Status = params['Status']
        end
      end

      # ModifyScheduledAction返回参数结构体
      class ModifyScheduledActionResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyWorkspacesAttribute请求参数结构体
      class ModifyWorkspacesAttributeRequest < TencentCloud::Common::AbstractModel
        # @param SpaceIds: 工作空间列表
        # @type SpaceIds: Array
        # @param SpaceName: 修改后的工作空间名称。可任意命名，但不得超过60个字符。
        # @type SpaceName: String

        attr_accessor :SpaceIds, :SpaceName

        def initialize(spaceids=nil, spacename=nil)
          @SpaceIds = spaceids
          @SpaceName = spacename
        end

        def deserialize(params)
          @SpaceIds = params['SpaceIds']
          @SpaceName = params['SpaceName']
        end
      end

      # ModifyWorkspacesAttribute返回参数结构体
      class ModifyWorkspacesAttributeResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyWorkspacesChargeType请求参数结构体
      class ModifyWorkspacesChargeTypeRequest < TencentCloud::Common::AbstractModel
        # @param SpaceIds: <p>工作空间 ID 列表。每次请求的工作空间计费模式必须一致。</p>
        # @type SpaceIds: Array
        # @param SpaceChargeType: <p>转换的目标计费模式。当前仅支持 PREPAID（按量计费转包年包月）。</p>
        # @type SpaceChargeType: String
        # @param DryRun: <p>是否只进行参数和资源预检。true：不发起询价、组单或正式下单；false：执行对应操作。默认为 false。</p>
        # @type DryRun: Boolean
        # @param SpaceChargePrepaid: <p>预付费参数。Period 和 RenewFlag 均为可选字段；未传入时后端使用默认值 Period=1、RenewFlag=NOTIFY_AND_MANUAL_RENEW。</p>
        # @type SpaceChargePrepaid: :class:`Tencentcloud::Thpc.v20230321.models.SpaceChargePrepaid`

        attr_accessor :SpaceIds, :SpaceChargeType, :DryRun, :SpaceChargePrepaid

        def initialize(spaceids=nil, spacechargetype=nil, dryrun=nil, spacechargeprepaid=nil)
          @SpaceIds = spaceids
          @SpaceChargeType = spacechargetype
          @DryRun = dryrun
          @SpaceChargePrepaid = spacechargeprepaid
        end

        def deserialize(params)
          @SpaceIds = params['SpaceIds']
          @SpaceChargeType = params['SpaceChargeType']
          @DryRun = params['DryRun']
          unless params['SpaceChargePrepaid'].nil?
            @SpaceChargePrepaid = SpaceChargePrepaid.new
            @SpaceChargePrepaid.deserialize(params['SpaceChargePrepaid'])
          end
        end
      end

      # ModifyWorkspacesChargeType返回参数结构体
      class ModifyWorkspacesChargeTypeResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyWorkspacesRenewFlag请求参数结构体
      class ModifyWorkspacesRenewFlagRequest < TencentCloud::Common::AbstractModel
        # @param SpaceIds: 工作空间列表
        # @type SpaceIds: Array
        # @param RenewFlag: 自动续费标识。取值范围：<br><li>NOTIFY_AND_AUTO_RENEW：通知过期且自动续费</li><li>NOTIFY_AND_MANUAL_RENEW：通知过期不自动续费</li><li>DISABLE_NOTIFY_AND_MANUAL_RENEW：不通知过期不自动续费</li><br>若该参数指定为NOTIFY_AND_AUTO_RENEW，在账户余额充足的情况下，实例到期后将按月自动续费。
        # @type RenewFlag: String

        attr_accessor :SpaceIds, :RenewFlag

        def initialize(spaceids=nil, renewflag=nil)
          @SpaceIds = spaceids
          @RenewFlag = renewflag
        end

        def deserialize(params)
          @SpaceIds = params['SpaceIds']
          @RenewFlag = params['RenewFlag']
        end
      end

      # ModifyWorkspacesRenewFlag返回参数结构体
      class ModifyWorkspacesRenewFlagResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 节点活动信息。
      class NodeActivity < TencentCloud::Common::AbstractModel
        # @param NodeInstanceId: 节点活动所在的实例ID。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeInstanceId: String
        # @param NodeActivityStatus: 节点活动状态。取值范围：<br><li>RUNNING：运行中</li><br><li>SUCCESSFUL：活动成功</li><br><li>FAILED：活动失败</li>
        # @type NodeActivityStatus: String
        # @param NodeActivityStatusCode: 节点活动状态码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeActivityStatusCode: String
        # @param NodeActivityStatusReason: 节点活动状态原因。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeActivityStatusReason: String

        attr_accessor :NodeInstanceId, :NodeActivityStatus, :NodeActivityStatusCode, :NodeActivityStatusReason

        def initialize(nodeinstanceid=nil, nodeactivitystatus=nil, nodeactivitystatuscode=nil, nodeactivitystatusreason=nil)
          @NodeInstanceId = nodeinstanceid
          @NodeActivityStatus = nodeactivitystatus
          @NodeActivityStatusCode = nodeactivitystatuscode
          @NodeActivityStatusReason = nodeactivitystatusreason
        end

        def deserialize(params)
          @NodeInstanceId = params['NodeInstanceId']
          @NodeActivityStatus = params['NodeActivityStatus']
          @NodeActivityStatusCode = params['NodeActivityStatusCode']
          @NodeActivityStatusReason = params['NodeActivityStatusReason']
        end
      end

      # 节点概览信息。
      class NodeOverview < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param InstanceId: 节点实例ID。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param PrivateIp: 节点内网IP。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrivateIp: String
        # @param Zone: 节点所在可用区信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String
        # @param NodeState: 节点状态。<li>SUBMITTED：已完成提交。</li><li>CREATING：创建中。</li><li>CREATED：完成创建。</li><li>INITING：初始化中。</li><li>INIT_FAILED：初始化失败。</li><li>RUNNING：运行中。</li><li>DELETING：销毁中。</li>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeState: String
        # @param HealthStatus: 节点巡检健康态(集群一致性巡检落库核销, 独立于 NodeState 生命周期态)。<li>HEALTHY：健康。</li><li>ABNORMAL：异常。</li><li>UNKNOWN：未知(从未被巡检覆盖/新加入节点)。</li>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HealthStatus: String
        # @param ImageId: 镜像ID。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageId: String
        # @param QueueName: 节点所属队列名称。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueName: String
        # @param NodeRole: 节点角色。<li>Manager：管控节点。</li><li>Compute：计算节点。</li><li>Login：登录节点。</li><li>ManagerBackup：备用管控节点。</li>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeRole: String
        # @param NodeType: 节点类型。<li>STATIC：静态节点。</li><li>DYNAMIC：弹性节点。</li>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeType: String
        # @param NodeId: thpc集群节点id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeId: String
        # @param NodeAllocateState: 节点的工作状态
        # @type NodeAllocateState: String
        # @param NodeName: 节点的名称
        # @type NodeName: String
        # @param CreateTime: 节点的创建时间
        # @type CreateTime: String

        attr_accessor :ClusterId, :InstanceId, :PrivateIp, :Zone, :NodeState, :HealthStatus, :ImageId, :QueueName, :NodeRole, :NodeType, :NodeId, :NodeAllocateState, :NodeName, :CreateTime

        def initialize(clusterid=nil, instanceid=nil, privateip=nil, zone=nil, nodestate=nil, healthstatus=nil, imageid=nil, queuename=nil, noderole=nil, nodetype=nil, nodeid=nil, nodeallocatestate=nil, nodename=nil, createtime=nil)
          @ClusterId = clusterid
          @InstanceId = instanceid
          @PrivateIp = privateip
          @Zone = zone
          @NodeState = nodestate
          @HealthStatus = healthstatus
          @ImageId = imageid
          @QueueName = queuename
          @NodeRole = noderole
          @NodeType = nodetype
          @NodeId = nodeid
          @NodeAllocateState = nodeallocatestate
          @NodeName = nodename
          @CreateTime = createtime
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @InstanceId = params['InstanceId']
          @PrivateIp = params['PrivateIp']
          @Zone = params['Zone']
          @NodeState = params['NodeState']
          @HealthStatus = params['HealthStatus']
          @ImageId = params['ImageId']
          @QueueName = params['QueueName']
          @NodeRole = params['NodeRole']
          @NodeType = params['NodeType']
          @NodeId = params['NodeId']
          @NodeAllocateState = params['NodeAllocateState']
          @NodeName = params['NodeName']
          @CreateTime = params['CreateTime']
        end
      end

      # 描述节点执行脚本信息。
      class NodeScript < TencentCloud::Common::AbstractModel
        # @param ScriptPath: 节点执行脚本获取地址。
        # 目前仅支持cos地址。地址最大长度：255。
        # @type ScriptPath: String
        # @param Timeout: 脚本执行超时时间（包含拉取脚本的时间）。单位秒，默认值：30。取值范围：10～1200。
        # @type Timeout: Integer

        attr_accessor :ScriptPath, :Timeout

        def initialize(scriptpath=nil, timeout=nil)
          @ScriptPath = scriptpath
          @Timeout = timeout
        end

        def deserialize(params)
          @ScriptPath = params['ScriptPath']
          @Timeout = params['Timeout']
        end
      end

      # 输出重定向配置
      class OutputRedirect < TencentCloud::Common::AbstractModel
        # @param Driver: <p>输出driver类型</p><p>枚举值：</p><ul><li>local： 宿主机本地目录</li><li>cos： 远端cos存储</li></ul><p>默认值：local</p>
        # @type Driver: String
        # @param Options: <p>重定向配置参数</p><p>日志重定向路径，用于指定任务日志的输出目标。取值格式与 Driver 类型关联：<br>当 Driver 为 local 时，格式为本地文件路径，如 stdout=/tmp/train_out.log；<br>当 Driver 为 cos 时，格式为 COS 存储桶路径，如 stdout=cos://test-123456.cos.ap-shanghai.myqcloud.com/test/.</p>
        # @type Options: Array

        attr_accessor :Driver, :Options

        def initialize(driver=nil, options=nil)
          @Driver = driver
          @Options = options
        end

        def deserialize(params)
          @Driver = params['Driver']
          @Options = params['Options']
        end
      end

      # 描述了实例的抽象位置
      class Placement < TencentCloud::Common::AbstractModel
        # @param Zone: 实例所属的可用区名称。该参数可以通过调用  [DescribeZones](https://cloud.tencent.com/document/product/213/15707) 的返回值中的Zone字段来获取。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zone: String

        attr_accessor :Zone

        def initialize(zone=nil)
          @Zone = zone
        end

        def deserialize(params)
          @Zone = params['Zone']
        end
      end

      # 价格
      class Price < TencentCloud::Common::AbstractModel
        # @param SpacePrice: 工作空间价格
        # @type SpacePrice: :class:`Tencentcloud::Thpc.v20230321.models.ItemPrice`
        # @param BandwidthPrice: 网络价格
        # @type BandwidthPrice: :class:`Tencentcloud::Thpc.v20230321.models.ItemPrice`

        attr_accessor :SpacePrice, :BandwidthPrice

        def initialize(spaceprice=nil, bandwidthprice=nil)
          @SpacePrice = spaceprice
          @BandwidthPrice = bandwidthprice
        end

        def deserialize(params)
          unless params['SpacePrice'].nil?
            @SpacePrice = ItemPrice.new
            @SpacePrice.deserialize(params['SpacePrice'])
          end
          unless params['BandwidthPrice'].nil?
            @BandwidthPrice = ItemPrice.new
            @BandwidthPrice.deserialize(params['BandwidthPrice'])
          end
        end
      end

      # 扩容队列配置。
      class QueueConfig < TencentCloud::Common::AbstractModel
        # @param QueueName: <p>队列名称。</p>
        # @type QueueName: String
        # @param MinSize: <p>队列中弹性节点数量最小值。默认值：0。取值范围：0～200。</p>
        # @type MinSize: Integer
        # @param MaxSize: <p>队列中弹性节点数量最大值。默认值：10。取值范围：0～200。</p>
        # @type MaxSize: Integer
        # @param EnableAutoExpansion: <p>是否开启自动扩容。</p>
        # @type EnableAutoExpansion: Boolean
        # @param EnableAutoShrink: <p>是否开启自动缩容。</p>
        # @type EnableAutoShrink: Boolean
        # @param ImageId: <p>指定有效的<a href="https://cloud.tencent.com/document/product/213/4940">镜像</a>ID，格式形如<code>img-xxx</code>。目前仅支持公有镜和特定自定义镜像。</p>
        # @type ImageId: String
        # @param SystemDisk: <p>节点系统盘配置信息。若不指定该参数，则按照系统默认值进行分配。</p>
        # @type SystemDisk: :class:`Tencentcloud::Thpc.v20230321.models.SystemDisk`
        # @param DataDisks: <p>节点数据盘配置信息。若不指定该参数，则默认不购买数据盘。支持购买的时候指定21块数据盘，其中最多包含1块LOCAL_BASIC数据盘或者LOCAL_SSD数据盘，最多包含20块CLOUD_BASIC数据盘、CLOUD_PREMIUM数据盘或者CLOUD_SSD数据盘。</p>
        # @type DataDisks: Array
        # @param InternetAccessible: <p>公网带宽相关信息设置。若不指定该参数，则默认公网带宽为0Mbps。</p>
        # @type InternetAccessible: :class:`Tencentcloud::Thpc.v20230321.models.InternetAccessible`
        # @param ExpansionNodeConfigs: <p>扩容节点配置信息。</p>
        # @type ExpansionNodeConfigs: Array
        # @param DesiredIdleNodeCapacity: <p>队列中期望的空闲节点数量（包含弹性节点和静态节点）。默认值：0。队列中，处于空闲状态的节点小于此值，集群会扩容弹性节点；处于空闲状态的节点大于此值，集群会缩容弹性节点。</p>
        # @type DesiredIdleNodeCapacity: Integer
        # @param DesiredNodeCount: <p>队列中期望的总节点数。</p>
        # @type DesiredNodeCount: Integer
        # @param ScaleOutRatio: <p>扩容比例。默认值：100。取值范围：1～100。<br>如果扩容比例为50，那么每轮只会扩容当前作业负载所需的50%数量的节点。</p>
        # @type ScaleOutRatio: Integer
        # @param ScaleOutNodeThreshold: <p>比例扩容阈值。默认值：0。取值范围：0～200。<br>当作业负载需要扩容节点数量大于此值，当前扩容轮次按照ScaleOutRatio配置的比例进行扩容。当作业负载需要扩容节点数量小于此值，当前扩容轮次扩容当前作业负载所需数量的节点。<br>此参数配合ScaleOutRatio参数进行使用，用于比例扩容场景下，在作业负载所需节点数量较小时，加快收敛速度。</p>
        # @type ScaleOutNodeThreshold: Integer
        # @param MaxNodesPerCycle: <p>每轮扩容最大节点个数。默认值：100。取值范围：1～100。</p>
        # @type MaxNodesPerCycle: Integer
        # @param ScaleUpMemRatio: <p>扩容过程中，作业的内存在匹配实例机型时增大比例（不会影响作业提交的内存大小，只影响匹配计算过程）。<br><br>针对场景：由于实例机型的总内存会大于实例内部的可用内存，16GB内存规格的实例，实例操作系统内的可用内存只有约14.9GB内存。假设此时提交一个需要15GB内存的作业，</p><ul><li>当ScaleUpMemRatio=0时，会匹配到16GB内存规格的实例,但是由于操作系统内的可用内存为14.9GB小于作业所需的15GB，扩容出来的实例作业无法运行起来。</li><li>当ScaleUpMemRatio=10时，匹配实例规格会按照15*(1+10%)=16.5GB来进行实例规格匹配，则不会匹配到16GB的实例，而是更大内存规格的实例来保证作业能够被运行起来。</li></ul>
        # @type ScaleUpMemRatio: Integer
        # @param EnhancedService: <p>增强服务。通过该参数可以指定是否开启云安全、腾讯云可观测平台等服务。若不指定该参数，则默认开启腾讯云可观测平台、云安全服务、自动化助手服务。</p>
        # @type EnhancedService: :class:`Tencentcloud::Thpc.v20230321.models.EnhancedService`
        # @param LaunchTemplateIds: <p>扩容实例模板，可以在cvm侧进行设置</p>
        # @type LaunchTemplateIds: Array

        attr_accessor :QueueName, :MinSize, :MaxSize, :EnableAutoExpansion, :EnableAutoShrink, :ImageId, :SystemDisk, :DataDisks, :InternetAccessible, :ExpansionNodeConfigs, :DesiredIdleNodeCapacity, :DesiredNodeCount, :ScaleOutRatio, :ScaleOutNodeThreshold, :MaxNodesPerCycle, :ScaleUpMemRatio, :EnhancedService, :LaunchTemplateIds

        def initialize(queuename=nil, minsize=nil, maxsize=nil, enableautoexpansion=nil, enableautoshrink=nil, imageid=nil, systemdisk=nil, datadisks=nil, internetaccessible=nil, expansionnodeconfigs=nil, desiredidlenodecapacity=nil, desirednodecount=nil, scaleoutratio=nil, scaleoutnodethreshold=nil, maxnodespercycle=nil, scaleupmemratio=nil, enhancedservice=nil, launchtemplateids=nil)
          @QueueName = queuename
          @MinSize = minsize
          @MaxSize = maxsize
          @EnableAutoExpansion = enableautoexpansion
          @EnableAutoShrink = enableautoshrink
          @ImageId = imageid
          @SystemDisk = systemdisk
          @DataDisks = datadisks
          @InternetAccessible = internetaccessible
          @ExpansionNodeConfigs = expansionnodeconfigs
          @DesiredIdleNodeCapacity = desiredidlenodecapacity
          @DesiredNodeCount = desirednodecount
          @ScaleOutRatio = scaleoutratio
          @ScaleOutNodeThreshold = scaleoutnodethreshold
          @MaxNodesPerCycle = maxnodespercycle
          @ScaleUpMemRatio = scaleupmemratio
          @EnhancedService = enhancedservice
          @LaunchTemplateIds = launchtemplateids
        end

        def deserialize(params)
          @QueueName = params['QueueName']
          @MinSize = params['MinSize']
          @MaxSize = params['MaxSize']
          @EnableAutoExpansion = params['EnableAutoExpansion']
          @EnableAutoShrink = params['EnableAutoShrink']
          @ImageId = params['ImageId']
          unless params['SystemDisk'].nil?
            @SystemDisk = SystemDisk.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['DataDisks'].nil?
            @DataDisks = []
            params['DataDisks'].each do |i|
              datadisk_tmp = DataDisk.new
              datadisk_tmp.deserialize(i)
              @DataDisks << datadisk_tmp
            end
          end
          unless params['InternetAccessible'].nil?
            @InternetAccessible = InternetAccessible.new
            @InternetAccessible.deserialize(params['InternetAccessible'])
          end
          unless params['ExpansionNodeConfigs'].nil?
            @ExpansionNodeConfigs = []
            params['ExpansionNodeConfigs'].each do |i|
              expansionnodeconfig_tmp = ExpansionNodeConfig.new
              expansionnodeconfig_tmp.deserialize(i)
              @ExpansionNodeConfigs << expansionnodeconfig_tmp
            end
          end
          @DesiredIdleNodeCapacity = params['DesiredIdleNodeCapacity']
          @DesiredNodeCount = params['DesiredNodeCount']
          @ScaleOutRatio = params['ScaleOutRatio']
          @ScaleOutNodeThreshold = params['ScaleOutNodeThreshold']
          @MaxNodesPerCycle = params['MaxNodesPerCycle']
          @ScaleUpMemRatio = params['ScaleUpMemRatio']
          unless params['EnhancedService'].nil?
            @EnhancedService = EnhancedService.new
            @EnhancedService.deserialize(params['EnhancedService'])
          end
          @LaunchTemplateIds = params['LaunchTemplateIds']
        end
      end

      # 扩容队列配置概览。
      class QueueConfigOverview < TencentCloud::Common::AbstractModel
        # @param QueueName: 队列名称。
        # @type QueueName: String
        # @param MinSize: 队列中弹性节点数量最小值。取值范围0～200。
        # @type MinSize: Integer
        # @param MaxSize: 队列中弹性节点数量最大值。取值范围0～200。
        # @type MaxSize: Integer
        # @param EnableAutoExpansion: 是否开启自动扩容。
        # @type EnableAutoExpansion: Boolean
        # @param EnableAutoShrink: 是否开启自动缩容。
        # @type EnableAutoShrink: Boolean
        # @param ExpansionNodeConfigs: 扩容节点配置信息。
        # @type ExpansionNodeConfigs: Array
        # @param DesiredIdleNodeCapacity: 队列中期望的空闲节点数量（包含弹性节点和静态节点）。默认值：0。队列中，处于空闲状态的节点小于此值，集群会扩容弹性节点；处于空闲状态的节点大于此值，集群会缩容弹性节点。
        # @type DesiredIdleNodeCapacity: Integer
        # @param DesiredNodeCount: 队列中期望的总节点数。
        # @type DesiredNodeCount: Integer
        # @param ScaleOutRatio: 扩容比例。默认值：100。取值范围：1～100。
        # 如果扩容比例为50，那么每轮只会扩容当前作业负载所需的50%数量的节点。
        # @type ScaleOutRatio: Integer
        # @param ScaleOutNodeThreshold: 比例扩容阈值。默认值：0。取值范围：0～200。
        # 当作业负载需要扩容节点数量大于此值，当前扩容轮次按照ScaleOutRatio配置的的比例进行扩容。当作业负载需要扩容节点数量小于此值，当前扩容轮次扩容当前作业负载所需数量的节点。
        # 此参数配合ScaleOutRatio参数进行使用，用于比例扩容场景下，在作业负载所需节点数量较小时，加快收敛速度。
        # @type ScaleOutNodeThreshold: Integer
        # @param MaxNodesPerCycle: 每轮扩容最大节点个数。
        # @type MaxNodesPerCycle: Integer
        # @param ScaleUpMemRatio: 扩容过程中，作业的内存在匹配实例机型时增大比例（不会影响作业提交的内存大小，只影响匹配计算过程）。<br/>
        # 针对场景：由于实例机型的总内存会大于实例内部的可用内存，16GB内存规格的实例，实例操作系统内的可用内存只有约14.9GB内存。假设此时提交一个需要15GB内存的作业，

        # - 当ScaleUpMemRatio=0时，会匹配到16GB内存规格的实例,但是由于操作系统内的可用内存为14.9GB小于作业所需的15GB，扩容出来的实例作业无法运行起来。
        # - 当ScaleUpMemRatio=10时，匹配实例规格会按照15*(1+10%)=16.5GB来进行实例规格匹配，则不会匹配到16GB的实例，而是更大内存规格的实例来保证作业能够被运行起来。
        # @type ScaleUpMemRatio: Integer

        attr_accessor :QueueName, :MinSize, :MaxSize, :EnableAutoExpansion, :EnableAutoShrink, :ExpansionNodeConfigs, :DesiredIdleNodeCapacity, :DesiredNodeCount, :ScaleOutRatio, :ScaleOutNodeThreshold, :MaxNodesPerCycle, :ScaleUpMemRatio

        def initialize(queuename=nil, minsize=nil, maxsize=nil, enableautoexpansion=nil, enableautoshrink=nil, expansionnodeconfigs=nil, desiredidlenodecapacity=nil, desirednodecount=nil, scaleoutratio=nil, scaleoutnodethreshold=nil, maxnodespercycle=nil, scaleupmemratio=nil)
          @QueueName = queuename
          @MinSize = minsize
          @MaxSize = maxsize
          @EnableAutoExpansion = enableautoexpansion
          @EnableAutoShrink = enableautoshrink
          @ExpansionNodeConfigs = expansionnodeconfigs
          @DesiredIdleNodeCapacity = desiredidlenodecapacity
          @DesiredNodeCount = desirednodecount
          @ScaleOutRatio = scaleoutratio
          @ScaleOutNodeThreshold = scaleoutnodethreshold
          @MaxNodesPerCycle = maxnodespercycle
          @ScaleUpMemRatio = scaleupmemratio
        end

        def deserialize(params)
          @QueueName = params['QueueName']
          @MinSize = params['MinSize']
          @MaxSize = params['MaxSize']
          @EnableAutoExpansion = params['EnableAutoExpansion']
          @EnableAutoShrink = params['EnableAutoShrink']
          unless params['ExpansionNodeConfigs'].nil?
            @ExpansionNodeConfigs = []
            params['ExpansionNodeConfigs'].each do |i|
              expansionnodeconfigoverview_tmp = ExpansionNodeConfigOverview.new
              expansionnodeconfigoverview_tmp.deserialize(i)
              @ExpansionNodeConfigs << expansionnodeconfigoverview_tmp
            end
          end
          @DesiredIdleNodeCapacity = params['DesiredIdleNodeCapacity']
          @DesiredNodeCount = params['DesiredNodeCount']
          @ScaleOutRatio = params['ScaleOutRatio']
          @ScaleOutNodeThreshold = params['ScaleOutNodeThreshold']
          @MaxNodesPerCycle = params['MaxNodesPerCycle']
          @ScaleUpMemRatio = params['ScaleUpMemRatio']
        end
      end

      # 队列信息概览。
      class QueueOverview < TencentCloud::Common::AbstractModel
        # @param QueueName: <p>队列名称。</p>
        # @type QueueName: String

        attr_accessor :QueueName

        def initialize(queuename=nil)
          @QueueName = queuename
        end

        def deserialize(params)
          @QueueName = params['QueueName']
        end
      end

      # 描述了 “云自动化助手” 服务相关的信息。
      class RunAutomationServiceEnabled < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否开启云自动化助手。取值范围：<br><li>TRUE：表示开启云自动化助手服务</li><br><li>FALSE：表示不开启云自动化助手服务</li><br><br>默认取值：TRUE。
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # 描述了 “腾讯云可观测平台” 服务相关的信息。
      class RunMonitorServiceEnabled < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否开启[腾讯云可观测平台](/document/product/248)服务。取值范围：<br><li>TRUE：表示开启腾讯云可观测平台服务</li><br><li>FALSE：表示不开启腾讯云可观测平台服务</li><br><br>默认取值：TRUE。
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # 描述了 “云安全” 服务相关的信息。
      class RunSecurityServiceEnabled < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否开启[云安全](/document/product/296)服务。取值范围：<br><li>TRUE：表示开启云安全服务</li><br><li>FALSE：表示不开启云安全服务</li><br><br>默认取值：TRUE。
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # 伸缩策略配置，定义队列的容量语义。
      class ScalingPolicy < TencentCloud::Common::AbstractModel
        # @param DesiredCapacity: <p>期望节点数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DesiredCapacity: Integer
        # @param ScalingUnit: <p>伸缩单位。可选值：NODE（按节点）、GPU_CARD（按 GPU 卡）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScalingUnit: String

        attr_accessor :DesiredCapacity, :ScalingUnit

        def initialize(desiredcapacity=nil, scalingunit=nil)
          @DesiredCapacity = desiredcapacity
          @ScalingUnit = scalingunit
        end

        def deserialize(params)
          @DesiredCapacity = params['DesiredCapacity']
          @ScalingUnit = params['ScalingUnit']
        end
      end

      # SetAutoScalingConfiguration请求参数结构体
      class SetAutoScalingConfigurationRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID。</p>
        # @type ClusterId: String
        # @param ExpansionBusyTime: <p>任务连续等待时间，队列的任务处于连续等待的时间。单位秒。默认值120。</p>
        # @type ExpansionBusyTime: Integer
        # @param ShrinkIdleTime: <p>节点连续空闲（未运行作业）时间，一个节点连续处于空闲状态时间。单位秒。默认值300。</p>
        # @type ShrinkIdleTime: Integer
        # @param QueueConfigs: <p>扩容队列配置列表。</p>
        # @type QueueConfigs: Array
        # @param DryRun: <p>是否只预检此次请求。<br>true：发送检查请求，不会绑定弹性伸缩组。检查项包括是否填写了必需参数，请求格式，业务限制。<br>如果检查不通过，则返回对应错误码；<br>如果检查通过，则返回RequestId。<br>false（默认）：发送正常请求，通过检查后直接绑定弹性伸缩组。</p>
        # @type DryRun: Boolean

        attr_accessor :ClusterId, :ExpansionBusyTime, :ShrinkIdleTime, :QueueConfigs, :DryRun

        def initialize(clusterid=nil, expansionbusytime=nil, shrinkidletime=nil, queueconfigs=nil, dryrun=nil)
          @ClusterId = clusterid
          @ExpansionBusyTime = expansionbusytime
          @ShrinkIdleTime = shrinkidletime
          @QueueConfigs = queueconfigs
          @DryRun = dryrun
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ExpansionBusyTime = params['ExpansionBusyTime']
          @ShrinkIdleTime = params['ShrinkIdleTime']
          unless params['QueueConfigs'].nil?
            @QueueConfigs = []
            params['QueueConfigs'].each do |i|
              queueconfig_tmp = QueueConfig.new
              queueconfig_tmp.deserialize(i)
              @QueueConfigs << queueconfig_tmp
            end
          end
          @DryRun = params['DryRun']
        end
      end

      # SetAutoScalingConfiguration返回参数结构体
      class SetAutoScalingConfigurationResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # SetQueueAutoScaling请求参数结构体
      class SetQueueAutoScalingRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群 ID。
        # @type ClusterId: String
        # @param QueueName: 队列名称。
        # @type QueueName: String
        # @param ScalingPolicy: <p>伸缩容量策略，用于设置目标容量及容量单位。单独传入时仅更新容量相关配置，未传字段保持原值。</p>
        # @type ScalingPolicy: :class:`Tencentcloud::Thpc.v20230321.models.ScalingPolicy`
        # @param ExpansionPolicy: <p>扩容策略，用于配置启动模板、机型族、GPU 卡数、规格优先级和多可用区等扩容方式。单独传入时仅更新扩容相关配置，未传字段保持原值。</p>
        # @type ExpansionPolicy: :class:`Tencentcloud::Thpc.v20230321.models.ExpansionPolicy`

        attr_accessor :ClusterId, :QueueName, :ScalingPolicy, :ExpansionPolicy

        def initialize(clusterid=nil, queuename=nil, scalingpolicy=nil, expansionpolicy=nil)
          @ClusterId = clusterid
          @QueueName = queuename
          @ScalingPolicy = scalingpolicy
          @ExpansionPolicy = expansionpolicy
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @QueueName = params['QueueName']
          unless params['ScalingPolicy'].nil?
            @ScalingPolicy = ScalingPolicy.new
            @ScalingPolicy.deserialize(params['ScalingPolicy'])
          end
          unless params['ExpansionPolicy'].nil?
            @ExpansionPolicy = ExpansionPolicy.new
            @ExpansionPolicy.deserialize(params['ExpansionPolicy'])
          end
        end
      end

      # SetQueueAutoScaling返回参数结构体
      class SetQueueAutoScalingResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 描述了工作空间的计费模式
      class SpaceChargePrepaid < TencentCloud::Common::AbstractModel
        # @param Period: 购买实例的时长，单位：月。取值范围：1, 2, 3, 12, 24, 36。默认取值为1。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Period: Integer
        # @param RenewFlag: 自动续费标识。取值范围：

        # NOTIFY_AND_AUTO_RENEW：通知过期且自动续费

        # NOTIFY_AND_MANUAL_RENEW：通知过期不自动续费

        # DISABLE_NOTIFY_AND_MANUAL_RENEW：不通知过期不自动续费


        # 默认取值：NOTIFY_AND_MANUAL_RENEW。若该参数指定为NOTIFY_AND_AUTO_RENEW，在账户余额充足的情况下，实例到期后将按月自动续费。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RenewFlag: String

        attr_accessor :Period, :RenewFlag

        def initialize(period=nil, renewflag=nil)
          @Period = period
          @RenewFlag = renewflag
        end

        def deserialize(params)
          @Period = params['Period']
          @RenewFlag = params['RenewFlag']
        end
      end

      # 工作空间数据盘配置
      class SpaceDataDisk < TencentCloud::Common::AbstractModel
        # @param DiskType: 数据盘类型。数据盘类型限制详见[存储概述](https://cloud.tencent.com/document/product/213/4952)。取值范围：<br />
        # <li>
        #   LOCAL_BASIC：本地硬盘<br />
        #   <li>
        #     LOCAL_SSD：本地SSD硬盘<br />
        #     <li>
        #       LOCAL_NVME：本地NVME硬盘，与InstanceType强相关，不支持指定<br />
        #       <li>
        #         LOCAL_PRO：本地HDD硬盘，与InstanceType强相关，不支持指定<br />
        #         <li>
        #           CLOUD_BASIC：普通云硬盘<br />
        #           <li>
        #             CLOUD_PREMIUM：高性能云硬盘<br />
        #             <li>
        #               CLOUD_SSD：SSD云硬盘<br />
        #               <li>
        #                 CLOUD_HSSD：增强型SSD云硬盘<br />
        #                 <li>
        #                   CLOUD_TSSD：极速型SSD云硬盘<br />
        #                   <li>
        #                     CLOUD_BSSD：通用型SSD云硬盘<br /><br />默认取值：LOCAL_BASIC。<br /><br />该参数对`ResizeInstanceDisk`接口无效。
        #                   </li>
        #                 </li>
        #               </li>
        #             </li>
        #           </li>
        #         </li>
        #       </li>
        #     </li>
        #   </li>
        # </li>
        # @type DiskType: String
        # @param DiskId: 数据盘
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskId: String
        # @param DiskSize: 数据盘大小，单位：GB。最小调整步长为10G，不同数据盘类型取值范围不同，具体限制详见：[存储概述](https://cloud.tencent.com/document/product/213/4952)。默认值为0，表示不购买数据盘。更多限制详见产品文档。
        # @type DiskSize: Integer
        # @param DeleteWithInstance: 数据盘是否随子机销毁。取值范围：
        # <li>TRUE：子机销毁时，销毁数据盘，只支持按小时后付费云盘</li>
        # <li>
        #   FALSE：子机销毁时，保留数据盘<br />
        #   默认取值：TRUE<br />
        #   该参数目前仅用于 `RunInstances` 接口。
        # </li>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeleteWithInstance: Boolean
        # @param SnapshotId: 数据盘快照ID。选择的数据盘快照大小需小于数据盘大小。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SnapshotId: String
        # @param Encrypt: 数据盘是加密。取值范围：
        # <li>true：加密</li>
        # <li>
        #   false：不加密<br />
        #   默认取值：false<br />
        #   该参数目前仅用于 `RunInstances` 接口。
        # </li>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Encrypt: Boolean
        # @param KmsKeyId: 自定义CMK对应的ID，取值为UUID或者类似kms-abcd1234。用于加密云盘。

        # 该参数目前仅用于 `CreateWorkspaces` 接口。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KmsKeyId: String
        # @param ThroughputPerformance: 云硬盘性能，单位：MB/s
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThroughputPerformance: Integer
        # @param BurstPerformance: 突发性能

        # 注：内测中。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BurstPerformance: Boolean

        attr_accessor :DiskType, :DiskId, :DiskSize, :DeleteWithInstance, :SnapshotId, :Encrypt, :KmsKeyId, :ThroughputPerformance, :BurstPerformance

        def initialize(disktype=nil, diskid=nil, disksize=nil, deletewithinstance=nil, snapshotid=nil, encrypt=nil, kmskeyid=nil, throughputperformance=nil, burstperformance=nil)
          @DiskType = disktype
          @DiskId = diskid
          @DiskSize = disksize
          @DeleteWithInstance = deletewithinstance
          @SnapshotId = snapshotid
          @Encrypt = encrypt
          @KmsKeyId = kmskeyid
          @ThroughputPerformance = throughputperformance
          @BurstPerformance = burstperformance
        end

        def deserialize(params)
          @DiskType = params['DiskType']
          @DiskId = params['DiskId']
          @DiskSize = params['DiskSize']
          @DeleteWithInstance = params['DeleteWithInstance']
          @SnapshotId = params['SnapshotId']
          @Encrypt = params['Encrypt']
          @KmsKeyId = params['KmsKeyId']
          @ThroughputPerformance = params['ThroughputPerformance']
          @BurstPerformance = params['BurstPerformance']
        end
      end

      # 描述工作空间的信息
      class SpaceInfo < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>工作空间ID</p>
        # @type SpaceId: String
        # @param SpaceClass: <p>工作空间类别</p>
        # @type SpaceClass: String
        # @param SpaceFamily: <p>工作空间类型</p>
        # @type SpaceFamily: String
        # @param SpaceType: <p>工作空间规格</p>
        # @type SpaceType: String
        # @param SpaceName: <p>工作空间名称</p>
        # @type SpaceName: String
        # @param SpaceState: <p>工作空间状态。取值范围：<br><li>PENDING：表示创建中<br></li><li>LAUNCH_FAILED：表示创建失败<br></li><li>ONLINE：表示运行中<br></li><li>ARREARS：表示隔离中<br></li><li>TERMINATING：表示销毁中。<br></li></p>
        # @type SpaceState: String
        # @param SpaceChargeType: <p>工作空间计费模式</p>
        # @type SpaceChargeType: String
        # @param ResourceId: <p>工作空间对应资源ID</p>
        # @type ResourceId: String
        # @param RenewFlag: <p>自动续费标识</p>
        # @type RenewFlag: String
        # @param Tags: <p>工作空间关联的工作列表</p>
        # @type Tags: Array
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param ExpiredTime: <p>到期时间</p>
        # @type ExpiredTime: String
        # @param Placement: <p>工作空间所在位置</p>
        # @type Placement: :class:`Tencentcloud::Thpc.v20230321.models.Placement`
        # @param LatestOperation: <p>工作空间的最新操作</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestOperation: String
        # @param LatestOperationState: <p>工作空间的最新操作状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestOperationState: String
        # @param PrivateIpAddresses: <p>实例的内网IP</p>
        # @type PrivateIpAddresses: Array
        # @param SpotTerminationTime: <p>竞价工作空间实例回收的时间</p><p>参数格式：2026-12-02 17:46:11</p>
        # @type SpotTerminationTime: String

        attr_accessor :SpaceId, :SpaceClass, :SpaceFamily, :SpaceType, :SpaceName, :SpaceState, :SpaceChargeType, :ResourceId, :RenewFlag, :Tags, :CreatedTime, :ExpiredTime, :Placement, :LatestOperation, :LatestOperationState, :PrivateIpAddresses, :SpotTerminationTime

        def initialize(spaceid=nil, spaceclass=nil, spacefamily=nil, spacetype=nil, spacename=nil, spacestate=nil, spacechargetype=nil, resourceid=nil, renewflag=nil, tags=nil, createdtime=nil, expiredtime=nil, placement=nil, latestoperation=nil, latestoperationstate=nil, privateipaddresses=nil, spotterminationtime=nil)
          @SpaceId = spaceid
          @SpaceClass = spaceclass
          @SpaceFamily = spacefamily
          @SpaceType = spacetype
          @SpaceName = spacename
          @SpaceState = spacestate
          @SpaceChargeType = spacechargetype
          @ResourceId = resourceid
          @RenewFlag = renewflag
          @Tags = tags
          @CreatedTime = createdtime
          @ExpiredTime = expiredtime
          @Placement = placement
          @LatestOperation = latestoperation
          @LatestOperationState = latestoperationstate
          @PrivateIpAddresses = privateipaddresses
          @SpotTerminationTime = spotterminationtime
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @SpaceClass = params['SpaceClass']
          @SpaceFamily = params['SpaceFamily']
          @SpaceType = params['SpaceType']
          @SpaceName = params['SpaceName']
          @SpaceState = params['SpaceState']
          @SpaceChargeType = params['SpaceChargeType']
          @ResourceId = params['ResourceId']
          @RenewFlag = params['RenewFlag']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @CreatedTime = params['CreatedTime']
          @ExpiredTime = params['ExpiredTime']
          unless params['Placement'].nil?
            @Placement = Placement.new
            @Placement.deserialize(params['Placement'])
          end
          @LatestOperation = params['LatestOperation']
          @LatestOperationState = params['LatestOperationState']
          @PrivateIpAddresses = params['PrivateIpAddresses']
          @SpotTerminationTime = params['SpotTerminationTime']
        end
      end

      # 描述了工作空间的公网可访问性，声明了工作空间的公网使用计费模式，最大带宽等
      class SpaceInternetAccessible < TencentCloud::Common::AbstractModel
        # @param InternetChargeType: 网络计费类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InternetChargeType: String
        # @param InternetMaxBandwidthOut: 公网出带宽上限，默认为0
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InternetMaxBandwidthOut: Integer
        # @param PublicIpAssigned: 是否分配公网IP
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicIpAssigned: Boolean
        # @param BandwidthPackageId: 带宽包ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BandwidthPackageId: String

        attr_accessor :InternetChargeType, :InternetMaxBandwidthOut, :PublicIpAssigned, :BandwidthPackageId

        def initialize(internetchargetype=nil, internetmaxbandwidthout=nil, publicipassigned=nil, bandwidthpackageid=nil)
          @InternetChargeType = internetchargetype
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @PublicIpAssigned = publicipassigned
          @BandwidthPackageId = bandwidthpackageid
        end

        def deserialize(params)
          @InternetChargeType = params['InternetChargeType']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          @PublicIpAssigned = params['PublicIpAssigned']
          @BandwidthPackageId = params['BandwidthPackageId']
        end
      end

      # 描述了实例的抽象位置，包括其所在的可用区，所属的项目
      class SpacePlacement < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param ProjectId: 项目，默认是0
        # @type ProjectId: Integer

        attr_accessor :Zone, :ProjectId

        def initialize(zone=nil, projectid=nil)
          @Zone = zone
          @ProjectId = projectid
        end

        def deserialize(params)
          @Zone = params['Zone']
          @ProjectId = params['ProjectId']
        end
      end

      # 工作空间系统盘配置
      class SpaceSystemDisk < TencentCloud::Common::AbstractModel
        # @param DiskType: 系统盘类型。系统盘类型限制详见[存储概述](https://cloud.tencent.com/document/product/213/4952)。取值范围：<ul><li>LOCAL_BASIC：本地硬盘</li><li>LOCAL_SSD：本地SSD硬盘</li><li>CLOUD_BASIC：普通云硬盘</li><li>CLOUD_SSD：SSD云硬盘</li><li>CLOUD_PREMIUM：高性能云硬盘</li><li>CLOUD_BSSD：通用性SSD云硬盘</li><li>CLOUD_HSSD：增强型SSD云硬盘</li><li>CLOUD_TSSD：极速型SSD云硬盘</li></ul>默认取值：当前有库存的硬盘类型。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskType: String
        # @param DiskSize: 系统盘大小，单位：GB。默认值为 50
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

      # 描述了工作空间VPC相关信息，包括子网，IP信息等
      class SpaceVirtualPrivateCloud < TencentCloud::Common::AbstractModel
        # @param VpcId: 私有网络ID
        # @type VpcId: String
        # @param SubnetId: 私有网络子网ID
        # @type SubnetId: String
        # @param AsVpcGateway: 是否用作公网网关
        # @type AsVpcGateway: Boolean
        # @param PrivateIpAddresses: 私有网络子网 IP 数组
        # @type PrivateIpAddresses: Array
        # @param Ipv6AddressCount: 为弹性网卡指定随机生成
        # @type Ipv6AddressCount: Integer

        attr_accessor :VpcId, :SubnetId, :AsVpcGateway, :PrivateIpAddresses, :Ipv6AddressCount

        def initialize(vpcid=nil, subnetid=nil, asvpcgateway=nil, privateipaddresses=nil, ipv6addresscount=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @AsVpcGateway = asvpcgateway
          @PrivateIpAddresses = privateipaddresses
          @Ipv6AddressCount = ipv6addresscount
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @AsVpcGateway = params['AsVpcGateway']
          @PrivateIpAddresses = params['PrivateIpAddresses']
          @Ipv6AddressCount = params['Ipv6AddressCount']
        end
      end

      # 存储目录挂载配置。
      class StorageMount < TencentCloud::Common::AbstractModel
        # @param Source: 挂载源
        # @type Source: String
        # @param Target: 目标挂载位置
        # @type Target: String
        # @param StorageType: 挂载的存储类型，目前仅支持：local
        # @type StorageType: String

        attr_accessor :Source, :Target, :StorageType

        def initialize(source=nil, target=nil, storagetype=nil)
          @Source = source
          @Target = target
          @StorageType = storagetype
        end

        def deserialize(params)
          @Source = params['Source']
          @Target = params['Target']
          @StorageType = params['StorageType']
        end
      end

      # 描述集群文件系统选项
      class StorageOption < TencentCloud::Common::AbstractModel
        # @param CFSOptions: <p>集群挂载CFS文件系统选项。</p>
        # @type CFSOptions: Array
        # @param GooseFSOptions: <p>集群挂载GooseFS文件系统选项。</p>
        # @type GooseFSOptions: Array
        # @param GooseFSxOptions: <p>集群挂载GooseFSx文件系统选项。</p>
        # @type GooseFSxOptions: Array
        # @param CosOptions: <p>集群挂载COS文件系统选项。</p>
        # @type CosOptions: Array

        attr_accessor :CFSOptions, :GooseFSOptions, :GooseFSxOptions, :CosOptions

        def initialize(cfsoptions=nil, goosefsoptions=nil, goosefsxoptions=nil, cosoptions=nil)
          @CFSOptions = cfsoptions
          @GooseFSOptions = goosefsoptions
          @GooseFSxOptions = goosefsxoptions
          @CosOptions = cosoptions
        end

        def deserialize(params)
          unless params['CFSOptions'].nil?
            @CFSOptions = []
            params['CFSOptions'].each do |i|
              cfsoption_tmp = CFSOption.new
              cfsoption_tmp.deserialize(i)
              @CFSOptions << cfsoption_tmp
            end
          end
          unless params['GooseFSOptions'].nil?
            @GooseFSOptions = []
            params['GooseFSOptions'].each do |i|
              goosefsoption_tmp = GooseFSOption.new
              goosefsoption_tmp.deserialize(i)
              @GooseFSOptions << goosefsoption_tmp
            end
          end
          unless params['GooseFSxOptions'].nil?
            @GooseFSxOptions = []
            params['GooseFSxOptions'].each do |i|
              goosefsxoption_tmp = GooseFSxOption.new
              goosefsxoption_tmp.deserialize(i)
              @GooseFSxOptions << goosefsxoption_tmp
            end
          end
          unless params['CosOptions'].nil?
            @CosOptions = []
            params['CosOptions'].each do |i|
              cosoption_tmp = CosOption.new
              cosoption_tmp.deserialize(i)
              @CosOptions << cosoption_tmp
            end
          end
        end
      end

      # 集群存储选项概览信息。
      class StorageOptionOverview < TencentCloud::Common::AbstractModel
        # @param CFSOptions: <p>CFS存储选项概览信息列表。</p>
        # @type CFSOptions: Array
        # @param GooseFSOptions: <p>GooseFS存储选项概览信息列表。</p>
        # @type GooseFSOptions: Array
        # @param GooseFSxOptions: <p>GooseFSx存储选项概览信息列表。</p>
        # @type GooseFSxOptions: Array
        # @param CosOptions: <p>COS存储选项概览信息列表。</p>
        # @type CosOptions: Array

        attr_accessor :CFSOptions, :GooseFSOptions, :GooseFSxOptions, :CosOptions

        def initialize(cfsoptions=nil, goosefsoptions=nil, goosefsxoptions=nil, cosoptions=nil)
          @CFSOptions = cfsoptions
          @GooseFSOptions = goosefsoptions
          @GooseFSxOptions = goosefsxoptions
          @CosOptions = cosoptions
        end

        def deserialize(params)
          unless params['CFSOptions'].nil?
            @CFSOptions = []
            params['CFSOptions'].each do |i|
              cfsoptionoverview_tmp = CFSOptionOverview.new
              cfsoptionoverview_tmp.deserialize(i)
              @CFSOptions << cfsoptionoverview_tmp
            end
          end
          unless params['GooseFSOptions'].nil?
            @GooseFSOptions = []
            params['GooseFSOptions'].each do |i|
              goosefsoptionoverview_tmp = GooseFSOptionOverview.new
              goosefsoptionoverview_tmp.deserialize(i)
              @GooseFSOptions << goosefsoptionoverview_tmp
            end
          end
          unless params['GooseFSxOptions'].nil?
            @GooseFSxOptions = []
            params['GooseFSxOptions'].each do |i|
              goosefsxoptionoverview_tmp = GooseFSxOptionOverview.new
              goosefsxoptionoverview_tmp.deserialize(i)
              @GooseFSxOptions << goosefsxoptionoverview_tmp
            end
          end
          unless params['CosOptions'].nil?
            @CosOptions = []
            params['CosOptions'].each do |i|
              cosoptionoverview_tmp = CosOptionOverview.new
              cosoptionoverview_tmp.deserialize(i)
              @CosOptions << cosoptionoverview_tmp
            end
          end
        end
      end

      # SubmitJob请求参数结构体
      class SubmitJobRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群id
        # @type ClusterId: String
        # @param Job: 作业任务参数配置
        # @type Job: :class:`Tencentcloud::Thpc.v20230321.models.Job`
        # @param QueueName: 队列名称。不指定则为默认队列：
        # SLURM默认队列为：compute。
        # SGE默认队列为：all.q。
        # @type QueueName: String

        attr_accessor :ClusterId, :Job, :QueueName

        def initialize(clusterid=nil, job=nil, queuename=nil)
          @ClusterId = clusterid
          @Job = job
          @QueueName = queuename
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          unless params['Job'].nil?
            @Job = Job.new
            @Job.deserialize(params['Job'])
          end
          @QueueName = params['QueueName']
        end
      end

      # SubmitJob返回参数结构体
      class SubmitJobResponse < TencentCloud::Common::AbstractModel
        # @param JobId: 作业任务ID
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

      # 描述了操作系统所在块设备即系统盘的信息
      class SystemDisk < TencentCloud::Common::AbstractModel
        # @param DiskType: 系统盘类型。系统盘类型限制详见存储概述。取值范围：
        # CLOUD_BASIC：普通云硬盘
        # CLOUD_SSD：SSD云硬盘
        # CLOUD_PREMIUM：高性能云硬盘

        # 默认取值：当前有库存的硬盘类型。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskType: String
        # @param DiskSize: 系统盘大小，单位：GB。默认值为 50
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

      # 标签键值对。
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

      # 创建资源工作空间时同时绑定的标签对说明
      class TagSpecification < TencentCloud::Common::AbstractModel
        # @param ResourceType: 标签绑定的资源类型
        # @type ResourceType: String
        # @param Tags: 标签对列表
        # @type Tags: Array

        attr_accessor :ResourceType, :Tags

        def initialize(resourcetype=nil, tags=nil)
          @ResourceType = resourcetype
          @Tags = tags
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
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

      # 作业任务配置信息。
      class Task < TencentCloud::Common::AbstractModel
        # @param Application: 作业任务的应用环境配置信息。
        # @type Application: :class:`Tencentcloud::Thpc.v20230321.models.Application`
        # @param TaskName: 作业任务名称。
        # @type TaskName: String
        # @param TaskInstanceNum: 作业任务所需的节点数/副本数。
        # @type TaskInstanceNum: Integer
        # @param Timeout: 任务超时时间(单位：秒)。
        # @type Timeout: Integer

        attr_accessor :Application, :TaskName, :TaskInstanceNum, :Timeout

        def initialize(application=nil, taskname=nil, taskinstancenum=nil, timeout=nil)
          @Application = application
          @TaskName = taskname
          @TaskInstanceNum = taskinstancenum
          @Timeout = timeout
        end

        def deserialize(params)
          unless params['Application'].nil?
            @Application = Application.new
            @Application.deserialize(params['Application'])
          end
          @TaskName = params['TaskName']
          @TaskInstanceNum = params['TaskInstanceNum']
          @Timeout = params['Timeout']
        end
      end

      # 任务的依赖关系。
      class TaskDependence < TencentCloud::Common::AbstractModel
        # @param StartTask: 依赖关系的起点任务名称。
        # @type StartTask: String
        # @param EndTask: 依赖关系的终点任务名称。
        # @type EndTask: String

        attr_accessor :StartTask, :EndTask

        def initialize(starttask=nil, endtask=nil)
          @StartTask = starttask
          @EndTask = endtask
        end

        def deserialize(params)
          @StartTask = params['StartTask']
          @EndTask = params['EndTask']
        end
      end

      # 启动模板扩容覆盖配置。ExpansionMode=MULTI_CARD 时通过此对象指定机型族、卡数折算等覆盖参数。
      class TemplateOverrides < TencentCloud::Common::AbstractModel
        # @param InstanceFamilies: <p>候选机型族列表，最多 10 个。MULTI_CARD 模式的明确标志字段。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceFamilies: Array
        # @param GpuCountPerNode: <p>每节点 GPU 卡数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GpuCountPerNode: Integer
        # @param EnableMixedGpuCount: <p>是否启用混合 GPU 卡数折算，默认 false。未传时保持已持久化的混卡开关。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableMixedGpuCount: Boolean
        # @param EnableMultiZone: <p>是否启用多可用区扩容。未传时保持已持久化的分区策略，局部更新不得覆盖。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableMultiZone: Boolean
        # @param EnableJobLoadAutoscaling: <p>是否开启按作业负载自动伸缩。开启后扩容数量由队列中排队作业的实际资源需求（节点数 / GPU 卡数）决定；关闭（默认）时按 DesiredCapacity 配额收敛。仅支持 Slurm 集群与同构队列，由服务端校验。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableJobLoadAutoscaling: Boolean

        attr_accessor :InstanceFamilies, :GpuCountPerNode, :EnableMixedGpuCount, :EnableMultiZone, :EnableJobLoadAutoscaling

        def initialize(instancefamilies=nil, gpucountpernode=nil, enablemixedgpucount=nil, enablemultizone=nil, enablejobloadautoscaling=nil)
          @InstanceFamilies = instancefamilies
          @GpuCountPerNode = gpucountpernode
          @EnableMixedGpuCount = enablemixedgpucount
          @EnableMultiZone = enablemultizone
          @EnableJobLoadAutoscaling = enablejobloadautoscaling
        end

        def deserialize(params)
          @InstanceFamilies = params['InstanceFamilies']
          @GpuCountPerNode = params['GpuCountPerNode']
          @EnableMixedGpuCount = params['EnableMixedGpuCount']
          @EnableMultiZone = params['EnableMultiZone']
          @EnableJobLoadAutoscaling = params['EnableJobLoadAutoscaling']
        end
      end

      # TerminateJob请求参数结构体
      class TerminateJobRequest < TencentCloud::Common::AbstractModel
        # @param JobId: 作业任务ID
        # @type JobId: String

        attr_accessor :JobId

        def initialize(jobid=nil)
          @JobId = jobid
        end

        def deserialize(params)
          @JobId = params['JobId']
        end
      end

      # TerminateJob返回参数结构体
      class TerminateJobResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # TerminateWorkspaces请求参数结构体
      class TerminateWorkspacesRequest < TencentCloud::Common::AbstractModel
        # @param SpaceIds: 工作空间ID
        # @type SpaceIds: Array
        # @param ReleasePrepaidDataDisks: 释放空间挂载的包年包月数据盘。true表示销毁空间同时释放包年包月数据盘，false表示只销毁空间。
        # @type ReleasePrepaidDataDisks: Boolean

        attr_accessor :SpaceIds, :ReleasePrepaidDataDisks

        def initialize(spaceids=nil, releaseprepaiddatadisks=nil)
          @SpaceIds = spaceids
          @ReleasePrepaidDataDisks = releaseprepaiddatadisks
        end

        def deserialize(params)
          @SpaceIds = params['SpaceIds']
          @ReleasePrepaidDataDisks = params['ReleasePrepaidDataDisks']
        end
      end

      # TerminateWorkspaces返回参数结构体
      class TerminateWorkspacesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 描述了VPC相关信息
      class VirtualPrivateCloud < TencentCloud::Common::AbstractModel
        # @param VpcId: 私有网络ID，形如`vpc-xxx`。有效的VpcId可通过登录[控制台](https://console.cloud.tencent.com/vpc/vpc?rid=1)查询；也可以调用接口 [DescribeVpcEx](/document/api/215/1372) ，从接口返回中的`unVpcId`字段获取。若在创建子机时VpcId与SubnetId同时传入`DEFAULT`，则强制使用默认vpc网络。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: 私有网络子网ID，形如`subnet-xxx`。有效的私有网络子网ID可通过登录[控制台](https://console.cloud.tencent.com/vpc/subnet?rid=1)查询；也可以调用接口  [DescribeSubnets](/document/api/215/15784) ，从接口返回中的`unSubnetId`字段获取。若在创建子机时SubnetId与VpcId同时传入`DEFAULT`，则强制使用默认vpc网络。
        # 注意：此字段可能返回 null，表示取不到有效值。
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

    end
  end
end

