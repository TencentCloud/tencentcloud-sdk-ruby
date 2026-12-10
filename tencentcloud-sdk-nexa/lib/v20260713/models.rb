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
  module Nexa
    module V20260713
      # <p>AccountInfo 实例账号信息 账号最大连接数限制与过期时间本期不支持，已从请求与响应中移除。</p>
      class AccountInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>账号名</p>
        # @type Name: String
        # @param Host: <p>可登录主机，% 表示不限制来源</p>
        # @type Host: String
        # @param Status: <p>账号状态。取值：normal-正常、locked-已锁定（锁定后禁止登录，账号保留）</p>
        # @type Status: String

        attr_accessor :Name, :Host, :Status

        def initialize(name=nil, host=nil, status=nil)
          @Name = name
          @Host = host
          @Status = status
        end

        def deserialize(params)
          @Name = params['Name']
          @Host = params['Host']
          @Status = params['Status']
        end
      end

      # <p>AiEngineSpec AI 计算引擎（Ray 算力底座）购买参数。仅 Enable=true 时开通，开通作为创建流程的阻塞子步骤。</p>
      class AiEngineSpec < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开通 AI 计算引擎。开通作为创建流程的阻塞子步骤，实例需等 AI 引擎就绪后才置为 running，开通失败实例进入 blocked。</p>
        # @type Enable: Boolean
        # @param SecurityGroupIds: <p>AI 计算引擎使用的安全组ID列表，元素格式为 sg- 加 1-40 位字母或数字，最多 5 个，重复项自动去重；不传时使用平台默认配置。格式非法或超过 5 个返回 InvalidParameterValue.SecurityGroupIds。</p>
        # @type SecurityGroupIds: Array

        attr_accessor :Enable, :SecurityGroupIds

        def initialize(enable=nil, securitygroupids=nil)
          @Enable = enable
          @SecurityGroupIds = securitygroupids
        end

        def deserialize(params)
          @Enable = params['Enable']
          @SecurityGroupIds = params['SecurityGroupIds']
        end
      end

      # <p>AnalysisSpec 分析引擎规格（analysiscatalog + sqle 组件）。传入本结构即视为启用分析引擎；Cpu 与 Memory 须命中 DescribeSpecs（Engine=Analysis）返回的售卖档位；TDE 透明数据加密开关在本结构内。</p>
      class AnalysisSpec < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否启用分析引擎。注意：创建流程按 Analysis 结构是否存在判断，传入本结构即启用，本字段当前不参与判断。</p>
        # @type Enable: Boolean
        # @param Cpu: <p>分析引擎数据面组件的 CPU 核数，单位：核。必填，须为大于 0 的整数，且与 Memory 组合命中 DescribeSpecs（Engine=Analysis）返回的档位，否则返回 InvalidParameterValue.Spec。</p>
        # @type Cpu: Integer
        # @param Memory: <p>分析引擎数据面组件的内存大小，单位：GB。必填，须为大于 0 的整数，且与 Cpu 组合命中售卖档位。</p>
        # @type Memory: Integer
        # @param NodeCount: <p>分析引擎数据面组件的节点数，单位：个，最小 1。analysiscatalog 管控组件的副本数由实例的 DeployMode 决定（高可用版 3、单节点版 1）。</p>
        # @type NodeCount: Integer
        # @param DiskSize: <p>分析引擎数据面组件的磁盘容量，单位：GB；不传时使用默认值 20GB。仅作用于分析引擎数据面，管控组件使用默认磁盘。</p>
        # @type DiskSize: Integer
        # @param StorageType: <p>Analysis 数据面组件的存储类型，取值须在该引擎 DescribeSpecs（Engine=Analysis）返回的 DiskTypes 内，常见 CLOUD_PREMIUM、CLOUD_SSD、CLOUD_HSSD、LOCAL_SSD。不传默认 CLOUD_SSD，不会沿用实例顶层 DiskType</p>
        # @type StorageType: String
        # @param EnableEncryption: <p>是否开启 TDE 透明数据加密，默认 false，开启后实例生命周期内不可关闭（内核约束）。仅启用分析引擎时可开启：开启时校验 CAM 服务角色授权，未授权返回 AuthFailure.TDEKmsRole；并在客户账号下幂等创建 KMS CMK，失败返回 FailedOperation.TDECreateKey；TDE 地域未配置时返回 UnsupportedOperation.TDEVersion。</p>
        # @type EnableEncryption: Boolean

        attr_accessor :Enable, :Cpu, :Memory, :NodeCount, :DiskSize, :StorageType, :EnableEncryption

        def initialize(enable=nil, cpu=nil, memory=nil, nodecount=nil, disksize=nil, storagetype=nil, enableencryption=nil)
          @Enable = enable
          @Cpu = cpu
          @Memory = memory
          @NodeCount = nodecount
          @DiskSize = disksize
          @StorageType = storagetype
          @EnableEncryption = enableencryption
        end

        def deserialize(params)
          @Enable = params['Enable']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @NodeCount = params['NodeCount']
          @DiskSize = params['DiskSize']
          @StorageType = params['StorageType']
          @EnableEncryption = params['EnableEncryption']
        end
      end

      # <p>ConnectionEndpoint 单个连接端点，对应控制台连接信息中的一个条目。Address 为空表示还没有可用地址：Status=opening 时正在开通（此时也刻意不给地址），Status=closed 时未开启或引擎未启用</p>
      class ConnectionEndpoint < TencentCloud::Common::AbstractModel
        # @param Name: <p>连接方式英文标识，如 MySQL、ArrowFlightSQL、LanceDB、IcebergREST、OpenSearch、SearchDashboard</p>
        # @type Name: String
        # @param Title: <p>连接方式标题（控制台条目名称），如 MySQL 协议、Arrow Flight SQL</p>
        # @type Title: String
        # @param Description: <p>连接方式说明文案，描述该接入方式适用的场景</p>
        # @type Description: String
        # @param Address: <p>连接地址，格式为 {VIP}:{端口}，如 10.0.15.25:3306。未开启（closed）或开启中（opening）时为空字符串</p>
        # @type Address: String
        # @param Status: <p>开通状态。取值：closed-未开启、opening-开启中（已提交开通，云巢尚未完成绑定）、opened-已开启</p>
        # @type Status: String
        # @param StatusDesc: <p>开通状态中文描述，与 Status 对应：未开启 / 开启中 / 已开启</p>
        # @type StatusDesc: String

        attr_accessor :Name, :Title, :Description, :Address, :Status, :StatusDesc

        def initialize(name=nil, title=nil, description=nil, address=nil, status=nil, statusdesc=nil)
          @Name = name
          @Title = title
          @Description = description
          @Address = address
          @Status = status
          @StatusDesc = statusdesc
        end

        def deserialize(params)
          @Name = params['Name']
          @Title = params['Title']
          @Description = params['Description']
          @Address = params['Address']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
        end
      end

      # CreateInstanceAccount请求参数结构体
      class CreateInstanceAccountRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Name: <p>账号名，长度 1-32 个字符</p>
        # @type Name: String
        # @param Password: <p>账号密码，长度 8-64 个字符。复杂度不做前置校验，由引擎的密码策略决定，不合规时返回 FailedOperation.DownstreamError</p>
        # @type Password: String
        # @param Host: <p>可登录主机，默认 %（不限制来源）。传具体主机时仅该主机可登录</p>
        # @type Host: String

        attr_accessor :InstanceId, :Name, :Password, :Host

        def initialize(instanceid=nil, name=nil, password=nil, host=nil)
          @InstanceId = instanceid
          @Name = name
          @Password = password
          @Host = host
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @Password = params['Password']
          @Host = params['Host']
        end
      end

      # CreateInstanceAccount返回参数结构体
      class CreateInstanceAccountResponse < TencentCloud::Common::AbstractModel
        # @param AccountId: <p>账号ID，格式为 {账号名}@{主机}，如 app_user@%</p>
        # @type AccountId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AccountId, :RequestId

        def initialize(accountid=nil, requestid=nil)
          @AccountId = accountid
          @RequestId = requestid
        end

        def deserialize(params)
          @AccountId = params['AccountId']
          @RequestId = params['RequestId']
        end
      end

      # CreateInstances请求参数结构体
      class CreateInstancesRequest < TencentCloud::Common::AbstractModel
        # @param VpcId: <p>实例所属私有网络ID，如 vpc-qiw9x3c7。必填，须为 Region 下已存在的私有网络，且与 SubnetId 同属一个 VPC。</p>
        # @type VpcId: String
        # @param SubnetId: <p>实例所属子网ID，如 subnet-fqjveegs。必填，须属于 VpcId 指定的私有网络，且其可用区覆盖 Zone 或 Zones 中的可用区。</p>
        # @type SubnetId: String
        # @param Cpu: <p>实例数据库引擎（Nexa runtime 组件）的 CPU 核数，单位：核。必填，须为大于 0 的整数；与 Memory 的组合必须是 DescribeSpecs（Engine=Nexa）返回的售卖档位之一，否则返回 InvalidParameterValue.Spec。</p>
        # @type Cpu: Integer
        # @param Memory: <p>实例数据库引擎的内存大小，单位：GB。必填，须为大于 0 的整数；与 Cpu 的组合必须是 DescribeSpecs（Engine=Nexa）返回的售卖档位之一，否则返回 InvalidParameterValue.Spec。</p>
        # @type Memory: Integer
        # @param DiskSize: <p>实例数据库引擎的磁盘容量，单位：GB。必填，须为大于 0 的整数，并落在该档位的磁盘上下限（DescribeSpecs 返回的 DiskMin～DiskMax）之间。</p>
        # @type DiskSize: Integer
        # @param DiskType: <p>实例数据库引擎的磁盘类型。必填，取值：CLOUD_SSD-云盘、CLOUD_HSSD-增强型云盘、LOCAL_SSD-本地SSD盘，传入其他值返回 InvalidParameterValue。注意：DescribeSaleInfo 返回的 DiskTypes 可能包含 CLOUD_PREMIUM，本接口当前不接受该盘型</p>
        # @type DiskType: String
        # @param InstanceName: <p>实例名称，长度 0-64 个字符。不传或传空字符串时，默认取本次生成的实例ID（tdsqlnexa- 开头）。</p>
        # @type InstanceName: String
        # @param Zone: <p>主可用区，如 ap-guangzhou-7。与 Zones 至少传一个，两者同时传入时以 Zones 为准；须为 Region 下已开放售卖的可用区（见 DescribeSaleInfo），否则返回 InvalidParameterValue.Zone。</p>
        # @type Zone: String
        # @param Zones: <p>可用区列表，1-3 个元素，元素不可重复，须与 Region 同地域。首元素为主可用区，各组件的多副本按顺序轮询均分到这些可用区。与 Zone 至少传一个，同时传入时以本字段为准；超过 3 个或含重复值返回 InvalidParameterValue.Zone。高可用版（DeployMode=HighAvailability）建议传入多个可用区以获得跨可用区容灾。</p>
        # @type Zones: Array
        # @param NodeCount: <p>Nexa 数据面（runtime）节点数，单位：个，默认 1，最小 1。管控组件 catalog 的副本数由 DeployMode 决定（高可用版 3、单节点版 1），不取本字段。</p>
        # @type NodeCount: Integer
        # @param AdminPassword: <p>实例 root 账号密码，长度 8-64 位，须同时包含大写字母、小写字母、数字和特殊字符（如 !@#&*_+-）；不能包含空白字符，也不能包含 % $ = 三个字符（连接串与格式串场景会被转义或截断）。不传时由系统随机生成并加密保存。不符合规则返回 InvalidParameterValue.AdminPassword。</p>
        # @type AdminPassword: String
        # @param GoodsNum: <p>创建数量，默认 1，取值 1-100（超出范围按参数校验失败返回 InvalidParameterValue）。注意：当前实现只按第一个实例创建记录并启动创建流程，返回值中其余实例ID不会被真正创建，请固定传 1。</p>
        # @type GoodsNum: Integer
        # @param Port: <p>服务端口，当前版本不生效：端口由创建流程固定分配（MySQL 协议业务端口为 3306），本字段不参与创建。</p>
        # @type Port: Integer
        # @param KernelVersion: <p>内核版本号，如 1.2507.1.0，可通过 DescribeVersions 查询可选版本。不传时自动选取该产品最新启用的版本；传入的版本不存在或未启用时返回 InvalidParameterValue.KernelVersion。</p>
        # @type KernelVersion: String
        # @param DeployMode: <p>可用性配置，取值：HighAvailability-高可用版（管控组件 3 副本）、SingleNode-单节点版（管控组件 1 副本）。不传默认 SingleNode，传入其他值返回 InvalidParameterValue。</p>
        # @type DeployMode: String
        # @param EnableNexa: <p>是否启用 Nexa 数据面引擎（AS 组件），不传默认 true。为 false 时不创建 Nexa 引擎及其管控组件，此时 Cpu、Memory 也不再用于匹配 Nexa 售卖规格。</p>
        # @type EnableNexa: Boolean
        # @param Search: <p>搜索引擎规格，不传则不启用。传入后按 SearchSpec 创建 searchmaster、search 组件，可选 SearchDashboard；Cpu 与 Memory 须命中 DescribeSpecs（Engine=Search）返回的档位。</p>
        # @type Search: :class:`Tencentcloud::Nexa.v20260713.models.SearchSpec`
        # @param Analysis: <p>分析引擎规格，不传则不启用。传入后创建 analysiscatalog 与 sqle 组件；TDE 透明数据加密开关在本结构的 EnableEncryption 中。</p>
        # @type Analysis: :class:`Tencentcloud::Nexa.v20260713.models.AnalysisSpec`
        # @param WideTable: <p>宽表引擎规格，不传则不启用。启用时由 Nexa 代持创建外部 TDSQL-B 集群（用户不感知该集群），规格与盘型按上游档位目录校验，NodeCount 须与 DeployMode 匹配，不合法返回 InvalidParameterValue.Spec。</p>
        # @type WideTable: :class:`Tencentcloud::Nexa.v20260713.models.WideTableSpec`
        # @param NTS: <p>NTS 传输服务规格，不传则不启用。ntsmaster 固定 2 节点，NodeCount 作为 nts 组件的节点数，Cpu 与 Memory 由两个组件共用。</p>
        # @type NTS: :class:`Tencentcloud::Nexa.v20260713.models.NTSSpec`
        # @param EnableGooseFS: <p>是否启用 GooseFS 缓存加速，默认 false。创建时据此从 COS 资源池分配桶：启用时只匹配已配置 GooseFS 的桶，未启用时只匹配未配置 GooseFS 的桶。</p>
        # @type EnableGooseFS: Boolean
        # @param AiEngine: <p>AI 计算引擎（MCE Ray 算力底座）购买选项，不传则不开通。开通作为创建流程的阻塞子步骤，实例需等 AI 引擎就绪后才置为 running，开通失败实例进入 blocked。</p>
        # @type AiEngine: :class:`Tencentcloud::Nexa.v20260713.models.AiEngineSpec`

        attr_accessor :VpcId, :SubnetId, :Cpu, :Memory, :DiskSize, :DiskType, :InstanceName, :Zone, :Zones, :NodeCount, :AdminPassword, :GoodsNum, :Port, :KernelVersion, :DeployMode, :EnableNexa, :Search, :Analysis, :WideTable, :NTS, :EnableGooseFS, :AiEngine

        def initialize(vpcid=nil, subnetid=nil, cpu=nil, memory=nil, disksize=nil, disktype=nil, instancename=nil, zone=nil, zones=nil, nodecount=nil, adminpassword=nil, goodsnum=nil, port=nil, kernelversion=nil, deploymode=nil, enablenexa=nil, search=nil, analysis=nil, widetable=nil, nts=nil, enablegoosefs=nil, aiengine=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @Cpu = cpu
          @Memory = memory
          @DiskSize = disksize
          @DiskType = disktype
          @InstanceName = instancename
          @Zone = zone
          @Zones = zones
          @NodeCount = nodecount
          @AdminPassword = adminpassword
          @GoodsNum = goodsnum
          @Port = port
          @KernelVersion = kernelversion
          @DeployMode = deploymode
          @EnableNexa = enablenexa
          @Search = search
          @Analysis = analysis
          @WideTable = widetable
          @NTS = nts
          @EnableGooseFS = enablegoosefs
          @AiEngine = aiengine
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @DiskSize = params['DiskSize']
          @DiskType = params['DiskType']
          @InstanceName = params['InstanceName']
          @Zone = params['Zone']
          @Zones = params['Zones']
          @NodeCount = params['NodeCount']
          @AdminPassword = params['AdminPassword']
          @GoodsNum = params['GoodsNum']
          @Port = params['Port']
          @KernelVersion = params['KernelVersion']
          @DeployMode = params['DeployMode']
          @EnableNexa = params['EnableNexa']
          unless params['Search'].nil?
            @Search = SearchSpec.new
            @Search.deserialize(params['Search'])
          end
          unless params['Analysis'].nil?
            @Analysis = AnalysisSpec.new
            @Analysis.deserialize(params['Analysis'])
          end
          unless params['WideTable'].nil?
            @WideTable = WideTableSpec.new
            @WideTable.deserialize(params['WideTable'])
          end
          unless params['NTS'].nil?
            @NTS = NTSSpec.new
            @NTS.deserialize(params['NTS'])
          end
          @EnableGooseFS = params['EnableGooseFS']
          unless params['AiEngine'].nil?
            @AiEngine = AiEngineSpec.new
            @AiEngine.deserialize(params['AiEngine'])
          end
        end
      end

      # CreateInstances返回参数结构体
      class CreateInstancesResponse < TencentCloud::Common::AbstractModel
        # @param InstanceIds: <p>本次创建的实例ID列表，元素格式为 tdsqlnexa- 加 10 位 base36 字符，如 tdsqlnexa-fyglwl6kti。当前版本一次请求只创建一个实例，正常返回 1 个元素。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceIds: Array
        # @param FlowId: <p>创建流程的异步任务ID，格式为 {InstanceId}-create-instance-{唯一后缀}，用于在流程日志中追踪本次创建；实例进度请按 InstanceId 调用 DescribeInstances 或 DescribeInstanceDetail 查询。</p>
        # @type FlowId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceIds, :FlowId, :RequestId

        def initialize(instanceids=nil, flowid=nil, requestid=nil)
          @InstanceIds = instanceids
          @FlowId = flowid
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
          @FlowId = params['FlowId']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceAccounts请求参数结构体
      class DescribeInstanceAccountsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Name: <p>账号名筛选，精确匹配（引擎侧按 User 等值过滤），不传返回全部</p>
        # @type Name: String
        # @param Offset: <p>分页偏移量，从 0 开始，表示跳过前 N 条记录，默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>单次返回的记录数，取值范围 1-100，默认 10，超出范围返回 InvalidParameterValue</p>
        # @type Limit: Integer

        attr_accessor :InstanceId, :Name, :Offset, :Limit

        def initialize(instanceid=nil, name=nil, offset=nil, limit=nil)
          @InstanceId = instanceid
          @Name = name
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeInstanceAccounts返回参数结构体
      class DescribeInstanceAccountsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的账号总数，不受 Offset/Limit 影响</p>
        # @type TotalCount: Integer
        # @param Items: <p>当前页的账号列表，不含引擎内置账号</p>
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
              accountinfo_tmp = AccountInfo.new
              accountinfo_tmp.deserialize(i)
              @Items << accountinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceConnection请求参数结构体
      class DescribeInstanceConnectionRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceConnection返回参数结构体
      class DescribeInstanceConnectionResponse < TencentCloud::Common::AbstractModel
        # @param Nexa: <p>Nexa 引擎连接端点。Nexa 引擎按固定顺序返回 4 个连接端点。默认连接端点随实例创建开通；其余端点默认未开启，状态（Status）为 closed，连接地址（Address）为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Nexa: Array
        # @param Search: <p>Search 引擎连接端点列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Search: Array
        # @param Analysis: <p>Analysis 引擎连接端点列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Analysis: Array
        # @param WideTable: <p>宽表引擎 连接端点。宽表引擎未启用或尚未建成时，返回空数组。连接开通中会返回一个端点，但连接地址（Address）为空；连接开通后，该端点会提供用于读写宽表数据的连接地址。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WideTable: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Nexa, :Search, :Analysis, :WideTable, :RequestId

        def initialize(nexa=nil, search=nil, analysis=nil, widetable=nil, requestid=nil)
          @Nexa = nexa
          @Search = search
          @Analysis = analysis
          @WideTable = widetable
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Nexa'].nil?
            @Nexa = []
            params['Nexa'].each do |i|
              connectionendpoint_tmp = ConnectionEndpoint.new
              connectionendpoint_tmp.deserialize(i)
              @Nexa << connectionendpoint_tmp
            end
          end
          unless params['Search'].nil?
            @Search = []
            params['Search'].each do |i|
              connectionendpoint_tmp = ConnectionEndpoint.new
              connectionendpoint_tmp.deserialize(i)
              @Search << connectionendpoint_tmp
            end
          end
          unless params['Analysis'].nil?
            @Analysis = []
            params['Analysis'].each do |i|
              connectionendpoint_tmp = ConnectionEndpoint.new
              connectionendpoint_tmp.deserialize(i)
              @Analysis << connectionendpoint_tmp
            end
          end
          unless params['WideTable'].nil?
            @WideTable = []
            params['WideTable'].each do |i|
              connectionendpoint_tmp = ConnectionEndpoint.new
              connectionendpoint_tmp.deserialize(i)
              @WideTable << connectionendpoint_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceDetail请求参数结构体
      class DescribeInstanceDetailRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID，必填，长度 1-64 个字符，格式为 tdsqlnexa- 加 10 位 base36 字符，如 tdsqlnexa-3wu8sxzosu；未传或长度超出范围返回 InvalidParameterValue，实例不存在返回 ResourceNotFound.Instance</p>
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
        # @param InstanceId: <p>实例ID，全局唯一，格式为 tdsqlnexa- 加 10 位 base36 字符，如 tdsqlnexa-3wu8sxzosu</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称，长度 0-64 个字符；创建时未指定则由系统自动生成</p>
        # @type InstanceName: String
        # @param Region: <p>实例所在地域，如 ap-guangzhou</p>
        # @type Region: String
        # @param Zone: <p>实例主可用区，如 ap-guangzhou-7</p>
        # @type Zone: String
        # @param Zones: <p>实例的可用区列表，单可用区实例为单元素，多可用区实例返回多个可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zones: Array
        # @param Status: <p>实例状态。取值：creating-创建中、running-运行中、modifying-变配中、adding_engines-添加引擎中、removing_engines-移除引擎中、modifying_dashboard-变更Dashboard中、isolating-隔离中、isolated-已隔离、destroying-销毁中、destroyed-已销毁</p>
        # @type Status: String
        # @param StatusDesc: <p>实例状态的中文描述，与 Status 一一对应，如 创建中、运行中</p>
        # @type StatusDesc: String
        # @param NodeCount: <p>实例的节点总数，单位：个，按实例下所有组件的 node_count 求和，含管控组件副本（高可用版 catalog、analysiscatalog 各 3 个），因此可能大于 Engines 中节点数之和；组件记录缺失或查询失败时返回 0</p>
        # @type NodeCount: Integer
        # @param Cpu: <p>实例CPU核数，单位：核，取数据库引擎（runtime 组件）的规格</p>
        # @type Cpu: Integer
        # @param Memory: <p>实例内存大小，单位：GB，取数据库引擎（runtime 组件）的规格</p>
        # @type Memory: Integer
        # @param DiskSize: <p>实例磁盘大小，单位：GB，取数据库引擎（runtime 组件）的规格</p>
        # @type DiskSize: Integer
        # @param DiskType: <p>实例磁盘类型。取值：CLOUD_PREMIUM-高性能云盘、CLOUD_SSD-云盘、CLOUD_HSSD-增强型云盘</p>
        # @type DiskType: String
        # @param KernelVersion: <p>实例内核版本，如 1.2507.1.0，取实例创建时选定的引擎版本</p>
        # @type KernelVersion: String
        # @param VpcId: <p>实例所属私有网络ID，如 vpc-777724wx，取数据库引擎（runtime 组件）业务端口 3306 的网络记录</p>
        # @type VpcId: String
        # @param SubnetId: <p>实例所属子网ID，如 subnet-f2mnqyt4，取数据库引擎（runtime 组件）业务端口 3306 的网络记录</p>
        # @type SubnetId: String
        # @param Vip: <p>实例的内网访问地址（VIP），控制台与业务连接使用该地址</p>
        # @type Vip: String
        # @param VPort: <p>实例的内网服务端口，固定为 3306（MySQL 协议业务端口）；查询不到 runtime 网络记录时为 0</p>
        # @type VPort: Integer
        # @param DeployMode: <p>可用性配置。取值：HighAvailability-高可用版、SingleNode-单节点版</p>
        # @type DeployMode: String
        # @param Engines: <p>该实例已启用的引擎配置列表，未启用的引擎不返回；无引擎信息时为空数组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Engines: Array
        # @param EnableGooseFS: <p>是否开启 GooseFS 加速。取值：true-已开启、false-未开启</p>
        # @type EnableGooseFS: Boolean
        # @param EnableEncryption: <p>是否开启 TDE 透明数据加密。取值：true-已开启、false-未开启；开启后实例生命周期内不可关闭</p>
        # @type EnableEncryption: Boolean
        # @param AllowedActions: <p>当前状态下允许对该实例执行的操作名称列表，用于控制台按钮展示，与 DescribeInstances 返回同一份；含增删引擎、变配等，当前状态不满足前置条件的操作不会出现在列表中</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AllowedActions: Array
        # @param CreateTime: <p>实例创建时间，格式为 YYYY-MM-DD HH:mm:ss</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>实例最后更新时间，格式为 YYYY-MM-DD HH:mm:ss</p>
        # @type UpdateTime: String
        # @param ExpireTime: <p>实例到期时间，格式为 YYYY-MM-DD HH:mm:ss；未设置到期时间时不返回该字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireTime: String
        # @param IsolatedTime: <p>实例隔离时间，格式为 YYYY-MM-DD HH:mm:ss；未隔离时不返回该字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsolatedTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :InstanceName, :Region, :Zone, :Zones, :Status, :StatusDesc, :NodeCount, :Cpu, :Memory, :DiskSize, :DiskType, :KernelVersion, :VpcId, :SubnetId, :Vip, :VPort, :DeployMode, :Engines, :EnableGooseFS, :EnableEncryption, :AllowedActions, :CreateTime, :UpdateTime, :ExpireTime, :IsolatedTime, :RequestId

        def initialize(instanceid=nil, instancename=nil, region=nil, zone=nil, zones=nil, status=nil, statusdesc=nil, nodecount=nil, cpu=nil, memory=nil, disksize=nil, disktype=nil, kernelversion=nil, vpcid=nil, subnetid=nil, vip=nil, vport=nil, deploymode=nil, engines=nil, enablegoosefs=nil, enableencryption=nil, allowedactions=nil, createtime=nil, updatetime=nil, expiretime=nil, isolatedtime=nil, requestid=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Region = region
          @Zone = zone
          @Zones = zones
          @Status = status
          @StatusDesc = statusdesc
          @NodeCount = nodecount
          @Cpu = cpu
          @Memory = memory
          @DiskSize = disksize
          @DiskType = disktype
          @KernelVersion = kernelversion
          @VpcId = vpcid
          @SubnetId = subnetid
          @Vip = vip
          @VPort = vport
          @DeployMode = deploymode
          @Engines = engines
          @EnableGooseFS = enablegoosefs
          @EnableEncryption = enableencryption
          @AllowedActions = allowedactions
          @CreateTime = createtime
          @UpdateTime = updatetime
          @ExpireTime = expiretime
          @IsolatedTime = isolatedtime
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Region = params['Region']
          @Zone = params['Zone']
          @Zones = params['Zones']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @NodeCount = params['NodeCount']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @DiskSize = params['DiskSize']
          @DiskType = params['DiskType']
          @KernelVersion = params['KernelVersion']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Vip = params['Vip']
          @VPort = params['VPort']
          @DeployMode = params['DeployMode']
          unless params['Engines'].nil?
            @Engines = []
            params['Engines'].each do |i|
              engineconfig_tmp = EngineConfig.new
              engineconfig_tmp.deserialize(i)
              @Engines << engineconfig_tmp
            end
          end
          @EnableGooseFS = params['EnableGooseFS']
          @EnableEncryption = params['EnableEncryption']
          @AllowedActions = params['AllowedActions']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @ExpireTime = params['ExpireTime']
          @IsolatedTime = params['IsolatedTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceEngines请求参数结构体
      class DescribeInstanceEnginesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param EngineType: <p>引擎类型筛选，区分大小写。取值：Nexa-数据库引擎、Analysis-分析引擎、Search-搜索引擎。不传返回全部引擎。不支持按 WideTable 筛选，传其他值返回 InvalidParameterValue</p>
        # @type EngineType: String

        attr_accessor :InstanceId, :EngineType

        def initialize(instanceid=nil, enginetype=nil)
          @InstanceId = instanceid
          @EngineType = enginetype
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @EngineType = params['EngineType']
        end
      end

      # DescribeInstanceEngines返回参数结构体
      class DescribeInstanceEnginesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>引擎总数，等于筛选后的 Items 长度</p>
        # @type TotalCount: Integer
        # @param Items: <p>引擎配置列表，仅包含已启用的引擎</p>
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
              engineconfig_tmp = EngineConfig.new
              engineconfig_tmp.deserialize(i)
              @Items << engineconfig_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceNTS请求参数结构体
      class DescribeInstanceNTSRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceNTS返回参数结构体
      class DescribeInstanceNTSResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Status: <p>服务状态。取值：running-运行中、enabling-开启中、disabling-关闭中、modifying-调整规格中、failed-异常（开启/关闭流程失败）、disabled-未开启</p>
        # @type Status: String
        # @param StatusDesc: <p>服务状态中文描述，可直接展示：运行中 / 开启中 / 关闭中 / 调整规格中 / 异常 / 未开启</p>
        # @type StatusDesc: String
        # @param Cpu: <p>单节点 CPU 核数，ntsmaster 与 nts 组件共用；未开启时为 0</p>
        # @type Cpu: Float
        # @param Memory: <p>单节点内存大小(GB)，ntsmaster 与 nts 组件共用；未开启时为 0</p>
        # @type Memory: Float
        # @param NodeCount: <p>节点总数，为 ntsmaster（固定 2）与 nts 组件节点数之和；未开启时为 0</p>
        # @type NodeCount: Integer
        # @param Version: <p>服务版本，取实例内核版本</p>
        # @type Version: String
        # @param CreateTime: <p>开通时间，为组件最近一次开启或调整规格的时间，格式 YYYY-MM-DD HH:mm:ss；未开启时为空字符串</p>
        # @type CreateTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :Status, :StatusDesc, :Cpu, :Memory, :NodeCount, :Version, :CreateTime, :RequestId

        def initialize(instanceid=nil, status=nil, statusdesc=nil, cpu=nil, memory=nil, nodecount=nil, version=nil, createtime=nil, requestid=nil)
          @InstanceId = instanceid
          @Status = status
          @StatusDesc = statusdesc
          @Cpu = cpu
          @Memory = memory
          @NodeCount = nodecount
          @Version = version
          @CreateTime = createtime
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @NodeCount = params['NodeCount']
          @Version = params['Version']
          @CreateTime = params['CreateTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstances请求参数结构体
      class DescribeInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID筛选，按包含关系模糊匹配，可只传实例ID的一部分，如传 tdsqlnexa 可匹配全部实例；不传时不做该条件过滤</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称筛选，按包含关系模糊匹配，不区分大小写；不传时不做该条件过滤</p>
        # @type InstanceName: String
        # @param Status: <p>状态筛选，精确匹配。取值：creating-创建中、running-运行中、modifying-变配中、adding_engines-添加引擎中、removing_engines-移除引擎中、modifying_dashboard-变更Dashboard中、isolating-隔离中、isolated-已隔离、destroying-销毁中、destroyed-已销毁。传入枚举外的值返回 InvalidParameterValue.Status。不传时默认排除已销毁（destroyed）的实例</p>
        # @type Status: String
        # @param OrderBy: <p>排序字段，区分大小写，默认值：id。取值：id-实例主键、create_time-创建时间、update_time-更新时间、instance_name-实例名称、instance_id-实例ID、status-实例状态。传入白名单外的值返回 InvalidParameterValue.OrderBy。按非唯一字段排序时会自动追加 id 作为次级排序键，保证分页结果稳定</p>
        # @type OrderBy: String
        # @param OrderType: <p>排序方向，默认值：DESC。取值：ASC-正序、DESC-倒序。传入其他值返回 InvalidParameterValue</p>
        # @type OrderType: String
        # @param Offset: <p>分页偏移量，从 0 开始，表示跳过前 N 条记录，需与 Limit 配合使用。默认值：0</p>
        # @type Offset: Integer
        # @param Limit: <p>单次返回的记录数。取值范围：1-100，默认值：10，超出范围返回 InvalidParameterValue</p>
        # @type Limit: Integer

        attr_accessor :InstanceId, :InstanceName, :Status, :OrderBy, :OrderType, :Offset, :Limit

        def initialize(instanceid=nil, instancename=nil, status=nil, orderby=nil, ordertype=nil, offset=nil, limit=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Status = status
          @OrderBy = orderby
          @OrderType = ordertype
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Status = params['Status']
          @OrderBy = params['OrderBy']
          @OrderType = params['OrderType']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeInstances返回参数结构体
      class DescribeInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的实例总数，不受 Offset/Limit 影响，可与 Limit 配合计算总页数；筛选条件变化时会随之变化</p>
        # @type TotalCount: Integer
        # @param Items: <p>当前页的实例列表，按 OrderBy/OrderType 排序；无符合条件的实例时返回空数组</p>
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
              instancelistitem_tmp = InstanceListItem.new
              instancelistitem_tmp.deserialize(i)
              @Items << instancelistitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSaleInfo请求参数结构体
      class DescribeSaleInfoRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeSaleInfo返回参数结构体
      class DescribeSaleInfoResponse < TencentCloud::Common::AbstractModel
        # @param RegionList: <p>可售卖地域列表，仅包含已开放售卖的地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegionList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RegionList, :RequestId

        def initialize(regionlist=nil, requestid=nil)
          @RegionList = regionlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RegionList'].nil?
            @RegionList = []
            params['RegionList'].each do |i|
              saleregioninfo_tmp = SaleRegionInfo.new
              saleregioninfo_tmp.deserialize(i)
              @RegionList << saleregioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSpecs请求参数结构体
      class DescribeSpecsRequest < TencentCloud::Common::AbstractModel
        # @param Engine: <p>引擎类型，区分大小写。取值：Nexa-数据库引擎、Analysis-分析引擎、Search-搜索引擎、WideTable-宽表引擎、NTS-传输服务。不传或传空字符串时按 Nexa 处理</p>
        # @type Engine: String

        attr_accessor :Engine

        def initialize(engine=nil)
          @Engine = engine
        end

        def deserialize(params)
          @Engine = params['Engine']
        end
      end

      # DescribeSpecs返回参数结构体
      class DescribeSpecsResponse < TencentCloud::Common::AbstractModel
        # @param SpecSet: <p>售卖规格列表。宽表以外的引擎按 CPU 从低到高、内存从低到高返回；宽表按上游返回顺序</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SpecSet, :RequestId

        def initialize(specset=nil, requestid=nil)
          @SpecSet = specset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SpecSet'].nil?
            @SpecSet = []
            params['SpecSet'].each do |i|
              specitem_tmp = SpecItem.new
              specitem_tmp.deserialize(i)
              @SpecSet << specitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVersions请求参数结构体
      class DescribeVersionsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeVersions返回参数结构体
      class DescribeVersionsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>可用版本总数</p>
        # @type TotalCount: Integer
        # @param Items: <p>可用版本列表，仅包含已开放使用的版本，新录入的版本排在前面</p>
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
              versioninfo_tmp = VersionInfo.new
              versioninfo_tmp.deserialize(i)
              @Items << versioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWideTableEngine请求参数结构体
      class DescribeWideTableEngineRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID（Nexa 实例，tdsqlnexa- 开头）</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeWideTableEngine返回参数结构体
      class DescribeWideTableEngineResponse < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否已启用并建成宽表引擎。为 false 时其余字段均为空值或 0</p>
        # @type Enabled: Boolean
        # @param Charset: <p>宽表集群字符集，创建时固定为 utf8mb4</p>
        # @type Charset: String
        # @param Vip: <p>宽表引擎内网连接地址（VIP），未启用时为空</p>
        # @type Vip: String
        # @param VPort: <p>宽表引擎连接端口，固定为 4408；未启用时为 0</p>
        # @type VPort: Integer
        # @param Status: <p>宽表引擎状态。取值：creating-创建中、running-运行中、modifying-变配中、restarting-重启中、modifying_params-改参中、removing-摘除中、removed-已摘除</p>
        # @type Status: String
        # @param StorageType: <p>宽表存储类型。取值：CLOUD_SSD-云盘、LOCAL_SSD-本地SSD盘</p>
        # @type StorageType: String
        # @param CreateTime: <p>宽表集群创建时间，格式 YYYY-MM-DD HH:mm:ss；未启用时为空</p>
        # @type CreateTime: String
        # @param KernelVersion: <p>宽表集群内核版本（上游 TDSQL-B 创建的版本），上游不可达时为空</p>
        # @type KernelVersion: String
        # @param Cpu: <p>宽表单节点 CPU 核数，上游不可达时为 0</p>
        # @type Cpu: Integer
        # @param Memory: <p>宽表单节点内存(GB)，上游不可达时为 0</p>
        # @type Memory: Integer
        # @param NodeCount: <p>宽表数据节点数量，上游不可达时为 0</p>
        # @type NodeCount: Integer
        # @param NodeItems: <p>宽表数据节点明细，仅包含数据节点（hybrid），MC 管控节点不展示；上游不可达时为空数组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeItems: Array
        # @param UpstreamUnreachable: <p>上游 TDSQL-B 是否不可达。为 true 时 KernelVersion、Cpu、Memory、NodeCount、NodeItems 等上游来源字段为零值，本地字段（Status、Vip、VPort、StorageType 等）仍可用</p>
        # @type UpstreamUnreachable: Boolean
        # @param InstanceId: <p>宽表集群实例ID（TDSQL-B 侧，tdsql3- 开头），与请求中的 Nexa 实例ID 不同；未启用时为空</p>
        # @type InstanceId: String
        # @param Region: <p>宽表集群所在地域，未启用时为空</p>
        # @type Region: String
        # @param AppId: <p>宽表集群归属的应用ID，未启用时为 0</p>
        # @type AppId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Enabled, :Charset, :Vip, :VPort, :Status, :StorageType, :CreateTime, :KernelVersion, :Cpu, :Memory, :NodeCount, :NodeItems, :UpstreamUnreachable, :InstanceId, :Region, :AppId, :RequestId

        def initialize(enabled=nil, charset=nil, vip=nil, vport=nil, status=nil, storagetype=nil, createtime=nil, kernelversion=nil, cpu=nil, memory=nil, nodecount=nil, nodeitems=nil, upstreamunreachable=nil, instanceid=nil, region=nil, appid=nil, requestid=nil)
          @Enabled = enabled
          @Charset = charset
          @Vip = vip
          @VPort = vport
          @Status = status
          @StorageType = storagetype
          @CreateTime = createtime
          @KernelVersion = kernelversion
          @Cpu = cpu
          @Memory = memory
          @NodeCount = nodecount
          @NodeItems = nodeitems
          @UpstreamUnreachable = upstreamunreachable
          @InstanceId = instanceid
          @Region = region
          @AppId = appid
          @RequestId = requestid
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @Charset = params['Charset']
          @Vip = params['Vip']
          @VPort = params['VPort']
          @Status = params['Status']
          @StorageType = params['StorageType']
          @CreateTime = params['CreateTime']
          @KernelVersion = params['KernelVersion']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @NodeCount = params['NodeCount']
          unless params['NodeItems'].nil?
            @NodeItems = []
            params['NodeItems'].each do |i|
              widetablenodeinfo_tmp = WideTableNodeInfo.new
              widetablenodeinfo_tmp.deserialize(i)
              @NodeItems << widetablenodeinfo_tmp
            end
          end
          @UpstreamUnreachable = params['UpstreamUnreachable']
          @InstanceId = params['InstanceId']
          @Region = params['Region']
          @AppId = params['AppId']
          @RequestId = params['RequestId']
        end
      end

      # DestroyInstances请求参数结构体
      class DestroyInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: <p>待销毁的实例ID列表，至少 1 个。不存在的实例当前会被静默跳过，建议调用后按实例ID查询状态确认</p>
        # @type InstanceIds: Array

        attr_accessor :InstanceIds

        def initialize(instanceids=nil)
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
        end
      end

      # DestroyInstances返回参数结构体
      class DestroyInstancesResponse < TencentCloud::Common::AbstractModel
        # @param FlowId: <p>异步任务流ID，格式为 {InstanceId}-destroy-instance-{唯一后缀}。批量销毁时按请求中第一个实例ID生成，仅用于日志追踪，不代表整批任务的进度</p>
        # @type FlowId: String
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

      # <p>EngineConfig 引擎配置，列表页、详情页与引擎管理共用。仅包含已启用的引擎（未启用的不返回），故无 Enable 标记；宽表引擎未建成时不返回</p>
      class EngineConfig < TencentCloud::Common::AbstractModel
        # @param EngineType: <p>引擎类型。取值：Nexa-数据库引擎、Analysis-分析引擎、Search-搜索引擎、WideTable-宽表引擎</p>
        # @type EngineType: String
        # @param Cpu: <p>该引擎的CPU核数，单位：核，取该引擎数据面组件的规格；无数据面组件时取管控组件的规格</p>
        # @type Cpu: Integer
        # @param Memory: <p>该引擎的内存大小，单位：GB，取该引擎数据面组件的规格；无数据面组件时取管控组件的规格</p>
        # @type Memory: Integer
        # @param NodeCount: <p>该引擎的节点数量，单位：个，仅统计数据面节点，不含管控组件副本</p>
        # @type NodeCount: Integer
        # @param KernelVersion: <p>该引擎的内核版本，如 1.2507.1.0，取自实例创建时选定的引擎版本；宽表引擎返回上游确认的集群版本</p>
        # @type KernelVersion: String
        # @param DiskSize: <p>该引擎的磁盘大小，单位：GB，取该引擎数据面组件的规格；无数据面组件时取管控组件的规格</p>
        # @type DiskSize: Integer
        # @param DiskType: <p>该引擎的磁盘类型。取值：CLOUD_PREMIUM-高性能云盘、CLOUD_SSD-云盘、CLOUD_HSSD-增强型云盘</p>
        # @type DiskType: String
        # @param Vip: <p>该引擎的内网访问地址（VIP），取该引擎数据面组件的网络记录；无网络记录时为空字符串</p>
        # @type Vip: String
        # @param VPort: <p>该引擎的服务端口，各引擎监听端口不同：Nexa 为 3306、Analysis 为 6008、Search 为 9200；无网络记录时为 0</p>
        # @type VPort: Integer
        # @param CreateTime: <p>该引擎的创建时间，取该引擎下最早创建的组件时间，格式为 YYYY-MM-DD HH:mm:ss</p>
        # @type CreateTime: String
        # @param EnableEncryption: <p>该引擎是否开启 TDE 透明数据加密。取值：true-已开启、false-未开启。TDE 归属分析引擎，故仅 Analysis 引擎会返回 true，其余引擎不返回该字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableEncryption: Boolean

        attr_accessor :EngineType, :Cpu, :Memory, :NodeCount, :KernelVersion, :DiskSize, :DiskType, :Vip, :VPort, :CreateTime, :EnableEncryption

        def initialize(enginetype=nil, cpu=nil, memory=nil, nodecount=nil, kernelversion=nil, disksize=nil, disktype=nil, vip=nil, vport=nil, createtime=nil, enableencryption=nil)
          @EngineType = enginetype
          @Cpu = cpu
          @Memory = memory
          @NodeCount = nodecount
          @KernelVersion = kernelversion
          @DiskSize = disksize
          @DiskType = disktype
          @Vip = vip
          @VPort = vport
          @CreateTime = createtime
          @EnableEncryption = enableencryption
        end

        def deserialize(params)
          @EngineType = params['EngineType']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @NodeCount = params['NodeCount']
          @KernelVersion = params['KernelVersion']
          @DiskSize = params['DiskSize']
          @DiskType = params['DiskType']
          @Vip = params['Vip']
          @VPort = params['VPort']
          @CreateTime = params['CreateTime']
          @EnableEncryption = params['EnableEncryption']
        end
      end

      # <p>InstanceListItem 实例列表项，仅包含列表页展示所需字段；实例的完整配置信息请调用 DescribeInstanceDetail 查询</p>
      class InstanceListItem < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID，全局唯一，格式为 tdsqlnexa- 加 10 位 base36 字符，如 tdsqlnexa-3wu8sxzosu</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称，长度 0-64 个字符；创建时未指定则由系统自动生成</p>
        # @type InstanceName: String
        # @param Status: <p>实例状态。取值：creating-创建中、running-运行中、modifying-变配中、adding_engines-添加引擎中、removing_engines-移除引擎中、modifying_dashboard-变更Dashboard中、isolating-隔离中、isolated-已隔离、destroying-销毁中、destroyed-已销毁</p>
        # @type Status: String
        # @param StatusDesc: <p>实例状态的中文描述，与 Status 一一对应，如 创建中、运行中</p>
        # @type StatusDesc: String
        # @param Region: <p>实例所在地域，如 ap-guangzhou</p>
        # @type Region: String
        # @param Zone: <p>实例主可用区，如 ap-guangzhou-7</p>
        # @type Zone: String
        # @param Zones: <p>实例的可用区列表，单可用区实例为单元素，多可用区实例返回多个可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Zones: Array
        # @param VpcId: <p>实例所属私有网络ID，如 vpc-777724wx</p>
        # @type VpcId: String
        # @param SubnetId: <p>实例所属子网ID，如 subnet-f2mnqyt4</p>
        # @type SubnetId: String
        # @param Vip: <p>实例的内网访问地址（VIP），控制台与业务连接使用该地址</p>
        # @type Vip: String
        # @param VPort: <p>实例的内网服务端口，固定为 3306（MySQL 协议业务端口）</p>
        # @type VPort: Integer
        # @param Cpu: <p>实例CPU核数，单位：核，取数据库引擎（runtime 组件）的规格</p>
        # @type Cpu: Integer
        # @param Memory: <p>实例内存大小，单位：GB，取数据库引擎（runtime 组件）的规格</p>
        # @type Memory: Integer
        # @param DiskSize: <p>实例磁盘大小，单位：GB，取数据库引擎（runtime 组件）的规格</p>
        # @type DiskSize: Integer
        # @param DiskType: <p>实例磁盘类型。取值：CLOUD_PREMIUM-高性能云盘、CLOUD_SSD-云盘、CLOUD_HSSD-增强型云盘</p>
        # @type DiskType: String
        # @param DeployMode: <p>可用性配置。取值：HighAvailability-高可用版、SingleNode-单节点版</p>
        # @type DeployMode: String
        # @param Engines: <p>该实例已启用的引擎配置列表，未启用的引擎不返回；无引擎信息时为空数组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Engines: Array
        # @param CreateTime: <p>实例创建时间，格式为 YYYY-MM-DD HH:mm:ss</p>
        # @type CreateTime: String
        # @param AllowedActions: <p>当前状态下允许对该实例执行的操作名称列表，用于控制台按钮展示；当前状态不满足前置条件的操作不会出现在列表中</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AllowedActions: Array

        attr_accessor :InstanceId, :InstanceName, :Status, :StatusDesc, :Region, :Zone, :Zones, :VpcId, :SubnetId, :Vip, :VPort, :Cpu, :Memory, :DiskSize, :DiskType, :DeployMode, :Engines, :CreateTime, :AllowedActions

        def initialize(instanceid=nil, instancename=nil, status=nil, statusdesc=nil, region=nil, zone=nil, zones=nil, vpcid=nil, subnetid=nil, vip=nil, vport=nil, cpu=nil, memory=nil, disksize=nil, disktype=nil, deploymode=nil, engines=nil, createtime=nil, allowedactions=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Status = status
          @StatusDesc = statusdesc
          @Region = region
          @Zone = zone
          @Zones = zones
          @VpcId = vpcid
          @SubnetId = subnetid
          @Vip = vip
          @VPort = vport
          @Cpu = cpu
          @Memory = memory
          @DiskSize = disksize
          @DiskType = disktype
          @DeployMode = deploymode
          @Engines = engines
          @CreateTime = createtime
          @AllowedActions = allowedactions
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @Region = params['Region']
          @Zone = params['Zone']
          @Zones = params['Zones']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Vip = params['Vip']
          @VPort = params['VPort']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @DiskSize = params['DiskSize']
          @DiskType = params['DiskType']
          @DeployMode = params['DeployMode']
          unless params['Engines'].nil?
            @Engines = []
            params['Engines'].each do |i|
              engineconfig_tmp = EngineConfig.new
              engineconfig_tmp.deserialize(i)
              @Engines << engineconfig_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @AllowedActions = params['AllowedActions']
        end
      end

      # IsolateInstances请求参数结构体
      class IsolateInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: <p>待隔离的实例ID列表，至少 1 个。只有状态为 running 的实例会被隔离；实例不存在或状态不是 running 时当前实现不会报错</p>
        # @type InstanceIds: Array

        attr_accessor :InstanceIds

        def initialize(instanceids=nil)
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
        end
      end

      # IsolateInstances返回参数结构体
      class IsolateInstancesResponse < TencentCloud::Common::AbstractModel
        # @param SuccessInstanceIds: <p>隔离成功的实例ID列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SuccessInstanceIds: Array
        # @param FailedInstanceIds: <p>隔离失败的实例ID列表，当前实现仅在数据库更新报错时计入；实例不存在或状态不满足时更新 0 行，仍会计入成功列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailedInstanceIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SuccessInstanceIds, :FailedInstanceIds, :RequestId

        def initialize(successinstanceids=nil, failedinstanceids=nil, requestid=nil)
          @SuccessInstanceIds = successinstanceids
          @FailedInstanceIds = failedinstanceids
          @RequestId = requestid
        end

        def deserialize(params)
          @SuccessInstanceIds = params['SuccessInstanceIds']
          @FailedInstanceIds = params['FailedInstanceIds']
          @RequestId = params['RequestId']
        end
      end

      # ModifyInstanceAccountPassword请求参数结构体
      class ModifyInstanceAccountPasswordRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Name: <p>账号名，长度 1-32 个字符。内置 root 账号不允许修改</p>
        # @type Name: String
        # @param Password: <p>新密码，长度 8-64 个字符。复杂度不做前置校验，由引擎的密码策略决定，不合规时返回 FailedOperation.DownstreamError</p>
        # @type Password: String
        # @param Host: <p>可登录主机，默认 %（不限制来源），需与创建账号时的 Host 一致，否则定位不到账号</p>
        # @type Host: String

        attr_accessor :InstanceId, :Name, :Password, :Host

        def initialize(instanceid=nil, name=nil, password=nil, host=nil)
          @InstanceId = instanceid
          @Name = name
          @Password = password
          @Host = host
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @Password = params['Password']
          @Host = params['Host']
        end
      end

      # ModifyInstanceAccountPassword返回参数结构体
      class ModifyInstanceAccountPasswordResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # <p>NTSSpec NTS 传输服务规格（ntsmaster + nts 组件）。传入本结构即视为启用 NTS；ntsmaster 固定 2 个节点，NodeCount 全部作为 nts 组件的节点数；Cpu 与 Memory 两个组件共用同一份规格，与 ModifyInstanceNTSSpec 口径一致。</p>
      class NTSSpec < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否启用 NTS 传输服务。注意：创建流程按 NTS 结构是否存在判断，传入本结构即启用，本字段当前不参与判断。</p>
        # @type Enable: Boolean
        # @param Cpu: <p>ntsmaster 与 nts 组件共用的 CPU 核数，单位：核。</p>
        # @type Cpu: Integer
        # @param Memory: <p>ntsmaster 与 nts 组件共用的内存大小，单位：GB。</p>
        # @type Memory: Integer
        # @param NodeCount: <p>nts 组件的节点数，单位：个；ntsmaster 固定 2 节点，由系统分配，不占用本字段。</p>
        # @type NodeCount: Integer
        # @param DiskSize: <p>各 NTS 组件的磁盘容量，单位：GB；不传时使用默认值 20GB。NTS 挂盘只存日志，盘型固定为 CLOUD_SSD，不对外提供。</p>
        # @type DiskSize: Integer

        attr_accessor :Enable, :Cpu, :Memory, :NodeCount, :DiskSize

        def initialize(enable=nil, cpu=nil, memory=nil, nodecount=nil, disksize=nil)
          @Enable = enable
          @Cpu = cpu
          @Memory = memory
          @NodeCount = nodecount
          @DiskSize = disksize
        end

        def deserialize(params)
          @Enable = params['Enable']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @NodeCount = params['NodeCount']
          @DiskSize = params['DiskSize']
        end
      end

      # ReleaseIsolatedInstances请求参数结构体
      class ReleaseIsolatedInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceIds: <p>待解隔离的实例ID列表，至少 1 个。只有状态为 isolated 的实例会被恢复；实例不存在或状态不是 isolated 时当前实现不会报错</p>
        # @type InstanceIds: Array

        attr_accessor :InstanceIds

        def initialize(instanceids=nil)
          @InstanceIds = instanceids
        end

        def deserialize(params)
          @InstanceIds = params['InstanceIds']
        end
      end

      # ReleaseIsolatedInstances返回参数结构体
      class ReleaseIsolatedInstancesResponse < TencentCloud::Common::AbstractModel
        # @param SuccessInstanceIds: <p>解隔离成功的实例ID列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SuccessInstanceIds: Array
        # @param FailedInstanceIds: <p>解隔离失败的实例ID列表，当前实现仅在数据库更新报错时计入；实例不存在或状态不满足时更新 0 行，仍会计入成功列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailedInstanceIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SuccessInstanceIds, :FailedInstanceIds, :RequestId

        def initialize(successinstanceids=nil, failedinstanceids=nil, requestid=nil)
          @SuccessInstanceIds = successinstanceids
          @FailedInstanceIds = failedinstanceids
          @RequestId = requestid
        end

        def deserialize(params)
          @SuccessInstanceIds = params['SuccessInstanceIds']
          @FailedInstanceIds = params['FailedInstanceIds']
          @RequestId = params['RequestId']
        end
      end

      # <p>SaleRegionInfo 售卖地域信息</p>
      class SaleRegionInfo < TencentCloud::Common::AbstractModel
        # @param Region: <p>地域标识，如 ap-guangzhou</p>
        # @type Region: String
        # @param RegionName: <p>地域名称，如 广州地域</p>
        # @type RegionName: String
        # @param Enable: <p>地域是否开放售卖。取值：1-可售卖，0-不可售卖</p>
        # @type Enable: Integer
        # @param ZoneList: <p>该地域下的可用区列表，仅包含已开放售卖的可用区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneList: Array

        attr_accessor :Region, :RegionName, :Enable, :ZoneList

        def initialize(region=nil, regionname=nil, enable=nil, zonelist=nil)
          @Region = region
          @RegionName = regionname
          @Enable = enable
          @ZoneList = zonelist
        end

        def deserialize(params)
          @Region = params['Region']
          @RegionName = params['RegionName']
          @Enable = params['Enable']
          unless params['ZoneList'].nil?
            @ZoneList = []
            params['ZoneList'].each do |i|
              salezoneinfo_tmp = SaleZoneInfo.new
              salezoneinfo_tmp.deserialize(i)
              @ZoneList << salezoneinfo_tmp
            end
          end
        end
      end

      # <p>SaleZoneInfo 售卖可用区信息</p>
      class SaleZoneInfo < TencentCloud::Common::AbstractModel
        # @param Zone: <p>可用区标识，如 ap-guangzhou-6</p>
        # @type Zone: String
        # @param ZoneName: <p>可用区名称，如 广州六区</p>
        # @type ZoneName: String
        # @param Enable: <p>可用区是否开放售卖。取值：1-可售卖，0-不可售卖</p>
        # @type Enable: Integer
        # @param DiskTypes: <p>该可用区支持的磁盘类型。取值：CLOUD_PREMIUM-高性能云盘、CLOUD_SSD-云盘、CLOUD_HSSD-增强型云盘。创建实例时 DiskType 只能取本字段返回的值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskTypes: Array

        attr_accessor :Zone, :ZoneName, :Enable, :DiskTypes

        def initialize(zone=nil, zonename=nil, enable=nil, disktypes=nil)
          @Zone = zone
          @ZoneName = zonename
          @Enable = enable
          @DiskTypes = disktypes
        end

        def deserialize(params)
          @Zone = params['Zone']
          @ZoneName = params['ZoneName']
          @Enable = params['Enable']
          @DiskTypes = params['DiskTypes']
        end
      end

      # <p>SearchSpec 搜索引擎规格（searchmaster + search + searchDashboard 三类组件）。传入本结构即视为启用搜索引擎；Cpu 与 Memory 须命中 DescribeSpecs（Engine=Search）返回的售卖档位，searchmaster 的副本数由实例的 DeployMode 决定。</p>
      class SearchSpec < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否启用搜索引擎。注意：创建流程按 Search 结构是否存在判断，传入本结构即启用，本字段当前不参与判断。</p>
        # @type Enable: Boolean
        # @param Cpu: <p>search 数据面组件的 CPU 核数，单位：核。必填，须为大于 0 的整数，且与 Memory 组合命中 DescribeSpecs（Engine=Search）返回的档位，否则返回 InvalidParameterValue.Spec。</p>
        # @type Cpu: Integer
        # @param Memory: <p>search 数据面组件的内存大小，单位：GB。必填，须为大于 0 的整数，且与 Cpu 组合命中售卖档位。</p>
        # @type Memory: Integer
        # @param NodeCount: <p>search 数据面组件的节点数，单位：个，最小 1。searchmaster 为管控组件，其副本数由实例的 DeployMode 决定（高可用版 3、单节点版 1），不取本字段。</p>
        # @type NodeCount: Integer
        # @param DiskSize: <p>search 数据面组件的磁盘容量，单位：GB；不传时使用默认值 20GB。仅作用于 search 组件，searchmaster 始终使用管控侧默认磁盘。</p>
        # @type DiskSize: Integer
        # @param StorageType: <p>Search 数据面组件的存储类型，取值须在该引擎 DescribeSpecs（Engine=Search）返回的 DiskTypes 内，常见 CLOUD_PREMIUM、CLOUD_SSD、CLOUD_HSSD、LOCAL_SSD。不传默认 CLOUD_SSD，不会沿用实例顶层 DiskType</p>
        # @type StorageType: String
        # @param EnableDashboard: <p>是否额外部署 SearchDashboard（Kibana 类）组件，默认 false。该组件规格固定为 1C1G 单节点，不接受调用方指定。</p>
        # @type EnableDashboard: Boolean

        attr_accessor :Enable, :Cpu, :Memory, :NodeCount, :DiskSize, :StorageType, :EnableDashboard

        def initialize(enable=nil, cpu=nil, memory=nil, nodecount=nil, disksize=nil, storagetype=nil, enabledashboard=nil)
          @Enable = enable
          @Cpu = cpu
          @Memory = memory
          @NodeCount = nodecount
          @DiskSize = disksize
          @StorageType = storagetype
          @EnableDashboard = enabledashboard
        end

        def deserialize(params)
          @Enable = params['Enable']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @NodeCount = params['NodeCount']
          @DiskSize = params['DiskSize']
          @StorageType = params['StorageType']
          @EnableDashboard = params['EnableDashboard']
        end
      end

      # <p>SpecItem 售卖规格项。StorageType、SpecType 仅 Engine=WideTable 时返回，其余字段各引擎通用</p>
      class SpecItem < TencentCloud::Common::AbstractModel
        # @param SpecCode: <p>规格编码，格式为 {CPU}C{内存}G，如 1C2G。宽表引擎下同一编码可能对应云盘和本地盘两种档位，需结合 StorageType 区分</p>
        # @type SpecCode: String
        # @param SpecName: <p>规格名称。宽表引擎当前不返回名称，该字段为空字符串</p>
        # @type SpecName: String
        # @param Cpu: <p>CPU 核数</p>
        # @type Cpu: Integer
        # @param Memory: <p>内存大小(GB)</p>
        # @type Memory: Integer
        # @param Disk: <p>默认磁盘大小(GB)</p>
        # @type Disk: Integer
        # @param DiskMin: <p>磁盘大小下限(GB)，创建实例时 DiskSize 的取值下限</p>
        # @type DiskMin: Integer
        # @param DiskMax: <p>磁盘大小上限(GB)，创建实例时 DiskSize 的取值上限</p>
        # @type DiskMax: Integer
        # @param NodeMin: <p>节点数下限，创建实例时 NodeCount 的取值下限</p>
        # @type NodeMin: Integer
        # @param NodeMax: <p>节点数上限，创建实例时 NodeCount 的取值上限</p>
        # @type NodeMax: Integer
        # @param DiskTypes: <p>支持的磁盘类型。取值：CLOUD_PREMIUM-高性能云盘、CLOUD_SSD-云盘、CLOUD_HSSD-增强型云盘。宽表引擎固定返回空数组，盘型请看 StorageType</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DiskTypes: Array
        # @param StorageType: <p>宽表盘型，仅 Engine=WideTable 时返回。取值：CLOUD_SSD-云盘、LOCAL_SSD-本地SSD盘</p>
        # @type StorageType: String
        # @param SpecType: <p>宽表规格类型（CPU:内存），仅 Engine=WideTable 时返回。取值：1:2、1:4，仅供展示筛选，创建实例时无需传入</p>
        # @type SpecType: String

        attr_accessor :SpecCode, :SpecName, :Cpu, :Memory, :Disk, :DiskMin, :DiskMax, :NodeMin, :NodeMax, :DiskTypes, :StorageType, :SpecType

        def initialize(speccode=nil, specname=nil, cpu=nil, memory=nil, disk=nil, diskmin=nil, diskmax=nil, nodemin=nil, nodemax=nil, disktypes=nil, storagetype=nil, spectype=nil)
          @SpecCode = speccode
          @SpecName = specname
          @Cpu = cpu
          @Memory = memory
          @Disk = disk
          @DiskMin = diskmin
          @DiskMax = diskmax
          @NodeMin = nodemin
          @NodeMax = nodemax
          @DiskTypes = disktypes
          @StorageType = storagetype
          @SpecType = spectype
        end

        def deserialize(params)
          @SpecCode = params['SpecCode']
          @SpecName = params['SpecName']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Disk = params['Disk']
          @DiskMin = params['DiskMin']
          @DiskMax = params['DiskMax']
          @NodeMin = params['NodeMin']
          @NodeMax = params['NodeMax']
          @DiskTypes = params['DiskTypes']
          @StorageType = params['StorageType']
          @SpecType = params['SpecType']
        end
      end

      # <p>VersionInfo 版本信息</p>
      class VersionInfo < TencentCloud::Common::AbstractModel
        # @param Version: <p>内核版本号，可直接作为创建实例的 KernelVersion 参数传入</p>
        # @type Version: String
        # @param Tag: <p>版本标签。取值：stable-稳定版，beta-测试版</p>
        # @type Tag: String
        # @param ReleaseTime: <p>版本发布时间，格式 YYYY-MM-DD HH:mm:ss；未记录时为空字符串</p>
        # @type ReleaseTime: String

        attr_accessor :Version, :Tag, :ReleaseTime

        def initialize(version=nil, tag=nil, releasetime=nil)
          @Version = version
          @Tag = tag
          @ReleaseTime = releasetime
        end

        def deserialize(params)
          @Version = params['Version']
          @Tag = params['Tag']
          @ReleaseTime = params['ReleaseTime']
        end
      end

      # <p>WideTableNodeInfo 宽表数据节点明细，逐节点一行。磁盘为节点配置容量维度，实时用量待存储监控接入</p>
      class WideTableNodeInfo < TencentCloud::Common::AbstractModel
        # @param NodeName: <p>节点名（pod 名）</p>
        # @type NodeName: String
        # @param Ip: <p>节点 IP 地址</p>
        # @type Ip: String
        # @param NodeStatus: <p>节点状态（上游视角），如 running</p>
        # @type NodeStatus: String
        # @param DataDisk: <p>数据盘容量(GB)</p>
        # @type DataDisk: Integer
        # @param LogDisk: <p>日志盘容量(GB)</p>
        # @type LogDisk: Integer
        # @param NodeId: <p>节点ID（上游 TDSQL-B 节点标识）</p>
        # @type NodeId: String

        attr_accessor :NodeName, :Ip, :NodeStatus, :DataDisk, :LogDisk, :NodeId

        def initialize(nodename=nil, ip=nil, nodestatus=nil, datadisk=nil, logdisk=nil, nodeid=nil)
          @NodeName = nodename
          @Ip = ip
          @NodeStatus = nodestatus
          @DataDisk = datadisk
          @LogDisk = logdisk
          @NodeId = nodeid
        end

        def deserialize(params)
          @NodeName = params['NodeName']
          @Ip = params['Ip']
          @NodeStatus = params['NodeStatus']
          @DataDisk = params['DataDisk']
          @LogDisk = params['LogDisk']
          @NodeId = params['NodeId']
        end
      end

      # <p>WideTableSpec 宽表引擎规格的对外契约，创建实例与添加引擎两个入口共用。宽表引擎由 Nexa 代持创建外部 TDSQL-B 集群，用户不感知该集群；StorageType、Cpu、Memory、DiskSize 须命中 DescribeSpecs（Engine=WideTable）返回的盘型与档位，NodeCount 须与实例的 DeployMode 匹配。流程内部规格见 workflow/types.WideTableSpec。</p>
      class WideTableSpec < TencentCloud::Common::AbstractModel
        # @param StorageType: <p>宽表存储类型。取值：CLOUD_SSD-云盘、LOCAL_SSD-本地SSD盘；兼容别名 CLOUD_HSSD、CLOUD_TCS（内部归一化为对应盘型）。必填，且该盘型须出现在上游档位目录中，否则返回 InvalidParameterValue.Spec。</p>
        # @type StorageType: String
        # @param Cpu: <p>单节点 CPU 核数（整数核），必填。Cpu 与 Memory 必须命中 DescribeSpecs（Engine=WideTable）返回的档位，且内存需为 CPU 的 2 倍或 4 倍，否则返回 InvalidParameterValue.Spec。</p>
        # @type Cpu: Integer
        # @param Memory: <p>单节点内存大小，单位：GB，必填。需与 Cpu 组成上游档位目录中真实存在的规格。</p>
        # @type Memory: Integer
        # @param DiskSize: <p>单节点磁盘容量，单位：GB，必填；须落在该档位的磁盘上下限（DescribeSpecs 返回的 DiskMin～DiskMax）之间，实例总容量 = 单节点容量 × 节点数。</p>
        # @type DiskSize: Integer
        # @param NodeCount: <p>宽表数据节点数：基础版（DeployMode=SingleNode）必须为 1；高可用版（DeployMode=HighAvailability）必须至少 3，须显式传入。超出该档位的节点数范围时返回 InvalidParameterValue.Spec。</p>
        # @type NodeCount: Integer

        attr_accessor :StorageType, :Cpu, :Memory, :DiskSize, :NodeCount

        def initialize(storagetype=nil, cpu=nil, memory=nil, disksize=nil, nodecount=nil)
          @StorageType = storagetype
          @Cpu = cpu
          @Memory = memory
          @DiskSize = disksize
          @NodeCount = nodecount
        end

        def deserialize(params)
          @StorageType = params['StorageType']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @DiskSize = params['DiskSize']
          @NodeCount = params['NodeCount']
        end
      end

    end
  end
end

