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
  module Omics
    module V20221128
      # 应用详情
      class Application < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用ID</p>
        # @type ApplicationId: String
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Type: <p>类型</p><p>枚举值：</p><ul><li>WDL： WDL</li><li>NEXTFLOW： NEXTFLOW</li></ul>
        # @type Type: String
        # @param Entrypoint: <p>代码入口</p>
        # @type Entrypoint: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Creator: <p>创建人</p>
        # @type Creator: String
        # @param CreatorId: <p>创建人ID</p>
        # @type CreatorId: String
        # @param VersionCount: <p>版本数量</p>
        # @type VersionCount: Integer
        # @param Versions: <p>版本列表</p>
        # @type Versions: Array
        # @param GitSource: <p>GIT信息</p>
        # @type GitSource: :class:`Tencentcloud::Omics.v20221128.models.GitInfo`
        # @param RunConstraints: <p>运行限制</p>
        # @type RunConstraints: :class:`Tencentcloud::Omics.v20221128.models.RunConstraints`
        # @param CosSource: <p>应用COS文件信息</p>
        # @type CosSource: :class:`Tencentcloud::Omics.v20221128.models.CosFileInfo`
        # @param SortOrder: <p>排序顺序</p>
        # @type SortOrder: Integer

        attr_accessor :ApplicationId, :ProjectId, :Name, :Description, :Type, :Entrypoint, :CreateTime, :UpdateTime, :Creator, :CreatorId, :VersionCount, :Versions, :GitSource, :RunConstraints, :CosSource, :SortOrder

        def initialize(applicationid=nil, projectid=nil, name=nil, description=nil, type=nil, entrypoint=nil, createtime=nil, updatetime=nil, creator=nil, creatorid=nil, versioncount=nil, versions=nil, gitsource=nil, runconstraints=nil, cossource=nil, sortorder=nil)
          @ApplicationId = applicationid
          @ProjectId = projectid
          @Name = name
          @Description = description
          @Type = type
          @Entrypoint = entrypoint
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Creator = creator
          @CreatorId = creatorid
          @VersionCount = versioncount
          @Versions = versions
          @GitSource = gitsource
          @RunConstraints = runconstraints
          @CosSource = cossource
          @SortOrder = sortorder
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @ProjectId = params['ProjectId']
          @Name = params['Name']
          @Description = params['Description']
          @Type = params['Type']
          @Entrypoint = params['Entrypoint']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Creator = params['Creator']
          @CreatorId = params['CreatorId']
          @VersionCount = params['VersionCount']
          unless params['Versions'].nil?
            @Versions = []
            params['Versions'].each do |i|
              applicationversion_tmp = ApplicationVersion.new
              applicationversion_tmp.deserialize(i)
              @Versions << applicationversion_tmp
            end
          end
          unless params['GitSource'].nil?
            @GitSource = GitInfo.new
            @GitSource.deserialize(params['GitSource'])
          end
          unless params['RunConstraints'].nil?
            @RunConstraints = RunConstraints.new
            @RunConstraints.deserialize(params['RunConstraints'])
          end
          unless params['CosSource'].nil?
            @CosSource = CosFileInfo.new
            @CosSource.deserialize(params['CosSource'])
          end
          @SortOrder = params['SortOrder']
        end
      end

      # 应用版本。
      class ApplicationVersion < TencentCloud::Common::AbstractModel
        # @param Type: 版本类型。
        # @type Type: String
        # @param ApplicationVersionId: 版本ID。
        # @type ApplicationVersionId: String
        # @param Name: 发布名称。
        # @type Name: String
        # @param Description: 发布描述。
        # @type Description: String
        # @param Entrypoint: 入口文件。
        # @type Entrypoint: String
        # @param CreateTime: 创建时间。
        # @type CreateTime: String
        # @param CreatorName: 创建者名称。
        # @type CreatorName: String
        # @param CreatorId: 创建者ID。
        # @type CreatorId: String
        # @param GitInfo: Git信息。
        # @type GitInfo: String
        # @param GitSource: Git信息。
        # @type GitSource: :class:`Tencentcloud::Omics.v20221128.models.GitInfo`
        # @param CosSource: COS信息。
        # @type CosSource: :class:`Tencentcloud::Omics.v20221128.models.CosFileInfo`

        attr_accessor :Type, :ApplicationVersionId, :Name, :Description, :Entrypoint, :CreateTime, :CreatorName, :CreatorId, :GitInfo, :GitSource, :CosSource
        extend Gem::Deprecate
        deprecate :GitInfo, :none, 2026, 12
        deprecate :GitInfo=, :none, 2026, 12

        def initialize(type=nil, applicationversionid=nil, name=nil, description=nil, entrypoint=nil, createtime=nil, creatorname=nil, creatorid=nil, gitinfo=nil, gitsource=nil, cossource=nil)
          @Type = type
          @ApplicationVersionId = applicationversionid
          @Name = name
          @Description = description
          @Entrypoint = entrypoint
          @CreateTime = createtime
          @CreatorName = creatorname
          @CreatorId = creatorid
          @GitInfo = gitinfo
          @GitSource = gitsource
          @CosSource = cossource
        end

        def deserialize(params)
          @Type = params['Type']
          @ApplicationVersionId = params['ApplicationVersionId']
          @Name = params['Name']
          @Description = params['Description']
          @Entrypoint = params['Entrypoint']
          @CreateTime = params['CreateTime']
          @CreatorName = params['CreatorName']
          @CreatorId = params['CreatorId']
          @GitInfo = params['GitInfo']
          unless params['GitSource'].nil?
            @GitSource = GitInfo.new
            @GitSource.deserialize(params['GitSource'])
          end
          unless params['CosSource'].nil?
            @CosSource = CosFileInfo.new
            @CosSource.deserialize(params['CosSource'])
          end
        end
      end

      # 云服务器配置。
      class CVMOption < TencentCloud::Common::AbstractModel
        # @param Zone: <p>云服务器可用区。</p>
        # @type Zone: String
        # @param InstanceType: <p>云服务器实例规格。详情参见<a href="https://cloud.tencent.com/document/product/213/11518">实例规格</a>描述</p>
        # @type InstanceType: String

        attr_accessor :Zone, :InstanceType

        def initialize(zone=nil, instancetype=nil)
          @Zone = zone
          @InstanceType = instancetype
        end

        def deserialize(params)
          @Zone = params['Zone']
          @InstanceType = params['InstanceType']
        end
      end

      # 缓存信息。
      class CacheInfo < TencentCloud::Common::AbstractModel
        # @param CacheClearDelay: 缓存清理时间(小时)。
        # @type CacheClearDelay: Integer
        # @param CacheClearTime: 缓存清理计划时间。
        # @type CacheClearTime: String
        # @param CacheCleared: 缓存是否已被清理。
        # @type CacheCleared: Boolean

        attr_accessor :CacheClearDelay, :CacheClearTime, :CacheCleared

        def initialize(cachecleardelay=nil, cachecleartime=nil, cachecleared=nil)
          @CacheClearDelay = cachecleardelay
          @CacheClearTime = cachecleartime
          @CacheCleared = cachecleared
        end

        def deserialize(params)
          @CacheClearDelay = params['CacheClearDelay']
          @CacheClearTime = params['CacheClearTime']
          @CacheCleared = params['CacheCleared']
        end
      end

      # 计算集群配置。
      class ClusterOption < TencentCloud::Common::AbstractModel
        # @param Zone: <p>计算集群可用区。</p>
        # @type Zone: String
        # @param Type: <p>计算集群类型，取值范围：</p><ul><li>KUBERNETES</li></ul>
        # @type Type: String
        # @param ServiceCidr: <p>计算集群Service CIDR，不能与VPC网段重合。</p>
        # @type ServiceCidr: String
        # @param ResourceQuota: <p>资源配额。</p>
        # @type ResourceQuota: :class:`Tencentcloud::Omics.v20221128.models.ResourceQuota`
        # @param LimitRange: <p>限制范围。</p>
        # @type LimitRange: :class:`Tencentcloud::Omics.v20221128.models.LimitRange`
        # @param SystemNodeInstanceType: <p>系统节点池实例规格。详情参见<a href="https://cloud.tencent.com/document/product/213/11518">实例规格</a>描述</p>
        # @type SystemNodeInstanceType: String
        # @param SystemNodeCount: <p>系统节点池实例数量。</p>
        # @type SystemNodeCount: Integer
        # @param AutoUpgradeClusterLevel: <p>纳管环境自动升配</p>
        # @type AutoUpgradeClusterLevel: Boolean

        attr_accessor :Zone, :Type, :ServiceCidr, :ResourceQuota, :LimitRange, :SystemNodeInstanceType, :SystemNodeCount, :AutoUpgradeClusterLevel

        def initialize(zone=nil, type=nil, servicecidr=nil, resourcequota=nil, limitrange=nil, systemnodeinstancetype=nil, systemnodecount=nil, autoupgradeclusterlevel=nil)
          @Zone = zone
          @Type = type
          @ServiceCidr = servicecidr
          @ResourceQuota = resourcequota
          @LimitRange = limitrange
          @SystemNodeInstanceType = systemnodeinstancetype
          @SystemNodeCount = systemnodecount
          @AutoUpgradeClusterLevel = autoupgradeclusterlevel
        end

        def deserialize(params)
          @Zone = params['Zone']
          @Type = params['Type']
          @ServiceCidr = params['ServiceCidr']
          unless params['ResourceQuota'].nil?
            @ResourceQuota = ResourceQuota.new
            @ResourceQuota.deserialize(params['ResourceQuota'])
          end
          unless params['LimitRange'].nil?
            @LimitRange = LimitRange.new
            @LimitRange.deserialize(params['LimitRange'])
          end
          @SystemNodeInstanceType = params['SystemNodeInstanceType']
          @SystemNodeCount = params['SystemNodeCount']
          @AutoUpgradeClusterLevel = params['AutoUpgradeClusterLevel']
        end
      end

      # COS 文件信息
      class CosFileInfo < TencentCloud::Common::AbstractModel
        # @param Bucket: 存储桶。
        # @type Bucket: String
        # @param Uri: COS文件地址。
        # @type Uri: String
        # @param Region: 地域。
        # @type Region: String

        attr_accessor :Bucket, :Uri, :Region

        def initialize(bucket=nil, uri=nil, region=nil)
          @Bucket = bucket
          @Uri = uri
          @Region = region
        end

        def deserialize(params)
          @Bucket = params['Bucket']
          @Uri = params['Uri']
          @Region = params['Region']
        end
      end

      # CreateEnvironment请求参数结构体
      class CreateEnvironmentRequest < TencentCloud::Common::AbstractModel
        # @param Name: 环境名称。
        # @type Name: String
        # @param Config: 环境配置信息。
        # @type Config: :class:`Tencentcloud::Omics.v20221128.models.EnvironmentConfig`
        # @param Description: 环境描述。
        # @type Description: String
        # @param IsDefault: 是否为默认环境。
        # @type IsDefault: Boolean

        attr_accessor :Name, :Config, :Description, :IsDefault

        def initialize(name=nil, config=nil, description=nil, isdefault=nil)
          @Name = name
          @Config = config
          @Description = description
          @IsDefault = isdefault
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['Config'].nil?
            @Config = EnvironmentConfig.new
            @Config.deserialize(params['Config'])
          end
          @Description = params['Description']
          @IsDefault = params['IsDefault']
        end
      end

      # CreateEnvironment返回参数结构体
      class CreateEnvironmentResponse < TencentCloud::Common::AbstractModel
        # @param EnvironmentId: 环境ID。
        # @type EnvironmentId: String
        # @param WorkflowUuid: 工作流UUID。
        # @type WorkflowUuid: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EnvironmentId, :WorkflowUuid, :RequestId

        def initialize(environmentid=nil, workflowuuid=nil, requestid=nil)
          @EnvironmentId = environmentid
          @WorkflowUuid = workflowuuid
          @RequestId = requestid
        end

        def deserialize(params)
          @EnvironmentId = params['EnvironmentId']
          @WorkflowUuid = params['WorkflowUuid']
          @RequestId = params['RequestId']
        end
      end

      # CreateVolume请求参数结构体
      class CreateVolumeRequest < TencentCloud::Common::AbstractModel
        # @param EnvironmentId: 环境ID。
        # @type EnvironmentId: String
        # @param Name: 名称。
        # @type Name: String
        # @param Type: 缓存卷类型，取值范围：
        # * SHARED：多点挂载共享存储
        # @type Type: String
        # @param Spec: 缓存卷规格，取值范围：

        # - SD：通用标准型
        # - HP：通用性能型
        # - TB：turbo标准型
        # - TP：turbo性能型
        # @type Spec: String
        # @param Description: 描述。
        # @type Description: String
        # @param Capacity: 缓存卷大小（GB），Turbo系列需要指定。
        # @type Capacity: Integer
        # @param EnableAutoScaleUp: 是否开启默认扩容，仅turbo类型文件存储支持
        # @type EnableAutoScaleUp: Boolean
        # @param MetaType: turbo文件系统元数据属性，basic：标准型元数据；enhanced：增强型元数据
        # @type MetaType: String

        attr_accessor :EnvironmentId, :Name, :Type, :Spec, :Description, :Capacity, :EnableAutoScaleUp, :MetaType

        def initialize(environmentid=nil, name=nil, type=nil, spec=nil, description=nil, capacity=nil, enableautoscaleup=nil, metatype=nil)
          @EnvironmentId = environmentid
          @Name = name
          @Type = type
          @Spec = spec
          @Description = description
          @Capacity = capacity
          @EnableAutoScaleUp = enableautoscaleup
          @MetaType = metatype
        end

        def deserialize(params)
          @EnvironmentId = params['EnvironmentId']
          @Name = params['Name']
          @Type = params['Type']
          @Spec = params['Spec']
          @Description = params['Description']
          @Capacity = params['Capacity']
          @EnableAutoScaleUp = params['EnableAutoScaleUp']
          @MetaType = params['MetaType']
        end
      end

      # CreateVolume返回参数结构体
      class CreateVolumeResponse < TencentCloud::Common::AbstractModel
        # @param VolumeId: 缓存卷ID。
        # @type VolumeId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VolumeId, :RequestId

        def initialize(volumeid=nil, requestid=nil)
          @VolumeId = volumeid
          @RequestId = requestid
        end

        def deserialize(params)
          @VolumeId = params['VolumeId']
          @RequestId = params['RequestId']
        end
      end

      # Cromwell工作流引擎设置
      class CromwellConfig < TencentCloud::Common::AbstractModel
        # @param MaxConcurrentWorkflows: 工作流并发数
        # @type MaxConcurrentWorkflows: Integer
        # @param ConcurrentJobLimit: 作业并发数
        # @type ConcurrentJobLimit: Integer

        attr_accessor :MaxConcurrentWorkflows, :ConcurrentJobLimit

        def initialize(maxconcurrentworkflows=nil, concurrentjoblimit=nil)
          @MaxConcurrentWorkflows = maxconcurrentworkflows
          @ConcurrentJobLimit = concurrentjoblimit
        end

        def deserialize(params)
          @MaxConcurrentWorkflows = params['MaxConcurrentWorkflows']
          @ConcurrentJobLimit = params['ConcurrentJobLimit']
        end
      end

      # 数据库配置。
      class DatabaseOption < TencentCloud::Common::AbstractModel
        # @param Zone: 数据库可用区。
        # @type Zone: String

        attr_accessor :Zone

        def initialize(zone=nil)
          @Zone = zone
        end

        def deserialize(params)
          @Zone = params['Zone']
        end
      end

      # DeleteEnvironmentCache请求参数结构体
      class DeleteEnvironmentCacheRequest < TencentCloud::Common::AbstractModel
        # @param EnvironmentId: <p>环境ID。</p>
        # @type EnvironmentId: String
        # @param CacheType: <p>缓存类型</p><p>枚举值：</p><ul><li>RUNTIME： 清理默认缓存卷的运行缓存目录</li><li>INPUT： 清理默认缓存卷的输入缓存目录</li><li>ALL： 清空环境下全部有效缓存卷</li><li>PATH： 指定缓存卷下指定路径，需要在Path中填入实际绝对路径</li></ul>
        # @type CacheType: String
        # @param Path: <p>指定路径删除</p><p>入参限制：以盘符开头的绝对路径地址</p>
        # @type Path: String

        attr_accessor :EnvironmentId, :CacheType, :Path

        def initialize(environmentid=nil, cachetype=nil, path=nil)
          @EnvironmentId = environmentid
          @CacheType = cachetype
          @Path = path
        end

        def deserialize(params)
          @EnvironmentId = params['EnvironmentId']
          @CacheType = params['CacheType']
          @Path = params['Path']
        end
      end

      # DeleteEnvironmentCache返回参数结构体
      class DeleteEnvironmentCacheResponse < TencentCloud::Common::AbstractModel
        # @param WorkflowUuid: <p>工作流UUID。</p>
        # @type WorkflowUuid: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WorkflowUuid, :RequestId

        def initialize(workflowuuid=nil, requestid=nil)
          @WorkflowUuid = workflowuuid
          @RequestId = requestid
        end

        def deserialize(params)
          @WorkflowUuid = params['WorkflowUuid']
          @RequestId = params['RequestId']
        end
      end

      # DeleteEnvironment请求参数结构体
      class DeleteEnvironmentRequest < TencentCloud::Common::AbstractModel
        # @param EnvironmentId: 环境ID。
        # @type EnvironmentId: String

        attr_accessor :EnvironmentId

        def initialize(environmentid=nil)
          @EnvironmentId = environmentid
        end

        def deserialize(params)
          @EnvironmentId = params['EnvironmentId']
        end
      end

      # DeleteEnvironment返回参数结构体
      class DeleteEnvironmentResponse < TencentCloud::Common::AbstractModel
        # @param WorkflowUuid: 工作流UUID。
        # @type WorkflowUuid: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WorkflowUuid, :RequestId

        def initialize(workflowuuid=nil, requestid=nil)
          @WorkflowUuid = workflowuuid
          @RequestId = requestid
        end

        def deserialize(params)
          @WorkflowUuid = params['WorkflowUuid']
          @RequestId = params['RequestId']
        end
      end

      # DeleteVolumeData请求参数结构体
      class DeleteVolumeDataRequest < TencentCloud::Common::AbstractModel
        # @param VolumeId: 缓存卷ID。
        # @type VolumeId: String
        # @param Path: 需要删除的路径。
        # @type Path: String

        attr_accessor :VolumeId, :Path

        def initialize(volumeid=nil, path=nil)
          @VolumeId = volumeid
          @Path = path
        end

        def deserialize(params)
          @VolumeId = params['VolumeId']
          @Path = params['Path']
        end
      end

      # DeleteVolumeData返回参数结构体
      class DeleteVolumeDataResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteVolume请求参数结构体
      class DeleteVolumeRequest < TencentCloud::Common::AbstractModel
        # @param VolumeId: 缓存卷ID。
        # @type VolumeId: String

        attr_accessor :VolumeId

        def initialize(volumeid=nil)
          @VolumeId = volumeid
        end

        def deserialize(params)
          @VolumeId = params['VolumeId']
        end
      end

      # DeleteVolume返回参数结构体
      class DeleteVolumeResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeApplicationVersions请求参数结构体
      class DescribeApplicationVersionsRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param ApplicationId: <p>运行应用ID</p>
        # @type ApplicationId: String
        # @param Offset: <p>翻页入参</p>
        # @type Offset: Integer
        # @param Limit: <p>翻页入参</p>
        # @type Limit: Integer

        attr_accessor :ProjectId, :ApplicationId, :Offset, :Limit

        def initialize(projectid=nil, applicationid=nil, offset=nil, limit=nil)
          @ProjectId = projectid
          @ApplicationId = applicationid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @ApplicationId = params['ApplicationId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeApplicationVersions返回参数结构体
      class DescribeApplicationVersionsResponse < TencentCloud::Common::AbstractModel
        # @param ApplicationVersions: <p>应用运行版本列表</p>
        # @type ApplicationVersions: Array
        # @param TotalCount: <p>应用运行版本列表总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApplicationVersions, :TotalCount, :RequestId

        def initialize(applicationversions=nil, totalcount=nil, requestid=nil)
          @ApplicationVersions = applicationversions
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ApplicationVersions'].nil?
            @ApplicationVersions = []
            params['ApplicationVersions'].each do |i|
              applicationversion_tmp = ApplicationVersion.new
              applicationversion_tmp.deserialize(i)
              @ApplicationVersions << applicationversion_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeApplications请求参数结构体
      class DescribeApplicationsRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param Limit: <p>翻页入参</p>
        # @type Limit: Integer
        # @param Offset: <p>翻页入参</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤器，支持过滤字段：</p><ul><li>Name：应用名称</li><li>ApplicationId：应用ID</li><li>HasRun</li><li>CreatorId：创建人ID</li><li>Type：应用类型</li></ul>
        # @type Filters: Array
        # @param OrderBy: <p>排序</p>
        # @type OrderBy: String

        attr_accessor :ProjectId, :Limit, :Offset, :Filters, :OrderBy

        def initialize(projectid=nil, limit=nil, offset=nil, filters=nil, orderby=nil)
          @ProjectId = projectid
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @OrderBy = orderby
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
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
          @OrderBy = params['OrderBy']
        end
      end

      # DescribeApplications返回参数结构体
      class DescribeApplicationsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>应用列表总数</p>
        # @type TotalCount: Integer
        # @param Applications: <p>应用列表</p>
        # @type Applications: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Applications, :RequestId

        def initialize(totalcount=nil, applications=nil, requestid=nil)
          @TotalCount = totalcount
          @Applications = applications
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Applications'].nil?
            @Applications = []
            params['Applications'].each do |i|
              application_tmp = Application.new
              application_tmp.deserialize(i)
              @Applications << application_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnvironments请求参数结构体
      class DescribeEnvironmentsRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Filters: 过滤器，支持过滤字段：
        # - EnvironmentId：环境ID
        # - Name：名称
        # - Status：环境状态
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

      # DescribeEnvironments返回参数结构体
      class DescribeEnvironmentsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的数量。
        # @type TotalCount: Integer
        # @param Environments: 环境详情列表。
        # @type Environments: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Environments, :RequestId

        def initialize(totalcount=nil, environments=nil, requestid=nil)
          @TotalCount = totalcount
          @Environments = environments
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Environments'].nil?
            @Environments = []
            params['Environments'].each do |i|
              environment_tmp = Environment.new
              environment_tmp.deserialize(i)
              @Environments << environment_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeHPCClusters请求参数结构体
      class DescribeHPCClustersRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤器，支持过滤字段：
        # - ClusterId：集群ID
        # - Name：名称
        # - Status：状态
        # - ConfirmDeadlineLt: 交付确认截止日期小于给定值的集群，如2026-01-13T16:00:00+08:00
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

      # DescribeHPCClusters返回参数结构体
      class DescribeHPCClustersResponse < TencentCloud::Common::AbstractModel
        # @param Clusters: HPC集群。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Clusters: Array
        # @param TotalCount: 符合条件的数量。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Clusters, :TotalCount, :RequestId

        def initialize(clusters=nil, totalcount=nil, requestid=nil)
          @Clusters = clusters
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Clusters'].nil?
            @Clusters = []
            params['Clusters'].each do |i|
              hpccluster_tmp = HPCCluster.new
              hpccluster_tmp.deserialize(i)
              @Clusters << hpccluster_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeHPCNodes请求参数结构体
      class DescribeHPCNodesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID。
        # @type ClusterId: String
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤器，支持过滤字段：
        # - ClusterId：集群ID
        # - QueueId：队列ID
        # - NodeId：节点ID
        # - Name：名称
        # - Role：角色
        # - Type：类型
        # - Zone：可用区
        # - InstanceState：实例状态
        # - InstanceType：实例机型
        # - InstanceFamily：实例机型族
        # - InstanceChargeType：实例计费类型
        # - Tag：标签，Value格式为tagKey:tagValue
        # @type Filters: Array

        attr_accessor :ClusterId, :Limit, :Offset, :Filters

        def initialize(clusterid=nil, limit=nil, offset=nil, filters=nil)
          @ClusterId = clusterid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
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

      # DescribeHPCNodes返回参数结构体
      class DescribeHPCNodesResponse < TencentCloud::Common::AbstractModel
        # @param Nodes: HPC节点。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Nodes: Array
        # @param TotalCount: 符合条件的数量。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Nodes, :TotalCount, :RequestId

        def initialize(nodes=nil, totalcount=nil, requestid=nil)
          @Nodes = nodes
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Nodes'].nil?
            @Nodes = []
            params['Nodes'].each do |i|
              hpcnode_tmp = HPCNode.new
              hpcnode_tmp.deserialize(i)
              @Nodes << hpcnode_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInputTemplates请求参数结构体
      class DescribeInputTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param Limit: <p>翻页入参</p>
        # @type Limit: Integer
        # @param Offset: <p>翻页入参</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤器，支持过滤字段：</p><ul><li>Name：模板名称</li><li>InputTemplateId：模板ID</li></ul>
        # @type Filters: Array
        # @param ApplicationVersionId: <p>运行应用版本ID</p>
        # @type ApplicationVersionId: String
        # @param ApplicationId: <p>运行应用ID</p>
        # @type ApplicationId: String

        attr_accessor :ProjectId, :Limit, :Offset, :Filters, :ApplicationVersionId, :ApplicationId

        def initialize(projectid=nil, limit=nil, offset=nil, filters=nil, applicationversionid=nil, applicationid=nil)
          @ProjectId = projectid
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @ApplicationVersionId = applicationversionid
          @ApplicationId = applicationid
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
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
          @ApplicationVersionId = params['ApplicationVersionId']
          @ApplicationId = params['ApplicationId']
        end
      end

      # DescribeInputTemplates返回参数结构体
      class DescribeInputTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param InputTemplates: <p>运行应用参数模板列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputTemplates: Array
        # @param TotalCount: <p>运行参数模板列表总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InputTemplates, :TotalCount, :RequestId

        def initialize(inputtemplates=nil, totalcount=nil, requestid=nil)
          @InputTemplates = inputtemplates
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InputTemplates'].nil?
            @InputTemplates = []
            params['InputTemplates'].each do |i|
              inputtemplate_tmp = InputTemplate.new
              inputtemplate_tmp.deserialize(i)
              @InputTemplates << inputtemplate_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeProjects请求参数结构体
      class DescribeProjectsRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>翻页入参</p>
        # @type Limit: Integer
        # @param Offset: <p>翻页入参</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤器，支持过滤字段：</p><ul><li>Name：项目名称</li><li>ProjectId：项目ID</li><li>Region：地域</li></ul>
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

      # DescribeProjects返回参数结构体
      class DescribeProjectsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>项目列表总数</p>
        # @type TotalCount: Integer
        # @param Projects: <p>项目列表</p>
        # @type Projects: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Projects, :RequestId

        def initialize(totalcount=nil, projects=nil, requestid=nil)
          @TotalCount = totalcount
          @Projects = projects
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Projects'].nil?
            @Projects = []
            params['Projects'].each do |i|
              project_tmp = Project.new
              project_tmp.deserialize(i)
              @Projects << project_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePublicApplications请求参数结构体
      class DescribePublicApplicationsRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>返回数量，默认为20，最大值为100。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认为0。</p>
        # @type Offset: Integer
        # @param ParentAppId: <p>父应用ID</p>
        # @type ParentAppId: String
        # @param AppType: <p>应用类型</p><p>枚举值：</p><ul><li>WDL： WDL</li><li>NEXTFLOW： NEXTFLOW</li></ul>
        # @type AppType: String

        attr_accessor :Limit, :Offset, :ParentAppId, :AppType

        def initialize(limit=nil, offset=nil, parentappid=nil, apptype=nil)
          @Limit = limit
          @Offset = offset
          @ParentAppId = parentappid
          @AppType = apptype
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @ParentAppId = params['ParentAppId']
          @AppType = params['AppType']
        end
      end

      # DescribePublicApplications返回参数结构体
      class DescribePublicApplicationsResponse < TencentCloud::Common::AbstractModel
        # @param Applications: <p>公共应用。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Applications: Array
        # @param TotalCount: <p>符合条件的数量。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Applications, :TotalCount, :RequestId

        def initialize(applications=nil, totalcount=nil, requestid=nil)
          @Applications = applications
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Applications'].nil?
            @Applications = []
            params['Applications'].each do |i|
              publicapplication_tmp = PublicApplication.new
              publicapplication_tmp.deserialize(i)
              @Applications << publicapplication_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRunGroups请求参数结构体
      class DescribeRunGroupsRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID。
        # （不填使用指定地域下的默认项目）
        # @type ProjectId: String
        # @param Limit: 返回数量，默认为10，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤器，支持过滤字段：
        # - Name：任务批次名称
        # - RunGroupId：任务批次ID
        # - Status：任务批次状态
        # - ApplicationId：应用ID
        # - Type：类型（支持WDL，NEXTFLOW）
        # @type Filters: Array

        attr_accessor :ProjectId, :Limit, :Offset, :Filters

        def initialize(projectid=nil, limit=nil, offset=nil, filters=nil)
          @ProjectId = projectid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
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

      # DescribeRunGroups返回参数结构体
      class DescribeRunGroupsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的数量。
        # @type TotalCount: Integer
        # @param RunGroups: 任务批次列表。
        # @type RunGroups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RunGroups, :RequestId

        def initialize(totalcount=nil, rungroups=nil, requestid=nil)
          @TotalCount = totalcount
          @RunGroups = rungroups
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['RunGroups'].nil?
            @RunGroups = []
            params['RunGroups'].each do |i|
              rungroup_tmp = RunGroup.new
              rungroup_tmp.deserialize(i)
              @RunGroups << rungroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRuns请求参数结构体
      class DescribeRunsRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID。
        # （不填使用指定地域下的默认项目）
        # @type ProjectId: String
        # @param Limit: 返回数量，默认为10，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤器，支持过滤字段：
        # - RunGroupId：任务批次ID
        # - Status：任务状态
        # - RunUuid：任务UUID
        # - ApplicationId：应用ID
        # - UserDefinedId：用户定义ID（批量运行表格第一列）
        # @type Filters: Array

        attr_accessor :ProjectId, :Limit, :Offset, :Filters

        def initialize(projectid=nil, limit=nil, offset=nil, filters=nil)
          @ProjectId = projectid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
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

      # DescribeRuns返回参数结构体
      class DescribeRunsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的数量。
        # @type TotalCount: Integer
        # @param Runs: 任务列表。
        # @type Runs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Runs, :RequestId

        def initialize(totalcount=nil, runs=nil, requestid=nil)
          @TotalCount = totalcount
          @Runs = runs
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Runs'].nil?
            @Runs = []
            params['Runs'].each do |i|
              run_tmp = Run.new
              run_tmp.deserialize(i)
              @Runs << run_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTables请求参数结构体
      class DescribeTablesRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID。
        # @type ProjectId: String
        # @param Limit: 返回数量，默认为10，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤器，支持过滤字段：
        # - Name：表格名称
        # - TableId：表格ID
        # @type Filters: Array

        attr_accessor :ProjectId, :Limit, :Offset, :Filters

        def initialize(projectid=nil, limit=nil, offset=nil, filters=nil)
          @ProjectId = projectid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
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

      # DescribeTables返回参数结构体
      class DescribeTablesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 结果总数。
        # @type TotalCount: Integer
        # @param Tables: 表格列表。
        # @type Tables: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Tables, :RequestId

        def initialize(totalcount=nil, tables=nil, requestid=nil)
          @TotalCount = totalcount
          @Tables = tables
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Tables'].nil?
            @Tables = []
            params['Tables'].each do |i|
              table_tmp = Table.new
              table_tmp.deserialize(i)
              @Tables << table_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTablesRows请求参数结构体
      class DescribeTablesRowsRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID。
        # @type ProjectId: String
        # @param TableId: 表格ID。
        # @type TableId: String
        # @param Limit: 返回数量，默认为10，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤器，支持过滤字段：
        # - Tr：表格数据，支持模糊查询
        # - TableRowUuid：表格行UUID
        # @type Filters: Array

        attr_accessor :ProjectId, :TableId, :Limit, :Offset, :Filters

        def initialize(projectid=nil, tableid=nil, limit=nil, offset=nil, filters=nil)
          @ProjectId = projectid
          @TableId = tableid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @TableId = params['TableId']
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

      # DescribeTablesRows返回参数结构体
      class DescribeTablesRowsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 结果总数。
        # @type TotalCount: Integer
        # @param Rows: 表格行列表。
        # @type Rows: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Rows, :RequestId

        def initialize(totalcount=nil, rows=nil, requestid=nil)
          @TotalCount = totalcount
          @Rows = rows
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Rows'].nil?
            @Rows = []
            params['Rows'].each do |i|
              tablerow_tmp = TableRow.new
              tablerow_tmp.deserialize(i)
              @Rows << tablerow_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVolumes请求参数结构体
      class DescribeVolumesRequest < TencentCloud::Common::AbstractModel
        # @param EnvironmentId: 环境ID。
        # @type EnvironmentId: String
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤器，支持过滤字段：
        # - Name：名称
        # - IsDefault：是否为默认
        # @type Filters: Array

        attr_accessor :EnvironmentId, :Limit, :Offset, :Filters

        def initialize(environmentid=nil, limit=nil, offset=nil, filters=nil)
          @EnvironmentId = environmentid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @EnvironmentId = params['EnvironmentId']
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

      # DescribeVolumes返回参数结构体
      class DescribeVolumesResponse < TencentCloud::Common::AbstractModel
        # @param Volumes: 缓存卷。
        # @type Volumes: Array
        # @param TotalCount: 符合条件的数量。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Volumes, :TotalCount, :RequestId

        def initialize(volumes=nil, totalcount=nil, requestid=nil)
          @Volumes = volumes
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Volumes'].nil?
            @Volumes = []
            params['Volumes'].each do |i|
              volume_tmp = Volume.new
              volume_tmp.deserialize(i)
              @Volumes << volume_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 组学平台环境详情。
      class Environment < TencentCloud::Common::AbstractModel
        # @param EnvironmentId: 环境ID。
        # @type EnvironmentId: String
        # @param Name: 环境名称。
        # @type Name: String
        # @param Description: 环境描述信息。
        # @type Description: String
        # @param Region: 环境地域。
        # @type Region: String
        # @param Type: 环境类型，取值范围：
        # - KUBERNETES：Kubernetes容器集群
        # - HPC：HPC高性能计算集群
        # @type Type: String
        # @param Status: 环境状态，取值范围：
        # - INITIALIZING：创建中
        # - INITIALIZATION_ERROR：创建失败
        # - RUNNING：运行中
        # - ERROR：异常
        # - DELETING：正在删除
        # - DELETE_ERROR：删除失败
        # @type Status: String
        # @param Available: 环境是否可用。环境需要可用才能投递计算任务。
        # @type Available: Boolean
        # @param IsDefault: 环境是否为默认环境。
        # @type IsDefault: Boolean
        # @param IsManaged: 环境是否为托管环境。
        # @type IsManaged: Boolean
        # @param Message: 环境信息。
        # @type Message: String
        # @param ResourceIds: 云资源ID。
        # @type ResourceIds: :class:`Tencentcloud::Omics.v20221128.models.ResourceIds`
        # @param LastWorkflowUuid: 上个工作流UUID。
        # @type LastWorkflowUuid: String
        # @param CreationTime: 创建时间。
        # @type CreationTime: String
        # @param RuntimeConfig: 运行时配置。
        # @type RuntimeConfig: :class:`Tencentcloud::Omics.v20221128.models.EnvironmentRuntimeConfig`

        attr_accessor :EnvironmentId, :Name, :Description, :Region, :Type, :Status, :Available, :IsDefault, :IsManaged, :Message, :ResourceIds, :LastWorkflowUuid, :CreationTime, :RuntimeConfig

        def initialize(environmentid=nil, name=nil, description=nil, region=nil, type=nil, status=nil, available=nil, isdefault=nil, ismanaged=nil, message=nil, resourceids=nil, lastworkflowuuid=nil, creationtime=nil, runtimeconfig=nil)
          @EnvironmentId = environmentid
          @Name = name
          @Description = description
          @Region = region
          @Type = type
          @Status = status
          @Available = available
          @IsDefault = isdefault
          @IsManaged = ismanaged
          @Message = message
          @ResourceIds = resourceids
          @LastWorkflowUuid = lastworkflowuuid
          @CreationTime = creationtime
          @RuntimeConfig = runtimeconfig
        end

        def deserialize(params)
          @EnvironmentId = params['EnvironmentId']
          @Name = params['Name']
          @Description = params['Description']
          @Region = params['Region']
          @Type = params['Type']
          @Status = params['Status']
          @Available = params['Available']
          @IsDefault = params['IsDefault']
          @IsManaged = params['IsManaged']
          @Message = params['Message']
          unless params['ResourceIds'].nil?
            @ResourceIds = ResourceIds.new
            @ResourceIds.deserialize(params['ResourceIds'])
          end
          @LastWorkflowUuid = params['LastWorkflowUuid']
          @CreationTime = params['CreationTime']
          unless params['RuntimeConfig'].nil?
            @RuntimeConfig = EnvironmentRuntimeConfig.new
            @RuntimeConfig.deserialize(params['RuntimeConfig'])
          end
        end
      end

      # 环境配置。
      class EnvironmentConfig < TencentCloud::Common::AbstractModel
        # @param VPCOption: 私有网络配置。
        # @type VPCOption: :class:`Tencentcloud::Omics.v20221128.models.VPCOption`
        # @param ClusterOption: 计算集群配置。
        # @type ClusterOption: :class:`Tencentcloud::Omics.v20221128.models.ClusterOption`
        # @param DatabaseOption: 数据库配置。
        # @type DatabaseOption: :class:`Tencentcloud::Omics.v20221128.models.DatabaseOption`
        # @param StorageOption: 存储配置。
        # @type StorageOption: :class:`Tencentcloud::Omics.v20221128.models.StorageOption`
        # @param CVMOption: 云服务器配置。
        # @type CVMOption: :class:`Tencentcloud::Omics.v20221128.models.CVMOption`
        # @param SecurityGroupOption: 安全组配置。
        # @type SecurityGroupOption: :class:`Tencentcloud::Omics.v20221128.models.SecurityGroupOption`

        attr_accessor :VPCOption, :ClusterOption, :DatabaseOption, :StorageOption, :CVMOption, :SecurityGroupOption

        def initialize(vpcoption=nil, clusteroption=nil, databaseoption=nil, storageoption=nil, cvmoption=nil, securitygroupoption=nil)
          @VPCOption = vpcoption
          @ClusterOption = clusteroption
          @DatabaseOption = databaseoption
          @StorageOption = storageoption
          @CVMOption = cvmoption
          @SecurityGroupOption = securitygroupoption
        end

        def deserialize(params)
          unless params['VPCOption'].nil?
            @VPCOption = VPCOption.new
            @VPCOption.deserialize(params['VPCOption'])
          end
          unless params['ClusterOption'].nil?
            @ClusterOption = ClusterOption.new
            @ClusterOption.deserialize(params['ClusterOption'])
          end
          unless params['DatabaseOption'].nil?
            @DatabaseOption = DatabaseOption.new
            @DatabaseOption.deserialize(params['DatabaseOption'])
          end
          unless params['StorageOption'].nil?
            @StorageOption = StorageOption.new
            @StorageOption.deserialize(params['StorageOption'])
          end
          unless params['CVMOption'].nil?
            @CVMOption = CVMOption.new
            @CVMOption.deserialize(params['CVMOption'])
          end
          unless params['SecurityGroupOption'].nil?
            @SecurityGroupOption = SecurityGroupOption.new
            @SecurityGroupOption.deserialize(params['SecurityGroupOption'])
          end
        end
      end

      # 环境运行时配置
      class EnvironmentRuntimeConfig < TencentCloud::Common::AbstractModel
        # @param CromwellConfig: Cromwell工作流引擎设置
        # @type CromwellConfig: :class:`Tencentcloud::Omics.v20221128.models.CromwellConfig`
        # @param NextflowConfig: Nextflow工作流引擎设置
        # @type NextflowConfig: :class:`Tencentcloud::Omics.v20221128.models.NextflowConfig`

        attr_accessor :CromwellConfig, :NextflowConfig

        def initialize(cromwellconfig=nil, nextflowconfig=nil)
          @CromwellConfig = cromwellconfig
          @NextflowConfig = nextflowconfig
        end

        def deserialize(params)
          unless params['CromwellConfig'].nil?
            @CromwellConfig = CromwellConfig.new
            @CromwellConfig.deserialize(params['CromwellConfig'])
          end
          unless params['NextflowConfig'].nil?
            @NextflowConfig = NextflowConfig.new
            @NextflowConfig.deserialize(params['NextflowConfig'])
          end
        end
      end

      # 执行时间。
      class ExecutionTime < TencentCloud::Common::AbstractModel
        # @param SubmitTime: 提交时间。
        # @type SubmitTime: String
        # @param StartTime: 开始时间。
        # @type StartTime: String
        # @param EndTime: 结束时间。
        # @type EndTime: String

        attr_accessor :SubmitTime, :StartTime, :EndTime

        def initialize(submittime=nil, starttime=nil, endtime=nil)
          @SubmitTime = submittime
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @SubmitTime = params['SubmitTime']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # 描述键值对过滤器，用于条件过滤查询。

      # - 若存在多个Filter时，Filter间的关系为逻辑与（AND）关系。

      # - 若同一个Filter存在多个Values，同一Filter下Values间的关系为逻辑或（OR）关系。
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 过滤字段。
        # @type Name: String
        # @param Values: 过滤字段值。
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

      # GetInputTemplateFile请求参数结构体
      class GetInputTemplateFileRequest < TencentCloud::Common::AbstractModel
        # @param InputTemplateId: <p>运行参数模板ID</p>
        # @type InputTemplateId: String
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param ApplicationVersionId: <p>运行应用版本ID</p>
        # @type ApplicationVersionId: String
        # @param ApplicationId: <p>运行应用ID</p>
        # @type ApplicationId: String

        attr_accessor :InputTemplateId, :ProjectId, :ApplicationVersionId, :ApplicationId

        def initialize(inputtemplateid=nil, projectid=nil, applicationversionid=nil, applicationid=nil)
          @InputTemplateId = inputtemplateid
          @ProjectId = projectid
          @ApplicationVersionId = applicationversionid
          @ApplicationId = applicationid
        end

        def deserialize(params)
          @InputTemplateId = params['InputTemplateId']
          @ProjectId = params['ProjectId']
          @ApplicationVersionId = params['ApplicationVersionId']
          @ApplicationId = params['ApplicationId']
        end
      end

      # GetInputTemplateFile返回参数结构体
      class GetInputTemplateFileResponse < TencentCloud::Common::AbstractModel
        # @param CosSignedUrl: <p>COS签名url</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosSignedUrl: String
        # @param Content: <p>模板内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CosSignedUrl, :Content, :RequestId

        def initialize(cossignedurl=nil, content=nil, requestid=nil)
          @CosSignedUrl = cossignedurl
          @Content = content
          @RequestId = requestid
        end

        def deserialize(params)
          @CosSignedUrl = params['CosSignedUrl']
          @Content = params['Content']
          @RequestId = params['RequestId']
        end
      end

      # GetRunCalls请求参数结构体
      class GetRunCallsRequest < TencentCloud::Common::AbstractModel
        # @param RunUuid: 任务Uuid。
        # @type RunUuid: String
        # @param Path: 作业路径
        # @type Path: String
        # @param ProjectId: 项目ID。
        # （不填使用指定地域下的默认项目）
        # @type ProjectId: String

        attr_accessor :RunUuid, :Path, :ProjectId

        def initialize(runuuid=nil, path=nil, projectid=nil)
          @RunUuid = runuuid
          @Path = path
          @ProjectId = projectid
        end

        def deserialize(params)
          @RunUuid = params['RunUuid']
          @Path = params['Path']
          @ProjectId = params['ProjectId']
        end
      end

      # GetRunCalls返回参数结构体
      class GetRunCallsResponse < TencentCloud::Common::AbstractModel
        # @param Calls: 作业详情。
        # @type Calls: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Calls, :RequestId

        def initialize(calls=nil, requestid=nil)
          @Calls = calls
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Calls'].nil?
            @Calls = []
            params['Calls'].each do |i|
              runmetadata_tmp = RunMetadata.new
              runmetadata_tmp.deserialize(i)
              @Calls << runmetadata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # GetRunJobLog请求参数结构体
      class GetRunJobLogRequest < TencentCloud::Common::AbstractModel
        # @param RunUuid: <p>任务Uuid。</p>
        # @type RunUuid: String
        # @param JobId: <p>子任务id</p>
        # @type JobId: String
        # @param LogType: <p>日志类型</p><p>枚举值：</p><ul><li>stdout： 标准输出</li><li>stderr： 标准错误</li></ul>
        # @type LogType: String
        # @param ProjectId: <p>项目ID。<br>（不填使用指定地域下的默认项目）</p>
        # @type ProjectId: String
        # @param Path: <p>子任务路径，无子任务可填空</p>
        # @type Path: String

        attr_accessor :RunUuid, :JobId, :LogType, :ProjectId, :Path

        def initialize(runuuid=nil, jobid=nil, logtype=nil, projectid=nil, path=nil)
          @RunUuid = runuuid
          @JobId = jobid
          @LogType = logtype
          @ProjectId = projectid
          @Path = path
        end

        def deserialize(params)
          @RunUuid = params['RunUuid']
          @JobId = params['JobId']
          @LogType = params['LogType']
          @ProjectId = params['ProjectId']
          @Path = params['Path']
        end
      end

      # GetRunJobLog返回参数结构体
      class GetRunJobLogResponse < TencentCloud::Common::AbstractModel
        # @param Content: <p>日志内容</p>
        # @type Content: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Content, :RequestId

        def initialize(content=nil, requestid=nil)
          @Content = content
          @RequestId = requestid
        end

        def deserialize(params)
          @Content = params['Content']
          @RequestId = params['RequestId']
        end
      end

      # GetRunMetadataFile请求参数结构体
      class GetRunMetadataFileRequest < TencentCloud::Common::AbstractModel
        # @param RunUuid: 任务Uuid。
        # @type RunUuid: String
        # @param ProjectId: 项目ID。
        # （不填使用指定地域下的默认项目）
        # @type ProjectId: String
        # @param Key: 需要获取的文件名。

        # 默认支持以下文件：
        # - nextflow.log

        # 提交时NFOption中report指定为true时，额外支持以下文件：
        # - execution_report.html
        # - execution_timeline.html
        # - execution_trace.txt
        # - pipeline_dag.html
        # @type Key: String
        # @param Keys: 需要批量获取的文件名。

        # 默认支持以下文件：
        # - nextflow.log

        # 提交时NFOption中report指定为true时，额外支持以下文件：
        # - execution_report.html
        # - execution_timeline.html
        # - execution_trace.txt
        # - pipeline_dag.html
        # @type Keys: Array

        attr_accessor :RunUuid, :ProjectId, :Key, :Keys

        def initialize(runuuid=nil, projectid=nil, key=nil, keys=nil)
          @RunUuid = runuuid
          @ProjectId = projectid
          @Key = key
          @Keys = keys
        end

        def deserialize(params)
          @RunUuid = params['RunUuid']
          @ProjectId = params['ProjectId']
          @Key = params['Key']
          @Keys = params['Keys']
        end
      end

      # GetRunMetadataFile返回参数结构体
      class GetRunMetadataFileResponse < TencentCloud::Common::AbstractModel
        # @param CosSignedUrl: 文件预签名链接，一分钟内有效。
        # @type CosSignedUrl: String
        # @param CosSignedUrls: 批量文件预签名链接，一分钟内有效。
        # @type CosSignedUrls: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CosSignedUrl, :CosSignedUrls, :RequestId

        def initialize(cossignedurl=nil, cossignedurls=nil, requestid=nil)
          @CosSignedUrl = cossignedurl
          @CosSignedUrls = cossignedurls
          @RequestId = requestid
        end

        def deserialize(params)
          @CosSignedUrl = params['CosSignedUrl']
          @CosSignedUrls = params['CosSignedUrls']
          @RequestId = params['RequestId']
        end
      end

      # GetRunStatus请求参数结构体
      class GetRunStatusRequest < TencentCloud::Common::AbstractModel
        # @param RunUuid: 任务Uuid。
        # @type RunUuid: String
        # @param ProjectId: 项目ID。
        # （不填使用指定地域下的默认项目）
        # @type ProjectId: String

        attr_accessor :RunUuid, :ProjectId

        def initialize(runuuid=nil, projectid=nil)
          @RunUuid = runuuid
          @ProjectId = projectid
        end

        def deserialize(params)
          @RunUuid = params['RunUuid']
          @ProjectId = params['ProjectId']
        end
      end

      # GetRunStatus返回参数结构体
      class GetRunStatusResponse < TencentCloud::Common::AbstractModel
        # @param Metadata: 作业详情。
        # @type Metadata: :class:`Tencentcloud::Omics.v20221128.models.RunMetadata`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Metadata, :RequestId

        def initialize(metadata=nil, requestid=nil)
          @Metadata = metadata
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Metadata'].nil?
            @Metadata = RunMetadata.new
            @Metadata.deserialize(params['Metadata'])
          end
          @RequestId = params['RequestId']
        end
      end

      # Git信息。
      class GitInfo < TencentCloud::Common::AbstractModel
        # @param GitHttpPath: Git地址。
        # @type GitHttpPath: String
        # @param GitUserName: Git用户名。
        # @type GitUserName: String
        # @param GitTokenOrPassword: Git密码或者Token。
        # @type GitTokenOrPassword: String
        # @param Branch: 分支。
        # @type Branch: String
        # @param Tag: 标签。
        # @type Tag: String

        attr_accessor :GitHttpPath, :GitUserName, :GitTokenOrPassword, :Branch, :Tag

        def initialize(githttppath=nil, gitusername=nil, gittokenorpassword=nil, branch=nil, tag=nil)
          @GitHttpPath = githttppath
          @GitUserName = gitusername
          @GitTokenOrPassword = gittokenorpassword
          @Branch = branch
          @Tag = tag
        end

        def deserialize(params)
          @GitHttpPath = params['GitHttpPath']
          @GitUserName = params['GitUserName']
          @GitTokenOrPassword = params['GitTokenOrPassword']
          @Branch = params['Branch']
          @Tag = params['Tag']
        end
      end

      # HPC集群
      class HPCCluster < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Status: <p>状态</p>
        # @type Status: String
        # @param Scheduler: <p>调度器</p>
        # @type Scheduler: String
        # @param VPCId: <p>VPC ID</p>
        # @type VPCId: String
        # @param NodeCount: <p>节点数量</p>
        # @type NodeCount: Integer
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param Type: <p>集群类型</p>
        # @type Type: String
        # @param OsName: <p>系统名称</p>
        # @type OsName: String
        # @param SchedulerVersion: <p>调度器版本</p>
        # @type SchedulerVersion: String
        # @param VPCCIDRBlock: <p>集群VPC CIDR</p>
        # @type VPCCIDRBlock: String
        # @param ConfirmDeadline: <p>集群确认交付截止日期</p>
        # @type ConfirmDeadline: String
        # @param StatusReason: <p>状态原因</p>
        # @type StatusReason: String
        # @param IsolateTime: <p>隔离时间</p>
        # @type IsolateTime: String
        # @param Message: <p>消息</p>
        # @type Message: String
        # @param DeleteProtected: <p>是否开启删除保护</p>
        # @type DeleteProtected: Boolean

        attr_accessor :ClusterId, :Name, :Description, :Status, :Scheduler, :VPCId, :NodeCount, :Tags, :CreateTime, :Type, :OsName, :SchedulerVersion, :VPCCIDRBlock, :ConfirmDeadline, :StatusReason, :IsolateTime, :Message, :DeleteProtected

        def initialize(clusterid=nil, name=nil, description=nil, status=nil, scheduler=nil, vpcid=nil, nodecount=nil, tags=nil, createtime=nil, type=nil, osname=nil, schedulerversion=nil, vpccidrblock=nil, confirmdeadline=nil, statusreason=nil, isolatetime=nil, message=nil, deleteprotected=nil)
          @ClusterId = clusterid
          @Name = name
          @Description = description
          @Status = status
          @Scheduler = scheduler
          @VPCId = vpcid
          @NodeCount = nodecount
          @Tags = tags
          @CreateTime = createtime
          @Type = type
          @OsName = osname
          @SchedulerVersion = schedulerversion
          @VPCCIDRBlock = vpccidrblock
          @ConfirmDeadline = confirmdeadline
          @StatusReason = statusreason
          @IsolateTime = isolatetime
          @Message = message
          @DeleteProtected = deleteprotected
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @Name = params['Name']
          @Description = params['Description']
          @Status = params['Status']
          @Scheduler = params['Scheduler']
          @VPCId = params['VPCId']
          @NodeCount = params['NodeCount']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @Type = params['Type']
          @OsName = params['OsName']
          @SchedulerVersion = params['SchedulerVersion']
          @VPCCIDRBlock = params['VPCCIDRBlock']
          @ConfirmDeadline = params['ConfirmDeadline']
          @StatusReason = params['StatusReason']
          @IsolateTime = params['IsolateTime']
          @Message = params['Message']
          @DeleteProtected = params['DeleteProtected']
        end
      end

      # HPC实例硬盘
      class HPCDisk < TencentCloud::Common::AbstractModel
        # @param DiskId: 硬盘ID。仅作为出参。
        # @type DiskId: String
        # @param Size: 硬盘大小
        # @type Size: Integer
        # @param Type: 类型
        # @type Type: String

        attr_accessor :DiskId, :Size, :Type

        def initialize(diskid=nil, size=nil, type=nil)
          @DiskId = diskid
          @Size = size
          @Type = type
        end

        def deserialize(params)
          @DiskId = params['DiskId']
          @Size = params['Size']
          @Type = params['Type']
        end
      end

      # HPC实例GPU
      class HPCGPUInfo < TencentCloud::Common::AbstractModel
        # @param GPUType: GPU类型
        # @type GPUType: String
        # @param GPUCount: GPU数量
        # @type GPUCount: Float

        attr_accessor :GPUType, :GPUCount

        def initialize(gputype=nil, gpucount=nil)
          @GPUType = gputype
          @GPUCount = gpucount
        end

        def deserialize(params)
          @GPUType = params['GPUType']
          @GPUCount = params['GPUCount']
        end
      end

      # HPC实例
      class HPCInstance < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Name: 名称
        # @type Name: String
        # @param CPU: CPU数量
        # @type CPU: Integer
        # @param Memory: 内存
        # @type Memory: Integer
        # @param State: 状态
        # @type State: String
        # @param Type: 类型
        # @type Type: String
        # @param ChargeType: 计费类型
        # @type ChargeType: String
        # @param OSName: 系统名称
        # @type OSName: String
        # @param SystemDisk: 系统盘
        # @type SystemDisk: :class:`Tencentcloud::Omics.v20221128.models.HPCDisk`
        # @param GPUInfo: GPU
        # @type GPUInfo: :class:`Tencentcloud::Omics.v20221128.models.HPCGPUInfo`
        # @param PrivateIPAddresses: 内网IP地址
        # @type PrivateIPAddresses: Array
        # @param PublicIPAddresses: 公网IP地址
        # @type PublicIPAddresses: Array
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ExpireTime: 到期时间
        # @type ExpireTime: String
        # @param Uuid: Uuid
        # @type Uuid: String
        # @param InternetInfo: 节点网络信息
        # @type InternetInfo: :class:`Tencentcloud::Omics.v20221128.models.HPCInternetInfo`

        attr_accessor :InstanceId, :Name, :CPU, :Memory, :State, :Type, :ChargeType, :OSName, :SystemDisk, :GPUInfo, :PrivateIPAddresses, :PublicIPAddresses, :CreateTime, :ExpireTime, :Uuid, :InternetInfo

        def initialize(instanceid=nil, name=nil, cpu=nil, memory=nil, state=nil, type=nil, chargetype=nil, osname=nil, systemdisk=nil, gpuinfo=nil, privateipaddresses=nil, publicipaddresses=nil, createtime=nil, expiretime=nil, uuid=nil, internetinfo=nil)
          @InstanceId = instanceid
          @Name = name
          @CPU = cpu
          @Memory = memory
          @State = state
          @Type = type
          @ChargeType = chargetype
          @OSName = osname
          @SystemDisk = systemdisk
          @GPUInfo = gpuinfo
          @PrivateIPAddresses = privateipaddresses
          @PublicIPAddresses = publicipaddresses
          @CreateTime = createtime
          @ExpireTime = expiretime
          @Uuid = uuid
          @InternetInfo = internetinfo
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @CPU = params['CPU']
          @Memory = params['Memory']
          @State = params['State']
          @Type = params['Type']
          @ChargeType = params['ChargeType']
          @OSName = params['OSName']
          unless params['SystemDisk'].nil?
            @SystemDisk = HPCDisk.new
            @SystemDisk.deserialize(params['SystemDisk'])
          end
          unless params['GPUInfo'].nil?
            @GPUInfo = HPCGPUInfo.new
            @GPUInfo.deserialize(params['GPUInfo'])
          end
          @PrivateIPAddresses = params['PrivateIPAddresses']
          @PublicIPAddresses = params['PublicIPAddresses']
          @CreateTime = params['CreateTime']
          @ExpireTime = params['ExpireTime']
          @Uuid = params['Uuid']
          unless params['InternetInfo'].nil?
            @InternetInfo = HPCInternetInfo.new
            @InternetInfo.deserialize(params['InternetInfo'])
          end
        end
      end

      # HPC节点网络信息
      class HPCInternetInfo < TencentCloud::Common::AbstractModel
        # @param InternetMaxBandwidthOut: <p>网络出口带宽，单位Mbps</p>
        # @type InternetMaxBandwidthOut: Integer
        # @param InternetChargeType: <p>网络收费类型</p><p>枚举值：</p><ul><li>BANDWIDTH_PREPAID： 预付费按带宽结算</li><li>TRAFFIC_POSTPAID_BY_HOUR： 流量按小时后付费</li><li>BANDWIDTH_POSTPAID_BY_HOUR： 带宽按小时后付费</li></ul>
        # @type InternetChargeType: String

        attr_accessor :InternetMaxBandwidthOut, :InternetChargeType

        def initialize(internetmaxbandwidthout=nil, internetchargetype=nil)
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @InternetChargeType = internetchargetype
        end

        def deserialize(params)
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          @InternetChargeType = params['InternetChargeType']
        end
      end

      # HPC节点
      class HPCNode < TencentCloud::Common::AbstractModel
        # @param NodeId: <p>节点ID</p>
        # @type NodeId: String
        # @param QueueId: <p>队列ID</p>
        # @type QueueId: String
        # @param ClusterId: <p>集群ID</p>
        # @type ClusterId: String
        # @param Role: <p>角色</p>
        # @type Role: String
        # @param Type: <p>类型</p>
        # @type Type: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param ImageId: <p>镜像ID</p>
        # @type ImageId: String
        # @param Instance: <p>实例信息</p>
        # @type Instance: :class:`Tencentcloud::Omics.v20221128.models.HPCInstance`
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param Name: <p>节点名称</p>
        # @type Name: String
        # @param QueueName: <p>队列名称</p>
        # @type QueueName: String
        # @param Status: <p>节点状态。取值范围：<br>IDLE 空闲<br>DOWN 节点下线<br>MIXED 节点部分使用<br>ALLOC  节点完全分配<br>DRAIN 排空，不接受新任务</p>
        # @type Status: String
        # @param IsExistingNode: <p>是否存量节点</p>
        # @type IsExistingNode: Boolean

        attr_accessor :NodeId, :QueueId, :ClusterId, :Role, :Type, :Zone, :ImageId, :Instance, :Tags, :Name, :QueueName, :Status, :IsExistingNode

        def initialize(nodeid=nil, queueid=nil, clusterid=nil, role=nil, type=nil, zone=nil, imageid=nil, instance=nil, tags=nil, name=nil, queuename=nil, status=nil, isexistingnode=nil)
          @NodeId = nodeid
          @QueueId = queueid
          @ClusterId = clusterid
          @Role = role
          @Type = type
          @Zone = zone
          @ImageId = imageid
          @Instance = instance
          @Tags = tags
          @Name = name
          @QueueName = queuename
          @Status = status
          @IsExistingNode = isexistingnode
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @QueueId = params['QueueId']
          @ClusterId = params['ClusterId']
          @Role = params['Role']
          @Type = params['Type']
          @Zone = params['Zone']
          @ImageId = params['ImageId']
          unless params['Instance'].nil?
            @Instance = HPCInstance.new
            @Instance.deserialize(params['Instance'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @Name = params['Name']
          @QueueName = params['QueueName']
          @Status = params['Status']
          @IsExistingNode = params['IsExistingNode']
        end
      end

      # ImportCommonApplication请求参数结构体
      class ImportCommonApplicationRequest < TencentCloud::Common::AbstractModel
        # @param CommonAppUuid: <p>公共应用ID</p>
        # @type CommonAppUuid: String
        # @param CommonAppNewName: <p>公共应用重命名</p>
        # @type CommonAppNewName: String
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param Type: <p>公共应用类型</p><p>枚举值：</p><ul><li>WDL： WDL</li><li>NEXTFLOW： NEXTFLOW</li></ul>
        # @type Type: String
        # @param NextflowVersion: <p>NEXTFLOW版本</p>
        # @type NextflowVersion: String
        # @param Internal: <p>是否内部应用</p>
        # @type Internal: Boolean

        attr_accessor :CommonAppUuid, :CommonAppNewName, :ProjectId, :Type, :NextflowVersion, :Internal

        def initialize(commonappuuid=nil, commonappnewname=nil, projectid=nil, type=nil, nextflowversion=nil, internal=nil)
          @CommonAppUuid = commonappuuid
          @CommonAppNewName = commonappnewname
          @ProjectId = projectid
          @Type = type
          @NextflowVersion = nextflowversion
          @Internal = internal
        end

        def deserialize(params)
          @CommonAppUuid = params['CommonAppUuid']
          @CommonAppNewName = params['CommonAppNewName']
          @ProjectId = params['ProjectId']
          @Type = params['Type']
          @NextflowVersion = params['NextflowVersion']
          @Internal = params['Internal']
        end
      end

      # ImportCommonApplication返回参数结构体
      class ImportCommonApplicationResponse < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApplicationId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApplicationId, :RequestId

        def initialize(applicationid=nil, requestid=nil)
          @ApplicationId = applicationid
          @RequestId = requestid
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @RequestId = params['RequestId']
        end
      end

      # ImportTableFile请求参数结构体
      class ImportTableFileRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 表格关联的项目ID。
        # @type ProjectId: String
        # @param Name: 表格名称。最多支持200个字符。
        # @type Name: String
        # @param CosUri: 表格文件Cos对象路径。
        # @type CosUri: String
        # @param DataType: 表格文件中每列的数据类型，支持的类型包括：Int、Float、String、File、Boolean、Array[Int]、Array[Float]、Array[String]、Array[File]、Array[Boolean]
        # @type DataType: Array
        # @param Description: 表格描述。最多支持500个字符。
        # @type Description: String

        attr_accessor :ProjectId, :Name, :CosUri, :DataType, :Description

        def initialize(projectid=nil, name=nil, cosuri=nil, datatype=nil, description=nil)
          @ProjectId = projectid
          @Name = name
          @CosUri = cosuri
          @DataType = datatype
          @Description = description
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @Name = params['Name']
          @CosUri = params['CosUri']
          @DataType = params['DataType']
          @Description = params['Description']
        end
      end

      # ImportTableFile返回参数结构体
      class ImportTableFileResponse < TencentCloud::Common::AbstractModel
        # @param TableId: 表格ID。
        # @type TableId: String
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

      # 运行参数模板
      class InputTemplate < TencentCloud::Common::AbstractModel
        # @param Uuid: <p>唯一ID</p>
        # @type Uuid: String
        # @param InputTemplateId: <p>应用输入模板ID</p>
        # @type InputTemplateId: String
        # @param ProjectId: <p>关联项目ID</p>
        # @type ProjectId: String
        # @param ApplicationId: <p>关联应用ID</p>
        # @type ApplicationId: String
        # @param ApplicationVersionId: <p>关联应用版本</p>
        # @type ApplicationVersionId: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Creator: <p>创建人</p>
        # @type Creator: String
        # @param CreatorId: <p>创建人ID</p>
        # @type CreatorId: String

        attr_accessor :Uuid, :InputTemplateId, :ProjectId, :ApplicationId, :ApplicationVersionId, :Name, :Description, :Creator, :CreatorId

        def initialize(uuid=nil, inputtemplateid=nil, projectid=nil, applicationid=nil, applicationversionid=nil, name=nil, description=nil, creator=nil, creatorid=nil)
          @Uuid = uuid
          @InputTemplateId = inputtemplateid
          @ProjectId = projectid
          @ApplicationId = applicationid
          @ApplicationVersionId = applicationversionid
          @Name = name
          @Description = description
          @Creator = creator
          @CreatorId = creatorid
        end

        def deserialize(params)
          @Uuid = params['Uuid']
          @InputTemplateId = params['InputTemplateId']
          @ProjectId = params['ProjectId']
          @ApplicationId = params['ApplicationId']
          @ApplicationVersionId = params['ApplicationVersionId']
          @Name = params['Name']
          @Description = params['Description']
          @Creator = params['Creator']
          @CreatorId = params['CreatorId']
        end
      end

      # 资源限制范围。
      class LimitRange < TencentCloud::Common::AbstractModel
        # @param MaxCPU: 最大CPU设置
        # @type MaxCPU: String
        # @param MaxMemory: 最大内存设置（单位：Mi，Gi，Ti，M，G，T）
        # @type MaxMemory: String

        attr_accessor :MaxCPU, :MaxMemory

        def initialize(maxcpu=nil, maxmemory=nil)
          @MaxCPU = maxcpu
          @MaxMemory = maxmemory
        end

        def deserialize(params)
          @MaxCPU = params['MaxCPU']
          @MaxMemory = params['MaxMemory']
        end
      end

      # ModifyVolume请求参数结构体
      class ModifyVolumeRequest < TencentCloud::Common::AbstractModel
        # @param VolumeId: 缓存卷ID。
        # @type VolumeId: String
        # @param Name: 名称。
        # @type Name: String
        # @param Description: 描述。
        # @type Description: String

        attr_accessor :VolumeId, :Name, :Description

        def initialize(volumeid=nil, name=nil, description=nil)
          @VolumeId = volumeid
          @Name = name
          @Description = description
        end

        def deserialize(params)
          @VolumeId = params['VolumeId']
          @Name = params['Name']
          @Description = params['Description']
        end
      end

      # ModifyVolume返回参数结构体
      class ModifyVolumeResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # Nextflow选项。
      class NFOption < TencentCloud::Common::AbstractModel
        # @param Config: Config。
        # @type Config: String
        # @param Profile: Profile。
        # @type Profile: String
        # @param Report: Report。
        # @type Report: Boolean
        # @param Resume: Resume。
        # @type Resume: Boolean
        # @param NFVersion: Nextflow引擎版本，取值范围：
        # - 22.10.7
        # - 23.10.1
        # @type NFVersion: String
        # @param LaunchDir: 启动路径。可填写指定缓存卷内的绝对路径，nextflow run 命令将在此路径执行。当WorkDir为COS路径时必填；当WorkDir为缓存卷路径时选填，不填默认使用WorkDir作为LaunchDir。
        # @type LaunchDir: String

        attr_accessor :Config, :Profile, :Report, :Resume, :NFVersion, :LaunchDir

        def initialize(config=nil, profile=nil, report=nil, resume=nil, nfversion=nil, launchdir=nil)
          @Config = config
          @Profile = profile
          @Report = report
          @Resume = resume
          @NFVersion = nfversion
          @LaunchDir = launchdir
        end

        def deserialize(params)
          @Config = params['Config']
          @Profile = params['Profile']
          @Report = params['Report']
          @Resume = params['Resume']
          @NFVersion = params['NFVersion']
          @LaunchDir = params['LaunchDir']
        end
      end

      # Nextflow工作流引擎设置
      class NextflowConfig < TencentCloud::Common::AbstractModel
        # @param ExecutorQueueSize: 工作流任务并发数
        # @type ExecutorQueueSize: Integer

        attr_accessor :ExecutorQueueSize

        def initialize(executorqueuesize=nil)
          @ExecutorQueueSize = executorqueuesize
        end

        def deserialize(params)
          @ExecutorQueueSize = params['ExecutorQueueSize']
        end
      end

      # 通知类型
      class NotificationType < TencentCloud::Common::AbstractModel
        # @param StationMessage: 腾讯健康组学平台站点信息。
        # @type StationMessage: Boolean
        # @param Email: 邮箱列表。
        # @type Email: Array
        # @param CurrentUserEmail: 当前用户邮箱。
        # @type CurrentUserEmail: Boolean

        attr_accessor :StationMessage, :Email, :CurrentUserEmail

        def initialize(stationmessage=nil, email=nil, currentuseremail=nil)
          @StationMessage = stationmessage
          @Email = email
          @CurrentUserEmail = currentuseremail
        end

        def deserialize(params)
          @StationMessage = params['StationMessage']
          @Email = params['Email']
          @CurrentUserEmail = params['CurrentUserEmail']
        end
      end

      # 项目信息
      class Project < TencentCloud::Common::AbstractModel
        # @param ProjectId: <p>项目ID</p>
        # @type ProjectId: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Creator: <p>创建人</p>
        # @type Creator: String
        # @param IsDefault: <p>是否默认项目</p>
        # @type IsDefault: Boolean

        attr_accessor :ProjectId, :Name, :Description, :Region, :CreateTime, :UpdateTime, :Creator, :IsDefault

        def initialize(projectid=nil, name=nil, description=nil, region=nil, createtime=nil, updatetime=nil, creator=nil, isdefault=nil)
          @ProjectId = projectid
          @Name = name
          @Description = description
          @Region = region
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Creator = creator
          @IsDefault = isdefault
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @Name = params['Name']
          @Description = params['Description']
          @Region = params['Region']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Creator = params['Creator']
          @IsDefault = params['IsDefault']
        end
      end

      # 公共应用。
      class PublicApplication < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用ID。</p>
        # @type ApplicationId: String
        # @param Name: <p>名称。</p>
        # @type Name: String
        # @param Type: <p>类型。</p>
        # @type Type: String
        # @param AppGroupType: <p>应用标记</p><p>枚举值：</p><ul><li>SUB_APP： 子应用</li><li>APP_COLLECTION： 合集</li><li>STANDALONE_APP： 独立应用</li></ul>
        # @type AppGroupType: String
        # @param NextflowVersion: <p>Nextflow版本</p>
        # @type NextflowVersion: Array
        # @param AppTags: <p>应用分类</p>
        # @type AppTags: Array
        # @param AppId: <p>应用标识</p>
        # @type AppId: String

        attr_accessor :ApplicationId, :Name, :Type, :AppGroupType, :NextflowVersion, :AppTags, :AppId

        def initialize(applicationid=nil, name=nil, type=nil, appgrouptype=nil, nextflowversion=nil, apptags=nil, appid=nil)
          @ApplicationId = applicationid
          @Name = name
          @Type = type
          @AppGroupType = appgrouptype
          @NextflowVersion = nextflowversion
          @AppTags = apptags
          @AppId = appid
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @Name = params['Name']
          @Type = params['Type']
          @AppGroupType = params['AppGroupType']
          @NextflowVersion = params['NextflowVersion']
          unless params['AppTags'].nil?
            @AppTags = []
            params['AppTags'].each do |i|
              toolrepotag_tmp = ToolRepoTag.new
              toolrepotag_tmp.deserialize(i)
              @AppTags << toolrepotag_tmp
            end
          end
          @AppId = params['AppId']
        end
      end

      # RebootHPCNodes请求参数结构体
      class RebootHPCNodesRequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>集群Id</p>
        # @type ClusterId: String
        # @param NodeIds: <p>节点Id，例如ins-d1fc42ss</p>
        # @type NodeIds: Array
        # @param StopType: <p>重启的关机类型。</p><p>枚举值：</p><ul><li>SOFT： 软关机</li><li>HARD： 硬关机</li><li>SOFT_FIRST： 优先软关机，失败再执行硬关机</li></ul><p>默认值：SOFT</p>
        # @type StopType: String

        attr_accessor :ClusterId, :NodeIds, :StopType

        def initialize(clusterid=nil, nodeids=nil, stoptype=nil)
          @ClusterId = clusterid
          @NodeIds = nodeids
          @StopType = stoptype
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @NodeIds = params['NodeIds']
          @StopType = params['StopType']
        end
      end

      # RebootHPCNodes返回参数结构体
      class RebootHPCNodesResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 云资源ID。
      class ResourceIds < TencentCloud::Common::AbstractModel
        # @param VPCId: 私有网络ID。
        # @type VPCId: String
        # @param SubnetId: 子网ID。
        # @type SubnetId: String
        # @param SecurityGroupId: 安全组ID。
        # @type SecurityGroupId: String
        # @param TDSQLCId: TDSQL-C Mysql版数据库ID。
        # @type TDSQLCId: String
        # @param CFSId: 文件存储ID。
        # @type CFSId: String
        # @param CFSStorageType: 文件存储类型：取值范围：
        # - SD：通用标准型
        # - HP：通用性能型
        # - TB：turbo标准型
        # - TP：turbo性能型
        # @type CFSStorageType: String
        # @param CVMId: 云服务器ID。
        # @type CVMId: String
        # @param EKSId: 弹性容器集群ID。
        # @type EKSId: String
        # @param TKEId: TKE容器集群ID。
        # @type TKEId: String
        # @param TKESystemNodePoolId: TKE系统节点池ID。
        # @type TKESystemNodePoolId: String

        attr_accessor :VPCId, :SubnetId, :SecurityGroupId, :TDSQLCId, :CFSId, :CFSStorageType, :CVMId, :EKSId, :TKEId, :TKESystemNodePoolId

        def initialize(vpcid=nil, subnetid=nil, securitygroupid=nil, tdsqlcid=nil, cfsid=nil, cfsstoragetype=nil, cvmid=nil, eksid=nil, tkeid=nil, tkesystemnodepoolid=nil)
          @VPCId = vpcid
          @SubnetId = subnetid
          @SecurityGroupId = securitygroupid
          @TDSQLCId = tdsqlcid
          @CFSId = cfsid
          @CFSStorageType = cfsstoragetype
          @CVMId = cvmid
          @EKSId = eksid
          @TKEId = tkeid
          @TKESystemNodePoolId = tkesystemnodepoolid
        end

        def deserialize(params)
          @VPCId = params['VPCId']
          @SubnetId = params['SubnetId']
          @SecurityGroupId = params['SecurityGroupId']
          @TDSQLCId = params['TDSQLCId']
          @CFSId = params['CFSId']
          @CFSStorageType = params['CFSStorageType']
          @CVMId = params['CVMId']
          @EKSId = params['EKSId']
          @TKEId = params['TKEId']
          @TKESystemNodePoolId = params['TKESystemNodePoolId']
        end
      end

      # 资源配额。
      class ResourceQuota < TencentCloud::Common::AbstractModel
        # @param CPULimit: CPU Limit设置。
        # @type CPULimit: String
        # @param MemoryLimit: 内存Limit设置（单位：Mi，Gi，Ti，M，G，T）
        # @type MemoryLimit: String
        # @param Pods: Pods数量设置
        # @type Pods: String

        attr_accessor :CPULimit, :MemoryLimit, :Pods

        def initialize(cpulimit=nil, memorylimit=nil, pods=nil)
          @CPULimit = cpulimit
          @MemoryLimit = memorylimit
          @Pods = pods
        end

        def deserialize(params)
          @CPULimit = params['CPULimit']
          @MemoryLimit = params['MemoryLimit']
          @Pods = params['Pods']
        end
      end

      # RetryRuns请求参数结构体
      class RetryRunsRequest < TencentCloud::Common::AbstractModel
        # @param ProjectId: 项目ID。（不填使用指定地域下的默认项目）
        # @type ProjectId: String
        # @param RunGroupId: 需要重试的任务批次ID。
        # @type RunGroupId: String
        # @param RunUuids: 需要重试的任务UUID。
        # @type RunUuids: Array
        # @param WDLOption: WDL运行选项，不填使用被重试的任务批次运行选项。
        # @type WDLOption: :class:`Tencentcloud::Omics.v20221128.models.RunOption`
        # @param NFOption: Nextflow运行选项，不填使用被重试的任务批次运行选项。
        # @type NFOption: :class:`Tencentcloud::Omics.v20221128.models.NFOption`

        attr_accessor :ProjectId, :RunGroupId, :RunUuids, :WDLOption, :NFOption

        def initialize(projectid=nil, rungroupid=nil, runuuids=nil, wdloption=nil, nfoption=nil)
          @ProjectId = projectid
          @RunGroupId = rungroupid
          @RunUuids = runuuids
          @WDLOption = wdloption
          @NFOption = nfoption
        end

        def deserialize(params)
          @ProjectId = params['ProjectId']
          @RunGroupId = params['RunGroupId']
          @RunUuids = params['RunUuids']
          unless params['WDLOption'].nil?
            @WDLOption = RunOption.new
            @WDLOption.deserialize(params['WDLOption'])
          end
          unless params['NFOption'].nil?
            @NFOption = NFOption.new
            @NFOption.deserialize(params['NFOption'])
          end
        end
      end

      # RetryRuns返回参数结构体
      class RetryRunsResponse < TencentCloud::Common::AbstractModel
        # @param RunGroupId: 新的任务批次ID。
        # @type RunGroupId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RunGroupId, :RequestId

        def initialize(rungroupid=nil, requestid=nil)
          @RunGroupId = rungroupid
          @RequestId = requestid
        end

        def deserialize(params)
          @RunGroupId = params['RunGroupId']
          @RequestId = params['RequestId']
        end
      end

      # 任务。
      class Run < TencentCloud::Common::AbstractModel
        # @param RunUuid: 任务UUID。
        # @type RunUuid: String
        # @param ProjectId: 项目ID。
        # @type ProjectId: String
        # @param ApplicationId: 应用ID。
        # @type ApplicationId: String
        # @param RunGroupId: 任务批次ID。
        # @type RunGroupId: String
        # @param EnvironmentId: 环境ID。
        # @type EnvironmentId: String
        # @param UserDefinedId: 用户定义ID，单例运行为空。
        # @type UserDefinedId: String
        # @param TableId: 表格ID，单例运行为空。
        # @type TableId: String
        # @param TableRowUuid: 表格行UUID，单例运行为空。
        # @type TableRowUuid: String
        # @param Status: 任务状态。
        # @type Status: String
        # @param Input: 任务输入。
        # @type Input: String
        # @param Option: 运行选项。
        # @type Option: :class:`Tencentcloud::Omics.v20221128.models.RunOption`
        # @param ExecutionTime: 执行时间。
        # @type ExecutionTime: :class:`Tencentcloud::Omics.v20221128.models.ExecutionTime`
        # @param Cache: 缓存信息。
        # @type Cache: :class:`Tencentcloud::Omics.v20221128.models.CacheInfo`
        # @param ErrorMessage: 错误信息。
        # @type ErrorMessage: String
        # @param CreateTime: 创建时间。
        # @type CreateTime: String
        # @param UpdateTime: 更新时间。
        # @type UpdateTime: String

        attr_accessor :RunUuid, :ProjectId, :ApplicationId, :RunGroupId, :EnvironmentId, :UserDefinedId, :TableId, :TableRowUuid, :Status, :Input, :Option, :ExecutionTime, :Cache, :ErrorMessage, :CreateTime, :UpdateTime
        extend Gem::Deprecate
        deprecate :Option, :none, 2026, 12
        deprecate :Option=, :none, 2026, 12

        def initialize(runuuid=nil, projectid=nil, applicationid=nil, rungroupid=nil, environmentid=nil, userdefinedid=nil, tableid=nil, tablerowuuid=nil, status=nil, input=nil, option=nil, executiontime=nil, cache=nil, errormessage=nil, createtime=nil, updatetime=nil)
          @RunUuid = runuuid
          @ProjectId = projectid
          @ApplicationId = applicationid
          @RunGroupId = rungroupid
          @EnvironmentId = environmentid
          @UserDefinedId = userdefinedid
          @TableId = tableid
          @TableRowUuid = tablerowuuid
          @Status = status
          @Input = input
          @Option = option
          @ExecutionTime = executiontime
          @Cache = cache
          @ErrorMessage = errormessage
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @RunUuid = params['RunUuid']
          @ProjectId = params['ProjectId']
          @ApplicationId = params['ApplicationId']
          @RunGroupId = params['RunGroupId']
          @EnvironmentId = params['EnvironmentId']
          @UserDefinedId = params['UserDefinedId']
          @TableId = params['TableId']
          @TableRowUuid = params['TableRowUuid']
          @Status = params['Status']
          @Input = params['Input']
          unless params['Option'].nil?
            @Option = RunOption.new
            @Option.deserialize(params['Option'])
          end
          unless params['ExecutionTime'].nil?
            @ExecutionTime = ExecutionTime.new
            @ExecutionTime.deserialize(params['ExecutionTime'])
          end
          unless params['Cache'].nil?
            @Cache = CacheInfo.new
            @Cache.deserialize(params['Cache'])
          end
          @ErrorMessage = params['ErrorMessage']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # RunApplication请求参数结构体
      class RunApplicationRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationId: 应用ID。
        # @type ApplicationId: String
        # @param Name: 任务批次名称。
        # @type Name: String
        # @param EnvironmentId: 投递环境ID。
        # @type EnvironmentId: String
        # @param ProjectId: 项目ID。（不填使用指定地域下的默认项目）
        # @type ProjectId: String
        # @param Description: 任务批次描述。
        # @type Description: String
        # @param InputCosUri: 任务输入COS地址。（InputBase64和InputCosUri必选其一）
        # @type InputCosUri: String
        # @param InputBase64: 任务输入JSON。需要进行base64编码。（InputBase64和InputCosUri必选其一）
        # @type InputBase64: String
        # @param TableId: 批量投递表格ID，不填表示单例投递。
        # @type TableId: String
        # @param TableRowUuids: 批量投递表格行UUID。不填表示表格全部行。
        # @type TableRowUuids: Array
        # @param CacheClearDelay: 任务缓存清理时间（小时）。不填或0表示不清理。
        # @type CacheClearDelay: Integer
        # @param ApplicationVersionId: 应用版本ID。不填表示使用当前最新版本。
        # @type ApplicationVersionId: String
        # @param Option: WDL运行选项。
        # @type Option: :class:`Tencentcloud::Omics.v20221128.models.RunOption`
        # @param NFOption: Nextflow运行选项。
        # @type NFOption: :class:`Tencentcloud::Omics.v20221128.models.NFOption`
        # @param WorkDir: 工作目录，当前仅支持Nextflow。可填写指定缓存卷内的绝对路径或者COS路径，不填使用默认缓存卷内的默认路径。如果使用COS路径，NFOption中LaunchDir需填写指定缓存卷内的绝对路径作为启动路径。
        # @type WorkDir: String
        # @param AccessMode: 访问模式，不填默认私有。取值范围
        # - PRIVATE：私有应用
        # - PUBLIC：公共应用
        # @type AccessMode: String
        # @param VolumeIds: 缓存卷ID，不填使用默认缓存卷，暂时仅支持Nextflow。
        # @type VolumeIds: Array
        # @param ResultNotification: 是否开启结果通知。
        # @type ResultNotification: Boolean
        # @param TimeoutNotification: 是否开启超时通知。
        # @type TimeoutNotification: Boolean
        # @param TimeoutNotificationMinutes: 任务超时通知时间（单位：分钟），支持5到2880分钟。
        # @type TimeoutNotificationMinutes: Integer
        # @param EmailForNotification: 接受通知邮件地址列表。
        # @type EmailForNotification: Array

        attr_accessor :ApplicationId, :Name, :EnvironmentId, :ProjectId, :Description, :InputCosUri, :InputBase64, :TableId, :TableRowUuids, :CacheClearDelay, :ApplicationVersionId, :Option, :NFOption, :WorkDir, :AccessMode, :VolumeIds, :ResultNotification, :TimeoutNotification, :TimeoutNotificationMinutes, :EmailForNotification

        def initialize(applicationid=nil, name=nil, environmentid=nil, projectid=nil, description=nil, inputcosuri=nil, inputbase64=nil, tableid=nil, tablerowuuids=nil, cachecleardelay=nil, applicationversionid=nil, option=nil, nfoption=nil, workdir=nil, accessmode=nil, volumeids=nil, resultnotification=nil, timeoutnotification=nil, timeoutnotificationminutes=nil, emailfornotification=nil)
          @ApplicationId = applicationid
          @Name = name
          @EnvironmentId = environmentid
          @ProjectId = projectid
          @Description = description
          @InputCosUri = inputcosuri
          @InputBase64 = inputbase64
          @TableId = tableid
          @TableRowUuids = tablerowuuids
          @CacheClearDelay = cachecleardelay
          @ApplicationVersionId = applicationversionid
          @Option = option
          @NFOption = nfoption
          @WorkDir = workdir
          @AccessMode = accessmode
          @VolumeIds = volumeids
          @ResultNotification = resultnotification
          @TimeoutNotification = timeoutnotification
          @TimeoutNotificationMinutes = timeoutnotificationminutes
          @EmailForNotification = emailfornotification
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @Name = params['Name']
          @EnvironmentId = params['EnvironmentId']
          @ProjectId = params['ProjectId']
          @Description = params['Description']
          @InputCosUri = params['InputCosUri']
          @InputBase64 = params['InputBase64']
          @TableId = params['TableId']
          @TableRowUuids = params['TableRowUuids']
          @CacheClearDelay = params['CacheClearDelay']
          @ApplicationVersionId = params['ApplicationVersionId']
          unless params['Option'].nil?
            @Option = RunOption.new
            @Option.deserialize(params['Option'])
          end
          unless params['NFOption'].nil?
            @NFOption = NFOption.new
            @NFOption.deserialize(params['NFOption'])
          end
          @WorkDir = params['WorkDir']
          @AccessMode = params['AccessMode']
          @VolumeIds = params['VolumeIds']
          @ResultNotification = params['ResultNotification']
          @TimeoutNotification = params['TimeoutNotification']
          @TimeoutNotificationMinutes = params['TimeoutNotificationMinutes']
          @EmailForNotification = params['EmailForNotification']
        end
      end

      # RunApplication返回参数结构体
      class RunApplicationResponse < TencentCloud::Common::AbstractModel
        # @param RunGroupId: 任务批次ID。
        # @type RunGroupId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RunGroupId, :RequestId

        def initialize(rungroupid=nil, requestid=nil)
          @RunGroupId = rungroupid
          @RequestId = requestid
        end

        def deserialize(params)
          @RunGroupId = params['RunGroupId']
          @RequestId = params['RequestId']
        end
      end

      # 运行限制
      class RunConstraints < TencentCloud::Common::AbstractModel
        # @param NextflowVersion: <p>运行时可选的Nextflow版本</p>
        # @type NextflowVersion: Array

        attr_accessor :NextflowVersion

        def initialize(nextflowversion=nil)
          @NextflowVersion = nextflowversion
        end

        def deserialize(params)
          @NextflowVersion = params['NextflowVersion']
        end
      end

      # 任务。
      class RunGroup < TencentCloud::Common::AbstractModel
        # @param RunGroupId: 任务批次ID。
        # @type RunGroupId: String
        # @param ProjectId: 项目ID。
        # @type ProjectId: String
        # @param ProjectName: 项目名称。
        # @type ProjectName: String
        # @param ApplicationId: 应用ID。
        # @type ApplicationId: String
        # @param ApplicationName: 应用名称。
        # @type ApplicationName: String
        # @param ApplicationType: 应用类型。
        # @type ApplicationType: String
        # @param ApplicationVersion: 应用版本。
        # @type ApplicationVersion: :class:`Tencentcloud::Omics.v20221128.models.ApplicationVersion`
        # @param AccessMode: 应用访问类型：
        # - PRIVATE 私有应用
        # - PUBLIC 公共应用
        # @type AccessMode: String
        # @param EnvironmentId: 环境ID。
        # @type EnvironmentId: String
        # @param EnvironmentName: 环境名称。
        # @type EnvironmentName: String
        # @param TableId: 表格ID，单例运行为空。
        # @type TableId: String
        # @param Name: 任务名称。
        # @type Name: String
        # @param Description: 任务描述。
        # @type Description: String
        # @param Status: 任务状态。
        # @type Status: String
        # @param Type: 任务批次类型 ：
        # - WDL
        # - NEXTFLOW
        # @type Type: String
        # @param WorkDir: 工作目录。
        # @type WorkDir: String
        # @param Input: 任务输入。
        # @type Input: String
        # @param InputType: 任务输入类型：
        # - JSON: 导入JSON
        # - MANUAL: 手动输入
        # - COS: COS文件
        # @type InputType: String
        # @param InputCosUri: 输入COS地址。
        # @type InputCosUri: String
        # @param InputTemplateId: 输入模板ID。
        # @type InputTemplateId: String
        # @param Option: WDL运行选项。
        # @type Option: :class:`Tencentcloud::Omics.v20221128.models.RunOption`
        # @param NFOption: Nextflow运行选项。
        # @type NFOption: :class:`Tencentcloud::Omics.v20221128.models.NFOption`
        # @param Volumes: 使用的缓存卷。
        # @type Volumes: Array
        # @param TotalRun: 任务总数量。
        # @type TotalRun: Integer
        # @param RunStatusCounts: 各状态任务的数量。
        # @type RunStatusCounts: Array
        # @param ExecutionTime: 执行时间。
        # @type ExecutionTime: :class:`Tencentcloud::Omics.v20221128.models.ExecutionTime`
        # @param ErrorMessage: 错误信息。
        # @type ErrorMessage: String
        # @param Notification: 任务批次通知。
        # @type Notification: :class:`Tencentcloud::Omics.v20221128.models.RunGroupNotification`
        # @param CreateTime: 创建时间。
        # @type CreateTime: String
        # @param UpdateTime: 更新时间。
        # @type UpdateTime: String
        # @param Creator: 创建者。
        # @type Creator: String
        # @param CreatorId: 创建者ID。
        # @type CreatorId: String
        # @param ResultNotify: 运行结果通知方式。
        # @type ResultNotify: String

        attr_accessor :RunGroupId, :ProjectId, :ProjectName, :ApplicationId, :ApplicationName, :ApplicationType, :ApplicationVersion, :AccessMode, :EnvironmentId, :EnvironmentName, :TableId, :Name, :Description, :Status, :Type, :WorkDir, :Input, :InputType, :InputCosUri, :InputTemplateId, :Option, :NFOption, :Volumes, :TotalRun, :RunStatusCounts, :ExecutionTime, :ErrorMessage, :Notification, :CreateTime, :UpdateTime, :Creator, :CreatorId, :ResultNotify

        def initialize(rungroupid=nil, projectid=nil, projectname=nil, applicationid=nil, applicationname=nil, applicationtype=nil, applicationversion=nil, accessmode=nil, environmentid=nil, environmentname=nil, tableid=nil, name=nil, description=nil, status=nil, type=nil, workdir=nil, input=nil, inputtype=nil, inputcosuri=nil, inputtemplateid=nil, option=nil, nfoption=nil, volumes=nil, totalrun=nil, runstatuscounts=nil, executiontime=nil, errormessage=nil, notification=nil, createtime=nil, updatetime=nil, creator=nil, creatorid=nil, resultnotify=nil)
          @RunGroupId = rungroupid
          @ProjectId = projectid
          @ProjectName = projectname
          @ApplicationId = applicationid
          @ApplicationName = applicationname
          @ApplicationType = applicationtype
          @ApplicationVersion = applicationversion
          @AccessMode = accessmode
          @EnvironmentId = environmentid
          @EnvironmentName = environmentname
          @TableId = tableid
          @Name = name
          @Description = description
          @Status = status
          @Type = type
          @WorkDir = workdir
          @Input = input
          @InputType = inputtype
          @InputCosUri = inputcosuri
          @InputTemplateId = inputtemplateid
          @Option = option
          @NFOption = nfoption
          @Volumes = volumes
          @TotalRun = totalrun
          @RunStatusCounts = runstatuscounts
          @ExecutionTime = executiontime
          @ErrorMessage = errormessage
          @Notification = notification
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Creator = creator
          @CreatorId = creatorid
          @ResultNotify = resultnotify
        end

        def deserialize(params)
          @RunGroupId = params['RunGroupId']
          @ProjectId = params['ProjectId']
          @ProjectName = params['ProjectName']
          @ApplicationId = params['ApplicationId']
          @ApplicationName = params['ApplicationName']
          @ApplicationType = params['ApplicationType']
          unless params['ApplicationVersion'].nil?
            @ApplicationVersion = ApplicationVersion.new
            @ApplicationVersion.deserialize(params['ApplicationVersion'])
          end
          @AccessMode = params['AccessMode']
          @EnvironmentId = params['EnvironmentId']
          @EnvironmentName = params['EnvironmentName']
          @TableId = params['TableId']
          @Name = params['Name']
          @Description = params['Description']
          @Status = params['Status']
          @Type = params['Type']
          @WorkDir = params['WorkDir']
          @Input = params['Input']
          @InputType = params['InputType']
          @InputCosUri = params['InputCosUri']
          @InputTemplateId = params['InputTemplateId']
          unless params['Option'].nil?
            @Option = RunOption.new
            @Option.deserialize(params['Option'])
          end
          unless params['NFOption'].nil?
            @NFOption = NFOption.new
            @NFOption.deserialize(params['NFOption'])
          end
          unless params['Volumes'].nil?
            @Volumes = []
            params['Volumes'].each do |i|
              volumeinfo_tmp = VolumeInfo.new
              volumeinfo_tmp.deserialize(i)
              @Volumes << volumeinfo_tmp
            end
          end
          @TotalRun = params['TotalRun']
          unless params['RunStatusCounts'].nil?
            @RunStatusCounts = []
            params['RunStatusCounts'].each do |i|
              runstatuscount_tmp = RunStatusCount.new
              runstatuscount_tmp.deserialize(i)
              @RunStatusCounts << runstatuscount_tmp
            end
          end
          unless params['ExecutionTime'].nil?
            @ExecutionTime = ExecutionTime.new
            @ExecutionTime.deserialize(params['ExecutionTime'])
          end
          @ErrorMessage = params['ErrorMessage']
          unless params['Notification'].nil?
            @Notification = RunGroupNotification.new
            @Notification.deserialize(params['Notification'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Creator = params['Creator']
          @CreatorId = params['CreatorId']
          @ResultNotify = params['ResultNotify']
        end
      end

      # 任务批次通知。
      class RunGroupNotification < TencentCloud::Common::AbstractModel
        # @param ResultNotification: 结果通知。
        # @type ResultNotification: :class:`Tencentcloud::Omics.v20221128.models.RunGroupResultNotification`
        # @param TimeoutNotification: 超时通知。
        # @type TimeoutNotification: :class:`Tencentcloud::Omics.v20221128.models.RunGroupTimeoutNotification`

        attr_accessor :ResultNotification, :TimeoutNotification

        def initialize(resultnotification=nil, timeoutnotification=nil)
          @ResultNotification = resultnotification
          @TimeoutNotification = timeoutnotification
        end

        def deserialize(params)
          unless params['ResultNotification'].nil?
            @ResultNotification = RunGroupResultNotification.new
            @ResultNotification.deserialize(params['ResultNotification'])
          end
          unless params['TimeoutNotification'].nil?
            @TimeoutNotification = RunGroupTimeoutNotification.new
            @TimeoutNotification.deserialize(params['TimeoutNotification'])
          end
        end
      end

      # 任务批次结果通知
      class RunGroupResultNotification < TencentCloud::Common::AbstractModel
        # @param NotificationType: 通知类型。
        # @type NotificationType: :class:`Tencentcloud::Omics.v20221128.models.NotificationType`

        attr_accessor :NotificationType

        def initialize(notificationtype=nil)
          @NotificationType = notificationtype
        end

        def deserialize(params)
          unless params['NotificationType'].nil?
            @NotificationType = NotificationType.new
            @NotificationType.deserialize(params['NotificationType'])
          end
        end
      end

      # 任务批次超时通知。
      class RunGroupTimeoutNotification < TencentCloud::Common::AbstractModel
        # @param TimeoutMinutes: 任务批次超时时间，单位分钟。
        # @type TimeoutMinutes: Integer
        # @param NotificationType: 通知类型。
        # @type NotificationType: :class:`Tencentcloud::Omics.v20221128.models.NotificationType`

        attr_accessor :TimeoutMinutes, :NotificationType

        def initialize(timeoutminutes=nil, notificationtype=nil)
          @TimeoutMinutes = timeoutminutes
          @NotificationType = notificationtype
        end

        def deserialize(params)
          @TimeoutMinutes = params['TimeoutMinutes']
          unless params['NotificationType'].nil?
            @NotificationType = NotificationType.new
            @NotificationType.deserialize(params['NotificationType'])
          end
        end
      end

      # 任务作业详情。
      class RunMetadata < TencentCloud::Common::AbstractModel
        # @param RunType: 任务类型。
        # @type RunType: String
        # @param RunId: 任务ID。
        # @type RunId: String
        # @param ParentId: 父层ID。
        # @type ParentId: String
        # @param JobId: 作业ID。
        # @type JobId: String
        # @param CallName: 作业名称。
        # @type CallName: String
        # @param ScatterIndex: Scatter索引。
        # @type ScatterIndex: String
        # @param Input: 输入。
        # @type Input: String
        # @param Output: 输出。
        # @type Output: String
        # @param Status: 状态
        # @type Status: String
        # @param ErrorMessage: 错误信息。
        # @type ErrorMessage: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param SubmitTime: 提交时间。
        # @type SubmitTime: String
        # @param EndTime: 结束时间。
        # @type EndTime: String
        # @param Command: 命令行。
        # @type Command: String
        # @param Runtime: 运行时。
        # @type Runtime: String
        # @param Preprocess: 预处理。
        # @type Preprocess: Boolean
        # @param PostProcess: 后处理。
        # @type PostProcess: Boolean
        # @param CallCached: Cache命中
        # @type CallCached: Boolean
        # @param WorkDir: 工作目录。
        # @type WorkDir: String
        # @param Stdout: 标准输出。
        # @type Stdout: String
        # @param Stderr: 错误输出。
        # @type Stderr: String
        # @param Meta: 其他信息。
        # @type Meta: String

        attr_accessor :RunType, :RunId, :ParentId, :JobId, :CallName, :ScatterIndex, :Input, :Output, :Status, :ErrorMessage, :StartTime, :SubmitTime, :EndTime, :Command, :Runtime, :Preprocess, :PostProcess, :CallCached, :WorkDir, :Stdout, :Stderr, :Meta

        def initialize(runtype=nil, runid=nil, parentid=nil, jobid=nil, callname=nil, scatterindex=nil, input=nil, output=nil, status=nil, errormessage=nil, starttime=nil, submittime=nil, endtime=nil, command=nil, runtime=nil, preprocess=nil, postprocess=nil, callcached=nil, workdir=nil, stdout=nil, stderr=nil, meta=nil)
          @RunType = runtype
          @RunId = runid
          @ParentId = parentid
          @JobId = jobid
          @CallName = callname
          @ScatterIndex = scatterindex
          @Input = input
          @Output = output
          @Status = status
          @ErrorMessage = errormessage
          @StartTime = starttime
          @SubmitTime = submittime
          @EndTime = endtime
          @Command = command
          @Runtime = runtime
          @Preprocess = preprocess
          @PostProcess = postprocess
          @CallCached = callcached
          @WorkDir = workdir
          @Stdout = stdout
          @Stderr = stderr
          @Meta = meta
        end

        def deserialize(params)
          @RunType = params['RunType']
          @RunId = params['RunId']
          @ParentId = params['ParentId']
          @JobId = params['JobId']
          @CallName = params['CallName']
          @ScatterIndex = params['ScatterIndex']
          @Input = params['Input']
          @Output = params['Output']
          @Status = params['Status']
          @ErrorMessage = params['ErrorMessage']
          @StartTime = params['StartTime']
          @SubmitTime = params['SubmitTime']
          @EndTime = params['EndTime']
          @Command = params['Command']
          @Runtime = params['Runtime']
          @Preprocess = params['Preprocess']
          @PostProcess = params['PostProcess']
          @CallCached = params['CallCached']
          @WorkDir = params['WorkDir']
          @Stdout = params['Stdout']
          @Stderr = params['Stderr']
          @Meta = params['Meta']
        end
      end

      # 运行应用选项。
      class RunOption < TencentCloud::Common::AbstractModel
        # @param FailureMode: 运行失败模式，取值范围：
        # - ContinueWhilePossible
        # - NoNewCalls
        # @type FailureMode: String
        # @param UseCallCache: 是否使用Call-Caching功能。
        # @type UseCallCache: Boolean
        # @param UseErrorOnHold: 是否使用错误挂起功能。
        # @type UseErrorOnHold: Boolean
        # @param FinalWorkflowOutputsDir: 输出归档COS路径。
        # @type FinalWorkflowOutputsDir: String
        # @param UseRelativeOutputPaths: 是否使用相对目录归档输出。
        # @type UseRelativeOutputPaths: Boolean
        # @param AddRunInfoToOutputDir: 是否添加运行信息到输出目录中
        # @type AddRunInfoToOutputDir: Boolean

        attr_accessor :FailureMode, :UseCallCache, :UseErrorOnHold, :FinalWorkflowOutputsDir, :UseRelativeOutputPaths, :AddRunInfoToOutputDir

        def initialize(failuremode=nil, usecallcache=nil, useerroronhold=nil, finalworkflowoutputsdir=nil, userelativeoutputpaths=nil, addruninfotooutputdir=nil)
          @FailureMode = failuremode
          @UseCallCache = usecallcache
          @UseErrorOnHold = useerroronhold
          @FinalWorkflowOutputsDir = finalworkflowoutputsdir
          @UseRelativeOutputPaths = userelativeoutputpaths
          @AddRunInfoToOutputDir = addruninfotooutputdir
        end

        def deserialize(params)
          @FailureMode = params['FailureMode']
          @UseCallCache = params['UseCallCache']
          @UseErrorOnHold = params['UseErrorOnHold']
          @FinalWorkflowOutputsDir = params['FinalWorkflowOutputsDir']
          @UseRelativeOutputPaths = params['UseRelativeOutputPaths']
          @AddRunInfoToOutputDir = params['AddRunInfoToOutputDir']
        end
      end

      # 任务运行状态。
      class RunStatusCount < TencentCloud::Common::AbstractModel
        # @param Status: 状态。
        # @type Status: String
        # @param Count: 数量。
        # @type Count: Integer

        attr_accessor :Status, :Count

        def initialize(status=nil, count=nil)
          @Status = status
          @Count = count
        end

        def deserialize(params)
          @Status = params['Status']
          @Count = params['Count']
        end
      end

      # RunWorkflow请求参数结构体
      class RunWorkflowRequest < TencentCloud::Common::AbstractModel
        # @param Name: 任务批次名称。
        # @type Name: String
        # @param EnvironmentId: 投递环境ID。
        # @type EnvironmentId: String
        # @param GitSource: 工作流Git仓库信息。
        # @type GitSource: :class:`Tencentcloud::Omics.v20221128.models.GitInfo`
        # @param Type: 工作流类型。

        # 支持类型：
        # - NEXTFLOW
        # @type Type: String
        # @param NFOption: Nextflow选项。
        # @type NFOption: :class:`Tencentcloud::Omics.v20221128.models.NFOption`
        # @param ProjectId: 项目ID。
        # （不填使用指定地域下的默认项目）
        # @type ProjectId: String
        # @param Description: 任务批次描述。
        # @type Description: String
        # @param InputBase64: 任务输入JSON。需要进行base64编码。
        # （InputBase64和InputCosUri必选其一）
        # @type InputBase64: String
        # @param InputCosUri: 任务输入COS地址。
        # （InputBase64和InputCosUri必选其一）
        # @type InputCosUri: String
        # @param CacheClearDelay: 任务缓存清理时间（小时）。不填或0表示不清理。
        # @type CacheClearDelay: Integer
        # @param WorkDir: 工作目录，可填写指定缓存卷内的绝对路径，不填使用默认缓存卷内的默认路径，暂时仅支持Nextflow。
        # @type WorkDir: String
        # @param VolumeIds: 缓存卷ID，不填使用默认缓存卷，暂时仅支持Nextflow。
        # @type VolumeIds: Array
        # @param Entrypoint: 工作流入口文件，不填使用默认入口文件。
        # @type Entrypoint: String

        attr_accessor :Name, :EnvironmentId, :GitSource, :Type, :NFOption, :ProjectId, :Description, :InputBase64, :InputCosUri, :CacheClearDelay, :WorkDir, :VolumeIds, :Entrypoint

        def initialize(name=nil, environmentid=nil, gitsource=nil, type=nil, nfoption=nil, projectid=nil, description=nil, inputbase64=nil, inputcosuri=nil, cachecleardelay=nil, workdir=nil, volumeids=nil, entrypoint=nil)
          @Name = name
          @EnvironmentId = environmentid
          @GitSource = gitsource
          @Type = type
          @NFOption = nfoption
          @ProjectId = projectid
          @Description = description
          @InputBase64 = inputbase64
          @InputCosUri = inputcosuri
          @CacheClearDelay = cachecleardelay
          @WorkDir = workdir
          @VolumeIds = volumeids
          @Entrypoint = entrypoint
        end

        def deserialize(params)
          @Name = params['Name']
          @EnvironmentId = params['EnvironmentId']
          unless params['GitSource'].nil?
            @GitSource = GitInfo.new
            @GitSource.deserialize(params['GitSource'])
          end
          @Type = params['Type']
          unless params['NFOption'].nil?
            @NFOption = NFOption.new
            @NFOption.deserialize(params['NFOption'])
          end
          @ProjectId = params['ProjectId']
          @Description = params['Description']
          @InputBase64 = params['InputBase64']
          @InputCosUri = params['InputCosUri']
          @CacheClearDelay = params['CacheClearDelay']
          @WorkDir = params['WorkDir']
          @VolumeIds = params['VolumeIds']
          @Entrypoint = params['Entrypoint']
        end
      end

      # RunWorkflow返回参数结构体
      class RunWorkflowResponse < TencentCloud::Common::AbstractModel
        # @param RunGroupId: 任务批次ID。
        # @type RunGroupId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RunGroupId, :RequestId

        def initialize(rungroupid=nil, requestid=nil)
          @RunGroupId = rungroupid
          @RequestId = requestid
        end

        def deserialize(params)
          @RunGroupId = params['RunGroupId']
          @RequestId = params['RequestId']
        end
      end

      # 安全组配置。
      class SecurityGroupOption < TencentCloud::Common::AbstractModel
        # @param SecurityGroupId: 安全组ID。
        # @type SecurityGroupId: String

        attr_accessor :SecurityGroupId

        def initialize(securitygroupid=nil)
          @SecurityGroupId = securitygroupid
        end

        def deserialize(params)
          @SecurityGroupId = params['SecurityGroupId']
        end
      end

      # 文件存储配置。
      class StorageOption < TencentCloud::Common::AbstractModel
        # @param StorageType: 文件存储类型，取值范围：
        # - SD：通用标准型
        # - HP：通用性能型
        # - TB：turbo标准型
        # - TP：turbo性能型
        # @type StorageType: String
        # @param Zone: 文件存储可用区。
        # @type Zone: String
        # @param Capacity: 文件系统容量，turbo系列必填，单位为GiB。
        # - turbo标准型起售40TiB，即40960GiB；扩容步长20TiB，即20480 GiB。
        # - turbo性能型起售20TiB，即20480 GiB；扩容步长10TiB，即10240 GiB。
        # @type Capacity: Integer
        # @param EnableAutoScaleUp: 是否开启默认扩容，仅turbo类型文件存储支持
        # @type EnableAutoScaleUp: Boolean
        # @param MetaType: turbo文件系统元数据属性，basic：标准型元数据；enhanced：增强型元数据
        # @type MetaType: String

        attr_accessor :StorageType, :Zone, :Capacity, :EnableAutoScaleUp, :MetaType

        def initialize(storagetype=nil, zone=nil, capacity=nil, enableautoscaleup=nil, metatype=nil)
          @StorageType = storagetype
          @Zone = zone
          @Capacity = capacity
          @EnableAutoScaleUp = enableautoscaleup
          @MetaType = metatype
        end

        def deserialize(params)
          @StorageType = params['StorageType']
          @Zone = params['Zone']
          @Capacity = params['Capacity']
          @EnableAutoScaleUp = params['EnableAutoScaleUp']
          @MetaType = params['MetaType']
        end
      end

      # 表格。
      class Table < TencentCloud::Common::AbstractModel
        # @param TableId: 表格ID
        # @type TableId: String
        # @param ProjectId: 关联项目ID
        # @type ProjectId: String
        # @param Name: 表格名称
        # @type Name: String
        # @param Description: 表格描述
        # @type Description: String
        # @param Columns: 表格列
        # @type Columns: Array
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param Creator: 创建人
        # @type Creator: String
        # @param CreatorId: 创建人ID
        # @type CreatorId: String

        attr_accessor :TableId, :ProjectId, :Name, :Description, :Columns, :CreateTime, :Creator, :CreatorId

        def initialize(tableid=nil, projectid=nil, name=nil, description=nil, columns=nil, createtime=nil, creator=nil, creatorid=nil)
          @TableId = tableid
          @ProjectId = projectid
          @Name = name
          @Description = description
          @Columns = columns
          @CreateTime = createtime
          @Creator = creator
          @CreatorId = creatorid
        end

        def deserialize(params)
          @TableId = params['TableId']
          @ProjectId = params['ProjectId']
          @Name = params['Name']
          @Description = params['Description']
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              tablecolumn_tmp = TableColumn.new
              tablecolumn_tmp.deserialize(i)
              @Columns << tablecolumn_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @Creator = params['Creator']
          @CreatorId = params['CreatorId']
        end
      end

      # 表格列。
      class TableColumn < TencentCloud::Common::AbstractModel
        # @param Header: 列名称
        # @type Header: String
        # @param DataType: 列数据类型
        # @type DataType: String

        attr_accessor :Header, :DataType

        def initialize(header=nil, datatype=nil)
          @Header = header
          @DataType = datatype
        end

        def deserialize(params)
          @Header = params['Header']
          @DataType = params['DataType']
        end
      end

      # 表格行。
      class TableRow < TencentCloud::Common::AbstractModel
        # @param TableRowUuid: 表格行UUID。
        # @type TableRowUuid: String
        # @param Content: 表格行内容。
        # @type Content: Array

        attr_accessor :TableRowUuid, :Content

        def initialize(tablerowuuid=nil, content=nil)
          @TableRowUuid = tablerowuuid
          @Content = content
        end

        def deserialize(params)
          @TableRowUuid = params['TableRowUuid']
          @Content = params['Content']
        end
      end

      # 标签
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

      # TerminateRunGroup请求参数结构体
      class TerminateRunGroupRequest < TencentCloud::Common::AbstractModel
        # @param RunGroupId: 任务批次ID。
        # @type RunGroupId: String
        # @param ProjectId: 项目ID。
        # （不填使用指定地域下的默认项目）
        # @type ProjectId: String

        attr_accessor :RunGroupId, :ProjectId

        def initialize(rungroupid=nil, projectid=nil)
          @RunGroupId = rungroupid
          @ProjectId = projectid
        end

        def deserialize(params)
          @RunGroupId = params['RunGroupId']
          @ProjectId = params['ProjectId']
        end
      end

      # TerminateRunGroup返回参数结构体
      class TerminateRunGroupResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 应用分类标签
      class ToolRepoTag < TencentCloud::Common::AbstractModel
        # @param TagId: <p>应用分类标签ID</p>
        # @type TagId: String
        # @param TagName: <p>应用分类标签名称</p>
        # @type TagName: String

        attr_accessor :TagId, :TagName

        def initialize(tagid=nil, tagname=nil)
          @TagId = tagid
          @TagName = tagname
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagName = params['TagName']
        end
      end

      # 私有网络配置。
      class VPCOption < TencentCloud::Common::AbstractModel
        # @param VPCId: <p>私有网络ID（VPCId和VPCCIDRBlock必选其一。若使用VPCId，则使用现用私有网络；若使用VPCCIDRBlock，则创建新的私有网络）</p>
        # @type VPCId: String
        # @param SubnetId: <p>子网ID（SubnetId和SubnetZone&amp;SubnetCIDRBlock必选其一。若使用SubnetId，则使用现用子网；若使用SubnetZone&amp;SubnetCIDRBlock，则创建新的子网）</p>
        # @type SubnetId: String
        # @param SubnetZone: <p>子网可用区。</p>
        # @type SubnetZone: String
        # @param VPCCIDRBlock: <p>私有网络CIDR。</p>
        # @type VPCCIDRBlock: String
        # @param SubnetCIDRBlock: <p>子网CIDR。</p>
        # @type SubnetCIDRBlock: String

        attr_accessor :VPCId, :SubnetId, :SubnetZone, :VPCCIDRBlock, :SubnetCIDRBlock

        def initialize(vpcid=nil, subnetid=nil, subnetzone=nil, vpccidrblock=nil, subnetcidrblock=nil)
          @VPCId = vpcid
          @SubnetId = subnetid
          @SubnetZone = subnetzone
          @VPCCIDRBlock = vpccidrblock
          @SubnetCIDRBlock = subnetcidrblock
        end

        def deserialize(params)
          @VPCId = params['VPCId']
          @SubnetId = params['SubnetId']
          @SubnetZone = params['SubnetZone']
          @VPCCIDRBlock = params['VPCCIDRBlock']
          @SubnetCIDRBlock = params['SubnetCIDRBlock']
        end
      end

      # 缓存卷。
      class Volume < TencentCloud::Common::AbstractModel
        # @param VolumeId: 缓存卷ID。
        # @type VolumeId: String
        # @param Name: 名称。
        # @type Name: String
        # @param Description: 描述。
        # @type Description: String
        # @param EnvironmentId: 环境ID。
        # @type EnvironmentId: String
        # @param Type: 缓存卷类型，取值范围：
        # * SHARED：多点挂载共享存储
        # @type Type: String
        # @param Spec: 缓存卷规格，取值范围：

        # - SD：通用标准型
        # - HP：通用性能型
        # - TB：turbo标准型
        # - TP：turbo性能型
        # @type Spec: String
        # @param Capacity: 缓存卷大小（GB）。
        # @type Capacity: Integer
        # @param Usage: 缓存卷使用量（Byte）。
        # @type Usage: Integer
        # @param BandwidthLimit: 缓存卷吞吐上限（MiB/s）。
        # @type BandwidthLimit: Float
        # @param DefaultMountPath: 默认挂载路径。
        # @type DefaultMountPath: String
        # @param IsDefault: 是否为默认缓存卷。
        # @type IsDefault: Boolean
        # @param Status: 状态。
        # @type Status: String
        # @param AutoScaleUpRule: turbo自动扩容策略
        # @type AutoScaleUpRule: :class:`Tencentcloud::Omics.v20221128.models.VolumeAutoScaleUpRule`
        # @param MetaType: turbo元数据属性
        # @type MetaType: String
        # @param Zone: 可用区
        # @type Zone: String

        attr_accessor :VolumeId, :Name, :Description, :EnvironmentId, :Type, :Spec, :Capacity, :Usage, :BandwidthLimit, :DefaultMountPath, :IsDefault, :Status, :AutoScaleUpRule, :MetaType, :Zone

        def initialize(volumeid=nil, name=nil, description=nil, environmentid=nil, type=nil, spec=nil, capacity=nil, usage=nil, bandwidthlimit=nil, defaultmountpath=nil, isdefault=nil, status=nil, autoscaleuprule=nil, metatype=nil, zone=nil)
          @VolumeId = volumeid
          @Name = name
          @Description = description
          @EnvironmentId = environmentid
          @Type = type
          @Spec = spec
          @Capacity = capacity
          @Usage = usage
          @BandwidthLimit = bandwidthlimit
          @DefaultMountPath = defaultmountpath
          @IsDefault = isdefault
          @Status = status
          @AutoScaleUpRule = autoscaleuprule
          @MetaType = metatype
          @Zone = zone
        end

        def deserialize(params)
          @VolumeId = params['VolumeId']
          @Name = params['Name']
          @Description = params['Description']
          @EnvironmentId = params['EnvironmentId']
          @Type = params['Type']
          @Spec = params['Spec']
          @Capacity = params['Capacity']
          @Usage = params['Usage']
          @BandwidthLimit = params['BandwidthLimit']
          @DefaultMountPath = params['DefaultMountPath']
          @IsDefault = params['IsDefault']
          @Status = params['Status']
          unless params['AutoScaleUpRule'].nil?
            @AutoScaleUpRule = VolumeAutoScaleUpRule.new
            @AutoScaleUpRule.deserialize(params['AutoScaleUpRule'])
          end
          @MetaType = params['MetaType']
          @Zone = params['Zone']
        end
      end

      # 缓存卷自动扩容策略
      class VolumeAutoScaleUpRule < TencentCloud::Common::AbstractModel
        # @param Status: 自动扩容策略开启，关闭
        # 示例值：open,close
        # @type Status: String
        # @param ScaleThreshold: 集群用量占比，到达这个值后开始扩容,范围[10-90]
        # @type ScaleThreshold: Integer
        # @param TargetThreshold: 扩容后使用量跟集群总量比例,范围[10-90]
        # @type TargetThreshold: Integer

        attr_accessor :Status, :ScaleThreshold, :TargetThreshold

        def initialize(status=nil, scalethreshold=nil, targetthreshold=nil)
          @Status = status
          @ScaleThreshold = scalethreshold
          @TargetThreshold = targetthreshold
        end

        def deserialize(params)
          @Status = params['Status']
          @ScaleThreshold = params['ScaleThreshold']
          @TargetThreshold = params['TargetThreshold']
        end
      end

      # 缓存卷信息。
      class VolumeInfo < TencentCloud::Common::AbstractModel
        # @param VolumeId: 缓存卷ID。
        # @type VolumeId: String
        # @param Name: 名称。
        # @type Name: String
        # @param MountPath: 挂载路径。
        # @type MountPath: String

        attr_accessor :VolumeId, :Name, :MountPath

        def initialize(volumeid=nil, name=nil, mountpath=nil)
          @VolumeId = volumeid
          @Name = name
          @MountPath = mountpath
        end

        def deserialize(params)
          @VolumeId = params['VolumeId']
          @Name = params['Name']
          @MountPath = params['MountPath']
        end
      end

    end
  end
end

