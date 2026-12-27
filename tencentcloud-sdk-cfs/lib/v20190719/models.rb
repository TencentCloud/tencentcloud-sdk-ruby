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
  module Cfs
    module V20190719
      # ApplyPathLifecyclePolicy请求参数结构体
      class ApplyPathLifecyclePolicyRequest < TencentCloud::Common::AbstractModel
        # @param LifecyclePolicyID: <p>生命周期管理策略ID</p>
        # @type LifecyclePolicyID: String
        # @param Paths: <p>生命周期管理策略所关联的目录路径列表，每个路径必须以 /cfs/ 开头，代表文件存储实例内部的逻辑路径，而非本地挂载点路径。</p><p>示例：</p><ul><li>若挂载的是CFS根目录 /，需关联挂载路径下的 test1/test2，则入参值为 /cfs/test1/test2</li><li>若挂载的是CFS子目录 /subdir，需关联挂载路径下的 test1/test2，则入参值为 /cfs/subdir/test1/test2</li></ul>
        # @type Paths: Array

        attr_accessor :LifecyclePolicyID, :Paths

        def initialize(lifecyclepolicyid=nil, paths=nil)
          @LifecyclePolicyID = lifecyclepolicyid
          @Paths = paths
        end

        def deserialize(params)
          @LifecyclePolicyID = params['LifecyclePolicyID']
          unless params['Paths'].nil?
            @Paths = []
            params['Paths'].each do |i|
              pathinfo_tmp = PathInfo.new
              pathinfo_tmp.deserialize(i)
              @Paths << pathinfo_tmp
            end
          end
        end
      end

      # ApplyPathLifecyclePolicy返回参数结构体
      class ApplyPathLifecyclePolicyResponse < TencentCloud::Common::AbstractModel
        # @param CheckResults: <p>有规则冲突时返回的已有冲突规则信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckResults: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CheckResults, :RequestId

        def initialize(checkresults=nil, requestid=nil)
          @CheckResults = checkresults
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CheckResults'].nil?
            @CheckResults = []
            params['CheckResults'].each do |i|
              checkresult_tmp = CheckResult.new
              checkresult_tmp.deserialize(i)
              @CheckResults << checkresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 自动删除策略配置信息
      class AutoDeletePolicy < TencentCloud::Common::AbstractModel
        # @param PolicyId: <p>策略 ID</p>
        # @type PolicyId: String
        # @param FileSystemId: <p>文件系统Id</p>
        # @type FileSystemId: String
        # @param PolicyName: <p>自动清理策略名称</p>
        # @type PolicyName: String
        # @param Paths: <p>待清理的路径</p>
        # @type Paths: Array
        # @param Status: <p>自动清理策略状态</p><p>枚举值：</p><ul><li>enabling： 启用中</li><li>enabled： 已启用</li><li>disabling： 禁用中</li><li>disabed： 已禁用</li><li>deleting： 删除中</li><li>failed： 失败</li><li>creating： 创建中</li><li>updating： 修改中</li></ul>
        # @type Status: String
        # @param CreateTime: <p>清理策略创建时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>策略更新时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type UpdateTime: String
        # @param Region: <p>策略所属地域</p>
        # @type Region: String
        # @param ErrMsg: <p>错误信息</p>
        # @type ErrMsg: String

        attr_accessor :PolicyId, :FileSystemId, :PolicyName, :Paths, :Status, :CreateTime, :UpdateTime, :Region, :ErrMsg

        def initialize(policyid=nil, filesystemid=nil, policyname=nil, paths=nil, status=nil, createtime=nil, updatetime=nil, region=nil, errmsg=nil)
          @PolicyId = policyid
          @FileSystemId = filesystemid
          @PolicyName = policyname
          @Paths = paths
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Region = region
          @ErrMsg = errmsg
        end

        def deserialize(params)
          @PolicyId = params['PolicyId']
          @FileSystemId = params['FileSystemId']
          @PolicyName = params['PolicyName']
          @Paths = params['Paths']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Region = params['Region']
          @ErrMsg = params['ErrMsg']
        end
      end

      # 自动扩容规则
      class AutoScaleUpRule < TencentCloud::Common::AbstractModel
        # @param Status: 自动扩容策略开启，关闭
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

      # 快照策略信息
      class AutoSnapshotPolicyInfo < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 快照策略ID
        # @type AutoSnapshotPolicyId: String
        # @param PolicyName: 快照策略名称
        # @type PolicyName: String
        # @param CreationTime: 快照策略创建时间
        # @type CreationTime: String
        # @param FileSystemNums: 关联的文件系统个数
        # @type FileSystemNums: Integer
        # @param DayOfWeek: 快照定期备份在一星期哪一天，该参数与DayOfMonth,IntervalDays互斥
        # @type DayOfWeek: String
        # @param Hour: 快照定期备份在一天的哪一小时
        # @type Hour: String
        # @param IsActivated: 是否激活定期快照功能,1代表已激活，0代表未激活
        # @type IsActivated: Integer
        # @param NextActiveTime: 下一次触发快照时间
        # @type NextActiveTime: String
        # @param Status: 快照策略状态，available代表快照策略状态正常。这里只有一种状态
        # @type Status: String
        # @param AppId: 账号ID
        # @type AppId: Integer
        # @param AliveDays: 保留时间
        # @type AliveDays: Integer
        # @param RegionName: 地域
        # @type RegionName: String
        # @param FileSystems: 文件系统信息
        # @type FileSystems: Array
        # @param DayOfMonth: 快照定期备份在一个月的某个时间；该参数与DayOfWeek,IntervalDays互斥
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DayOfMonth: String
        # @param IntervalDays: 快照定期间隔天数，1-365 天；该参数与DayOfMonth,DayOfWeek互斥
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntervalDays: Integer
        # @param CrossRegionsAliveDays: 跨地域复制的快照保留时间，单位天
        # @type CrossRegionsAliveDays: Integer
        # @param Tags: 快照策略标签
        # @type Tags: Array

        attr_accessor :AutoSnapshotPolicyId, :PolicyName, :CreationTime, :FileSystemNums, :DayOfWeek, :Hour, :IsActivated, :NextActiveTime, :Status, :AppId, :AliveDays, :RegionName, :FileSystems, :DayOfMonth, :IntervalDays, :CrossRegionsAliveDays, :Tags

        def initialize(autosnapshotpolicyid=nil, policyname=nil, creationtime=nil, filesystemnums=nil, dayofweek=nil, hour=nil, isactivated=nil, nextactivetime=nil, status=nil, appid=nil, alivedays=nil, regionname=nil, filesystems=nil, dayofmonth=nil, intervaldays=nil, crossregionsalivedays=nil, tags=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @PolicyName = policyname
          @CreationTime = creationtime
          @FileSystemNums = filesystemnums
          @DayOfWeek = dayofweek
          @Hour = hour
          @IsActivated = isactivated
          @NextActiveTime = nextactivetime
          @Status = status
          @AppId = appid
          @AliveDays = alivedays
          @RegionName = regionname
          @FileSystems = filesystems
          @DayOfMonth = dayofmonth
          @IntervalDays = intervaldays
          @CrossRegionsAliveDays = crossregionsalivedays
          @Tags = tags
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @PolicyName = params['PolicyName']
          @CreationTime = params['CreationTime']
          @FileSystemNums = params['FileSystemNums']
          @DayOfWeek = params['DayOfWeek']
          @Hour = params['Hour']
          @IsActivated = params['IsActivated']
          @NextActiveTime = params['NextActiveTime']
          @Status = params['Status']
          @AppId = params['AppId']
          @AliveDays = params['AliveDays']
          @RegionName = params['RegionName']
          unless params['FileSystems'].nil?
            @FileSystems = []
            params['FileSystems'].each do |i|
              filesystembypolicy_tmp = FileSystemByPolicy.new
              filesystembypolicy_tmp.deserialize(i)
              @FileSystems << filesystembypolicy_tmp
            end
          end
          @DayOfMonth = params['DayOfMonth']
          @IntervalDays = params['IntervalDays']
          @CrossRegionsAliveDays = params['CrossRegionsAliveDays']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @Tags << taginfo_tmp
            end
          end
        end
      end

      # 版本控制-协议详情
      class AvailableProtoStatus < TencentCloud::Common::AbstractModel
        # @param SaleStatus: 售卖状态。可选值有 sale_out 售罄、saling可售、no_saling不可销售
        # @type SaleStatus: String
        # @param Protocol: 协议类型。可选值有 NFS、CIFS、TURBO
        # @type Protocol: String

        attr_accessor :SaleStatus, :Protocol

        def initialize(salestatus=nil, protocol=nil)
          @SaleStatus = salestatus
          @Protocol = protocol
        end

        def deserialize(params)
          @SaleStatus = params['SaleStatus']
          @Protocol = params['Protocol']
        end
      end

      # 版本控制-区域数组
      class AvailableRegion < TencentCloud::Common::AbstractModel
        # @param Region: 区域名称，如“ap-beijing”
        # @type Region: String
        # @param RegionName: 区域名称，如“bj”
        # @type RegionName: String
        # @param RegionStatus: 区域可用情况，当区域内至少有一个可用区处于可售状态时，取值为AVAILABLE，否则为UNAVAILABLE
        # @type RegionStatus: String
        # @param Zones: 可用区数组
        # @type Zones: Array
        # @param RegionCnName: 区域中文名称，如“广州”
        # @type RegionCnName: String

        attr_accessor :Region, :RegionName, :RegionStatus, :Zones, :RegionCnName

        def initialize(region=nil, regionname=nil, regionstatus=nil, zones=nil, regioncnname=nil)
          @Region = region
          @RegionName = regionname
          @RegionStatus = regionstatus
          @Zones = zones
          @RegionCnName = regioncnname
        end

        def deserialize(params)
          @Region = params['Region']
          @RegionName = params['RegionName']
          @RegionStatus = params['RegionStatus']
          unless params['Zones'].nil?
            @Zones = []
            params['Zones'].each do |i|
              availablezone_tmp = AvailableZone.new
              availablezone_tmp.deserialize(i)
              @Zones << availablezone_tmp
            end
          end
          @RegionCnName = params['RegionCnName']
        end
      end

      # 版本控制-类型数组
      class AvailableType < TencentCloud::Common::AbstractModel
        # @param Protocols: <p>协议与售卖详情</p>
        # @type Protocols: Array
        # @param Type: <p>存储类型。返回值中 SD 为通用标准型存储， HP为通用性能型存储， TB为Turbo标准型， TP 为Turbo性能型。</p>
        # @type Type: String
        # @param Prepayment: <p>是否支持预付费。返回值中 true 为支持、false 为不支持</p>
        # @type Prepayment: Boolean
        # @param Version: <p>文件系统版本</p><p>枚举值：</p><ul><li>v1.5： 通用系列</li><li>v3.1： 通用系列（增强型）</li><li>v4.0： Turbo系列</li></ul>
        # @type Version: String

        attr_accessor :Protocols, :Type, :Prepayment, :Version

        def initialize(protocols=nil, type=nil, prepayment=nil, version=nil)
          @Protocols = protocols
          @Type = type
          @Prepayment = prepayment
          @Version = version
        end

        def deserialize(params)
          unless params['Protocols'].nil?
            @Protocols = []
            params['Protocols'].each do |i|
              availableprotostatus_tmp = AvailableProtoStatus.new
              availableprotostatus_tmp.deserialize(i)
              @Protocols << availableprotostatus_tmp
            end
          end
          @Type = params['Type']
          @Prepayment = params['Prepayment']
          @Version = params['Version']
        end
      end

      # 版本控制-可用区数组
      class AvailableZone < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区名称
        # @type Zone: String
        # @param ZoneId: 可用区ID
        # @type ZoneId: Integer
        # @param ZoneCnName: 可用区中文名称
        # @type ZoneCnName: String
        # @param Types: Type数组
        # @type Types: Array
        # @param ZoneName: 可用区中英文名称
        # @type ZoneName: String

        attr_accessor :Zone, :ZoneId, :ZoneCnName, :Types, :ZoneName

        def initialize(zone=nil, zoneid=nil, zonecnname=nil, types=nil, zonename=nil)
          @Zone = zone
          @ZoneId = zoneid
          @ZoneCnName = zonecnname
          @Types = types
          @ZoneName = zonename
        end

        def deserialize(params)
          @Zone = params['Zone']
          @ZoneId = params['ZoneId']
          @ZoneCnName = params['ZoneCnName']
          unless params['Types'].nil?
            @Types = []
            params['Types'].each do |i|
              availabletype_tmp = AvailableType.new
              availabletype_tmp.deserialize(i)
              @Types << availabletype_tmp
            end
          end
          @ZoneName = params['ZoneName']
        end
      end

      # BindAccessCert请求参数结构体
      class BindAccessCertRequest < TencentCloud::Common::AbstractModel
        # @param CertId: 访问凭证ID
        # @type CertId: String
        # @param FileSystemId: 文件系统 ID
        # @type FileSystemId: String

        attr_accessor :CertId, :FileSystemId

        def initialize(certid=nil, filesystemid=nil)
          @CertId = certid
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @CertId = params['CertId']
          @FileSystemId = params['FileSystemId']
        end
      end

      # BindAccessCert返回参数结构体
      class BindAccessCertResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # BindAutoSnapshotPolicy请求参数结构体
      class BindAutoSnapshotPolicyRequest < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 需要解绑的文件系统ID列表，用"," 分割，文件系统ID，通过查询文件系统列表获取；[DescribeCfsFileSystems](https://cloud.tencent.com/document/product/582/38170)
        # @type AutoSnapshotPolicyId: String
        # @param FileSystemIds: 解绑的快照策略ID，可以通过[DescribeAutoSnapshotPolicies](https://cloud.tencent.com/document/api/582/80208) 查询获取
        # @type FileSystemIds: String

        attr_accessor :AutoSnapshotPolicyId, :FileSystemIds

        def initialize(autosnapshotpolicyid=nil, filesystemids=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @FileSystemIds = filesystemids
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @FileSystemIds = params['FileSystemIds']
        end
      end

      # BindAutoSnapshotPolicy返回参数结构体
      class BindAutoSnapshotPolicyResponse < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 快照策略ID
        # @type AutoSnapshotPolicyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoSnapshotPolicyId, :RequestId

        def initialize(autosnapshotpolicyid=nil, requestid=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @RequestId = requestid
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @RequestId = params['RequestId']
        end
      end

      # 对象存储桶
      class BucketInfo < TencentCloud::Common::AbstractModel
        # @param Name: 桶名称
        # @type Name: String
        # @param Region: 桶所在地域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String

        attr_accessor :Name, :Region

        def initialize(name=nil, region=nil)
          @Name = name
          @Region = region
        end

        def deserialize(params)
          @Name = params['Name']
          @Region = params['Region']
        end
      end

      # CFS文件系统访问凭证绑定的文件系统列表
      class CFSCertBindFileSystems < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileSystemId: String
        # @param Status: <p>文件系统访问凭证状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String

        attr_accessor :FileSystemId, :Status, :CreateTime, :UpdateTime

        def initialize(filesystemid=nil, status=nil, createtime=nil, updatetime=nil)
          @FileSystemId = filesystemid
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # CFS文件系统访问凭证列表
      class CFSCerts < TencentCloud::Common::AbstractModel
        # @param CertId: <p>访问凭证ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CertId: String
        # @param CertDesc: <p>访问凭证描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CertDesc: String
        # @param Status: <p>访问凭证状态:<br>Activating<br>Activated<br>Deactivating<br>Deactivated<br>Deleting<br>Deleted<br>Unknown</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param OperatorUin: <p>访问凭证创建人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperatorUin: String
        # @param CertHash: <p>访问凭证Hash</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CertHash: String
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param BindFileSystems: <p>访问凭证绑定的文件系统列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindFileSystems: Array
        # @param Type: <p>访问凭证类型</p>
        # @type Type: String

        attr_accessor :CertId, :CertDesc, :Status, :OperatorUin, :CertHash, :CreateTime, :UpdateTime, :BindFileSystems, :Type

        def initialize(certid=nil, certdesc=nil, status=nil, operatoruin=nil, certhash=nil, createtime=nil, updatetime=nil, bindfilesystems=nil, type=nil)
          @CertId = certid
          @CertDesc = certdesc
          @Status = status
          @OperatorUin = operatoruin
          @CertHash = certhash
          @CreateTime = createtime
          @UpdateTime = updatetime
          @BindFileSystems = bindfilesystems
          @Type = type
        end

        def deserialize(params)
          @CertId = params['CertId']
          @CertDesc = params['CertDesc']
          @Status = params['Status']
          @OperatorUin = params['OperatorUin']
          @CertHash = params['CertHash']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['BindFileSystems'].nil?
            @BindFileSystems = []
            params['BindFileSystems'].each do |i|
              cfscertbindfilesystems_tmp = CFSCertBindFileSystems.new
              cfscertbindfilesystems_tmp.deserialize(i)
              @BindFileSystems << cfscertbindfilesystems_tmp
            end
          end
          @Type = params['Type']
        end
      end

      # 有规则冲突时返回的已有冲突规则信息列表
      class CheckResult < TencentCloud::Common::AbstractModel
        # @param LifecyclePolicyID: 生命周期管理策略ID
        # @type LifecyclePolicyID: String
        # @param FileSystemId: 文件系统ID
        # @type FileSystemId: String
        # @param Path: 目录绝对路径
        # @type Path: String
        # @param LifecycleRules: 生命周期管理策略关联的管理规则列表
        # @type LifecycleRules: Array
        # @param TargetPath: 目标路径
        # @type TargetPath: String

        attr_accessor :LifecyclePolicyID, :FileSystemId, :Path, :LifecycleRules, :TargetPath

        def initialize(lifecyclepolicyid=nil, filesystemid=nil, path=nil, lifecyclerules=nil, targetpath=nil)
          @LifecyclePolicyID = lifecyclepolicyid
          @FileSystemId = filesystemid
          @Path = path
          @LifecycleRules = lifecyclerules
          @TargetPath = targetpath
        end

        def deserialize(params)
          @LifecyclePolicyID = params['LifecyclePolicyID']
          @FileSystemId = params['FileSystemId']
          @Path = params['Path']
          unless params['LifecycleRules'].nil?
            @LifecycleRules = []
            params['LifecycleRules'].each do |i|
              lifecyclerule_tmp = LifecycleRule.new
              lifecyclerule_tmp.deserialize(i)
              @LifecycleRules << lifecyclerule_tmp
            end
          end
          @TargetPath = params['TargetPath']
        end
      end

      # CreateAccessCert请求参数结构体
      class CreateAccessCertRequest < TencentCloud::Common::AbstractModel
        # @param CertDesc: <p>证书描述，不超过64字符</p>
        # @type CertDesc: String
        # @param Type: <p>凭证类型</p><p>枚举值：</p><ul><li>ssh： 通用系列文件系统凭证</li><li>gss： Turbo系列文件系统凭证</li></ul><p>默认值：ssh</p>
        # @type Type: String

        attr_accessor :CertDesc, :Type

        def initialize(certdesc=nil, type=nil)
          @CertDesc = certdesc
          @Type = type
        end

        def deserialize(params)
          @CertDesc = params['CertDesc']
          @Type = params['Type']
        end
      end

      # CreateAccessCert返回参数结构体
      class CreateAccessCertResponse < TencentCloud::Common::AbstractModel
        # @param CertId: <p>凭证唯一标识</p>
        # @type CertId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CertId, :RequestId

        def initialize(certid=nil, requestid=nil)
          @CertId = certid
          @RequestId = requestid
        end

        def deserialize(params)
          @CertId = params['CertId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAutoDeletePolicy请求参数结构体
      class CreateAutoDeletePolicyRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统 ID</p>
        # @type FileSystemId: String
        # @param PolicyName: <p>自动清理策略名称</p>
        # @type PolicyName: String
        # @param Paths: <p>自动清理策略路径列表</p>
        # @type Paths: Array

        attr_accessor :FileSystemId, :PolicyName, :Paths

        def initialize(filesystemid=nil, policyname=nil, paths=nil)
          @FileSystemId = filesystemid
          @PolicyName = policyname
          @Paths = paths
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @PolicyName = params['PolicyName']
          @Paths = params['Paths']
        end
      end

      # CreateAutoDeletePolicy返回参数结构体
      class CreateAutoDeletePolicyResponse < TencentCloud::Common::AbstractModel
        # @param PolicyId: <p>自动清理策略ID</p>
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

      # CreateAutoSnapshotPolicy请求参数结构体
      class CreateAutoSnapshotPolicyRequest < TencentCloud::Common::AbstractModel
        # @param Hour: 快照重复时间点,0-23，小时
        # @type Hour: String
        # @param PolicyName: 策略名称,限制64个字符数量仅支持输入中文、字母、数字、_或-
        # @type PolicyName: String
        # @param DayOfWeek: 快照重复日期，星期一到星期日。 1代表星期一、7代表星期天，与DayOfMonth，IntervalDays 三者选一
        # @type DayOfWeek: String
        # @param AliveDays: 快照保留时长，单位天，默认永久0
        # @type AliveDays: Integer
        # @param DayOfMonth: 快照按月重复，每月1-31号，选择一天，每月将在这一天自动创建快照；例如1 代表1号；与DayOfWeek，IntervalDays 三者选一
        # @type DayOfMonth: String
        # @param IntervalDays: 间隔天数，与DayOfWeek，DayOfMonth 三者选一
        # @type IntervalDays: Integer
        # @param ResourceTags: 快照策略标签
        # @type ResourceTags: Array

        attr_accessor :Hour, :PolicyName, :DayOfWeek, :AliveDays, :DayOfMonth, :IntervalDays, :ResourceTags

        def initialize(hour=nil, policyname=nil, dayofweek=nil, alivedays=nil, dayofmonth=nil, intervaldays=nil, resourcetags=nil)
          @Hour = hour
          @PolicyName = policyname
          @DayOfWeek = dayofweek
          @AliveDays = alivedays
          @DayOfMonth = dayofmonth
          @IntervalDays = intervaldays
          @ResourceTags = resourcetags
        end

        def deserialize(params)
          @Hour = params['Hour']
          @PolicyName = params['PolicyName']
          @DayOfWeek = params['DayOfWeek']
          @AliveDays = params['AliveDays']
          @DayOfMonth = params['DayOfMonth']
          @IntervalDays = params['IntervalDays']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @ResourceTags << taginfo_tmp
            end
          end
        end
      end

      # CreateAutoSnapshotPolicy返回参数结构体
      class CreateAutoSnapshotPolicyResponse < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 快照策略ID
        # @type AutoSnapshotPolicyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoSnapshotPolicyId, :RequestId

        def initialize(autosnapshotpolicyid=nil, requestid=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @RequestId = requestid
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCfsFileSystem请求参数结构体
      class CreateCfsFileSystemRequest < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区名称</p><p>取值参考：<a href="https://cloud.tencent.com/document/product/213/15707?">查询可用区列表</a></p>
        # @type Zone: String
        # @param NetInterface: <p>网络类型</p><p>枚举值：</p><ul><li><p>VPC： 私有网络</p></li><li><p>CCN： 云联网</p></li><li><p>通用标准型/性能型（含增强型）、吞吐型请选择VPC</p></li><li><p>Turbo标准型/性能型可选VPC或CCN</p></li><li><p>当 Scenario=AgentSandbox 时，即创建 AgentCFS时无需传入，传入将被忽略。</p></li></ul>
        # @type NetInterface: String
        # @param PGroupId: <p>权限组 ID。权限组规定了一组可来访白名单及操作权限。</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/582/38157">DescribeCfsPGroups</a></p><ul><li>pgroupbasic 为【默认权限组】，【默认权限组】允许所有IP地址访问及读写权限。 </li><li>注意：当 Scenario=AgentSandbox 时，即创建 AgentCFS ，必须传入 pgroupbasic【默认权限组】，传其他值报错。</li></ul>
        # @type PGroupId: String
        # @param Protocol: <p>文件系统协议类型</p><p>枚举值：</p><ul><li>NFS： 通用标准型（含增强型）、通用性能型（含增强型）支持创建此协议的实例</li><li>CIFS： 即SMB协议，仅部分可用区的通用标准型、吞吐型支持此协议。</li><li>TURBO： Turbo标准型/Turbo性能型/AgentCFS是支持创建此协议的实例</li></ul><p>默认值：NFS</p>
        # @type Protocol: String
        # @param StorageType: <p>文件系统存储类型其中 SD 为通用标准型存储， HP为通用性能型存储， TB为Turbo标准型， TP 为Turbo性能型。</p><p>枚举值：</p><ul><li>SD： 通用标准型（含增强型）。通用标准型 version = v1.5，通用标准型（增强型） version = v3.1。</li><li>HP： 通用性能型（含增强型）。通用性能型 version = v1.5，通用性能型（增强型） version = v3.1。</li><li>TB： Turbo标准型</li><li>TP： Turbo性能型</li><li>THP： 吞吐型</li></ul><p>默认值：SD</p>
        # @type StorageType: String
        # @param VpcId: <p>私有网络（VPC） ID，若网络类型选择的是VPC，该字段为必填。</p><p>取值参考：<a href="https://cloud.tencent.com/document/product/215/15778">查询VPC列表</a></p><p>当 Scenario=AgentSandbox 时，即创建 AgentCFS 时无需传入，传入将被忽略。</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网 ID，若网络类型选择的是VPC，该字段为必填。</p><p>取值参考：<a href="https://cloud.tencent.com/document/product/215/15784">查询子网列表</a></p><p>当 Scenario=AgentSandbox 时，即创建 AgentCFS 时无需传入，传入将被忽略。</p>
        # @type SubnetId: String
        # @param MountIP: <p>指定IP地址，仅VPC网络支持；若不填写、将在该子网下随机分配 IP，Turbo系列当前不支持指定</p>
        # @type MountIP: String
        # @param FsName: <p>用户自定义文件系统名称</p>
        # @type FsName: String
        # @param Encrypted: <p>文件系统是否加密，若留空则默认为不加密</p>
        # @type Encrypted: Boolean
        # @param KmsKeyId: <p>加密密钥 ID</p><p>仅通用系列文件系统加密时必须指定。通用系列文件系统加密为白名单功能，且非所有地域均支持，如需使用请提交工单申请。</p>
        # @type KmsKeyId: String
        # @param ResourceTags: <p>文件系统标签</p>
        # @type ResourceTags: Array
        # @param ClientToken: <p>用于保证请求幂等性的字符串。该字符串由客户生成，需保证不同请求之间唯一，最大值不超过64个ASCII字符。若不指定该参数，则无法保证请求的幂等性。用于保证请求幂等性的字符串失效时间为2小时。</p>
        # @type ClientToken: String
        # @param CcnId: <p>云联网ID， 若网络类型选择的是CCN，该字段为必填</p><p>取值参考：<a href="https://cloud.tencent.com/document/product/215/19199">查询CCN列表</a></p><p>当 Scenario=AgentSandbox 时，即创建 AgentCFS 时无需传入，传入将被忽略</p>
        # @type CcnId: String
        # @param CidrBlock: <p>云联网中CFS使用的网段， 若网络类型选择的是CCN，该字段为必填，且不能和Ccn中已经绑定的网段冲突</p><p>当 Scenario=AgentSandbox 时，即创建 AgentCFS 时无需传入，传入将被忽略</p>
        # @type CidrBlock: String
        # @param Capacity: <p>文件系统容量，turbo系列必填</p><p>单位：GiB</p><p>Turbo标准型起售20TiB，即20480 GiB，扩容步长10TiB，即10240 GiB。Turbo性能型起售10TiB，即10240 GiB，扩容步长10TiB，即10240 GiB。</p>
        # @type Capacity: Integer
        # @param SnapshotId: <p>文件系统快照 ID</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/582/80206">DescribeCfsSnapshots</a></p>
        # @type SnapshotId: String
        # @param AutoSnapshotPolicyId: <p>定期快照策略 ID</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/582/80208">DescribeAutoSnapshotPolicies</a></p>
        # @type AutoSnapshotPolicyId: String
        # @param EnableAutoScaleUp: <p>是否开启自动扩容策略，仅turbo类型文件存储支持</p>
        # @type EnableAutoScaleUp: Boolean
        # @param CfsVersion: <p>文件系统版本号。</p><p>枚举值：</p><ul><li>v1.5： 创建通用标准型/通用性能型文件系统</li><li>v3.1： 创建通用标准型（增强型）/通用性能型（增强型）文件系统，如需创建增强型，此为必填项。</li><li>v4.0： 创建Turbo标准型、Turbo性能型、吞吐型文件系统，非必填项</li></ul><p>创建通用标准型（增强型）、通用性能型（增强型）须加白主账号，如需使用请联系我们。</p>
        # @type CfsVersion: String
        # @param MetaType: <p>turbo文件系统元数据类型</p><p>枚举值：</p><ul><li>basic： 创建标准版元数据。</li><li>enhanced： 创建增强版元数据</li></ul><p>详情参见<a href="https://cloud.tencent.com/document/product/582/116836">Turbo 文件系统元数据类型</a></p>
        # @type MetaType: String
        # @param Scenario: <p>业务场景。</p><p>枚举值：</p><ul><li>AgentSandbox： 创建 AgentCFS 时必传</li></ul>
        # @type Scenario: String
        # @param CacheSize: <p>容量型文件系统的缓存（NVMe）容量，单位 GiB。仅 StorageType=TVOL 时生效，其余类型传入将被忽略。起售 80TiB（81920 GiB），步长 40TiB（40960 GiB）。不传时按起售值 81920 创建。示例值：81920</p><p>单位：GiB</p>
        # @type CacheSize: Integer

        attr_accessor :Zone, :NetInterface, :PGroupId, :Protocol, :StorageType, :VpcId, :SubnetId, :MountIP, :FsName, :Encrypted, :KmsKeyId, :ResourceTags, :ClientToken, :CcnId, :CidrBlock, :Capacity, :SnapshotId, :AutoSnapshotPolicyId, :EnableAutoScaleUp, :CfsVersion, :MetaType, :Scenario, :CacheSize

        def initialize(zone=nil, netinterface=nil, pgroupid=nil, protocol=nil, storagetype=nil, vpcid=nil, subnetid=nil, mountip=nil, fsname=nil, encrypted=nil, kmskeyid=nil, resourcetags=nil, clienttoken=nil, ccnid=nil, cidrblock=nil, capacity=nil, snapshotid=nil, autosnapshotpolicyid=nil, enableautoscaleup=nil, cfsversion=nil, metatype=nil, scenario=nil, cachesize=nil)
          @Zone = zone
          @NetInterface = netinterface
          @PGroupId = pgroupid
          @Protocol = protocol
          @StorageType = storagetype
          @VpcId = vpcid
          @SubnetId = subnetid
          @MountIP = mountip
          @FsName = fsname
          @Encrypted = encrypted
          @KmsKeyId = kmskeyid
          @ResourceTags = resourcetags
          @ClientToken = clienttoken
          @CcnId = ccnid
          @CidrBlock = cidrblock
          @Capacity = capacity
          @SnapshotId = snapshotid
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @EnableAutoScaleUp = enableautoscaleup
          @CfsVersion = cfsversion
          @MetaType = metatype
          @Scenario = scenario
          @CacheSize = cachesize
        end

        def deserialize(params)
          @Zone = params['Zone']
          @NetInterface = params['NetInterface']
          @PGroupId = params['PGroupId']
          @Protocol = params['Protocol']
          @StorageType = params['StorageType']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @MountIP = params['MountIP']
          @FsName = params['FsName']
          @Encrypted = params['Encrypted']
          @KmsKeyId = params['KmsKeyId']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @ResourceTags << taginfo_tmp
            end
          end
          @ClientToken = params['ClientToken']
          @CcnId = params['CcnId']
          @CidrBlock = params['CidrBlock']
          @Capacity = params['Capacity']
          @SnapshotId = params['SnapshotId']
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @EnableAutoScaleUp = params['EnableAutoScaleUp']
          @CfsVersion = params['CfsVersion']
          @MetaType = params['MetaType']
          @Scenario = params['Scenario']
          @CacheSize = params['CacheSize']
        end
      end

      # CreateCfsFileSystem返回参数结构体
      class CreateCfsFileSystemResponse < TencentCloud::Common::AbstractModel
        # @param CreationTime: <p>文件系统创建时间</p>
        # @type CreationTime: String
        # @param CreationToken: <p>用户自定义文件系统名称</p>
        # @type CreationToken: String
        # @param FileSystemId: <p>文件系统 ID</p>
        # @type FileSystemId: String
        # @param LifeCycleState: <p>文件系统状态，可能出现状态包括：“creating”  创建中, “create_failed” 创建失败, “available” 可用, “unserviced” 不可用, “upgrading” 升级中， “deleting” 删除中。</p>
        # @type LifeCycleState: String
        # @param SizeByte: <p>文件系统已使用容量大小，单位为 Byte</p>
        # @type SizeByte: Integer
        # @param ZoneId: <p>可用区 ID</p>
        # @type ZoneId: Integer
        # @param FsName: <p>用户自定义文件系统名称</p>
        # @type FsName: String
        # @param Encrypted: <p>文件系统是否加密</p>
        # @type Encrypted: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CreationTime, :CreationToken, :FileSystemId, :LifeCycleState, :SizeByte, :ZoneId, :FsName, :Encrypted, :RequestId

        def initialize(creationtime=nil, creationtoken=nil, filesystemid=nil, lifecyclestate=nil, sizebyte=nil, zoneid=nil, fsname=nil, encrypted=nil, requestid=nil)
          @CreationTime = creationtime
          @CreationToken = creationtoken
          @FileSystemId = filesystemid
          @LifeCycleState = lifecyclestate
          @SizeByte = sizebyte
          @ZoneId = zoneid
          @FsName = fsname
          @Encrypted = encrypted
          @RequestId = requestid
        end

        def deserialize(params)
          @CreationTime = params['CreationTime']
          @CreationToken = params['CreationToken']
          @FileSystemId = params['FileSystemId']
          @LifeCycleState = params['LifeCycleState']
          @SizeByte = params['SizeByte']
          @ZoneId = params['ZoneId']
          @FsName = params['FsName']
          @Encrypted = params['Encrypted']
          @RequestId = params['RequestId']
        end
      end

      # CreateCfsPGroup请求参数结构体
      class CreateCfsPGroupRequest < TencentCloud::Common::AbstractModel
        # @param Name: 权限组名称，1-64个字符且只能为中文，字母，数字，下划线或横线
        # @type Name: String
        # @param DescInfo: 权限组描述信息，1-255个字符
        # @type DescInfo: String

        attr_accessor :Name, :DescInfo

        def initialize(name=nil, descinfo=nil)
          @Name = name
          @DescInfo = descinfo
        end

        def deserialize(params)
          @Name = params['Name']
          @DescInfo = params['DescInfo']
        end
      end

      # CreateCfsPGroup返回参数结构体
      class CreateCfsPGroupResponse < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组 ID
        # @type PGroupId: String
        # @param Name: 权限组名字
        # @type Name: String
        # @param DescInfo: 权限组描述信息
        # @type DescInfo: String
        # @param BindCfsNum: 已经与该权限组绑定的文件系统个数
        # @type BindCfsNum: Integer
        # @param CDate: 权限组创建时间
        # @type CDate: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PGroupId, :Name, :DescInfo, :BindCfsNum, :CDate, :RequestId

        def initialize(pgroupid=nil, name=nil, descinfo=nil, bindcfsnum=nil, cdate=nil, requestid=nil)
          @PGroupId = pgroupid
          @Name = name
          @DescInfo = descinfo
          @BindCfsNum = bindcfsnum
          @CDate = cdate
          @RequestId = requestid
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @Name = params['Name']
          @DescInfo = params['DescInfo']
          @BindCfsNum = params['BindCfsNum']
          @CDate = params['CDate']
          @RequestId = params['RequestId']
        end
      end

      # CreateCfsRule请求参数结构体
      class CreateCfsRuleRequest < TencentCloud::Common::AbstractModel
        # @param PGroupId: <p>权限组 ID，可通过<a href="https://cloud.tencent.com/document/api/582/38157">DescribeCfsPGroups接口</a>获取</p>
        # @type PGroupId: String
        # @param AuthClientIp: <p>可以填写单个 IP 或者单个网段，例如 10.1.10.11 或者 10.10.1.0/24。默认来访地址为*表示允许所有。同时需要注意，此处需填写 CVM 的内网 IP。</p>
        # @type AuthClientIp: String
        # @param Priority: <p>规则优先级，参数范围1-100。 其中 1 为最高，100为最低</p>
        # @type Priority: Integer
        # @param RWPermission: <p>读写权限, 值为 RO、RW；其中 RO 为只读，RW 为读写，不填默认为只读</p>
        # @type RWPermission: String
        # @param UserPermission: <p>用户权限，值为 all_squash、no_all_squash、root_squash、no_root_squash。默认值为root_squash<br>all_squash：所有访问用户（含 root 用户）都会被映射为匿名用户或用户组。<br>no_all_squash：所有访问用户（含 root 用户）均保持原有的 UID/GID 信息。<br>root_squash：将来访的 root 用户映射为匿名用户或用户组，非 root 用户保持原有的 UID/GID 信息。<br>no_root_squash：与 no_all_squash 效果一致，所有访问用户（含 root 用户）均保持原有的 UID/GID 信息</p>
        # @type UserPermission: String
        # @param RuleDescription: <p>权限组规则备注说明。</p><p>入参限制：1-255个字符</p>
        # @type RuleDescription: String

        attr_accessor :PGroupId, :AuthClientIp, :Priority, :RWPermission, :UserPermission, :RuleDescription

        def initialize(pgroupid=nil, authclientip=nil, priority=nil, rwpermission=nil, userpermission=nil, ruledescription=nil)
          @PGroupId = pgroupid
          @AuthClientIp = authclientip
          @Priority = priority
          @RWPermission = rwpermission
          @UserPermission = userpermission
          @RuleDescription = ruledescription
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @AuthClientIp = params['AuthClientIp']
          @Priority = params['Priority']
          @RWPermission = params['RWPermission']
          @UserPermission = params['UserPermission']
          @RuleDescription = params['RuleDescription']
        end
      end

      # CreateCfsRule返回参数结构体
      class CreateCfsRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: <p>规则 ID</p>
        # @type RuleId: String
        # @param PGroupId: <p>权限组 ID</p>
        # @type PGroupId: String
        # @param AuthClientIp: <p>客户端 IP</p>
        # @type AuthClientIp: String
        # @param RWPermission: <p>读写权限</p>
        # @type RWPermission: String
        # @param UserPermission: <p>用户权限</p>
        # @type UserPermission: String
        # @param Priority: <p>优先级</p>
        # @type Priority: Integer
        # @param RuleDescription: <p>权限组规则备注描述</p>
        # @type RuleDescription: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :PGroupId, :AuthClientIp, :RWPermission, :UserPermission, :Priority, :RuleDescription, :RequestId

        def initialize(ruleid=nil, pgroupid=nil, authclientip=nil, rwpermission=nil, userpermission=nil, priority=nil, ruledescription=nil, requestid=nil)
          @RuleId = ruleid
          @PGroupId = pgroupid
          @AuthClientIp = authclientip
          @RWPermission = rwpermission
          @UserPermission = userpermission
          @Priority = priority
          @RuleDescription = ruledescription
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @PGroupId = params['PGroupId']
          @AuthClientIp = params['AuthClientIp']
          @RWPermission = params['RWPermission']
          @UserPermission = params['UserPermission']
          @Priority = params['Priority']
          @RuleDescription = params['RuleDescription']
          @RequestId = params['RequestId']
        end
      end

      # CreateCfsSnapshot请求参数结构体
      class CreateCfsSnapshotRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统ID，通过查询文件系统列表获取；[DescribeCfsFileSystems](https://cloud.tencent.com/document/product/582/38170)
        # @type FileSystemId: String
        # @param SnapshotName: 快照名称，支持不超过64字符长度，支持中文、数字、_、-
        # @type SnapshotName: String
        # @param ResourceTags: 快照标签
        # @type ResourceTags: Array

        attr_accessor :FileSystemId, :SnapshotName, :ResourceTags

        def initialize(filesystemid=nil, snapshotname=nil, resourcetags=nil)
          @FileSystemId = filesystemid
          @SnapshotName = snapshotname
          @ResourceTags = resourcetags
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @SnapshotName = params['SnapshotName']
          unless params['ResourceTags'].nil?
            @ResourceTags = []
            params['ResourceTags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @ResourceTags << taginfo_tmp
            end
          end
        end
      end

      # CreateCfsSnapshot返回参数结构体
      class CreateCfsSnapshotResponse < TencentCloud::Common::AbstractModel
        # @param SnapshotId: 文件系统快照id
        # @type SnapshotId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SnapshotId, :RequestId

        def initialize(snapshotid=nil, requestid=nil)
          @SnapshotId = snapshotid
          @RequestId = requestid
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
          @RequestId = params['RequestId']
        end
      end

      # CreateDataFlow请求参数结构体
      class CreateDataFlowRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统 ID ，通过查询文件系统 <a href="https://cloud.tencent.com/document/product/582/38170">DescribeCfsFileSystems</a> 获取</p>
        # @type FileSystemId: String
        # @param SourceStorageType: <p>源端数据类型；包含S3_COS，S3_L5</p>
        # @type SourceStorageType: String
        # @param SourceStorageAddress: <p>源端存储地址</p>
        # @type SourceStorageAddress: String
        # @param SourcePath: <p>源端路径</p>
        # @type SourcePath: String
        # @param TargetPath: <p>设置数据流动时指定的文件系统内目标路径，必须以 /cfs/ 开头，代表文件存储实例内部的逻辑路径，而非本地挂载点路径。<br>示例：</p><ul><li>若挂载的是CFS根目录 /，需将对象存储上的源端目录与挂载路径下的 test1/test2 建立映射关系，则入参值为 /cfs/test1/test2</li><li>若挂载的是CFS子目录 /subdir，需将对象存储上的源端目录与挂载路径下的 test1/test2 建立映射关系，则入参值为 /cfs/subdir/test1/test2</li></ul>
        # @type TargetPath: String
        # @param SecretId: <p>密钥 ID</p>
        # @type SecretId: String
        # @param SecretKey: <p>密钥 key</p>
        # @type SecretKey: String
        # @param DataFlowName: <p>数据流动名称；支持不超过64字符长度，支持中文、数字、_、-</p>
        # @type DataFlowName: String
        # @param AutoRefresh: <p>0：不开启自动更新  1：开启自动更新</p>
        # @type AutoRefresh: Integer
        # @param UserKafkaTopic: <p>KafkaConsumer 消费时使用的Topic参数</p>
        # @type UserKafkaTopic: String
        # @param ServerAddr: <p>服务地址 示例值：kafkaconsumer-ap-beijing.cls.tencentyun.com:9095</p>
        # @type ServerAddr: String
        # @param UserName: <p>Kafka消费用户名.示例值：name</p>
        # @type UserName: String
        # @param Password: <p>Kafka消费用户密码。默认${SecretId}#${SecretKey}。</p>
        # @type Password: String

        attr_accessor :FileSystemId, :SourceStorageType, :SourceStorageAddress, :SourcePath, :TargetPath, :SecretId, :SecretKey, :DataFlowName, :AutoRefresh, :UserKafkaTopic, :ServerAddr, :UserName, :Password

        def initialize(filesystemid=nil, sourcestoragetype=nil, sourcestorageaddress=nil, sourcepath=nil, targetpath=nil, secretid=nil, secretkey=nil, dataflowname=nil, autorefresh=nil, userkafkatopic=nil, serveraddr=nil, username=nil, password=nil)
          @FileSystemId = filesystemid
          @SourceStorageType = sourcestoragetype
          @SourceStorageAddress = sourcestorageaddress
          @SourcePath = sourcepath
          @TargetPath = targetpath
          @SecretId = secretid
          @SecretKey = secretkey
          @DataFlowName = dataflowname
          @AutoRefresh = autorefresh
          @UserKafkaTopic = userkafkatopic
          @ServerAddr = serveraddr
          @UserName = username
          @Password = password
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @SourceStorageType = params['SourceStorageType']
          @SourceStorageAddress = params['SourceStorageAddress']
          @SourcePath = params['SourcePath']
          @TargetPath = params['TargetPath']
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
          @DataFlowName = params['DataFlowName']
          @AutoRefresh = params['AutoRefresh']
          @UserKafkaTopic = params['UserKafkaTopic']
          @ServerAddr = params['ServerAddr']
          @UserName = params['UserName']
          @Password = params['Password']
        end
      end

      # CreateDataFlow返回参数结构体
      class CreateDataFlowResponse < TencentCloud::Common::AbstractModel
        # @param DataFlowId: <p>数据流动管理 ID</p>
        # @type DataFlowId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataFlowId, :RequestId

        def initialize(dataflowid=nil, requestid=nil)
          @DataFlowId = dataflowid
          @RequestId = requestid
        end

        def deserialize(params)
          @DataFlowId = params['DataFlowId']
          @RequestId = params['RequestId']
        end
      end

      # CreateDataRetrieval请求参数结构体
      class CreateDataRetrievalRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统实例 ID，通过查询文件系统 DescribeCfsFileSystems 获取 示例值：cfs-xxxxxx</p>
        # @type FileSystemId: String
        # @param DataRetrievalName: <p>数据检索名称 示例值：DataDive</p>
        # @type DataRetrievalName: String
        # @param CompoundCondition: <p>聚合检索条件 示例值：from entries|where size &gt;4096</p>
        # @type CompoundCondition: String
        # @param QueryCondition: <p>列表检索条件</p>
        # @type QueryCondition: String
        # @param DayOfMonth: <p>数据检索按月重复，每月1-31号，选择一天，每月将在这一天自动创建快照；例如1 代表1号；与DayOfWeek二选一 示例值：1</p>
        # @type DayOfMonth: String
        # @param DayOfWeek: <p>数据检索重复日期，星期一到星期日。 1代表星期一、7代表星期天，与DayOfMonth，二选一 示例值：2,3</p>
        # @type DayOfWeek: String
        # @param Hour: <p>重复时间点,0-23，小时 示例值：1,3,5</p>
        # @type Hour: String

        attr_accessor :FileSystemId, :DataRetrievalName, :CompoundCondition, :QueryCondition, :DayOfMonth, :DayOfWeek, :Hour

        def initialize(filesystemid=nil, dataretrievalname=nil, compoundcondition=nil, querycondition=nil, dayofmonth=nil, dayofweek=nil, hour=nil)
          @FileSystemId = filesystemid
          @DataRetrievalName = dataretrievalname
          @CompoundCondition = compoundcondition
          @QueryCondition = querycondition
          @DayOfMonth = dayofmonth
          @DayOfWeek = dayofweek
          @Hour = hour
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @DataRetrievalName = params['DataRetrievalName']
          @CompoundCondition = params['CompoundCondition']
          @QueryCondition = params['QueryCondition']
          @DayOfMonth = params['DayOfMonth']
          @DayOfWeek = params['DayOfWeek']
          @Hour = params['Hour']
        end
      end

      # CreateDataRetrieval返回参数结构体
      class CreateDataRetrievalResponse < TencentCloud::Common::AbstractModel
        # @param DataRetrievalId: <p>数据检索ID示例值：dataretrieval-123456</p>
        # @type DataRetrievalId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataRetrievalId, :RequestId

        def initialize(dataretrievalid=nil, requestid=nil)
          @DataRetrievalId = dataretrievalid
          @RequestId = requestid
        end

        def deserialize(params)
          @DataRetrievalId = params['DataRetrievalId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLifecycleDataTask请求参数结构体
      class CreateLifecycleDataTaskRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统唯一 ID</p>
        # @type FileSystemId: String
        # @param Type: <p>生命周期任务类型；archive：沉降；restore：预热；release：数据释放；metaload：元数据加载</p>
        # @type Type: String
        # @param TaskName: <p>任务名称</p>
        # @type TaskName: String
        # @param TaskPath: <p>需要沉降的路径或文件，仅支持传入1个路径，不允许为空。</p>
        # @type TaskPath: String
        # @param DataFlowId: <p>数据流动 ID ，该接口可以通过 DescribeDataFlow 查询</p>
        # @type DataFlowId: String
        # @param IsOverwrite: <p>当CFSTurbo内的文件和外置存储存在同名情况时，是否覆盖。  ture：覆盖  false：不覆盖（同时也不会释放热存数据）  为空时，默认为false</p>
        # @type IsOverwrite: Boolean
        # @param ListPath: <p>数据清单文件路径，清单文件内每行为待处理文件的完整路径。所有路径（包括清单文件路径、清单文件内每行表示的待处理文件的路径）必须以 /cfs 开头，指向CFS文件系统内已存在的文件，与 TaskPath 参数二选一填写。<br>示例：</p><ul><li>若挂载的是CFS根目录 /，清单文件位于挂载路径下的 lists/archive_list.txt，则入参值为 /cfs/lists/archive_list.txt</li><li>若挂载的是CFS子目录 /subdir，清单文件位于挂载路径下的 lists/archive_list.txt，则入参值为 /cfs/subdir/lists/archive_list.txt</li></ul>
        # @type ListPath: String

        attr_accessor :FileSystemId, :Type, :TaskName, :TaskPath, :DataFlowId, :IsOverwrite, :ListPath

        def initialize(filesystemid=nil, type=nil, taskname=nil, taskpath=nil, dataflowid=nil, isoverwrite=nil, listpath=nil)
          @FileSystemId = filesystemid
          @Type = type
          @TaskName = taskname
          @TaskPath = taskpath
          @DataFlowId = dataflowid
          @IsOverwrite = isoverwrite
          @ListPath = listpath
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @Type = params['Type']
          @TaskName = params['TaskName']
          @TaskPath = params['TaskPath']
          @DataFlowId = params['DataFlowId']
          @IsOverwrite = params['IsOverwrite']
          @ListPath = params['ListPath']
        end
      end

      # CreateLifecycleDataTask返回参数结构体
      class CreateLifecycleDataTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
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

      # CreateLifecyclePolicyDownloadTask请求参数结构体
      class CreateLifecyclePolicyDownloadTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务Id
        # @type TaskId: String
        # @param Type: 下载文件的类型，包含 FileSuccessList，FileTotalList，FileFailedList
        # @type Type: String

        attr_accessor :TaskId, :Type

        def initialize(taskid=nil, type=nil)
          @TaskId = taskid
          @Type = type
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Type = params['Type']
        end
      end

      # CreateLifecyclePolicyDownloadTask返回参数结构体
      class CreateLifecyclePolicyDownloadTaskResponse < TencentCloud::Common::AbstractModel
        # @param DownloadAddress: 下载路径
        # @type DownloadAddress: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DownloadAddress, :RequestId

        def initialize(downloadaddress=nil, requestid=nil)
          @DownloadAddress = downloadaddress
          @RequestId = requestid
        end

        def deserialize(params)
          @DownloadAddress = params['DownloadAddress']
          @RequestId = params['RequestId']
        end
      end

      # CreateLifecyclePolicy请求参数结构体
      class CreateLifecyclePolicyRequest < TencentCloud::Common::AbstractModel
        # @param LifecyclePolicyName: 生命周期管理策略名称，中文/英文/数字/下划线/中划线的组合，不超过64个字符
        # @type LifecyclePolicyName: String
        # @param LifecycleRules: 生命周期管理策略关联的管理规则列表
        # @type LifecycleRules: Array

        attr_accessor :LifecyclePolicyName, :LifecycleRules

        def initialize(lifecyclepolicyname=nil, lifecyclerules=nil)
          @LifecyclePolicyName = lifecyclepolicyname
          @LifecycleRules = lifecyclerules
        end

        def deserialize(params)
          @LifecyclePolicyName = params['LifecyclePolicyName']
          unless params['LifecycleRules'].nil?
            @LifecycleRules = []
            params['LifecycleRules'].each do |i|
              lifecyclerule_tmp = LifecycleRule.new
              lifecyclerule_tmp.deserialize(i)
              @LifecycleRules << lifecyclerule_tmp
            end
          end
        end
      end

      # CreateLifecyclePolicy返回参数结构体
      class CreateLifecyclePolicyResponse < TencentCloud::Common::AbstractModel
        # @param LifecyclePolicyID: 生命周期管理策略ID
        # @type LifecyclePolicyID: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LifecyclePolicyID, :RequestId

        def initialize(lifecyclepolicyid=nil, requestid=nil)
          @LifecyclePolicyID = lifecyclepolicyid
          @RequestId = requestid
        end

        def deserialize(params)
          @LifecyclePolicyID = params['LifecyclePolicyID']
          @RequestId = params['RequestId']
        end
      end

      # CreateMigrationTask请求参数结构体
      class CreateMigrationTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskName: <p>迁移任务名称</p>
        # @type TaskName: String
        # @param MigrationType: <p>迁移方式标志位，默认为0。0：桶迁移；1：清单迁移</p>
        # @type MigrationType: Integer
        # @param MigrationMode: <p>迁移模式，默认为0。0: 全量迁移</p>
        # @type MigrationMode: Integer
        # @param SrcSecretId: <p>数据源账号的 SecretId</p>
        # @type SrcSecretId: String
        # @param SrcSecretKey: <p>数据源账号的 SecretKey</p>
        # @type SrcSecretKey: String
        # @param FileSystemId: <p>文件系统实例 ID，通过查询文件系统 <a href="https://cloud.tencent.com/document/product/582/38170">DescribeCfsFileSystems</a> 获取</p>
        # @type FileSystemId: String
        # @param FsPath: <p>文件系统内目录路径，不涉及实际挂载子目录/根目录，无需以/cfs/作为前缀</p>
        # @type FsPath: String
        # @param CoverType: <p>同名文件迁移时覆盖策略，默认为0。0: 最后修改时间优先；1: 全覆盖；2: 不覆盖</p>
        # @type CoverType: Integer
        # @param SrcService: <p>数据源服务商</p><p>枚举值：</p><ul><li>COS： 腾讯云COS</li><li>OSS： 阿里云OSS</li><li>OBS： 华为云OBS</li><li>BOS： 百度云BOS</li><li>TOS： 火山引擎TOS</li></ul>
        # @type SrcService: String
        # @param BucketName: <p>数据源桶名称；桶迁移时，BucketName 和 BucketAddress 必填其一，清单迁移时无需填写此参数</p>
        # @type BucketName: String
        # @param BucketRegion: <p>数据源桶地域</p>
        # @type BucketRegion: String
        # @param BucketAddress: <p>数据源桶地址；桶迁移时，BucketName 和 BucketAddress 必填其一，清单迁移时无需填写此参数</p>
        # @type BucketAddress: String
        # @param ListAddress: <p>清单地址，迁移方式为清单迁移时必填</p>
        # @type ListAddress: String
        # @param FsName: <p>目标文件系统名称</p>
        # @type FsName: String
        # @param BucketPath: <p>源桶路径，默认为 /</p>
        # @type BucketPath: String
        # @param Direction: <p>迁移方向；0：对象存储迁移至文件系统，1：文件系统迁移至对象存储。默认为0</p>
        # @type Direction: Integer

        attr_accessor :TaskName, :MigrationType, :MigrationMode, :SrcSecretId, :SrcSecretKey, :FileSystemId, :FsPath, :CoverType, :SrcService, :BucketName, :BucketRegion, :BucketAddress, :ListAddress, :FsName, :BucketPath, :Direction

        def initialize(taskname=nil, migrationtype=nil, migrationmode=nil, srcsecretid=nil, srcsecretkey=nil, filesystemid=nil, fspath=nil, covertype=nil, srcservice=nil, bucketname=nil, bucketregion=nil, bucketaddress=nil, listaddress=nil, fsname=nil, bucketpath=nil, direction=nil)
          @TaskName = taskname
          @MigrationType = migrationtype
          @MigrationMode = migrationmode
          @SrcSecretId = srcsecretid
          @SrcSecretKey = srcsecretkey
          @FileSystemId = filesystemid
          @FsPath = fspath
          @CoverType = covertype
          @SrcService = srcservice
          @BucketName = bucketname
          @BucketRegion = bucketregion
          @BucketAddress = bucketaddress
          @ListAddress = listaddress
          @FsName = fsname
          @BucketPath = bucketpath
          @Direction = direction
        end

        def deserialize(params)
          @TaskName = params['TaskName']
          @MigrationType = params['MigrationType']
          @MigrationMode = params['MigrationMode']
          @SrcSecretId = params['SrcSecretId']
          @SrcSecretKey = params['SrcSecretKey']
          @FileSystemId = params['FileSystemId']
          @FsPath = params['FsPath']
          @CoverType = params['CoverType']
          @SrcService = params['SrcService']
          @BucketName = params['BucketName']
          @BucketRegion = params['BucketRegion']
          @BucketAddress = params['BucketAddress']
          @ListAddress = params['ListAddress']
          @FsName = params['FsName']
          @BucketPath = params['BucketPath']
          @Direction = params['Direction']
        end
      end

      # CreateMigrationTask返回参数结构体
      class CreateMigrationTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>迁移任务 ID</p>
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

      # 数据流动信息
      class DataFlowInfo < TencentCloud::Common::AbstractModel
        # @param DataFlowId: <p>数据流动管理 ID</p>
        # @type DataFlowId: String
        # @param DataFlowName: <p>数据流动名称</p>
        # @type DataFlowName: String
        # @param SourceStorageType: <p>源端数据类型</p>
        # @type SourceStorageType: String
        # @param SourceStorageAddress: <p>源端存储地址</p>
        # @type SourceStorageAddress: String
        # @param SourcePath: <p>源端路径</p>
        # @type SourcePath: String
        # @param TargetPath: <p>设置数据流动时指定的文件系统内目标路径，必须以 /cfs/ 开头，代表文件存储实例内部的逻辑路径，而非本地挂载点路径。<br>示例：</p><ul><li>若挂载的是CFS根目录 /，需将对象存储上的源端目录与挂载路径下的 test1/test2 建立映射关系，则入参值为 /cfs/test1/test2</li><li>若挂载的是CFS子目录 /subdir，需将对象存储上的源端目录与挂载路径下的 test1/test2 建立映射关系，则入参值为 /cfs/subdir/test1/test2</li></ul>
        # @type TargetPath: String
        # @param Status: <p>available：已生效<br>pending：配置中<br>unavailable：失效<br>deleting：删除中</p>
        # @type Status: String
        # @param CreationTime: <p>创建时间</p>
        # @type CreationTime: String
        # @param FileSystemId: <p>文件系统 ID</p>
        # @type FileSystemId: String
        # @param AutoRefresh: <p>0：不开启自动更新</p><p>1：开启自动更新</p>
        # @type AutoRefresh: Integer
        # @param UserKafkaTopic: <p>KafkaConsumer 消费时使用的Topic参数</p>
        # @type UserKafkaTopic: String
        # @param ServerAddr: <p>服务地址</p>
        # @type ServerAddr: String
        # @param UserName: <p>Kafka消费用户名</p>
        # @type UserName: String
        # @param AutoRefreshStatus: <p>自动刷新的状态，available：已生效<br>pending：配置中<br>unavailable：失效</p>
        # @type AutoRefreshStatus: String
        # @param AutoRefreshTime: <p>自动刷新开启时间</p>
        # @type AutoRefreshTime: String

        attr_accessor :DataFlowId, :DataFlowName, :SourceStorageType, :SourceStorageAddress, :SourcePath, :TargetPath, :Status, :CreationTime, :FileSystemId, :AutoRefresh, :UserKafkaTopic, :ServerAddr, :UserName, :AutoRefreshStatus, :AutoRefreshTime

        def initialize(dataflowid=nil, dataflowname=nil, sourcestoragetype=nil, sourcestorageaddress=nil, sourcepath=nil, targetpath=nil, status=nil, creationtime=nil, filesystemid=nil, autorefresh=nil, userkafkatopic=nil, serveraddr=nil, username=nil, autorefreshstatus=nil, autorefreshtime=nil)
          @DataFlowId = dataflowid
          @DataFlowName = dataflowname
          @SourceStorageType = sourcestoragetype
          @SourceStorageAddress = sourcestorageaddress
          @SourcePath = sourcepath
          @TargetPath = targetpath
          @Status = status
          @CreationTime = creationtime
          @FileSystemId = filesystemid
          @AutoRefresh = autorefresh
          @UserKafkaTopic = userkafkatopic
          @ServerAddr = serveraddr
          @UserName = username
          @AutoRefreshStatus = autorefreshstatus
          @AutoRefreshTime = autorefreshtime
        end

        def deserialize(params)
          @DataFlowId = params['DataFlowId']
          @DataFlowName = params['DataFlowName']
          @SourceStorageType = params['SourceStorageType']
          @SourceStorageAddress = params['SourceStorageAddress']
          @SourcePath = params['SourcePath']
          @TargetPath = params['TargetPath']
          @Status = params['Status']
          @CreationTime = params['CreationTime']
          @FileSystemId = params['FileSystemId']
          @AutoRefresh = params['AutoRefresh']
          @UserKafkaTopic = params['UserKafkaTopic']
          @ServerAddr = params['ServerAddr']
          @UserName = params['UserName']
          @AutoRefreshStatus = params['AutoRefreshStatus']
          @AutoRefreshTime = params['AutoRefreshTime']
        end
      end

      # 数据检索信息
      class DataRetrievalInfo < TencentCloud::Common::AbstractModel
        # @param DataRetrievalName: <p>数据检索策略名称</p>
        # @type DataRetrievalName: String
        # @param DataRetrievalId: <p>迁移任务id<br>示例值：migrate-001</p>
        # @type DataRetrievalId: String
        # @param FileSystemId: <p>文件系统实例 ID，通过查询文件系统 DescribeCfsFileSystems </p><p>获取示例值：cfs-xxxxxx</p>
        # @type FileSystemId: String
        # @param CompoundCondition: <p>聚合检索条件</p>
        # @type CompoundCondition: String
        # @param CreateTime: <p>创建时间<br>示例值：2023-01-09 15:03:57</p>
        # @type CreateTime: String
        # @param DayOfWeek: <p>数据检索重复日期，星期一到星期日。 1代表星期一、7代表星期天，与DayOfMonth，二选一</p>
        # @type DayOfWeek: String
        # @param DayOfMonth: <p>数据检索按月重复，每月1-31号，选择一天，每月将在这一天自动创建快照；例如1 代表1号；与DayOfWeek二选一</p>
        # @type DayOfMonth: String
        # @param Hour: <p>重复时间点,0-23，小时</p>
        # @type Hour: String
        # @param QueryCondition: <p>列表检索条件</p>
        # @type QueryCondition: String
        # @param UpdateTime: <p>修改时间</p><p>参数格式：2023-01-10 15:03:57</p>
        # @type UpdateTime: String

        attr_accessor :DataRetrievalName, :DataRetrievalId, :FileSystemId, :CompoundCondition, :CreateTime, :DayOfWeek, :DayOfMonth, :Hour, :QueryCondition, :UpdateTime

        def initialize(dataretrievalname=nil, dataretrievalid=nil, filesystemid=nil, compoundcondition=nil, createtime=nil, dayofweek=nil, dayofmonth=nil, hour=nil, querycondition=nil, updatetime=nil)
          @DataRetrievalName = dataretrievalname
          @DataRetrievalId = dataretrievalid
          @FileSystemId = filesystemid
          @CompoundCondition = compoundcondition
          @CreateTime = createtime
          @DayOfWeek = dayofweek
          @DayOfMonth = dayofmonth
          @Hour = hour
          @QueryCondition = querycondition
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @DataRetrievalName = params['DataRetrievalName']
          @DataRetrievalId = params['DataRetrievalId']
          @FileSystemId = params['FileSystemId']
          @CompoundCondition = params['CompoundCondition']
          @CreateTime = params['CreateTime']
          @DayOfWeek = params['DayOfWeek']
          @DayOfMonth = params['DayOfMonth']
          @Hour = params['Hour']
          @QueryCondition = params['QueryCondition']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 数据检索任务信息
      class DataRetrievalTaskInfo < TencentCloud::Common::AbstractModel
        # @param DataRetrievalTaskID: <p>数据检索任务ID<br>示例值：dataretrievaltask-123456</p>
        # @type DataRetrievalTaskID: String
        # @param DataRetrievalId: <p>迁移任务id<br>示例值：migrate-001</p>
        # @type DataRetrievalId: String
        # @param FileSystemId: <p>文件系统实例 ID，通过查询文件系统 DescribeCfsFileSystems 获取示例值：cfs-xxxxxx</p>
        # @type FileSystemId: String
        # @param CompoundCondition: <p>聚合检索条件<br>示例值：from entries|where size &gt;4096</p>
        # @type CompoundCondition: String
        # @param QueryCondition: <p>列表检索条件</p>
        # @type QueryCondition: String
        # @param CreateTime: <p>创建时间<br>示例值：2023-01-09 15:03:57</p>
        # @type CreateTime: String
        # @param State: <p>任务状态<br>已完成：completed<br>排队中：waiting<br>进行中：running<br>失败：failed</p>
        # @type State: String
        # @param FileNum: <p>文件数量<br>示例：1000</p>
        # @type FileNum: Integer
        # @param DirNum: <p>目录数量<br>示例：1000</p>
        # @type DirNum: Integer
        # @param Size: <p>总文件大小，单位KiB<br>示例：1024</p>
        # @type Size: Integer
        # @param FileList: <p>文件清单下载地址<br>示例值：https://xx-12345.cos.ap-shanghai.myqcloud.com/list.csv</p>
        # @type FileList: String
        # @param ErrorInfo: <p>检索错误提示。默认：Null，当Status为failed时，将提示信息展示给用户。</p>
        # @type ErrorInfo: String

        attr_accessor :DataRetrievalTaskID, :DataRetrievalId, :FileSystemId, :CompoundCondition, :QueryCondition, :CreateTime, :State, :FileNum, :DirNum, :Size, :FileList, :ErrorInfo

        def initialize(dataretrievaltaskid=nil, dataretrievalid=nil, filesystemid=nil, compoundcondition=nil, querycondition=nil, createtime=nil, state=nil, filenum=nil, dirnum=nil, size=nil, filelist=nil, errorinfo=nil)
          @DataRetrievalTaskID = dataretrievaltaskid
          @DataRetrievalId = dataretrievalid
          @FileSystemId = filesystemid
          @CompoundCondition = compoundcondition
          @QueryCondition = querycondition
          @CreateTime = createtime
          @State = state
          @FileNum = filenum
          @DirNum = dirnum
          @Size = size
          @FileList = filelist
          @ErrorInfo = errorinfo
        end

        def deserialize(params)
          @DataRetrievalTaskID = params['DataRetrievalTaskID']
          @DataRetrievalId = params['DataRetrievalId']
          @FileSystemId = params['FileSystemId']
          @CompoundCondition = params['CompoundCondition']
          @QueryCondition = params['QueryCondition']
          @CreateTime = params['CreateTime']
          @State = params['State']
          @FileNum = params['FileNum']
          @DirNum = params['DirNum']
          @Size = params['Size']
          @FileList = params['FileList']
          @ErrorInfo = params['ErrorInfo']
        end
      end

      # DeleteAccessCert请求参数结构体
      class DeleteAccessCertRequest < TencentCloud::Common::AbstractModel
        # @param CertId: 访问凭证ID
        # @type CertId: String

        attr_accessor :CertId

        def initialize(certid=nil)
          @CertId = certid
        end

        def deserialize(params)
          @CertId = params['CertId']
        end
      end

      # DeleteAccessCert返回参数结构体
      class DeleteAccessCertResponse < TencentCloud::Common::AbstractModel
        # @param CertId: 凭证唯一标识
        # @type CertId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CertId, :RequestId

        def initialize(certid=nil, requestid=nil)
          @CertId = certid
          @RequestId = requestid
        end

        def deserialize(params)
          @CertId = params['CertId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteAutoDeletePolicy请求参数结构体
      class DeleteAutoDeletePolicyRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统 ID</p>
        # @type FileSystemId: String
        # @param PolicyId: <p>自动清理策略ID</p>
        # @type PolicyId: String

        attr_accessor :FileSystemId, :PolicyId

        def initialize(filesystemid=nil, policyid=nil)
          @FileSystemId = filesystemid
          @PolicyId = policyid
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @PolicyId = params['PolicyId']
        end
      end

      # DeleteAutoDeletePolicy返回参数结构体
      class DeleteAutoDeletePolicyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteAutoSnapshotPolicy请求参数结构体
      class DeleteAutoSnapshotPolicyRequest < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 快照策略ID，查询快照策略接口获取,[DescribeAutoSnapshotPolicies](https://cloud.tencent.com/document/api/582/80208)
        # @type AutoSnapshotPolicyId: String

        attr_accessor :AutoSnapshotPolicyId

        def initialize(autosnapshotpolicyid=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
        end
      end

      # DeleteAutoSnapshotPolicy返回参数结构体
      class DeleteAutoSnapshotPolicyResponse < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 快照策略ID
        # @type AutoSnapshotPolicyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoSnapshotPolicyId, :RequestId

        def initialize(autosnapshotpolicyid=nil, requestid=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @RequestId = requestid
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCfsFileSystem请求参数结构体
      class DeleteCfsFileSystemRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID，通过[查询文件系统接口](https://cloud.tencent.com/document/api/582/38170)获取。说明，进行删除文件系统操作前需要先调用 DeleteMountTarget 接口删除该文件系统的挂载点，否则会删除失败。
        # @type FileSystemId: String

        attr_accessor :FileSystemId

        def initialize(filesystemid=nil)
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
        end
      end

      # DeleteCfsFileSystem返回参数结构体
      class DeleteCfsFileSystemResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteCfsPGroup请求参数结构体
      class DeleteCfsPGroupRequest < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组 ID，可通过[DescribeCfsPGroups接口](https://cloud.tencent.com/document/api/582/38157)获取
        # @type PGroupId: String

        attr_accessor :PGroupId

        def initialize(pgroupid=nil)
          @PGroupId = pgroupid
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
        end
      end

      # DeleteCfsPGroup返回参数结构体
      class DeleteCfsPGroupResponse < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组 ID
        # @type PGroupId: String
        # @param AppId: 用户 ID
        # @type AppId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PGroupId, :AppId, :RequestId

        def initialize(pgroupid=nil, appid=nil, requestid=nil)
          @PGroupId = pgroupid
          @AppId = appid
          @RequestId = requestid
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @AppId = params['AppId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCfsRule请求参数结构体
      class DeleteCfsRuleRequest < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组 ID，可通过[DescribeCfsPGroups接口](https://cloud.tencent.com/document/api/582/38157)获取
        # @type PGroupId: String
        # @param RuleId: 规则 ID，可通过[DescribeCfsRules](https://cloud.tencent.com/document/api/582/38156)接口获取
        # @type RuleId: String

        attr_accessor :PGroupId, :RuleId

        def initialize(pgroupid=nil, ruleid=nil)
          @PGroupId = pgroupid
          @RuleId = ruleid
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @RuleId = params['RuleId']
        end
      end

      # DeleteCfsRule返回参数结构体
      class DeleteCfsRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleId: 规则 ID
        # @type RuleId: String
        # @param PGroupId: 权限组 ID
        # @type PGroupId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleId, :PGroupId, :RequestId

        def initialize(ruleid=nil, pgroupid=nil, requestid=nil)
          @RuleId = ruleid
          @PGroupId = pgroupid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @PGroupId = params['PGroupId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCfsSnapshot请求参数结构体
      class DeleteCfsSnapshotRequest < TencentCloud::Common::AbstractModel
        # @param SnapshotId: 快照ID，可以通过[DescribeCfsSnapshots](https://cloud.tencent.com/document/api/582/80206) 查询获取
        # @type SnapshotId: String
        # @param SnapshotIds: 需要删除的文件系统快照ID 列表，快照ID，跟ID列表至少填一项
        # 快照ID，可以通过[DescribeCfsSnapshots](https://cloud.tencent.com/document/api/582/80206) 查询获取
        # @type SnapshotIds: Array

        attr_accessor :SnapshotId, :SnapshotIds

        def initialize(snapshotid=nil, snapshotids=nil)
          @SnapshotId = snapshotid
          @SnapshotIds = snapshotids
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
          @SnapshotIds = params['SnapshotIds']
        end
      end

      # DeleteCfsSnapshot返回参数结构体
      class DeleteCfsSnapshotResponse < TencentCloud::Common::AbstractModel
        # @param SnapshotId: 文件系统ID
        # @type SnapshotId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SnapshotId, :RequestId

        def initialize(snapshotid=nil, requestid=nil)
          @SnapshotId = snapshotid
          @RequestId = requestid
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteDataFlow请求参数结构体
      class DeleteDataFlowRequest < TencentCloud::Common::AbstractModel
        # @param DataFlowId: 数据流动管理 ID
        # @type DataFlowId: String
        # @param FileSystemId: 文件系统 ID ，通过查询文件系统 [DescribeCfsFileSystems](https://cloud.tencent.com/document/product/582/38170) 获取
        # @type FileSystemId: String

        attr_accessor :DataFlowId, :FileSystemId

        def initialize(dataflowid=nil, filesystemid=nil)
          @DataFlowId = dataflowid
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @DataFlowId = params['DataFlowId']
          @FileSystemId = params['FileSystemId']
        end
      end

      # DeleteDataFlow返回参数结构体
      class DeleteDataFlowResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteDataRetrieval请求参数结构体
      class DeleteDataRetrievalRequest < TencentCloud::Common::AbstractModel
        # @param DataRetrievalId: <p>数据检索 ID。可通过 DescribeDataRetrieval 接口获取。</p>
        # @type DataRetrievalId: String

        attr_accessor :DataRetrievalId

        def initialize(dataretrievalid=nil)
          @DataRetrievalId = dataretrievalid
        end

        def deserialize(params)
          @DataRetrievalId = params['DataRetrievalId']
        end
      end

      # DeleteDataRetrieval返回参数结构体
      class DeleteDataRetrievalResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteLifecyclePolicy请求参数结构体
      class DeleteLifecyclePolicyRequest < TencentCloud::Common::AbstractModel
        # @param LifecyclePolicyID: 生命周期管理策略ID
        # @type LifecyclePolicyID: String

        attr_accessor :LifecyclePolicyID

        def initialize(lifecyclepolicyid=nil)
          @LifecyclePolicyID = lifecyclepolicyid
        end

        def deserialize(params)
          @LifecyclePolicyID = params['LifecyclePolicyID']
        end
      end

      # DeleteLifecyclePolicy返回参数结构体
      class DeleteLifecyclePolicyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteMigrationTask请求参数结构体
      class DeleteMigrationTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 迁移任务ID
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteMigrationTask返回参数结构体
      class DeleteMigrationTaskResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteUserQuota请求参数结构体
      class DeleteUserQuotaRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统ID，通过查询文件系统列表获取；<a href="https://cloud.tencent.com/document/product/582/38170">DescribeCfsFileSystems</a></p>
        # @type FileSystemId: String
        # @param UserType: <p>指定配额类型，包括Uid（按用户ID限制）、Gid（按用户组ID限制）、Dir（按目录限制）</p>
        # @type UserType: String
        # @param UserId: <p>UID/GID信息，和DirectoryPath参数，两者必须填写一个</p>
        # @type UserId: String
        # @param DirectoryPath: <p>需删除配额的目录路径，必须以 /cfs/ 开头，代表文件存储实例内部的逻辑路径，而非本地挂载点路径。该参数与 UserId 参数至少填写一个。<br>示例：</p><ul><li>若挂载的是CFS根目录 /，需删除挂载路径下 test1/test2 的配额，则入参值为 /cfs/test1/test2</li><li>若挂载的是CFS子目录 /subdir，需删除挂载路径下 test1/test2 的配额，则入参值为 /cfs/subdir/test1/test2</li></ul>
        # @type DirectoryPath: String

        attr_accessor :FileSystemId, :UserType, :UserId, :DirectoryPath

        def initialize(filesystemid=nil, usertype=nil, userid=nil, directorypath=nil)
          @FileSystemId = filesystemid
          @UserType = usertype
          @UserId = userid
          @DirectoryPath = directorypath
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @UserType = params['UserType']
          @UserId = params['UserId']
          @DirectoryPath = params['DirectoryPath']
        end
      end

      # DeleteUserQuota返回参数结构体
      class DeleteUserQuotaResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeAccessCerts请求参数结构体
      class DescribeAccessCertsRequest < TencentCloud::Common::AbstractModel
        # @param CertDesc: <p>访问凭证描述</p>
        # @type CertDesc: String
        # @param CertIds: <p>访问凭证ID列表</p>
        # @type CertIds: Array
        # @param Offset: <p>起始位置</p>
        # @type Offset: Integer
        # @param Limit: <p>长度</p>
        # @type Limit: Integer

        attr_accessor :CertDesc, :CertIds, :Offset, :Limit

        def initialize(certdesc=nil, certids=nil, offset=nil, limit=nil)
          @CertDesc = certdesc
          @CertIds = certids
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @CertDesc = params['CertDesc']
          @CertIds = params['CertIds']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAccessCerts返回参数结构体
      class DescribeAccessCertsResponse < TencentCloud::Common::AbstractModel
        # @param Certs: <p>访问凭证列表</p>
        # @type Certs: Array
        # @param TotalCount: <p>访问凭证数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Certs, :TotalCount, :RequestId

        def initialize(certs=nil, totalcount=nil, requestid=nil)
          @Certs = certs
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Certs'].nil?
            @Certs = []
            params['Certs'].each do |i|
              cfscerts_tmp = CFSCerts.new
              cfscerts_tmp.deserialize(i)
              @Certs << cfscerts_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoDeletePolicies请求参数结构体
      class DescribeAutoDeletePoliciesRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统 ID</p>
        # @type FileSystemId: String
        # @param Offset: <p>分页偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>分页大小</p>
        # @type Limit: Integer

        attr_accessor :FileSystemId, :Offset, :Limit

        def initialize(filesystemid=nil, offset=nil, limit=nil)
          @FileSystemId = filesystemid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAutoDeletePolicies返回参数结构体
      class DescribeAutoDeletePoliciesResponse < TencentCloud::Common::AbstractModel
        # @param Policies: <p>自动清理策略列表</p>
        # @type Policies: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Policies, :TotalCount, :RequestId

        def initialize(policies=nil, totalcount=nil, requestid=nil)
          @Policies = policies
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Policies'].nil?
            @Policies = []
            params['Policies'].each do |i|
              autodeletepolicy_tmp = AutoDeletePolicy.new
              autodeletepolicy_tmp.deserialize(i)
              @Policies << autodeletepolicy_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoSnapshotPolicies请求参数结构体
      class DescribeAutoSnapshotPoliciesRequest < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 快照策略ID
        # @type AutoSnapshotPolicyId: String
        # @param Offset: 分页码
        # @type Offset: Integer
        # @param Limit: 页面长
        # @type Limit: Integer
        # @param Filters: 过滤条件
        # @type Filters: Array
        # @param Order: 升序，降序
        # @type Order: String
        # @param OrderField: 排序字段
        # @type OrderField: String

        attr_accessor :AutoSnapshotPolicyId, :Offset, :Limit, :Filters, :Order, :OrderField

        def initialize(autosnapshotpolicyid=nil, offset=nil, limit=nil, filters=nil, order=nil, orderfield=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @Order = order
          @OrderField = orderfield
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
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
          @Order = params['Order']
          @OrderField = params['OrderField']
        end
      end

      # DescribeAutoSnapshotPolicies返回参数结构体
      class DescribeAutoSnapshotPoliciesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 快照策略总个数
        # @type TotalCount: Integer
        # @param AutoSnapshotPolicies: 快照策略信息
        # @type AutoSnapshotPolicies: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :AutoSnapshotPolicies, :RequestId

        def initialize(totalcount=nil, autosnapshotpolicies=nil, requestid=nil)
          @TotalCount = totalcount
          @AutoSnapshotPolicies = autosnapshotpolicies
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['AutoSnapshotPolicies'].nil?
            @AutoSnapshotPolicies = []
            params['AutoSnapshotPolicies'].each do |i|
              autosnapshotpolicyinfo_tmp = AutoSnapshotPolicyInfo.new
              autosnapshotpolicyinfo_tmp.deserialize(i)
              @AutoSnapshotPolicies << autosnapshotpolicyinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAvailableZoneInfo请求参数结构体
      class DescribeAvailableZoneInfoRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeAvailableZoneInfo返回参数结构体
      class DescribeAvailableZoneInfoResponse < TencentCloud::Common::AbstractModel
        # @param RegionZones: <p>各可用区的资源售卖情况以及支持的存储类型、存储协议等信息</p>
        # @type RegionZones: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RegionZones, :RequestId

        def initialize(regionzones=nil, requestid=nil)
          @RegionZones = regionzones
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RegionZones'].nil?
            @RegionZones = []
            params['RegionZones'].each do |i|
              availableregion_tmp = AvailableRegion.new
              availableregion_tmp.deserialize(i)
              @RegionZones << availableregion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBucketList请求参数结构体
      class DescribeBucketListRequest < TencentCloud::Common::AbstractModel
        # @param SrcService: 数据源服务商。COS: 腾讯云COS，OSS: 阿里云OSS，OBS:华为云OBS
        # @type SrcService: String
        # @param SrcSecretId: 数据源账号的SecretId
        # @type SrcSecretId: String
        # @param SrcSecretKey: 数据源账号的SecretKey
        # @type SrcSecretKey: String

        attr_accessor :SrcService, :SrcSecretId, :SrcSecretKey

        def initialize(srcservice=nil, srcsecretid=nil, srcsecretkey=nil)
          @SrcService = srcservice
          @SrcSecretId = srcsecretid
          @SrcSecretKey = srcsecretkey
        end

        def deserialize(params)
          @SrcService = params['SrcService']
          @SrcSecretId = params['SrcSecretId']
          @SrcSecretKey = params['SrcSecretKey']
        end
      end

      # DescribeBucketList返回参数结构体
      class DescribeBucketListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 桶的数量
        # @type TotalCount: Integer
        # @param BucketList: 桶列表
        # @type BucketList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :BucketList, :RequestId

        def initialize(totalcount=nil, bucketlist=nil, requestid=nil)
          @TotalCount = totalcount
          @BucketList = bucketlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['BucketList'].nil?
            @BucketList = []
            params['BucketList'].each do |i|
              bucketinfo_tmp = BucketInfo.new
              bucketinfo_tmp.deserialize(i)
              @BucketList << bucketinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfsFileSystemClients请求参数结构体
      class DescribeCfsFileSystemClientsRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID，通过[查询文件系统接口](https://cloud.tencent.com/document/api/582/38170)获取
        # @type FileSystemId: String
        # @param Offset: Offset 分页码，默认为0
        # @type Offset: Integer
        # @param Limit: Limit 页面大小，默认为10，最大值为100
        # @type Limit: Integer

        attr_accessor :FileSystemId, :Offset, :Limit

        def initialize(filesystemid=nil, offset=nil, limit=nil)
          @FileSystemId = filesystemid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeCfsFileSystemClients返回参数结构体
      class DescribeCfsFileSystemClientsResponse < TencentCloud::Common::AbstractModel
        # @param ClientList: 客户端列表
        # @type ClientList: Array
        # @param TotalCount: 文件系统总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ClientList, :TotalCount, :RequestId

        def initialize(clientlist=nil, totalcount=nil, requestid=nil)
          @ClientList = clientlist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ClientList'].nil?
            @ClientList = []
            params['ClientList'].each do |i|
              filesystemclient_tmp = FileSystemClient.new
              filesystemclient_tmp.deserialize(i)
              @ClientList << filesystemclient_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfsFileSystems请求参数结构体
      class DescribeCfsFileSystemsRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统 ID</p>
        # @type FileSystemId: String
        # @param VpcId: <p>私有网络（VPC） ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网 ID</p>
        # @type SubnetId: String
        # @param Offset: <p>Offset 分页码,默认0</p>
        # @type Offset: Integer
        # @param Limit: <p>Limit 页面大小，默认10</p>
        # @type Limit: Integer
        # @param CreationToken: <p>用户自定义名称</p>
        # @type CreationToken: String
        # @param Filters: <p>过滤条件。<br><br><li>Protocol - Array of String - 是否必填：否 -（过滤条件）按协议过滤。(NFS | CIFS | TURBO) </li><br><br><li>StorageType - Array of String - 是否必填：否 -（过滤条件）按存储类型过滤。(SD | HP | TB | TP | THP) </li><br><br><li>LifeCycleState - Array of String - 是否必填：否 -（过滤条件）按生命周期过滤。(creating | create_failed | available | deleting | delete_failed | upgrading | unserviced | expanding) </li><br><br><li>Zone - Array of String - 是否必填：否 -（过滤条件）按可用区过滤。(例如：ap-guangzhou-3) </li><br><br><li>IpAddress - Array of String - 是否必填：否 -（过滤条件）按导出点IP地址过滤。(例如：10.0.0.3) </li><br><br><li>PGroupId - Array of String - 是否必填：否 -（过滤条件）按权限组ID过滤。(例如：pgroup-xxxxxrxt) </li><br><br><li>PGroupName - Array of String - 是否必填：否 -（过滤条件）按权限组名称过滤。(例如：默认权限组) </li><br><br><li>Scenario- Array of String - 是否必填：否 -（过滤条件）按权限组名称过滤。(例如：AgentSandbox) </li></p>
        # @type Filters: Array
        # @param Tags: <p>标签</p>
        # @type Tags: Array

        attr_accessor :FileSystemId, :VpcId, :SubnetId, :Offset, :Limit, :CreationToken, :Filters, :Tags

        def initialize(filesystemid=nil, vpcid=nil, subnetid=nil, offset=nil, limit=nil, creationtoken=nil, filters=nil, tags=nil)
          @FileSystemId = filesystemid
          @VpcId = vpcid
          @SubnetId = subnetid
          @Offset = offset
          @Limit = limit
          @CreationToken = creationtoken
          @Filters = filters
          @Tags = tags
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @CreationToken = params['CreationToken']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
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
        end
      end

      # DescribeCfsFileSystems返回参数结构体
      class DescribeCfsFileSystemsResponse < TencentCloud::Common::AbstractModel
        # @param FileSystems: <p>文件系统信息</p>
        # @type FileSystems: Array
        # @param TotalCount: <p>文件系统总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FileSystems, :TotalCount, :RequestId

        def initialize(filesystems=nil, totalcount=nil, requestid=nil)
          @FileSystems = filesystems
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['FileSystems'].nil?
            @FileSystems = []
            params['FileSystems'].each do |i|
              filesysteminfo_tmp = FileSystemInfo.new
              filesysteminfo_tmp.deserialize(i)
              @FileSystems << filesysteminfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfsPGroups请求参数结构体
      class DescribeCfsPGroupsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCfsPGroups返回参数结构体
      class DescribeCfsPGroupsResponse < TencentCloud::Common::AbstractModel
        # @param PGroupList: 权限组信息列表
        # @type PGroupList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PGroupList, :RequestId

        def initialize(pgrouplist=nil, requestid=nil)
          @PGroupList = pgrouplist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PGroupList'].nil?
            @PGroupList = []
            params['PGroupList'].each do |i|
              pgroupinfo_tmp = PGroupInfo.new
              pgroupinfo_tmp.deserialize(i)
              @PGroupList << pgroupinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfsRules请求参数结构体
      class DescribeCfsRulesRequest < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组 ID，可通过[DescribeCfsPGroups接口](https://cloud.tencent.com/document/api/582/38157)获取
        # @type PGroupId: String

        attr_accessor :PGroupId

        def initialize(pgroupid=nil)
          @PGroupId = pgroupid
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
        end
      end

      # DescribeCfsRules返回参数结构体
      class DescribeCfsRulesResponse < TencentCloud::Common::AbstractModel
        # @param RuleList: 权限组规则列表
        # @type RuleList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleList, :RequestId

        def initialize(rulelist=nil, requestid=nil)
          @RuleList = rulelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              pgroupruleinfo_tmp = PGroupRuleInfo.new
              pgroupruleinfo_tmp.deserialize(i)
              @RuleList << pgroupruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfsServiceStatus请求参数结构体
      class DescribeCfsServiceStatusRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCfsServiceStatus返回参数结构体
      class DescribeCfsServiceStatusResponse < TencentCloud::Common::AbstractModel
        # @param CfsServiceStatus: 该用户当前 CFS 服务的状态，none 为未开通，creating 为开通中，created 为已开通
        # @type CfsServiceStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CfsServiceStatus, :RequestId

        def initialize(cfsservicestatus=nil, requestid=nil)
          @CfsServiceStatus = cfsservicestatus
          @RequestId = requestid
        end

        def deserialize(params)
          @CfsServiceStatus = params['CfsServiceStatus']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfsSnapshotOverview请求参数结构体
      class DescribeCfsSnapshotOverviewRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCfsSnapshotOverview返回参数结构体
      class DescribeCfsSnapshotOverviewResponse < TencentCloud::Common::AbstractModel
        # @param StatisticsList: 统计信息
        # @type StatisticsList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StatisticsList, :RequestId

        def initialize(statisticslist=nil, requestid=nil)
          @StatisticsList = statisticslist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['StatisticsList'].nil?
            @StatisticsList = []
            params['StatisticsList'].each do |i|
              snapshotstatistics_tmp = SnapshotStatistics.new
              snapshotstatistics_tmp.deserialize(i)
              @StatisticsList << snapshotstatistics_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfsSnapshots请求参数结构体
      class DescribeCfsSnapshotsRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID，通过查询文件系统 [DescribeCfsFileSystems](https://cloud.tencent.com/document/product/582/38170) 获取
        # @type FileSystemId: String
        # @param SnapshotId: 快照 ID
        # @type SnapshotId: String
        # @param Offset: 分页起始位置，默认为0
        # @type Offset: Integer
        # @param Limit: 页面长度，默认为20
        # @type Limit: Integer
        # @param Filters: 过滤条件。
        # <br>SnapshotId - Array of String - 是否必填：否 -（过滤条件）按快照ID过滤。
        # <br>SnapshotName - Array of String - 是否必填：否 -（过滤条件）按照快照名称过滤。
        # <br>FileSystemId - Array of String - 是否必填：否 -（过滤条件）按文件系统ID过滤。
        # <br>FsName - Array of String - 是否必填：否 -（过滤条件）按文件系统名过滤。
        # <br>Status - Array of String - 是否必填：否 -（过滤条件）按照快照状态过滤。状态分类：creating：创建中 | available：运行中 | deleting：删除中 | rollbacking_new：由快照创建新文件系统中 | create-failed：创建失败。
        # <br>tag-key - Array of String - 是否必填：否 -（过滤条件）按照标签键进行过滤。
        # <br>tag:tag-key - Array of String - 是否必填：否 -（过滤条件）按照标签键值对进行过滤。 tag-key 使用具体的标签键进行替换。
        # @type Filters: Array
        # @param OrderField: 按创建时间排序取值
        # @type OrderField: String
        # @param Order: 排序；升序或者降序
        # @type Order: String

        attr_accessor :FileSystemId, :SnapshotId, :Offset, :Limit, :Filters, :OrderField, :Order

        def initialize(filesystemid=nil, snapshotid=nil, offset=nil, limit=nil, filters=nil, orderfield=nil, order=nil)
          @FileSystemId = filesystemid
          @SnapshotId = snapshotid
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @OrderField = orderfield
          @Order = order
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @SnapshotId = params['SnapshotId']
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
          @OrderField = params['OrderField']
          @Order = params['Order']
        end
      end

      # DescribeCfsSnapshots返回参数结构体
      class DescribeCfsSnapshotsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总个数
        # @type TotalCount: Integer
        # @param Snapshots: 快照信息描述
        # @type Snapshots: Array
        # @param TotalSize: 快照列表快照汇总
        # @type TotalSize: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Snapshots, :TotalSize, :RequestId

        def initialize(totalcount=nil, snapshots=nil, totalsize=nil, requestid=nil)
          @TotalCount = totalcount
          @Snapshots = snapshots
          @TotalSize = totalsize
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Snapshots'].nil?
            @Snapshots = []
            params['Snapshots'].each do |i|
              snapshotinfo_tmp = SnapshotInfo.new
              snapshotinfo_tmp.deserialize(i)
              @Snapshots << snapshotinfo_tmp
            end
          end
          @TotalSize = params['TotalSize']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDataFlow请求参数结构体
      class DescribeDataFlowRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID ，通过查询文件系统 [DescribeCfsFileSystems](https://cloud.tencent.com/document/product/582/38170) 获取
        # @type FileSystemId: String
        # @param DataFlowId: 数据流动 ID ，由创建数据流动返回
        # @type DataFlowId: String
        # @param Limit: 每次查询返回值个数，默认20；最大100
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0
        # @type Offset: Integer
        # @param CfsVersion: 文件系统版本；版本号：v1.5，v3.0，v3.1，v4.0
        # @type CfsVersion: String

        attr_accessor :FileSystemId, :DataFlowId, :Limit, :Offset, :CfsVersion

        def initialize(filesystemid=nil, dataflowid=nil, limit=nil, offset=nil, cfsversion=nil)
          @FileSystemId = filesystemid
          @DataFlowId = dataflowid
          @Limit = limit
          @Offset = offset
          @CfsVersion = cfsversion
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @DataFlowId = params['DataFlowId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @CfsVersion = params['CfsVersion']
        end
      end

      # DescribeDataFlow返回参数结构体
      class DescribeDataFlowResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数量
        # @type TotalCount: Integer
        # @param DataFlows: 无
        # @type DataFlows: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DataFlows, :RequestId

        def initialize(totalcount=nil, dataflows=nil, requestid=nil)
          @TotalCount = totalcount
          @DataFlows = dataflows
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataFlows'].nil?
            @DataFlows = []
            params['DataFlows'].each do |i|
              dataflowinfo_tmp = DataFlowInfo.new
              dataflowinfo_tmp.deserialize(i)
              @DataFlows << dataflowinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDataRetrieval请求参数结构体
      class DescribeDataRetrievalRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>分页偏移量，默认值为 0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为 20，最大值为 100。</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件列表。支持的过滤字段：FileSystemId（文件系统 ID）、DataRetrievalId（数据检索 ID）、Name（数据检索名称，支持模糊搜索）。最多支持 10 个。</p>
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

      # DescribeDataRetrieval返回参数结构体
      class DescribeDataRetrievalResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>数据检索总数。</p>
        # @type TotalCount: Integer
        # @param DataRetrievals: <p>数据检索策略的详细信息</p>
        # @type DataRetrievals: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DataRetrievals, :RequestId

        def initialize(totalcount=nil, dataretrievals=nil, requestid=nil)
          @TotalCount = totalcount
          @DataRetrievals = dataretrievals
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataRetrievals'].nil?
            @DataRetrievals = []
            params['DataRetrievals'].each do |i|
              dataretrievalinfo_tmp = DataRetrievalInfo.new
              dataretrievalinfo_tmp.deserialize(i)
              @DataRetrievals << dataretrievalinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDataRetrievalTask请求参数结构体
      class DescribeDataRetrievalTaskRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>开始时间。须早于 EndTime ，仅支持查询最近3个月内的任务数据</p><p>参数格式：2024-11-19 10:15:37</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间。须晚于 StartTime ，仅支持查询最近3个月内的任务数据。</p><p>参数格式：2024-10-  19 10:15:37</p>
        # @type EndTime: String
        # @param DataRetrievalId: <p>数据检索ID示例值：dataretrieval-123456</p>
        # @type DataRetrievalId: String
        # @param Offset: <p>分页的偏移量，默认值为0。 示例值：0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。 示例值：20</p>
        # @type Limit: Integer
        # @param Filters: <p>DataRetrievalTaskID按照【数据检索任务id】进行过滤。类型：String</p>
        # @type Filters: Array

        attr_accessor :StartTime, :EndTime, :DataRetrievalId, :Offset, :Limit, :Filters

        def initialize(starttime=nil, endtime=nil, dataretrievalid=nil, offset=nil, limit=nil, filters=nil)
          @StartTime = starttime
          @EndTime = endtime
          @DataRetrievalId = dataretrievalid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @DataRetrievalId = params['DataRetrievalId']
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

      # DescribeDataRetrievalTask返回参数结构体
      class DescribeDataRetrievalTaskResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>数据检索任务总量 示例值：0</p>
        # @type TotalCount: Integer
        # @param DataRetrievalTasks: <p>检索任务详情</p>
        # @type DataRetrievalTasks: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DataRetrievalTasks, :RequestId

        def initialize(totalcount=nil, dataretrievaltasks=nil, requestid=nil)
          @TotalCount = totalcount
          @DataRetrievalTasks = dataretrievaltasks
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataRetrievalTasks'].nil?
            @DataRetrievalTasks = []
            params['DataRetrievalTasks'].each do |i|
              dataretrievaltaskinfo_tmp = DataRetrievalTaskInfo.new
              dataretrievaltaskinfo_tmp.deserialize(i)
              @DataRetrievalTasks << dataretrievaltaskinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLifecycleDataTask请求参数结构体
      class DescribeLifecycleDataTaskRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 开始时间。须早于 EndTime ，仅支持查询最近3个月内的任务数据。
        # @type StartTime: String
        # @param EndTime: 结束时间。须晚于 StartTime ，仅支持查询最近3个月内的任务数据。
        # @type EndTime: String
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param Offset: Offset 分页码
        # @type Offset: Integer
        # @param Limit: Limit 页面大小
        # @type Limit: Integer
        # @param Filters: 过滤条件，TaskName，FileSystemId，Type
        # @type Filters: Array
        # @param CfsVersion: 文件系统版本；v3.1: pcfs/hifs v4.0:Turbo
        # @type CfsVersion: String

        attr_accessor :StartTime, :EndTime, :TaskId, :Offset, :Limit, :Filters, :CfsVersion

        def initialize(starttime=nil, endtime=nil, taskid=nil, offset=nil, limit=nil, filters=nil, cfsversion=nil)
          @StartTime = starttime
          @EndTime = endtime
          @TaskId = taskid
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @CfsVersion = cfsversion
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TaskId = params['TaskId']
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
          @CfsVersion = params['CfsVersion']
        end
      end

      # DescribeLifecycleDataTask返回参数结构体
      class DescribeLifecycleDataTaskResponse < TencentCloud::Common::AbstractModel
        # @param LifecycleDataTask: 任务数组
        # @type LifecycleDataTask: Array
        # @param TotalCount: 查询结果总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LifecycleDataTask, :TotalCount, :RequestId

        def initialize(lifecycledatatask=nil, totalcount=nil, requestid=nil)
          @LifecycleDataTask = lifecycledatatask
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LifecycleDataTask'].nil?
            @LifecycleDataTask = []
            params['LifecycleDataTask'].each do |i|
              lifecycledatataskinfo_tmp = LifecycleDataTaskInfo.new
              lifecycledatataskinfo_tmp.deserialize(i)
              @LifecycleDataTask << lifecycledatataskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLifecyclePolicies请求参数结构体
      class DescribeLifecyclePoliciesRequest < TencentCloud::Common::AbstractModel
        # @param LifecyclePolicyName: 生命周期管理策略名称
        # @type LifecyclePolicyName: String
        # @param PageSize: 每个分页包含的生命周期管理策略个数
        # @type PageSize: Integer
        # @param PageNumber: 列表的分页页码
        # @type PageNumber: Integer
        # @param FileSystemId: 文件系统ID
        # @type FileSystemId: String
        # @param LifecyclePolicyID: 生命周期管理策略ID
        # @type LifecyclePolicyID: String

        attr_accessor :LifecyclePolicyName, :PageSize, :PageNumber, :FileSystemId, :LifecyclePolicyID

        def initialize(lifecyclepolicyname=nil, pagesize=nil, pagenumber=nil, filesystemid=nil, lifecyclepolicyid=nil)
          @LifecyclePolicyName = lifecyclepolicyname
          @PageSize = pagesize
          @PageNumber = pagenumber
          @FileSystemId = filesystemid
          @LifecyclePolicyID = lifecyclepolicyid
        end

        def deserialize(params)
          @LifecyclePolicyName = params['LifecyclePolicyName']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @FileSystemId = params['FileSystemId']
          @LifecyclePolicyID = params['LifecyclePolicyID']
        end
      end

      # DescribeLifecyclePolicies返回参数结构体
      class DescribeLifecyclePoliciesResponse < TencentCloud::Common::AbstractModel
        # @param PageNumber: 列表的分页页码
        # @type PageNumber: Integer
        # @param PageSize: 每个分页包含的生命周期管理策略个数
        # @type PageSize: Integer
        # @param TotalCount: 生命周期管理策略总数
        # @type TotalCount: Integer
        # @param LifecyclePolicies: 生命周期管理策略列表
        # @type LifecyclePolicies: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PageNumber, :PageSize, :TotalCount, :LifecyclePolicies, :RequestId

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, lifecyclepolicies=nil, requestid=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @LifecyclePolicies = lifecyclepolicies
          @RequestId = requestid
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          unless params['LifecyclePolicies'].nil?
            @LifecyclePolicies = []
            params['LifecyclePolicies'].each do |i|
              lifecyclepolicy_tmp = LifecyclePolicy.new
              lifecyclepolicy_tmp.deserialize(i)
              @LifecyclePolicies << lifecyclepolicy_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMigrationTasks请求参数结构体
      class DescribeMigrationTasksRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer
        # @param Filters: <br><li> taskId按照【迁移任务id】进行过滤。类型：String必选：否<br></li><br><li>  taskName按照【迁移任务名字】进行模糊搜索过滤。类型：String必选：否每次请求的Filters的上限为10，Filter.Values的上限为100。</li>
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

      # DescribeMigrationTasks返回参数结构体
      class DescribeMigrationTasksResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 迁移任务的总数量
        # @type TotalCount: Integer
        # @param MigrationTasks: 迁移任务详情
        # @type MigrationTasks: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :MigrationTasks, :RequestId

        def initialize(totalcount=nil, migrationtasks=nil, requestid=nil)
          @TotalCount = totalcount
          @MigrationTasks = migrationtasks
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['MigrationTasks'].nil?
            @MigrationTasks = []
            params['MigrationTasks'].each do |i|
              migrationtaskinfo_tmp = MigrationTaskInfo.new
              migrationtaskinfo_tmp.deserialize(i)
              @MigrationTasks << migrationtaskinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMountTargets请求参数结构体
      class DescribeMountTargetsRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID，[查询文件系统列表](https://cloud.tencent.com/document/api/582/38170)可以获得id
        # @type FileSystemId: String

        attr_accessor :FileSystemId

        def initialize(filesystemid=nil)
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
        end
      end

      # DescribeMountTargets返回参数结构体
      class DescribeMountTargetsResponse < TencentCloud::Common::AbstractModel
        # @param MountTargets: 挂载点详情
        # @type MountTargets: Array
        # @param NumberOfMountTargets: 挂载点数量
        # @type NumberOfMountTargets: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MountTargets, :NumberOfMountTargets, :RequestId

        def initialize(mounttargets=nil, numberofmounttargets=nil, requestid=nil)
          @MountTargets = mounttargets
          @NumberOfMountTargets = numberofmounttargets
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MountTargets'].nil?
            @MountTargets = []
            params['MountTargets'].each do |i|
              mountinfo_tmp = MountInfo.new
              mountinfo_tmp.deserialize(i)
              @MountTargets << mountinfo_tmp
            end
          end
          @NumberOfMountTargets = params['NumberOfMountTargets']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSnapshotOperationLogs请求参数结构体
      class DescribeSnapshotOperationLogsRequest < TencentCloud::Common::AbstractModel
        # @param SnapshotId: 快照ID，可以通过[DescribeCfsSnapshots](https://cloud.tencent.com/document/api/582/80206) 查询获取
        # @type SnapshotId: String
        # @param StartTime: 起始时间，格式“YYYY-MM-DD hh:mm:ss”
        # @type StartTime: String
        # @param EndTime: 结束时间，格式“YYYY-MM-DD hh:mm:ss”
        # @type EndTime: String

        attr_accessor :SnapshotId, :StartTime, :EndTime

        def initialize(snapshotid=nil, starttime=nil, endtime=nil)
          @SnapshotId = snapshotid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeSnapshotOperationLogs返回参数结构体
      class DescribeSnapshotOperationLogsResponse < TencentCloud::Common::AbstractModel
        # @param SnapshotId: 快照ID
        # @type SnapshotId: String
        # @param SnapshotOperates: 操作日志
        # @type SnapshotOperates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SnapshotId, :SnapshotOperates, :RequestId

        def initialize(snapshotid=nil, snapshotoperates=nil, requestid=nil)
          @SnapshotId = snapshotid
          @SnapshotOperates = snapshotoperates
          @RequestId = requestid
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
          unless params['SnapshotOperates'].nil?
            @SnapshotOperates = []
            params['SnapshotOperates'].each do |i|
              snapshotoperatelog_tmp = SnapshotOperateLog.new
              snapshotoperatelog_tmp.deserialize(i)
              @SnapshotOperates << snapshotoperatelog_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserQuota请求参数结构体
      class DescribeUserQuotaRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID,通过[查询文件系统列表](https://cloud.tencent.com/document/api/582/38170)获取
        # @type FileSystemId: String
        # @param Filters: 过滤条件。
        # UserType - Array of String - 是否必填：否 -（过滤条件）按配额类型过滤。(Uid|Gid|Dir，分别对应用户，用户组，目录 )
        # UserId- Array of String - 是否必填：否 -（过滤条件）按用户id过滤。
        # @type Filters: Array
        # @param Offset: Offset 分页码，默认值0
        # @type Offset: Integer
        # @param Limit: Limit 页面大小，可填范围为大于0的整数，默认值是10
        # @type Limit: Integer

        attr_accessor :FileSystemId, :Filters, :Offset, :Limit

        def initialize(filesystemid=nil, filters=nil, offset=nil, limit=nil)
          @FileSystemId = filesystemid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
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

      # DescribeUserQuota返回参数结构体
      class DescribeUserQuotaResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: UserQuota条目总数
        # @type TotalCount: Integer
        # @param UserQuotaInfo: UserQuota条目
        # @type UserQuotaInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :UserQuotaInfo, :RequestId

        def initialize(totalcount=nil, userquotainfo=nil, requestid=nil)
          @TotalCount = totalcount
          @UserQuotaInfo = userquotainfo
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['UserQuotaInfo'].nil?
            @UserQuotaInfo = []
            params['UserQuotaInfo'].each do |i|
              userquota_tmp = UserQuota.new
              userquota_tmp.deserialize(i)
              @UserQuotaInfo << userquota_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DoDirectoryOperation请求参数结构体
      class DoDirectoryOperationRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统 ID。当前仅 Turbo 系列文件系统支持调用此接口，通用系列文件系统（含增强型）不支持调用。</p>
        # @type FileSystemId: String
        # @param OpetationType: <p>create：创建目录，等同于mkdir。<br>check：确认目录是否存在，等同于stat。<br>move：对文件/目录进行重命名，等同于mv。</p>
        # @type OpetationType: String
        # @param DirectoryPath: <p>系统会默认递归创建路径中的所有父级目录。路径必须从 /cfs/ 开始，代表文件存储实例内部的逻辑路径，而非本地挂载点路径。<br>示例：</p><ul><li><p>若操作为 create/check</p><ul><li>若挂载的是CFS根目录 /，需在挂载路径下创建/检查是否存在 test1/test2，则入参值为 /cfs/test1/test2</li><li>若挂载的是CFS子目录 /subdir，需在挂载路径下创建/检查是否存在 test1/test2，则入参值为 /cfs/subdir/test1/test2</li></ul></li><li><p>若操作为 move</p><ul><li>若挂载的是CFS根目录 /，需在挂载路径下移动 test1/test2 下的文件到 DestPath，则入参值为 /cfs/test1/test2</li><li>若挂载的是CFS子目录 /subdir，需在挂载路径下挂载路径下移动 test1/test2 下的文件到 DestPath，则入参值为 /cfs/subdir/test1/test2</li></ul></li></ul>
        # @type DirectoryPath: String
        # @param Mode: <p>创建目录的权限，若不传，默认为0755。若OperationType为 check，此值无实际意义。</p>
        # @type Mode: String
        # @param DestPath: <p>mv 操作的目标目录路径，必须以 /cfs/ 开头，代表文件存储实例内部的逻辑路径，而非本地挂载点路径。<br>示例：</p><ul><li>若挂载的是CFS根目录 /，需将 DirectoryPath 下的文件移动到挂载路径下的 test3/test4，则入参值为 /cfs/test3/test4</li><li>若挂载的是CFS子目录 /subdir，需将 DirectoryPath 下的文件移动到挂载路径下的 test3/test4，则入参值为 /cfs/subdir/ test3/test4</li></ul>
        # @type DestPath: String

        attr_accessor :FileSystemId, :OpetationType, :DirectoryPath, :Mode, :DestPath

        def initialize(filesystemid=nil, opetationtype=nil, directorypath=nil, mode=nil, destpath=nil)
          @FileSystemId = filesystemid
          @OpetationType = opetationtype
          @DirectoryPath = directorypath
          @Mode = mode
          @DestPath = destpath
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @OpetationType = params['OpetationType']
          @DirectoryPath = params['DirectoryPath']
          @Mode = params['Mode']
          @DestPath = params['DestPath']
        end
      end

      # DoDirectoryOperation返回参数结构体
      class DoDirectoryOperationResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>1:成功 0:失败。创建目录的操作，1表示创建成功，0表示创建失败。  确认目录是否存在的操作，1表示目录存在，0表示目录不存在。此外，创建目录操作若目录已存在，也会返回创建成功。</p>
        # @type Result: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # DownloadAccessCert请求参数结构体
      class DownloadAccessCertRequest < TencentCloud::Common::AbstractModel
        # @param CertId: <p>访问凭证ID</p>
        # @type CertId: String
        # @param AccessMode: <p>凭证读写类型。其中，通用凭证控制仅支持下载读写凭证，配置 RO 下载将不生效，文件后缀为.pem；Turbo凭证支持下载读写凭证、只读凭证，文件后缀.key。</p><p>枚举值：</p><ul><li>RO： 只读凭证，仅Turbo系列文件系统支持，通用系列文件凭证配置后不生效。</li><li>RW： 读写凭证。</li></ul><p>默认值：RW</p>
        # @type AccessMode: String

        attr_accessor :CertId, :AccessMode

        def initialize(certid=nil, accessmode=nil)
          @CertId = certid
          @AccessMode = accessmode
        end

        def deserialize(params)
          @CertId = params['CertId']
          @AccessMode = params['AccessMode']
        end
      end

      # DownloadAccessCert返回参数结构体
      class DownloadAccessCertResponse < TencentCloud::Common::AbstractModel
        # @param CertData: <p>访问凭证</p>
        # @type CertData: String
        # @param CertId: <p>访问凭证ID</p>
        # @type CertId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CertData, :CertId, :RequestId

        def initialize(certdata=nil, certid=nil, requestid=nil)
          @CertData = certdata
          @CertId = certid
          @RequestId = requestid
        end

        def deserialize(params)
          @CertData = params['CertData']
          @CertId = params['CertId']
          @RequestId = params['RequestId']
        end
      end

      # 购买完额外性能之后的值
      class ExstraPerformanceInfo < TencentCloud::Common::AbstractModel
        # @param Type: fixed: 最终值固定
        # @type Type: String
        # @param Performance: 额外购买的CFS性能值，单位MB/s。
        # @type Performance: Integer

        attr_accessor :Type, :Performance

        def initialize(type=nil, performance=nil)
          @Type = type
          @Performance = performance
        end

        def deserialize(params)
          @Type = params['Type']
          @Performance = params['Performance']
        end
      end

      # 绑定快照策略的文件系统信息
      class FileSystemByPolicy < TencentCloud::Common::AbstractModel
        # @param CreationToken: 文件系统名称
        # @type CreationToken: String
        # @param FileSystemId: 文件系统ID
        # @type FileSystemId: String
        # @param SizeByte: 文件系统大小，单位Byte
        # @type SizeByte: Integer
        # @param StorageType: 存储类型，HP：通用性能型；SD：通用标准型；TP:turbo性能型；TB：turbo标准型；THP：吞吐型
        # @type StorageType: String
        # @param TotalSnapshotSize: 快照总大小，单位GiB
        # @type TotalSnapshotSize: Integer
        # @param CreationTime: 文件系统创建时间
        # @type CreationTime: String
        # @param ZoneId: 文件系统所在区ID
        # @type ZoneId: Integer

        attr_accessor :CreationToken, :FileSystemId, :SizeByte, :StorageType, :TotalSnapshotSize, :CreationTime, :ZoneId

        def initialize(creationtoken=nil, filesystemid=nil, sizebyte=nil, storagetype=nil, totalsnapshotsize=nil, creationtime=nil, zoneid=nil)
          @CreationToken = creationtoken
          @FileSystemId = filesystemid
          @SizeByte = sizebyte
          @StorageType = storagetype
          @TotalSnapshotSize = totalsnapshotsize
          @CreationTime = creationtime
          @ZoneId = zoneid
        end

        def deserialize(params)
          @CreationToken = params['CreationToken']
          @FileSystemId = params['FileSystemId']
          @SizeByte = params['SizeByte']
          @StorageType = params['StorageType']
          @TotalSnapshotSize = params['TotalSnapshotSize']
          @CreationTime = params['CreationTime']
          @ZoneId = params['ZoneId']
        end
      end

      # 文件系统客户端信息
      class FileSystemClient < TencentCloud::Common::AbstractModel
        # @param CfsVip: 文件系统IP地址
        # @type CfsVip: String
        # @param ClientIp: 客户端IP地址
        # @type ClientIp: String
        # @param VpcId: 文件系统所属VPCID
        # @type VpcId: String
        # @param Zone: 可用区名称，例如ap-beijing-1，参考[简介](https://cloud.tencent.com/document/api/582/38144)文档中的地域与可用区列表
        # @type Zone: String
        # @param ZoneName: 可用区中文名称
        # @type ZoneName: String
        # @param MountDirectory: 该文件系统被挂载到客户端上的路径信息
        # @type MountDirectory: String

        attr_accessor :CfsVip, :ClientIp, :VpcId, :Zone, :ZoneName, :MountDirectory

        def initialize(cfsvip=nil, clientip=nil, vpcid=nil, zone=nil, zonename=nil, mountdirectory=nil)
          @CfsVip = cfsvip
          @ClientIp = clientip
          @VpcId = vpcid
          @Zone = zone
          @ZoneName = zonename
          @MountDirectory = mountdirectory
        end

        def deserialize(params)
          @CfsVip = params['CfsVip']
          @ClientIp = params['ClientIp']
          @VpcId = params['VpcId']
          @Zone = params['Zone']
          @ZoneName = params['ZoneName']
          @MountDirectory = params['MountDirectory']
        end
      end

      # 文件系统基本信息
      class FileSystemInfo < TencentCloud::Common::AbstractModel
        # @param CreationTime: <p>创建时间</p>
        # @type CreationTime: String
        # @param CreationToken: <p>用户自定义名称</p>
        # @type CreationToken: String
        # @param FileSystemId: <p>文件系统 ID</p>
        # @type FileSystemId: String
        # @param LifeCycleState: <p>文件系统状态。取值范围：</p><ul><li>creating:创建中</li><li>mounting:挂载中</li><li>create_failed:创建失败</li><li>available:可使用</li><li>unserviced:停服中</li><li>upgrading:升级中</li></ul>
        # @type LifeCycleState: String
        # @param SizeByte: <p>文件系统已使用容量。单位：Byte</p>
        # @type SizeByte: Integer
        # @param SizeLimit: <p>文件系统空间限制。单位:GiB</p>
        # @type SizeLimit: Integer
        # @param ZoneId: <p>区域 ID</p>
        # @type ZoneId: Integer
        # @param Zone: <p>区域名称</p>
        # @type Zone: String
        # @param Protocol: <p>文件系统协议类型, 支持 NFS,CIFS,TURBO</p>
        # @type Protocol: String
        # @param StorageType: <p>存储类型，HP：通用性能型；SD：通用标准型；TP:turbo性能型；TB：turbo标准型；THP：吞吐型</p>
        # @type StorageType: String
        # @param StorageResourcePkg: <p>文件系统绑定的预付费存储包</p>
        # @type StorageResourcePkg: String
        # @param BandwidthResourcePkg: <p>文件系统绑定的预付费带宽包（暂未支持）</p>
        # @type BandwidthResourcePkg: String
        # @param PGroup: <p>文件系统绑定权限组信息</p>
        # @type PGroup: :class:`Tencentcloud::Cfs.v20190719.models.PGroup`
        # @param FsName: <p>用户自定义名称</p>
        # @type FsName: String
        # @param Encrypted: <p>文件系统是否加密,true：代表加密，false：非加密</p>
        # @type Encrypted: Boolean
        # @param KmsKeyId: <p>加密所使用的密钥，可以为密钥的 ID 或者 ARN</p>
        # @type KmsKeyId: String
        # @param AppId: <p>应用ID</p>
        # @type AppId: Integer
        # @param BandwidthLimit: <p>文件系统吞吐上限，吞吐上限是根据文件系统当前已使用存储量、绑定的存储资源包以及吞吐资源包一同确定. 单位MiB/s</p>
        # @type BandwidthLimit: Float
        # @param AutoSnapshotPolicyId: <p>文件系统关联的快照策略</p>
        # @type AutoSnapshotPolicyId: String
        # @param SnapStatus: <p>文件系统处理快照状态,snapping：快照中，normal：正常状态</p>
        # @type SnapStatus: String
        # @param Capacity: <p>文件系统容量规格上限<br>单位:GiB</p>
        # @type Capacity: Integer
        # @param Tags: <p>文件系统标签列表</p>
        # @type Tags: Array
        # @param TieringState: <p>文件系统生命周期管理状态<br>NotAvailable：不可用<br>Available:可用</p>
        # @type TieringState: String
        # @param TieringDetail: <p>分层存储详情</p>
        # @type TieringDetail: :class:`Tencentcloud::Cfs.v20190719.models.TieringDetailInfo`
        # @param AutoScaleUpRule: <p>文件系统自动扩容策略</p>
        # @type AutoScaleUpRule: :class:`Tencentcloud::Cfs.v20190719.models.AutoScaleUpRule`
        # @param Version: <p>文件系统版本</p>
        # @type Version: String
        # @param ExstraPerformanceInfo: <p>额外性能信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExstraPerformanceInfo: Array
        # @param MetaType: <p>basic：标准版元数据类型<br>enhanced：增项版元数据类型</p>
        # @type MetaType: String
        # @param Scenario: <p>业务场景。</p><p>枚举值：</p><ul><li>AgentSandbox： 创建 AgentCFS</li></ul>
        # @type Scenario: String
        # @param FullDeleteCapacityUsage: <p>过满删除容量占比，0.0 表示关闭</p><p>取值范围：[0.0, 1.0]</p>
        # @type FullDeleteCapacityUsage: Float
        # @param FullDeleteMinTtl: <p>过满删除最小存活时间，单位秒</p><p>单位：秒</p>
        # @type FullDeleteMinTtl: Integer
        # @param ExpireDeleteTtl: <p>过期删除 TTL，单位秒，0 表示关闭</p><p>单位：秒</p>
        # @type ExpireDeleteTtl: Integer

        attr_accessor :CreationTime, :CreationToken, :FileSystemId, :LifeCycleState, :SizeByte, :SizeLimit, :ZoneId, :Zone, :Protocol, :StorageType, :StorageResourcePkg, :BandwidthResourcePkg, :PGroup, :FsName, :Encrypted, :KmsKeyId, :AppId, :BandwidthLimit, :AutoSnapshotPolicyId, :SnapStatus, :Capacity, :Tags, :TieringState, :TieringDetail, :AutoScaleUpRule, :Version, :ExstraPerformanceInfo, :MetaType, :Scenario, :FullDeleteCapacityUsage, :FullDeleteMinTtl, :ExpireDeleteTtl

        def initialize(creationtime=nil, creationtoken=nil, filesystemid=nil, lifecyclestate=nil, sizebyte=nil, sizelimit=nil, zoneid=nil, zone=nil, protocol=nil, storagetype=nil, storageresourcepkg=nil, bandwidthresourcepkg=nil, pgroup=nil, fsname=nil, encrypted=nil, kmskeyid=nil, appid=nil, bandwidthlimit=nil, autosnapshotpolicyid=nil, snapstatus=nil, capacity=nil, tags=nil, tieringstate=nil, tieringdetail=nil, autoscaleuprule=nil, version=nil, exstraperformanceinfo=nil, metatype=nil, scenario=nil, fulldeletecapacityusage=nil, fulldeleteminttl=nil, expiredeletettl=nil)
          @CreationTime = creationtime
          @CreationToken = creationtoken
          @FileSystemId = filesystemid
          @LifeCycleState = lifecyclestate
          @SizeByte = sizebyte
          @SizeLimit = sizelimit
          @ZoneId = zoneid
          @Zone = zone
          @Protocol = protocol
          @StorageType = storagetype
          @StorageResourcePkg = storageresourcepkg
          @BandwidthResourcePkg = bandwidthresourcepkg
          @PGroup = pgroup
          @FsName = fsname
          @Encrypted = encrypted
          @KmsKeyId = kmskeyid
          @AppId = appid
          @BandwidthLimit = bandwidthlimit
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @SnapStatus = snapstatus
          @Capacity = capacity
          @Tags = tags
          @TieringState = tieringstate
          @TieringDetail = tieringdetail
          @AutoScaleUpRule = autoscaleuprule
          @Version = version
          @ExstraPerformanceInfo = exstraperformanceinfo
          @MetaType = metatype
          @Scenario = scenario
          @FullDeleteCapacityUsage = fulldeletecapacityusage
          @FullDeleteMinTtl = fulldeleteminttl
          @ExpireDeleteTtl = expiredeletettl
        end

        def deserialize(params)
          @CreationTime = params['CreationTime']
          @CreationToken = params['CreationToken']
          @FileSystemId = params['FileSystemId']
          @LifeCycleState = params['LifeCycleState']
          @SizeByte = params['SizeByte']
          @SizeLimit = params['SizeLimit']
          @ZoneId = params['ZoneId']
          @Zone = params['Zone']
          @Protocol = params['Protocol']
          @StorageType = params['StorageType']
          @StorageResourcePkg = params['StorageResourcePkg']
          @BandwidthResourcePkg = params['BandwidthResourcePkg']
          unless params['PGroup'].nil?
            @PGroup = PGroup.new
            @PGroup.deserialize(params['PGroup'])
          end
          @FsName = params['FsName']
          @Encrypted = params['Encrypted']
          @KmsKeyId = params['KmsKeyId']
          @AppId = params['AppId']
          @BandwidthLimit = params['BandwidthLimit']
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @SnapStatus = params['SnapStatus']
          @Capacity = params['Capacity']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @Tags << taginfo_tmp
            end
          end
          @TieringState = params['TieringState']
          unless params['TieringDetail'].nil?
            @TieringDetail = TieringDetailInfo.new
            @TieringDetail.deserialize(params['TieringDetail'])
          end
          unless params['AutoScaleUpRule'].nil?
            @AutoScaleUpRule = AutoScaleUpRule.new
            @AutoScaleUpRule.deserialize(params['AutoScaleUpRule'])
          end
          @Version = params['Version']
          unless params['ExstraPerformanceInfo'].nil?
            @ExstraPerformanceInfo = []
            params['ExstraPerformanceInfo'].each do |i|
              exstraperformanceinfo_tmp = ExstraPerformanceInfo.new
              exstraperformanceinfo_tmp.deserialize(i)
              @ExstraPerformanceInfo << exstraperformanceinfo_tmp
            end
          end
          @MetaType = params['MetaType']
          @Scenario = params['Scenario']
          @FullDeleteCapacityUsage = params['FullDeleteCapacityUsage']
          @FullDeleteMinTtl = params['FullDeleteMinTtl']
          @ExpireDeleteTtl = params['ExpireDeleteTtl']
        end
      end

      # 条件过滤
      class Filter < TencentCloud::Common::AbstractModel
        # @param Values: 值
        # @type Values: Array
        # @param Name: 名称
        # @type Name: String

        attr_accessor :Values, :Name

        def initialize(values=nil, name=nil)
          @Values = values
          @Name = name
        end

        def deserialize(params)
          @Values = params['Values']
          @Name = params['Name']
        end
      end

      # 入参权限组规则列表
      class InputPermissionGroupRules < TencentCloud::Common::AbstractModel
        # @param AuthClientIp: <p>允许访问的客户端IP</p>
        # @type AuthClientIp: String
        # @param RWPermission: <p>读写权限, ro为只读，rw为读写</p>
        # @type RWPermission: String
        # @param UserPermission: <p>用户权限。其中all_squash为所有访问用户都会被映射为匿名用户或用户组；no_all_squash为访问用户会先与本机用户匹配，匹配失败后再映射为匿名用户或用户组；root_squash为将来访的root用户映射为匿名用户或用户组；no_root_squash为来访的root用户保持root帐号权限。</p>
        # @type UserPermission: String
        # @param Priority: <p>规则优先级，1-100。 其中 1 为最高，100为最低</p>
        # @type Priority: Integer
        # @param RuleDescription: <p>权限组规则备注</p><p>入参限制：1-255个字符</p>
        # @type RuleDescription: String

        attr_accessor :AuthClientIp, :RWPermission, :UserPermission, :Priority, :RuleDescription

        def initialize(authclientip=nil, rwpermission=nil, userpermission=nil, priority=nil, ruledescription=nil)
          @AuthClientIp = authclientip
          @RWPermission = rwpermission
          @UserPermission = userpermission
          @Priority = priority
          @RuleDescription = ruledescription
        end

        def deserialize(params)
          @AuthClientIp = params['AuthClientIp']
          @RWPermission = params['RWPermission']
          @UserPermission = params['UserPermission']
          @Priority = params['Priority']
          @RuleDescription = params['RuleDescription']
        end
      end

      # 生命周期任务
      class LifecycleDataTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: String
        # @param TaskStatus: <p>任务状态</p><p>枚举值：</p><ul><li>init： 排队中</li><li>running： 执行中</li><li>finished： 已完成</li><li>failed： 失败</li><li>stopping： 停止中</li><li>stopped： 已停止</li></ul>
        # @type TaskStatus: String
        # @param CreationTime: <p>任务创建时间</p>
        # @type CreationTime: String
        # @param FinishTime: <p>任务结束时间</p>
        # @type FinishTime: String
        # @param FileTotalCount: <p>文件总数</p>
        # @type FileTotalCount: Integer
        # @param FileSuccessedCount: <p>处理成功文件数量</p>
        # @type FileSuccessedCount: Integer
        # @param FileFailedCount: <p>当前已经失败的文件数</p>
        # @type FileFailedCount: Integer
        # @param FileTotalSize: <p>文件容量，单位Byte</p>
        # @type FileTotalSize: Integer
        # @param FileSuccessedSize: <p>已处理完成的文件容量，单位Byte</p>
        # @type FileSuccessedSize: Integer
        # @param FileFailedSize: <p>已处理失败文件容量，单位Byte</p>
        # @type FileFailedSize: Integer
        # @param FileTotalList: <p>总文件列表</p>
        # @type FileTotalList: String
        # @param FileSuccessedList: <p>成功的文件列表</p>
        # @type FileSuccessedList: String
        # @param FileFailedList: <p>失败文件的列表</p>
        # @type FileFailedList: String
        # @param FileSystemId: <p>FileSystemId</p>
        # @type FileSystemId: String
        # @param TaskName: <p>任务名称</p>
        # @type TaskName: String
        # @param TaskPath: <p>任务路径</p>
        # @type TaskPath: String
        # @param Type: <p>任务类型,archive:表示沉降任务，restore：表示拉取任务</p>
        # @type Type: String
        # @param DataFlowId: <p>数据流动Id</p>
        # @type DataFlowId: String
        # @param IsOverwrite: <p>当CFSTurbo内的文件和外置存储存在同名情况时，是否覆盖。</p><p>ture：覆盖</p><p>false：不覆盖（同时也不会释放热存数据）<br>为空时，默认为false</p>
        # @type IsOverwrite: Boolean
        # @param ListPath: <p>数据清单文件路径，清单文件内每行为待处理文件的完整路径。所有路径（包括清单文件路径、清单文件内每行表示的待处理文件的路径）必须以 /cfs 开头，指向CFS文件系统内已存在的文件，与 TaskPath 参数二选一填写。<br>示例：</p><ul><li>若挂载的是CFS根目录 /，清单文件位于挂载路径下的 lists/archive_list.txt，则入参值为 /cfs/lists/archive_list.txt</li><li>若挂载的是CFS子目录 /subdir，清单文件位于挂载路径下的 lists/archive_list.txt，则入参值为 /cfs/subdir/lists/archive_list.txt</li></ul>
        # @type ListPath: String

        attr_accessor :TaskId, :TaskStatus, :CreationTime, :FinishTime, :FileTotalCount, :FileSuccessedCount, :FileFailedCount, :FileTotalSize, :FileSuccessedSize, :FileFailedSize, :FileTotalList, :FileSuccessedList, :FileFailedList, :FileSystemId, :TaskName, :TaskPath, :Type, :DataFlowId, :IsOverwrite, :ListPath

        def initialize(taskid=nil, taskstatus=nil, creationtime=nil, finishtime=nil, filetotalcount=nil, filesuccessedcount=nil, filefailedcount=nil, filetotalsize=nil, filesuccessedsize=nil, filefailedsize=nil, filetotallist=nil, filesuccessedlist=nil, filefailedlist=nil, filesystemid=nil, taskname=nil, taskpath=nil, type=nil, dataflowid=nil, isoverwrite=nil, listpath=nil)
          @TaskId = taskid
          @TaskStatus = taskstatus
          @CreationTime = creationtime
          @FinishTime = finishtime
          @FileTotalCount = filetotalcount
          @FileSuccessedCount = filesuccessedcount
          @FileFailedCount = filefailedcount
          @FileTotalSize = filetotalsize
          @FileSuccessedSize = filesuccessedsize
          @FileFailedSize = filefailedsize
          @FileTotalList = filetotallist
          @FileSuccessedList = filesuccessedlist
          @FileFailedList = filefailedlist
          @FileSystemId = filesystemid
          @TaskName = taskname
          @TaskPath = taskpath
          @Type = type
          @DataFlowId = dataflowid
          @IsOverwrite = isoverwrite
          @ListPath = listpath
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskStatus = params['TaskStatus']
          @CreationTime = params['CreationTime']
          @FinishTime = params['FinishTime']
          @FileTotalCount = params['FileTotalCount']
          @FileSuccessedCount = params['FileSuccessedCount']
          @FileFailedCount = params['FileFailedCount']
          @FileTotalSize = params['FileTotalSize']
          @FileSuccessedSize = params['FileSuccessedSize']
          @FileFailedSize = params['FileFailedSize']
          @FileTotalList = params['FileTotalList']
          @FileSuccessedList = params['FileSuccessedList']
          @FileFailedList = params['FileFailedList']
          @FileSystemId = params['FileSystemId']
          @TaskName = params['TaskName']
          @TaskPath = params['TaskPath']
          @Type = params['Type']
          @DataFlowId = params['DataFlowId']
          @IsOverwrite = params['IsOverwrite']
          @ListPath = params['ListPath']
        end
      end

      # 生命周期管理策略信息
      class LifecyclePolicy < TencentCloud::Common::AbstractModel
        # @param CreateTime: <p>生命周期管理策略创建的时间</p>
        # @type CreateTime: String
        # @param LifecyclePolicyID: <p>生命周期管理策略ID</p>
        # @type LifecyclePolicyID: String
        # @param LifecyclePolicyName: <p>生命周期管理策略名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LifecyclePolicyName: String
        # @param LifecycleRules: <p>生命周期管理策略关联的管理规则列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LifecycleRules: Array
        # @param Paths: <p>生命周期管理策略关联目录的绝对路径列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Paths: Array

        attr_accessor :CreateTime, :LifecyclePolicyID, :LifecyclePolicyName, :LifecycleRules, :Paths

        def initialize(createtime=nil, lifecyclepolicyid=nil, lifecyclepolicyname=nil, lifecyclerules=nil, paths=nil)
          @CreateTime = createtime
          @LifecyclePolicyID = lifecyclepolicyid
          @LifecyclePolicyName = lifecyclepolicyname
          @LifecycleRules = lifecyclerules
          @Paths = paths
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @LifecyclePolicyID = params['LifecyclePolicyID']
          @LifecyclePolicyName = params['LifecyclePolicyName']
          unless params['LifecycleRules'].nil?
            @LifecycleRules = []
            params['LifecycleRules'].each do |i|
              lifecyclerule_tmp = LifecycleRule.new
              lifecyclerule_tmp.deserialize(i)
              @LifecycleRules << lifecyclerule_tmp
            end
          end
          unless params['Paths'].nil?
            @Paths = []
            params['Paths'].each do |i|
              pathinfo_tmp = PathInfo.new
              pathinfo_tmp.deserialize(i)
              @Paths << pathinfo_tmp
            end
          end
        end
      end

      # 生命周期管理策略关联的管理规则
      class LifecycleRule < TencentCloud::Common::AbstractModel
        # @param StorageType: <p>数据转储后的存储类型。其中：InfrequentAccess：低频介质存储；ColdStorage：冷存储。</p>
        # @type StorageType: String
        # @param FileType: <p>数据转储文件类型。其中，BIG_FILE：超大文件；STD_FILE：普通文件；SMALL_FILE：小文件；ALL：所有文件。</p>
        # @type FileType: String
        # @param Action: <p>数据转储行为。其中，Archive：沉降；Noarchive：不沉降。</p>
        # @type Action: String
        # @param Interval: <p>数据转储触发时间。由“DEFAULT_ATIME_”与“数字”组成，单位为天。当 Action 为 Noarchive，请保持为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Interval: String
        # @param FileMaxSize: <p>数据转储文件最大规格。其数值需使用“数字+单位”格式进行表示，单位支持K（KiB）、M（MiB）、G（GiB）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileMaxSize: String
        # @param FileMinSize: <p>数据转储文件最小规格。其数值需使用“数字+单位”格式进行表示，单位支持K（KiB）、M（MiB）、G（GiB）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileMinSize: String
        # @param PolicyType: <p>策略类型</p>
        # @type PolicyType: String
        # @param ExpireThreshold: <p>阈值范围[10-90]</p>
        # @type ExpireThreshold: Integer
        # @param TargetThreshold: <p>阈值范围[10-90]</p>
        # @type TargetThreshold: Integer
        # @param IsOverwrite: <p>当CFSTurbo内的文件和外置存储存在同名情况时，是否覆盖。</p><p>ture：覆盖</p><p>false：不覆盖（同时也不会释放热存数据）</p><p>为空时，默认为false</p>
        # @type IsOverwrite: Boolean
        # @param IsCreateRealTimeSync: <p>新建文件是否近实时同步至 S3。true：近实时同步（30 秒内）/ false：基于策略配置时间同步。默认 false。仅当 StorageType=ExternalStorage 时生效</p>
        # @type IsCreateRealTimeSync: Boolean
        # @param IsModifyRealTimeSync: <p>修改文件是否近实时同步至 S3。true：近实时同步（30 秒内）/ false：基于策略配置时间同步。默认 false。仅当 StorageType=ExternalStorage 时生效。与 IsOverwrite 独立</p>
        # @type IsModifyRealTimeSync: Boolean
        # @param IsSyncDelete: <p>删除文件是否同步至 S3。true：同步删除（30 秒内）/ false：不同步删除。默认 false。为 true 时要求目标 COS Bucket 已开启多版本。仅当 StorageType=ExternalStorage 时生效</p>
        # @type IsSyncDelete: Boolean

        attr_accessor :StorageType, :FileType, :Action, :Interval, :FileMaxSize, :FileMinSize, :PolicyType, :ExpireThreshold, :TargetThreshold, :IsOverwrite, :IsCreateRealTimeSync, :IsModifyRealTimeSync, :IsSyncDelete

        def initialize(storagetype=nil, filetype=nil, action=nil, interval=nil, filemaxsize=nil, fileminsize=nil, policytype=nil, expirethreshold=nil, targetthreshold=nil, isoverwrite=nil, iscreaterealtimesync=nil, ismodifyrealtimesync=nil, issyncdelete=nil)
          @StorageType = storagetype
          @FileType = filetype
          @Action = action
          @Interval = interval
          @FileMaxSize = filemaxsize
          @FileMinSize = fileminsize
          @PolicyType = policytype
          @ExpireThreshold = expirethreshold
          @TargetThreshold = targetthreshold
          @IsOverwrite = isoverwrite
          @IsCreateRealTimeSync = iscreaterealtimesync
          @IsModifyRealTimeSync = ismodifyrealtimesync
          @IsSyncDelete = issyncdelete
        end

        def deserialize(params)
          @StorageType = params['StorageType']
          @FileType = params['FileType']
          @Action = params['Action']
          @Interval = params['Interval']
          @FileMaxSize = params['FileMaxSize']
          @FileMinSize = params['FileMinSize']
          @PolicyType = params['PolicyType']
          @ExpireThreshold = params['ExpireThreshold']
          @TargetThreshold = params['TargetThreshold']
          @IsOverwrite = params['IsOverwrite']
          @IsCreateRealTimeSync = params['IsCreateRealTimeSync']
          @IsModifyRealTimeSync = params['IsModifyRealTimeSync']
          @IsSyncDelete = params['IsSyncDelete']
        end
      end

      # CFS数据迁移任务信息
      class MigrationTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskName: <p>迁移任务名称</p>
        # @type TaskName: String
        # @param TaskId: <p>迁移任务id</p>
        # @type TaskId: String
        # @param MigrationType: <p>迁移方式标志位，默认为0。0: 桶迁移；1: 清单迁移</p>
        # @type MigrationType: Integer
        # @param MigrationMode: <p>迁移模式，默认为0。0: 全量迁移</p>
        # @type MigrationMode: Integer
        # @param BucketName: <p>数据源桶名称</p>
        # @type BucketName: String
        # @param BucketRegion: <p>数据源桶地域</p>
        # @type BucketRegion: String
        # @param BucketAddress: <p>数据源桶地址</p>
        # @type BucketAddress: String
        # @param ListAddress: <p>清单地址</p>
        # @type ListAddress: String
        # @param FsName: <p>文件系统实例名称</p>
        # @type FsName: String
        # @param FileSystemId: <p>文件系统实例Id</p>
        # @type FileSystemId: String
        # @param FsPath: <p>文件系统内目录路径，不涉及实际挂载子目录/根目录，无需以/cfs/作为前缀</p>
        # @type FsPath: String
        # @param CoverType: <p>同名文件迁移时覆盖策略，默认为0。0: 最后修改时间优先；1: 全覆盖；2: 不覆盖</p>
        # @type CoverType: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: Integer
        # @param EndTime: <p>完成/终止时间</p>
        # @type EndTime: Integer
        # @param Status: <p>迁移状态。0: 已完成；1: 创建中；2: 运行中；3: 终止中；4: 已终止；5: 创建失败；6: 运行失败；7: 结束中；8: 删除中；9: 等待中</p>
        # @type Status: Integer
        # @param FileTotalCount: <p>文件数量</p>
        # @type FileTotalCount: Integer
        # @param FileMigratedCount: <p>已迁移文件数量</p>
        # @type FileMigratedCount: Integer
        # @param FileFailedCount: <p>迁移失败文件数量</p>
        # @type FileFailedCount: Integer
        # @param FileTotalSize: <p>文件容量，单位Byte</p>
        # @type FileTotalSize: Integer
        # @param FileMigratedSize: <p>已迁移文件容量，单位Byte</p>
        # @type FileMigratedSize: Integer
        # @param FileFailedSize: <p>迁移失败文件容量，单位Byte</p>
        # @type FileFailedSize: Integer
        # @param FileTotalList: <p>全部清单</p>
        # @type FileTotalList: String
        # @param FileCompletedList: <p>已完成文件清单</p>
        # @type FileCompletedList: String
        # @param FileFailedList: <p>失败文件清单</p>
        # @type FileFailedList: String
        # @param BucketPath: <p>源桶路径</p>
        # @type BucketPath: String
        # @param Direction: <p>迁移方向。0: 对象存储迁移至文件系统，1: 文件系统迁移至对象存储。默认 0</p>
        # @type Direction: Integer
        # @param SrcService: <p>数据源服务商</p><p>枚举值：</p><ul><li>COS： 腾讯云COS</li><li>OSS： 阿里云OSS</li><li>OBS： 华为云OBS</li><li>BOS： 百度云BOS</li><li>TOS： 火山引擎TOS</li></ul>
        # @type SrcService: String

        attr_accessor :TaskName, :TaskId, :MigrationType, :MigrationMode, :BucketName, :BucketRegion, :BucketAddress, :ListAddress, :FsName, :FileSystemId, :FsPath, :CoverType, :CreateTime, :EndTime, :Status, :FileTotalCount, :FileMigratedCount, :FileFailedCount, :FileTotalSize, :FileMigratedSize, :FileFailedSize, :FileTotalList, :FileCompletedList, :FileFailedList, :BucketPath, :Direction, :SrcService

        def initialize(taskname=nil, taskid=nil, migrationtype=nil, migrationmode=nil, bucketname=nil, bucketregion=nil, bucketaddress=nil, listaddress=nil, fsname=nil, filesystemid=nil, fspath=nil, covertype=nil, createtime=nil, endtime=nil, status=nil, filetotalcount=nil, filemigratedcount=nil, filefailedcount=nil, filetotalsize=nil, filemigratedsize=nil, filefailedsize=nil, filetotallist=nil, filecompletedlist=nil, filefailedlist=nil, bucketpath=nil, direction=nil, srcservice=nil)
          @TaskName = taskname
          @TaskId = taskid
          @MigrationType = migrationtype
          @MigrationMode = migrationmode
          @BucketName = bucketname
          @BucketRegion = bucketregion
          @BucketAddress = bucketaddress
          @ListAddress = listaddress
          @FsName = fsname
          @FileSystemId = filesystemid
          @FsPath = fspath
          @CoverType = covertype
          @CreateTime = createtime
          @EndTime = endtime
          @Status = status
          @FileTotalCount = filetotalcount
          @FileMigratedCount = filemigratedcount
          @FileFailedCount = filefailedcount
          @FileTotalSize = filetotalsize
          @FileMigratedSize = filemigratedsize
          @FileFailedSize = filefailedsize
          @FileTotalList = filetotallist
          @FileCompletedList = filecompletedlist
          @FileFailedList = filefailedlist
          @BucketPath = bucketpath
          @Direction = direction
          @SrcService = srcservice
        end

        def deserialize(params)
          @TaskName = params['TaskName']
          @TaskId = params['TaskId']
          @MigrationType = params['MigrationType']
          @MigrationMode = params['MigrationMode']
          @BucketName = params['BucketName']
          @BucketRegion = params['BucketRegion']
          @BucketAddress = params['BucketAddress']
          @ListAddress = params['ListAddress']
          @FsName = params['FsName']
          @FileSystemId = params['FileSystemId']
          @FsPath = params['FsPath']
          @CoverType = params['CoverType']
          @CreateTime = params['CreateTime']
          @EndTime = params['EndTime']
          @Status = params['Status']
          @FileTotalCount = params['FileTotalCount']
          @FileMigratedCount = params['FileMigratedCount']
          @FileFailedCount = params['FileFailedCount']
          @FileTotalSize = params['FileTotalSize']
          @FileMigratedSize = params['FileMigratedSize']
          @FileFailedSize = params['FileFailedSize']
          @FileTotalList = params['FileTotalList']
          @FileCompletedList = params['FileCompletedList']
          @FileFailedList = params['FileFailedList']
          @BucketPath = params['BucketPath']
          @Direction = params['Direction']
          @SrcService = params['SrcService']
        end
      end

      # ModifyAutoDeletePolicy请求参数结构体
      class ModifyAutoDeletePolicyRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统 ID</p>
        # @type FileSystemId: String
        # @param PolicyId: <p>自动清理策略 ID</p>
        # @type PolicyId: String
        # @param Paths: <p>自动清理路径列表</p>
        # @type Paths: Array
        # @param PolicyName: <p>自动清理策略名称</p>
        # @type PolicyName: String
        # @param Status: <p>策略状态</p><p>枚举值：</p><ul><li>enabled： 启用</li><li>disabled： 禁用</li></ul>
        # @type Status: String

        attr_accessor :FileSystemId, :PolicyId, :Paths, :PolicyName, :Status

        def initialize(filesystemid=nil, policyid=nil, paths=nil, policyname=nil, status=nil)
          @FileSystemId = filesystemid
          @PolicyId = policyid
          @Paths = paths
          @PolicyName = policyname
          @Status = status
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @PolicyId = params['PolicyId']
          @Paths = params['Paths']
          @PolicyName = params['PolicyName']
          @Status = params['Status']
        end
      end

      # ModifyAutoDeletePolicy返回参数结构体
      class ModifyAutoDeletePolicyResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyDataFlow请求参数结构体
      class ModifyDataFlowRequest < TencentCloud::Common::AbstractModel
        # @param DataFlowId: 数据流动管理 ID ，通过查询数据流动接口获取
        # @type DataFlowId: String
        # @param FileSystemId: 文件系统 ID ，通过查询文件系统 [DescribeCfsFileSystems](https://cloud.tencent.com/document/product/582/38170) 获取
        # @type FileSystemId: String
        # @param DataFlowName: 数据流动名称；支持不超过64字符长度，支持中文、数字、_、-
        # @type DataFlowName: String
        # @param SecretId: 密钥 ID
        # @type SecretId: String
        # @param SecretKey: 密钥 key
        # @type SecretKey: String
        # @param UserKafkaTopic: KafkaConsumer 消费时使用的Topic参数
        # @type UserKafkaTopic: String
        # @param ServerAddr: 服务地址
        # @type ServerAddr: String
        # @param UserName: name
        # @type UserName: String
        # @param Password: Kafka消费用户密码
        # @type Password: String
        # @param AutoRefresh: 元数据增量更新开关；1开启，0关闭
        # @type AutoRefresh: Integer

        attr_accessor :DataFlowId, :FileSystemId, :DataFlowName, :SecretId, :SecretKey, :UserKafkaTopic, :ServerAddr, :UserName, :Password, :AutoRefresh

        def initialize(dataflowid=nil, filesystemid=nil, dataflowname=nil, secretid=nil, secretkey=nil, userkafkatopic=nil, serveraddr=nil, username=nil, password=nil, autorefresh=nil)
          @DataFlowId = dataflowid
          @FileSystemId = filesystemid
          @DataFlowName = dataflowname
          @SecretId = secretid
          @SecretKey = secretkey
          @UserKafkaTopic = userkafkatopic
          @ServerAddr = serveraddr
          @UserName = username
          @Password = password
          @AutoRefresh = autorefresh
        end

        def deserialize(params)
          @DataFlowId = params['DataFlowId']
          @FileSystemId = params['FileSystemId']
          @DataFlowName = params['DataFlowName']
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
          @UserKafkaTopic = params['UserKafkaTopic']
          @ServerAddr = params['ServerAddr']
          @UserName = params['UserName']
          @Password = params['Password']
          @AutoRefresh = params['AutoRefresh']
        end
      end

      # ModifyDataFlow返回参数结构体
      class ModifyDataFlowResponse < TencentCloud::Common::AbstractModel
        # @param DataFlowId: 数据流动管理 ID
        # @type DataFlowId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataFlowId, :RequestId

        def initialize(dataflowid=nil, requestid=nil)
          @DataFlowId = dataflowid
          @RequestId = requestid
        end

        def deserialize(params)
          @DataFlowId = params['DataFlowId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyDataRetrieval请求参数结构体
      class ModifyDataRetrievalRequest < TencentCloud::Common::AbstractModel
        # @param DataRetrievalId: <p>数据检索ID示例值：dataretrieval-123456</p>
        # @type DataRetrievalId: String
        # @param DataRetrievalName: <p>数据检索名称示例值：DataDive</p>
        # @type DataRetrievalName: String
        # @param CompoundCondition: <p>聚合检索条件 示例值：from entries|where size &gt;4096</p>
        # @type CompoundCondition: String
        # @param QueryCondition: <p>列表检索条件</p>
        # @type QueryCondition: String
        # @param DayOfMonth: <p>数据检索按月重复，每月1-31号，选择一天，每月将在这一天自动创建快照；例如1 代表1号；与DayOfWeek二选一</p>
        # @type DayOfMonth: String
        # @param DayOfWeek: <p>数据检索重复日期，星期一到星期日。 1代表星期一、7代表星期天，与DayOfMonth，二选一</p>
        # @type DayOfWeek: String
        # @param Hour: <p>重复时间点,0-23，小时</p>
        # @type Hour: String

        attr_accessor :DataRetrievalId, :DataRetrievalName, :CompoundCondition, :QueryCondition, :DayOfMonth, :DayOfWeek, :Hour

        def initialize(dataretrievalid=nil, dataretrievalname=nil, compoundcondition=nil, querycondition=nil, dayofmonth=nil, dayofweek=nil, hour=nil)
          @DataRetrievalId = dataretrievalid
          @DataRetrievalName = dataretrievalname
          @CompoundCondition = compoundcondition
          @QueryCondition = querycondition
          @DayOfMonth = dayofmonth
          @DayOfWeek = dayofweek
          @Hour = hour
        end

        def deserialize(params)
          @DataRetrievalId = params['DataRetrievalId']
          @DataRetrievalName = params['DataRetrievalName']
          @CompoundCondition = params['CompoundCondition']
          @QueryCondition = params['QueryCondition']
          @DayOfMonth = params['DayOfMonth']
          @DayOfWeek = params['DayOfWeek']
          @Hour = params['Hour']
        end
      end

      # ModifyDataRetrieval返回参数结构体
      class ModifyDataRetrievalResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ModifyFileSystemAutoScaleUpRule请求参数结构体
      class ModifyFileSystemAutoScaleUpRuleRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID，通过查询文件系统列表获取；[DescribeCfsFileSystems](https://cloud.tencent.com/document/product/582/38170)
        # @type FileSystemId: String
        # @param ScaleUpThreshold: 扩容阈值，范围[10-90]
        # @type ScaleUpThreshold: Integer
        # @param TargetThreshold: 扩容后目标阈值，范围[10-90]，该值要小于 ScaleUpThreshold
        # @type TargetThreshold: Integer
        # @param Status: 规则状态 0：关闭，1：开启；不传保留原状态
        # @type Status: Integer

        attr_accessor :FileSystemId, :ScaleUpThreshold, :TargetThreshold, :Status

        def initialize(filesystemid=nil, scaleupthreshold=nil, targetthreshold=nil, status=nil)
          @FileSystemId = filesystemid
          @ScaleUpThreshold = scaleupthreshold
          @TargetThreshold = targetthreshold
          @Status = status
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @ScaleUpThreshold = params['ScaleUpThreshold']
          @TargetThreshold = params['TargetThreshold']
          @Status = params['Status']
        end
      end

      # ModifyFileSystemAutoScaleUpRule返回参数结构体
      class ModifyFileSystemAutoScaleUpRuleResponse < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID
        # @type FileSystemId: String
        # @param Status: 规则状态 0：关闭，1：开启
        # @type Status: Integer
        # @param ScaleUpThreshold: 扩容阈值，范围[10-90]
        # @type ScaleUpThreshold: Integer
        # @param TargetThreshold: 扩容后达到阈值，范围[10-90]
        # @type TargetThreshold: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FileSystemId, :Status, :ScaleUpThreshold, :TargetThreshold, :RequestId

        def initialize(filesystemid=nil, status=nil, scaleupthreshold=nil, targetthreshold=nil, requestid=nil)
          @FileSystemId = filesystemid
          @Status = status
          @ScaleUpThreshold = scaleupthreshold
          @TargetThreshold = targetthreshold
          @RequestId = requestid
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @Status = params['Status']
          @ScaleUpThreshold = params['ScaleUpThreshold']
          @TargetThreshold = params['TargetThreshold']
          @RequestId = params['RequestId']
        end
      end

      # ModifyLifecyclePolicy请求参数结构体
      class ModifyLifecyclePolicyRequest < TencentCloud::Common::AbstractModel
        # @param LifecyclePolicyName: 生命周期管理策略名称，中文/英文/数字/下划线/中划线的组合，不超过64个字符
        # @type LifecyclePolicyName: String
        # @param LifecycleRules: 生命周期管理策略关联的管理规则列表
        # @type LifecycleRules: Array
        # @param LifecyclePolicyID: 生命周期管理策略ID
        # @type LifecyclePolicyID: String

        attr_accessor :LifecyclePolicyName, :LifecycleRules, :LifecyclePolicyID

        def initialize(lifecyclepolicyname=nil, lifecyclerules=nil, lifecyclepolicyid=nil)
          @LifecyclePolicyName = lifecyclepolicyname
          @LifecycleRules = lifecyclerules
          @LifecyclePolicyID = lifecyclepolicyid
        end

        def deserialize(params)
          @LifecyclePolicyName = params['LifecyclePolicyName']
          unless params['LifecycleRules'].nil?
            @LifecycleRules = []
            params['LifecycleRules'].each do |i|
              lifecyclerule_tmp = LifecycleRule.new
              lifecyclerule_tmp.deserialize(i)
              @LifecycleRules << lifecyclerule_tmp
            end
          end
          @LifecyclePolicyID = params['LifecyclePolicyID']
        end
      end

      # ModifyLifecyclePolicy返回参数结构体
      class ModifyLifecyclePolicyResponse < TencentCloud::Common::AbstractModel
        # @param LifecyclePolicyID: 生命周期管理策略ID
        # @type LifecyclePolicyID: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LifecyclePolicyID, :RequestId

        def initialize(lifecyclepolicyid=nil, requestid=nil)
          @LifecyclePolicyID = lifecyclepolicyid
          @RequestId = requestid
        end

        def deserialize(params)
          @LifecyclePolicyID = params['LifecyclePolicyID']
          @RequestId = params['RequestId']
        end
      end

      # 挂载点信息
      class MountInfo < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统 ID</p>
        # @type FileSystemId: String
        # @param MountTargetId: <p>挂载点 ID</p>
        # @type MountTargetId: String
        # @param IpAddress: <p>挂载点 IP</p>
        # @type IpAddress: String
        # @param FSID: <p>挂载根目录</p>
        # @type FSID: String
        # @param LifeCycleState: <p>挂载点状态，包括creating：创建中；available：运行中；<br>deleting：删除中；<br>create_failed： 创建失败</p>
        # @type LifeCycleState: String
        # @param NetworkInterface: <p>网络类型，包括VPC,CCN</p>
        # @type NetworkInterface: String
        # @param VpcId: <p>私有网络 ID</p>
        # @type VpcId: String
        # @param VpcName: <p>私有网络名称</p>
        # @type VpcName: String
        # @param SubnetId: <p>子网 Id</p>
        # @type SubnetId: String
        # @param SubnetName: <p>子网名称</p>
        # @type SubnetName: String
        # @param CcnID: <p>CFS Turbo使用的云联网ID</p>
        # @type CcnID: String
        # @param CidrBlock: <p>云联网中CFS Turbo使用的网段</p>
        # @type CidrBlock: String
        # @param ServerList: <p>占用用户ip列表</p>
        # @type ServerList: Array
        # @param ServerListTruncated: <p>是否占用超过200个ip</p>
        # @type ServerListTruncated: Boolean

        attr_accessor :FileSystemId, :MountTargetId, :IpAddress, :FSID, :LifeCycleState, :NetworkInterface, :VpcId, :VpcName, :SubnetId, :SubnetName, :CcnID, :CidrBlock, :ServerList, :ServerListTruncated

        def initialize(filesystemid=nil, mounttargetid=nil, ipaddress=nil, fsid=nil, lifecyclestate=nil, networkinterface=nil, vpcid=nil, vpcname=nil, subnetid=nil, subnetname=nil, ccnid=nil, cidrblock=nil, serverlist=nil, serverlisttruncated=nil)
          @FileSystemId = filesystemid
          @MountTargetId = mounttargetid
          @IpAddress = ipaddress
          @FSID = fsid
          @LifeCycleState = lifecyclestate
          @NetworkInterface = networkinterface
          @VpcId = vpcid
          @VpcName = vpcname
          @SubnetId = subnetid
          @SubnetName = subnetname
          @CcnID = ccnid
          @CidrBlock = cidrblock
          @ServerList = serverlist
          @ServerListTruncated = serverlisttruncated
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @MountTargetId = params['MountTargetId']
          @IpAddress = params['IpAddress']
          @FSID = params['FSID']
          @LifeCycleState = params['LifeCycleState']
          @NetworkInterface = params['NetworkInterface']
          @VpcId = params['VpcId']
          @VpcName = params['VpcName']
          @SubnetId = params['SubnetId']
          @SubnetName = params['SubnetName']
          @CcnID = params['CcnID']
          @CidrBlock = params['CidrBlock']
          @ServerList = params['ServerList']
          @ServerListTruncated = params['ServerListTruncated']
        end
      end

      # OverrideCfsRules请求参数结构体
      class OverrideCfsRulesRequest < TencentCloud::Common::AbstractModel
        # @param PermissionGroupId: 权限组 ID
        # @type PermissionGroupId: String
        # @param RuleList: 权限组规则列表
        # @type RuleList: Array

        attr_accessor :PermissionGroupId, :RuleList

        def initialize(permissiongroupid=nil, rulelist=nil)
          @PermissionGroupId = permissiongroupid
          @RuleList = rulelist
        end

        def deserialize(params)
          @PermissionGroupId = params['PermissionGroupId']
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              inputpermissiongrouprules_tmp = InputPermissionGroupRules.new
              inputpermissiongrouprules_tmp.deserialize(i)
              @RuleList << inputpermissiongrouprules_tmp
            end
          end
        end
      end

      # OverrideCfsRules返回参数结构体
      class OverrideCfsRulesResponse < TencentCloud::Common::AbstractModel
        # @param RuleList: 权限组规则列表
        # @type RuleList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleList, :RequestId

        def initialize(rulelist=nil, requestid=nil)
          @RuleList = rulelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RuleList'].nil?
            @RuleList = []
            params['RuleList'].each do |i|
              pgroupruleinfo_tmp = PGroupRuleInfo.new
              pgroupruleinfo_tmp.deserialize(i)
              @RuleList << pgroupruleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 文件系统绑定权限组信息
      class PGroup < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组ID
        # @type PGroupId: String
        # @param Name: 权限组名称
        # @type Name: String

        attr_accessor :PGroupId, :Name

        def initialize(pgroupid=nil, name=nil)
          @PGroupId = pgroupid
          @Name = name
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @Name = params['Name']
        end
      end

      # 权限组数组
      class PGroupInfo < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组ID
        # @type PGroupId: String
        # @param Name: 权限组名称
        # @type Name: String
        # @param DescInfo: 描述信息
        # @type DescInfo: String
        # @param CDate: 创建时间
        # @type CDate: String
        # @param BindCfsNum: 关联文件系统个数
        # @type BindCfsNum: Integer

        attr_accessor :PGroupId, :Name, :DescInfo, :CDate, :BindCfsNum

        def initialize(pgroupid=nil, name=nil, descinfo=nil, cdate=nil, bindcfsnum=nil)
          @PGroupId = pgroupid
          @Name = name
          @DescInfo = descinfo
          @CDate = cdate
          @BindCfsNum = bindcfsnum
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @Name = params['Name']
          @DescInfo = params['DescInfo']
          @CDate = params['CDate']
          @BindCfsNum = params['BindCfsNum']
        end
      end

      # 权限组规则列表
      class PGroupRuleInfo < TencentCloud::Common::AbstractModel
        # @param RuleId: <p>规则ID</p>
        # @type RuleId: String
        # @param AuthClientIp: <p>允许访问的客户端IP</p>
        # @type AuthClientIp: String
        # @param RWPermission: <p>读写权限, ro为只读，rw为读写</p>
        # @type RWPermission: String
        # @param UserPermission: <p>all_squash：所有访问用户（含 root 用户）都会被映射为匿名用户或用户组。<br>no_all_squash：所有访问用户（含 root 用户）均保持原有的 UID/GID 信息。<br>root_squash：将来访的 root 用户映射为匿名用户或用户组，非 root 用户保持原有的 UID/GID 信息。<br>no_root_squash：与 no_all_squash 效果一致，所有访问用户（含 root 用户）均保持原有的 UID/GID 信息</p>
        # @type UserPermission: String
        # @param Priority: <p>规则优先级，1-100。 其中 1 为最高，100为最低</p>
        # @type Priority: Integer
        # @param RuleDescription: <p>权限组规则备注描述</p><p>参数格式：1-255个字符</p>
        # @type RuleDescription: String

        attr_accessor :RuleId, :AuthClientIp, :RWPermission, :UserPermission, :Priority, :RuleDescription

        def initialize(ruleid=nil, authclientip=nil, rwpermission=nil, userpermission=nil, priority=nil, ruledescription=nil)
          @RuleId = ruleid
          @AuthClientIp = authclientip
          @RWPermission = rwpermission
          @UserPermission = userpermission
          @Priority = priority
          @RuleDescription = ruledescription
        end

        def deserialize(params)
          @RuleId = params['RuleId']
          @AuthClientIp = params['AuthClientIp']
          @RWPermission = params['RWPermission']
          @UserPermission = params['UserPermission']
          @Priority = params['Priority']
          @RuleDescription = params['RuleDescription']
        end
      end

      # 生命周期管理策略关联目录的绝对路径
      class PathInfo < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统ID
        # @type FileSystemId: String
        # @param Path: 目录绝对路径
        # @type Path: String
        # @param DataFlowId: 数据流动Id
        # @type DataFlowId: String

        attr_accessor :FileSystemId, :Path, :DataFlowId

        def initialize(filesystemid=nil, path=nil, dataflowid=nil)
          @FileSystemId = filesystemid
          @Path = path
          @DataFlowId = dataflowid
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @Path = params['Path']
          @DataFlowId = params['DataFlowId']
        end
      end

      # RunDataRetrievalTask请求参数结构体
      class RunDataRetrievalTaskRequest < TencentCloud::Common::AbstractModel
        # @param DataRetrievalId: <p>数据检索 ID。可通过 DescribeDataRetrieval 接口获取。</p>
        # @type DataRetrievalId: String

        attr_accessor :DataRetrievalId

        def initialize(dataretrievalid=nil)
          @DataRetrievalId = dataretrievalid
        end

        def deserialize(params)
          @DataRetrievalId = params['DataRetrievalId']
        end
      end

      # RunDataRetrievalTask返回参数结构体
      class RunDataRetrievalTaskResponse < TencentCloud::Common::AbstractModel
        # @param DataRetrievalTaskId: <p>数据检索任务 ID。</p>
        # @type DataRetrievalTaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataRetrievalTaskId, :RequestId

        def initialize(dataretrievaltaskid=nil, requestid=nil)
          @DataRetrievalTaskId = dataretrievaltaskid
          @RequestId = requestid
        end

        def deserialize(params)
          @DataRetrievalTaskId = params['DataRetrievalTaskId']
          @RequestId = params['RequestId']
        end
      end

      # ScaleUpFileSystem请求参数结构体
      class ScaleUpFileSystemRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统ID，通过查询文件系统列表获取；<a href="https://cloud.tencent.com/document/product/582/38170">DescribeCfsFileSystems</a></p>
        # @type FileSystemId: String
        # @param TargetCapacity: <p>扩容的目标容量（单位GiB）</p>
        # @type TargetCapacity: Integer
        # @param TargetCacheSize: <p>缓存空间扩容的目标容量，单位 GiB。仅 StorageType=TVOL 时生效，其余类型传入将被忽略。步长 40960 GiB（40TiB）。不传表示仅扩容容量空间、缓存空间保持不变</p><p>单位：GiB</p>
        # @type TargetCacheSize: Integer

        attr_accessor :FileSystemId, :TargetCapacity, :TargetCacheSize

        def initialize(filesystemid=nil, targetcapacity=nil, targetcachesize=nil)
          @FileSystemId = filesystemid
          @TargetCapacity = targetcapacity
          @TargetCacheSize = targetcachesize
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @TargetCapacity = params['TargetCapacity']
          @TargetCacheSize = params['TargetCacheSize']
        end
      end

      # ScaleUpFileSystem返回参数结构体
      class ScaleUpFileSystemResponse < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统Id</p>
        # @type FileSystemId: String
        # @param TargetCapacity: <p>扩容的目标容量（单位GiB）</p>
        # @type TargetCapacity: Integer
        # @param TargetCacheSize: <p>缓存空间扩容的目标容量，单位 GiB。仅 StorageType=TVOL 时生效，其余类型传入将被忽略。步长 40960 GiB（40TiB）。不传表示仅扩容容量空间、缓存空间保持不变</p><p>单位：GIB</p>
        # @type TargetCacheSize: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FileSystemId, :TargetCapacity, :TargetCacheSize, :RequestId

        def initialize(filesystemid=nil, targetcapacity=nil, targetcachesize=nil, requestid=nil)
          @FileSystemId = filesystemid
          @TargetCapacity = targetcapacity
          @TargetCacheSize = targetcachesize
          @RequestId = requestid
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @TargetCapacity = params['TargetCapacity']
          @TargetCacheSize = params['TargetCacheSize']
          @RequestId = params['RequestId']
        end
      end

      # SetUserQuota请求参数结构体
      class SetUserQuotaRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: <p>文件系统 ID,通过<a href="https://cloud.tencent.com/document/api/582/38170">查询文件系统列表</a>获取</p>
        # @type FileSystemId: String
        # @param UserType: <p>指定配额类型，包括Uid、Gid，Dir，分别代表用户配额，用户组配额，目录配额</p>
        # @type UserType: String
        # @param UserId: <p>UID/GID信息</p>
        # @type UserId: String
        # @param CapacityHardLimit: <p>容量硬限制，单位GiB。设置范围10-10000000。</p>
        # @type CapacityHardLimit: Integer
        # @param FileHardLimit: <p>文件硬限制</p><p>取值范围：[1000, 1000000000]</p><p>单位：个</p><p>默认值：无默认值</p>
        # @type FileHardLimit: Integer
        # @param DirectoryPath: <p>需设置配额的目录路径，必须以 /cfs/ 开头，代表文件存储实例内部的逻辑路径，而非本地挂载点路径。不同目录之间不可存在包含关系。<br>示例：</p><ul><li>若挂载的是CFS根目录 /，需对挂载路径下的 test1/test2 设置配额，则入参值为 /cfs/test1/test2</li><li>若挂载的是CFS子目录 /subdir，需对挂载路径下的 test1/test2 设置配额，则入参值为 /cfs/subdir/test1/test2</li></ul>
        # @type DirectoryPath: String

        attr_accessor :FileSystemId, :UserType, :UserId, :CapacityHardLimit, :FileHardLimit, :DirectoryPath

        def initialize(filesystemid=nil, usertype=nil, userid=nil, capacityhardlimit=nil, filehardlimit=nil, directorypath=nil)
          @FileSystemId = filesystemid
          @UserType = usertype
          @UserId = userid
          @CapacityHardLimit = capacityhardlimit
          @FileHardLimit = filehardlimit
          @DirectoryPath = directorypath
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @UserType = params['UserType']
          @UserId = params['UserId']
          @CapacityHardLimit = params['CapacityHardLimit']
          @FileHardLimit = params['FileHardLimit']
          @DirectoryPath = params['DirectoryPath']
        end
      end

      # SetUserQuota返回参数结构体
      class SetUserQuotaResponse < TencentCloud::Common::AbstractModel
        # @param UserId: <p>UID/GID信息</p>
        # @type UserId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UserId, :RequestId

        def initialize(userid=nil, requestid=nil)
          @UserId = userid
          @RequestId = requestid
        end

        def deserialize(params)
          @UserId = params['UserId']
          @RequestId = params['RequestId']
        end
      end

      # SignUpCfsService请求参数结构体
      class SignUpCfsServiceRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # SignUpCfsService返回参数结构体
      class SignUpCfsServiceResponse < TencentCloud::Common::AbstractModel
        # @param CfsServiceStatus: 该用户当前 CFS 服务的状态，creating 是开通中，created 是已开通
        # @type CfsServiceStatus: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CfsServiceStatus, :RequestId

        def initialize(cfsservicestatus=nil, requestid=nil)
          @CfsServiceStatus = cfsservicestatus
          @RequestId = requestid
        end

        def deserialize(params)
          @CfsServiceStatus = params['CfsServiceStatus']
          @RequestId = params['RequestId']
        end
      end

      # 快照信息
      class SnapshotInfo < TencentCloud::Common::AbstractModel
        # @param CreationTime: <p>创建快照时间</p>
        # @type CreationTime: String
        # @param SnapshotName: <p>快照名称</p>
        # @type SnapshotName: String
        # @param SnapshotId: <p>快照ID</p>
        # @type SnapshotId: String
        # @param Status: <p>快照状态，creating-创建中；available-运行中；deleting-删除中；rollbacking-new 创建新文件系统中；create-failed 创建失败</p>
        # @type Status: String
        # @param RegionName: <p>地域名称</p>
        # @type RegionName: String
        # @param FileSystemId: <p>文件系统ID</p>
        # @type FileSystemId: String
        # @param Size: <p>快照大小</p><p>单位：MiB</p>
        # @type Size: Integer
        # @param AliveDay: <p>保留时长天</p>
        # @type AliveDay: Integer
        # @param Percent: <p>快照进度百分比，1表示1% 范围1-100</p>
        # @type Percent: Integer
        # @param AppId: <p>账号ID</p>
        # @type AppId: Integer
        # @param DeleteTime: <p>快照删除时间</p>
        # @type DeleteTime: String
        # @param FsName: <p>文件系统名称</p>
        # @type FsName: String
        # @param Tags: <p>快照标签</p>
        # @type Tags: Array
        # @param SnapshotType: <p>快照类型，general为通用系列快照，turbo为Turbo系列快照</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SnapshotType: String
        # @param SnapshotTime: <p>实际快照时间，反映快照对应文件系统某个时刻的数据。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SnapshotTime: String
        # @param FinishTime: <p>快照完成时间</p>
        # @type FinishTime: String

        attr_accessor :CreationTime, :SnapshotName, :SnapshotId, :Status, :RegionName, :FileSystemId, :Size, :AliveDay, :Percent, :AppId, :DeleteTime, :FsName, :Tags, :SnapshotType, :SnapshotTime, :FinishTime

        def initialize(creationtime=nil, snapshotname=nil, snapshotid=nil, status=nil, regionname=nil, filesystemid=nil, size=nil, aliveday=nil, percent=nil, appid=nil, deletetime=nil, fsname=nil, tags=nil, snapshottype=nil, snapshottime=nil, finishtime=nil)
          @CreationTime = creationtime
          @SnapshotName = snapshotname
          @SnapshotId = snapshotid
          @Status = status
          @RegionName = regionname
          @FileSystemId = filesystemid
          @Size = size
          @AliveDay = aliveday
          @Percent = percent
          @AppId = appid
          @DeleteTime = deletetime
          @FsName = fsname
          @Tags = tags
          @SnapshotType = snapshottype
          @SnapshotTime = snapshottime
          @FinishTime = finishtime
        end

        def deserialize(params)
          @CreationTime = params['CreationTime']
          @SnapshotName = params['SnapshotName']
          @SnapshotId = params['SnapshotId']
          @Status = params['Status']
          @RegionName = params['RegionName']
          @FileSystemId = params['FileSystemId']
          @Size = params['Size']
          @AliveDay = params['AliveDay']
          @Percent = params['Percent']
          @AppId = params['AppId']
          @DeleteTime = params['DeleteTime']
          @FsName = params['FsName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @Tags << taginfo_tmp
            end
          end
          @SnapshotType = params['SnapshotType']
          @SnapshotTime = params['SnapshotTime']
          @FinishTime = params['FinishTime']
        end
      end

      # 快照操作日志
      class SnapshotOperateLog < TencentCloud::Common::AbstractModel
        # @param Action: 操作类型
        # CreateCfsSnapshot：创建快照
        # DeleteCfsSnapshot：删除快照
        # CreateCfsFileSystem：创建文件系统
        # UpdateCfsSnapshotAttribute：更新快照
        # @type Action: String
        # @param ActionTime: 操作时间
        # @type ActionTime: String
        # @param ActionName: 操作名称
        # CreateCfsSnapshot
        # DeleteCfsSnapshot
        # CreateCfsFileSystem
        # UpdateCfsSnapshotAttribute
        # @type ActionName: String
        # @param Operator: 操作者uin
        # @type Operator: String
        # @param Result: 1-任务进行中；2-任务成功；3-任务失败
        # @type Result: Integer

        attr_accessor :Action, :ActionTime, :ActionName, :Operator, :Result

        def initialize(action=nil, actiontime=nil, actionname=nil, operator=nil, result=nil)
          @Action = action
          @ActionTime = actiontime
          @ActionName = actionname
          @Operator = operator
          @Result = result
        end

        def deserialize(params)
          @Action = params['Action']
          @ActionTime = params['ActionTime']
          @ActionName = params['ActionName']
          @Operator = params['Operator']
          @Result = params['Result']
        end
      end

      # 文件系统快照统计
      class SnapshotStatistics < TencentCloud::Common::AbstractModel
        # @param Region: 地域
        # @type Region: String
        # @param SnapshotNumber: 快照总个数
        # @type SnapshotNumber: Integer
        # @param SnapshotSize: 快照总容量，单位是MiB
        # @type SnapshotSize: Integer

        attr_accessor :Region, :SnapshotNumber, :SnapshotSize

        def initialize(region=nil, snapshotnumber=nil, snapshotsize=nil)
          @Region = region
          @SnapshotNumber = snapshotnumber
          @SnapshotSize = snapshotsize
        end

        def deserialize(params)
          @Region = params['Region']
          @SnapshotNumber = params['SnapshotNumber']
          @SnapshotSize = params['SnapshotSize']
        end
      end

      # StopLifecycleDataTask请求参数结构体
      class StopLifecycleDataTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # StopLifecycleDataTask返回参数结构体
      class StopLifecycleDataTaskResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # StopMigrationTask请求参数结构体
      class StopMigrationTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 迁移任务Id
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # StopMigrationTask返回参数结构体
      class StopMigrationTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 迁移任务Id
        # @type TaskId: String
        # @param Status: 迁移状态。0: 已完成；1: 创建中；2: 运行中；3: 终止中；4: 已终止；5: 创建失败；6: 运行失败；7: 结束中；8: 删除中；9: 等待中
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

      # Tag信息单元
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

      # 分层存储详细信息
      class TieringDetailInfo < TencentCloud::Common::AbstractModel
        # @param TieringSizeInBytes: <p>低频存储容量</p><p>单位：Byte, B, 字节</p>
        # @type TieringSizeInBytes: Integer
        # @param SecondaryTieringSizeInBytes: <p>冷存储容量</p><p>单位：Byte, B, 字节</p>
        # @type SecondaryTieringSizeInBytes: Integer

        attr_accessor :TieringSizeInBytes, :SecondaryTieringSizeInBytes

        def initialize(tieringsizeinbytes=nil, secondarytieringsizeinbytes=nil)
          @TieringSizeInBytes = tieringsizeinbytes
          @SecondaryTieringSizeInBytes = secondarytieringsizeinbytes
        end

        def deserialize(params)
          @TieringSizeInBytes = params['TieringSizeInBytes']
          @SecondaryTieringSizeInBytes = params['SecondaryTieringSizeInBytes']
        end
      end

      # UnbindAccessCert请求参数结构体
      class UnbindAccessCertRequest < TencentCloud::Common::AbstractModel
        # @param CertId: 访问凭证ID
        # @type CertId: String
        # @param FileSystemId: 文件系统 ID
        # @type FileSystemId: String

        attr_accessor :CertId, :FileSystemId

        def initialize(certid=nil, filesystemid=nil)
          @CertId = certid
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @CertId = params['CertId']
          @FileSystemId = params['FileSystemId']
        end
      end

      # UnbindAccessCert返回参数结构体
      class UnbindAccessCertResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UnbindAutoSnapshotPolicy请求参数结构体
      class UnbindAutoSnapshotPolicyRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemIds: 需要解绑的文件系统ID列表，用"," 分割，文件系统ID，通过查询文件系统列表获取；[DescribeCfsFileSystems](https://cloud.tencent.com/document/product/582/38170)
        # @type FileSystemIds: String
        # @param AutoSnapshotPolicyId: 解绑的快照策略ID，可以通过[DescribeAutoSnapshotPolicies](https://cloud.tencent.com/document/api/582/80208) 查询获取
        # @type AutoSnapshotPolicyId: String

        attr_accessor :FileSystemIds, :AutoSnapshotPolicyId

        def initialize(filesystemids=nil, autosnapshotpolicyid=nil)
          @FileSystemIds = filesystemids
          @AutoSnapshotPolicyId = autosnapshotpolicyid
        end

        def deserialize(params)
          @FileSystemIds = params['FileSystemIds']
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
        end
      end

      # UnbindAutoSnapshotPolicy返回参数结构体
      class UnbindAutoSnapshotPolicyResponse < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 快照策略ID
        # @type AutoSnapshotPolicyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoSnapshotPolicyId, :RequestId

        def initialize(autosnapshotpolicyid=nil, requestid=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @RequestId = requestid
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @RequestId = params['RequestId']
        end
      end

      # UpdateAccessCert请求参数结构体
      class UpdateAccessCertRequest < TencentCloud::Common::AbstractModel
        # @param CertId: <p>访问凭证ID</p>
        # @type CertId: String
        # @param CertDesc: <p>访问凭证描述</p>
        # @type CertDesc: String

        attr_accessor :CertId, :CertDesc

        def initialize(certid=nil, certdesc=nil)
          @CertId = certid
          @CertDesc = certdesc
        end

        def deserialize(params)
          @CertId = params['CertId']
          @CertDesc = params['CertDesc']
        end
      end

      # UpdateAccessCert返回参数结构体
      class UpdateAccessCertResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateAutoSnapshotPolicy请求参数结构体
      class UpdateAutoSnapshotPolicyRequest < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 解绑的快照策略ID，可以通过[DescribeAutoSnapshotPolicies](https://cloud.tencent.com/document/api/582/80208) 查询获取
        # @type AutoSnapshotPolicyId: String
        # @param PolicyName: 快照策略名称，不超过64个字符
        # @type PolicyName: String
        # @param DayOfWeek: 快照定期备份，按照星期一到星期日。 1代表星期一，7代表星期日，与DayOfMonth，IntervalDays 三者选一个
        # @type DayOfWeek: String
        # @param Hour: 快照定期备份在一天的哪一小时
        # @type Hour: String
        # @param AliveDays: 快照保留天数
        # @type AliveDays: Integer
        # @param IsActivated: 是否激活定期快照功能；1代表激活，0代表未激活
        # @type IsActivated: Integer
        # @param DayOfMonth: 定期快照在每月的第几天创建快照，该参数与DayOfWeek,IntervalDays 三者选一
        # @type DayOfMonth: String
        # @param IntervalDays: 间隔天数定期执行快照，该参数与DayOfWeek,DayOfMonth 三者选一
        # @type IntervalDays: Integer

        attr_accessor :AutoSnapshotPolicyId, :PolicyName, :DayOfWeek, :Hour, :AliveDays, :IsActivated, :DayOfMonth, :IntervalDays

        def initialize(autosnapshotpolicyid=nil, policyname=nil, dayofweek=nil, hour=nil, alivedays=nil, isactivated=nil, dayofmonth=nil, intervaldays=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @PolicyName = policyname
          @DayOfWeek = dayofweek
          @Hour = hour
          @AliveDays = alivedays
          @IsActivated = isactivated
          @DayOfMonth = dayofmonth
          @IntervalDays = intervaldays
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @PolicyName = params['PolicyName']
          @DayOfWeek = params['DayOfWeek']
          @Hour = params['Hour']
          @AliveDays = params['AliveDays']
          @IsActivated = params['IsActivated']
          @DayOfMonth = params['DayOfMonth']
          @IntervalDays = params['IntervalDays']
        end
      end

      # UpdateAutoSnapshotPolicy返回参数结构体
      class UpdateAutoSnapshotPolicyResponse < TencentCloud::Common::AbstractModel
        # @param AutoSnapshotPolicyId: 快照策略ID
        # @type AutoSnapshotPolicyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AutoSnapshotPolicyId, :RequestId

        def initialize(autosnapshotpolicyid=nil, requestid=nil)
          @AutoSnapshotPolicyId = autosnapshotpolicyid
          @RequestId = requestid
        end

        def deserialize(params)
          @AutoSnapshotPolicyId = params['AutoSnapshotPolicyId']
          @RequestId = params['RequestId']
        end
      end

      # UpdateCfsFileSystemName请求参数结构体
      class UpdateCfsFileSystemNameRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID,通过[查询文件系统接口](https://cloud.tencent.com/document/api/582/38170)获取
        # @type FileSystemId: String
        # @param FsName: 用户自定义文件系统名称，64字节内的中文字母数字或者 _,-,与CreationToken 至少填一个
        # @type FsName: String

        attr_accessor :FileSystemId, :FsName

        def initialize(filesystemid=nil, fsname=nil)
          @FileSystemId = filesystemid
          @FsName = fsname
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @FsName = params['FsName']
        end
      end

      # UpdateCfsFileSystemName返回参数结构体
      class UpdateCfsFileSystemNameResponse < TencentCloud::Common::AbstractModel
        # @param CreationToken: 用户自定义文件系统名称
        # @type CreationToken: String
        # @param FileSystemId: 文件系统ID
        # @type FileSystemId: String
        # @param FsName: 用户自定义文件系统名称
        # @type FsName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CreationToken, :FileSystemId, :FsName, :RequestId

        def initialize(creationtoken=nil, filesystemid=nil, fsname=nil, requestid=nil)
          @CreationToken = creationtoken
          @FileSystemId = filesystemid
          @FsName = fsname
          @RequestId = requestid
        end

        def deserialize(params)
          @CreationToken = params['CreationToken']
          @FileSystemId = params['FileSystemId']
          @FsName = params['FsName']
          @RequestId = params['RequestId']
        end
      end

      # UpdateCfsFileSystemPGroup请求参数结构体
      class UpdateCfsFileSystemPGroupRequest < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组 ID，可通过[DescribeCfsPGroups接口](https://cloud.tencent.com/document/api/582/38157)获取
        # @type PGroupId: String
        # @param FileSystemId: 文件系统 ID，通过[查询文件系统接口](https://cloud.tencent.com/document/api/582/38170)获取
        # @type FileSystemId: String

        attr_accessor :PGroupId, :FileSystemId

        def initialize(pgroupid=nil, filesystemid=nil)
          @PGroupId = pgroupid
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @FileSystemId = params['FileSystemId']
        end
      end

      # UpdateCfsFileSystemPGroup返回参数结构体
      class UpdateCfsFileSystemPGroupResponse < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组 ID
        # @type PGroupId: String
        # @param FileSystemId: 文件系统 ID
        # @type FileSystemId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PGroupId, :FileSystemId, :RequestId

        def initialize(pgroupid=nil, filesystemid=nil, requestid=nil)
          @PGroupId = pgroupid
          @FileSystemId = filesystemid
          @RequestId = requestid
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @FileSystemId = params['FileSystemId']
          @RequestId = params['RequestId']
        end
      end

      # UpdateCfsFileSystemSizeLimit请求参数结构体
      class UpdateCfsFileSystemSizeLimitRequest < TencentCloud::Common::AbstractModel
        # @param FsLimit: 文件系统容量限制大小，输入范围0-1073741824, 单位为GB；其中输入值为0时，表示不限制文件系统容量。
        # @type FsLimit: Integer
        # @param FileSystemId: 文件系统 ID，此功能需要开白使用，请[提交工单](https://console.cloud.tencent.com/workorder/category?from=ticket-tab)进行申请。当前仅支持通用标准型文件系统设置存储容量上限。该参数通过[查询文件系统](https://cloud.tencent.com/document/product/582/38170)获取。
        # @type FileSystemId: String

        attr_accessor :FsLimit, :FileSystemId

        def initialize(fslimit=nil, filesystemid=nil)
          @FsLimit = fslimit
          @FileSystemId = filesystemid
        end

        def deserialize(params)
          @FsLimit = params['FsLimit']
          @FileSystemId = params['FileSystemId']
        end
      end

      # UpdateCfsFileSystemSizeLimit返回参数结构体
      class UpdateCfsFileSystemSizeLimitResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateCfsPGroup请求参数结构体
      class UpdateCfsPGroupRequest < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组 ID，可通过[DescribeCfsPGroups接口](https://cloud.tencent.com/document/api/582/38157)获取
        # @type PGroupId: String
        # @param Name: 权限组名称，1-64个字符且只能为中文，字母，数字，下划线或横线
        # @type Name: String
        # @param DescInfo: 权限组描述信息，1-255个字符。 Name和Descinfo不能同时为空
        # @type DescInfo: String

        attr_accessor :PGroupId, :Name, :DescInfo

        def initialize(pgroupid=nil, name=nil, descinfo=nil)
          @PGroupId = pgroupid
          @Name = name
          @DescInfo = descinfo
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @Name = params['Name']
          @DescInfo = params['DescInfo']
        end
      end

      # UpdateCfsPGroup返回参数结构体
      class UpdateCfsPGroupResponse < TencentCloud::Common::AbstractModel
        # @param PGroupId: 权限组ID
        # @type PGroupId: String
        # @param Name: 权限组名称
        # @type Name: String
        # @param DescInfo: 描述信息
        # @type DescInfo: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PGroupId, :Name, :DescInfo, :RequestId

        def initialize(pgroupid=nil, name=nil, descinfo=nil, requestid=nil)
          @PGroupId = pgroupid
          @Name = name
          @DescInfo = descinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @Name = params['Name']
          @DescInfo = params['DescInfo']
          @RequestId = params['RequestId']
        end
      end

      # UpdateCfsRule请求参数结构体
      class UpdateCfsRuleRequest < TencentCloud::Common::AbstractModel
        # @param PGroupId: <p>权限组 ID，可通过<a href="https://cloud.tencent.com/document/api/582/38157">DescribeCfsPGroups接口</a>获取</p>
        # @type PGroupId: String
        # @param RuleId: <p>规则 ID，可通过<a href="https://cloud.tencent.com/document/api/582/38156">DescribeCfsRules</a>接口获取</p>
        # @type RuleId: String
        # @param AuthClientIp: <p>可以填写单个 IP 或者单个网段，例如 10.1.10.11 或者 10.10.1.0/24。默认来访地址为*表示允许所有。同时需要注意，此处需填写 CVM 的内网 IP。</p>
        # @type AuthClientIp: String
        # @param RWPermission: <p>读写权限, 值为RO、RW；其中 RO 为只读，RW 为读写，不填默认为只读</p>
        # @type RWPermission: String
        # @param UserPermission: <p>用户权限，值为all_squash、no_all_squash、root_squash、no_root_squash，默认值为root_squash<br>all_squash：所有访问用户（含 root 用户）都会被映射为匿名用户或用户组。<br>no_all_squash：所有访问用户（含 root 用户）均保持原有的 UID/GID 信息。<br>root_squash：将来访的 root 用户映射为匿名用户或用户组，非 root 用户保持原有的 UID/GID 信息。<br>no_root_squash：与 no_all_squash 效果一致，所有访问用户（含 root 用户）均保持原有的 UID/GID 信息</p>
        # @type UserPermission: String
        # @param Priority: <p>规则优先级，参数范围1-100。 其中 1 为最高，100为最低，默认值为100</p>
        # @type Priority: Integer
        # @param RuleDescription: <p>权限组规则备注说明</p><p>入参限制：1-255个字符</p>
        # @type RuleDescription: String

        attr_accessor :PGroupId, :RuleId, :AuthClientIp, :RWPermission, :UserPermission, :Priority, :RuleDescription

        def initialize(pgroupid=nil, ruleid=nil, authclientip=nil, rwpermission=nil, userpermission=nil, priority=nil, ruledescription=nil)
          @PGroupId = pgroupid
          @RuleId = ruleid
          @AuthClientIp = authclientip
          @RWPermission = rwpermission
          @UserPermission = userpermission
          @Priority = priority
          @RuleDescription = ruledescription
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @RuleId = params['RuleId']
          @AuthClientIp = params['AuthClientIp']
          @RWPermission = params['RWPermission']
          @UserPermission = params['UserPermission']
          @Priority = params['Priority']
          @RuleDescription = params['RuleDescription']
        end
      end

      # UpdateCfsRule返回参数结构体
      class UpdateCfsRuleResponse < TencentCloud::Common::AbstractModel
        # @param PGroupId: <p>权限组 ID</p>
        # @type PGroupId: String
        # @param RuleId: <p>规则 ID</p>
        # @type RuleId: String
        # @param AuthClientIp: <p>允许访问的客户端 IP 或者 IP 段</p>
        # @type AuthClientIp: String
        # @param RWPermission: <p>读写权限</p>
        # @type RWPermission: String
        # @param UserPermission: <p>用户权限</p>
        # @type UserPermission: String
        # @param Priority: <p>优先级</p>
        # @type Priority: Integer
        # @param RuleDescription: <p>权限组规则备注描述</p>
        # @type RuleDescription: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PGroupId, :RuleId, :AuthClientIp, :RWPermission, :UserPermission, :Priority, :RuleDescription, :RequestId

        def initialize(pgroupid=nil, ruleid=nil, authclientip=nil, rwpermission=nil, userpermission=nil, priority=nil, ruledescription=nil, requestid=nil)
          @PGroupId = pgroupid
          @RuleId = ruleid
          @AuthClientIp = authclientip
          @RWPermission = rwpermission
          @UserPermission = userpermission
          @Priority = priority
          @RuleDescription = ruledescription
          @RequestId = requestid
        end

        def deserialize(params)
          @PGroupId = params['PGroupId']
          @RuleId = params['RuleId']
          @AuthClientIp = params['AuthClientIp']
          @RWPermission = params['RWPermission']
          @UserPermission = params['UserPermission']
          @Priority = params['Priority']
          @RuleDescription = params['RuleDescription']
          @RequestId = params['RequestId']
        end
      end

      # UpdateCfsSnapshotAttribute请求参数结构体
      class UpdateCfsSnapshotAttributeRequest < TencentCloud::Common::AbstractModel
        # @param SnapshotId: 快照ID，可以通过[DescribeCfsSnapshots](https://cloud.tencent.com/document/api/582/80206) 查询获取
        # @type SnapshotId: String
        # @param SnapshotName: 文件系统快照名称，与AliveDays 必须填一个，快照名称，支持不超过64字符长度，支持中文、数字、_、-
        # @type SnapshotName: String
        # @param AliveDays: 文件系统快照保留天数，与SnapshotName必须填一个，如果原来是永久保留时间，不允许修改成短期有效期
        # @type AliveDays: Integer

        attr_accessor :SnapshotId, :SnapshotName, :AliveDays

        def initialize(snapshotid=nil, snapshotname=nil, alivedays=nil)
          @SnapshotId = snapshotid
          @SnapshotName = snapshotname
          @AliveDays = alivedays
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
          @SnapshotName = params['SnapshotName']
          @AliveDays = params['AliveDays']
        end
      end

      # UpdateCfsSnapshotAttribute返回参数结构体
      class UpdateCfsSnapshotAttributeResponse < TencentCloud::Common::AbstractModel
        # @param SnapshotId: 文件系统快照ID
        # @type SnapshotId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SnapshotId, :RequestId

        def initialize(snapshotid=nil, requestid=nil)
          @SnapshotId = snapshotid
          @RequestId = requestid
        end

        def deserialize(params)
          @SnapshotId = params['SnapshotId']
          @RequestId = params['RequestId']
        end
      end

      # UpdateFileSystemBandwidthLimit请求参数结构体
      class UpdateFileSystemBandwidthLimitRequest < TencentCloud::Common::AbstractModel
        # @param FileSystemId: 文件系统 ID,可通过[DescribeCfsFileSystems](https://cloud.tencent.com/document/api/582/38170)接口获取
        # @type FileSystemId: String
        # @param BandwidthLimit: 文件系统带宽，仅吞吐型可填。单位MiB/s，最小为1GiB/s，最大200GiB/s。
        # @type BandwidthLimit: Integer

        attr_accessor :FileSystemId, :BandwidthLimit

        def initialize(filesystemid=nil, bandwidthlimit=nil)
          @FileSystemId = filesystemid
          @BandwidthLimit = bandwidthlimit
        end

        def deserialize(params)
          @FileSystemId = params['FileSystemId']
          @BandwidthLimit = params['BandwidthLimit']
        end
      end

      # UpdateFileSystemBandwidthLimit返回参数结构体
      class UpdateFileSystemBandwidthLimitResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 文件系统配额信息
      class UserQuota < TencentCloud::Common::AbstractModel
        # @param UserType: <p>指定配额类型，包括Uid、Gid、Dir</p>
        # @type UserType: String
        # @param UserId: <p>UID/GID信息</p>
        # @type UserId: String
        # @param CapacityHardLimit: <p>容量硬限制，单位GiB</p>
        # @type CapacityHardLimit: Integer
        # @param FileHardLimit: <p>文件硬限制，单位个</p>
        # @type FileHardLimit: Integer
        # @param FileSystemId: <p>文件系统ID</p>
        # @type FileSystemId: String
        # @param CapacityUsed: <p>容量使用，单位GiB</p>
        # @type CapacityUsed: Integer
        # @param FileUsed: <p>文件使用个数，单位个</p>
        # @type FileUsed: Integer
        # @param DirectoryPath: <p>需设置配额的目录路径，必须以 /cfs/ 开头，代表文件存储实例内部的逻辑路径，而非本地挂载点路径。不同目录之间不可存在包含关系。<br>示例：</p><ul><li>若挂载的是CFS根目录 /，需对挂载路径下的 test1/test2 设置配额，则入参值为 /cfs/test1/test2</li><li>若挂载的是CFS子目录 /subdir，需对挂载路径下的 test1/test2 设置配额，则入参值为 /cfs/subdir/test1/test2</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DirectoryPath: String
        # @param Status: <p>配置规则状态，inavailable---配置中，available --已生效，deleting--删除中，deleted 已删除，failed--配置失败</p>
        # @type Status: String

        attr_accessor :UserType, :UserId, :CapacityHardLimit, :FileHardLimit, :FileSystemId, :CapacityUsed, :FileUsed, :DirectoryPath, :Status

        def initialize(usertype=nil, userid=nil, capacityhardlimit=nil, filehardlimit=nil, filesystemid=nil, capacityused=nil, fileused=nil, directorypath=nil, status=nil)
          @UserType = usertype
          @UserId = userid
          @CapacityHardLimit = capacityhardlimit
          @FileHardLimit = filehardlimit
          @FileSystemId = filesystemid
          @CapacityUsed = capacityused
          @FileUsed = fileused
          @DirectoryPath = directorypath
          @Status = status
        end

        def deserialize(params)
          @UserType = params['UserType']
          @UserId = params['UserId']
          @CapacityHardLimit = params['CapacityHardLimit']
          @FileHardLimit = params['FileHardLimit']
          @FileSystemId = params['FileSystemId']
          @CapacityUsed = params['CapacityUsed']
          @FileUsed = params['FileUsed']
          @DirectoryPath = params['DirectoryPath']
          @Status = params['Status']
        end
      end

    end
  end
end

