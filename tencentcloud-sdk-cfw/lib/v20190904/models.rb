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
  module Cfw
    module V20190904
      # 访问控制列表对象
      class AcListsData < TencentCloud::Common::AbstractModel
        # @param Id: 规则id
        # @type Id: Integer
        # @param SourceIp: 访问源
        # @type SourceIp: String
        # @param TargetIp: 访问目的
        # @type TargetIp: String
        # @param Protocol: 协议
        # @type Protocol: String
        # @param Port: 端口
        # @type Port: String
        # @param Strategy: 策略
        # @type Strategy: Integer
        # @param Detail: 描述
        # @type Detail: String
        # @param Count: 命中次数
        # @type Count: Integer
        # @param OrderIndex: 执行顺序
        # @type OrderIndex: Integer
        # @param LogId: 告警规则id
        # @type LogId: String
        # @param Status: 规则开关状态 1打开 0关闭
        # @type Status: Integer
        # @param SrcType: 规则源类型
        # @type SrcType: Integer
        # @param DstType: 规则目的类型
        # @type DstType: Integer
        # @param Uuid: 规则唯一ID
        # @type Uuid: String
        # @param Invalid: 规则有效性
        # 1 有效
        # 0 无效
        # @type Invalid: Integer
        # @param IsRegion: 是否地域规则
        # @type IsRegion: Integer
        # @param CloudCode: 云厂商代码
        # @type CloudCode: String
        # @param AutoTask: 自动化助手信息
        # @type AutoTask: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param RegionCode: 地域码信息
        # @type RegionCode: String
        # @param Country: 国家代码
        # @type Country: Integer
        # @param City: 城市代码
        # @type City: Integer
        # @param RegName1: 国家名称
        # @type RegName1: String
        # @param RegName2: 城市名称
        # @type RegName2: String

        attr_accessor :Id, :SourceIp, :TargetIp, :Protocol, :Port, :Strategy, :Detail, :Count, :OrderIndex, :LogId, :Status, :SrcType, :DstType, :Uuid, :Invalid, :IsRegion, :CloudCode, :AutoTask, :InstanceName, :RegionCode, :Country, :City, :RegName1, :RegName2

        def initialize(id=nil, sourceip=nil, targetip=nil, protocol=nil, port=nil, strategy=nil, detail=nil, count=nil, orderindex=nil, logid=nil, status=nil, srctype=nil, dsttype=nil, uuid=nil, invalid=nil, isregion=nil, cloudcode=nil, autotask=nil, instancename=nil, regioncode=nil, country=nil, city=nil, regname1=nil, regname2=nil)
          @Id = id
          @SourceIp = sourceip
          @TargetIp = targetip
          @Protocol = protocol
          @Port = port
          @Strategy = strategy
          @Detail = detail
          @Count = count
          @OrderIndex = orderindex
          @LogId = logid
          @Status = status
          @SrcType = srctype
          @DstType = dsttype
          @Uuid = uuid
          @Invalid = invalid
          @IsRegion = isregion
          @CloudCode = cloudcode
          @AutoTask = autotask
          @InstanceName = instancename
          @RegionCode = regioncode
          @Country = country
          @City = city
          @RegName1 = regname1
          @RegName2 = regname2
        end

        def deserialize(params)
          @Id = params['Id']
          @SourceIp = params['SourceIp']
          @TargetIp = params['TargetIp']
          @Protocol = params['Protocol']
          @Port = params['Port']
          @Strategy = params['Strategy']
          @Detail = params['Detail']
          @Count = params['Count']
          @OrderIndex = params['OrderIndex']
          @LogId = params['LogId']
          @Status = params['Status']
          @SrcType = params['SrcType']
          @DstType = params['DstType']
          @Uuid = params['Uuid']
          @Invalid = params['Invalid']
          @IsRegion = params['IsRegion']
          @CloudCode = params['CloudCode']
          @AutoTask = params['AutoTask']
          @InstanceName = params['InstanceName']
          @RegionCode = params['RegionCode']
          @Country = params['Country']
          @City = params['City']
          @RegName1 = params['RegName1']
          @RegName2 = params['RegName2']
        end
      end

      # 接入防火墙实例信息
      class AccessInstanceInfo < TencentCloud::Common::AbstractModel
        # @param AccessCidrList: 接入防火墙的网段列表
        # @type AccessCidrList: Array
        # @param AccessCidrMode: 接入防火墙的网段模式：0-不接入，1-接入实例关联的所有网段，2-接入用户自定义的网段
        # @type AccessCidrMode: Integer
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceRegion: 实例所在地域
        # @type InstanceRegion: String
        # @param InstanceType: 实例类型VPC or DIRECTCONNECT等类型
        # @type InstanceType: String

        attr_accessor :AccessCidrList, :AccessCidrMode, :InstanceId, :InstanceRegion, :InstanceType

        def initialize(accesscidrlist=nil, accesscidrmode=nil, instanceid=nil, instanceregion=nil, instancetype=nil)
          @AccessCidrList = accesscidrlist
          @AccessCidrMode = accesscidrmode
          @InstanceId = instanceid
          @InstanceRegion = instanceregion
          @InstanceType = instancetype
        end

        def deserialize(params)
          @AccessCidrList = params['AccessCidrList']
          @AccessCidrMode = params['AccessCidrMode']
          @InstanceId = params['InstanceId']
          @InstanceRegion = params['InstanceRegion']
          @InstanceType = params['InstanceType']
        end
      end

      # ACL 地理位置支持地域数据
      class AclRegInfo < TencentCloud::Common::AbstractModel
        # @param Area: 是否为地区
        # @type Area: Integer
        # @param EnKey: 英文首字母
        # @type EnKey: String
        # @param ForBypass: 是否支持旁路
        # @type ForBypass: Integer
        # @param ForNat: 是否支持NAT
        # @type ForNat: Integer
        # @param ForSerial: 是否支持串行
        # @type ForSerial: Integer
        # @param IsCity: 是否为省份、城市
        # @type IsCity: Integer
        # @param Num: 序号
        # @type Num: Integer
        # @param Parent: 上级地域信息
        # @type Parent: String
        # @param RegionCode: 地域KEY
        # @type RegionCode: String
        # @param RegionName: 地域名称
        # @type RegionName: String
        # @param ZhKey: 中文拼音首字母
        # @type ZhKey: String

        attr_accessor :Area, :EnKey, :ForBypass, :ForNat, :ForSerial, :IsCity, :Num, :Parent, :RegionCode, :RegionName, :ZhKey

        def initialize(area=nil, enkey=nil, forbypass=nil, fornat=nil, forserial=nil, iscity=nil, num=nil, parent=nil, regioncode=nil, regionname=nil, zhkey=nil)
          @Area = area
          @EnKey = enkey
          @ForBypass = forbypass
          @ForNat = fornat
          @ForSerial = forserial
          @IsCity = iscity
          @Num = num
          @Parent = parent
          @RegionCode = regioncode
          @RegionName = regionname
          @ZhKey = zhkey
        end

        def deserialize(params)
          @Area = params['Area']
          @EnKey = params['EnKey']
          @ForBypass = params['ForBypass']
          @ForNat = params['ForNat']
          @ForSerial = params['ForSerial']
          @IsCity = params['IsCity']
          @Num = params['Num']
          @Parent = params['Parent']
          @RegionCode = params['RegionCode']
          @RegionName = params['RegionName']
          @ZhKey = params['ZhKey']
        end
      end

      # AddAclRule请求参数结构体
      class AddAclRuleRequest < TencentCloud::Common::AbstractModel
        # @param Rules: 待添加的互联网边界规则列表，不能为空。每条规则均须满足方向、访问源和目的、动作、范围、协议端口及模板限制；整个请求还须满足规则配额和可生效规则数量限制。账号相关值必须来自只读查询：地址模板调用 DescribeAddressTemplateList，请求用 TemplateType=1 或 5 过滤，并确认返回项 Data[].Type 为 1 或 5；将 Data[].Uuid（mb_ 前缀）写入对应 Content，不要使用 Data[].TemplateId（ip-/dm- 前缀）。协议端口模板请求用 TemplateType=6 过滤，并将 Data[].TemplateId（pp- 前缀）写入 ParamTemplateId。资产实例调用 DescribeCfwAssets，解析返回结果后使用 assets[].instance_id；资产分组调用 DescribeResourceGroupNew，传 QueryType=resource、GroupId="0"、ShowType=all，解析返回结果后使用 GroupId；资源标签传 QueryType=tag，跳过“全部资产”根节点，以一级节点 GroupName 为 Key、所选二级子节点 GroupName 为 Value 构造 JSON，不要写入 GroupId。地域调用 DescribeAclRegInfo：Scope=serial 传 FwType=["SERIAL"]，Scope=side 传 FwType=["BYPASS"]，Scope=all 同时传两项，并使用 Data[].RegionCode。不得使用展示名称或自行拼接。覆盖导入的范围仅由首条规则的 Direction 决定。
        # @type Rules: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param From: 添加方式。省略或空字符串表示普通新增；insert_rule 表示指定位置新增；batch_import 表示非覆盖批量导入；batch_import_cover 表示覆盖导入，会删除首条规则 Direction 对应的现有可操作规则后再添加 Rules，添加失败时已删除的规则不会恢复，风险极高。覆盖范围仅由首条规则决定，调用方应确保 Rules 的 Direction 一致。仅支持上述取值。
        # @type From: String

        attr_accessor :Rules, :CfwAiAgentOperationSource, :From

        def initialize(rules=nil, cfwaiagentoperationsource=nil, from=nil)
          @Rules = rules
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @From = from
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              createruleitem_tmp = CreateRuleItem.new
              createruleitem_tmp.deserialize(i)
              @Rules << createruleitem_tmp
            end
          end
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @From = params['From']
        end
      end

      # AddAclRule返回参数结构体
      class AddAclRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuid: 新增规则的 ID 列表，顺序与 Rules 一致。
        # @type RuleUuid: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuid, :RequestId

        def initialize(ruleuuid=nil, requestid=nil)
          @RuleUuid = ruleuuid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @RequestId = params['RequestId']
        end
      end

      # AddEnterpriseSecurityGroupRules请求参数结构体
      class AddEnterpriseSecurityGroupRulesRequest < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建规则数据</p>
        # @type Data: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param ClientToken: <p>保证请求幂等性。从您的客户端生成一个参数值，确保不同请求间该参数值唯一。ClientToken只支持ASCII字符，且不能超过64个字符。</p>
        # @type ClientToken: String
        # @param From: <p>来源 默认空 覆盖导入是 batch_import_cover</p>
        # @type From: String
        # @param IsDelay: <p>（IsDelay为老版参数，新版无需输入）是否延迟下发，1则延迟下发，否则立即下发</p>
        # @type IsDelay: Integer
        # @param IsUseId: <p>是否复用rule id，1为是，默认不需要</p>
        # @type IsUseId: Integer
        # @param Type: <p>添加类型，0：添加到最后，1：添加到最前；2：中间插入；默认0添加到最后</p>
        # @type Type: Integer

        attr_accessor :Data, :CfwAiAgentOperationSource, :ClientToken, :From, :IsDelay, :IsUseId, :Type

        def initialize(data=nil, cfwaiagentoperationsource=nil, clienttoken=nil, from=nil, isdelay=nil, isuseid=nil, type=nil)
          @Data = data
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @ClientToken = clienttoken
          @From = from
          @IsDelay = isdelay
          @IsUseId = isuseid
          @Type = type
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              securitygrouprule_tmp = SecurityGroupRule.new
              securitygrouprule_tmp.deserialize(i)
              @Data << securitygrouprule_tmp
            end
          end
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @ClientToken = params['ClientToken']
          @From = params['From']
          @IsDelay = params['IsDelay']
          @IsUseId = params['IsUseId']
          @Type = params['Type']
        end
      end

      # AddEnterpriseSecurityGroupRules返回参数结构体
      class AddEnterpriseSecurityGroupRulesResponse < TencentCloud::Common::AbstractModel
        # @param Rules: <p>添加成功的规则详情</p>
        # @type Rules: Array
        # @param Status: <p>状态值，0：添加成功，非0：添加失败</p>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Rules, :Status, :RequestId

        def initialize(rules=nil, status=nil, requestid=nil)
          @Rules = rules
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              securitygroupsimplifyrule_tmp = SecurityGroupSimplifyRule.new
              securitygroupsimplifyrule_tmp.deserialize(i)
              @Rules << securitygroupsimplifyrule_tmp
            end
          end
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # AddNatAcRule请求参数结构体
      class AddNatAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param Rules: <p>要添加的 NAT 访问控制规则列表，至少一项。Direction、地址类型与内容、Protocol、RuleAction 和 Scope 会逐项校验；Description、Enable、OrderIndex 和 Scope 的缺省或归一化行为见对应字段说明。Scope 调用无业务参数的 DescribeNatRuleScopes，使用 ScopeItems[].Scope，不要使用 ScopeDesc。地址模板调用 DescribeAddressTemplateList，请求用 TemplateType=1 或 5 过滤，并确认返回项 Data[].Type 为 1 或 5；将 Data[].Uuid（mb_ 前缀）写入对应 Content，不要使用 Data[].TemplateId（ip-/dm- 前缀）。协议端口模板请求用 TemplateType=6 过滤，并将 Data[].TemplateId（pp- 前缀）写入 ParamTemplateId。资产实例调用 DescribeCfwAssets，解析返回结果后使用 assets[].instance_id；资产分组调用 DescribeResourceGroupNew，传 QueryType=resource、GroupId="0"、ShowType=all，解析返回结果后使用 GroupId；资源标签传 QueryType=tag，跳过“全部资产”根节点，以一级节点 GroupName 为 Key、所选二级子节点 GroupName 为 Value 构造 JSON 字符串 {"Key":"标签键","Value":"标签值"}，不要写入 GroupId；地域调用 DescribeAclRegInfo，传 FwType=["NAT"] 并使用 Data[].RegionCode。不得使用展示名称或自行拼接。</p>
        # @type Rules: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param From: <p>添加方式。省略或为空表示普通新增；insert_rule 表示指定位置新增；batch_import 表示非覆盖批量导入；batch_import_cover 表示覆盖导入，会删除当前账号中与首条规则同方向的全部可操作 NAT边界规则后再添加 Rules，添加失败时已删除的规则不会恢复，风险极高。仅支持上述取值。</p>
        # @type From: String

        attr_accessor :Rules, :CfwAiAgentOperationSource, :From

        def initialize(rules=nil, cfwaiagentoperationsource=nil, from=nil)
          @Rules = rules
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @From = from
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              createnatruleitem_tmp = CreateNatRuleItem.new
              createnatruleitem_tmp.deserialize(i)
              @Rules << createnatruleitem_tmp
            end
          end
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @From = params['From']
        end
      end

      # AddNatAcRule返回参数结构体
      class AddNatAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuid: 新增规则的 ID 列表，顺序与 Rules 一致。
        # @type RuleUuid: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuid, :RequestId

        def initialize(ruleuuid=nil, requestid=nil)
          @RuleUuid = ruleuuid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @RequestId = params['RequestId']
        end
      end

      # AddVpcAcRule请求参数结构体
      class AddVpcAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param Rules: 待添加的 VPC边界规则列表，至少包含一条，可包含不同 IpVersion。EdgeId 调用 DescribeVpcAclEdgeRange，传 FromList=switchs，并使用 EdgeRanges[].EdgeId；FromList=rules 只返回已有规则使用过的范围，不用于发现可新增范围。FwGroupId 调用 DescribeFwGroupIdNames，IpVersion 使用与目标规则相同的 JSON 整数 0 或 1，并使用 Data[].FwGroupId，不要使用 FwGroupName。地址模板调用 DescribeAddressTemplateList，请求用 TemplateType=1 或 5 过滤，并确认返回项 Data[].Type 为 1 或 5；将 Data[].Uuid（mb_ 前缀）写入对应 Content，不要使用 Data[].TemplateId（ip-/dm- 前缀）。协议端口模板请求用 TemplateType=6 过滤，并将 Data[].TemplateId（pp- 前缀）写入 ParamTemplateId。资产实例调用 DescribeCfwAssets，解析返回结果后使用 assets[].instance_id；资产分组调用 DescribeResourceGroupNew，传 QueryType=resource、GroupId="0"、ShowType=all，解析返回结果后使用 GroupId；资源标签传 QueryType=tag，跳过“全部资产”根节点，以一级节点 GroupName 为 Key、所选二级子节点 GroupName 为 Value 构造 JSON，不要写入 GroupId。batch_import_cover 的覆盖范围仅由首条规则的 IpVersion 决定。
        # @type Rules: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param From: 添加方式。省略或为空表示普通新增；insert_rule 表示按 OrderIndex 插入；batch_import 表示非覆盖批量导入；batch_import_cover 表示覆盖导入，会删除首条规则 IpVersion 对应的现有可操作规则后再按 Rules 顺序添加，添加失败时已删除的规则不会恢复，风险极高。仅支持上述取值。
        # @type From: String

        attr_accessor :Rules, :CfwAiAgentOperationSource, :From

        def initialize(rules=nil, cfwaiagentoperationsource=nil, from=nil)
          @Rules = rules
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @From = from
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              vpcruleitem_tmp = VpcRuleItem.new
              vpcruleitem_tmp.deserialize(i)
              @Rules << vpcruleitem_tmp
            end
          end
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @From = params['From']
        end
      end

      # AddVpcAcRule返回参数结构体
      class AddVpcAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuids: 新增规则的 ID 列表，顺序与 Rules 一致。
        # @type RuleUuids: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuids, :RequestId

        def initialize(ruleuuids=nil, requestid=nil)
          @RuleUuids = ruleuuids
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuids = params['RuleUuids']
          @RequestId = params['RequestId']
        end
      end

      # AssetZone
      class AssetZone < TencentCloud::Common::AbstractModel
        # @param Zone: 地域
        # @type Zone: String
        # @param ZoneEng: 地域英文
        # @type ZoneEng: String

        attr_accessor :Zone, :ZoneEng

        def initialize(zone=nil, zoneeng=nil)
          @Zone = zone
          @ZoneEng = zoneeng
        end

        def deserialize(params)
          @Zone = params['Zone']
          @ZoneEng = params['ZoneEng']
        end
      end

      # 企业安全组关联实例信息
      class AssociatedInstanceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param Type: <p>实例类型，3是cvm实例,4是clb实例,5是eni实例,6是云数据库</p>
        # @type Type: Integer
        # @param VpcId: <p>私有网络ID</p>
        # @type VpcId: String
        # @param VpcName: <p>私有网络名称</p>
        # @type VpcName: String
        # @param PublicIp: <p>公网IP</p>
        # @type PublicIp: String
        # @param Ip: <p>内网IP</p>
        # @type Ip: String
        # @param SecurityGroupCount: <p>关联安全组数量</p>
        # @type SecurityGroupCount: Integer
        # @param SecurityGroupRuleCount: <p>关联安全组规则数量</p>
        # @type SecurityGroupRuleCount: Integer
        # @param CdbId: <p>关联数据库代理Id</p>
        # @type CdbId: String
        # @param TkeClusterId: <p>容器服务集群ID</p>
        # @type TkeClusterId: String

        attr_accessor :InstanceId, :InstanceName, :Type, :VpcId, :VpcName, :PublicIp, :Ip, :SecurityGroupCount, :SecurityGroupRuleCount, :CdbId, :TkeClusterId

        def initialize(instanceid=nil, instancename=nil, type=nil, vpcid=nil, vpcname=nil, publicip=nil, ip=nil, securitygroupcount=nil, securitygrouprulecount=nil, cdbid=nil, tkeclusterid=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Type = type
          @VpcId = vpcid
          @VpcName = vpcname
          @PublicIp = publicip
          @Ip = ip
          @SecurityGroupCount = securitygroupcount
          @SecurityGroupRuleCount = securitygrouprulecount
          @CdbId = cdbid
          @TkeClusterId = tkeclusterid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Type = params['Type']
          @VpcId = params['VpcId']
          @VpcName = params['VpcName']
          @PublicIp = params['PublicIp']
          @Ip = params['Ip']
          @SecurityGroupCount = params['SecurityGroupCount']
          @SecurityGroupRuleCount = params['SecurityGroupRuleCount']
          @CdbId = params['CdbId']
          @TkeClusterId = params['TkeClusterId']
        end
      end

      # 关联实例信息
      class AttachInsInfo < TencentCloud::Common::AbstractModel
        # @param InsId: 实例对象可以是cvm类型:ins-ad21xuds1形式;路由表类型:rtb-da12daxd形式;vpc类型:vpc-1dxdad2d形式
        # @type InsId: String
        # @param InsName: 实例对象名称
        # @type InsName: String
        # @param Cidr: 实例的cidr
        # @type Cidr: String

        attr_accessor :InsId, :InsName, :Cidr

        def initialize(insid=nil, insname=nil, cidr=nil)
          @InsId = insid
          @InsName = insname
          @Cidr = cidr
        end

        def deserialize(params)
          @InsId = params['InsId']
          @InsName = params['InsName']
          @Cidr = params['Cidr']
        end
      end

      # 封禁或放通规则条目；各字段的校验、归一化和实际用途由 RuleType 决定。
      class BanAndAllowRule < TencentCloud::Common::AbstractModel
        # @param Comment: 规则备注，最多 200 个字符。
        # @type Comment: String
        # @param CustomRule: 自定义放通规则详情。RuleType=6 时使用；其它规则类型不读取此字段。
        # @type CustomRule: :class:`Tencentcloud::Cfw.v20190904.models.CustomWhiteRule`
        # @param DirectionList: 生效方向，多个取值以逗号分隔：0 互联网出向、1 互联网入向、5 内网访问源、6 内网访问目的。互联网双向传 "1,0"，内网双向传 "5,6"。RuleType=1 时传 0、1 或 "1,0"；RuleType=2 时，公网 IP 传 0、1 或 "1,0"，私网 IP 传 5、6 或 "5,6"；RuleType=3 时传 0、6 或 "0,6"；RuleType=4 时传 "1,0"；RuleType=5 时传 5、6 或 "5,6"；RuleType=6 时按规则适用方向组合 0、1、5、6，并在创建后查询最终方向。所有 RuleType 均须显式传入非空值。
        # @type DirectionList: String
        # @param EndTime: 规则截止时间，使用北京时间（UTC+8）的 YYYY-MM-DD HH:MM:SS 格式，且不得早于服务器处理时刻；3000-01-01 00:00:00 表示长期有效。
        # @type EndTime: String
        # @param FwType: RuleType=6 的生效引擎位图：1 互联网边界旁路、2 NAT 防火墙、4 VPC 防火墙、8 互联网边界串行、16 NDR；组合值按位相加，取值范围为 0 至 31。非零值会与源、目的地址适用的引擎取交集，并保留 NDR 位；结果为 0 时，IPv6 或私网 IPv4 地址使用 6，其它地址使用 15。其它 RuleType 不使用该字段。
        # @type FwType: Integer
        # @param Ioc: 规则对象。RuleType=1 或 2 时传 IP 地址，RuleType=3 时传域名，RuleType=4 时传情报标识，RuleType=5 时使用 DescribeCfwAssets 返回的 assets[].instance_id。RuleType=6 新建时必须显式传空字符串，由服务生成规则 ID，不可省略。更新既有自定义规则时传入该规则的现有 ID。
        # @type Ioc: String

        attr_accessor :Comment, :CustomRule, :DirectionList, :EndTime, :FwType, :Ioc

        def initialize(comment=nil, customrule=nil, directionlist=nil, endtime=nil, fwtype=nil, ioc=nil)
          @Comment = comment
          @CustomRule = customrule
          @DirectionList = directionlist
          @EndTime = endtime
          @FwType = fwtype
          @Ioc = ioc
        end

        def deserialize(params)
          @Comment = params['Comment']
          unless params['CustomRule'].nil?
            @CustomRule = CustomWhiteRule.new
            @CustomRule.deserialize(params['CustomRule'])
          end
          @DirectionList = params['DirectionList']
          @EndTime = params['EndTime']
          @FwType = params['FwType']
          @Ioc = params['Ioc']
        end
      end

      # 封禁或放通规则项，包含对象、适用方向和规则类型。
      class BanAndAllowRuleDel < TencentCloud::Common::AbstractModel
        # @param DirectionList: 规则的完整适用方向列表，多个值以逗号分隔：0 互联网出站，1 互联网入站，2 双向，3 东西向，4 情报误报反馈，5 内网访问源，6 内网访问目的。通过 DescribeBlockIgnoreList 查询时传顶层 Direction=""，并使用目标 Data[].DirectionList。
        # @type DirectionList: String
        # @param Ioc: 封禁或放通对象值。通过 DescribeBlockIgnoreList 查询并使用完全匹配目标的 Data[].Ioc。
        # @type Ioc: String
        # @param RuleType: 规则类型标识。通过 DescribeBlockIgnoreList 查询并使用目标 Data[].RuleType。常用值：1 封禁 IP，2 放通 IP，3 放通域名，4 威胁情报地址，5 资产实例，6 自定义策略，7 入侵防御规则，8 扩展 IP 规则，9 扩展自定义规则。
        # @type RuleType: Integer

        attr_accessor :DirectionList, :Ioc, :RuleType

        def initialize(directionlist=nil, ioc=nil, ruletype=nil)
          @DirectionList = directionlist
          @Ioc = ioc
          @RuleType = ruletype
        end

        def deserialize(params)
          @DirectionList = params['DirectionList']
          @Ioc = params['Ioc']
          @RuleType = params['RuleType']
        end
      end

      # 规则关联的beta任务
      class BetaInfoByACL < TencentCloud::Common::AbstractModel
        # @param LastTime: 上次执行时间
        # @type LastTime: String
        # @param TaskId: 任务id
        # @type TaskId: Integer
        # @param TaskName: 任务名称
        # @type TaskName: String

        attr_accessor :LastTime, :TaskId, :TaskName

        def initialize(lasttime=nil, taskid=nil, taskname=nil)
          @LastTime = lasttime
          @TaskId = taskid
          @TaskName = taskname
        end

        def deserialize(params)
          @LastTime = params['LastTime']
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
        end
      end

      # 入侵防御放通封禁规则
      class BlockIgnoreRule < TencentCloud::Common::AbstractModel
        # @param Action: 规则类型：1封禁，2放通
        # @type Action: Integer
        # @param Address: 地理位置
        # @type Address: String
        # @param Comment: 备注
        # @type Comment: String
        # @param Country: 国家
        # @type Country: String
        # @param CustomRule: 自定义规则细节
        # @type CustomRule: :class:`Tencentcloud::Cfw.v20190904.models.CustomWhiteRule`
        # @param Direction: 方向：1入站，0出站
        # @type Direction: Integer
        # @param DirectionList: 所有方向聚合成字符串
        # @type DirectionList: String
        # @param Domain: 域名
        # @type Domain: String
        # @param EndTime: 规则生效结束时间
        # @type EndTime: String
        # @param EventName: 来源事件名称
        # @type EventName: String
        # @param FwType: 1 border 2 nat 4 vpc 8 border-serial
        # @type FwType: Integer
        # @param IP: IP
        # @type IP: String
        # @param IgnoreReason: 忽略原因
        # @type IgnoreReason: String
        # @param Ioc: 规则ip或白名单内容
        # @type Ioc: String
        # @param IocInfo: 白名单信息
        # @type IocInfo: String
        # @param IocName: 资产实例名称、自定义策略名称等
        # @type IocName: String
        # @param LastHitTime: 上次命中时间
        # @type LastHitTime: String
        # @param Level: 危险等级
        # @type Level: String
        # @param MatchTimes: 规则命中次数
        # @type MatchTimes: Integer
        # @param Protocol: 协议
        # @type Protocol: String
        # @param RuleType: 规则类型，取值：1 封禁，2外部IP，3域名，4情报，5assets，6自定义策略，7入侵防御规则id （2-7属于白名单类型）
        # @type RuleType: Integer
        # @param Source: 安全事件来源
        # @type Source: String
        # @param StartTime: 规则生效开始时间
        # @type StartTime: String
        # @param UniqueId: 规则id
        # @type UniqueId: String

        attr_accessor :Action, :Address, :Comment, :Country, :CustomRule, :Direction, :DirectionList, :Domain, :EndTime, :EventName, :FwType, :IP, :IgnoreReason, :Ioc, :IocInfo, :IocName, :LastHitTime, :Level, :MatchTimes, :Protocol, :RuleType, :Source, :StartTime, :UniqueId

        def initialize(action=nil, address=nil, comment=nil, country=nil, customrule=nil, direction=nil, directionlist=nil, domain=nil, endtime=nil, eventname=nil, fwtype=nil, ip=nil, ignorereason=nil, ioc=nil, iocinfo=nil, iocname=nil, lasthittime=nil, level=nil, matchtimes=nil, protocol=nil, ruletype=nil, source=nil, starttime=nil, uniqueid=nil)
          @Action = action
          @Address = address
          @Comment = comment
          @Country = country
          @CustomRule = customrule
          @Direction = direction
          @DirectionList = directionlist
          @Domain = domain
          @EndTime = endtime
          @EventName = eventname
          @FwType = fwtype
          @IP = ip
          @IgnoreReason = ignorereason
          @Ioc = ioc
          @IocInfo = iocinfo
          @IocName = iocname
          @LastHitTime = lasthittime
          @Level = level
          @MatchTimes = matchtimes
          @Protocol = protocol
          @RuleType = ruletype
          @Source = source
          @StartTime = starttime
          @UniqueId = uniqueid
        end

        def deserialize(params)
          @Action = params['Action']
          @Address = params['Address']
          @Comment = params['Comment']
          @Country = params['Country']
          unless params['CustomRule'].nil?
            @CustomRule = CustomWhiteRule.new
            @CustomRule.deserialize(params['CustomRule'])
          end
          @Direction = params['Direction']
          @DirectionList = params['DirectionList']
          @Domain = params['Domain']
          @EndTime = params['EndTime']
          @EventName = params['EventName']
          @FwType = params['FwType']
          @IP = params['IP']
          @IgnoreReason = params['IgnoreReason']
          @Ioc = params['Ioc']
          @IocInfo = params['IocInfo']
          @IocName = params['IocName']
          @LastHitTime = params['LastHitTime']
          @Level = params['Level']
          @MatchTimes = params['MatchTimes']
          @Protocol = params['Protocol']
          @RuleType = params['RuleType']
          @Source = params['Source']
          @StartTime = params['StartTime']
          @UniqueId = params['UniqueId']
        end
      end

      # 告警中心-阻断事件结构体
      class BlockInfo < TencentCloud::Common::AbstractModel
        # @param AppID: appid信息
        # @type AppID: String
        # @param AssetId: 资产id
        # @type AssetId: String
        # @param AssetName: 资产名称
        # @type AssetName: String
        # @param AvgCount: 拦截频率
        # @type AvgCount: Float
        # @param Block: 1是 0不是
        # @type Block: Integer
        # @param BlockSource: 来源  1拦截列表，2虚拟补丁，3威胁情报，4基础防御
        # @type BlockSource: Integer
        # @param ByPass: 1是 0不是
        # @type ByPass: Integer
        # @param Count: 次数
        # @type Count: Integer
        # @param Country: 国家
        # @type Country: String
        # @param Direction: 方向 1入站 0出站
        # @type Direction: Integer
        # @param Domain: 域名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domain: String
        # @param DstAssetId: vpc间防火墙日志，目的资产id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DstAssetId: String
        # @param DstAssetName: vpc间防火墙日志，目的资产名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DstAssetName: String
        # @param DstIP: 目的ip
        # @type DstIP: String
        # @param DstPort: 端口
        # @type DstPort: String
        # @param DstVpc: vpc间防火墙日志，目的VPC id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DstVpc: String
        # @param DstVpcName: vpc间防火墙日志，目的VPC名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DstVpcName: String
        # @param EdgeId: vpc间防火墙开关边id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EdgeId: String
        # @param EdgeName: vpc间防火墙开关边名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EdgeName: String
        # @param Hide: 是否加入隔离列表，1是 0不是
        # @type Hide: Integer
        # @param Ignore: 1是 0不是
        # @type Ignore: Integer
        # @param IsTop: 置顶位
        # @type IsTop: Integer
        # @param Isolate: 是否加入隔离列表，1是 0不是
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Isolate: Integer
        # @param LogSource: 日志来源 move：vpc间防火墙
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogSource: String
        # @param MaxDate: 最晚时间
        # @type MaxDate: String
        # @param MinDate: 最近时间
        # @type MinDate: String
        # @param SrcIP: 源IP
        # @type SrcIP: String
        # @param SrcVpc: vpc间防火墙日志，源VPC id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SrcVpc: String
        # @param SrcVpcName: vpc间防火墙日志，源VPC名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SrcVpcName: String
        # @param UniqueId: 记录唯一标识
        # @type UniqueId: String
        # @param WhiteTag: WhiteTag信息
        # @type WhiteTag: String
        # @param Zone: 地域
        # @type Zone: String

        attr_accessor :AppID, :AssetId, :AssetName, :AvgCount, :Block, :BlockSource, :ByPass, :Count, :Country, :Direction, :Domain, :DstAssetId, :DstAssetName, :DstIP, :DstPort, :DstVpc, :DstVpcName, :EdgeId, :EdgeName, :Hide, :Ignore, :IsTop, :Isolate, :LogSource, :MaxDate, :MinDate, :SrcIP, :SrcVpc, :SrcVpcName, :UniqueId, :WhiteTag, :Zone

        def initialize(appid=nil, assetid=nil, assetname=nil, avgcount=nil, block=nil, blocksource=nil, bypass=nil, count=nil, country=nil, direction=nil, domain=nil, dstassetid=nil, dstassetname=nil, dstip=nil, dstport=nil, dstvpc=nil, dstvpcname=nil, edgeid=nil, edgename=nil, hide=nil, ignore=nil, istop=nil, isolate=nil, logsource=nil, maxdate=nil, mindate=nil, srcip=nil, srcvpc=nil, srcvpcname=nil, uniqueid=nil, whitetag=nil, zone=nil)
          @AppID = appid
          @AssetId = assetid
          @AssetName = assetname
          @AvgCount = avgcount
          @Block = block
          @BlockSource = blocksource
          @ByPass = bypass
          @Count = count
          @Country = country
          @Direction = direction
          @Domain = domain
          @DstAssetId = dstassetid
          @DstAssetName = dstassetname
          @DstIP = dstip
          @DstPort = dstport
          @DstVpc = dstvpc
          @DstVpcName = dstvpcname
          @EdgeId = edgeid
          @EdgeName = edgename
          @Hide = hide
          @Ignore = ignore
          @IsTop = istop
          @Isolate = isolate
          @LogSource = logsource
          @MaxDate = maxdate
          @MinDate = mindate
          @SrcIP = srcip
          @SrcVpc = srcvpc
          @SrcVpcName = srcvpcname
          @UniqueId = uniqueid
          @WhiteTag = whitetag
          @Zone = zone
        end

        def deserialize(params)
          @AppID = params['AppID']
          @AssetId = params['AssetId']
          @AssetName = params['AssetName']
          @AvgCount = params['AvgCount']
          @Block = params['Block']
          @BlockSource = params['BlockSource']
          @ByPass = params['ByPass']
          @Count = params['Count']
          @Country = params['Country']
          @Direction = params['Direction']
          @Domain = params['Domain']
          @DstAssetId = params['DstAssetId']
          @DstAssetName = params['DstAssetName']
          @DstIP = params['DstIP']
          @DstPort = params['DstPort']
          @DstVpc = params['DstVpc']
          @DstVpcName = params['DstVpcName']
          @EdgeId = params['EdgeId']
          @EdgeName = params['EdgeName']
          @Hide = params['Hide']
          @Ignore = params['Ignore']
          @IsTop = params['IsTop']
          @Isolate = params['Isolate']
          @LogSource = params['LogSource']
          @MaxDate = params['MaxDate']
          @MinDate = params['MinDate']
          @SrcIP = params['SrcIP']
          @SrcVpc = params['SrcVpc']
          @SrcVpcName = params['SrcVpcName']
          @UniqueId = params['UniqueId']
          @WhiteTag = params['WhiteTag']
          @Zone = params['Zone']
        end
      end

      # CCN关联的实例信息
      class CcnAssociatedInstance < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名称</p>
        # @type InstanceName: String
        # @param InsType: <p>实例类型</p>
        # @type InsType: String
        # @param CidrLst: <p>实例的网段列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CidrLst: Array
        # @param InstanceRegion: <p>实例所属地域</p>
        # @type InstanceRegion: String
        # @param IsCrossInstance: <p>是否跨账号</p>
        # @type IsCrossInstance: Integer

        attr_accessor :InstanceId, :InstanceName, :InsType, :CidrLst, :InstanceRegion, :IsCrossInstance

        def initialize(instanceid=nil, instancename=nil, instype=nil, cidrlst=nil, instanceregion=nil, iscrossinstance=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @InsType = instype
          @CidrLst = cidrlst
          @InstanceRegion = instanceregion
          @IsCrossInstance = iscrossinstance
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @InsType = params['InsType']
          @CidrLst = params['CidrLst']
          @InstanceRegion = params['InstanceRegion']
          @IsCrossInstance = params['IsCrossInstance']
        end
      end

      # ccn实例开关信息
      class CcnSwitchInfo < TencentCloud::Common::AbstractModel
        # @param CcnId: ccn的id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CcnId: String
        # @param SwitchMode: 开关接入模式，1:自动接入,2:手动接入
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SwitchMode: Integer
        # @param RoutingMode: 引流路由方法 0:多路由表, 1:策略路由
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RoutingMode: Integer
        # @param RegionCidrConfigs: 地域级别CIDR配置
        # @type RegionCidrConfigs: Array
        # @param InterconnectPairs: 互联集合对列表
        # @type InterconnectPairs: Array
        # @param FwVpcCidr: 引流通用CIDR(废弃)
        # @type FwVpcCidr: String

        attr_accessor :CcnId, :SwitchMode, :RoutingMode, :RegionCidrConfigs, :InterconnectPairs, :FwVpcCidr

        def initialize(ccnid=nil, switchmode=nil, routingmode=nil, regioncidrconfigs=nil, interconnectpairs=nil, fwvpccidr=nil)
          @CcnId = ccnid
          @SwitchMode = switchmode
          @RoutingMode = routingmode
          @RegionCidrConfigs = regioncidrconfigs
          @InterconnectPairs = interconnectpairs
          @FwVpcCidr = fwvpccidr
        end

        def deserialize(params)
          @CcnId = params['CcnId']
          @SwitchMode = params['SwitchMode']
          @RoutingMode = params['RoutingMode']
          unless params['RegionCidrConfigs'].nil?
            @RegionCidrConfigs = []
            params['RegionCidrConfigs'].each do |i|
              regioncidrconfig_tmp = RegionCidrConfig.new
              regioncidrconfig_tmp.deserialize(i)
              @RegionCidrConfigs << regioncidrconfig_tmp
            end
          end
          unless params['InterconnectPairs'].nil?
            @InterconnectPairs = []
            params['InterconnectPairs'].each do |i|
              interconnectpair_tmp = InterconnectPair.new
              interconnectpair_tmp.deserialize(i)
              @InterconnectPairs << interconnectpair_tmp
            end
          end
          @FwVpcCidr = params['FwVpcCidr']
        end
      end

      # 防火墙实例运行状态
      class CfwInsStatus < TencentCloud::Common::AbstractModel
        # @param CfwInsId: <p>防火墙实例id</p>
        # @type CfwInsId: String
        # @param CfwInsName: <p>实例名称</p>
        # @type CfwInsName: String
        # @param EventTime: <p>事件时间</p>
        # @type EventTime: String
        # @param FwType: <p>防火墙类型，nat：nat防火墙；ew：vpc间防火墙</p>
        # @type FwType: String
        # @param RecoverTime: <p>恢复时间</p>
        # @type RecoverTime: String
        # @param Region: <p>实例所属地域</p>
        # @type Region: String
        # @param Status: <p>实例运行状态，Running：正常运行；BypassAutoFix：bypass修复；Updating：升级中；Expand：扩容中；BypassManual：手动触发bypass中；BypassAuto：自动触发bypass中；BypassTcDrop：丢包触发bypass中</p><p>枚举值：</p><ul><li>Running： 正常运行</li><li>BypassAutoFix： 自动bypass已修复</li><li>Updating： 实例升级中</li><li>Expand： 实例扩容中</li><li>BypassManual： 手动触发bypass中</li><li>BypassAuto： 自动触发bypass中</li><li>BypassTcDrop： 丢包触发bypass中</li></ul>
        # @type Status: String
        # @param TrafficMode: <p>Normal: 正常模式<br>OnlyRoute: 透明模式</p>
        # @type TrafficMode: String

        attr_accessor :CfwInsId, :CfwInsName, :EventTime, :FwType, :RecoverTime, :Region, :Status, :TrafficMode

        def initialize(cfwinsid=nil, cfwinsname=nil, eventtime=nil, fwtype=nil, recovertime=nil, region=nil, status=nil, trafficmode=nil)
          @CfwInsId = cfwinsid
          @CfwInsName = cfwinsname
          @EventTime = eventtime
          @FwType = fwtype
          @RecoverTime = recovertime
          @Region = region
          @Status = status
          @TrafficMode = trafficmode
        end

        def deserialize(params)
          @CfwInsId = params['CfwInsId']
          @CfwInsName = params['CfwInsName']
          @EventTime = params['EventTime']
          @FwType = params['FwType']
          @RecoverTime = params['RecoverTime']
          @Region = params['Region']
          @Status = params['Status']
          @TrafficMode = params['TrafficMode']
        end
      end

      # NAT防火墙Dnat规则
      class CfwNatDnatRule < TencentCloud::Common::AbstractModel
        # @param IpProtocol: 网络协议，可选值：TCP、UDP。
        # @type IpProtocol: String
        # @param PublicIpAddress: 弹性IP。
        # @type PublicIpAddress: String
        # @param PublicPort: 公网端口。
        # @type PublicPort: Integer
        # @param PrivateIpAddress: 内网地址。
        # @type PrivateIpAddress: String
        # @param PrivatePort: 内网端口。
        # @type PrivatePort: Integer
        # @param Description: NAT防火墙转发规则描述。
        # @type Description: String

        attr_accessor :IpProtocol, :PublicIpAddress, :PublicPort, :PrivateIpAddress, :PrivatePort, :Description

        def initialize(ipprotocol=nil, publicipaddress=nil, publicport=nil, privateipaddress=nil, privateport=nil, description=nil)
          @IpProtocol = ipprotocol
          @PublicIpAddress = publicipaddress
          @PublicPort = publicport
          @PrivateIpAddress = privateipaddress
          @PrivatePort = privateport
          @Description = description
        end

        def deserialize(params)
          @IpProtocol = params['IpProtocol']
          @PublicIpAddress = params['PublicIpAddress']
          @PublicPort = params['PublicPort']
          @PrivateIpAddress = params['PrivateIpAddress']
          @PrivatePort = params['PrivatePort']
          @Description = params['Description']
        end
      end

      # 状态监控过滤条件。
      class CfwStatusMonitorFilter < TencentCloud::Common::AbstractModel
        # @param Name: 过滤字段名。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Values: 过滤值列表，最多 10 个。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Values: Array
        # @param OperatorType: 操作符类型，可选；仅支持后端允许的类型。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperatorType: Integer

        attr_accessor :Name, :Values, :OperatorType

        def initialize(name=nil, values=nil, operatortype=nil)
          @Name = name
          @Values = values
          @OperatorType = operatortype
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
          @OperatorType = params['OperatorType']
        end
      end

      # CheckClusterNatFwPreAccess请求参数结构体
      class CheckClusterNatFwPreAccessRequest < TencentCloud::Common::AbstractModel
        # @param NatCcnSwitch: <p>NAT CCN 开关配置 JSON 字符串，与 OpenClusterNatFwSwitch 的 NatCcnSwitch 完全一致。SwitchMode 必须为 1（自动接入），RoutingMode 必须为 1（策略路由）。</p>
        # @type NatCcnSwitch: :class:`Tencentcloud::Cfw.v20190904.models.NatCcnSwitchConfig`
        # @param CheckMode: <p>预接入模式</p><p>枚举值：</p><ul><li>open： 开启防火墙前预接入检查</li><li>modify： 编辑修改防火墙开关时预接入检查</li></ul>
        # @type CheckMode: String

        attr_accessor :NatCcnSwitch, :CheckMode

        def initialize(natccnswitch=nil, checkmode=nil)
          @NatCcnSwitch = natccnswitch
          @CheckMode = checkmode
        end

        def deserialize(params)
          unless params['NatCcnSwitch'].nil?
            @NatCcnSwitch = NatCcnSwitchConfig.new
            @NatCcnSwitch.deserialize(params['NatCcnSwitch'])
          end
          @CheckMode = params['CheckMode']
        end
      end

      # CheckClusterNatFwPreAccess返回参数结构体
      class CheckClusterNatFwPreAccessResponse < TencentCloud::Common::AbstractModel
        # @param CheckItems: <p>检查项清单，按执行顺序返回。前端据此渲染检查项骨架，描述文案已按请求的 Language 返回对应语言（中文/英文）。检查通过轮询 DescribeClusterNatCcnFwSwitchList 接口读取 CheckResult 获取每个阶段的通过/失败状态。</p>
        # @type CheckItems: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CheckItems, :RequestId

        def initialize(checkitems=nil, requestid=nil)
          @CheckItems = checkitems
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CheckItems'].nil?
            @CheckItems = []
            params['CheckItems'].each do |i|
              clusterfwpreaccesscheckitem_tmp = ClusterFwPreAccessCheckItem.new
              clusterfwpreaccesscheckitem_tmp.deserialize(i)
              @CheckItems << clusterfwpreaccesscheckitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CheckClusterVpcFwPreAccess请求参数结构体
      class CheckClusterVpcFwPreAccessRequest < TencentCloud::Common::AbstractModel
        # @param CcnSwitch: <p>CCN 开关配置，长度为 1 的数组 JSON 字符串，结构与 ModifyClusterVpcFwSwitch 的 CcnSwitch 完全一致。SwitchMode 必须为 1（自动接入），RoutingMode 必须为 1（策略路由）。</p>
        # @type CcnSwitch: Array
        # @param CheckMode: <p>预接入检查模式</p><p>枚举值：</p><ul><li>open： 开启开关时预接入检查</li><li>modify： 编辑变更开关时预接入检查</li></ul>
        # @type CheckMode: String

        attr_accessor :CcnSwitch, :CheckMode

        def initialize(ccnswitch=nil, checkmode=nil)
          @CcnSwitch = ccnswitch
          @CheckMode = checkmode
        end

        def deserialize(params)
          unless params['CcnSwitch'].nil?
            @CcnSwitch = []
            params['CcnSwitch'].each do |i|
              ccnswitchinfo_tmp = CcnSwitchInfo.new
              ccnswitchinfo_tmp.deserialize(i)
              @CcnSwitch << ccnswitchinfo_tmp
            end
          end
          @CheckMode = params['CheckMode']
        end
      end

      # CheckClusterVpcFwPreAccess返回参数结构体
      class CheckClusterVpcFwPreAccessResponse < TencentCloud::Common::AbstractModel
        # @param CheckItems: <p>检查项清单，按执行顺序返回。前端据此渲染检查项骨架，描述文案已按请求的 Language 返回对应语言（中文/英文）。检查通过轮询 DescribeClusterVpcFwSwitchs 接口读取 CheckResult 获取每个阶段的通过/失败状态。</p>
        # @type CheckItems: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CheckItems, :RequestId

        def initialize(checkitems=nil, requestid=nil)
          @CheckItems = checkitems
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CheckItems'].nil?
            @CheckItems = []
            params['CheckItems'].each do |i|
              clusterfwpreaccesscheckitem_tmp = ClusterFwPreAccessCheckItem.new
              clusterfwpreaccesscheckitem_tmp.deserialize(i)
              @CheckItems << clusterfwpreaccesscheckitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CloseClusterNatFwSwitch请求参数结构体
      class CloseClusterNatFwSwitchRequest < TencentCloud::Common::AbstractModel
        # @param CcnId: <p>云联网实例ID，可通过云联网 DescribeCcns 接口查询获取，或在云联网控制台查看</p>
        # @type CcnId: String
        # @param NatInsId: <p>NAT防火墙实例ID</p>
        # @type NatInsId: String

        attr_accessor :CcnId, :NatInsId

        def initialize(ccnid=nil, natinsid=nil)
          @CcnId = ccnid
          @NatInsId = natinsid
        end

        def deserialize(params)
          @CcnId = params['CcnId']
          @NatInsId = params['NatInsId']
        end
      end

      # CloseClusterNatFwSwitch返回参数结构体
      class CloseClusterNatFwSwitchResponse < TencentCloud::Common::AbstractModel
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

      # 预接入检查项定义
      class ClusterFwPreAccessCheckItem < TencentCloud::Common::AbstractModel
        # @param Stage: 检查项 key，与查询接口 CheckResult.Stages[].Stage 一一对应
        # @type Stage: String
        # @param Description: 该检查项的展示文案，已按请求的 Language 返回中文或英文
        # @type Description: String

        attr_accessor :Stage, :Description

        def initialize(stage=nil, description=nil)
          @Stage = stage
          @Description = description
        end

        def deserialize(params)
          @Stage = params['Stage']
          @Description = params['Description']
        end
      end

      # 预接入检查结果，序列化后写入 cfw_gwlb_lead_switch.check_result 列
      class ClusterFwPreAccessCheckResult < TencentCloud::Common::AbstractModel
        # @param Status: 检查状态，0：进行中，1：通过，2：失败
        # @type Status: Integer
        # @param CurrentStage: 当前/最后所处检查项。Status=1（通过）时为 done，Status=2（失败）时为失败的检查项 key，Status=0（进行中）时为正在执行的检查项 key
        # @type CurrentStage: String
        # @param Stages: 逐条检查项结果列表，按执行顺序追加
        # @type Stages: Array
        # @param PolicyRouteReport: 策略路由配额核算报告，仅在 Status=1（通过）时非空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PolicyRouteReport: :class:`Tencentcloud::Cfw.v20190904.models.PolicyRoutePreCheckReport`
        # @param UpdateTime: 最近一次更新时间，格式：YYYY-MM-DD HH:MM:SS
        # @type UpdateTime: String

        attr_accessor :Status, :CurrentStage, :Stages, :PolicyRouteReport, :UpdateTime

        def initialize(status=nil, currentstage=nil, stages=nil, policyroutereport=nil, updatetime=nil)
          @Status = status
          @CurrentStage = currentstage
          @Stages = stages
          @PolicyRouteReport = policyroutereport
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Status = params['Status']
          @CurrentStage = params['CurrentStage']
          unless params['Stages'].nil?
            @Stages = []
            params['Stages'].each do |i|
              clusterfwpreaccesscheckstage_tmp = ClusterFwPreAccessCheckStage.new
              clusterfwpreaccesscheckstage_tmp.deserialize(i)
              @Stages << clusterfwpreaccesscheckstage_tmp
            end
          end
          unless params['PolicyRouteReport'].nil?
            @PolicyRouteReport = PolicyRoutePreCheckReport.new
            @PolicyRouteReport.deserialize(params['PolicyRouteReport'])
          end
          @UpdateTime = params['UpdateTime']
        end
      end

      # 单个阶段的实时检查状态
      class ClusterFwPreAccessCheckStage < TencentCloud::Common::AbstractModel
        # @param Stage: 检查项 key，与发起检查接口返回的 CheckItems[].Stage 一一对应
        # @type Stage: String
        # @param Status: 该检查项状态，0：进行中，1：通过，2：失败
        # @type Status: Integer
        # @param ErrorCode: 失败时的错误码（仅 Status=2 时有值）
        # @type ErrorCode: String
        # @param ErrorMessage: 失败时的具体错误信息（仅 Status=2 时有值）
        # @type ErrorMessage: String

        attr_accessor :Stage, :Status, :ErrorCode, :ErrorMessage

        def initialize(stage=nil, status=nil, errorcode=nil, errormessage=nil)
          @Stage = stage
          @Status = status
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
        end

        def deserialize(params)
          @Stage = params['Stage']
          @Status = params['Status']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
        end
      end

      # 集群模式防火墙开关数据详情
      class ClusterSwitchDetail < TencentCloud::Common::AbstractModel
        # @param InsObj: <p>实例对象可以是ccnid类型:ccn-ad21xuds形式;nat网关类型:nat-da12daxd形式;ip类型:1.1.1.1形式等</p>
        # @type InsObj: String
        # @param ObjName: <p>实例对象名称</p>
        # @type ObjName: String
        # @param FwType: <p>防火墙类型，ew：vpc间防火墙；nat：nat防火墙；border：互联网边界防火墙</p>
        # @type FwType: String
        # @param AssetType: <p>资产类型，ccn：ccn实例类型；nat：nat网关类型</p>
        # @type AssetType: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Status: <p>开关状态<br>0 : 关闭<br>1 : 开启<br>2 : 开启中<br>3 : 关闭中<br>4 : 异常</p>
        # @type Status: Integer
        # @param SwitchMode: <p>开关接入模式，1：自动接入；2，手动接入，0：未选择</p>
        # @type SwitchMode: Integer
        # @param NonCluster: <p>实例对象是否处于非集群接入场景（主备模式）</p>
        # @type NonCluster: Integer
        # @param IpVersion: <p>ip版本，0：ipv4；1：ipv6</p>
        # @type IpVersion: Integer
        # @param AttachIns: <p>关联实例</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AttachIns: Array
        # @param Endpoints: <p>引流私有网络端点信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Endpoints: Array
        # @param Idpsaction: <p>入侵防护模式,0:观察;1:拦截;2:严格;3:关闭</p>
        # @type Idpsaction: Integer
        # @param TransEnable: <p>//透明模式开关,0:未开启,1:已开启</p>
        # @type TransEnable: Integer
        # @param Enable: <p>开关状态 0关闭 1开启</p>
        # @type Enable: Integer
        # @param RoutingMode: <p>路由模式：0：多路由表，1：策略路由</p>
        # @type RoutingMode: Integer
        # @param IsPeer: <p>是否跨租户开关 1是 0不是</p>
        # @type IsPeer: Integer
        # @param PeerAppid: <p>跨租户appid</p>
        # @type PeerAppid: String
        # @param PeerStatus: <p>跨租户操作状态 1不允许操作 0可以</p>
        # @type PeerStatus: Integer
        # @param Bypass: <p>Bypass状态</p>
        # @type Bypass: Integer
        # @param Progress: <p>防火墙开关操作时的进度状态：</p><p>// 开启 — 自动模式（3步）<br>&quot;AUTO_OPEN_ORCHESTRATING&quot; // 步骤1: 预编排策略路由<br>&quot;AUTO_OPEN_CREATING_RESOURCES&quot; // 步骤2: 创建引流网络和资源<br>&quot;AUTO_OPEN_PUSHING_ROUTES&quot; // 步骤3: 创建策略路由</p><p>// 开启 — 手动模式（1步）<br>&quot;MANUAL_OPEN_CREATING_RESOURCES&quot; // 步骤1: 创建引流网络和资源</p><p>// 关闭 — 自动模式（2步）<br>&quot;AUTO_CLOSE_DELETING_ROUTES&quot; // 步骤1: 删除策略路由<br>&quot;AUTO_CLOSE_DELETING_RESOURCES&quot; // 步骤2: 删除引流网络和资源<br>// 关闭 — 手动模式（1步）<br>&quot;MANUAL_CLOSE_DELETING_RESOURCES&quot; // 步骤1: 删除引流网络和资源</p><p>// 修改 — 自动模式（3步）<br>&quot;AUTO_MODIFY_ORCHESTRATING&quot; // 步骤1: 预编排策略路由<br>&quot;AUTO_MODIFY_DELETING_ROUTES&quot; // 步骤2: 删除旧策略路由<br>&quot;AUTO_MODIFY_PUSHING_ROUTES&quot; // 步骤3: 创建新策略路由</p><p>// 修改 — 手动模式（1步，仅 VPC 防火墙存在手动模式修改）<br>&quot;MANUAL_MODIFY_UPDATING_RESOURCES&quot; // 步骤1: 更新引流网络和资源</p>
        # @type Progress: String
        # @param CheckResult: <p>预检查项的结果</p>
        # @type CheckResult: :class:`Tencentcloud::Cfw.v20190904.models.ClusterFwPreAccessCheckResult`

        attr_accessor :InsObj, :ObjName, :FwType, :AssetType, :Region, :Status, :SwitchMode, :NonCluster, :IpVersion, :AttachIns, :Endpoints, :Idpsaction, :TransEnable, :Enable, :RoutingMode, :IsPeer, :PeerAppid, :PeerStatus, :Bypass, :Progress, :CheckResult

        def initialize(insobj=nil, objname=nil, fwtype=nil, assettype=nil, region=nil, status=nil, switchmode=nil, noncluster=nil, ipversion=nil, attachins=nil, endpoints=nil, idpsaction=nil, transenable=nil, enable=nil, routingmode=nil, ispeer=nil, peerappid=nil, peerstatus=nil, bypass=nil, progress=nil, checkresult=nil)
          @InsObj = insobj
          @ObjName = objname
          @FwType = fwtype
          @AssetType = assettype
          @Region = region
          @Status = status
          @SwitchMode = switchmode
          @NonCluster = noncluster
          @IpVersion = ipversion
          @AttachIns = attachins
          @Endpoints = endpoints
          @Idpsaction = idpsaction
          @TransEnable = transenable
          @Enable = enable
          @RoutingMode = routingmode
          @IsPeer = ispeer
          @PeerAppid = peerappid
          @PeerStatus = peerstatus
          @Bypass = bypass
          @Progress = progress
          @CheckResult = checkresult
        end

        def deserialize(params)
          @InsObj = params['InsObj']
          @ObjName = params['ObjName']
          @FwType = params['FwType']
          @AssetType = params['AssetType']
          @Region = params['Region']
          @Status = params['Status']
          @SwitchMode = params['SwitchMode']
          @NonCluster = params['NonCluster']
          @IpVersion = params['IpVersion']
          unless params['AttachIns'].nil?
            @AttachIns = []
            params['AttachIns'].each do |i|
              attachinsinfo_tmp = AttachInsInfo.new
              attachinsinfo_tmp.deserialize(i)
              @AttachIns << attachinsinfo_tmp
            end
          end
          unless params['Endpoints'].nil?
            @Endpoints = []
            params['Endpoints'].each do |i|
              endpointinfo_tmp = EndpointInfo.new
              endpointinfo_tmp.deserialize(i)
              @Endpoints << endpointinfo_tmp
            end
          end
          @Idpsaction = params['Idpsaction']
          @TransEnable = params['TransEnable']
          @Enable = params['Enable']
          @RoutingMode = params['RoutingMode']
          @IsPeer = params['IsPeer']
          @PeerAppid = params['PeerAppid']
          @PeerStatus = params['PeerStatus']
          @Bypass = params['Bypass']
          @Progress = params['Progress']
          unless params['CheckResult'].nil?
            @CheckResult = ClusterFwPreAccessCheckResult.new
            @CheckResult.deserialize(params['CheckResult'])
          end
        end
      end

      # 日志分析的列属性
      class Column < TencentCloud::Common::AbstractModel
        # @param Name: 列的名字
        # @type Name: String
        # @param Type: 列的属性
        # @type Type: String

        attr_accessor :Name, :Type

        def initialize(name=nil, type=nil)
          @Name = name
          @Type = type
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
        end
      end

      # 通用的列表检索过滤选项.
      class CommonFilter < TencentCloud::Common::AbstractModel
        # @param Name: 检索的键值
        # @type Name: String
        # @param OperatorType: 枚举类型，代表Name与Values之间的匹配关系
        # enum FilterOperatorType {
        #     //等于
        #     FILTER_OPERATOR_TYPE_EQUAL = 1;
        #     //大于
        #     FILTER_OPERATOR_TYPE_GREATER = 2;
        #     //小于
        #     FILTER_OPERATOR_TYPE_LESS = 3;
        #     //大于等于
        #     FILTER_OPERATOR_TYPE_GREATER_EQ = 4;
        #     //小于等于
        #     FILTER_OPERATOR_TYPE_LESS_EQ = 5;
        #     //不等于
        #     FILTER_OPERATOR_TYPE_NO_EQ = 6;
        #     //not in
        #     FILTER_OPERATOR_TYPE_NOT_IN = 8;
        #     //模糊匹配
        #     FILTER_OPERATOR_TYPE_FUZZINESS = 9;
        # }
        # @type OperatorType: Integer
        # @param Values: 检索的值，各检索值间为OR关系
        # @type Values: Array

        attr_accessor :Name, :OperatorType, :Values

        def initialize(name=nil, operatortype=nil, values=nil)
          @Name = name
          @OperatorType = operatortype
          @Values = values
        end

        def deserialize(params)
          @Name = params['Name']
          @OperatorType = params['OperatorType']
          @Values = params['Values']
        end
      end

      # ID NAME 组合
      class CommonIdName < TencentCloud::Common::AbstractModel
        # @param Id: 资源ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: 资源名字
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String

        attr_accessor :Id, :Name

        def initialize(id=nil, name=nil)
          @Id = id
          @Name = name
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
        end
      end

      # ID NAME STATUS 组合结构
      class CommonIdNameStatus < TencentCloud::Common::AbstractModel
        # @param Id: 资源id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: 资源name
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Status: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer

        attr_accessor :Id, :Name, :Status

        def initialize(id=nil, name=nil, status=nil)
          @Id = id
          @Name = name
          @Status = status
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Status = params['Status']
        end
      end

      # CreateAcRules请求参数结构体
      class CreateAcRulesRequest < TencentCloud::Common::AbstractModel
        # @param Data: 创建规则数据
        # @type Data: Array
        # @param Type: 0：添加（默认），1：插入
        # @type Type: Integer
        # @param EdgeId: 边id
        # @type EdgeId: String
        # @param Enable: 访问控制规则状态
        # @type Enable: Integer
        # @param Overwrite: 0：添加，1：覆盖
        # @type Overwrite: Integer
        # @param InstanceId: NAT实例ID, 参数Area存在的时候这个必传
        # @type InstanceId: String
        # @param From: portScan: 来自于端口扫描, patchImport: 来自于批量导入
        # @type From: String
        # @param Area: NAT地域
        # @type Area: String

        attr_accessor :Data, :Type, :EdgeId, :Enable, :Overwrite, :InstanceId, :From, :Area

        def initialize(data=nil, type=nil, edgeid=nil, enable=nil, overwrite=nil, instanceid=nil, from=nil, area=nil)
          @Data = data
          @Type = type
          @EdgeId = edgeid
          @Enable = enable
          @Overwrite = overwrite
          @InstanceId = instanceid
          @From = from
          @Area = area
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              ruleinfodata_tmp = RuleInfoData.new
              ruleinfodata_tmp.deserialize(i)
              @Data << ruleinfodata_tmp
            end
          end
          @Type = params['Type']
          @EdgeId = params['EdgeId']
          @Enable = params['Enable']
          @Overwrite = params['Overwrite']
          @InstanceId = params['InstanceId']
          @From = params['From']
          @Area = params['Area']
        end
      end

      # CreateAcRules返回参数结构体
      class CreateAcRulesResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值，0:操作成功
        # @type Status: Integer
        # @param Info: 返回多余的信息
        # @type Info: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :Info, :RequestId

        def initialize(status=nil, info=nil, requestid=nil)
          @Status = status
          @Info = info
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @Info = params['Info']
          @RequestId = params['RequestId']
        end
      end

      # CreateAddressTemplate请求参数结构体
      class CreateAddressTemplateRequest < TencentCloud::Common::AbstractModel
        # @param Name: 模板名称
        # @type Name: String
        # @param Detail: 模板描述
        # @type Detail: String
        # @param IpString: Type为1，ip模板eg：1.1.1.1,2.2.2.2；
        # Type为5，域名模板eg：www.qq.com,www.tencent.com
        # @type IpString: String
        # @param Type: 1 ip模板
        # 5 域名模板
        # 6 协议端口模板
        # @type Type: Integer
        # @param ProtocolType: 协议端口模板，协议类型，4:4层协议，7:7层协议，Type=6时必填
        # @type ProtocolType: String
        # @param IpVersion: IP版本,0 IPV4;1 IPV6
        # @type IpVersion: Integer

        attr_accessor :Name, :Detail, :IpString, :Type, :ProtocolType, :IpVersion

        def initialize(name=nil, detail=nil, ipstring=nil, type=nil, protocoltype=nil, ipversion=nil)
          @Name = name
          @Detail = detail
          @IpString = ipstring
          @Type = type
          @ProtocolType = protocoltype
          @IpVersion = ipversion
        end

        def deserialize(params)
          @Name = params['Name']
          @Detail = params['Detail']
          @IpString = params['IpString']
          @Type = params['Type']
          @ProtocolType = params['ProtocolType']
          @IpVersion = params['IpVersion']
        end
      end

      # CreateAddressTemplate返回参数结构体
      class CreateAddressTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Status: 创建结果,0成功
        # @type Status: Integer
        # @param Uuid: 唯一Id
        # @type Uuid: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :Uuid, :RequestId

        def initialize(status=nil, uuid=nil, requestid=nil)
          @Status = status
          @Uuid = uuid
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @Uuid = params['Uuid']
          @RequestId = params['RequestId']
        end
      end

      # CreateAlertCenterIsolate请求参数结构体
      class CreateAlertCenterIsolateRequest < TencentCloud::Common::AbstractModel
        # @param HandleAssetList: 处置对象,资产列表
        # @type HandleAssetList: Array
        # @param HandleTime: 处置时间
        # 1  1天
        # 7   7天
        # -2 永久
        # @type HandleTime: Integer
        # @param AlertDirection: 当前日志方向： 0 出向 1 入向
        # @type AlertDirection: Integer
        # @param IsolateType: 隔离类型
        # 1 互联网入站
        # 2 互联网出站
        # 4 内网访问
        # @type IsolateType: Array
        # @param OmMode: 运维模式 1 IP白名单 2 身份认证  0 非运维模式
        # @type OmMode: Integer

        attr_accessor :HandleAssetList, :HandleTime, :AlertDirection, :IsolateType, :OmMode

        def initialize(handleassetlist=nil, handletime=nil, alertdirection=nil, isolatetype=nil, ommode=nil)
          @HandleAssetList = handleassetlist
          @HandleTime = handletime
          @AlertDirection = alertdirection
          @IsolateType = isolatetype
          @OmMode = ommode
        end

        def deserialize(params)
          @HandleAssetList = params['HandleAssetList']
          @HandleTime = params['HandleTime']
          @AlertDirection = params['AlertDirection']
          @IsolateType = params['IsolateType']
          @OmMode = params['OmMode']
        end
      end

      # CreateAlertCenterIsolate返回参数结构体
      class CreateAlertCenterIsolateResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 返回状态码：
        # 0 成功
        # 非0 失败
        # @type ReturnCode: Integer
        # @param ReturnMsg: 返回信息：
        # success 成功
        # 其他
        # @type ReturnMsg: String
        # @param Status: 处置状态码：
        # 0  处置成功
        # -1 通用错误，不用处理
        # -3 表示重复，需重新刷新列表
        # 其他
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :Status, :RequestId

        def initialize(returncode=nil, returnmsg=nil, status=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CreateAlertCenterOmit请求参数结构体
      class CreateAlertCenterOmitRequest < TencentCloud::Common::AbstractModel
        # @param HandleIdList: <p>要忽略的记录 ID 列表。TableType=AlertTable 时，使用 DescribeLogs（Index=rule_threatinfo）返回的 log_id；仅通过 HandleEventIdList 指定事件时传 [""]。TableType=InterceptionTable 时，使用 DescribeBlockList 返回的 Data[].UniqueId 或 TopData[].UniqueId。</p>
        # @type HandleIdList: Array
        # @param TableType: <p>必填的记录来源类型：AlertTable 表示告警中心，InterceptionTable 表示拦截列表。</p>
        # @type TableType: String
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param HandleEventIdList: <p>告警事件 ID 列表，可省略且仅用于 TableType=AlertTable。HandleEventIdList 与 HandleIdList 至少指定一种目标；仅按事件忽略时，HandleIdList 固定传 [""]。事件 ID 通过 DescribeCfwAlerts 获取，返回 alerts[].current_event_id 时使用该值，否则使用 alerts[].event_id。</p>
        # @type HandleEventIdList: Array

        attr_accessor :HandleIdList, :TableType, :CfwAiAgentOperationSource, :HandleEventIdList

        def initialize(handleidlist=nil, tabletype=nil, cfwaiagentoperationsource=nil, handleeventidlist=nil)
          @HandleIdList = handleidlist
          @TableType = tabletype
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @HandleEventIdList = handleeventidlist
        end

        def deserialize(params)
          @HandleIdList = params['HandleIdList']
          @TableType = params['TableType']
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @HandleEventIdList = params['HandleEventIdList']
        end
      end

      # CreateAlertCenterOmit返回参数结构体
      class CreateAlertCenterOmitResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 请求返回码，0 表示请求已执行；忽略结果见 Status。
        # @type ReturnCode: Integer
        # @param ReturnMsg: 与 ReturnCode 对应的结果信息，成功时为 success。
        # @type ReturnMsg: String
        # @param Status: 忽略处理状态，0 表示成功，非 0 表示未成功。
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :Status, :RequestId

        def initialize(returncode=nil, returnmsg=nil, status=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CreateAlertCenterRuleAsync请求参数结构体
      class CreateAlertCenterRuleAsyncRequest < TencentCloud::Common::AbstractModel
        # @param AlertDirection: <p>当前日志方向： 0 出向 1 入向</p>
        # @type AlertDirection: Integer
        # @param HandleDirection: <p>处置方向： 0出向 1入向 0,1出入向 3内网</p>
        # @type HandleDirection: String
        # @param HandleTime: <p>处置时间<br>1  1天<br>7   7天<br>-2 永久</p>
        # @type HandleTime: Integer
        # @param HandleType: <p>处置类型<br>当HandleIdList 不为空时：1封禁 2放通<br>当HandleIpList 不为空时：3放通 4封禁</p>
        # @type HandleType: Integer
        # @param AssetIdList: <p>隔离资产列表</p>
        # @type AssetIdList: Array
        # @param BlockDomain: <p>封禁域名-保留字段</p>
        # @type BlockDomain: String
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param HandleComment: <p>处置描述</p>
        # @type HandleComment: String
        # @param HandleEventIdList: <p>处置对象,事件ID列表，  IdLists,IpList,EventIdList三选一</p>
        # @type HandleEventIdList: Array
        # @param HandleIdList: <p>处置对象,ID列表，  IdLists,IpList,EventIdList三选一</p>
        # @type HandleIdList: Array
        # @param HandleIpList: <p>处置对象,IP列表，  IdLists,IpList,EventIdList三选一</p>
        # @type HandleIpList: Array
        # @param IgnoreReason: <p>放通原因:<br>0默认 1重复 2误报 3紧急放通</p>
        # @type IgnoreReason: Integer
        # @param IsolateType: <p>隔离类型 1 互联网入站 2 互联网出站 4 内网访问</p>
        # @type IsolateType: Array
        # @param TargetEventIdList: <p>处置HandleIpList，属于的告警事件ID</p>
        # @type TargetEventIdList: Array
        # @param WhiteIpList: <p>加白IP列表 隔离时放通的ip列表</p>
        # @type WhiteIpList: Array
        # @param ExcludeIdList: <p>排除列表</p>
        # @type ExcludeIdList: Array

        attr_accessor :AlertDirection, :HandleDirection, :HandleTime, :HandleType, :AssetIdList, :BlockDomain, :CfwAiAgentOperationSource, :HandleComment, :HandleEventIdList, :HandleIdList, :HandleIpList, :IgnoreReason, :IsolateType, :TargetEventIdList, :WhiteIpList, :ExcludeIdList

        def initialize(alertdirection=nil, handledirection=nil, handletime=nil, handletype=nil, assetidlist=nil, blockdomain=nil, cfwaiagentoperationsource=nil, handlecomment=nil, handleeventidlist=nil, handleidlist=nil, handleiplist=nil, ignorereason=nil, isolatetype=nil, targeteventidlist=nil, whiteiplist=nil, excludeidlist=nil)
          @AlertDirection = alertdirection
          @HandleDirection = handledirection
          @HandleTime = handletime
          @HandleType = handletype
          @AssetIdList = assetidlist
          @BlockDomain = blockdomain
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @HandleComment = handlecomment
          @HandleEventIdList = handleeventidlist
          @HandleIdList = handleidlist
          @HandleIpList = handleiplist
          @IgnoreReason = ignorereason
          @IsolateType = isolatetype
          @TargetEventIdList = targeteventidlist
          @WhiteIpList = whiteiplist
          @ExcludeIdList = excludeidlist
        end

        def deserialize(params)
          @AlertDirection = params['AlertDirection']
          @HandleDirection = params['HandleDirection']
          @HandleTime = params['HandleTime']
          @HandleType = params['HandleType']
          @AssetIdList = params['AssetIdList']
          @BlockDomain = params['BlockDomain']
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @HandleComment = params['HandleComment']
          @HandleEventIdList = params['HandleEventIdList']
          @HandleIdList = params['HandleIdList']
          @HandleIpList = params['HandleIpList']
          @IgnoreReason = params['IgnoreReason']
          @IsolateType = params['IsolateType']
          @TargetEventIdList = params['TargetEventIdList']
          @WhiteIpList = params['WhiteIpList']
          @ExcludeIdList = params['ExcludeIdList']
        end
      end

      # CreateAlertCenterRuleAsync返回参数结构体
      class CreateAlertCenterRuleAsyncResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: <p>返回状态码：<br>0 成功<br>非0 失败</p>
        # @type ReturnCode: Integer
        # @param ReturnMsg: <p>返回信息：<br>success 成功<br>其他</p>
        # @type ReturnMsg: String
        # @param Status: <p>处置状态码：0  处置成功 1处置中  -1 通用错误，不用处理-3 表示重复，需重新刷新列表其他</p>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :Status, :RequestId

        def initialize(returncode=nil, returnmsg=nil, status=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CreateAlertCenterRule请求参数结构体
      class CreateAlertCenterRuleRequest < TencentCloud::Common::AbstractModel
        # @param HandleTime: 处置时间
        # 1  1天
        # 7   7天
        # -2 永久
        # @type HandleTime: Integer
        # @param HandleType: 处置类型
        # 当HandleIdList 不为空时：1封禁 2放通
        # 当HandleIpList 不为空时：3放通 4封禁
        # @type HandleType: Integer
        # @param AlertDirection: 当前日志方向： 0 出向 1 入向
        # @type AlertDirection: Integer
        # @param HandleDirection: 处置方向： 0出向 1入向 0,1出入向 3内网
        # @type HandleDirection: String
        # @param HandleIdList: 处置对象,ID列表，  IdLists和IpList二选一
        # @type HandleIdList: Array
        # @param HandleIpList: 处置对象,IP列表，  IdLists和IpList二选一
        # @type HandleIpList: Array
        # @param HandleComment: 处置描述
        # @type HandleComment: String
        # @param IgnoreReason: 放通原因:
        # 0默认 1重复 2误报 3紧急放通
        # @type IgnoreReason: Integer
        # @param BlockDomain: 封禁域名-保留字段
        # @type BlockDomain: String

        attr_accessor :HandleTime, :HandleType, :AlertDirection, :HandleDirection, :HandleIdList, :HandleIpList, :HandleComment, :IgnoreReason, :BlockDomain

        def initialize(handletime=nil, handletype=nil, alertdirection=nil, handledirection=nil, handleidlist=nil, handleiplist=nil, handlecomment=nil, ignorereason=nil, blockdomain=nil)
          @HandleTime = handletime
          @HandleType = handletype
          @AlertDirection = alertdirection
          @HandleDirection = handledirection
          @HandleIdList = handleidlist
          @HandleIpList = handleiplist
          @HandleComment = handlecomment
          @IgnoreReason = ignorereason
          @BlockDomain = blockdomain
        end

        def deserialize(params)
          @HandleTime = params['HandleTime']
          @HandleType = params['HandleType']
          @AlertDirection = params['AlertDirection']
          @HandleDirection = params['HandleDirection']
          @HandleIdList = params['HandleIdList']
          @HandleIpList = params['HandleIpList']
          @HandleComment = params['HandleComment']
          @IgnoreReason = params['IgnoreReason']
          @BlockDomain = params['BlockDomain']
        end
      end

      # CreateAlertCenterRule返回参数结构体
      class CreateAlertCenterRuleResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 返回状态码：
        # 0 成功
        # 非0 失败
        # @type ReturnCode: Integer
        # @param ReturnMsg: 返回信息：
        # success 成功
        # 其他
        # @type ReturnMsg: String
        # @param Status: 处置状态码：
        # 0  处置成功
        # -1 通用错误，不用处理
        # -3 表示重复，需重新刷新列表
        # 其他
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :Status, :RequestId

        def initialize(returncode=nil, returnmsg=nil, status=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CreateBlockIgnoreRuleList请求参数结构体
      class CreateBlockIgnoreRuleListRequest < TencentCloud::Common::AbstractModel
        # @param Rules: 规则列表
        # @type Rules: Array
        # @param RuleType: 规则类型，1封禁，2放通，不支持域名封禁
        # @type RuleType: Integer
        # @param CoverDuplicate: 是否覆盖重复数据，1覆盖，非1不覆盖，跳过重复数据
        # @type CoverDuplicate: Integer

        attr_accessor :Rules, :RuleType, :CoverDuplicate

        def initialize(rules=nil, ruletype=nil, coverduplicate=nil)
          @Rules = rules
          @RuleType = ruletype
          @CoverDuplicate = coverduplicate
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              intrusiondefenserule_tmp = IntrusionDefenseRule.new
              intrusiondefenserule_tmp.deserialize(i)
              @Rules << intrusiondefenserule_tmp
            end
          end
          @RuleType = params['RuleType']
          @CoverDuplicate = params['CoverDuplicate']
        end
      end

      # CreateBlockIgnoreRuleList返回参数结构体
      class CreateBlockIgnoreRuleListResponse < TencentCloud::Common::AbstractModel
        # @param List: 成功返回
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :List, :RequestId

        def initialize(list=nil, requestid=nil)
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              ioclistdata_tmp = IocListData.new
              ioclistdata_tmp.deserialize(i)
              @List << ioclistdata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateBlockIgnoreRuleNew请求参数结构体
      class CreateBlockIgnoreRuleNewRequest < TencentCloud::Common::AbstractModel
        # @param RuleType: 规则类型：1 IP 封禁，2 IP 放通，3 域名放通，4 情报放通，5 资产放通，6 自定义放通。
        # @type RuleType: Integer
        # @param Rules: 待新增规则列表；可为空，空数组返回成功且不新增规则。
        # @type Rules: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param CoverDuplicate: 互斥列表冲突处理，仅 RuleType=1 或 2 生效。0 表示保留已有互斥规则并跳过冲突新增项；1 表示保留新增项并删除同 IP、同方向的互斥规则；省略时不处理互斥冲突。填写本字段时，同一请求内相同 Ioc 会合并为一项，DirectionList 按输入顺序合并，时间和备注采用首次出现项的值。已有同类型、同 Ioc 规则的方向会与本次方向合并，其它字段按本次请求更新。
        # @type CoverDuplicate: Integer

        attr_accessor :RuleType, :Rules, :CfwAiAgentOperationSource, :CoverDuplicate

        def initialize(ruletype=nil, rules=nil, cfwaiagentoperationsource=nil, coverduplicate=nil)
          @RuleType = ruletype
          @Rules = rules
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @CoverDuplicate = coverduplicate
        end

        def deserialize(params)
          @RuleType = params['RuleType']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              banandallowrule_tmp = BanAndAllowRule.new
              banandallowrule_tmp.deserialize(i)
              @Rules << banandallowrule_tmp
            end
          end
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @CoverDuplicate = params['CoverDuplicate']
        end
      end

      # CreateBlockIgnoreRuleNew返回参数结构体
      class CreateBlockIgnoreRuleNewResponse < TencentCloud::Common::AbstractModel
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

      # CreateChooseVpcs请求参数结构体
      class CreateChooseVpcsRequest < TencentCloud::Common::AbstractModel
        # @param VpcList: vpc列表
        # @type VpcList: Array
        # @param AllZoneList: zone列表
        # @type AllZoneList: Array

        attr_accessor :VpcList, :AllZoneList

        def initialize(vpclist=nil, allzonelist=nil)
          @VpcList = vpclist
          @AllZoneList = allzonelist
        end

        def deserialize(params)
          @VpcList = params['VpcList']
          unless params['AllZoneList'].nil?
            @AllZoneList = []
            params['AllZoneList'].each do |i|
              vpczonedata_tmp = VpcZoneData.new
              vpczonedata_tmp.deserialize(i)
              @AllZoneList << vpczonedata_tmp
            end
          end
        end
      end

      # CreateChooseVpcs返回参数结构体
      class CreateChooseVpcsResponse < TencentCloud::Common::AbstractModel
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

      # CreateDatabaseWhiteListRules请求参数结构体
      class CreateDatabaseWhiteListRulesRequest < TencentCloud::Common::AbstractModel
        # @param DatabaseWhiteListRuleData: 创建白名单数据
        # @type DatabaseWhiteListRuleData: Array

        attr_accessor :DatabaseWhiteListRuleData

        def initialize(databasewhitelistruledata=nil)
          @DatabaseWhiteListRuleData = databasewhitelistruledata
        end

        def deserialize(params)
          unless params['DatabaseWhiteListRuleData'].nil?
            @DatabaseWhiteListRuleData = []
            params['DatabaseWhiteListRuleData'].each do |i|
              databasewhitelistruledata_tmp = DatabaseWhiteListRuleData.new
              databasewhitelistruledata_tmp.deserialize(i)
              @DatabaseWhiteListRuleData << databasewhitelistruledata_tmp
            end
          end
        end
      end

      # CreateDatabaseWhiteListRules返回参数结构体
      class CreateDatabaseWhiteListRulesResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值，0:添加成功，非0：添加失败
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

      # CreateNatFwDnatRule请求参数结构体
      class CreateNatFwDnatRuleRequest < TencentCloud::Common::AbstractModel
        # @param Mode: <p>0：cfw新增模式，1：cfw接入模式。</p>
        # @type Mode: Integer
        # @param CfwInstance: <p>防火墙实例id，该字段必须传递。</p>
        # @type CfwInstance: String
        # @param DnatRules: <p>添加或删除操作的Dnat规则列表。</p>
        # @type DnatRules: Array

        attr_accessor :Mode, :CfwInstance, :DnatRules

        def initialize(mode=nil, cfwinstance=nil, dnatrules=nil)
          @Mode = mode
          @CfwInstance = cfwinstance
          @DnatRules = dnatrules
        end

        def deserialize(params)
          @Mode = params['Mode']
          @CfwInstance = params['CfwInstance']
          unless params['DnatRules'].nil?
            @DnatRules = []
            params['DnatRules'].each do |i|
              cfwnatdnatrule_tmp = CfwNatDnatRule.new
              cfwnatdnatrule_tmp.deserialize(i)
              @DnatRules << cfwnatdnatrule_tmp
            end
          end
        end
      end

      # CreateNatFwDnatRule返回参数结构体
      class CreateNatFwDnatRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateNatFwInstance请求参数结构体
      class CreateNatFwInstanceRequest < TencentCloud::Common::AbstractModel
        # @param Mode: <p>模式 1：接入模式；0：新增模式</p>
        # @type Mode: Integer
        # @param Name: <p>防火墙实例名称</p>
        # @type Name: String
        # @param Width: <p>带宽，单位：Mbps</p>
        # @type Width: Integer
        # @param CrossAZone: <p>异地灾备 1：使用异地灾备；0：不使用异地灾备；为空则默认不使用异地灾备</p>
        # @type CrossAZone: Integer
        # @param FwCidrInfo: <p>指定防火墙使用网段信息</p>
        # @type FwCidrInfo: :class:`Tencentcloud::Cfw.v20190904.models.FwCidrInfo`
        # @param NatGwList: <p>接入模式接入的nat网关列表，其中NewModeItems和NatgwList至少传递一种。</p>
        # @type NatGwList: Array
        # @param NewModeItems: <p>新增模式传递参数，其中NewModeItems和NatgwList至少传递一种。</p>
        # @type NewModeItems: :class:`Tencentcloud::Cfw.v20190904.models.NewModeItems`
        # @param Zone: <p>主可用区，为空则选择默认可用区</p>
        # @type Zone: String
        # @param ZoneBak: <p>备可用区，为空则选择默认可用区</p>
        # @type ZoneBak: String

        attr_accessor :Mode, :Name, :Width, :CrossAZone, :FwCidrInfo, :NatGwList, :NewModeItems, :Zone, :ZoneBak

        def initialize(mode=nil, name=nil, width=nil, crossazone=nil, fwcidrinfo=nil, natgwlist=nil, newmodeitems=nil, zone=nil, zonebak=nil)
          @Mode = mode
          @Name = name
          @Width = width
          @CrossAZone = crossazone
          @FwCidrInfo = fwcidrinfo
          @NatGwList = natgwlist
          @NewModeItems = newmodeitems
          @Zone = zone
          @ZoneBak = zonebak
        end

        def deserialize(params)
          @Mode = params['Mode']
          @Name = params['Name']
          @Width = params['Width']
          @CrossAZone = params['CrossAZone']
          unless params['FwCidrInfo'].nil?
            @FwCidrInfo = FwCidrInfo.new
            @FwCidrInfo.deserialize(params['FwCidrInfo'])
          end
          @NatGwList = params['NatGwList']
          unless params['NewModeItems'].nil?
            @NewModeItems = NewModeItems.new
            @NewModeItems.deserialize(params['NewModeItems'])
          end
          @Zone = params['Zone']
          @ZoneBak = params['ZoneBak']
        end
      end

      # CreateNatFwInstance返回参数结构体
      class CreateNatFwInstanceResponse < TencentCloud::Common::AbstractModel
        # @param CfwInsId: <p>防火墙实例id</p>
        # @type CfwInsId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CfwInsId, :RequestId

        def initialize(cfwinsid=nil, requestid=nil)
          @CfwInsId = cfwinsid
          @RequestId = requestid
        end

        def deserialize(params)
          @CfwInsId = params['CfwInsId']
          @RequestId = params['RequestId']
        end
      end

      # CreateNatFwInstanceWithDomain请求参数结构体
      class CreateNatFwInstanceWithDomainRequest < TencentCloud::Common::AbstractModel
        # @param Mode: <p>模式 1：接入模式；0：新增模式</p>
        # @type Mode: Integer
        # @param Name: <p>防火墙实例名称</p>
        # @type Name: String
        # @param Width: <p>带宽，单位：Mbps</p>
        # @type Width: Integer
        # @param CrossAZone: <p>异地灾备 1：使用异地灾备；0：不使用异地灾备；为空则默认不使用异地灾备</p>
        # @type CrossAZone: Integer
        # @param Domain: <p>如果要创建域名则必填</p>
        # @type Domain: String
        # @param FwCidrInfo: <p>指定防火墙使用网段信息</p>
        # @type FwCidrInfo: :class:`Tencentcloud::Cfw.v20190904.models.FwCidrInfo`
        # @param IsCreateDomain: <p>0不创建域名,1创建域名</p>
        # @type IsCreateDomain: Integer
        # @param NatGwList: <p>接入模式接入的nat网关列表，其中NewModeItems和NatgwList至少传递一种。</p>
        # @type NatGwList: Array
        # @param NewModeItems: <p>新增模式传递参数，其中NewModeItems和NatgwList至少传递一种。</p>
        # @type NewModeItems: :class:`Tencentcloud::Cfw.v20190904.models.NewModeItems`
        # @param Zone: <p>主可用区，为空则选择默认可用区</p>
        # @type Zone: String
        # @param ZoneBak: <p>备可用区，为空则选择默认可用区</p>
        # @type ZoneBak: String

        attr_accessor :Mode, :Name, :Width, :CrossAZone, :Domain, :FwCidrInfo, :IsCreateDomain, :NatGwList, :NewModeItems, :Zone, :ZoneBak

        def initialize(mode=nil, name=nil, width=nil, crossazone=nil, domain=nil, fwcidrinfo=nil, iscreatedomain=nil, natgwlist=nil, newmodeitems=nil, zone=nil, zonebak=nil)
          @Mode = mode
          @Name = name
          @Width = width
          @CrossAZone = crossazone
          @Domain = domain
          @FwCidrInfo = fwcidrinfo
          @IsCreateDomain = iscreatedomain
          @NatGwList = natgwlist
          @NewModeItems = newmodeitems
          @Zone = zone
          @ZoneBak = zonebak
        end

        def deserialize(params)
          @Mode = params['Mode']
          @Name = params['Name']
          @Width = params['Width']
          @CrossAZone = params['CrossAZone']
          @Domain = params['Domain']
          unless params['FwCidrInfo'].nil?
            @FwCidrInfo = FwCidrInfo.new
            @FwCidrInfo.deserialize(params['FwCidrInfo'])
          end
          @IsCreateDomain = params['IsCreateDomain']
          @NatGwList = params['NatGwList']
          unless params['NewModeItems'].nil?
            @NewModeItems = NewModeItems.new
            @NewModeItems.deserialize(params['NewModeItems'])
          end
          @Zone = params['Zone']
          @ZoneBak = params['ZoneBak']
        end
      end

      # CreateNatFwInstanceWithDomain返回参数结构体
      class CreateNatFwInstanceWithDomainResponse < TencentCloud::Common::AbstractModel
        # @param CfwInsId: <p>nat实例信息</p>
        # @type CfwInsId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CfwInsId, :RequestId

        def initialize(cfwinsid=nil, requestid=nil)
          @CfwInsId = cfwinsid
          @RequestId = requestid
        end

        def deserialize(params)
          @CfwInsId = params['CfwInsId']
          @RequestId = params['RequestId']
        end
      end

      # NAT 访问控制规则参数结构。新增和修改使用相同的字段解析；字段组合按 Direction、源和目的类型与内容、Protocol、Port、ParamTemplateId、RuleAction 和 Scope 校验。
      class CreateNatRuleItem < TencentCloud::Common::AbstractModel
        # @param Direction: <p>规则方向，JSON 整数：0 表示出站，1 表示入站；其他值被拒绝。方向决定可用的源和目的类型及协议组合。</p>
        # @type Direction: Integer
        # @param OrderIndex: <p>规则顺序。使用 -1 追加到当前方向末尾，使用正序号在对应位置插入并顺延后续规则；0 按 1 处理，其他负数及超范围值不应使用。批量新增时按 Rules 顺序依次处理。</p>
        # @type OrderIndex: Integer
        # @param Port: <p>目的端口字符串。支持逗号分隔的单端口或以斜杠分隔的起止范围，例如 80、80,443、80/443；-1/-1 表示全部端口。单端口必须是大于 0 的整数；范围只要求两个端点均为整数且起点不大于终点。Protocol 归一化为 ICMP 时忽略该字段并保存为空字符串；FTP 只接受单端口，不接受逗号列表或斜杠范围。</p>
        # @type Port: String
        # @param Protocol: <p>协议，大小写不敏感并归一化为大写。四层值为 TCP、UDP、ICMP、ICMPV6、ANY；应用层值为 HTTP、HTTPS、HTTP/HTTPS、TLS/SSL、SMTP、SMTPS、SMTP/SMTPS、FTP、DNS，其中 domain、tls、ssl 也归一化为 TLS/SSL；ANY 表示不限定协议，不表示省略 Protocol；它同时可按四层协议和应用协议解析。入站仅允许 ANY、TCP、UDP；domain 目的及解析为域名模板的 template 目的接受上述应用层协议及 ANY，但不接受 FTP；dnsparse 和 domainiptwoverify 目的仅允许 TCP 或 UDP；其他目的不接受 FTP 和 ANY 之外的应用层协议。Protocol=DNS 且目的不是域名模板或单独的 * 时，目的列表只能包含域名，不能包含 IP。</p>
        # @type Protocol: String
        # @param RuleAction: <p>流量处理方式，大小写不敏感：accept 表示放行，drop 表示拒绝，log 表示观察；isolateinaccept 表示放行访问隔离资产的白名单流量，isolateindrop 表示阻断访问隔离资产的其它流量，isolateoutaccept 表示放行隔离资产访问白名单目标，isolateoutdrop 表示阻断隔离资产访问其它目标。</p>
        # @type RuleAction: String
        # @param SourceContent: <p>访问源内容，格式由 SourceType 和 Direction 决定。net/ip 使用合法 IP 或 CIDR 的逗号列表，最多 10 项；location 使用地域 code，空字符串表示全部地域；vendor 使用 tencent、aliyun、aws、huawei、azure 或 all，可用逗号分隔；template 使用地址模板 ID；instance 使用资产实例 ID；group 使用资源组 ID；tag 使用 JSON 字符串 {"Key":"标签键","Value":"标签值"}，Key 和 Value 大小写固定。</p>
        # @type SourceContent: String
        # @param SourceType: <p>访问源类型，大小写不敏感。net、ip 均表示 IP/CIDR，template 表示地址模板，instance 表示资产实例，group 表示资产分组，tag 表示资源标签，location 表示地域，vendor 表示云厂商。入站支持 net、ip、template、location、vendor；出站支持 net、ip、template、instance、group、tag。</p>
        # @type SourceType: String
        # @param TargetContent: <p>访问目的内容，格式由 TargetType 和 Direction 决定。net/ip 使用合法 IP 或 CIDR 的逗号列表；domain 使用合法域名或 IP 的逗号列表，也接受单独的 *，泛域名最多 5 级，段内通配域名要求当前环境支持对应能力；dnsparse 使用单个精确域名、最多 5 级的标准泛域名或相应域名模板，不接受单独的 *、段内通配域名、IP 或逗号列表；domainiptwoverify 使用单个精确域名或不含通配符的相应域名模板，不接受单独的 *、任何通配域名、IP 或逗号列表；location 使用地域 code，空字符串表示全部地域；vendor 使用 tencent、aliyun、aws、huawei、azure 或 all，可用逗号分隔；template 使用地址模板 ID；instance 使用资产实例 ID；group 使用资源组 ID；tag 使用 JSON 字符串 {"Key":"标签键","Value":"标签值"}，Key 和 Value 大小写固定。规范化后的目的内容最长 1023 字节；IP 或 domain 目的最多包含 10 项。</p>
        # @type TargetContent: String
        # @param TargetType: <p>访问目的类型，大小写不敏感。net、ip 均表示 IP/CIDR，template 表示地址模板，instance 表示资产实例，group 表示资产分组，tag 表示资源标签，location 表示地域，vendor 表示云厂商，domain 表示 FQDN 匹配（内容也可传 IP 或 *），dnsparse 表示宽松匹配：Host/SNI 与域名匹配，或目的 IP 属于该域名当前 DNS 解析结果，满足任一条件即命中；domainiptwoverify 表示严格匹配：上述两个条件必须同时满足。入站支持 net、ip、template、instance、group、tag；出站支持 net、ip、template、domain、dnsparse、domainiptwoverify、location、vendor。template 按模板实际类型处理，入站不接受域名模板；部分域名模式要求当前环境支持对应能力。</p>
        # @type TargetType: String
        # @param Description: <p>规则描述，不超过 100 个字符。新增时按请求值保存；修改时完整替换，不继承旧值。</p>
        # @type Description: String
        # @param Enable: <p>规则状态。字符串 true 表示启用，false 表示禁用，大小写不敏感。省略或传空字符串时读取当前账号的访问控制规则默认状态；配置不存在或无法解析时默认为启用。</p>
        # @type Enable: String
        # @param InternalUuid: <p>覆盖导入规则标识。仅 From=batch_import_cover 接受正整数值；其它新增方式和修改请求忽略该字段。</p>
        # @type InternalUuid: Integer
        # @param ParamTemplateId: <p>端口协议模板 ID，可通过 DescribeAddressTemplateList 接口（TemplateType 传 6）查询返回的 Data[].TemplateId 获取，或在云防火墙控制台参数模板页查看。省略或传空字符串时使用 Protocol 和 Port；非空时必须指向当前账号已有的模板，模板条目须满足协议与目的类型的联动限制。使用模板时，Protocol 仍须有效；Protocol 不是 ICMP 时，Port 也须有效，但二者不要求固定为 ANY 和 -1/-1。</p>
        # @type ParamTemplateId: String
        # @param Scope: <p>规则生效范围，值中不能含空白字符。ALL 表示全部 NAT 实例；地域 ID（如 ap-guangzhou）表示地域范围；cfwnat- 或 nat- 开头的实例 ID 表示实例范围。非空值必须是已知地域或当前账号已有的 NAT 实例。省略或传空字符串时，有请求 Region 则使用 Region，否则归一化为 ALL。</p>
        # @type Scope: String
        # @param Uuid: <p>规则 ID。普通新增、insert_rule 和 batch_import 忽略该字段；batch_import_cover 可使用正整数 ID。修改时必须提供当前账号已有且可修改的正整数 ID，并以请求中的完整字段替换该规则，同时保留并返回同一 Uuid；省略、0 或负值无法定位修改目标。</p>
        # @type Uuid: Integer

        attr_accessor :Direction, :OrderIndex, :Port, :Protocol, :RuleAction, :SourceContent, :SourceType, :TargetContent, :TargetType, :Description, :Enable, :InternalUuid, :ParamTemplateId, :Scope, :Uuid

        def initialize(direction=nil, orderindex=nil, port=nil, protocol=nil, ruleaction=nil, sourcecontent=nil, sourcetype=nil, targetcontent=nil, targettype=nil, description=nil, enable=nil, internaluuid=nil, paramtemplateid=nil, scope=nil, uuid=nil)
          @Direction = direction
          @OrderIndex = orderindex
          @Port = port
          @Protocol = protocol
          @RuleAction = ruleaction
          @SourceContent = sourcecontent
          @SourceType = sourcetype
          @TargetContent = targetcontent
          @TargetType = targettype
          @Description = description
          @Enable = enable
          @InternalUuid = internaluuid
          @ParamTemplateId = paramtemplateid
          @Scope = scope
          @Uuid = uuid
        end

        def deserialize(params)
          @Direction = params['Direction']
          @OrderIndex = params['OrderIndex']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @RuleAction = params['RuleAction']
          @SourceContent = params['SourceContent']
          @SourceType = params['SourceType']
          @TargetContent = params['TargetContent']
          @TargetType = params['TargetType']
          @Description = params['Description']
          @Enable = params['Enable']
          @InternalUuid = params['InternalUuid']
          @ParamTemplateId = params['ParamTemplateId']
          @Scope = params['Scope']
          @Uuid = params['Uuid']
        end
      end

      # 互联网边界访问控制规则的完整内容，供新增和修改共用。新增时缺省值按各字段说明处理；修改时完整替换可写内容，省略的可写字段不继承旧值，系统管理字段不受影响。
      class CreateRuleItem < TencentCloud::Common::AbstractModel
        # @param Direction: <p>规则方向：1 表示入站，0 表示出站；其它整数或省略会校验失败。方向还决定 SourceType、TargetType、Scope 与 Protocol 的可用组合。</p>
        # @type Direction: Integer
        # @param OrderIndex: <p>规则顺序。不传默认为-1，传 -1 时追加到当前方向末尾；正序号表示在对应位置插入并顺延后续规则；0 按 1 处理，其他负数及超范围值不应使用。新增请求包含多条规则时，Direction 必须相同；追加时全部传 -1，插入时按请求顺序传连续递增的正序号。修改请求只接受一条规则。</p>
        # @type OrderIndex: Integer
        # @param Port: <p>目的端口。Protocol 为 ICMP 时忽略本字段并置为空字符串；其它协议必须提供可解析字符串，可按逗号分隔填写正整数单端口或“起始/结束”范围，起始值不得大于结束值，-1/-1 表示全部端口。FTP 只接受单个正整数。domain 或域名模板目的在 side 或 all 范围下仅接受 -1/-1 或 0/65535。</p>
        # @type Port: String
        # @param Protocol: <p>协议，解析不区分大小写。四层值 TCP、UDP、ICMP、ICMPV6、ANY 归一化为大写；应用层值 HTTP、HTTPS、HTTP/HTTPS、SMTP、SMTPS、SMTP/SMTPS、FTP、DNS、TLS/SSL 及别名 domain、TLS、SSL 归一化为对应标准值。ANY 表示不限定协议，不表示省略 Protocol；它同时属于可解析的四层协议和应用协议，domain、TLS、SSL 均归一化为 TLS/SSL。domain 或域名模板目的接受上述应用层协议及 ANY，但不接受 FTP 和其它四层协议；dnsparse、domainiptwoverify 仅接受 TCP 或 UDP 且仅支持 serial；其它目的在公有云环境不接受 FTP、ANY 之外的应用层协议。side 或 all 范围下，入站仅接受 TCP，出站仅接受 TCP、HTTP/HTTPS 或 TLS/SSL。DNS 用于非 domain 目的且目的不是 * 时，目的内容还必须是非 IP 的合法域名规则列表。使用协议端口模板时，模板中的每组协议和端口也执行这些联动校验。</p>
        # @type Protocol: String
        # @param RuleAction: <p>流量处理动作，解析不区分大小写。accept 表示放行，drop 表示拒绝，log 表示观察；isolateinaccept 表示放行访问隔离资产的白名单流量，isolateindrop 表示阻断访问隔离资产的其它流量，isolateoutaccept 表示放行隔离资产访问白名单目标，isolateoutdrop 表示阻断隔离资产访问其它目标。drop 及其拒绝别名还会校验当前账号是否具备互联网边界阻断能力。</p>
        # @type RuleAction: String
        # @param SourceContent: <p>访问源内容。ip 或 net 使用合法 IP/CIDR 列表，普通列表最多 10 项；template 使用当前账号可解析的地址模板标识；Direction=0 时，instance、group、tag 使用相应资源标识，其中 instance 必须能解析到公网 IP，tag 必须存在且格式为 {&quot;Key&quot;:&quot;标签键&quot;,&quot;Value&quot;:&quot;标签值&quot;}；Direction=1 时，location 使用地域 code CSV 并须通过当前账号的新地域规则能力校验，vendor 使用 tencent、aliyun、aws、huawei、azure 或 all 的 CSV。location、vendor 保存时会转换为地域或厂商匹配信息。</p>
        # @type SourceContent: String
        # @param SourceType: <p>访问源类型，解析不区分大小写。net、ip 均表示 IP/CIDR，template 表示地址模板，instance 表示资产实例，group 表示资产分组，tag 表示资源标签，location 表示地域，vendor 表示云厂商。Direction=1 接受 ip、net、template、location、vendor；Direction=0 接受 ip、net、template、instance、group、tag。ip 与 net 按同一类型处理。</p>
        # @type SourceType: String
        # @param TargetContent: <p>访问目的内容。ip 或 net 使用合法 IP/CIDR 列表；domain 使用合法的 IP、普通域名或通配域名列表，也接受单独的 *；普通列表最多 10 项，通配域名最多 5 级。domain 配合 DNS 协议时不接受 IP。dnsparse 使用单个合法域名、泛域名或当前账号可解析的 mb_ 域名模板，domainiptwoverify 使用单个不含通配符的合法域名或此类模板；两者均不接受单独的 *、IP、逗号列表或段内通配域名。串行 domain 段内通配和 domainiptwoverify 模板要求当前环境支持对应能力。template 使用当前账号可解析的地址模板标识；Direction=1 时，instance、group、tag 使用相应资源标识，其中 instance 必须能解析到公网 IP，tag 必须存在且格式为 {&quot;Key&quot;:&quot;标签键&quot;,&quot;Value&quot;:&quot;标签值&quot;}；Direction=0 时，location 使用地域 code CSV，vendor 使用 tencent、aliyun、aws、huawei、azure 或 all 的 CSV。规范化后的内容最长 1023。</p>
        # @type TargetContent: String
        # @param TargetType: <p>访问目的类型，解析不区分大小写。net、ip 均表示 IP/CIDR，template 表示地址模板，instance 表示资产实例，group 表示资产分组，tag 表示资源标签，location 表示地域，vendor 表示云厂商，domain 表示 FQDN 匹配（内容也可传 IP 或 *），dnsparse 表示宽松匹配：Host/SNI 与域名匹配，或目的 IP 属于该域名当前 DNS 解析结果，满足任一条件即命中；domainiptwoverify 表示严格匹配：上述两个条件必须同时满足。Direction=1 接受 ip、net、template、domain、instance、group、tag；Direction=0 接受 ip、net、template、domain、dnsparse、domainiptwoverify、location、vendor。</p>
        # @type TargetType: String
        # @param Description: <p>规则描述，不超过 100 个字符。新增时按请求值保存；修改时完整替换，不继承旧值。</p>
        # @type Description: String
        # @param Enable: <p>启用状态。非空值不区分大小写接受字符串 true 或 false，并归一化为启用或停用；省略或传空字符串时读取当前账号的访问控制默认启用配置，该配置不可用时默认启用。替换现有规则时不继承旧值。</p>
        # @type Enable: String
        # @param LogId: <p>关联告警或来源事件 ID。新增时省略或传空字符串表示不关联；修改时应将 DescribeCfwRules 返回的 rules[].log_id 原样传入，未返回时省略或传空字符串。替换时不会自动继承旧值；From=batch_import_cover 时，非空值还会作为覆盖导入后规则的字符串标识复用。</p>
        # @type LogId: String
        # @param ParamTemplateId: <p>协议端口模板 ID。省略或传空字符串表示不使用模板；非空时必须指向当前账号已有且内容格式为“协议:端口”的模板，否则请求失败。模板中的协议和端口须满足 Direction、TargetType 与 Scope 的联动限制。Protocol 和 Port 仍须符合各自字段规则，但不要求固定填写 ANY、-1/-1 或 serial。</p>
        # @type ParamTemplateId: String
        # @param RuleSource: <p>规则来源：0 表示普通规则，2 表示隔离资产出向访问规则。新增时可以省略，省略按 0 处理；显式传值及修改时仅接受 0 或 2，修改时应传入原规则值。</p>
        # @type RuleSource: Integer
        # @param Scope: <p>生效范围，必填，解析不区分大小写：serial 表示仅互联网边界串行防火墙，side 表示仅互联网边界旁路防火墙，all 表示同时作用于串行和旁路防火墙；省略、空字符串或其它值会校验失败。国际站环境会将有效输入统一归一化为 serial。协议、端口、目的类型及协议端口模板的联动限制见 Protocol、Port 和 ParamTemplateId。</p>
        # @type Scope: String
        # @param Uuid: <p>规则数值 ID。普通新增、指定位置新增和批量导入会忽略该字段；From=batch_import_cover 时可使用正整数 ID；修改时必须提供当前账号已有且可修改的正整数 ID，用于定位并完整替换原规则，省略、非正整数或不存在的 ID 会导致请求失败。</p>
        # @type Uuid: Integer

        attr_accessor :Direction, :OrderIndex, :Port, :Protocol, :RuleAction, :SourceContent, :SourceType, :TargetContent, :TargetType, :Description, :Enable, :LogId, :ParamTemplateId, :RuleSource, :Scope, :Uuid

        def initialize(direction=nil, orderindex=nil, port=nil, protocol=nil, ruleaction=nil, sourcecontent=nil, sourcetype=nil, targetcontent=nil, targettype=nil, description=nil, enable=nil, logid=nil, paramtemplateid=nil, rulesource=nil, scope=nil, uuid=nil)
          @Direction = direction
          @OrderIndex = orderindex
          @Port = port
          @Protocol = protocol
          @RuleAction = ruleaction
          @SourceContent = sourcecontent
          @SourceType = sourcetype
          @TargetContent = targetcontent
          @TargetType = targettype
          @Description = description
          @Enable = enable
          @LogId = logid
          @ParamTemplateId = paramtemplateid
          @RuleSource = rulesource
          @Scope = scope
          @Uuid = uuid
        end

        def deserialize(params)
          @Direction = params['Direction']
          @OrderIndex = params['OrderIndex']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @RuleAction = params['RuleAction']
          @SourceContent = params['SourceContent']
          @SourceType = params['SourceType']
          @TargetContent = params['TargetContent']
          @TargetType = params['TargetType']
          @Description = params['Description']
          @Enable = params['Enable']
          @LogId = params['LogId']
          @ParamTemplateId = params['ParamTemplateId']
          @RuleSource = params['RuleSource']
          @Scope = params['Scope']
          @Uuid = params['Uuid']
        end
      end

      # CreateSecurityGroupRules请求参数结构体
      class CreateSecurityGroupRulesRequest < TencentCloud::Common::AbstractModel
        # @param Data: 添加的企业安全组规则数据
        # @type Data: Array
        # @param Direction: 方向，0：出站，1：入站，默认1
        # @type Direction: Integer
        # @param Type: 0：后插，1：前插，2：中插，默认0
        # @type Type: Integer
        # @param Enable: 添加后是否启用规则，0：不启用，1：启用，默认1
        # @type Enable: Integer

        attr_accessor :Data, :Direction, :Type, :Enable

        def initialize(data=nil, direction=nil, type=nil, enable=nil)
          @Data = data
          @Direction = direction
          @Type = type
          @Enable = enable
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              securitygrouplistdata_tmp = SecurityGroupListData.new
              securitygrouplistdata_tmp.deserialize(i)
              @Data << securitygrouplistdata_tmp
            end
          end
          @Direction = params['Direction']
          @Type = params['Type']
          @Enable = params['Enable']
        end
      end

      # CreateSecurityGroupRules返回参数结构体
      class CreateSecurityGroupRulesResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值，0：添加成功，非0：添加失败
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

      # CreateVpcFwGroup请求参数结构体
      class CreateVpcFwGroupRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>VPC防火墙(组)名称</p>
        # @type Name: String
        # @param Mode: <p>模式 1：CCN云联网模式；0：私有网络模式 2: sase 模式 3：ccn 高级模式 4: 私有网络(跨租户单边模式)</p>
        # @type Mode: Integer
        # @param VpcFwInstances: <p>防火墙(组)下的防火墙实例列表</p>
        # @type VpcFwInstances: Array
        # @param SwitchMode: <p>防火墙实例的开关模式<br>1: 单点互通<br>2: 多点互通<br>3: 全互通<br>4: 自定义路由</p>
        # @type SwitchMode: Integer
        # @param FwVpcCidr: <p>auto 自动选择防火墙网段<br>10.10.10.0/24 用户输入的防火墙网段</p>
        # @type FwVpcCidr: String
        # @param CcnId: <p>云联网id ，适用于云联网模式</p>
        # @type CcnId: String
        # @param FwCidrInfo: <p>指定防火墙使用网段信息</p>
        # @type FwCidrInfo: :class:`Tencentcloud::Cfw.v20190904.models.FwCidrInfo`
        # @param CrossUserMode: <p>跨租户管理员模式  1管理员 2多账号</p>
        # @type CrossUserMode: String

        attr_accessor :Name, :Mode, :VpcFwInstances, :SwitchMode, :FwVpcCidr, :CcnId, :FwCidrInfo, :CrossUserMode

        def initialize(name=nil, mode=nil, vpcfwinstances=nil, switchmode=nil, fwvpccidr=nil, ccnid=nil, fwcidrinfo=nil, crossusermode=nil)
          @Name = name
          @Mode = mode
          @VpcFwInstances = vpcfwinstances
          @SwitchMode = switchmode
          @FwVpcCidr = fwvpccidr
          @CcnId = ccnid
          @FwCidrInfo = fwcidrinfo
          @CrossUserMode = crossusermode
        end

        def deserialize(params)
          @Name = params['Name']
          @Mode = params['Mode']
          unless params['VpcFwInstances'].nil?
            @VpcFwInstances = []
            params['VpcFwInstances'].each do |i|
              vpcfwinstance_tmp = VpcFwInstance.new
              vpcfwinstance_tmp.deserialize(i)
              @VpcFwInstances << vpcfwinstance_tmp
            end
          end
          @SwitchMode = params['SwitchMode']
          @FwVpcCidr = params['FwVpcCidr']
          @CcnId = params['CcnId']
          unless params['FwCidrInfo'].nil?
            @FwCidrInfo = FwCidrInfo.new
            @FwCidrInfo.deserialize(params['FwCidrInfo'])
          end
          @CrossUserMode = params['CrossUserMode']
        end
      end

      # CreateVpcFwGroup返回参数结构体
      class CreateVpcFwGroupResponse < TencentCloud::Common::AbstractModel
        # @param FwGroupId: <p>防火墙组ID</p>
        # @type FwGroupId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FwGroupId, :RequestId

        def initialize(fwgroupid=nil, requestid=nil)
          @FwGroupId = fwgroupid
          @RequestId = requestid
        end

        def deserialize(params)
          @FwGroupId = params['FwGroupId']
          @RequestId = params['RequestId']
        end
      end

      # CreateWhiteRule请求参数结构体
      class CreateWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param RuleType: 使用 JSON integer 表示白名单类型，一次请求使用一种：
        # - 2 精确外部 IP：Rules[].Info.SrcIP、Rules[].Info.DstIP 两个字段中恰好填写一个。
        # - 3 域名：填写 Rules[].Info.Ioc。
        # - 4 威胁情报：填写 Rules[].Info.Ioc，FwType=1。
        # - 5 资产：Rules[].Info.SrcIP、Rules[].Info.DstIP 两个字段中恰好填写一个，值取 DescribeCfwAssets 的 instance_id。
        # - 6 IPS 自定义：Rules[].Info.IdsRuleId 必填，Rules[].Info.SrcIP、Rules[].Info.DstIP 至少一项为具体 IP；FwType=16 时目的 IPv4 可带端口；FwType 包含 1 时具体 IP 至少一项属于当前账号资产。
        # - 8 IP 扩展：在 Rules[].Info 中填写 CIDR、端口或源/目的组合。
        # - 9 NDR 扩展：FwType=16，Rules[].Info 至少填写一个 UserAgent、Url、XForwardedFor、HostName、FileName、FileMd5；可组合 SrcIP、DstIP，搭配 IdsRuleId 时同时填写 SrcIP 或 DstIP。
        # @type RuleType: Integer
        # @param Rules: JSON object 数组，至少一项；每项填写 1–50 个字符的 RuleName，且同一请求内名称唯一。列表内共用一个 RuleType，不同类型分次调用。Rules[].Info 多值字段按笛卡尔积展开，一次请求展开后最多 100 条。WhiteId 由服务端生成，Id 和 IdsRuleName 由服务端管理。
        # @type Rules: Array
        # @param CoverDuplicate: 使用 JSON integer。仅 RuleType=2 使用：0 或省略表示保留冲突封禁并跳过冲突项；1 表示删除同 IP、同方向冲突封禁后创建白名单，选择 1 前先确认该删除操作。其它 RuleType 省略本参数。
        # @type CoverDuplicate: Integer

        attr_accessor :RuleType, :Rules, :CoverDuplicate

        def initialize(ruletype=nil, rules=nil, coverduplicate=nil)
          @RuleType = ruletype
          @Rules = rules
          @CoverDuplicate = coverduplicate
        end

        def deserialize(params)
          @RuleType = params['RuleType']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              idswhiterule_tmp = IdsWhiteRule.new
              idswhiterule_tmp.deserialize(i)
              @Rules << idswhiterule_tmp
            end
          end
          @CoverDuplicate = params['CoverDuplicate']
        end
      end

      # CreateWhiteRule返回参数结构体
      class CreateWhiteRuleResponse < TencentCloud::Common::AbstractModel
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

      # RuleType=6 使用的自定义放通规则详情。SrcIP、DstIP 至少一项必须是具体 IP；另一项可省略或使用与具体 IP 同版本的通配网段 0.0.0.0/0、::/0。两项均为具体 IP 时，当前处理器拒绝源 IPv6、目的 IPv4 的组合；源 IPv4、目的 IPv6 的反向组合当前不受该版本检查限制。资产判定中，私网 IPv4 和任意 IPv6 直接通过，公网 IPv4 必须存在于当前账号 cfw_public_ip。两项均为具体 IP 时至少一项须通过资产判定；仅一项为具体 IP 且另一项省略或为同版本通配网段时，若实际 FwType 包含互联网边界位 1，该具体 IP 也必须通过资产判定。处理器据此计算规则方向和适用引擎。
      class CustomWhiteRule < TencentCloud::Common::AbstractModel
        # @param DstIP: 自定义规则的目的地址。SrcIP、DstIP 至少一项必须是具体 IP；本字段仅在 SrcIP 为具体 IP 时可省略或使用与 SrcIP 同版本的通配网段。两项均为具体 IP 时，源 IPv6、目的 IPv4 会被拒绝，源 IPv4、目的 IPv6 当前不受该版本检查限制。私网 IPv4 和任意 IPv6 直接通过资产判定，公网 IPv4 必须存在于当前账号 cfw_public_ip；是否要求通过资产判定由两侧地址与实际 FwType 联动决定。
        # @type DstIP: String
        # @param IdsRuleId: 自定义规则关联的入侵防御规则 ID。调用 DescribeIpsRuleListNew，传目标规则的查询条件，仅使用 Data[].RuleID；该值必须可转换为整数且对应现有入侵防御规则。
        # @type IdsRuleId: String
        # @param IdsRuleName: 自定义规则名称；处理器不对内容做额外校验。
        # @type IdsRuleName: String
        # @param SrcIP: 自定义规则的源地址。SrcIP、DstIP 至少一项必须是具体 IP；本字段仅在 DstIP 为具体 IP 时可省略或使用与 DstIP 同版本的通配网段。两项均为具体 IP 时，源 IPv6、目的 IPv4 会被拒绝，源 IPv4、目的 IPv6 当前不受该版本检查限制。私网 IPv4 和任意 IPv6 直接通过资产判定，公网 IPv4 必须存在于当前账号 cfw_public_ip；是否要求通过资产判定由两侧地址与实际 FwType 联动决定。
        # @type SrcIP: String

        attr_accessor :DstIP, :IdsRuleId, :IdsRuleName, :SrcIP

        def initialize(dstip=nil, idsruleid=nil, idsrulename=nil, srcip=nil)
          @DstIP = dstip
          @IdsRuleId = idsruleid
          @IdsRuleName = idsrulename
          @SrcIP = srcip
        end

        def deserialize(params)
          @DstIP = params['DstIP']
          @IdsRuleId = params['IdsRuleId']
          @IdsRuleName = params['IdsRuleName']
          @SrcIP = params['SrcIP']
        end
      end

      # NDR出站数据泄露-告警事件
      class DataLeakOutAlertEvent < TencentCloud::Common::AbstractModel
        # @param RiskID: 风险ID
        # @type RiskID: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param InstanceType: 实例类型
        # @type InstanceType: String
        # @param Region: 地域
        # @type Region: String
        # @param SrcIP: 源IP
        # @type SrcIP: String
        # @param DstIPPort: 目的IP端口，多个以逗号连接：1.1.1.1:80,1.1.1.1:8080
        # @type DstIPPort: String
        # @param Hostname: hostname
        # @type Hostname: String
        # @param DstServiceType: 目的服务类型
        # @type DstServiceType: String
        # @param DstServiceName: 目的服务名称
        # @type DstServiceName: String
        # @param LeakTypeSet: 以逗号连接的敏感类型ID集合: 10001,10002,10003
        # @type LeakTypeSet: String
        # @param EventCount: 事件数量
        # @type EventCount: Integer
        # @param FirstIdentificationTime: 首次识别时间
        # @type FirstIdentificationTime: String
        # @param LatestIdentificationTime: 最近识别时间
        # @type LatestIdentificationTime: String
        # @param Level: 风险等级
        # @type Level: Integer
        # @param Status: 处置状态
        # @type Status: Integer
        # @param Comment: 备注
        # @type Comment: String
        # @param ApiPattern: API
        # @type ApiPattern: String
        # @param AnalysisStatus: AI分析状态
        # @type AnalysisStatus: Integer
        # @param AnalysisFailReason: AI分析失败原因（失败时）
        # @type AnalysisFailReason: String
        # @param ApiBizType: API业务类型
        # @type ApiBizType: String
        # @param RiskScenario: 风险类型（风险场景）
        # @type RiskScenario: String
        # @param AiSuggestedLevel: AI建议风险等级
        # @type AiSuggestedLevel: Integer
        # @param DstGeoLocation: 目的IP地理信息
        # @type DstGeoLocation: String
        # @param HighestLevel: 最高敏感等级
        # @type HighestLevel: String

        attr_accessor :RiskID, :InstanceId, :InstanceName, :InstanceType, :Region, :SrcIP, :DstIPPort, :Hostname, :DstServiceType, :DstServiceName, :LeakTypeSet, :EventCount, :FirstIdentificationTime, :LatestIdentificationTime, :Level, :Status, :Comment, :ApiPattern, :AnalysisStatus, :AnalysisFailReason, :ApiBizType, :RiskScenario, :AiSuggestedLevel, :DstGeoLocation, :HighestLevel

        def initialize(riskid=nil, instanceid=nil, instancename=nil, instancetype=nil, region=nil, srcip=nil, dstipport=nil, hostname=nil, dstservicetype=nil, dstservicename=nil, leaktypeset=nil, eventcount=nil, firstidentificationtime=nil, latestidentificationtime=nil, level=nil, status=nil, comment=nil, apipattern=nil, analysisstatus=nil, analysisfailreason=nil, apibiztype=nil, riskscenario=nil, aisuggestedlevel=nil, dstgeolocation=nil, highestlevel=nil)
          @RiskID = riskid
          @InstanceId = instanceid
          @InstanceName = instancename
          @InstanceType = instancetype
          @Region = region
          @SrcIP = srcip
          @DstIPPort = dstipport
          @Hostname = hostname
          @DstServiceType = dstservicetype
          @DstServiceName = dstservicename
          @LeakTypeSet = leaktypeset
          @EventCount = eventcount
          @FirstIdentificationTime = firstidentificationtime
          @LatestIdentificationTime = latestidentificationtime
          @Level = level
          @Status = status
          @Comment = comment
          @ApiPattern = apipattern
          @AnalysisStatus = analysisstatus
          @AnalysisFailReason = analysisfailreason
          @ApiBizType = apibiztype
          @RiskScenario = riskscenario
          @AiSuggestedLevel = aisuggestedlevel
          @DstGeoLocation = dstgeolocation
          @HighestLevel = highestlevel
        end

        def deserialize(params)
          @RiskID = params['RiskID']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @InstanceType = params['InstanceType']
          @Region = params['Region']
          @SrcIP = params['SrcIP']
          @DstIPPort = params['DstIPPort']
          @Hostname = params['Hostname']
          @DstServiceType = params['DstServiceType']
          @DstServiceName = params['DstServiceName']
          @LeakTypeSet = params['LeakTypeSet']
          @EventCount = params['EventCount']
          @FirstIdentificationTime = params['FirstIdentificationTime']
          @LatestIdentificationTime = params['LatestIdentificationTime']
          @Level = params['Level']
          @Status = params['Status']
          @Comment = params['Comment']
          @ApiPattern = params['ApiPattern']
          @AnalysisStatus = params['AnalysisStatus']
          @AnalysisFailReason = params['AnalysisFailReason']
          @ApiBizType = params['ApiBizType']
          @RiskScenario = params['RiskScenario']
          @AiSuggestedLevel = params['AiSuggestedLevel']
          @DstGeoLocation = params['DstGeoLocation']
          @HighestLevel = params['HighestLevel']
        end
      end

      # 数据库白名单规则数据
      class DatabaseWhiteListRuleData < TencentCloud::Common::AbstractModel
        # @param Detail: 规则描述
        # @type Detail: String
        # @param Enable: 是否启用，0 不启用，1启用
        # @type Enable: Integer
        # @param IsCloudRule: 是否云厂商规则，0不是 1是
        # @type IsCloudRule: Integer
        # @param IsRegionRule: 是否地域规则，0不是 1是
        # @type IsRegionRule: Integer
        # @param SourceIp: 访问源
        # @type SourceIp: String
        # @param SourceType: 访问源类型，1 ip；6 实例；100 资源分组
        # @type SourceType: Integer
        # @param TargetIp: 访问目的
        # @type TargetIp: String
        # @param TargetType: 访问目的类型，1 ip；6 实例；100 资源分组
        # @type TargetType: Integer
        # @param CloudCode: 云厂商码
        # @type CloudCode: String
        # @param FirstLevelRegionCode: 地域码1
        # @type FirstLevelRegionCode: Integer
        # @param FirstLevelRegionName: 地域名称1
        # @type FirstLevelRegionName: String
        # @param SecondLevelRegionCode: 地域码2
        # @type SecondLevelRegionCode: Integer
        # @param SecondLevelRegionName: 地域名称2
        # @type SecondLevelRegionName: String

        attr_accessor :Detail, :Enable, :IsCloudRule, :IsRegionRule, :SourceIp, :SourceType, :TargetIp, :TargetType, :CloudCode, :FirstLevelRegionCode, :FirstLevelRegionName, :SecondLevelRegionCode, :SecondLevelRegionName

        def initialize(detail=nil, enable=nil, iscloudrule=nil, isregionrule=nil, sourceip=nil, sourcetype=nil, targetip=nil, targettype=nil, cloudcode=nil, firstlevelregioncode=nil, firstlevelregionname=nil, secondlevelregioncode=nil, secondlevelregionname=nil)
          @Detail = detail
          @Enable = enable
          @IsCloudRule = iscloudrule
          @IsRegionRule = isregionrule
          @SourceIp = sourceip
          @SourceType = sourcetype
          @TargetIp = targetip
          @TargetType = targettype
          @CloudCode = cloudcode
          @FirstLevelRegionCode = firstlevelregioncode
          @FirstLevelRegionName = firstlevelregionname
          @SecondLevelRegionCode = secondlevelregioncode
          @SecondLevelRegionName = secondlevelregionname
        end

        def deserialize(params)
          @Detail = params['Detail']
          @Enable = params['Enable']
          @IsCloudRule = params['IsCloudRule']
          @IsRegionRule = params['IsRegionRule']
          @SourceIp = params['SourceIp']
          @SourceType = params['SourceType']
          @TargetIp = params['TargetIp']
          @TargetType = params['TargetType']
          @CloudCode = params['CloudCode']
          @FirstLevelRegionCode = params['FirstLevelRegionCode']
          @FirstLevelRegionName = params['FirstLevelRegionName']
          @SecondLevelRegionCode = params['SecondLevelRegionCode']
          @SecondLevelRegionName = params['SecondLevelRegionName']
        end
      end

      # DeleteAcRule请求参数结构体
      class DeleteAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param Id: 删除规则对应的id值, 对应获取规则列表接口的Id 值
        # @type Id: Integer
        # @param Direction: 方向，0：出站，1：入站
        # @type Direction: Integer
        # @param EdgeId: EdgeId值两个vpc间的边id
        # @type EdgeId: String
        # @param Area: NAT地域， 如ap-shanghai/ap-guangzhou/ap-chongqing等
        # @type Area: String

        attr_accessor :Id, :Direction, :EdgeId, :Area

        def initialize(id=nil, direction=nil, edgeid=nil, area=nil)
          @Id = id
          @Direction = direction
          @EdgeId = edgeid
          @Area = area
        end

        def deserialize(params)
          @Id = params['Id']
          @Direction = params['Direction']
          @EdgeId = params['EdgeId']
          @Area = params['Area']
        end
      end

      # DeleteAcRule返回参数结构体
      class DeleteAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值 0: 删除成功, !0: 删除失败
        # @type Status: Integer
        # @param Info: 返回多余的信息
        # @type Info: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :Info, :RequestId

        def initialize(status=nil, info=nil, requestid=nil)
          @Status = status
          @Info = info
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @Info = params['Info']
          @RequestId = params['RequestId']
        end
      end

      # DeleteAddressTemplate请求参数结构体
      class DeleteAddressTemplateRequest < TencentCloud::Common::AbstractModel
        # @param Uuid: 模板id
        # @type Uuid: String

        attr_accessor :Uuid

        def initialize(uuid=nil)
          @Uuid = uuid
        end

        def deserialize(params)
          @Uuid = params['Uuid']
        end
      end

      # DeleteAddressTemplate返回参数结构体
      class DeleteAddressTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Status: 删除结果,0成功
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

      # DeleteBlockIgnoreRuleList请求参数结构体
      class DeleteBlockIgnoreRuleListRequest < TencentCloud::Common::AbstractModel
        # @param RuleType: 规则类型，1封禁，2放通，不支持域名封禁
        # @type RuleType: Integer
        # @param Rules: 规则列表
        # @type Rules: Array

        attr_accessor :RuleType, :Rules

        def initialize(ruletype=nil, rules=nil)
          @RuleType = ruletype
          @Rules = rules
        end

        def deserialize(params)
          @RuleType = params['RuleType']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              ioclistdata_tmp = IocListData.new
              ioclistdata_tmp.deserialize(i)
              @Rules << ioclistdata_tmp
            end
          end
        end
      end

      # DeleteBlockIgnoreRuleList返回参数结构体
      class DeleteBlockIgnoreRuleListResponse < TencentCloud::Common::AbstractModel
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

      # DeleteBlockIgnoreRuleNew请求参数结构体
      class DeleteBlockIgnoreRuleNewRequest < TencentCloud::Common::AbstractModel
        # @param DeleteAll: 删除模式，必传且只接受整数 0 或 1。0 表示按 Rules 中的 RuleType 与 Ioc 删除匹配记录；1 表示按 ShowType 清空对应列表，其中 blocklist 删除全部 RuleType=1 记录，whitelist 删除全部 RuleType>=2 记录，风险极高。
        # @type DeleteAll: Integer
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param RuleType: 可省略。当前处理逻辑不读取该顶层字段；传入值不参与精确删除或整表删除的目标选择。
        # @type RuleType: Integer
        # @param Rules: 待删除规则列表。DeleteAll=0 时必填，每项删除所有与 RuleType、Ioc 匹配的记录；DirectionList 不参与目标匹配，但 RuleType=1、2、3 时必须使用 DescribeBlockIgnoreList 返回的完整方向列表。同一请求混合 RuleType 时，引擎更新使用最后一项的 RuleType。DeleteAll=1 时省略。
        # @type Rules: Array
        # @param ShowType: 列表类型，处理时必传且只接受 blocklist 或 whitelist。DeleteAll=1 时，blocklist 选择全部 RuleType=1 记录，whitelist 选择全部 RuleType>=2 记录；DeleteAll=0 时该字段仅校验取值，不限制 Rules 指定的删除目标。
        # @type ShowType: String

        attr_accessor :DeleteAll, :CfwAiAgentOperationSource, :RuleType, :Rules, :ShowType

        def initialize(deleteall=nil, cfwaiagentoperationsource=nil, ruletype=nil, rules=nil, showtype=nil)
          @DeleteAll = deleteall
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @RuleType = ruletype
          @Rules = rules
          @ShowType = showtype
        end

        def deserialize(params)
          @DeleteAll = params['DeleteAll']
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @RuleType = params['RuleType']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              banandallowruledel_tmp = BanAndAllowRuleDel.new
              banandallowruledel_tmp.deserialize(i)
              @Rules << banandallowruledel_tmp
            end
          end
          @ShowType = params['ShowType']
        end
      end

      # DeleteBlockIgnoreRuleNew返回参数结构体
      class DeleteBlockIgnoreRuleNewResponse < TencentCloud::Common::AbstractModel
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

      # DeleteNatFwDnatRule请求参数结构体
      class DeleteNatFwDnatRuleRequest < TencentCloud::Common::AbstractModel
        # @param Mode: <p>0：cfw新增模式，1：cfw接入模式。</p>
        # @type Mode: Integer
        # @param CfwInstance: <p>防火墙实例id，该字段必须传递。</p>
        # @type CfwInstance: String
        # @param DnatRules: <p>添加或删除操作的Dnat规则列表。</p>
        # @type DnatRules: Array

        attr_accessor :Mode, :CfwInstance, :DnatRules

        def initialize(mode=nil, cfwinstance=nil, dnatrules=nil)
          @Mode = mode
          @CfwInstance = cfwinstance
          @DnatRules = dnatrules
        end

        def deserialize(params)
          @Mode = params['Mode']
          @CfwInstance = params['CfwInstance']
          unless params['DnatRules'].nil?
            @DnatRules = []
            params['DnatRules'].each do |i|
              cfwnatdnatrule_tmp = CfwNatDnatRule.new
              cfwnatdnatrule_tmp.deserialize(i)
              @DnatRules << cfwnatdnatrule_tmp
            end
          end
        end
      end

      # DeleteNatFwDnatRule返回参数结构体
      class DeleteNatFwDnatRuleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteNatFwInstance请求参数结构体
      class DeleteNatFwInstanceRequest < TencentCloud::Common::AbstractModel
        # @param CfwInstance: <p>防火墙实例id</p>
        # @type CfwInstance: String

        attr_accessor :CfwInstance

        def initialize(cfwinstance=nil)
          @CfwInstance = cfwinstance
        end

        def deserialize(params)
          @CfwInstance = params['CfwInstance']
        end
      end

      # DeleteNatFwInstance返回参数结构体
      class DeleteNatFwInstanceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRemoteAccessDomain请求参数结构体
      class DeleteRemoteAccessDomainRequest < TencentCloud::Common::AbstractModel
        # @param AccessDomainList: 域名列表
        # @type AccessDomainList: Array

        attr_accessor :AccessDomainList

        def initialize(accessdomainlist=nil)
          @AccessDomainList = accessdomainlist
        end

        def deserialize(params)
          @AccessDomainList = params['AccessDomainList']
        end
      end

      # DeleteRemoteAccessDomain返回参数结构体
      class DeleteRemoteAccessDomainResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值 0：删除成功，非 0：删除失败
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

      # DeleteResourceGroup请求参数结构体
      class DeleteResourceGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 组id
        # @type GroupId: String

        attr_accessor :GroupId

        def initialize(groupid=nil)
          @GroupId = groupid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
        end
      end

      # DeleteResourceGroup返回参数结构体
      class DeleteResourceGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSecurityGroupRule请求参数结构体
      class DeleteSecurityGroupRuleRequest < TencentCloud::Common::AbstractModel
        # @param Id: 所需要删除规则的ID
        # @type Id: Integer
        # @param Area: 腾讯云地域的英文简写
        # @type Area: String
        # @param Direction: 方向，0：出站，1：入站
        # @type Direction: Integer
        # @param IsDelReverse: 是否删除反向规则，0：否，1：是
        # @type IsDelReverse: Integer

        attr_accessor :Id, :Area, :Direction, :IsDelReverse

        def initialize(id=nil, area=nil, direction=nil, isdelreverse=nil)
          @Id = id
          @Area = area
          @Direction = direction
          @IsDelReverse = isdelreverse
        end

        def deserialize(params)
          @Id = params['Id']
          @Area = params['Area']
          @Direction = params['Direction']
          @IsDelReverse = params['IsDelReverse']
        end
      end

      # DeleteSecurityGroupRule返回参数结构体
      class DeleteSecurityGroupRuleResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值，0：成功，非0：失败
        # @type Status: Integer
        # @param Info: 返回多余的信息
        # @type Info: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :Info, :RequestId

        def initialize(status=nil, info=nil, requestid=nil)
          @Status = status
          @Info = info
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @Info = params['Info']
          @RequestId = params['RequestId']
        end
      end

      # DeleteVpcFwGroup请求参数结构体
      class DeleteVpcFwGroupRequest < TencentCloud::Common::AbstractModel
        # @param DeleteFwGroup: <p>是否删除整个防火墙(组)<br>0：不删除防火墙(组)，只删除单独实例<br>1：删除整个防火墙(组)</p>
        # @type DeleteFwGroup: Integer
        # @param FwGroupId: <p>防火墙(组)Id</p>
        # @type FwGroupId: String
        # @param VpcFwInsList: <p>待删除的防火墙实例数组</p>
        # @type VpcFwInsList: Array

        attr_accessor :DeleteFwGroup, :FwGroupId, :VpcFwInsList

        def initialize(deletefwgroup=nil, fwgroupid=nil, vpcfwinslist=nil)
          @DeleteFwGroup = deletefwgroup
          @FwGroupId = fwgroupid
          @VpcFwInsList = vpcfwinslist
        end

        def deserialize(params)
          @DeleteFwGroup = params['DeleteFwGroup']
          @FwGroupId = params['FwGroupId']
          @VpcFwInsList = params['VpcFwInsList']
        end
      end

      # DeleteVpcFwGroup返回参数结构体
      class DeleteVpcFwGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteWhiteRule请求参数结构体
      class DeleteWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param WhiteIdList: JSON string 数组，至少一项；元素取自 DescribeWhiteRule.Data[].WhiteId，可批量。
        # @type WhiteIdList: Array

        attr_accessor :WhiteIdList

        def initialize(whiteidlist=nil)
          @WhiteIdList = whiteidlist
        end

        def deserialize(params)
          @WhiteIdList = params['WhiteIdList']
        end
      end

      # DeleteWhiteRule返回参数结构体
      class DeleteWhiteRuleResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 状态码，0 表示请求被接受处理。
        # @type ReturnCode: Integer
        # @param ReturnMsg: 状态信息；成功一般为 success。
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :RequestId

        def initialize(returncode=nil, returnmsg=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # 访问控制列表对象
      class DescAcItem < TencentCloud::Common::AbstractModel
        # @param BetaList: 关联任务详情
        # @type BetaList: Array
        # @param CityCode: 城市id
        # @type CityCode: Integer
        # @param CityKey: 省份、城市简称
        # @type CityKey: String
        # @param CityName: 省名称
        # @type CityName: String
        # @param CloudCode: 云厂商code
        # @type CloudCode: String
        # @param Count: 命中次数
        # @type Count: Integer
        # @param CountryCode: 国家id
        # @type CountryCode: Integer
        # @param CountryKey: 地区简称
        # @type CountryKey: String
        # @param CountryName: 国家名称
        # @type CountryName: String
        # @param CreateTime: 规则创建时间
        # @type CreateTime: String
        # @param Description: 描述
        # @type Description: String
        # @param DestValueType: 目的值的类型，与TargetType或DestType所代表的目的类型含义有所不同，如目的类型是template,但template分ip模板和域名模板，故需通过DestValueType进一步区分
        # @type DestValueType: String
        # @param Direction: 规则方向：1，入向；0，出向
        # @type Direction: Integer
        # @param Enable: 规则状态，true表示启用，false表示禁用
        # @type Enable: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param InternalUuid: 内部使用的uuid，一般情况下不会使用到该字段
        # @type InternalUuid: Integer
        # @param InternetBorderUuid: 互联网边界防火墙使用的内部规则id
        # @type InternetBorderUuid: String
        # @param Invalid: 规则有效性
        # @type Invalid: Integer
        # @param IsCloud: 0为正常规则,1为云厂商规则
        # @type IsCloud: Integer
        # @param IsRegion: 0为正常规则,1为地域规则
        # @type IsRegion: Integer
        # @param LastHitTime: 规则最近命中时间
        # @type LastHitTime: String
        # @param OrderIndex: 执行顺序
        # @type OrderIndex: Integer
        # @param ParamTemplateId: 协议端口组ID
        # @type ParamTemplateId: String
        # @param ParamTemplateName: 协议端口组名称
        # @type ParamTemplateName: String
        # @param Port: 端口
        # @type Port: String
        # @param Protocol: 协议
        # @type Protocol: String
        # @param RuleAction: 访问控制策略中设置的流量通过云防火墙的方式。取值： accept：放行 drop：拒绝 log：观察
        # @type RuleAction: String
        # @param RulePartition: 规则分区，1最前分区，2中间分区，3最后分区
        # @type RulePartition: Integer
        # @param Scope: （1）互联网边界防火墙，生效范围：serial，串行；side，旁路；all，全局；
        # （2）NAT边界防火墙：ALL，全局生效；ap-guangzhou，生效的地域；cfwnat-xxx，生效基于实例维度
        # @type Scope: String
        # @param ScopeDesc: 生效范围描述
        # @type ScopeDesc: String
        # @param SourceContent: 访问源
        # @type SourceContent: String
        # @param SourceName: 访问源名称
        # @type SourceName: String
        # @param SourceType: 访问源类型：入向规则时类型可以为 ip,net,template,location；出向规则时可以为 ip,net,template,instance,group,tag
        # @type SourceType: String
        # @param Status: 规则状态，查询规则命中详情时该字段有效，0：新增，1: 已删除, 2: 编辑删除
        # @type Status: Integer
        # @param TargetContent: 访问目的
        # @type TargetContent: String
        # @param TargetName: 访问目的名称
        # @type TargetName: String
        # @param TargetType: 访问目的类型：入向规则时类型可以为ip,net,template,instance,group,tag；出向规则时可以为 ip,net,domain,template,location,dnsparse
        # @type TargetType: String
        # @param UpdateTime: 规则最近更新时间
        # @type UpdateTime: String
        # @param Uuid: 规则对应的唯一id
        # @type Uuid: Integer

        attr_accessor :BetaList, :CityCode, :CityKey, :CityName, :CloudCode, :Count, :CountryCode, :CountryKey, :CountryName, :CreateTime, :Description, :DestValueType, :Direction, :Enable, :InstanceName, :InternalUuid, :InternetBorderUuid, :Invalid, :IsCloud, :IsRegion, :LastHitTime, :OrderIndex, :ParamTemplateId, :ParamTemplateName, :Port, :Protocol, :RuleAction, :RulePartition, :Scope, :ScopeDesc, :SourceContent, :SourceName, :SourceType, :Status, :TargetContent, :TargetName, :TargetType, :UpdateTime, :Uuid

        def initialize(betalist=nil, citycode=nil, citykey=nil, cityname=nil, cloudcode=nil, count=nil, countrycode=nil, countrykey=nil, countryname=nil, createtime=nil, description=nil, destvaluetype=nil, direction=nil, enable=nil, instancename=nil, internaluuid=nil, internetborderuuid=nil, invalid=nil, iscloud=nil, isregion=nil, lasthittime=nil, orderindex=nil, paramtemplateid=nil, paramtemplatename=nil, port=nil, protocol=nil, ruleaction=nil, rulepartition=nil, scope=nil, scopedesc=nil, sourcecontent=nil, sourcename=nil, sourcetype=nil, status=nil, targetcontent=nil, targetname=nil, targettype=nil, updatetime=nil, uuid=nil)
          @BetaList = betalist
          @CityCode = citycode
          @CityKey = citykey
          @CityName = cityname
          @CloudCode = cloudcode
          @Count = count
          @CountryCode = countrycode
          @CountryKey = countrykey
          @CountryName = countryname
          @CreateTime = createtime
          @Description = description
          @DestValueType = destvaluetype
          @Direction = direction
          @Enable = enable
          @InstanceName = instancename
          @InternalUuid = internaluuid
          @InternetBorderUuid = internetborderuuid
          @Invalid = invalid
          @IsCloud = iscloud
          @IsRegion = isregion
          @LastHitTime = lasthittime
          @OrderIndex = orderindex
          @ParamTemplateId = paramtemplateid
          @ParamTemplateName = paramtemplatename
          @Port = port
          @Protocol = protocol
          @RuleAction = ruleaction
          @RulePartition = rulepartition
          @Scope = scope
          @ScopeDesc = scopedesc
          @SourceContent = sourcecontent
          @SourceName = sourcename
          @SourceType = sourcetype
          @Status = status
          @TargetContent = targetcontent
          @TargetName = targetname
          @TargetType = targettype
          @UpdateTime = updatetime
          @Uuid = uuid
        end

        def deserialize(params)
          unless params['BetaList'].nil?
            @BetaList = []
            params['BetaList'].each do |i|
              betainfobyacl_tmp = BetaInfoByACL.new
              betainfobyacl_tmp.deserialize(i)
              @BetaList << betainfobyacl_tmp
            end
          end
          @CityCode = params['CityCode']
          @CityKey = params['CityKey']
          @CityName = params['CityName']
          @CloudCode = params['CloudCode']
          @Count = params['Count']
          @CountryCode = params['CountryCode']
          @CountryKey = params['CountryKey']
          @CountryName = params['CountryName']
          @CreateTime = params['CreateTime']
          @Description = params['Description']
          @DestValueType = params['DestValueType']
          @Direction = params['Direction']
          @Enable = params['Enable']
          @InstanceName = params['InstanceName']
          @InternalUuid = params['InternalUuid']
          @InternetBorderUuid = params['InternetBorderUuid']
          @Invalid = params['Invalid']
          @IsCloud = params['IsCloud']
          @IsRegion = params['IsRegion']
          @LastHitTime = params['LastHitTime']
          @OrderIndex = params['OrderIndex']
          @ParamTemplateId = params['ParamTemplateId']
          @ParamTemplateName = params['ParamTemplateName']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @RuleAction = params['RuleAction']
          @RulePartition = params['RulePartition']
          @Scope = params['Scope']
          @ScopeDesc = params['ScopeDesc']
          @SourceContent = params['SourceContent']
          @SourceName = params['SourceName']
          @SourceType = params['SourceType']
          @Status = params['Status']
          @TargetContent = params['TargetContent']
          @TargetName = params['TargetName']
          @TargetType = params['TargetType']
          @UpdateTime = params['UpdateTime']
          @Uuid = params['Uuid']
        end
      end

      # NAT防火墙Dnat规则列表
      class DescNatDnatRule < TencentCloud::Common::AbstractModel
        # @param Description: NAT防火墙转发规则描述。
        # @type Description: String
        # @param FwInsId: 所属防火墙实例id
        # @type FwInsId: String
        # @param Id: DNAT 规则 ID
        # @type Id: Integer
        # @param IpProtocol: 网络协议，可选值：TCP、UDP。
        # @type IpProtocol: String
        # @param IsReferenced: 是否被关联引用，如被远程运维使用
        # @type IsReferenced: Integer
        # @param NatGwId: 关联的nat网关Id
        # @type NatGwId: String
        # @param PrivateIpAddress: 内网地址。
        # @type PrivateIpAddress: String
        # @param PrivatePort: 内网端口。
        # @type PrivatePort: Integer
        # @param PublicIpAddress: 弹性IP。
        # @type PublicIpAddress: String
        # @param PublicPort: 公网端口。
        # @type PublicPort: Integer

        attr_accessor :Description, :FwInsId, :Id, :IpProtocol, :IsReferenced, :NatGwId, :PrivateIpAddress, :PrivatePort, :PublicIpAddress, :PublicPort

        def initialize(description=nil, fwinsid=nil, id=nil, ipprotocol=nil, isreferenced=nil, natgwid=nil, privateipaddress=nil, privateport=nil, publicipaddress=nil, publicport=nil)
          @Description = description
          @FwInsId = fwinsid
          @Id = id
          @IpProtocol = ipprotocol
          @IsReferenced = isreferenced
          @NatGwId = natgwid
          @PrivateIpAddress = privateipaddress
          @PrivatePort = privateport
          @PublicIpAddress = publicipaddress
          @PublicPort = publicport
        end

        def deserialize(params)
          @Description = params['Description']
          @FwInsId = params['FwInsId']
          @Id = params['Id']
          @IpProtocol = params['IpProtocol']
          @IsReferenced = params['IsReferenced']
          @NatGwId = params['NatGwId']
          @PrivateIpAddress = params['PrivateIpAddress']
          @PrivatePort = params['PrivatePort']
          @PublicIpAddress = params['PublicIpAddress']
          @PublicPort = params['PublicPort']
        end
      end

      # DescribeAcLists请求参数结构体
      class DescribeAcListsRequest < TencentCloud::Common::AbstractModel
        # @param Protocol: 协议
        # @type Protocol: String
        # @param Strategy: 策略
        # @type Strategy: String
        # @param SearchValue: 搜索值
        # @type SearchValue: String
        # @param Limit: 每页条数
        # @type Limit: Integer
        # @param Offset: 偏移值
        # @type Offset: Integer
        # @param Direction: 出站还是入站，1：入站，0：出站
        # @type Direction: Integer
        # @param EdgeId: EdgeId值
        # @type EdgeId: String
        # @param Status: 规则是否开启，'0': 未开启，'1': 开启, 默认为'0'
        # @type Status: String
        # @param Area: 地域
        # @type Area: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String

        attr_accessor :Protocol, :Strategy, :SearchValue, :Limit, :Offset, :Direction, :EdgeId, :Status, :Area, :InstanceId

        def initialize(protocol=nil, strategy=nil, searchvalue=nil, limit=nil, offset=nil, direction=nil, edgeid=nil, status=nil, area=nil, instanceid=nil)
          @Protocol = protocol
          @Strategy = strategy
          @SearchValue = searchvalue
          @Limit = limit
          @Offset = offset
          @Direction = direction
          @EdgeId = edgeid
          @Status = status
          @Area = area
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Protocol = params['Protocol']
          @Strategy = params['Strategy']
          @SearchValue = params['SearchValue']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Direction = params['Direction']
          @EdgeId = params['EdgeId']
          @Status = params['Status']
          @Area = params['Area']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeAcLists返回参数结构体
      class DescribeAcListsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总条数
        # @type Total: Integer
        # @param Data: 访问控制列表数据
        # @type Data: Array
        # @param AllTotal: 不算筛选条数的总条数
        # @type AllTotal: Integer
        # @param Enable: 访问控制规则全部启用/全部停用
        # @type Enable: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :AllTotal, :Enable, :RequestId

        def initialize(total=nil, data=nil, alltotal=nil, enable=nil, requestid=nil)
          @Total = total
          @Data = data
          @AllTotal = alltotal
          @Enable = enable
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              aclistsdata_tmp = AcListsData.new
              aclistsdata_tmp.deserialize(i)
              @Data << aclistsdata_tmp
            end
          end
          @AllTotal = params['AllTotal']
          @Enable = params['Enable']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAclRegInfo请求参数结构体
      class DescribeAclRegInfoRequest < TencentCloud::Common::AbstractModel
        # @param FwType: 防火墙类型 SERIAL：串行、NAT：NAT防火墙，BYPASS：旁路防火墙
        # @type FwType: Array

        attr_accessor :FwType

        def initialize(fwtype=nil)
          @FwType = fwtype
        end

        def deserialize(params)
          @FwType = params['FwType']
        end
      end

      # DescribeAclRegInfo返回参数结构体
      class DescribeAclRegInfoResponse < TencentCloud::Common::AbstractModel
        # @param Data: 规则支持的地域列表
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
              aclreginfo_tmp = AclRegInfo.new
              aclreginfo_tmp.deserialize(i)
              @Data << aclreginfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAclRule请求参数结构体
      class DescribeAclRuleRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param Index: <p>需要查询的索引，特定场景使用，可不填</p>
        # @type Index: String
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param StartTime: <p>检索的起始时间，规则创建时间，可不传</p><p>参数格式：2022-07-27 16:00:00</p>
        # @type StartTime: String
        # @param EndTime: <p>检索的截止时间，规则创建时间，可不传</p><p>参数格式：2022-07-27 16:00:00</p>
        # @type EndTime: String
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值，默认为asc</p>
        # @type Order: String
        # @param By: <p>排序所用到的字段，默认为sequence</p>
        # @type By: String

        attr_accessor :Limit, :Offset, :Index, :Filters, :StartTime, :EndTime, :Order, :By

        def initialize(limit=nil, offset=nil, index=nil, filters=nil, starttime=nil, endtime=nil, order=nil, by=nil)
          @Limit = limit
          @Offset = offset
          @Index = index
          @Filters = filters
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Index = params['Index']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeAclRule返回参数结构体
      class DescribeAclRuleResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总条数</p>
        # @type Total: Integer
        # @param Data: <p>nat访问控制列表数据</p>
        # @type Data: Array
        # @param AllTotal: <p>未过滤的总条数</p>
        # @type AllTotal: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :AllTotal, :RequestId

        def initialize(total=nil, data=nil, alltotal=nil, requestid=nil)
          @Total = total
          @Data = data
          @AllTotal = alltotal
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              descacitem_tmp = DescAcItem.new
              descacitem_tmp.deserialize(i)
              @Data << descacitem_tmp
            end
          end
          @AllTotal = params['AllTotal']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAddressTemplateList请求参数结构体
      class DescribeAddressTemplateListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>偏移量，分页用</p>
        # @type Offset: Integer
        # @param Limit: <p>条数，分页用</p>
        # @type Limit: Integer
        # @param By: <p>排序字段，取值：UpdateTime最近更新时间，RulesNum关联规则数</p>
        # @type By: String
        # @param Order: <p>排序，取值 ：asc正序，desc逆序</p>
        # @type Order: String
        # @param SearchValue: <p>搜索值</p>
        # @type SearchValue: String
        # @param Uuid: <p>检索地址模板唯一id</p>
        # @type Uuid: String
        # @param TemplateType: <p>模板类型，取值：1：ip模板，5：域名模板，6：协议端口模板</p>
        # @type TemplateType: String
        # @param TemplateId: <p>模板Id</p>
        # @type TemplateId: String
        # @param SourceType: <p>模板来源</p>
        # @type SourceType: String

        attr_accessor :Offset, :Limit, :By, :Order, :SearchValue, :Uuid, :TemplateType, :TemplateId, :SourceType

        def initialize(offset=nil, limit=nil, by=nil, order=nil, searchvalue=nil, uuid=nil, templatetype=nil, templateid=nil, sourcetype=nil)
          @Offset = offset
          @Limit = limit
          @By = by
          @Order = order
          @SearchValue = searchvalue
          @Uuid = uuid
          @TemplateType = templatetype
          @TemplateId = templateid
          @SourceType = sourcetype
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @By = params['By']
          @Order = params['Order']
          @SearchValue = params['SearchValue']
          @Uuid = params['Uuid']
          @TemplateType = params['TemplateType']
          @TemplateId = params['TemplateId']
          @SourceType = params['SourceType']
        end
      end

      # DescribeAddressTemplateList返回参数结构体
      class DescribeAddressTemplateListResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>模板总数</p>
        # @type Total: Integer
        # @param Data: <p>模板列表数据</p>
        # @type Data: Array
        # @param NameList: <p>模板名称列表</p>
        # @type NameList: Array
        # @param IpTemplateCount: <p>Ip地址模板数量</p>
        # @type IpTemplateCount: Integer
        # @param DomainTemplateCount: <p>域名地址模板数量</p>
        # @type DomainTemplateCount: Integer
        # @param PortTemplateCount: <p>协议端口模板数量</p>
        # @type PortTemplateCount: Integer
        # @param UsedTemplateCount: <p>已使用的地址模板数</p>
        # @type UsedTemplateCount: Integer
        # @param TemplateQuotaCount: <p>地址模板配额数量</p>
        # @type TemplateQuotaCount: Integer
        # @param TkeTemplateCount: <p>容器服务地址模板数量</p>
        # @type TkeTemplateCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :NameList, :IpTemplateCount, :DomainTemplateCount, :PortTemplateCount, :UsedTemplateCount, :TemplateQuotaCount, :TkeTemplateCount, :RequestId

        def initialize(total=nil, data=nil, namelist=nil, iptemplatecount=nil, domaintemplatecount=nil, porttemplatecount=nil, usedtemplatecount=nil, templatequotacount=nil, tketemplatecount=nil, requestid=nil)
          @Total = total
          @Data = data
          @NameList = namelist
          @IpTemplateCount = iptemplatecount
          @DomainTemplateCount = domaintemplatecount
          @PortTemplateCount = porttemplatecount
          @UsedTemplateCount = usedtemplatecount
          @TemplateQuotaCount = templatequotacount
          @TkeTemplateCount = tketemplatecount
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              templatelistinfo_tmp = TemplateListInfo.new
              templatelistinfo_tmp.deserialize(i)
              @Data << templatelistinfo_tmp
            end
          end
          @NameList = params['NameList']
          @IpTemplateCount = params['IpTemplateCount']
          @DomainTemplateCount = params['DomainTemplateCount']
          @PortTemplateCount = params['PortTemplateCount']
          @UsedTemplateCount = params['UsedTemplateCount']
          @TemplateQuotaCount = params['TemplateQuotaCount']
          @TkeTemplateCount = params['TkeTemplateCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAssetSync请求参数结构体
      class DescribeAssetSyncRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeAssetSync返回参数结构体
      class DescribeAssetSyncResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>返回状态<br>1 更新中<br>2 更新完成<br>3 更新失败<br>4 更新失败</p>
        # @type Status: Integer
        # @param ReturnMsg: <p>success 成功<br>其他失败</p>
        # @type ReturnMsg: String
        # @param ReturnCode: <p>0 成功<br>非0 失败</p>
        # @type ReturnCode: Integer
        # @param CVMCount: <p>已有CVM数量</p>
        # @type CVMCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :ReturnMsg, :ReturnCode, :CVMCount, :RequestId

        def initialize(status=nil, returnmsg=nil, returncode=nil, cvmcount=nil, requestid=nil)
          @Status = status
          @ReturnMsg = returnmsg
          @ReturnCode = returncode
          @CVMCount = cvmcount
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @ReturnMsg = params['ReturnMsg']
          @ReturnCode = params['ReturnCode']
          @CVMCount = params['CVMCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAssociatedInstanceList请求参数结构体
      class DescribeAssociatedInstanceListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 列表偏移量
        # @type Offset: Integer
        # @param Limit: 每页记录条数
        # @type Limit: Integer
        # @param Area: 地域代码（例：ap-guangzhou）,支持腾讯云全地域
        # @type Area: String
        # @param SearchValue: 额外检索条件（JSON字符串）
        # @type SearchValue: String
        # @param By: 排序字段
        # @type By: String
        # @param Order: 排序方式（asc:升序,desc:降序）
        # @type Order: String
        # @param SecurityGroupId: 安全组ID
        # @type SecurityGroupId: String
        # @param Type: 实例类型,'3'是cvm实例,'4'是clb实例,'5'是eni实例,'6'是云数据库
        # @type Type: String

        attr_accessor :Offset, :Limit, :Area, :SearchValue, :By, :Order, :SecurityGroupId, :Type

        def initialize(offset=nil, limit=nil, area=nil, searchvalue=nil, by=nil, order=nil, securitygroupid=nil, type=nil)
          @Offset = offset
          @Limit = limit
          @Area = area
          @SearchValue = searchvalue
          @By = by
          @Order = order
          @SecurityGroupId = securitygroupid
          @Type = type
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Area = params['Area']
          @SearchValue = params['SearchValue']
          @By = params['By']
          @Order = params['Order']
          @SecurityGroupId = params['SecurityGroupId']
          @Type = params['Type']
        end
      end

      # DescribeAssociatedInstanceList返回参数结构体
      class DescribeAssociatedInstanceListResponse < TencentCloud::Common::AbstractModel
        # @param Total: 实例数量
        # @type Total: Integer
        # @param Data: 实例列表
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :RequestId

        def initialize(total=nil, data=nil, requestid=nil)
          @Total = total
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              associatedinstanceinfo_tmp = AssociatedInstanceInfo.new
              associatedinstanceinfo_tmp.deserialize(i)
              @Data << associatedinstanceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBlockByIpTimesList请求参数结构体
      class DescribeBlockByIpTimesListRequest < TencentCloud::Common::AbstractModel
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param Ip: ip查询条件
        # @type Ip: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param Direction: 方向
        # @type Direction: String
        # @param EdgeId: vpc间防火墙开关边id
        # @type EdgeId: String
        # @param LogSource: 日志来源 move：vpc间防火墙
        # @type LogSource: String
        # @param Source: 来源
        # @type Source: String
        # @param Zone: 地域
        # @type Zone: String

        attr_accessor :EndTime, :Ip, :StartTime, :Direction, :EdgeId, :LogSource, :Source, :Zone

        def initialize(endtime=nil, ip=nil, starttime=nil, direction=nil, edgeid=nil, logsource=nil, source=nil, zone=nil)
          @EndTime = endtime
          @Ip = ip
          @StartTime = starttime
          @Direction = direction
          @EdgeId = edgeid
          @LogSource = logsource
          @Source = source
          @Zone = zone
        end

        def deserialize(params)
          @EndTime = params['EndTime']
          @Ip = params['Ip']
          @StartTime = params['StartTime']
          @Direction = params['Direction']
          @EdgeId = params['EdgeId']
          @LogSource = params['LogSource']
          @Source = params['Source']
          @Zone = params['Zone']
        end
      end

      # DescribeBlockByIpTimesList返回参数结构体
      class DescribeBlockByIpTimesListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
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
              ipstatic_tmp = IpStatic.new
              ipstatic_tmp.deserialize(i)
              @Data << ipstatic_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBlockIgnoreList请求参数结构体
      class DescribeBlockIgnoreListRequest < TencentCloud::Common::AbstractModel
        # @param By: 排序列：EndTime结束时间，StartTime开始时间，MatchTimes命中次数
        # @type By: String
        # @param Direction: 方向：1互联网入站，0互联网出站，3内网，空 全部方向
        # @type Direction: String
        # @param Limit: 单页数量
        # @type Limit: Integer
        # @param Offset: 页偏移量
        # @type Offset: Integer
        # @param Order: 排序类型：desc降序，asc正序
        # @type Order: String
        # @param RuleType: 规则类型：1封禁，2放通
        # @type RuleType: Integer
        # @param SearchValue: 搜索参数，json格式字符串，空则传"{}"，域名：domain，危险等级：level，放通原因：ignore_reason，安全事件来源：rule_source，地理位置：address，模糊搜索：common
        # @type SearchValue: String
        # @param ShowType: blocklist 封禁列表
        # whitelist 白名单列表
        # @type ShowType: String

        attr_accessor :By, :Direction, :Limit, :Offset, :Order, :RuleType, :SearchValue, :ShowType

        def initialize(by=nil, direction=nil, limit=nil, offset=nil, order=nil, ruletype=nil, searchvalue=nil, showtype=nil)
          @By = by
          @Direction = direction
          @Limit = limit
          @Offset = offset
          @Order = order
          @RuleType = ruletype
          @SearchValue = searchvalue
          @ShowType = showtype
        end

        def deserialize(params)
          @By = params['By']
          @Direction = params['Direction']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @RuleType = params['RuleType']
          @SearchValue = params['SearchValue']
          @ShowType = params['ShowType']
        end
      end

      # DescribeBlockIgnoreList返回参数结构体
      class DescribeBlockIgnoreListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 列表数据
        # @type Data: Array
        # @param ReturnCode: 状态值，0：查询成功，非0：查询失败
        # @type ReturnCode: Integer
        # @param ReturnMsg: 状态信息，success：查询成功，fail：查询失败
        # @type ReturnMsg: String
        # @param RuleTypeDataList: 对应规则类型的数量，示例：[0,122,30,55,12,232,0]，封禁0个，IP地址122个，域名30个，威胁情报55个，资产实例12个，自定义策略232个，入侵防御规则0个
        # @type RuleTypeDataList: Array
        # @param SourceList: 安全事件来源下拉框
        # @type SourceList: Array
        # @param Total: 查询结果总数，用于分页
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :ReturnCode, :ReturnMsg, :RuleTypeDataList, :SourceList, :Total, :RequestId

        def initialize(data=nil, returncode=nil, returnmsg=nil, ruletypedatalist=nil, sourcelist=nil, total=nil, requestid=nil)
          @Data = data
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RuleTypeDataList = ruletypedatalist
          @SourceList = sourcelist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              blockignorerule_tmp = BlockIgnoreRule.new
              blockignorerule_tmp.deserialize(i)
              @Data << blockignorerule_tmp
            end
          end
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RuleTypeDataList = params['RuleTypeDataList']
          @SourceList = params['SourceList']
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBlockList请求参数结构体
      class DescribeBlockListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 长度
        # @type Limit: Integer
        # @param StatTimeSpan: 频率类型
        # @type StatTimeSpan: Integer
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param SearchValue: 查询条件
        # @type SearchValue: String
        # @param Order: 升序降序
        # @type Order: String
        # @param By: 排序字段
        # @type By: String
        # @param Direction: 方向 1 入 0出
        # @type Direction: String
        # @param ByPass: 是否处置 1处置 0不是
        # @type ByPass: String
        # @param Source: 来源
        # @type Source: String
        # @param Country: 国家 1国内
        # @type Country: String
        # @param AssetId: 资产id
        # @type AssetId: String
        # @param LogSource: 日志来源 move：vpc间防火墙
        # @type LogSource: String

        attr_accessor :Offset, :Limit, :StatTimeSpan, :StartTime, :EndTime, :SearchValue, :Order, :By, :Direction, :ByPass, :Source, :Country, :AssetId, :LogSource

        def initialize(offset=nil, limit=nil, stattimespan=nil, starttime=nil, endtime=nil, searchvalue=nil, order=nil, by=nil, direction=nil, bypass=nil, source=nil, country=nil, assetid=nil, logsource=nil)
          @Offset = offset
          @Limit = limit
          @StatTimeSpan = stattimespan
          @StartTime = starttime
          @EndTime = endtime
          @SearchValue = searchvalue
          @Order = order
          @By = by
          @Direction = direction
          @ByPass = bypass
          @Source = source
          @Country = country
          @AssetId = assetid
          @LogSource = logsource
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @StatTimeSpan = params['StatTimeSpan']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @SearchValue = params['SearchValue']
          @Order = params['Order']
          @By = params['By']
          @Direction = params['Direction']
          @ByPass = params['ByPass']
          @Source = params['Source']
          @Country = params['Country']
          @AssetId = params['AssetId']
          @LogSource = params['LogSource']
        end
      end

      # DescribeBlockList返回参数结构体
      class DescribeBlockListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 阻断记录集合
        # @type Data: Array
        # @param TopData: 置顶阻断记录集合
        # @type TopData: Array
        # @param Total: 数量
        # @type Total: Integer
        # @param TopCount: 置顶数量
        # @type TopCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :TopData, :Total, :TopCount, :RequestId

        def initialize(data=nil, topdata=nil, total=nil, topcount=nil, requestid=nil)
          @Data = data
          @TopData = topdata
          @Total = total
          @TopCount = topcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              blockinfo_tmp = BlockInfo.new
              blockinfo_tmp.deserialize(i)
              @Data << blockinfo_tmp
            end
          end
          unless params['TopData'].nil?
            @TopData = []
            params['TopData'].each do |i|
              blockinfo_tmp = BlockInfo.new
              blockinfo_tmp.deserialize(i)
              @TopData << blockinfo_tmp
            end
          end
          @Total = params['Total']
          @TopCount = params['TopCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBlockStaticList请求参数结构体
      class DescribeBlockStaticListRequest < TencentCloud::Common::AbstractModel
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param QueryType: 列表类型，只能是下面三种之一：port、address、ip
        # @type QueryType: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param Top: top数
        # @type Top: Integer
        # @param SearchValue: 查询条件
        # @type SearchValue: String

        attr_accessor :EndTime, :QueryType, :StartTime, :Top, :SearchValue

        def initialize(endtime=nil, querytype=nil, starttime=nil, top=nil, searchvalue=nil)
          @EndTime = endtime
          @QueryType = querytype
          @StartTime = starttime
          @Top = top
          @SearchValue = searchvalue
        end

        def deserialize(params)
          @EndTime = params['EndTime']
          @QueryType = params['QueryType']
          @StartTime = params['StartTime']
          @Top = params['Top']
          @SearchValue = params['SearchValue']
        end
      end

      # DescribeBlockStaticList返回参数结构体
      class DescribeBlockStaticListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询结果
        # @type Data: Array
        # @param Status: 异步查询状态，1查询执行中，0查询已结束
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Status, :RequestId

        def initialize(data=nil, status=nil, requestid=nil)
          @Data = data
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              staticinfo_tmp = StaticInfo.new
              staticinfo_tmp.deserialize(i)
              @Data << staticinfo_tmp
            end
          end
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCcnAssociatedInstances请求参数结构体
      class DescribeCcnAssociatedInstancesRequest < TencentCloud::Common::AbstractModel
        # @param CcnId: <p>云联网ID</p>
        # @type CcnId: String

        attr_accessor :CcnId

        def initialize(ccnid=nil)
          @CcnId = ccnid
        end

        def deserialize(params)
          @CcnId = params['CcnId']
        end
      end

      # DescribeCcnAssociatedInstances返回参数结构体
      class DescribeCcnAssociatedInstancesResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>实例总数</p>
        # @type Total: Integer
        # @param CcnAssociatedInstances: <p>云联网关联的实例信息</p>
        # @type CcnAssociatedInstances: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :CcnAssociatedInstances, :RequestId

        def initialize(total=nil, ccnassociatedinstances=nil, requestid=nil)
          @Total = total
          @CcnAssociatedInstances = ccnassociatedinstances
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['CcnAssociatedInstances'].nil?
            @CcnAssociatedInstances = []
            params['CcnAssociatedInstances'].each do |i|
              ccnassociatedinstance_tmp = CcnAssociatedInstance.new
              ccnassociatedinstance_tmp.deserialize(i)
              @CcnAssociatedInstances << ccnassociatedinstance_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCcnInstanceRegionStatus请求参数结构体
      class DescribeCcnInstanceRegionStatusRequest < TencentCloud::Common::AbstractModel
        # @param CcnId: <p>云联网ID</p>
        # @type CcnId: String
        # @param InstanceIds: <p>要查询引流网络部署状态的云联网关联的实例ID列表</p>
        # @type InstanceIds: Array
        # @param RoutingMode: <p>引流路由方法 0:多路由表, 1:策略路由</p>
        # @type RoutingMode: Integer

        attr_accessor :CcnId, :InstanceIds, :RoutingMode

        def initialize(ccnid=nil, instanceids=nil, routingmode=nil)
          @CcnId = ccnid
          @InstanceIds = instanceids
          @RoutingMode = routingmode
        end

        def deserialize(params)
          @CcnId = params['CcnId']
          @InstanceIds = params['InstanceIds']
          @RoutingMode = params['RoutingMode']
        end
      end

      # DescribeCcnInstanceRegionStatus返回参数结构体
      class DescribeCcnInstanceRegionStatusResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>地域总数量</p>
        # @type Total: Integer
        # @param RegionFwStatus: <p>地域防火墙引流网络状态列表</p>
        # @type RegionFwStatus: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :RegionFwStatus, :RequestId

        def initialize(total=nil, regionfwstatus=nil, requestid=nil)
          @Total = total
          @RegionFwStatus = regionfwstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['RegionFwStatus'].nil?
            @RegionFwStatus = []
            params['RegionFwStatus'].each do |i|
              regionfwstatus_tmp = RegionFwStatus.new
              regionfwstatus_tmp.deserialize(i)
              @RegionFwStatus << regionfwstatus_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCcnVpcFwPolicyLimit请求参数结构体
      class DescribeCcnVpcFwPolicyLimitRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCcnVpcFwPolicyLimit返回参数结构体
      class DescribeCcnVpcFwPolicyLimitResponse < TencentCloud::Common::AbstractModel
        # @param CcnPolicyInterconnectPairLenLimit: <p>支持的引流策略数量（最外层总条数）</p>
        # @type CcnPolicyInterconnectPairLenLimit: Integer
        # @param CcnPolicyGroupLenLimit: <p>单条引流策略中单组的最大配置数量（内层单组总条数）</p>
        # @type CcnPolicyGroupLenLimit: Integer
        # @param CcnPolicyCidrLenLimit: <p>接入的实例网段长度（网段数量）限制</p>
        # @type CcnPolicyCidrLenLimit: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CcnPolicyInterconnectPairLenLimit, :CcnPolicyGroupLenLimit, :CcnPolicyCidrLenLimit, :RequestId

        def initialize(ccnpolicyinterconnectpairlenlimit=nil, ccnpolicygrouplenlimit=nil, ccnpolicycidrlenlimit=nil, requestid=nil)
          @CcnPolicyInterconnectPairLenLimit = ccnpolicyinterconnectpairlenlimit
          @CcnPolicyGroupLenLimit = ccnpolicygrouplenlimit
          @CcnPolicyCidrLenLimit = ccnpolicycidrlenlimit
          @RequestId = requestid
        end

        def deserialize(params)
          @CcnPolicyInterconnectPairLenLimit = params['CcnPolicyInterconnectPairLenLimit']
          @CcnPolicyGroupLenLimit = params['CcnPolicyGroupLenLimit']
          @CcnPolicyCidrLenLimit = params['CcnPolicyCidrLenLimit']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCcnVpcFwSwitch请求参数结构体
      class DescribeCcnVpcFwSwitchRequest < TencentCloud::Common::AbstractModel
        # @param CcnId: <p>云联网ID</p>
        # @type CcnId: String

        attr_accessor :CcnId

        def initialize(ccnid=nil)
          @CcnId = ccnid
        end

        def deserialize(params)
          @CcnId = params['CcnId']
        end
      end

      # DescribeCcnVpcFwSwitch返回参数结构体
      class DescribeCcnVpcFwSwitchResponse < TencentCloud::Common::AbstractModel
        # @param InterconnectPairs: <p>互联对配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InterconnectPairs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InterconnectPairs, :RequestId

        def initialize(interconnectpairs=nil, requestid=nil)
          @InterconnectPairs = interconnectpairs
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['InterconnectPairs'].nil?
            @InterconnectPairs = []
            params['InterconnectPairs'].each do |i|
              interconnectpair_tmp = InterconnectPair.new
              interconnectpair_tmp.deserialize(i)
              @InterconnectPairs << interconnectpair_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfwAlerts请求参数结构体
      class DescribeCfwAlertsRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>告警开始时间。可选，格式 YYYY-MM-DD HH:MM:SS；默认查询最近 1 小时。</p>
        # @type StartTime: String
        # @param EndTime: <p>告警结束时间。可选，格式 YYYY-MM-DD HH:MM:SS；默认当前时间。</p>
        # @type EndTime: String
        # @param Level: <p>告警严重级别过滤。可选；枚举 low、middle、high。</p>
        # @type Level: String
        # @param Direction: <p>流量方向过滤。可选；枚举 outbound 出站、inbound 入站、lateral 横向。</p>
        # @type Direction: String
        # @param ActionStatus: <p>处置状态过滤。可选；枚举 unhandled、handled、blocked、passed、isolated、ignored。</p>
        # @type ActionStatus: String
        # @param KillChain: <p>攻击链阶段过滤。可选；枚举 recon、brute_force、delivery、exploit、c2、lateral_movement、exfiltration。</p>
        # @type KillChain: String
        # @param AttackResult: <p>攻击结果过滤。可选；枚举 attempt、success、fail、unknown。</p>
        # @type AttackResult: String
        # @param Strategy: <p>IPS 策略动作过滤。可选；枚举 observe、block。</p>
        # @type Strategy: String
        # @param EventName: <p>攻击事件名称关键字过滤。可选，例如 SQL注入、暴力破解、恶意域名访问。</p>
        # @type EventName: String
        # @param EventId: <p>精确告警事件 ID 过滤。用于指定事件的写操作前检查和写操作后核验；事件重新聚合时返回原请求 ID 和当前事件 ID。无匹配返回空结果，多匹配或定位过程异常时失败，不退化为宽查询。</p>
        # @type EventId: String
        # @param SrcIp: <p>源 IP 过滤。可选。</p>
        # @type SrcIp: String
        # @param DstIp: <p>目的 IP 过滤。可选。</p>
        # @type DstIp: String
        # @param InstanceId: <p>云资源实例 ID 过滤。可选，例如 ins-xxxxxxxx。</p>
        # @type InstanceId: String
        # @param Limit: <p>单页返回告警数。可选，默认 10，最大 50。</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移。可选，默认 0。</p>
        # @type Offset: Integer
        # @param OrderBy: <p>排序字段。可选，默认 EndTime；枚举 EndTime、StartTime、Count。排序字段。可选，默认 EndTime；枚举 EndTime、StartTime、Count；Count 表示按单个聚合告警事件的告警发生次数/命中次数排序，对应返回中的 occurrence_count</p>
        # @type OrderBy: String
        # @param Order: <p>排序方向。可选，默认 desc；枚举 desc、asc。</p>
        # @type Order: String

        attr_accessor :StartTime, :EndTime, :Level, :Direction, :ActionStatus, :KillChain, :AttackResult, :Strategy, :EventName, :EventId, :SrcIp, :DstIp, :InstanceId, :Limit, :Offset, :OrderBy, :Order

        def initialize(starttime=nil, endtime=nil, level=nil, direction=nil, actionstatus=nil, killchain=nil, attackresult=nil, strategy=nil, eventname=nil, eventid=nil, srcip=nil, dstip=nil, instanceid=nil, limit=nil, offset=nil, orderby=nil, order=nil)
          @StartTime = starttime
          @EndTime = endtime
          @Level = level
          @Direction = direction
          @ActionStatus = actionstatus
          @KillChain = killchain
          @AttackResult = attackresult
          @Strategy = strategy
          @EventName = eventname
          @EventId = eventid
          @SrcIp = srcip
          @DstIp = dstip
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
          @OrderBy = orderby
          @Order = order
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Level = params['Level']
          @Direction = params['Direction']
          @ActionStatus = params['ActionStatus']
          @KillChain = params['KillChain']
          @AttackResult = params['AttackResult']
          @Strategy = params['Strategy']
          @EventName = params['EventName']
          @EventId = params['EventId']
          @SrcIp = params['SrcIp']
          @DstIp = params['DstIp']
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderBy = params['OrderBy']
          @Order = params['Order']
        end
      end

      # DescribeCfwAlerts返回参数结构体
      class DescribeCfwAlertsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询结果。UTF-8 JSON object 字符串；调用方需解析 Response.Data。</p>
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

      # DescribeCfwAnalysisData请求参数结构体
      class DescribeCfwAnalysisDataRequest < TencentCloud::Common::AbstractModel
        # @param Scenario: 分析场景。必填。full_traffic 表示全流量深度分析；east_west 表示东西向流量分析；alert_comprehensive 表示告警综合分析；asset_exposure 表示资产暴露面分析；access_troubleshoot 表示访问阻断排障分析。
        # @type Scenario: String
        # @param StartTime: 查询开始时间。可选，格式 YYYY-MM-DD HH:MM:SS；不传时默认查询最近 7 天。
        # @type StartTime: String
        # @param EndTime: 查询结束时间。可选，格式 YYYY-MM-DD HH:MM:SS；不传时默认当前时间。
        # @type EndTime: String
        # @param ObjectType: 分析对象类型。可选，默认 user；user 表示租户全局，asset 表示资产上下文，vpc 表示 VPC 上下文，domain 表示域名上下文。选择非 user 时建议同时传 ObjectId 以限定具体对象；当前未传 ObjectId 时仍按该对象类型执行宽查询。
        # @type ObjectType: String
        # @param ObjectId: 分析对象标识。ObjectType 为 asset、vpc 或 domain 时可传，用于限定具体 IP、实例 ID、VPC ID 或域名；当前为可选参数，省略时不会按具体对象过滤。
        # @type ObjectId: String
        # @param Target: 目标 IP 或域名过滤。可选，常用于 access_troubleshoot，也可用于其他 Scenario；传入后优先于 ObjectType/ObjectId，并对该场景全部分析段追加源 IP、目的 IP 或目的域名过滤。
        # @type Target: String
        # @param SkipSections: 需要跳过的分析段名称列表。可选；不传或传空数组时执行该场景全部分析段。full_traffic 支持 beacon、dns_large、dns_dga、dns_dga_fine、dns_tunnel、icmp_tunnel、mining、p2p、remote_tool、file_transfer、high_risk_outbound、lateral_baseline、vpc_sensitive、smb_write、outbound_baseline、inbound_high_risk、tls_expired、tls_self_signed、first_seen_ip、first_seen_country、first_seen_port；east_west 支持 vpc_inter_vpc、subnet_inter、service_port、lateral_baseline、vpc_sensitive、smb_write、database_lateral；alert_comprehensive 支持 outbound_baseline、lateral_baseline、beacon、inbound_high_risk、first_seen_ip、first_seen_country、first_seen_port；asset_exposure 支持 inbound_high_risk、tls_expired、tls_self_signed、high_risk_outbound；access_troubleshoot 支持 acl_border_block、acl_nat_block、acl_vpc_block、ips_block。传入当前 Scenario 不支持的名称会返回 InvalidParameter。
        # @type SkipSections: Array

        attr_accessor :Scenario, :StartTime, :EndTime, :ObjectType, :ObjectId, :Target, :SkipSections

        def initialize(scenario=nil, starttime=nil, endtime=nil, objecttype=nil, objectid=nil, target=nil, skipsections=nil)
          @Scenario = scenario
          @StartTime = starttime
          @EndTime = endtime
          @ObjectType = objecttype
          @ObjectId = objectid
          @Target = target
          @SkipSections = skipsections
        end

        def deserialize(params)
          @Scenario = params['Scenario']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ObjectType = params['ObjectType']
          @ObjectId = params['ObjectId']
          @Target = params['Target']
          @SkipSections = params['SkipSections']
        end
      end

      # DescribeCfwAnalysisData返回参数结构体
      class DescribeCfwAnalysisDataResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询结果。Response.Data 是 UTF-8 JSON object 字符串，调用方需要二次 JSON 解析。status 取值为 success、partial 或 error。section 查询失败时，error 只返回固定安全摘要，不包含底层服务内部信息。示例仅展示一个代表性 section；实际返回包含当前场景全部未跳过的 section；summary 包含 total_findings、high_risk_count 和 data_coverage，metadata 包含 scenario、time_range、object 和 query_stats，query_stats 包含 total_queries、successful 和 failed。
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

      # DescribeCfwAssets请求参数结构体
      class DescribeCfwAssetsRequest < TencentCloud::Common::AbstractModel
        # @param AssetType: <p>资产类型。可选，默认 host；枚举 host 主机资产、vpc VPC 网络、subnet 子网。</p>
        # @type AssetType: String
        # @param InstanceId: <p>实例 ID 过滤。可选，适用于 host；可通过不传此过滤条件调用本接口 DescribeCfwAssets 查询纳管资产列表获取，或通过对应云产品列表接口（如 CVM 的 DescribeInstances）及控制台查看。</p>
        # @type InstanceId: String
        # @param InstanceType: <p>实例类型过滤。可选，适用于 host；常见值包括 CVM、CLB、ENI、POD、MYSQL、REDIS、MARIADB、NAT、VPN、HAVIP、NATFW、GAAP、DC。</p>
        # @type InstanceType: String
        # @param Ip: <p>IP 地址过滤。可选，支持部分匹配；适用于 host。</p>
        # @type Ip: String
        # @param Limit: <p>最大返回资产数。可选，默认 100，最大 1000。</p>
        # @type Limit: Integer
        # @param NextToken: <p>上一页 Response.Data 返回的不透明资产或指纹续查 token。首次查询不传；续查时只传 NextToken，不能同时传 AssetType、过滤条件或 Limit。调用方无需区分 token 类型；无效、篡改或租户不匹配会被拒绝。</p>
        # @type NextToken: String
        # @param SubnetId: <p>子网 ID 过滤。可选，适用于 host、subnet；可通过私有网络 DescribeSubnets 接口查询获取，或在私有网络控制台子网页查看。</p>
        # @type SubnetId: String
        # @param VpcId: <p>VPC ID 过滤。可选，适用于 host、vpc、subnet；可通过私有网络 DescribeVpcs 接口查询获取，或在私有网络控制台查看。</p>
        # @type VpcId: String

        attr_accessor :AssetType, :InstanceId, :InstanceType, :Ip, :Limit, :NextToken, :SubnetId, :VpcId

        def initialize(assettype=nil, instanceid=nil, instancetype=nil, ip=nil, limit=nil, nexttoken=nil, subnetid=nil, vpcid=nil)
          @AssetType = assettype
          @InstanceId = instanceid
          @InstanceType = instancetype
          @Ip = ip
          @Limit = limit
          @NextToken = nexttoken
          @SubnetId = subnetid
          @VpcId = vpcid
        end

        def deserialize(params)
          @AssetType = params['AssetType']
          @InstanceId = params['InstanceId']
          @InstanceType = params['InstanceType']
          @Ip = params['Ip']
          @Limit = params['Limit']
          @NextToken = params['NextToken']
          @SubnetId = params['SubnetId']
          @VpcId = params['VpcId']
        end
      end

      # DescribeCfwAssets返回参数结构体
      class DescribeCfwAssetsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询结果。UTF-8 JSON object 字符串；调用方需解析 Response.Data。</p>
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

      # DescribeCfwEips请求参数结构体
      class DescribeCfwEipsRequest < TencentCloud::Common::AbstractModel
        # @param Mode: <p>1：cfw接入模式，目前仅支持接入模式实例</p>
        # @type Mode: Integer
        # @param NatGatewayId: <p>ALL：查询所有弹性公网ip；nat-xxxxx：接入模式场景指定 NAT 网关的弹性公网ip，NAT 网关 ID 可通过私有网络 DescribeNatGateways 接口查询获取，或在私有网络控制台 NAT 网关页查看</p>
        # @type NatGatewayId: String
        # @param CfwInstance: <p>防火墙实例id，当前仅支持接入模式的实例，该字段必填</p>
        # @type CfwInstance: String

        attr_accessor :Mode, :NatGatewayId, :CfwInstance

        def initialize(mode=nil, natgatewayid=nil, cfwinstance=nil)
          @Mode = mode
          @NatGatewayId = natgatewayid
          @CfwInstance = cfwinstance
        end

        def deserialize(params)
          @Mode = params['Mode']
          @NatGatewayId = params['NatGatewayId']
          @CfwInstance = params['CfwInstance']
        end
      end

      # DescribeCfwEips返回参数结构体
      class DescribeCfwEipsResponse < TencentCloud::Common::AbstractModel
        # @param NatFwEipList: <p>返回值信息</p>
        # @type NatFwEipList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NatFwEipList, :RequestId

        def initialize(natfweiplist=nil, requestid=nil)
          @NatFwEipList = natfweiplist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NatFwEipList'].nil?
            @NatFwEipList = []
            params['NatFwEipList'].each do |i|
              natfweipsinfo_tmp = NatFwEipsInfo.new
              natfweipsinfo_tmp.deserialize(i)
              @NatFwEipList << natfweipsinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfwInsStatus请求参数结构体
      class DescribeCfwInsStatusRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCfwInsStatus返回参数结构体
      class DescribeCfwInsStatusResponse < TencentCloud::Common::AbstractModel
        # @param CfwInsStatus: <p>防火墙实例运行状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CfwInsStatus: Array
        # @param TotalCount: <p>符合条件的防火墙实例运行状态总条数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CfwInsStatus, :TotalCount, :RequestId

        def initialize(cfwinsstatus=nil, totalcount=nil, requestid=nil)
          @CfwInsStatus = cfwinsstatus
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CfwInsStatus'].nil?
            @CfwInsStatus = []
            params['CfwInsStatus'].each do |i|
              cfwinsstatus_tmp = CfwInsStatus.new
              cfwinsstatus_tmp.deserialize(i)
              @CfwInsStatus << cfwinsstatus_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCfwLogs请求参数结构体
      class DescribeCfwLogsRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 单页返回条数。首次查询可选，默认 100；取值 1 至 1000；使用 NextToken 续查时不能传。
        # @type Limit: Integer
        # @param LogType: 日志类型。首次查询必填；使用 NextToken 续查时不能传。cfw_netflow_border=互联网边界流量，cfw_netflow_vpc=VPC 东西向流量，cfw_netflow_nat=NAT 防火墙流量，cfw_netflow_nta=NDR/NTA 流量，cfw_netflow_dns=DNS 防火墙日志，cfw_rule_threatinfo=入侵防御/威胁情报告警，cfw_rule_acl=互联网边界访问控制日志，cfw_rule_vpc_acl=VPC 访问控制日志，cfw_rule_nat_acl=NAT 访问控制日志，cfw_ndr_subject_risk=NDR 专题风险，cfw_ndr_dataleak_entry=NDR 敏感数据泄露，cfw_ndr_ai_audit=NDR AI 应用识别与大模型调用审计，cfw_feature_collect=统计特征与基线异常，cfw_behavior_collect=Beacon/DNS/端口/证书/VPC 互访行为，operate_log_all=操作审计日志。
        # @type LogType: String
        # @param NextToken: 上一页 Response.Data 返回的不透明续查 token。首次查询不传；续查时只传 NextToken。无效、篡改或租户不匹配会被拒绝。
        # @type NextToken: String
        # @param Query: 日志过滤表达式。默认 * 表示不过滤；例如 src_ip:1.1.1.1。可查询字段随 LogType 变化，应优先使用对应 Items 中已返回的字段名，不要猜测不存在的字段；使用 NextToken 续查时不能传。
        # @type Query: String
        # @param StartTime: 查询起始时间。支持 RFC3339、YYYY-MM-DD HH:MM:SS、YYYY-MM-DD 或 Unix 时间戳；传入后从该时间向后查询 TimeRange；使用 NextToken 续查时不能传。
        # @type StartTime: String
        # @param TimeRange: 查询时间范围。默认 1h；格式为正整数加单位 m/h/d，例如 5m、1h、24h、7d；使用 NextToken 续查时不能传。
        # @type TimeRange: String

        attr_accessor :Limit, :LogType, :NextToken, :Query, :StartTime, :TimeRange

        def initialize(limit=nil, logtype=nil, nexttoken=nil, query=nil, starttime=nil, timerange=nil)
          @Limit = limit
          @LogType = logtype
          @NextToken = nexttoken
          @Query = query
          @StartTime = starttime
          @TimeRange = timerange
        end

        def deserialize(params)
          @Limit = params['Limit']
          @LogType = params['LogType']
          @NextToken = params['NextToken']
          @Query = params['Query']
          @StartTime = params['StartTime']
          @TimeRange = params['TimeRange']
        end
      end

      # DescribeCfwLogs返回参数结构体
      class DescribeCfwLogsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询结果。UTF-8 JSON object 字符串；调用方需解析 Response.Data。Items 是当前页日志数组，字段随 LogType 变化；TotalCount 是当前页返回条数，Limit 是页大小，LogType 和 TimeWindow 回显查询范围。HasMore=true 时必须保存并原样使用 NextToken 续查；HasMore=false 时分页结束。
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

      # DescribeCfwRiskOverview请求参数结构体
      class DescribeCfwRiskOverviewRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>自定义开始时间。可选，格式 YYYY-MM-DD HH:MM:SS；必须和 EndTime 同时传。</p>
        # @type StartTime: String
        # @param EndTime: <p>自定义结束时间。可选，格式 YYYY-MM-DD HH:MM:SS；必须和 StartTime 同时传。</p>
        # @type EndTime: String

        attr_accessor :StartTime, :EndTime

        def initialize(starttime=nil, endtime=nil)
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeCfwRiskOverview返回参数结构体
      class DescribeCfwRiskOverviewResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询结果。UTF-8 JSON object 字符串；调用方需解析 Response.Data。</p>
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

      # DescribeCfwRuleOptimization请求参数结构体
      class DescribeCfwRuleOptimizationRequest < TencentCloud::Common::AbstractModel
        # @param RuleType: <p>防火墙规则类型。必填。枚举：border 互联网边界；nat NAT 边界；vpc VPC 间；enterprise_sg 企业安全组。</p>
        # @type RuleType: String
        # @param Dimensions: <p>要执行的优化维度白名单。可选，例如 D1、D2、D8；不传默认执行全部支持维度。</p>
        # @type Dimensions: Array
        # @param IdleDays: <p>长期零命中规则阈值天数。可选，默认 180。</p>
        # @type IdleDays: Integer
        # @param IpAggMin: <p>单 IP 离散过多聚合建议的最小数量。可选，默认 10。</p>
        # @type IpAggMin: Integer
        # @param IocSample: <p>可迁移 IOC 建议中返回的样例 IOC 数量上限。可选，默认 50。</p>
        # @type IocSample: Integer

        attr_accessor :RuleType, :Dimensions, :IdleDays, :IpAggMin, :IocSample

        def initialize(ruletype=nil, dimensions=nil, idledays=nil, ipaggmin=nil, iocsample=nil)
          @RuleType = ruletype
          @Dimensions = dimensions
          @IdleDays = idledays
          @IpAggMin = ipaggmin
          @IocSample = iocsample
        end

        def deserialize(params)
          @RuleType = params['RuleType']
          @Dimensions = params['Dimensions']
          @IdleDays = params['IdleDays']
          @IpAggMin = params['IpAggMin']
          @IocSample = params['IocSample']
        end
      end

      # DescribeCfwRuleOptimization返回参数结构体
      class DescribeCfwRuleOptimizationResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询结果。UTF-8 JSON object 字符串；调用方需解析 Response.Data。</p>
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

      # DescribeCfwRules请求参数结构体
      class DescribeCfwRulesRequest < TencentCloud::Common::AbstractModel
        # @param RuleType: <p>规则域。必填。枚举：border 互联网边界；nat NAT 边界；vpc VPC 间；enterprise_sg 企业安全组；intrusion_prevention 入侵防御。RuleType=intrusion_prevention 时还必须传 ListType。</p>
        # @type RuleType: String
        # @param ListType: <p>入侵防御列表类型。仅 RuleType=intrusion_prevention 时使用并必填。blocklist 表示封禁列表，whitelist 表示白名单策略，isolate 表示隔离列表。</p>
        # @type ListType: String
        # @param Direction: <p>访问方向过滤。可选。0 表示出站，1 表示入站；不传则不过滤。RuleType=intrusion_prevention 时不支持。</p>
        # @type Direction: Integer
        # @param RuleAction: <p>规则动作过滤。可选。0 表示观察，1 表示阻断，2 表示放行；不传则不过滤。</p>
        # @type RuleAction: Integer
        # @param Enabled: <p>启用状态过滤。可选。默认只返回启用规则；传 false 只查询禁用规则。</p>
        # @type Enabled: Boolean
        # @param IncludeDisabled: <p>是否同时包含启用和禁用规则。可选。true 表示包含两类；不能和 Enabled 同时使用。</p>
        # @type IncludeDisabled: Boolean
        # @param RuleId: <p>精确规则 ID 过滤。可选。用于按数值规则标识定位单条规则。</p>
        # @type RuleId: Integer
        # @param RuleUuid: <p>精确公开规则标识过滤。可选。推荐在用户提供规则标识时使用。</p>
        # @type RuleUuid: String
        # @param Protocol: <p>协议过滤。可选。例如 TCP、UDP、ICMP、HTTP、HTTPS、ANY；不传则不过滤。</p>
        # @type Protocol: String
        # @param SrcIp: <p>源地址或源内容关键字过滤。可选，支持模糊匹配。</p>
        # @type SrcIp: String
        # @param DstIp: <p>目的地址、目的域名或目的内容关键字过滤。可选，支持模糊匹配。</p>
        # @type DstIp: String
        # @param Description: <p>规则描述关键字过滤。可选。</p>
        # @type Description: String
        # @param Keyword: <p>入侵防御列表关键字搜索。可选，最大 100 字符。blocklist 搜索 ioc/address/comment/rule_source；whitelist 搜索 rule_name/ioc/comment/src_ip/dst_ip；isolate 搜索实例、公网 IP、内网 IP、VPC、地域。</p>
        # @type Keyword: String
        # @param InstanceId: <p>精确实例 ID 过滤。仅 RuleType=intrusion_prevention 且 ListType=isolate 时使用；写操作前后核验应使用该参数而不是 Keyword。</p>
        # @type InstanceId: String
        # @param ExpandNames: <p>是否展开模板、资产组、实例等名称。可选，默认 true；传 false 返回原始标识。</p>
        # @type ExpandNames: Boolean
        # @param Limit: <p>单页返回规则数。可选，默认 100，最大 1000。</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移。可选，默认 0。</p>
        # @type Offset: Integer

        attr_accessor :RuleType, :ListType, :Direction, :RuleAction, :Enabled, :IncludeDisabled, :RuleId, :RuleUuid, :Protocol, :SrcIp, :DstIp, :Description, :Keyword, :InstanceId, :ExpandNames, :Limit, :Offset

        def initialize(ruletype=nil, listtype=nil, direction=nil, ruleaction=nil, enabled=nil, includedisabled=nil, ruleid=nil, ruleuuid=nil, protocol=nil, srcip=nil, dstip=nil, description=nil, keyword=nil, instanceid=nil, expandnames=nil, limit=nil, offset=nil)
          @RuleType = ruletype
          @ListType = listtype
          @Direction = direction
          @RuleAction = ruleaction
          @Enabled = enabled
          @IncludeDisabled = includedisabled
          @RuleId = ruleid
          @RuleUuid = ruleuuid
          @Protocol = protocol
          @SrcIp = srcip
          @DstIp = dstip
          @Description = description
          @Keyword = keyword
          @InstanceId = instanceid
          @ExpandNames = expandnames
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @RuleType = params['RuleType']
          @ListType = params['ListType']
          @Direction = params['Direction']
          @RuleAction = params['RuleAction']
          @Enabled = params['Enabled']
          @IncludeDisabled = params['IncludeDisabled']
          @RuleId = params['RuleId']
          @RuleUuid = params['RuleUuid']
          @Protocol = params['Protocol']
          @SrcIp = params['SrcIp']
          @DstIp = params['DstIp']
          @Description = params['Description']
          @Keyword = params['Keyword']
          @InstanceId = params['InstanceId']
          @ExpandNames = params['ExpandNames']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeCfwRules返回参数结构体
      class DescribeCfwRulesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询结果。UTF-8 JSON object 字符串；调用方需解析 Response.Data。</p>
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

      # DescribeCfwStatusMonitor请求参数结构体
      class DescribeCfwStatusMonitorRequest < TencentCloud::Common::AbstractModel
        # @param Op: 操作类型。describe_scene 表示发现场景和二级下拉选项；fetch_scene 表示获取具体场景快照。必填。
        # @type Op: String
        # @param FirewallType: 防火墙场景类型。支持 internet_edge（互联网边界防火墙）、nat_cluster（NAT边界防火墙-集群）、nat_ha（NAT边界防火墙-主备）、vpc_cluster（VPC边界防火墙-集群）、vpc_ha（VPC边界防火墙-主备）。必填。
        # @type FirewallType: String
        # @param SelectionId: 二级下拉选项 ID。fetch_scene 按需传入，值来自 describe_scene 返回的 selection.available_options[].id；internet_edge 为地域，NAT 为实例 ID，VPC 带宽场景为防火墙组 ID；vpc_cluster 的 connections 汇总场景会忽略该参数。
        # @type SelectionId: String
        # @param SelectionName: 二级下拉显示名称。可替代 SelectionId 按名称匹配，值来自 describe_scene 返回的 selection.available_options[].name。
        # @type SelectionName: String
        # @param SelectionInstanceId: 引擎实例 ID。主要用于 vpc_ha 下一个防火墙组对应多个实例的场景，优先使用 describe_scene 返回的 selection.available_options[].instance_id；如只有 instance_ids，则从数组中选择一个字符串值。
        # @type SelectionInstanceId: String
        # @param Metric: 指标页签。fetch_scene 可传；不传时使用该场景默认值。支持 bandwidth、connections。
        # @type Metric: String
        # @param Perspective: 指标下的视角。fetch_scene 可传；不传时使用该场景默认值。支持 ip、subnet、session、switch、vpc，实际可用组合以 describe_scene 返回为准。
        # @type Perspective: String
        # @param IpScope: NAT 主备连接数 IP 视角范围。external 表示外部 IP，asset 表示资产 IP；仅 nat_ha + connections + ip 使用，其他组合传入将返回 InvalidParameter。
        # @type IpScope: String
        # @param TimePreset: 预设时间范围。默认 24h；fetch_scene 使用。支持 5m、15m、30m、1h、6h、24h、3d、7d、30d、today、yesterday、day_before_yesterday、this_week、last_week、this_month。
        # @type TimePreset: String
        # @param StartTime: 自定义开始时间。格式 YYYY-MM-DD HH:MM:SS；必须与 EndTime 同时传，最大跨度 30 天。
        # @type StartTime: String
        # @param EndTime: 自定义结束时间。格式 YYYY-MM-DD HH:MM:SS；必须与 StartTime 同时传，最大跨度 30 天。
        # @type EndTime: String
        # @param Page: 页码，从 1 开始。默认 1；fetch_scene 列表视角使用。
        # @type Page: Integer
        # @param Limit: 每页条数。默认 10，取值 1 至 100；fetch_scene 列表视角使用。
        # @type Limit: Integer
        # @param OverviewOnly: 是否只获取概览数据。true 时 fetch_scene 只请求 overview，跳过 table/detail，适合只看场景快照汇总。
        # @type OverviewOnly: Boolean
        # @param Offset: 原始偏移量覆盖。可选，传入后覆盖 Page 计算结果；取值 0 至 10000。
        # @type Offset: Integer
        # @param SortBy: 排序字段。可选。互联网边界 IP、NAT IP/子网视角支持 InputMax、OutputMax；VPC switch 视角支持 SwitchName；VPC ip/vpc 视角支持 FlowMax；其他组合不要传。
        # @type SortBy: String
        # @param SortOrder: 排序方向。默认 desc；支持 asc、desc。
        # @type SortOrder: String
        # @param Filters: 过滤条件列表。保留字段；当前公开 fetch_scene 场景均不支持，调用方不要传。
        # @type Filters: Array

        attr_accessor :Op, :FirewallType, :SelectionId, :SelectionName, :SelectionInstanceId, :Metric, :Perspective, :IpScope, :TimePreset, :StartTime, :EndTime, :Page, :Limit, :OverviewOnly, :Offset, :SortBy, :SortOrder, :Filters

        def initialize(op=nil, firewalltype=nil, selectionid=nil, selectionname=nil, selectioninstanceid=nil, metric=nil, perspective=nil, ipscope=nil, timepreset=nil, starttime=nil, endtime=nil, page=nil, limit=nil, overviewonly=nil, offset=nil, sortby=nil, sortorder=nil, filters=nil)
          @Op = op
          @FirewallType = firewalltype
          @SelectionId = selectionid
          @SelectionName = selectionname
          @SelectionInstanceId = selectioninstanceid
          @Metric = metric
          @Perspective = perspective
          @IpScope = ipscope
          @TimePreset = timepreset
          @StartTime = starttime
          @EndTime = endtime
          @Page = page
          @Limit = limit
          @OverviewOnly = overviewonly
          @Offset = offset
          @SortBy = sortby
          @SortOrder = sortorder
          @Filters = filters
        end

        def deserialize(params)
          @Op = params['Op']
          @FirewallType = params['FirewallType']
          @SelectionId = params['SelectionId']
          @SelectionName = params['SelectionName']
          @SelectionInstanceId = params['SelectionInstanceId']
          @Metric = params['Metric']
          @Perspective = params['Perspective']
          @IpScope = params['IpScope']
          @TimePreset = params['TimePreset']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Page = params['Page']
          @Limit = params['Limit']
          @OverviewOnly = params['OverviewOnly']
          @Offset = params['Offset']
          @SortBy = params['SortBy']
          @SortOrder = params['SortOrder']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              cfwstatusmonitorfilter_tmp = CfwStatusMonitorFilter.new
              cfwstatusmonitorfilter_tmp.deserialize(i)
              @Filters << cfwstatusmonitorfilter_tmp
            end
          end
        end
      end

      # DescribeCfwStatusMonitor返回参数结构体
      class DescribeCfwStatusMonitorResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询结果。UTF-8 JSON object 字符串；调用方需解析 Response.Data。describe_scene 的 scene 返回 metric_options、perspective_options、default_metric、default_perspective、selection_required_by_metric、selection_kind_by_metric 和 time_preset_options；selection.available_options 返回可用于 SelectionId/SelectionName/SelectionInstanceId 的选项。fetch_scene 返回选中场景的 data 快照，可能包含 overview、table 或 detail。下方示例是字段结构节选，数组仅展示代表值。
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

      # DescribeCfwSwitches请求参数结构体
      class DescribeCfwSwitchesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCfwSwitches返回参数结构体
      class DescribeCfwSwitchesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询结果。UTF-8 JSON object 字符串；调用方需解析 Response.Data。border_firewall 返回公网 IP 总数、已防护数、未防护数、操作中数量和防护率；nat_firewall、vpc_firewall 按 cluster/ha 返回实例及子开关汇总；ndr 返回已开启开关数；ips 返回当前防护模式。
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

      # DescribeClusterNatCcnFwSwitchList请求参数结构体
      class DescribeClusterNatCcnFwSwitchListRequest < TencentCloud::Common::AbstractModel
        # @param NatType: <p>NAT防火墙类型筛选，取值：nat-VPC内防护类型，nat_ccn-CCN集群模式类型，不传则同时查询两种类型</p>
        # @type NatType: String
        # @param Limit: <p>每页条数，默认100</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认0</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件列表，支持按Common（通用搜索）、InsObj（实例ID）、ObjName（实例名称）等字段过滤</p>
        # @type Filters: Array

        attr_accessor :NatType, :Limit, :Offset, :Filters

        def initialize(nattype=nil, limit=nil, offset=nil, filters=nil)
          @NatType = nattype
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @NatType = params['NatType']
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
        end
      end

      # DescribeClusterNatCcnFwSwitchList返回参数结构体
      class DescribeClusterNatCcnFwSwitchListResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>符合条件的总记录数</p>
        # @type Total: Integer
        # @param Data: <p>NAT防火墙开关详情列表</p>
        # @type Data: Array
        # @param RegionList: <p>地域列表</p>
        # @type RegionList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :RegionList, :RequestId

        def initialize(total=nil, data=nil, regionlist=nil, requestid=nil)
          @Total = total
          @Data = data
          @RegionList = regionlist
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              natfwswitchdetails_tmp = NatFwSwitchDetailS.new
              natfwswitchdetails_tmp.deserialize(i)
              @Data << natfwswitchdetails_tmp
            end
          end
          unless params['RegionList'].nil?
            @RegionList = []
            params['RegionList'].each do |i|
              filterdataobject_tmp = FilterDataObject.new
              filterdataobject_tmp.deserialize(i)
              @RegionList << filterdataobject_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterVpcFwSwitchs请求参数结构体
      class DescribeClusterVpcFwSwitchsRequest < TencentCloud::Common::AbstractModel
        # @param Index: <p>需要查询的索引，特定场景使用，可不填</p>
        # @type Index: String
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param StartTime: <p>检索的起始时间，可不传</p>
        # @type StartTime: String
        # @param EndTime: <p>检索的截止时间，可不传</p>
        # @type EndTime: String
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值</p>
        # @type Order: String
        # @param By: <p>排序所用到的字段</p>
        # @type By: String

        attr_accessor :Index, :Filters, :Limit, :Offset, :StartTime, :EndTime, :Order, :By

        def initialize(index=nil, filters=nil, limit=nil, offset=nil, starttime=nil, endtime=nil, order=nil, by=nil)
          @Index = index
          @Filters = filters
          @Limit = limit
          @Offset = offset
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Index = params['Index']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeClusterVpcFwSwitchs返回参数结构体
      class DescribeClusterVpcFwSwitchsResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总条数</p>
        # @type Total: Integer
        # @param Data: <p>防火墙开关列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param FailData: <p>开关开启失败列表</p>
        # @type FailData: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :FailData, :RequestId

        def initialize(total=nil, data=nil, faildata=nil, requestid=nil)
          @Total = total
          @Data = data
          @FailData = faildata
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              clusterswitchdetail_tmp = ClusterSwitchDetail.new
              clusterswitchdetail_tmp.deserialize(i)
              @Data << clusterswitchdetail_tmp
            end
          end
          unless params['FailData'].nil?
            @FailData = []
            params['FailData'].each do |i|
              switchfailinfo_tmp = SwitchFailInfo.new
              switchfailinfo_tmp.deserialize(i)
              @FailData << switchfailinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDefenseSwitch请求参数结构体
      class DescribeDefenseSwitchRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeDefenseSwitch返回参数结构体
      class DescribeDefenseSwitchResponse < TencentCloud::Common::AbstractModel
        # @param BasicRuleSwitch: <p>基础防御开关</p>
        # @type BasicRuleSwitch: Integer
        # @param BaselineAllSwitch: <p>安全基线开关</p>
        # @type BaselineAllSwitch: Integer
        # @param TiSwitch: <p>威胁情报开关</p>
        # @type TiSwitch: Integer
        # @param VirtualPatchSwitch: <p>虚拟补丁开关</p>
        # @type VirtualPatchSwitch: Integer
        # @param HistoryOpen: <p>是否历史开启</p>
        # @type HistoryOpen: Integer
        # @param ReturnCode: <p>状态值，0：查询成功，非0：查询失败</p>
        # @type ReturnCode: Integer
        # @param ReturnMsg: <p>状态信息，success：查询成功，fail：查询失败</p>
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BasicRuleSwitch, :BaselineAllSwitch, :TiSwitch, :VirtualPatchSwitch, :HistoryOpen, :ReturnCode, :ReturnMsg, :RequestId

        def initialize(basicruleswitch=nil, baselineallswitch=nil, tiswitch=nil, virtualpatchswitch=nil, historyopen=nil, returncode=nil, returnmsg=nil, requestid=nil)
          @BasicRuleSwitch = basicruleswitch
          @BaselineAllSwitch = baselineallswitch
          @TiSwitch = tiswitch
          @VirtualPatchSwitch = virtualpatchswitch
          @HistoryOpen = historyopen
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @BasicRuleSwitch = params['BasicRuleSwitch']
          @BaselineAllSwitch = params['BaselineAllSwitch']
          @TiSwitch = params['TiSwitch']
          @VirtualPatchSwitch = params['VirtualPatchSwitch']
          @HistoryOpen = params['HistoryOpen']
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEdgeIpSimple请求参数结构体
      class DescribeEdgeIpSimpleRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 过滤条件组合
        # @type Filters: Array
        # @param Limit: 每页条数
        # @type Limit: Integer
        # @param Offset: 偏移值
        # @type Offset: Integer
        # @param Order: desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值
        # @type Order: String
        # @param By: 排序所用到的字段
        # @type By: String

        attr_accessor :Filters, :Limit, :Offset, :Order, :By

        def initialize(filters=nil, limit=nil, offset=nil, order=nil, by=nil)
          @Filters = filters
          @Limit = limit
          @Offset = offset
          @Order = order
          @By = by
        end

        def deserialize(params)
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeEdgeIpSimple返回参数结构体
      class DescribeEdgeIpSimpleResponse < TencentCloud::Common::AbstractModel
        # @param Data: ip 开关列表
        # @type Data: Array
        # @param Total: ip 开关列表个数
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :RequestId

        def initialize(data=nil, total=nil, requestid=nil)
          @Data = data
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              edgeipinfosimple_tmp = EdgeIpInfoSimple.new
              edgeipinfosimple_tmp.deserialize(i)
              @Data << edgeipinfosimple_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnterpriseSGRuleProgress请求参数结构体
      class DescribeEnterpriseSGRuleProgressRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeEnterpriseSGRuleProgress返回参数结构体
      class DescribeEnterpriseSGRuleProgressResponse < TencentCloud::Common::AbstractModel
        # @param Progress: 0-100，代表下发进度百分比
        # @type Progress: Integer
        # @param UserStopped: 是否用户中止 用户中止返回true
        # @type UserStopped: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Progress, :UserStopped, :RequestId

        def initialize(progress=nil, userstopped=nil, requestid=nil)
          @Progress = progress
          @UserStopped = userstopped
          @RequestId = requestid
        end

        def deserialize(params)
          @Progress = params['Progress']
          @UserStopped = params['UserStopped']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnterpriseSecurityGroupRuleList请求参数结构体
      class DescribeEnterpriseSecurityGroupRuleListRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 分页每页数量
        # @type Limit: Integer
        # @param Offset: 分页当前页
        # @type Offset: Integer
        # @param Status: 启用状态 1启用 0 未启用
        # @type Status: String
        # @param Area: 地域
        # @type Area: String
        # @param Filter: 规则下发方式筛选  1 新规则和延迟下发  2  仅看新规则
        # @type Filter: Integer
        # @param SearchValue: 查询条件
        # @type SearchValue: String
        # @param SearchFilters: 查询条件新
        # @type SearchFilters: Array

        attr_accessor :Limit, :Offset, :Status, :Area, :Filter, :SearchValue, :SearchFilters

        def initialize(limit=nil, offset=nil, status=nil, area=nil, filter=nil, searchvalue=nil, searchfilters=nil)
          @Limit = limit
          @Offset = offset
          @Status = status
          @Area = area
          @Filter = filter
          @SearchValue = searchvalue
          @SearchFilters = searchfilters
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Status = params['Status']
          @Area = params['Area']
          @Filter = params['Filter']
          @SearchValue = params['SearchValue']
          unless params['SearchFilters'].nil?
            @SearchFilters = []
            params['SearchFilters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @SearchFilters << commonfilter_tmp
            end
          end
        end
      end

      # DescribeEnterpriseSecurityGroupRuleList返回参数结构体
      class DescribeEnterpriseSecurityGroupRuleListResponse < TencentCloud::Common::AbstractModel
        # @param Total: 查询结果总数
        # @type Total: Integer
        # @param AllTotal: 规则总数
        # @type AllTotal: Integer
        # @param Data: 规则列表
        # @type Data: Array
        # @param Enable: 规则列表整体启用状态
        # 取值范围 0/1/2
        # 0.表示没有启用的(可以批量启用)
        # 1.表示没有禁用的(可以批量禁用)
        # 2 表示混合情况（不可批量操作）
        # @type Enable: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :AllTotal, :Data, :Enable, :RequestId

        def initialize(total=nil, alltotal=nil, data=nil, enable=nil, requestid=nil)
          @Total = total
          @AllTotal = alltotal
          @Data = data
          @Enable = enable
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          @AllTotal = params['AllTotal']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              enterprisesecuritygroupruleruleinfo_tmp = EnterpriseSecurityGroupRuleRuleInfo.new
              enterprisesecuritygroupruleruleinfo_tmp.deserialize(i)
              @Data << enterprisesecuritygroupruleruleinfo_tmp
            end
          end
          @Enable = params['Enable']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnterpriseSecurityGroupRule请求参数结构体
      class DescribeEnterpriseSecurityGroupRuleRequest < TencentCloud::Common::AbstractModel
        # @param PageNo: 分页查询时，显示的当前页的页码。

        # 默认值为1。
        # @type PageNo: String
        # @param PageSize: 分页查询时，显示的每页数据的最大条数。

        # 可设置值最大为50。
        # @type PageSize: String
        # @param Description: 规则描述，支持通配
        # @type Description: String
        # @param DestContent: 访问目的示例：
        # net：IP/CIDR(192.168.0.2)
        # template：参数模板(ipm-dyodhpby)
        # instance：资产实例(ins-123456)
        # resourcegroup：资产分组(/全部分组/分组1/子分组1)
        # tag：资源标签({"Key":"标签key值","Value":"标签Value值"})
        # region：地域(ap-gaungzhou)
        # 支持通配
        # @type DestContent: String
        # @param Enable: 是否启用规则，默认为启用，取值：
        # true为启用，false为不启用
        # @type Enable: String
        # @param Port: 访问控制策略的端口。取值：
        # -1/-1：全部端口
        # 80：80端口
        # @type Port: String
        # @param Protocol: 协议；TCP/UDP/ICMP/ANY
        # @type Protocol: String
        # @param RuleAction: 访问控制策略中设置的流量通过云防火墙的方式。取值：
        # accept：放行
        # drop：拒绝
        # @type RuleAction: String
        # @param RuleUuid: 规则的uuid
        # @type RuleUuid: Integer
        # @param ServiceTemplateId: 端口协议类型参数模板id；协议端口模板id
        # @type ServiceTemplateId: String
        # @param SourceContent: 访问源示例：
        # net：IP/CIDR(192.168.0.2)
        # template：参数模板(ipm-dyodhpby)
        # instance：资产实例(ins-123456)
        # resourcegroup：资产分组(/全部分组/分组1/子分组1)
        # tag：资源标签({"Key":"标签key值","Value":"标签Value值"})
        # region：地域(ap-guangzhou)
        # 支持通配
        # @type SourceContent: String

        attr_accessor :PageNo, :PageSize, :Description, :DestContent, :Enable, :Port, :Protocol, :RuleAction, :RuleUuid, :ServiceTemplateId, :SourceContent

        def initialize(pageno=nil, pagesize=nil, description=nil, destcontent=nil, enable=nil, port=nil, protocol=nil, ruleaction=nil, ruleuuid=nil, servicetemplateid=nil, sourcecontent=nil)
          @PageNo = pageno
          @PageSize = pagesize
          @Description = description
          @DestContent = destcontent
          @Enable = enable
          @Port = port
          @Protocol = protocol
          @RuleAction = ruleaction
          @RuleUuid = ruleuuid
          @ServiceTemplateId = servicetemplateid
          @SourceContent = sourcecontent
        end

        def deserialize(params)
          @PageNo = params['PageNo']
          @PageSize = params['PageSize']
          @Description = params['Description']
          @DestContent = params['DestContent']
          @Enable = params['Enable']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @RuleAction = params['RuleAction']
          @RuleUuid = params['RuleUuid']
          @ServiceTemplateId = params['ServiceTemplateId']
          @SourceContent = params['SourceContent']
        end
      end

      # DescribeEnterpriseSecurityGroupRule返回参数结构体
      class DescribeEnterpriseSecurityGroupRuleResponse < TencentCloud::Common::AbstractModel
        # @param PageNo: 分页查询时，显示的当前页的页码。
        # @type PageNo: String
        # @param PageSize: 分页查询时，显示的每页数据的最大条数。
        # @type PageSize: String
        # @param Rules: 访问控制策略列表
        # @type Rules: Array
        # @param TotalCount: 访问控制策略的总数量。
        # @type TotalCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PageNo, :PageSize, :Rules, :TotalCount, :RequestId

        def initialize(pageno=nil, pagesize=nil, rules=nil, totalcount=nil, requestid=nil)
          @PageNo = pageno
          @PageSize = pagesize
          @Rules = rules
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @PageNo = params['PageNo']
          @PageSize = params['PageSize']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              securitygrouprule_tmp = SecurityGroupRule.new
              securitygrouprule_tmp.deserialize(i)
              @Rules << securitygrouprule_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeFwEdgeIps请求参数结构体
      class DescribeFwEdgeIpsRequest < TencentCloud::Common::AbstractModel
        # @param By: <p>排序所用到的字段</p>
        # @type By: String
        # @param EndTime: <p>检索的截止时间，可不传</p>
        # @type EndTime: String
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值</p>
        # @type Order: String
        # @param StartTime: <p>检索的起始时间，可不传</p>
        # @type StartTime: String

        attr_accessor :By, :EndTime, :Filters, :Limit, :Offset, :Order, :StartTime

        def initialize(by=nil, endtime=nil, filters=nil, limit=nil, offset=nil, order=nil, starttime=nil)
          @By = by
          @EndTime = endtime
          @Filters = filters
          @Limit = limit
          @Offset = offset
          @Order = order
          @StartTime = starttime
        end

        def deserialize(params)
          @By = params['By']
          @EndTime = params['EndTime']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @StartTime = params['StartTime']
        end
      end

      # DescribeFwEdgeIps返回参数结构体
      class DescribeFwEdgeIpsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>ip 开关列表</p>
        # @type Data: Array
        # @param InstanceTypeLst: <p>实例类型列表</p>
        # @type InstanceTypeLst: Array
        # @param RegionLst: <p>地域列表</p>
        # @type RegionLst: Array
        # @param SerilCount: <p>串行模式开关个数</p>
        # @type SerilCount: Integer
        # @param Total: <p>ip 开关列表个数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :InstanceTypeLst, :RegionLst, :SerilCount, :Total, :RequestId

        def initialize(data=nil, instancetypelst=nil, regionlst=nil, serilcount=nil, total=nil, requestid=nil)
          @Data = data
          @InstanceTypeLst = instancetypelst
          @RegionLst = regionlst
          @SerilCount = serilcount
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              edgeipinfo_tmp = EdgeIpInfo.new
              edgeipinfo_tmp.deserialize(i)
              @Data << edgeipinfo_tmp
            end
          end
          @InstanceTypeLst = params['InstanceTypeLst']
          @RegionLst = params['RegionLst']
          @SerilCount = params['SerilCount']
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeFwGroupIdNames请求参数结构体
      class DescribeFwGroupIdNamesRequest < TencentCloud::Common::AbstractModel
        # @param IpVersion: <p>Ip版本，0：IPv4，1：IPv6，默认为IPv4</p>
        # @type IpVersion: Integer

        attr_accessor :IpVersion

        def initialize(ipversion=nil)
          @IpVersion = ipversion
        end

        def deserialize(params)
          @IpVersion = params['IpVersion']
        end
      end

      # DescribeFwGroupIdNames返回参数结构体
      class DescribeFwGroupIdNamesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>防火墙(组列表)</p>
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
              fwgroupidname_tmp = FwGroupIdName.new
              fwgroupidname_tmp.deserialize(i)
              @Data << fwgroupidname_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFwGroupInstanceInfo请求参数结构体
      class DescribeFwGroupInstanceInfoRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param StartTime: <p>检索的起始时间，可不传</p>
        # @type StartTime: String
        # @param EndTime: <p>检索的截止时间，可不传</p>
        # @type EndTime: String
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值</p>
        # @type Order: String
        # @param By: <p>排序所用到的字段</p>
        # @type By: String

        attr_accessor :Limit, :Offset, :Filters, :StartTime, :EndTime, :Order, :By

        def initialize(limit=nil, offset=nil, filters=nil, starttime=nil, endtime=nil, order=nil, by=nil)
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeFwGroupInstanceInfo返回参数结构体
      class DescribeFwGroupInstanceInfoResponse < TencentCloud::Common::AbstractModel
        # @param VpcFwGroupLst: <p>防火墙(组)详细信息</p>
        # @type VpcFwGroupLst: Array
        # @param Total: <p>防火墙(组)个数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VpcFwGroupLst, :Total, :RequestId

        def initialize(vpcfwgrouplst=nil, total=nil, requestid=nil)
          @VpcFwGroupLst = vpcfwgrouplst
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VpcFwGroupLst'].nil?
            @VpcFwGroupLst = []
            params['VpcFwGroupLst'].each do |i|
              vpcfwgroupinfo_tmp = VpcFwGroupInfo.new
              vpcfwgroupinfo_tmp.deserialize(i)
              @VpcFwGroupLst << vpcfwgroupinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeFwSyncStatus请求参数结构体
      class DescribeFwSyncStatusRequest < TencentCloud::Common::AbstractModel
        # @param SyncType: <p>查询的同步状态类型：Route,同步路由状态</p>
        # @type SyncType: String

        attr_accessor :SyncType

        def initialize(synctype=nil)
          @SyncType = synctype
        end

        def deserialize(params)
          @SyncType = params['SyncType']
        end
      end

      # DescribeFwSyncStatus返回参数结构体
      class DescribeFwSyncStatusResponse < TencentCloud::Common::AbstractModel
        # @param SyncStatus: <p>同步状态：1，同步中；0，同步完成</p>
        # @type SyncStatus: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SyncStatus, :RequestId

        def initialize(syncstatus=nil, requestid=nil)
          @SyncStatus = syncstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @SyncStatus = params['SyncStatus']
          @RequestId = params['RequestId']
        end
      end

      # DescribeGuideScanInfo请求参数结构体
      class DescribeGuideScanInfoRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeGuideScanInfo返回参数结构体
      class DescribeGuideScanInfoResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>扫描信息</p>
        # @type Data: :class:`Tencentcloud::Cfw.v20190904.models.ScanInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ScanInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIPStatusList请求参数结构体
      class DescribeIPStatusListRequest < TencentCloud::Common::AbstractModel
        # @param IPList: 待查询防护状态的公网 IP 地址列表
        # @type IPList: Array

        attr_accessor :IPList

        def initialize(iplist=nil)
          @IPList = iplist
        end

        def deserialize(params)
          @IPList = params['IPList']
        end
      end

      # DescribeIPStatusList返回参数结构体
      class DescribeIPStatusListResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 状态码
        # @type ReturnCode: Integer
        # @param ReturnMsg: 状态信息
        # @type ReturnMsg: String
        # @param StatusList: IP状态信息
        # @type StatusList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :StatusList, :RequestId

        def initialize(returncode=nil, returnmsg=nil, statuslist=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @StatusList = statuslist
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          unless params['StatusList'].nil?
            @StatusList = []
            params['StatusList'].each do |i|
              ipdefendstatus_tmp = IPDefendStatus.new
              ipdefendstatus_tmp.deserialize(i)
              @StatusList << ipdefendstatus_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIpsModeSwitch请求参数结构体
      class DescribeIpsModeSwitchRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeIpsModeSwitch返回参数结构体
      class DescribeIpsModeSwitchResponse < TencentCloud::Common::AbstractModel
        # @param Data: 入侵防御防护模式信息
        # @type Data: :class:`Tencentcloud::Cfw.v20190904.models.ModeInfo`
        # @param ReturnCode: 0 成功 非0失败
        # @type ReturnCode: Integer
        # @param ReturnMsg: success 成功 其他失败
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :ReturnCode, :ReturnMsg, :RequestId

        def initialize(data=nil, returncode=nil, returnmsg=nil, requestid=nil)
          @Data = data
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ModeInfo.new
            @Data.deserialize(params['Data'])
          end
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeIpsRuleListNew请求参数结构体
      class DescribeIpsRuleListNewRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param Index: <p>需要查询的索引，特定场景使用，可不填</p>
        # @type Index: String
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值</p>
        # @type Order: String
        # @param By: <p>排序所用到的字段</p>
        # @type By: String

        attr_accessor :Limit, :Offset, :Index, :Filters, :Order, :By

        def initialize(limit=nil, offset=nil, index=nil, filters=nil, order=nil, by=nil)
          @Limit = limit
          @Offset = offset
          @Index = index
          @Filters = filters
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Index = params['Index']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeIpsRuleListNew返回参数结构体
      class DescribeIpsRuleListNewResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总条数</p>
        # @type Total: Integer
        # @param Data: <p>规则详情</p>
        # @type Data: Array
        # @param ReturnCode: <p>返回状态码 0 成功 非0不成功</p>
        # @type ReturnCode: Integer
        # @param ReturnMsg: <p>返回信息  success 成功 其他 不成功</p>
        # @type ReturnMsg: String
        # @param Category: <p>字段类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Category: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :ReturnCode, :ReturnMsg, :Category, :RequestId

        def initialize(total=nil, data=nil, returncode=nil, returnmsg=nil, category=nil, requestid=nil)
          @Total = total
          @Data = data
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @Category = category
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              ipsruledetailnew_tmp = IpsRuleDetailNew.new
              ipsruledetailnew_tmp.deserialize(i)
              @Data << ipsruledetailnew_tmp
            end
          end
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @Category = params['Category']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogStorageStatistic请求参数结构体
      class DescribeLogStorageStatisticRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>开始时间</p><p>参数格式：2026-07-01 15:02:01</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p><p>参数格式：2026-07-01 15:02:01</p>
        # @type EndTime: String

        attr_accessor :StartTime, :EndTime

        def initialize(starttime=nil, endtime=nil)
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeLogStorageStatistic返回参数结构体
      class DescribeLogStorageStatisticResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: <p>返回状态码 0 成功 非0不成功</p>
        # @type ReturnCode: Integer
        # @param ReturnMsg: <p>返回信息  success 成功 其他 不成功</p>
        # @type ReturnMsg: String
        # @param UsedSize: <p>已使用存储量，单位B</p>
        # @type UsedSize: Integer
        # @param TotalSize: <p>配额存储总量，单位B</p>
        # @type TotalSize: Integer
        # @param StorageDay: <p>存储天数</p>
        # @type StorageDay: Integer
        # @param AclSize: <p>访问控制日志存储量，单位B</p>
        # @type AclSize: Integer
        # @param IdsSize: <p>入侵防御日志存储量，单位B</p>
        # @type IdsSize: Integer
        # @param NetFlowSize: <p>流量日志存储量，单位B</p>
        # @type NetFlowSize: Integer
        # @param OperateSize: <p>操作日志存储量，单位B</p>
        # @type OperateSize: Integer
        # @param LeftSize: <p>剩余存储量，单位B</p>
        # @type LeftSize: Integer
        # @param PayMode: <p>计费模式，0后付费，1预付费</p>
        # @type PayMode: Integer
        # @param TimeHistogram: <p>每日增加日志存储量柱状图</p>
        # @type TimeHistogram: Array
        # @param TimeHistogramShow: <p>柱形图格式数据</p>
        # @type TimeHistogramShow: :class:`Tencentcloud::Cfw.v20190904.models.StorageHistogramShow`
        # @param ArrearsStopWriting: <p>后付费模式存储状态，0正常，1欠费停止写入</p>
        # @type ArrearsStopWriting: Integer
        # @param NDRNetFlowSize: <p>NDR流量日志存储量，单位B</p>
        # @type NDRNetFlowSize: Integer
        # @param NDRRiskSize: <p>NDR风险日志存储量，单位B</p>
        # @type NDRRiskSize: Integer
        # @param NDRStorageDay: <p>NDR日志存储天数</p>
        # @type NDRStorageDay: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :UsedSize, :TotalSize, :StorageDay, :AclSize, :IdsSize, :NetFlowSize, :OperateSize, :LeftSize, :PayMode, :TimeHistogram, :TimeHistogramShow, :ArrearsStopWriting, :NDRNetFlowSize, :NDRRiskSize, :NDRStorageDay, :RequestId

        def initialize(returncode=nil, returnmsg=nil, usedsize=nil, totalsize=nil, storageday=nil, aclsize=nil, idssize=nil, netflowsize=nil, operatesize=nil, leftsize=nil, paymode=nil, timehistogram=nil, timehistogramshow=nil, arrearsstopwriting=nil, ndrnetflowsize=nil, ndrrisksize=nil, ndrstorageday=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @UsedSize = usedsize
          @TotalSize = totalsize
          @StorageDay = storageday
          @AclSize = aclsize
          @IdsSize = idssize
          @NetFlowSize = netflowsize
          @OperateSize = operatesize
          @LeftSize = leftsize
          @PayMode = paymode
          @TimeHistogram = timehistogram
          @TimeHistogramShow = timehistogramshow
          @ArrearsStopWriting = arrearsstopwriting
          @NDRNetFlowSize = ndrnetflowsize
          @NDRRiskSize = ndrrisksize
          @NDRStorageDay = ndrstorageday
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @UsedSize = params['UsedSize']
          @TotalSize = params['TotalSize']
          @StorageDay = params['StorageDay']
          @AclSize = params['AclSize']
          @IdsSize = params['IdsSize']
          @NetFlowSize = params['NetFlowSize']
          @OperateSize = params['OperateSize']
          @LeftSize = params['LeftSize']
          @PayMode = params['PayMode']
          unless params['TimeHistogram'].nil?
            @TimeHistogram = []
            params['TimeHistogram'].each do |i|
              storagehistogram_tmp = StorageHistogram.new
              storagehistogram_tmp.deserialize(i)
              @TimeHistogram << storagehistogram_tmp
            end
          end
          unless params['TimeHistogramShow'].nil?
            @TimeHistogramShow = StorageHistogramShow.new
            @TimeHistogramShow.deserialize(params['TimeHistogramShow'])
          end
          @ArrearsStopWriting = params['ArrearsStopWriting']
          @NDRNetFlowSize = params['NDRNetFlowSize']
          @NDRRiskSize = params['NDRRiskSize']
          @NDRStorageDay = params['NDRStorageDay']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogs请求参数结构体
      class DescribeLogsRequest < TencentCloud::Common::AbstractModel
        # @param EndTime: 筛选结束时间
        # @type EndTime: String
        # @param Index: 日志类型标识
        # 流量日志：互联网边界防火墙netflow_border，NAT边界防火墙netflow_nat，VPC间防火墙vpcnetflow，内网流量日志netflow_fl，流量分析日志netflow_nta
        # 入侵防御日志rule_threatinfo
        # 访问控制日志：互联网边界规则rule_acl，NAT边界规则rule_acl，内网间规则rule_vpcacl，企业安全组rule_sg
        # 操作日志：防火墙开关-开关操作operate_switch，防火墙开关-实例配置operate_instance，资产中心操作operate_assetgroup，访问控制操作operate_acl，零信任防护操作operate_identity，入侵防御操作-入侵防御operate_ids，入侵防御操作-安全基线operate_baseline，常用工具操作operate_tool，网络蜜罐操作operate_honeypot，日志投递操作operate_logdelivery，通用设置操作operate_logstorage，登录日志operate_login
        # @type Index: String
        # @param Limit: 每页条数，最大支持1000
        # @type Limit: Integer
        # @param Offset: 偏移值，最大支持60000
        # @type Offset: Integer
        # @param StartTime: 筛选开始时间
        # @type StartTime: String
        # @param Filters: 过滤条件组合，各数组元素间为AND关系，查询字段名Name参考文档https://cloud.tencent.com/document/product/1132/87894，数值类型字段不支持模糊匹配
        # @type Filters: Array

        attr_accessor :EndTime, :Index, :Limit, :Offset, :StartTime, :Filters

        def initialize(endtime=nil, index=nil, limit=nil, offset=nil, starttime=nil, filters=nil)
          @EndTime = endtime
          @Index = index
          @Limit = limit
          @Offset = offset
          @StartTime = starttime
          @Filters = filters
        end

        def deserialize(params)
          @EndTime = params['EndTime']
          @Index = params['Index']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @StartTime = params['StartTime']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
        end
      end

      # DescribeLogs返回参数结构体
      class DescribeLogsResponse < TencentCloud::Common::AbstractModel
        # @param AppProtocolList: 七层协议，NTA日志有效
        # @type AppProtocolList: Array
        # @param Data: 日志列表
        # @type Data: String
        # @param ReturnCode: 返回状态码 0 成功 非0不成功
        # @type ReturnCode: Integer
        # @param ReturnMsg: 返回信息  success 成功 其他 不成功
        # @type ReturnMsg: String
        # @param Total: 总条数
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AppProtocolList, :Data, :ReturnCode, :ReturnMsg, :Total, :RequestId

        def initialize(appprotocollist=nil, data=nil, returncode=nil, returnmsg=nil, total=nil, requestid=nil)
          @AppProtocolList = appprotocollist
          @Data = data
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          @AppProtocolList = params['AppProtocolList']
          @Data = params['Data']
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNDRAssetIdentificationCursorList请求参数结构体
      class DescribeNDRAssetIdentificationCursorListRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Cursor: <p>分页游标</p><p>前一页返回的NextCursor</p>
        # @type Cursor: String
        # @param Filters: <p>查询过滤条件，多个条件之间为AND的关系</p>
        # @type Filters: Array

        attr_accessor :Limit, :Cursor, :Filters

        def initialize(limit=nil, cursor=nil, filters=nil)
          @Limit = limit
          @Cursor = cursor
          @Filters = filters
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Cursor = params['Cursor']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              operatorfilter_tmp = OperatorFilter.new
              operatorfilter_tmp.deserialize(i)
              @Filters << operatorfilter_tmp
            end
          end
        end
      end

      # DescribeNDRAssetIdentificationCursorList返回参数结构体
      class DescribeNDRAssetIdentificationCursorListResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询结果列表</p>
        # @type Data: Array
        # @param NextCursor: <p>下一页游标</p>
        # @type NextCursor: String
        # @param HasMore: <p>是否存在更多数据</p>
        # @type HasMore: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :NextCursor, :HasMore, :RequestId

        def initialize(data=nil, nextcursor=nil, hasmore=nil, requestid=nil)
          @Data = data
          @NextCursor = nextcursor
          @HasMore = hasmore
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              ndrassetserviceinfo_tmp = NDRAssetServiceInfo.new
              ndrassetserviceinfo_tmp.deserialize(i)
              @Data << ndrassetserviceinfo_tmp
            end
          end
          @NextCursor = params['NextCursor']
          @HasMore = params['HasMore']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNDRAssetIdentificationList请求参数结构体
      class DescribeNDRAssetIdentificationListRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 每页条数
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Order: 排序方式，asc正序 desc倒序
        # @type Order: String
        # @param By: 排序字段
        # @type By: String
        # @param Filters: 查询过滤条件，多个条件之间为AND的关系
        # @type Filters: Array

        attr_accessor :Limit, :Offset, :Order, :By, :Filters

        def initialize(limit=nil, offset=nil, order=nil, by=nil, filters=nil)
          @Limit = limit
          @Offset = offset
          @Order = order
          @By = by
          @Filters = filters
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @By = params['By']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              operatorfilter_tmp = OperatorFilter.new
              operatorfilter_tmp.deserialize(i)
              @Filters << operatorfilter_tmp
            end
          end
        end
      end

      # DescribeNDRAssetIdentificationList返回参数结构体
      class DescribeNDRAssetIdentificationListResponse < TencentCloud::Common::AbstractModel
        # @param Total: 符合查询条件的总条数
        # @type Total: Integer
        # @param Data: 查询结果列表
        # @type Data: Array
        # @param AssetCategoryStats: 服务类型统计结果
        # @type AssetCategoryStats: Array
        # @param RegionOptions: 地域可选项
        # @type RegionOptions: Array
        # @param IpVersionOptions: IP版本可选项
        # @type IpVersionOptions: Array
        # @param IpTypeOptions: IP类型可选项
        # @type IpTypeOptions: Array
        # @param AssetCategoryOptions: 服务类型可选项
        # @type AssetCategoryOptions: Array
        # @param IdentificationSourceOptions: 识别来源可选项
        # @type IdentificationSourceOptions: Array
        # @param ProtocolOptions: 协议可选项
        # @type ProtocolOptions: Array
        # @param InstanceTypeOptions: 实例类型可选项
        # @type InstanceTypeOptions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :AssetCategoryStats, :RegionOptions, :IpVersionOptions, :IpTypeOptions, :AssetCategoryOptions, :IdentificationSourceOptions, :ProtocolOptions, :InstanceTypeOptions, :RequestId

        def initialize(total=nil, data=nil, assetcategorystats=nil, regionoptions=nil, ipversionoptions=nil, iptypeoptions=nil, assetcategoryoptions=nil, identificationsourceoptions=nil, protocoloptions=nil, instancetypeoptions=nil, requestid=nil)
          @Total = total
          @Data = data
          @AssetCategoryStats = assetcategorystats
          @RegionOptions = regionoptions
          @IpVersionOptions = ipversionoptions
          @IpTypeOptions = iptypeoptions
          @AssetCategoryOptions = assetcategoryoptions
          @IdentificationSourceOptions = identificationsourceoptions
          @ProtocolOptions = protocoloptions
          @InstanceTypeOptions = instancetypeoptions
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              ndrassetserviceinfo_tmp = NDRAssetServiceInfo.new
              ndrassetserviceinfo_tmp.deserialize(i)
              @Data << ndrassetserviceinfo_tmp
            end
          end
          unless params['AssetCategoryStats'].nil?
            @AssetCategoryStats = []
            params['AssetCategoryStats'].each do |i|
              ndrassetcategorystats_tmp = NDRAssetCategoryStats.new
              ndrassetcategorystats_tmp.deserialize(i)
              @AssetCategoryStats << ndrassetcategorystats_tmp
            end
          end
          unless params['RegionOptions'].nil?
            @RegionOptions = []
            params['RegionOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @RegionOptions << fieldoption_tmp
            end
          end
          unless params['IpVersionOptions'].nil?
            @IpVersionOptions = []
            params['IpVersionOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @IpVersionOptions << fieldoption_tmp
            end
          end
          unless params['IpTypeOptions'].nil?
            @IpTypeOptions = []
            params['IpTypeOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @IpTypeOptions << fieldoption_tmp
            end
          end
          unless params['AssetCategoryOptions'].nil?
            @AssetCategoryOptions = []
            params['AssetCategoryOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @AssetCategoryOptions << fieldoption_tmp
            end
          end
          unless params['IdentificationSourceOptions'].nil?
            @IdentificationSourceOptions = []
            params['IdentificationSourceOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @IdentificationSourceOptions << fieldoption_tmp
            end
          end
          unless params['ProtocolOptions'].nil?
            @ProtocolOptions = []
            params['ProtocolOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @ProtocolOptions << fieldoption_tmp
            end
          end
          unless params['InstanceTypeOptions'].nil?
            @InstanceTypeOptions = []
            params['InstanceTypeOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @InstanceTypeOptions << fieldoption_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNDRDataLeakOutAlertDetail请求参数结构体
      class DescribeNDRDataLeakOutAlertDetailRequest < TencentCloud::Common::AbstractModel
        # @param RiskId: 风险事件ID
        # @type RiskId: String

        attr_accessor :RiskId

        def initialize(riskid=nil)
          @RiskId = riskid
        end

        def deserialize(params)
          @RiskId = params['RiskId']
        end
      end

      # DescribeNDRDataLeakOutAlertDetail返回参数结构体
      class DescribeNDRDataLeakOutAlertDetailResponse < TencentCloud::Common::AbstractModel
        # @param RiskID: 风险事件ID
        # @type RiskID: String
        # @param InstanceId: 资产实例ID
        # @type InstanceId: String
        # @param InstanceName: 资产实例名称
        # @type InstanceName: String
        # @param InstanceType: 资产实例类型
        # @type InstanceType: String
        # @param Region: 资产所在地域
        # @type Region: String
        # @param SrcIP: 源IP
        # @type SrcIP: String
        # @param DstIPPort: 目的IP端口
        # @type DstIPPort: String
        # @param Hostname: 目的Host
        # @type Hostname: String
        # @param DstServiceType: 目的服务类型
        # @type DstServiceType: String
        # @param DstServiceName: 目的服务名称
        # @type DstServiceName: String
        # @param ApiPattern: 访问API
        # @type ApiPattern: String
        # @param DstGeoLocation: 目的IP地理信息
        # @type DstGeoLocation: String
        # @param AppProto: 应用层协议
        # @type AppProto: String
        # @param LeakTypeSet: 敏感类型集合
        # @type LeakTypeSet: String
        # @param EventCount: 事件数量
        # @type EventCount: Integer
        # @param LeakDataCount: 敏感数据数量
        # @type LeakDataCount: Integer
        # @param Level: 原始风险等级
        # @type Level: Integer
        # @param Status: 处置状态
        # @type Status: Integer
        # @param Comment: 处置备注
        # @type Comment: String
        # @param FirstIdentificationTime: 首次识别时间
        # @type FirstIdentificationTime: String
        # @param LatestIdentificationTime: 最近识别时间
        # @type LatestIdentificationTime: String
        # @param AnalysisStatus: AI任务分析状态
        # @type AnalysisStatus: Integer
        # @param AnalysisFailReason: AI任务失败原因
        # @type AnalysisFailReason: String
        # @param LastAnalysisTime: 最近一次AI分析时间
        # @type LastAnalysisTime: String
        # @param ApiBizType: API业务类型
        # @type ApiBizType: String
        # @param ApiBizDescription: API业务描述
        # @type ApiBizDescription: String
        # @param RiskScenario: 风险场景（类型）
        # @type RiskScenario: String
        # @param RiskScenarioDetail: 风险场景（类型）描述
        # @type RiskScenarioDetail: String
        # @param RiskSummary: 风险总结（概览）
        # @type RiskSummary: String
        # @param RiskBasis: 推断依据
        # @type RiskBasis: String
        # @param ImpactScope: 风险影响范围
        # @type ImpactScope: String
        # @param AiSuggestedLevel: AI建议风险等级
        # @type AiSuggestedLevel: Integer
        # @param DisposalSuggestions: 处置建议
        # @type DisposalSuggestions: Array
        # @param HttpRequestHeader: http请求头
        # @type HttpRequestHeader: String
        # @param HttpRequestBody: http请求体
        # @type HttpRequestBody: String
        # @param HttpResponseHeader: http响应头
        # @type HttpResponseHeader: String
        # @param HttpResponseBody: http响应体
        # @type HttpResponseBody: String
        # @param LeakDataEntries: <p>json 格式的敏感数据条目列表：[{&quot;Data&quot;:&quot;Dyx****1013&quot;,&quot;Type&quot;:900009,&quot;Fingerprint&quot;:&quot;f1:3c9a4e0b7d21a6f58e1c9d02b4a7b07d&quot;,&quot;PlaintextSupported&quot;:true}]；Fingerprint 为敏感值指纹，PlaintextSupported 表示服务端是否具备还原资格（不含授权状态）</p>
        # @type LeakDataEntries: String
        # @param MaskStatus: 脱敏状态
        # @type MaskStatus: String
        # @param HighestLevel: 最高敏感等级
        # @type HighestLevel: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RiskID, :InstanceId, :InstanceName, :InstanceType, :Region, :SrcIP, :DstIPPort, :Hostname, :DstServiceType, :DstServiceName, :ApiPattern, :DstGeoLocation, :AppProto, :LeakTypeSet, :EventCount, :LeakDataCount, :Level, :Status, :Comment, :FirstIdentificationTime, :LatestIdentificationTime, :AnalysisStatus, :AnalysisFailReason, :LastAnalysisTime, :ApiBizType, :ApiBizDescription, :RiskScenario, :RiskScenarioDetail, :RiskSummary, :RiskBasis, :ImpactScope, :AiSuggestedLevel, :DisposalSuggestions, :HttpRequestHeader, :HttpRequestBody, :HttpResponseHeader, :HttpResponseBody, :LeakDataEntries, :MaskStatus, :HighestLevel, :RequestId

        def initialize(riskid=nil, instanceid=nil, instancename=nil, instancetype=nil, region=nil, srcip=nil, dstipport=nil, hostname=nil, dstservicetype=nil, dstservicename=nil, apipattern=nil, dstgeolocation=nil, appproto=nil, leaktypeset=nil, eventcount=nil, leakdatacount=nil, level=nil, status=nil, comment=nil, firstidentificationtime=nil, latestidentificationtime=nil, analysisstatus=nil, analysisfailreason=nil, lastanalysistime=nil, apibiztype=nil, apibizdescription=nil, riskscenario=nil, riskscenariodetail=nil, risksummary=nil, riskbasis=nil, impactscope=nil, aisuggestedlevel=nil, disposalsuggestions=nil, httprequestheader=nil, httprequestbody=nil, httpresponseheader=nil, httpresponsebody=nil, leakdataentries=nil, maskstatus=nil, highestlevel=nil, requestid=nil)
          @RiskID = riskid
          @InstanceId = instanceid
          @InstanceName = instancename
          @InstanceType = instancetype
          @Region = region
          @SrcIP = srcip
          @DstIPPort = dstipport
          @Hostname = hostname
          @DstServiceType = dstservicetype
          @DstServiceName = dstservicename
          @ApiPattern = apipattern
          @DstGeoLocation = dstgeolocation
          @AppProto = appproto
          @LeakTypeSet = leaktypeset
          @EventCount = eventcount
          @LeakDataCount = leakdatacount
          @Level = level
          @Status = status
          @Comment = comment
          @FirstIdentificationTime = firstidentificationtime
          @LatestIdentificationTime = latestidentificationtime
          @AnalysisStatus = analysisstatus
          @AnalysisFailReason = analysisfailreason
          @LastAnalysisTime = lastanalysistime
          @ApiBizType = apibiztype
          @ApiBizDescription = apibizdescription
          @RiskScenario = riskscenario
          @RiskScenarioDetail = riskscenariodetail
          @RiskSummary = risksummary
          @RiskBasis = riskbasis
          @ImpactScope = impactscope
          @AiSuggestedLevel = aisuggestedlevel
          @DisposalSuggestions = disposalsuggestions
          @HttpRequestHeader = httprequestheader
          @HttpRequestBody = httprequestbody
          @HttpResponseHeader = httpresponseheader
          @HttpResponseBody = httpresponsebody
          @LeakDataEntries = leakdataentries
          @MaskStatus = maskstatus
          @HighestLevel = highestlevel
          @RequestId = requestid
        end

        def deserialize(params)
          @RiskID = params['RiskID']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @InstanceType = params['InstanceType']
          @Region = params['Region']
          @SrcIP = params['SrcIP']
          @DstIPPort = params['DstIPPort']
          @Hostname = params['Hostname']
          @DstServiceType = params['DstServiceType']
          @DstServiceName = params['DstServiceName']
          @ApiPattern = params['ApiPattern']
          @DstGeoLocation = params['DstGeoLocation']
          @AppProto = params['AppProto']
          @LeakTypeSet = params['LeakTypeSet']
          @EventCount = params['EventCount']
          @LeakDataCount = params['LeakDataCount']
          @Level = params['Level']
          @Status = params['Status']
          @Comment = params['Comment']
          @FirstIdentificationTime = params['FirstIdentificationTime']
          @LatestIdentificationTime = params['LatestIdentificationTime']
          @AnalysisStatus = params['AnalysisStatus']
          @AnalysisFailReason = params['AnalysisFailReason']
          @LastAnalysisTime = params['LastAnalysisTime']
          @ApiBizType = params['ApiBizType']
          @ApiBizDescription = params['ApiBizDescription']
          @RiskScenario = params['RiskScenario']
          @RiskScenarioDetail = params['RiskScenarioDetail']
          @RiskSummary = params['RiskSummary']
          @RiskBasis = params['RiskBasis']
          @ImpactScope = params['ImpactScope']
          @AiSuggestedLevel = params['AiSuggestedLevel']
          unless params['DisposalSuggestions'].nil?
            @DisposalSuggestions = []
            params['DisposalSuggestions'].each do |i|
              disposalsuggestionitem_tmp = DisposalSuggestionItem.new
              disposalsuggestionitem_tmp.deserialize(i)
              @DisposalSuggestions << disposalsuggestionitem_tmp
            end
          end
          @HttpRequestHeader = params['HttpRequestHeader']
          @HttpRequestBody = params['HttpRequestBody']
          @HttpResponseHeader = params['HttpResponseHeader']
          @HttpResponseBody = params['HttpResponseBody']
          @LeakDataEntries = params['LeakDataEntries']
          @MaskStatus = params['MaskStatus']
          @HighestLevel = params['HighestLevel']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNDRDataLeakOutAlertList请求参数结构体
      class DescribeNDRDataLeakOutAlertListRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 每页条数
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Order: 排序方式，asc正序 desc倒序
        # @type Order: String
        # @param By: 排序字段
        # @type By: String
        # @param Filters: 查询过滤条件，多个条件之间为AND的关系
        # @type Filters: Array

        attr_accessor :Limit, :Offset, :Order, :By, :Filters

        def initialize(limit=nil, offset=nil, order=nil, by=nil, filters=nil)
          @Limit = limit
          @Offset = offset
          @Order = order
          @By = by
          @Filters = filters
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @By = params['By']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              operatorfilter_tmp = OperatorFilter.new
              operatorfilter_tmp.deserialize(i)
              @Filters << operatorfilter_tmp
            end
          end
        end
      end

      # DescribeNDRDataLeakOutAlertList返回参数结构体
      class DescribeNDRDataLeakOutAlertListResponse < TencentCloud::Common::AbstractModel
        # @param Total: 符合查询条件的总条数
        # @type Total: Integer
        # @param Data: 查询结果列表
        # @type Data: Array
        # @param InstanceTypeOptions: 实例类型可选项
        # @type InstanceTypeOptions: Array
        # @param RegionOptions: 地域可选项
        # @type RegionOptions: Array
        # @param DstServiceTypeOptions: 目标服务类型可选项
        # @type DstServiceTypeOptions: Array
        # @param RiskScenarioOptions: 风险场景（类型）可选项
        # @type RiskScenarioOptions: Array
        # @param AnalysisStatusOptions: AI分析任务状态可选项
        # @type AnalysisStatusOptions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :InstanceTypeOptions, :RegionOptions, :DstServiceTypeOptions, :RiskScenarioOptions, :AnalysisStatusOptions, :RequestId

        def initialize(total=nil, data=nil, instancetypeoptions=nil, regionoptions=nil, dstservicetypeoptions=nil, riskscenariooptions=nil, analysisstatusoptions=nil, requestid=nil)
          @Total = total
          @Data = data
          @InstanceTypeOptions = instancetypeoptions
          @RegionOptions = regionoptions
          @DstServiceTypeOptions = dstservicetypeoptions
          @RiskScenarioOptions = riskscenariooptions
          @AnalysisStatusOptions = analysisstatusoptions
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              dataleakoutalertevent_tmp = DataLeakOutAlertEvent.new
              dataleakoutalertevent_tmp.deserialize(i)
              @Data << dataleakoutalertevent_tmp
            end
          end
          unless params['InstanceTypeOptions'].nil?
            @InstanceTypeOptions = []
            params['InstanceTypeOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @InstanceTypeOptions << fieldoption_tmp
            end
          end
          unless params['RegionOptions'].nil?
            @RegionOptions = []
            params['RegionOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @RegionOptions << fieldoption_tmp
            end
          end
          unless params['DstServiceTypeOptions'].nil?
            @DstServiceTypeOptions = []
            params['DstServiceTypeOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @DstServiceTypeOptions << fieldoption_tmp
            end
          end
          unless params['RiskScenarioOptions'].nil?
            @RiskScenarioOptions = []
            params['RiskScenarioOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @RiskScenarioOptions << fieldoption_tmp
            end
          end
          unless params['AnalysisStatusOptions'].nil?
            @AnalysisStatusOptions = []
            params['AnalysisStatusOptions'].each do |i|
              fieldoption_tmp = FieldOption.new
              fieldoption_tmp.deserialize(i)
              @AnalysisStatusOptions << fieldoption_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatAcRule请求参数结构体
      class DescribeNatAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param By: <p>排序所用到的字段，默认为sequence</p>
        # @type By: String
        # @param EndTime: <p>检索的截止时间，规则创建时间，可不传</p><p>参数格式：2022-07-27 16:00:00</p>
        # @type EndTime: String
        # @param Filters: <p>过滤条件组合，Direction 为0时表示查询出向规则，为1时表示查询入向规则</p>
        # @type Filters: Array
        # @param Index: <p>需要查询的索引，特定场景使用，可不填</p>
        # @type Index: String
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值，默认为asc</p>
        # @type Order: String
        # @param StartTime: <p>检索的起始时间，规则创建时间，可不传</p><p>参数格式：2022-07-27 16:00:00</p>
        # @type StartTime: String

        attr_accessor :Limit, :Offset, :By, :EndTime, :Filters, :Index, :Order, :StartTime

        def initialize(limit=nil, offset=nil, by=nil, endtime=nil, filters=nil, index=nil, order=nil, starttime=nil)
          @Limit = limit
          @Offset = offset
          @By = by
          @EndTime = endtime
          @Filters = filters
          @Index = index
          @Order = order
          @StartTime = starttime
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @By = params['By']
          @EndTime = params['EndTime']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @Index = params['Index']
          @Order = params['Order']
          @StartTime = params['StartTime']
        end
      end

      # DescribeNatAcRule返回参数结构体
      class DescribeNatAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param AllTotal: <p>未过滤的总条数</p>
        # @type AllTotal: Integer
        # @param Data: <p>nat访问控制列表数据</p>
        # @type Data: Array
        # @param Total: <p>总条数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AllTotal, :Data, :Total, :RequestId

        def initialize(alltotal=nil, data=nil, total=nil, requestid=nil)
          @AllTotal = alltotal
          @Data = data
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          @AllTotal = params['AllTotal']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              descacitem_tmp = DescAcItem.new
              descacitem_tmp.deserialize(i)
              @Data << descacitem_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatCcnFwSwitch请求参数结构体
      class DescribeNatCcnFwSwitchRequest < TencentCloud::Common::AbstractModel
        # @param CcnId: <p>云联网实例ID，可通过云联网 DescribeCcns 接口查询获取，或在云联网控制台查看</p>
        # @type CcnId: String
        # @param NatInsId: <p>NAT防火墙实例ID</p>
        # @type NatInsId: String

        attr_accessor :CcnId, :NatInsId

        def initialize(ccnid=nil, natinsid=nil)
          @CcnId = ccnid
          @NatInsId = natinsid
        end

        def deserialize(params)
          @CcnId = params['CcnId']
          @NatInsId = params['NatInsId']
        end
      end

      # DescribeNatCcnFwSwitch返回参数结构体
      class DescribeNatCcnFwSwitchResponse < TencentCloud::Common::AbstractModel
        # @param AccessInstanceList: <p>接入的实例列表</p>
        # @type AccessInstanceList: Array
        # @param Bypass: <p>Bypass状态，0-关闭，1-开启</p><p>枚举值：</p><ul><li>0： 关闭</li><li>1： 开启</li></ul>
        # @type Bypass: Integer
        # @param CcnId: <p>云联网实例ID</p>
        # @type CcnId: String
        # @param RoutingMode: <p>引流路由方法，0-多路由表，1-策略路由</p><p>枚举值：</p><ul><li>0： 多路由表</li><li>1： 策略路由</li></ul>
        # @type RoutingMode: Integer
        # @param SwitchMode: <p>开关接入模式，1-自动接入，2-手动接入</p><p>枚举值：</p><ul><li>1： 自动接入</li><li>2： 手动接入</li></ul>
        # @type SwitchMode: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AccessInstanceList, :Bypass, :CcnId, :RoutingMode, :SwitchMode, :RequestId

        def initialize(accessinstancelist=nil, bypass=nil, ccnid=nil, routingmode=nil, switchmode=nil, requestid=nil)
          @AccessInstanceList = accessinstancelist
          @Bypass = bypass
          @CcnId = ccnid
          @RoutingMode = routingmode
          @SwitchMode = switchmode
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AccessInstanceList'].nil?
            @AccessInstanceList = []
            params['AccessInstanceList'].each do |i|
              accessinstanceinfo_tmp = AccessInstanceInfo.new
              accessinstanceinfo_tmp.deserialize(i)
              @AccessInstanceList << accessinstanceinfo_tmp
            end
          end
          @Bypass = params['Bypass']
          @CcnId = params['CcnId']
          @RoutingMode = params['RoutingMode']
          @SwitchMode = params['SwitchMode']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatFwClusterRegionStatus请求参数结构体
      class DescribeNatFwClusterRegionStatusRequest < TencentCloud::Common::AbstractModel
        # @param NatClusterRegionStatusQueryList: <p>NAT集群防火墙地域状态查询列表</p>
        # @type NatClusterRegionStatusQueryList: Array

        attr_accessor :NatClusterRegionStatusQueryList

        def initialize(natclusterregionstatusquerylist=nil)
          @NatClusterRegionStatusQueryList = natclusterregionstatusquerylist
        end

        def deserialize(params)
          unless params['NatClusterRegionStatusQueryList'].nil?
            @NatClusterRegionStatusQueryList = []
            params['NatClusterRegionStatusQueryList'].each do |i|
              natclusterregionstatusquery_tmp = NatClusterRegionStatusQuery.new
              natclusterregionstatusquery_tmp.deserialize(i)
              @NatClusterRegionStatusQueryList << natclusterregionstatusquery_tmp
            end
          end
        end
      end

      # DescribeNatFwClusterRegionStatus返回参数结构体
      class DescribeNatFwClusterRegionStatusResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>返回地域数量</p>
        # @type Total: Integer
        # @param RegionFwStatus: <p>地域防火墙集群状态列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegionFwStatus: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :RegionFwStatus, :RequestId

        def initialize(total=nil, regionfwstatus=nil, requestid=nil)
          @Total = total
          @RegionFwStatus = regionfwstatus
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['RegionFwStatus'].nil?
            @RegionFwStatus = []
            params['RegionFwStatus'].each do |i|
              natfwclusterregionstatus_tmp = NatFwClusterRegionStatus.new
              natfwclusterregionstatus_tmp.deserialize(i)
              @RegionFwStatus << natfwclusterregionstatus_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatFwDnatRule请求参数结构体
      class DescribeNatFwDnatRuleRequest < TencentCloud::Common::AbstractModel
        # @param Index: <p>需要查询的索引，特定场景使用，可不填</p>
        # @type Index: String
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param StartTime: <p>检索的起始时间，可不传</p>
        # @type StartTime: String
        # @param EndTime: <p>检索的截止时间，可不传</p>
        # @type EndTime: String
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值，可不传</p>
        # @type Order: String
        # @param By: <p>排序所用到的字段，可不传</p>
        # @type By: String

        attr_accessor :Index, :Filters, :Limit, :Offset, :StartTime, :EndTime, :Order, :By

        def initialize(index=nil, filters=nil, limit=nil, offset=nil, starttime=nil, endtime=nil, order=nil, by=nil)
          @Index = index
          @Filters = filters
          @Limit = limit
          @Offset = offset
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Index = params['Index']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeNatFwDnatRule返回参数结构体
      class DescribeNatFwDnatRuleResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>Dnat规则列表</p>
        # @type Data: Array
        # @param Total: <p>列表总数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :RequestId

        def initialize(data=nil, total=nil, requestid=nil)
          @Data = data
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              descnatdnatrule_tmp = DescNatDnatRule.new
              descnatdnatrule_tmp.deserialize(i)
              @Data << descnatdnatrule_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatFwInfoCount请求参数结构体
      class DescribeNatFwInfoCountRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeNatFwInfoCount返回参数结构体
      class DescribeNatFwInfoCountResponse < TencentCloud::Common::AbstractModel
        # @param ReturnMsg: <p>返回参数 success 成功 failed 失败</p>
        # @type ReturnMsg: String
        # @param NatFwInsCount: <p>当前租户的nat防火墙实例个数</p>
        # @type NatFwInsCount: Integer
        # @param SubnetCount: <p>当前租户接入防火墙的子网个数</p>
        # @type SubnetCount: Integer
        # @param OpenSwitchCount: <p>打开NAT防火墙开关个数</p>
        # @type OpenSwitchCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnMsg, :NatFwInsCount, :SubnetCount, :OpenSwitchCount, :RequestId

        def initialize(returnmsg=nil, natfwinscount=nil, subnetcount=nil, openswitchcount=nil, requestid=nil)
          @ReturnMsg = returnmsg
          @NatFwInsCount = natfwinscount
          @SubnetCount = subnetcount
          @OpenSwitchCount = openswitchcount
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnMsg = params['ReturnMsg']
          @NatFwInsCount = params['NatFwInsCount']
          @SubnetCount = params['SubnetCount']
          @OpenSwitchCount = params['OpenSwitchCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatFwInstance请求参数结构体
      class DescribeNatFwInstanceRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeNatFwInstance返回参数结构体
      class DescribeNatFwInstanceResponse < TencentCloud::Common::AbstractModel
        # @param NatinsLst: <p>实例数组</p>
        # @type NatinsLst: Array
        # @param NatClusterLst: <p>nat ccn集群防火墙列表</p>
        # @type NatClusterLst: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NatinsLst, :NatClusterLst, :RequestId

        def initialize(natinslst=nil, natclusterlst=nil, requestid=nil)
          @NatinsLst = natinslst
          @NatClusterLst = natclusterlst
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NatinsLst'].nil?
            @NatinsLst = []
            params['NatinsLst'].each do |i|
              natfwinstance_tmp = NatFwInstance.new
              natfwinstance_tmp.deserialize(i)
              @NatinsLst << natfwinstance_tmp
            end
          end
          unless params['NatClusterLst'].nil?
            @NatClusterLst = []
            params['NatClusterLst'].each do |i|
              natclusterinfo_tmp = NatClusterInfo.new
              natclusterinfo_tmp.deserialize(i)
              @NatClusterLst << natclusterinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatFwInstanceWithRegion请求参数结构体
      class DescribeNatFwInstanceWithRegionRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeNatFwInstanceWithRegion返回参数结构体
      class DescribeNatFwInstanceWithRegionResponse < TencentCloud::Common::AbstractModel
        # @param NatinsLst: <p>实例数组</p>
        # @type NatinsLst: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NatinsLst, :RequestId

        def initialize(natinslst=nil, requestid=nil)
          @NatinsLst = natinslst
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NatinsLst'].nil?
            @NatinsLst = []
            params['NatinsLst'].each do |i|
              natfwinstance_tmp = NatFwInstance.new
              natfwinstance_tmp.deserialize(i)
              @NatinsLst << natfwinstance_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatFwInstancesInfo请求参数结构体
      class DescribeNatFwInstancesInfoRequest < TencentCloud::Common::AbstractModel
        # @param Filter: <p>获取实例列表过滤字段</p>
        # @type Filter: Array
        # @param Offset: <p>第几页</p>
        # @type Offset: Integer
        # @param Limit: <p>每页长度</p>
        # @type Limit: Integer

        attr_accessor :Filter, :Offset, :Limit

        def initialize(filter=nil, offset=nil, limit=nil)
          @Filter = filter
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          unless params['Filter'].nil?
            @Filter = []
            params['Filter'].each do |i|
              natfwfilter_tmp = NatFwFilter.new
              natfwfilter_tmp.deserialize(i)
              @Filter << natfwfilter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeNatFwInstancesInfo返回参数结构体
      class DescribeNatFwInstancesInfoResponse < TencentCloud::Common::AbstractModel
        # @param NatinsLst: <p>实例卡片信息数组</p>
        # @type NatinsLst: Array
        # @param Total: <p>nat 防火墙个数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NatinsLst, :Total, :RequestId

        def initialize(natinslst=nil, total=nil, requestid=nil)
          @NatinsLst = natinslst
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NatinsLst'].nil?
            @NatinsLst = []
            params['NatinsLst'].each do |i|
              natinstanceinfo_tmp = NatInstanceInfo.new
              natinstanceinfo_tmp.deserialize(i)
              @NatinsLst << natinstanceinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatFwSwitch请求参数结构体
      class DescribeNatFwSwitchRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>偏移量，分页用</p>
        # @type Offset: Integer
        # @param Limit: <p>条数，分页用</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值</p>
        # @type Order: String
        # @param By: <p>排序所用到的字段</p>
        # @type By: String

        attr_accessor :Offset, :Limit, :Filters, :Order, :By

        def initialize(offset=nil, limit=nil, filters=nil, order=nil, by=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeNatFwSwitch返回参数结构体
      class DescribeNatFwSwitchResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param Data: <p>NAT边界防火墙开关列表数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param VpcList: <p>开关相关VPC列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcList: Array
        # @param NatList: <p>开关相关NAT列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NatList: Array
        # @param RouteList: <p>开关相关ROUTE列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RouteList: Array
        # @param OnNum: <p>开启开关个数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OnNum: Integer
        # @param OffNum: <p>关闭开关个数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OffNum: Integer
        # @param FailData: <p>失败开关状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailData: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :VpcList, :NatList, :RouteList, :OnNum, :OffNum, :FailData, :RequestId

        def initialize(total=nil, data=nil, vpclist=nil, natlist=nil, routelist=nil, onnum=nil, offnum=nil, faildata=nil, requestid=nil)
          @Total = total
          @Data = data
          @VpcList = vpclist
          @NatList = natlist
          @RouteList = routelist
          @OnNum = onnum
          @OffNum = offnum
          @FailData = faildata
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              natswitchlistdata_tmp = NatSwitchListData.new
              natswitchlistdata_tmp.deserialize(i)
              @Data << natswitchlistdata_tmp
            end
          end
          unless params['VpcList'].nil?
            @VpcList = []
            params['VpcList'].each do |i|
              commonidname_tmp = CommonIdName.new
              commonidname_tmp.deserialize(i)
              @VpcList << commonidname_tmp
            end
          end
          unless params['NatList'].nil?
            @NatList = []
            params['NatList'].each do |i|
              commonidname_tmp = CommonIdName.new
              commonidname_tmp.deserialize(i)
              @NatList << commonidname_tmp
            end
          end
          unless params['RouteList'].nil?
            @RouteList = []
            params['RouteList'].each do |i|
              commonidname_tmp = CommonIdName.new
              commonidname_tmp.deserialize(i)
              @RouteList << commonidname_tmp
            end
          end
          @OnNum = params['OnNum']
          @OffNum = params['OffNum']
          unless params['FailData'].nil?
            @FailData = []
            params['FailData'].each do |i|
              commonidnamestatus_tmp = CommonIdNameStatus.new
              commonidnamestatus_tmp.deserialize(i)
              @FailData << commonidnamestatus_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatFwVpcDnsLst请求参数结构体
      class DescribeNatFwVpcDnsLstRequest < TencentCloud::Common::AbstractModel
        # @param NatFwInsId: <p>natfw 防火墙实例id</p>
        # @type NatFwInsId: String
        # @param NatInsIdFilter: <p>natfw 过滤，以&#39;,&#39;分隔</p>
        # @type NatInsIdFilter: String
        # @param Offset: <p>分页页数</p>
        # @type Offset: Integer
        # @param Limit: <p>每页最多个数</p>
        # @type Limit: Integer

        attr_accessor :NatFwInsId, :NatInsIdFilter, :Offset, :Limit

        def initialize(natfwinsid=nil, natinsidfilter=nil, offset=nil, limit=nil)
          @NatFwInsId = natfwinsid
          @NatInsIdFilter = natinsidfilter
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @NatFwInsId = params['NatFwInsId']
          @NatInsIdFilter = params['NatInsIdFilter']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeNatFwVpcDnsLst返回参数结构体
      class DescribeNatFwVpcDnsLstResponse < TencentCloud::Common::AbstractModel
        # @param VpcDnsSwitchLst: <p>nat防火墙vpc dns 信息数组</p>
        # @type VpcDnsSwitchLst: Array
        # @param ReturnMsg: <p>返回参数 success成功 failed 失败</p>
        # @type ReturnMsg: String
        # @param Total: <p>开关总条数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VpcDnsSwitchLst, :ReturnMsg, :Total, :RequestId

        def initialize(vpcdnsswitchlst=nil, returnmsg=nil, total=nil, requestid=nil)
          @VpcDnsSwitchLst = vpcdnsswitchlst
          @ReturnMsg = returnmsg
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VpcDnsSwitchLst'].nil?
            @VpcDnsSwitchLst = []
            params['VpcDnsSwitchLst'].each do |i|
              vpcdnsinfo_tmp = VpcDnsInfo.new
              vpcdnsinfo_tmp.deserialize(i)
              @VpcDnsSwitchLst << vpcdnsinfo_tmp
            end
          end
          @ReturnMsg = params['ReturnMsg']
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNatRuleScopes请求参数结构体
      class DescribeNatRuleScopesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeNatRuleScopes返回参数结构体
      class DescribeNatRuleScopesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 可选生效范围总数
        # @type Total: Integer
        # @param ScopeItems: 生效范围列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScopeItems: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :ScopeItems, :RequestId

        def initialize(total=nil, scopeitems=nil, requestid=nil)
          @Total = total
          @ScopeItems = scopeitems
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['ScopeItems'].nil?
            @ScopeItems = []
            params['ScopeItems'].each do |i|
              rulescopeinfo_tmp = RuleScopeInfo.new
              rulescopeinfo_tmp.deserialize(i)
              @ScopeItems << rulescopeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeOfflineExportTask请求参数结构体
      class DescribeOfflineExportTaskRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>分页参数</p>
        # @type Limit: Integer
        # @param Offset: <p>分页参数</p>
        # @type Offset: Integer
        # @param TaskName: <p>任务ID/任务名称</p>
        # @type TaskName: String

        attr_accessor :Limit, :Offset, :TaskName

        def initialize(limit=nil, offset=nil, taskname=nil)
          @Limit = limit
          @Offset = offset
          @TaskName = taskname
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @TaskName = params['TaskName']
        end
      end

      # DescribeOfflineExportTask返回参数结构体
      class DescribeOfflineExportTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>离线导出任务列表</p>
        # @type Data: Array
        # @param ExportLimit: <p>单次离线导出日志条数上限，单位：条（-1 表示不限制）</p>
        # @type ExportLimit: Integer
        # @param ExportQuota: <p>导出文件配额，单位B</p>
        # @type ExportQuota: Integer
        # @param ExportRemainQuota: <p>剩余导出文件配额，单位B</p>
        # @type ExportRemainQuota: Integer
        # @param ReturnCode: <p>返回状态码 0 成功 非0不成功</p>
        # @type ReturnCode: Integer
        # @param ReturnMsg: <p>返回信息  success 成功 其他 不成功</p>
        # @type ReturnMsg: String
        # @param Total: <p>任务数量</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :ExportLimit, :ExportQuota, :ExportRemainQuota, :ReturnCode, :ReturnMsg, :Total, :RequestId

        def initialize(data=nil, exportlimit=nil, exportquota=nil, exportremainquota=nil, returncode=nil, returnmsg=nil, total=nil, requestid=nil)
          @Data = data
          @ExportLimit = exportlimit
          @ExportQuota = exportquota
          @ExportRemainQuota = exportremainquota
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              offlineexporttask_tmp = OfflineExportTask.new
              offlineexporttask_tmp.deserialize(i)
              @Data << offlineexporttask_tmp
            end
          end
          @ExportLimit = params['ExportLimit']
          @ExportQuota = params['ExportQuota']
          @ExportRemainQuota = params['ExportRemainQuota']
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeOfflineExportTemporaryCredentials请求参数结构体
      class DescribeOfflineExportTemporaryCredentialsRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeOfflineExportTemporaryCredentials返回参数结构体
      class DescribeOfflineExportTemporaryCredentialsResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: <p>返回状态码 0 成功 非0不成功</p>
        # @type ReturnCode: Integer
        # @param ReturnMsg: <p>返回信息  success 成功 其他 不成功</p>
        # @type ReturnMsg: String
        # @param Link: <p>临时下载链接</p>
        # @type Link: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :Link, :RequestId

        def initialize(returncode=nil, returnmsg=nil, link=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @Link = link
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @Link = params['Link']
          @RequestId = params['RequestId']
        end
      end

      # DescribeOverviewResourceQuota请求参数结构体
      class DescribeOverviewResourceQuotaRequest < TencentCloud::Common::AbstractModel
        # @param Scene: <p>返回视图范围</p><p>默认值：不传该参数时，默认返回完整的资源与配额详情数据</p>
        # @type Scene: String

        attr_accessor :Scene

        def initialize(scene=nil)
          @Scene = scene
        end

        def deserialize(params)
          @Scene = params['Scene']
        end
      end

      # DescribeOverviewResourceQuota返回参数结构体
      class DescribeOverviewResourceQuotaResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>资源与配额详情数据</p><p>包含详情字段和能力标识，具体字段含义见关联数据结构说明。访问控制规则同时提供汇总字段及按互联网边界、NAT边界、VPC边界拆分的字段。</p>
        # @type Data: :class:`Tencentcloud::Cfw.v20190904.models.OverviewResourceQuotaDataLite`
        # @param ReturnCode: <p>返回代码</p>
        # @type ReturnCode: Integer
        # @param ReturnMsg: <p>返回状态字符</p>
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :ReturnCode, :ReturnMsg, :RequestId

        def initialize(data=nil, returncode=nil, returnmsg=nil, requestid=nil)
          @Data = data
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = OverviewResourceQuotaDataLite.new
            @Data.deserialize(params['Data'])
          end
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGroupNew请求参数结构体
      class DescribeResourceGroupNewRequest < TencentCloud::Common::AbstractModel
        # @param QueryType: 查询类型 网络结构-vpc，业务识别-resource ，资源标签-tag
        # @type QueryType: String
        # @param GroupId: 资产组id  全部传0
        # @type GroupId: String
        # @param ShowType: all  包含子组 own自己
        # @type ShowType: String

        attr_accessor :QueryType, :GroupId, :ShowType

        def initialize(querytype=nil, groupid=nil, showtype=nil)
          @QueryType = querytype
          @GroupId = groupid
          @ShowType = showtype
        end

        def deserialize(params)
          @QueryType = params['QueryType']
          @GroupId = params['GroupId']
          @ShowType = params['ShowType']
        end
      end

      # DescribeResourceGroupNew返回参数结构体
      class DescribeResourceGroupNewResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回树形结构
        # @type Data: String
        # @param ReturnCode: 返回码；0为请求成功
        # @type ReturnCode: Integer
        # @param ReturnMsg: 接口返回消息
        # @type ReturnMsg: String
        # @param UnResourceNum: 未分类实例数量
        # @type UnResourceNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :ReturnCode, :ReturnMsg, :UnResourceNum, :RequestId

        def initialize(data=nil, returncode=nil, returnmsg=nil, unresourcenum=nil, requestid=nil)
          @Data = data
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @UnResourceNum = unresourcenum
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @UnResourceNum = params['UnResourceNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGroup请求参数结构体
      class DescribeResourceGroupRequest < TencentCloud::Common::AbstractModel
        # @param QueryType: 查询类型 网络结构 vpc，业务识别- resource ，资源标签-tag
        # @type QueryType: String
        # @param GroupId: 资产组id  全部传0
        # @type GroupId: String
        # @param ShowType: all  包含子组 own自己
        # @type ShowType: String

        attr_accessor :QueryType, :GroupId, :ShowType

        def initialize(querytype=nil, groupid=nil, showtype=nil)
          @QueryType = querytype
          @GroupId = groupid
          @ShowType = showtype
        end

        def deserialize(params)
          @QueryType = params['QueryType']
          @GroupId = params['GroupId']
          @ShowType = params['ShowType']
        end
      end

      # DescribeResourceGroup返回参数结构体
      class DescribeResourceGroupResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回树形结构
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

      # DescribeRuleOverview请求参数结构体
      class DescribeRuleOverviewRequest < TencentCloud::Common::AbstractModel
        # @param Direction: 方向，0：出站，1：入站
        # @type Direction: Integer

        attr_accessor :Direction

        def initialize(direction=nil)
          @Direction = direction
        end

        def deserialize(params)
          @Direction = params['Direction']
        end
      end

      # DescribeRuleOverview返回参数结构体
      class DescribeRuleOverviewResponse < TencentCloud::Common::AbstractModel
        # @param AllTotal: 规则总数
        # @type AllTotal: Integer
        # @param StrategyNum: 阻断策略规则数量
        # @type StrategyNum: Integer
        # @param StartRuleNum: 启用规则数量
        # @type StartRuleNum: Integer
        # @param StopRuleNum: 停用规则数量
        # @type StopRuleNum: Integer
        # @param RemainingNum: 剩余配额
        # @type RemainingNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AllTotal, :StrategyNum, :StartRuleNum, :StopRuleNum, :RemainingNum, :RequestId

        def initialize(alltotal=nil, strategynum=nil, startrulenum=nil, stoprulenum=nil, remainingnum=nil, requestid=nil)
          @AllTotal = alltotal
          @StrategyNum = strategynum
          @StartRuleNum = startrulenum
          @StopRuleNum = stoprulenum
          @RemainingNum = remainingnum
          @RequestId = requestid
        end

        def deserialize(params)
          @AllTotal = params['AllTotal']
          @StrategyNum = params['StrategyNum']
          @StartRuleNum = params['StartRuleNum']
          @StopRuleNum = params['StopRuleNum']
          @RemainingNum = params['RemainingNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSecurityGroupList请求参数结构体
      class DescribeSecurityGroupListRequest < TencentCloud::Common::AbstractModel
        # @param Direction: 0: 出站规则，1：入站规则
        # @type Direction: Integer
        # @param Area: 地域代码（例: ap-guangzhou),支持腾讯云全部地域
        # @type Area: String
        # @param SearchValue: 搜索值
        # @type SearchValue: String
        # @param Limit: 每页条数，默认为10
        # @type Limit: Integer
        # @param Offset: 偏移值，默认为0
        # @type Offset: Integer
        # @param Status: 状态，'': 全部，'0'：筛选停用规则，'1'：筛选启用规则
        # @type Status: String
        # @param Filter: 0: 不过滤，1：过滤掉正常规则，保留下发异常规则
        # @type Filter: Integer

        attr_accessor :Direction, :Area, :SearchValue, :Limit, :Offset, :Status, :Filter

        def initialize(direction=nil, area=nil, searchvalue=nil, limit=nil, offset=nil, status=nil, filter=nil)
          @Direction = direction
          @Area = area
          @SearchValue = searchvalue
          @Limit = limit
          @Offset = offset
          @Status = status
          @Filter = filter
        end

        def deserialize(params)
          @Direction = params['Direction']
          @Area = params['Area']
          @SearchValue = params['SearchValue']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Status = params['Status']
          @Filter = params['Filter']
        end
      end

      # DescribeSecurityGroupList返回参数结构体
      class DescribeSecurityGroupListResponse < TencentCloud::Common::AbstractModel
        # @param Total: 列表当前规则总条数
        # @type Total: Integer
        # @param Data: 安全组规则列表数据
        # @type Data: Array
        # @param AllTotal: 不算筛选条数的总条数
        # @type AllTotal: Integer
        # @param Enable: 访问控制规则全部启用/全部停用
        # @type Enable: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :AllTotal, :Enable, :RequestId

        def initialize(total=nil, data=nil, alltotal=nil, enable=nil, requestid=nil)
          @Total = total
          @Data = data
          @AllTotal = alltotal
          @Enable = enable
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              securitygrouplistdata_tmp = SecurityGroupListData.new
              securitygrouplistdata_tmp.deserialize(i)
              @Data << securitygrouplistdata_tmp
            end
          end
          @AllTotal = params['AllTotal']
          @Enable = params['Enable']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSecurityGroupRegionList请求参数结构体
      class DescribeSecurityGroupRegionListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeSecurityGroupRegionList返回参数结构体
      class DescribeSecurityGroupRegionListResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>配置信息</p>
        # @type Data: Array
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :RequestId

        def initialize(data=nil, total=nil, requestid=nil)
          @Data = data
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              securitygroupregion_tmp = SecurityGroupRegion.new
              securitygroupregion_tmp.deserialize(i)
              @Data << securitygroupregion_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSerialRegion请求参数结构体
      class DescribeSerialRegionRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeSerialRegion返回参数结构体
      class DescribeSerialRegionResponse < TencentCloud::Common::AbstractModel
        # @param BypassWidth: <p>旁路带宽数据，单位：Mbps</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BypassWidth: Integer
        # @param EdgeElasticBandwidth: <p>互联网边界弹性带宽值，单位：Mbps</p>
        # @type EdgeElasticBandwidth: Integer
        # @param EdgeElasticBandwidthLimit: <p>互联网边界弹性带宽上限，单位：Mbps</p>
        # @type EdgeElasticBandwidthLimit: Integer
        # @param EdgeElasticSwitch: <p>互联网边界弹性开关</p>
        # @type EdgeElasticSwitch: Integer
        # @param EdgeElasticTrafficSwitch: <p>互联网边界防火墙计量开关</p><p>枚举值：</p><ul><li>0： 关闭</li><li>1： 打开</li></ul>
        # @type EdgeElasticTrafficSwitch: Integer
        # @param EdgeWidth: <p>互联网边界防火墙总带宽，单位：Mbps</p>
        # @type EdgeWidth: Integer
        # @param SendBypassWidth: <p>赠送的旁路带宽数据，单位：Mbps</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SendBypassWidth: Integer
        # @param SerialRegionLst: <p>串行地域带宽分配</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SerialRegionLst: Array
        # @param UnUsedQuota: <p>可配置实例个数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UnUsedQuota: Integer
        # @param UnUsedWidth: <p>剩余可分配通用带宽 单位M</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UnUsedWidth: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BypassWidth, :EdgeElasticBandwidth, :EdgeElasticBandwidthLimit, :EdgeElasticSwitch, :EdgeElasticTrafficSwitch, :EdgeWidth, :SendBypassWidth, :SerialRegionLst, :UnUsedQuota, :UnUsedWidth, :RequestId

        def initialize(bypasswidth=nil, edgeelasticbandwidth=nil, edgeelasticbandwidthlimit=nil, edgeelasticswitch=nil, edgeelastictrafficswitch=nil, edgewidth=nil, sendbypasswidth=nil, serialregionlst=nil, unusedquota=nil, unusedwidth=nil, requestid=nil)
          @BypassWidth = bypasswidth
          @EdgeElasticBandwidth = edgeelasticbandwidth
          @EdgeElasticBandwidthLimit = edgeelasticbandwidthlimit
          @EdgeElasticSwitch = edgeelasticswitch
          @EdgeElasticTrafficSwitch = edgeelastictrafficswitch
          @EdgeWidth = edgewidth
          @SendBypassWidth = sendbypasswidth
          @SerialRegionLst = serialregionlst
          @UnUsedQuota = unusedquota
          @UnUsedWidth = unusedwidth
          @RequestId = requestid
        end

        def deserialize(params)
          @BypassWidth = params['BypassWidth']
          @EdgeElasticBandwidth = params['EdgeElasticBandwidth']
          @EdgeElasticBandwidthLimit = params['EdgeElasticBandwidthLimit']
          @EdgeElasticSwitch = params['EdgeElasticSwitch']
          @EdgeElasticTrafficSwitch = params['EdgeElasticTrafficSwitch']
          @EdgeWidth = params['EdgeWidth']
          @SendBypassWidth = params['SendBypassWidth']
          unless params['SerialRegionLst'].nil?
            @SerialRegionLst = []
            params['SerialRegionLst'].each do |i|
              serialregioninfo_tmp = SerialRegionInfo.new
              serialregioninfo_tmp.deserialize(i)
              @SerialRegionLst << serialregioninfo_tmp
            end
          end
          @UnUsedQuota = params['UnUsedQuota']
          @UnUsedWidth = params['UnUsedWidth']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSourceAsset请求参数结构体
      class DescribeSourceAssetRequest < TencentCloud::Common::AbstractModel
        # @param ChooseType: ChooseType为1，查询已经分组的资产；ChooseType不为1查询没有分组的资产
        # @type ChooseType: String
        # @param FuzzySearch: 模糊查询
        # @type FuzzySearch: String
        # @param InsType: 资产类型 1公网 2内网
        # @type InsType: String
        # @param Limit: 查询单页的最大值；eg：10；则最多返回10条结果
        # @type Limit: Integer
        # @param Offset: 查询结果的偏移量
        # @type Offset: Integer
        # @param Zone: 地域
        # @type Zone: String

        attr_accessor :ChooseType, :FuzzySearch, :InsType, :Limit, :Offset, :Zone

        def initialize(choosetype=nil, fuzzysearch=nil, instype=nil, limit=nil, offset=nil, zone=nil)
          @ChooseType = choosetype
          @FuzzySearch = fuzzysearch
          @InsType = instype
          @Limit = limit
          @Offset = offset
          @Zone = zone
        end

        def deserialize(params)
          @ChooseType = params['ChooseType']
          @FuzzySearch = params['FuzzySearch']
          @InsType = params['InsType']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Zone = params['Zone']
        end
      end

      # DescribeSourceAsset返回参数结构体
      class DescribeSourceAssetResponse < TencentCloud::Common::AbstractModel
        # @param Data: 数据
        # @type Data: Array
        # @param Total: 返回数据总数
        # @type Total: Integer
        # @param ZoneList: 地域集合
        # @type ZoneList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :ZoneList, :RequestId

        def initialize(data=nil, total=nil, zonelist=nil, requestid=nil)
          @Data = data
          @Total = total
          @ZoneList = zonelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              instanceinfo_tmp = InstanceInfo.new
              instanceinfo_tmp.deserialize(i)
              @Data << instanceinfo_tmp
            end
          end
          @Total = params['Total']
          unless params['ZoneList'].nil?
            @ZoneList = []
            params['ZoneList'].each do |i|
              assetzone_tmp = AssetZone.new
              assetzone_tmp.deserialize(i)
              @ZoneList << assetzone_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSwitchError请求参数结构体
      class DescribeSwitchErrorRequest < TencentCloud::Common::AbstractModel
        # @param FwType: <p>EDGE_FW : 互联网边界防火墙 , NDR: 流量分析，VPC_FW：VPC边界防火墙</p>
        # @type FwType: String

        attr_accessor :FwType

        def initialize(fwtype=nil)
          @FwType = fwtype
        end

        def deserialize(params)
          @FwType = params['FwType']
        end
      end

      # DescribeSwitchError返回参数结构体
      class DescribeSwitchErrorResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>错误信息列表</p>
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
              switcherror_tmp = SwitchError.new
              switcherror_tmp.deserialize(i)
              @Data << switcherror_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSwitchLists请求参数结构体
      class DescribeSwitchListsRequest < TencentCloud::Common::AbstractModel
        # @param Area: 地域 上海/重庆/广州，等等
        # @type Area: String
        # @param By: 排序字段 PortTimes(风险端口数)
        # @type By: String
        # @param Limit: 条数  默认值:10
        # @type Limit: Integer
        # @param Offset: 偏移值 默认值: 0
        # @type Offset: Integer
        # @param Order: 排序，desc：降序，asc：升序
        # @type Order: String
        # @param SearchValue: 搜索值  例子："{"common":"106.54.189.45"}"
        # @type SearchValue: String
        # @param Status: 防火墙状态，-1：全部，0：关闭，1：开启
        # @type Status: Integer
        # @param Type: 资产类型 CVM/NAT/VPN/CLB/其它
        # @type Type: String

        attr_accessor :Area, :By, :Limit, :Offset, :Order, :SearchValue, :Status, :Type

        def initialize(area=nil, by=nil, limit=nil, offset=nil, order=nil, searchvalue=nil, status=nil, type=nil)
          @Area = area
          @By = by
          @Limit = limit
          @Offset = offset
          @Order = order
          @SearchValue = searchvalue
          @Status = status
          @Type = type
        end

        def deserialize(params)
          @Area = params['Area']
          @By = params['By']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @SearchValue = params['SearchValue']
          @Status = params['Status']
          @Type = params['Type']
        end
      end

      # DescribeSwitchLists返回参数结构体
      class DescribeSwitchListsResponse < TencentCloud::Common::AbstractModel
        # @param AreaLists: 区域列表
        # @type AreaLists: Array
        # @param Data: 列表数据
        # @type Data: Array
        # @param OffNum: 关闭个数
        # @type OffNum: Integer
        # @param OnNum: 打开个数
        # @type OnNum: Integer
        # @param Total: 总条数
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AreaLists, :Data, :OffNum, :OnNum, :Total, :RequestId

        def initialize(arealists=nil, data=nil, offnum=nil, onnum=nil, total=nil, requestid=nil)
          @AreaLists = arealists
          @Data = data
          @OffNum = offnum
          @OnNum = onnum
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          @AreaLists = params['AreaLists']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              switchlistsdata_tmp = SwitchListsData.new
              switchlistsdata_tmp.deserialize(i)
              @Data << switchlistsdata_tmp
            end
          end
          @OffNum = params['OffNum']
          @OnNum = params['OnNum']
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTLogInfo请求参数结构体
      class DescribeTLogInfoRequest < TencentCloud::Common::AbstractModel
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param QueryType: 类型 1 告警 2阻断
        # @type QueryType: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param SearchValue: 查询条件
        # @type SearchValue: String

        attr_accessor :EndTime, :QueryType, :StartTime, :SearchValue

        def initialize(endtime=nil, querytype=nil, starttime=nil, searchvalue=nil)
          @EndTime = endtime
          @QueryType = querytype
          @StartTime = starttime
          @SearchValue = searchvalue
        end

        def deserialize(params)
          @EndTime = params['EndTime']
          @QueryType = params['QueryType']
          @StartTime = params['StartTime']
          @SearchValue = params['SearchValue']
        end
      end

      # DescribeTLogInfo返回参数结构体
      class DescribeTLogInfoResponse < TencentCloud::Common::AbstractModel
        # @param Data: "NetworkNum":网络扫描探测
        #  "HandleNum": 待处理事件
        # "BanNum":
        #   "VulNum": 漏洞利用
        #   "OutNum": 失陷主机
        # "BruteForceNum": 0
        # @type Data: :class:`Tencentcloud::Cfw.v20190904.models.TLogInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = TLogInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTLogIpList请求参数结构体
      class DescribeTLogIpListRequest < TencentCloud::Common::AbstractModel
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param QueryType: 类型 1 告警 2阻断
        # @type QueryType: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param Top: top数
        # @type Top: Integer
        # @param SearchValue: 查询条件
        # @type SearchValue: String

        attr_accessor :EndTime, :QueryType, :StartTime, :Top, :SearchValue

        def initialize(endtime=nil, querytype=nil, starttime=nil, top=nil, searchvalue=nil)
          @EndTime = endtime
          @QueryType = querytype
          @StartTime = starttime
          @Top = top
          @SearchValue = searchvalue
        end

        def deserialize(params)
          @EndTime = params['EndTime']
          @QueryType = params['QueryType']
          @StartTime = params['StartTime']
          @Top = params['Top']
          @SearchValue = params['SearchValue']
        end
      end

      # DescribeTLogIpList返回参数结构体
      class DescribeTLogIpListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 数据集合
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
              staticinfo_tmp = StaticInfo.new
              staticinfo_tmp.deserialize(i)
              @Data << staticinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTableStatus请求参数结构体
      class DescribeTableStatusRequest < TencentCloud::Common::AbstractModel
        # @param EdgeId: EdgeId值两个vpc间的边id vpc填Edgeid，不要填Area；
        # @type EdgeId: String
        # @param Status: 状态值，0：检查表的状态 确实只有一个默认值
        # @type Status: Integer
        # @param Area: Nat所在地域 NAT填Area，不要填Edgeid；
        # @type Area: String
        # @param Direction: 方向，0：出站，1：入站 默认值为 0
        # @type Direction: Integer

        attr_accessor :EdgeId, :Status, :Area, :Direction

        def initialize(edgeid=nil, status=nil, area=nil, direction=nil)
          @EdgeId = edgeid
          @Status = status
          @Area = area
          @Direction = direction
        end

        def deserialize(params)
          @EdgeId = params['EdgeId']
          @Status = params['Status']
          @Area = params['Area']
          @Direction = params['Direction']
        end
      end

      # DescribeTableStatus返回参数结构体
      class DescribeTableStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: 0：正常，其它：不正常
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

      # DescribeUnHandleEventTabList请求参数结构体
      class DescribeUnHandleEventTabListRequest < TencentCloud::Common::AbstractModel
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param StartTime: 开始时间
        # @type StartTime: String
        # @param AssetID: 查询示例ID
        # @type AssetID: String

        attr_accessor :EndTime, :StartTime, :AssetID

        def initialize(endtime=nil, starttime=nil, assetid=nil)
          @EndTime = endtime
          @StartTime = starttime
          @AssetID = assetid
        end

        def deserialize(params)
          @EndTime = params['EndTime']
          @StartTime = params['StartTime']
          @AssetID = params['AssetID']
        end
      end

      # DescribeUnHandleEventTabList返回参数结构体
      class DescribeUnHandleEventTabListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 租户伪攻击链未处置事件
        # @type Data: :class:`Tencentcloud::Cfw.v20190904.models.UnHandleEvent`
        # @param ReturnCode: 错误码，0成功 非0错误
        # @type ReturnCode: Integer
        # @param ReturnMsg: 返回信息 success成功
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :ReturnCode, :ReturnMsg, :RequestId

        def initialize(data=nil, returncode=nil, returnmsg=nil, requestid=nil)
          @Data = data
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UnHandleEvent.new
            @Data.deserialize(params['Data'])
          end
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # DescribeVpcAcRule请求参数结构体
      class DescribeVpcAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param Index: <p>需要查询的索引，特定场景使用，可不填</p>
        # @type Index: String
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param StartTime: <p>检索的起始时间，规则创建时间，可不传</p><p>参数格式：2022-07-27 16:00:00</p>
        # @type StartTime: String
        # @param EndTime: <p>检索的截止时间，规则创建时间，可不传</p><p>参数格式：2022-07-27 16:00:00</p>
        # @type EndTime: String
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值</p>
        # @type Order: String
        # @param By: <p>排序所用到的字段</p>
        # @type By: String

        attr_accessor :Limit, :Offset, :Index, :Filters, :StartTime, :EndTime, :Order, :By

        def initialize(limit=nil, offset=nil, index=nil, filters=nil, starttime=nil, endtime=nil, order=nil, by=nil)
          @Limit = limit
          @Offset = offset
          @Index = index
          @Filters = filters
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Index = params['Index']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeVpcAcRule返回参数结构体
      class DescribeVpcAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总条数</p>
        # @type Total: Integer
        # @param Data: <p>内网间访问控制列表数据</p>
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :Data, :RequestId

        def initialize(total=nil, data=nil, requestid=nil)
          @Total = total
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              vpcruleitem_tmp = VpcRuleItem.new
              vpcruleitem_tmp.deserialize(i)
              @Data << vpcruleitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVpcAclEdgeRange请求参数结构体
      class DescribeVpcAclEdgeRangeRequest < TencentCloud::Common::AbstractModel
        # @param FromList: 规则列表来源：rules，来源于当前已配置的规则；switchs，来源于开关列表
        # @type FromList: String
        # @param Index: 需要查询的索引，特定场景使用，可不填
        # @type Index: String
        # @param Filters: 过滤条件组合
        # @type Filters: Array
        # @param Limit: 每页条数
        # @type Limit: Integer
        # @param Offset: 偏移值
        # @type Offset: Integer
        # @param StartTime: 检索的起始时间，可不传
        # @type StartTime: String
        # @param EndTime: 检索的截止时间，可不传
        # @type EndTime: String
        # @param Order: desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值
        # @type Order: String
        # @param By: 排序所用到的字段
        # @type By: String

        attr_accessor :FromList, :Index, :Filters, :Limit, :Offset, :StartTime, :EndTime, :Order, :By

        def initialize(fromlist=nil, index=nil, filters=nil, limit=nil, offset=nil, starttime=nil, endtime=nil, order=nil, by=nil)
          @FromList = fromlist
          @Index = index
          @Filters = filters
          @Limit = limit
          @Offset = offset
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @By = by
        end

        def deserialize(params)
          @FromList = params['FromList']
          @Index = params['Index']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeVpcAclEdgeRange返回参数结构体
      class DescribeVpcAclEdgeRangeResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param EdgeRanges: 内网间访问控制规则的生效范围列表
        # @type EdgeRanges: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :EdgeRanges, :RequestId

        def initialize(totalcount=nil, edgeranges=nil, requestid=nil)
          @TotalCount = totalcount
          @EdgeRanges = edgeranges
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['EdgeRanges'].nil?
            @EdgeRanges = []
            params['EdgeRanges'].each do |i|
              edgerange_tmp = EdgeRange.new
              edgerange_tmp.deserialize(i)
              @EdgeRanges << edgerange_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVpcFwCcnPolicyWhiteList请求参数结构体
      class DescribeVpcFwCcnPolicyWhiteListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeVpcFwCcnPolicyWhiteList返回参数结构体
      class DescribeVpcFwCcnPolicyWhiteListResponse < TencentCloud::Common::AbstractModel
        # @param SupportCcnPolicy: <p>支持自动接入和策略路由的CCN列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportCcnPolicy: Array
        # @param SupportCcnPolicyCidr: <p>自动接入中支持自定义cidr的CCN列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportCcnPolicyCidr: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SupportCcnPolicy, :SupportCcnPolicyCidr, :RequestId

        def initialize(supportccnpolicy=nil, supportccnpolicycidr=nil, requestid=nil)
          @SupportCcnPolicy = supportccnpolicy
          @SupportCcnPolicyCidr = supportccnpolicycidr
          @RequestId = requestid
        end

        def deserialize(params)
          @SupportCcnPolicy = params['SupportCcnPolicy']
          @SupportCcnPolicyCidr = params['SupportCcnPolicyCidr']
          @RequestId = params['RequestId']
        end
      end

      # DescribeVpcFwGroupSwitch请求参数结构体
      class DescribeVpcFwGroupSwitchRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param StartTime: <p>检索的起始时间，可不传</p>
        # @type StartTime: String
        # @param EndTime: <p>检索的截止时间，可不传</p>
        # @type EndTime: String
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值</p>
        # @type Order: String
        # @param By: <p>排序所用到的字段</p>
        # @type By: String

        attr_accessor :Limit, :Offset, :Filters, :StartTime, :EndTime, :Order, :By

        def initialize(limit=nil, offset=nil, filters=nil, starttime=nil, endtime=nil, order=nil, by=nil)
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeVpcFwGroupSwitch返回参数结构体
      class DescribeVpcFwGroupSwitchResponse < TencentCloud::Common::AbstractModel
        # @param SwitchList: <p>开关列表</p>
        # @type SwitchList: Array
        # @param Total: <p>开关总个数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SwitchList, :Total, :RequestId

        def initialize(switchlist=nil, total=nil, requestid=nil)
          @SwitchList = switchlist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SwitchList'].nil?
            @SwitchList = []
            params['SwitchList'].each do |i|
              fwgroupswitchshow_tmp = FwGroupSwitchShow.new
              fwgroupswitchshow_tmp.deserialize(i)
              @SwitchList << fwgroupswitchshow_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeVpcFwIpStat请求参数结构体
      class DescribeVpcFwIpStatRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param FwGroupId: <p>防火墙组ID</p>
        # @type FwGroupId: String
        # @param FwInsId: <p>防火墙的实例id</p>
        # @type FwInsId: String
        # @param TimeType: <p>选择的时间区间 1:1小时内，2: 24 小时 ，3：7天， 4：1个月</p>
        # @type TimeType: Integer
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param StartTime: <p>检索的起始时间，可不传</p>
        # @type StartTime: String
        # @param EndTime: <p>检索的截止时间，可不传</p>
        # @type EndTime: String
        # @param Order: <p>desc：降序；asc：升序。根据By字段的值进行排序，这里传参的话则By也必须有值</p>
        # @type Order: String
        # @param By: <p>排序所用到的字段</p>
        # @type By: String

        attr_accessor :Limit, :Offset, :FwGroupId, :FwInsId, :TimeType, :Filters, :StartTime, :EndTime, :Order, :By

        def initialize(limit=nil, offset=nil, fwgroupid=nil, fwinsid=nil, timetype=nil, filters=nil, starttime=nil, endtime=nil, order=nil, by=nil)
          @Limit = limit
          @Offset = offset
          @FwGroupId = fwgroupid
          @FwInsId = fwinsid
          @TimeType = timetype
          @Filters = filters
          @StartTime = starttime
          @EndTime = endtime
          @Order = order
          @By = by
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
          @FwGroupId = params['FwGroupId']
          @FwInsId = params['FwInsId']
          @TimeType = params['TimeType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Order = params['Order']
          @By = params['By']
        end
      end

      # DescribeVpcFwIpStat返回参数结构体
      class DescribeVpcFwIpStatResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>单台cvm峰值带宽统计列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param Total: <p>总行数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param Status: <p>异步查询状态，1查询执行中，0查询已结束</p>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Total, :Status, :RequestId

        def initialize(data=nil, total=nil, status=nil, requestid=nil)
          @Data = data
          @Total = total
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              fwgroupipflowstat_tmp = FwGroupIpFlowStat.new
              fwgroupipflowstat_tmp.deserialize(i)
              @Data << fwgroupipflowstat_tmp
            end
          end
          @Total = params['Total']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # 处置建议-条目
      class DisposalSuggestionItem < TencentCloud::Common::AbstractModel
        # @param Action: 处置动作
        # @type Action: String
        # @param Target: 处置对象
        # @type Target: String
        # @param Priority: 处置优先级
        # @type Priority: String
        # @param Suggestion: 处置建议
        # @type Suggestion: String

        attr_accessor :Action, :Target, :Priority, :Suggestion

        def initialize(action=nil, target=nil, priority=nil, suggestion=nil)
          @Action = action
          @Target = target
          @Priority = priority
          @Suggestion = suggestion
        end

        def deserialize(params)
          @Action = params['Action']
          @Target = params['Target']
          @Priority = params['Priority']
          @Suggestion = params['Suggestion']
        end
      end

      # 设置nat防火墙的vpc dns 接入开关
      class DnsVpcSwitch < TencentCloud::Common::AbstractModel
        # @param VpcId: vpc id
        # @type VpcId: String
        # @param Status: 0：设置为关闭 1:设置为打开
        # @type Status: Integer

        attr_accessor :VpcId, :Status

        def initialize(vpcid=nil, status=nil)
          @VpcId = vpcid
          @Status = status
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @Status = params['Status']
        end
      end

      # 边界防火墙公网IP开关列表
      class EdgeIpInfo < TencentCloud::Common::AbstractModel
        # @param AssetType: <p>资产类型</p>
        # @type AssetType: String
        # @param Domain: <p>域名化CLB的域名</p>
        # @type Domain: String
        # @param EipChecked: <p>资产状态展示</p><p>枚举值：</p><ul><li>0： 资产状态未同步</li><li>1： 资产状态已同步</li></ul>
        # @type EipChecked: Integer
        # @param EndpointBindEipNum: <p>0: 开启开关时提示要创建私有连接。<br>1: 关闭该开关时提示删除私有连接。<br>如果大于 1: 关闭开关 、开启开关不需提示创建删除私有连接。</p>
        # @type EndpointBindEipNum: Integer
        # @param EndpointId: <p>私有连接ID</p>
        # @type EndpointId: String
        # @param EndpointIp: <p>私有连接IP</p>
        # @type EndpointIp: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param InstanceName: <p>实例名</p>
        # @type InstanceName: String
        # @param IntranetIp: <p>内网IP</p>
        # @type IntranetIp: String
        # @param IsPublicClb: <p>0: 不是公网CLB 可以开启串行开关<br>1: 是公网CLB 不可以开启串行开关</p>
        # @type IsPublicClb: Integer
        # @param IsRegionEip: <p>是否为region eip<br>0 不为region eip，不能选择串行<br>1 为region eip 可以选择串行</p>
        # @type IsRegionEip: Integer
        # @param IsSerialRegion: <p>0: 该地域暂未支持串行<br>1: 该用户未在该地域配置串行带宽<br>2: 该用户已在该地域配置串行带宽，可以开启串行开关</p><ol start="3"><li>该地域可以支持串行，但是未部署公共集群</li></ol>
        # @type IsSerialRegion: Integer
        # @param LastScanTime: <p>最近扫描时间</p>
        # @type LastScanTime: String
        # @param OverUsedStatus: <p>IP超量状态</p>
        # @type OverUsedStatus: Integer
        # @param PortRiskCount: <p>风险端口数</p>
        # @type PortRiskCount: Integer
        # @param PublicIp: <p>公网IP</p>
        # @type PublicIp: String
        # @param PublicIpType: <p>公网 IP 类型 1 公网,2 弹性,3 弹性ipv6,4 anycastIP, 6 HighQualityEIP</p>
        # @type PublicIpType: Integer
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param ScanMode: <p>扫描深度</p>
        # @type ScanMode: String
        # @param ScanStatus: <p>扫描状态</p>
        # @type ScanStatus: Integer
        # @param Status: <p>开关状态<br>0 : 关闭<br>1 : 开启<br>2 : 开启中<br>3 : 关闭中<br>4 : 异常</p>
        # @type Status: Integer
        # @param SwitchMode: <p>0 : 旁路<br>1 : 串行<br>2 : 正在模式切换</p>
        # @type SwitchMode: Integer
        # @param SwitchSupportType: <p>0 都不支持<br>1 支持旁路<br>2 支持串行<br>3 旁路串行都支持</p>
        # @type SwitchSupportType: Integer
        # @param SwitchWeight: <p>开关权重</p>
        # @type SwitchWeight: Integer
        # @param VpcId: <p>EIP 所关联的VPC</p>
        # @type VpcId: String

        attr_accessor :AssetType, :Domain, :EipChecked, :EndpointBindEipNum, :EndpointId, :EndpointIp, :InstanceId, :InstanceName, :IntranetIp, :IsPublicClb, :IsRegionEip, :IsSerialRegion, :LastScanTime, :OverUsedStatus, :PortRiskCount, :PublicIp, :PublicIpType, :Region, :ScanMode, :ScanStatus, :Status, :SwitchMode, :SwitchSupportType, :SwitchWeight, :VpcId

        def initialize(assettype=nil, domain=nil, eipchecked=nil, endpointbindeipnum=nil, endpointid=nil, endpointip=nil, instanceid=nil, instancename=nil, intranetip=nil, ispublicclb=nil, isregioneip=nil, isserialregion=nil, lastscantime=nil, overusedstatus=nil, portriskcount=nil, publicip=nil, publiciptype=nil, region=nil, scanmode=nil, scanstatus=nil, status=nil, switchmode=nil, switchsupporttype=nil, switchweight=nil, vpcid=nil)
          @AssetType = assettype
          @Domain = domain
          @EipChecked = eipchecked
          @EndpointBindEipNum = endpointbindeipnum
          @EndpointId = endpointid
          @EndpointIp = endpointip
          @InstanceId = instanceid
          @InstanceName = instancename
          @IntranetIp = intranetip
          @IsPublicClb = ispublicclb
          @IsRegionEip = isregioneip
          @IsSerialRegion = isserialregion
          @LastScanTime = lastscantime
          @OverUsedStatus = overusedstatus
          @PortRiskCount = portriskcount
          @PublicIp = publicip
          @PublicIpType = publiciptype
          @Region = region
          @ScanMode = scanmode
          @ScanStatus = scanstatus
          @Status = status
          @SwitchMode = switchmode
          @SwitchSupportType = switchsupporttype
          @SwitchWeight = switchweight
          @VpcId = vpcid
        end

        def deserialize(params)
          @AssetType = params['AssetType']
          @Domain = params['Domain']
          @EipChecked = params['EipChecked']
          @EndpointBindEipNum = params['EndpointBindEipNum']
          @EndpointId = params['EndpointId']
          @EndpointIp = params['EndpointIp']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @IntranetIp = params['IntranetIp']
          @IsPublicClb = params['IsPublicClb']
          @IsRegionEip = params['IsRegionEip']
          @IsSerialRegion = params['IsSerialRegion']
          @LastScanTime = params['LastScanTime']
          @OverUsedStatus = params['OverUsedStatus']
          @PortRiskCount = params['PortRiskCount']
          @PublicIp = params['PublicIp']
          @PublicIpType = params['PublicIpType']
          @Region = params['Region']
          @ScanMode = params['ScanMode']
          @ScanStatus = params['ScanStatus']
          @Status = params['Status']
          @SwitchMode = params['SwitchMode']
          @SwitchSupportType = params['SwitchSupportType']
          @SwitchWeight = params['SwitchWeight']
          @VpcId = params['VpcId']
        end
      end

      # 边界防火墙公网IP开关列表
      class EdgeIpInfoSimple < TencentCloud::Common::AbstractModel
        # @param PublicIp: 公网IP
        # @type PublicIp: String
        # @param PublicIpType: 公网 IP 类型 1 公网,2 弹性,3 弹性ipv6,4 anycastIP, 6 HighQualityEIP
        # @type PublicIpType: Integer
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名
        # @type InstanceName: String
        # @param Status: 开关状态
        # 0 : 关闭
        # 1 : 开启
        # 2 : 开启中
        # 3 : 关闭中
        # 4 : 异常
        # @type Status: Integer
        # @param SwitchMode: 0 : 旁路 1 : 串行 2 : 正在模式切换
        # @type SwitchMode: Integer
        # @param Region: 地域
        # @type Region: String
        # @param AssetType: 资产类型
        # @type AssetType: String

        attr_accessor :PublicIp, :PublicIpType, :InstanceId, :InstanceName, :Status, :SwitchMode, :Region, :AssetType

        def initialize(publicip=nil, publiciptype=nil, instanceid=nil, instancename=nil, status=nil, switchmode=nil, region=nil, assettype=nil)
          @PublicIp = publicip
          @PublicIpType = publiciptype
          @InstanceId = instanceid
          @InstanceName = instancename
          @Status = status
          @SwitchMode = switchmode
          @Region = region
          @AssetType = assettype
        end

        def deserialize(params)
          @PublicIp = params['PublicIp']
          @PublicIpType = params['PublicIpType']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Status = params['Status']
          @SwitchMode = params['SwitchMode']
          @Region = params['Region']
          @AssetType = params['AssetType']
        end
      end

      # 开启、关闭 防火墙互联网边界开关
      class EdgeIpSwitch < TencentCloud::Common::AbstractModel
        # @param PublicIp: 公网IP
        # @type PublicIp: String
        # @param SubnetId: vpc 中第一个EIP开关打开，需要指定子网创建私有连接
        # @type SubnetId: String
        # @param EndpointIp: 创建私有连接指定IP
        # @type EndpointIp: String
        # @param SwitchMode: 0 : 旁路 1 : 串行
        # @type SwitchMode: Integer

        attr_accessor :PublicIp, :SubnetId, :EndpointIp, :SwitchMode

        def initialize(publicip=nil, subnetid=nil, endpointip=nil, switchmode=nil)
          @PublicIp = publicip
          @SubnetId = subnetid
          @EndpointIp = endpointip
          @SwitchMode = switchmode
        end

        def deserialize(params)
          @PublicIp = params['PublicIp']
          @SubnetId = params['SubnetId']
          @EndpointIp = params['EndpointIp']
          @SwitchMode = params['SwitchMode']
        end
      end

      # vpc间防火墙规则生效范围列表
      class EdgeRange < TencentCloud::Common::AbstractModel
        # @param EdgeId: 规则生效的范围id，是在哪对vpc之间还是针对所有vpc间生效
        # @type EdgeId: String
        # @param EdgeName: EdgeId对应的名称
        # @type EdgeName: String
        # @param SrcId: 本端网络实例Id
        # @type SrcId: String
        # @param SrcRegion: 本端网络实例所属地域
        # @type SrcRegion: String
        # @param SrcName: 本端网络实例名称
        # @type SrcName: String
        # @param SrcCidr: 本端网络实例cidr，多个以逗号分隔
        # @type SrcCidr: String
        # @param DstId: 对端网络实例Id
        # @type DstId: String
        # @param DstRegion: 对端网络实例所属地域
        # @type DstRegion: String
        # @param DstName: 对端网络实例名称
        # @type DstName: String
        # @param DstCidr: 对端网络实例cidr，多个以逗号分隔
        # @type DstCidr: String

        attr_accessor :EdgeId, :EdgeName, :SrcId, :SrcRegion, :SrcName, :SrcCidr, :DstId, :DstRegion, :DstName, :DstCidr

        def initialize(edgeid=nil, edgename=nil, srcid=nil, srcregion=nil, srcname=nil, srccidr=nil, dstid=nil, dstregion=nil, dstname=nil, dstcidr=nil)
          @EdgeId = edgeid
          @EdgeName = edgename
          @SrcId = srcid
          @SrcRegion = srcregion
          @SrcName = srcname
          @SrcCidr = srccidr
          @DstId = dstid
          @DstRegion = dstregion
          @DstName = dstname
          @DstCidr = dstcidr
        end

        def deserialize(params)
          @EdgeId = params['EdgeId']
          @EdgeName = params['EdgeName']
          @SrcId = params['SrcId']
          @SrcRegion = params['SrcRegion']
          @SrcName = params['SrcName']
          @SrcCidr = params['SrcCidr']
          @DstId = params['DstId']
          @DstRegion = params['DstRegion']
          @DstName = params['DstName']
          @DstCidr = params['DstCidr']
        end
      end

      # 私有连接端点信息
      class EndpointInfo < TencentCloud::Common::AbstractModel
        # @param EndpointId: 引流私有连接端点id
        # @type EndpointId: String
        # @param VpcId: 引流VpcId
        # @type VpcId: String
        # @param Region: 所属地域
        # @type Region: String
        # @param VpcCidr: 引流Vpc的Cidr
        # @type VpcCidr: String

        attr_accessor :EndpointId, :VpcId, :Region, :VpcCidr

        def initialize(endpointid=nil, vpcid=nil, region=nil, vpccidr=nil)
          @EndpointId = endpointid
          @VpcId = vpcid
          @Region = region
          @VpcCidr = vpccidr
        end

        def deserialize(params)
          @EndpointId = params['EndpointId']
          @VpcId = params['VpcId']
          @Region = params['Region']
          @VpcCidr = params['VpcCidr']
        end
      end

      # 企业安全组自动化任务信息
      class EnterpriseSecurityGroupRuleBetaInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务id
        # @type TaskId: Integer
        # @param TaskName: 任务名称
        # @type TaskName: String
        # @param LastTime: 时间
        # @type LastTime: String

        attr_accessor :TaskId, :TaskName, :LastTime

        def initialize(taskid=nil, taskname=nil, lasttime=nil)
          @TaskId = taskid
          @TaskName = taskname
          @LastTime = lasttime
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @LastTime = params['LastTime']
        end
      end

      # 企业安全组规则列表信息
      class EnterpriseSecurityGroupRuleRuleInfo < TencentCloud::Common::AbstractModel
        # @param OrderIndex: 排序
        # @type OrderIndex: Integer
        # @param RuleUuid: 主键id
        # @type RuleUuid: Integer
        # @param Uuid: 规则uuid
        # @type Uuid: String
        # @param SourceId: 源规则内容
        # @type SourceId: String
        # @param SourceType: 源规则类型
        # 取值范围 0/1/2/3/4/5/6/7/8/9/100
        # 0表示ip(net),
        # 1表示VPC实例(instance)
        # 2表示子网实例(instance)
        # 3表示CVM实例(instance)
        # 4表示CLB实例(instance)
        # 5表示ENI实例(instance)
        # 6表示数据库实例(instance)
        # 7表示模板(template)
        # 8表示标签(tag)
        # 9表示地域(region)
        # 100表示资产分组(resourcegroup)
        # @type SourceType: Integer
        # @param TargetId: 目的规则内容
        # @type TargetId: String
        # @param TargetType: 目的规则类型
        # 取值范围 0/1/2/3/4/5/6/7/8/9/100
        # 0表示ip(net),
        # 1表示VPC实例(instance)
        # 2表示子网实例(instance)
        # 3表示CVM实例(instance)
        # 4表示CLB实例(instance)
        # 5表示ENI实例(instance)
        # 6表示数据库实例(instance)
        # 7表示模板(template)
        # 8表示标签(tag)
        # 9表示地域(region)
        # 100表示资产分组(resourcegroup)
        # @type TargetType: Integer
        # @param Protocol: 协议名称
        # 取值范围:TCP/ANY/ICMP/UDP
        # ANY:表示所有
        # @type Protocol: String
        # @param Port: 端口
        # @type Port: String
        # @param Strategy: 规则策略
        # 取值范围:1/2
        # 1:阻断
        # 2:放行
        # @type Strategy: Integer
        # @param Status: 规则启用状态
        # 取值范围： 0/1
        # 0:未开启
        # 1:开启
        # @type Status: Integer
        # @param Detail: 描述
        # @type Detail: String
        # @param AclTags: 标签
        # @type AclTags: String
        # @param IsNew: 规则最新一次是否有改动
        # 取值范围：0/1
        # 0:否
        # 1:是
        # @type IsNew: Integer
        # @param Region: 地域
        # @type Region: String
        # @param IsDelay: 是否延迟下发规则
        # 取值范围：0/1
        # 0:立即下发 1:延迟下发
        # @type IsDelay: Integer
        # @param ServiceTemplateId: 服务模板id
        # @type ServiceTemplateId: String
        # @param SouInstanceName: 源资产名称
        # @type SouInstanceName: String
        # @param SouPublicIp: 源资产公网ip
        # @type SouPublicIp: String
        # @param SouPrivateIp: 源资产内网ip
        # @type SouPrivateIp: String
        # @param SouCidr: 源资产网段信息
        # @type SouCidr: String
        # @param SouParameterName: 源模板名称
        # @type SouParameterName: String
        # @param InstanceName: 目的资产名称
        # @type InstanceName: String
        # @param PublicIp: 目的资产公网ip
        # @type PublicIp: String
        # @param PrivateIp: 目的资产内网ip
        # @type PrivateIp: String
        # @param Cidr: 目的资产网段信息
        # @type Cidr: String
        # @param ParameterName: 目的模板名称
        # @type ParameterName: String
        # @param ProtocolPortName: 端口模板名称
        # @type ProtocolPortName: String
        # @param BetaList: 自动化任务信息
        # @type BetaList: Array
        # @param Id: 规则id  等同RuleUuid
        # @type Id: Integer
        # @param DnsParseCount: 域名解析的IP统计
        # @type DnsParseCount: :class:`Tencentcloud::Cfw.v20190904.models.SgDnsParseCount`
        # @param CreateTime: 规则创建时间
        # @type CreateTime: String
        # @param UpdateTime: 规则最近更新时间
        # @type UpdateTime: String
        # @param RulePartition: 规则分区，1最前分区，2中间分区，3最后分区
        # @type RulePartition: Integer
        # @param Scope: 规则生效范围，SG安全组，LH轻量服务器
        # @type Scope: String

        attr_accessor :OrderIndex, :RuleUuid, :Uuid, :SourceId, :SourceType, :TargetId, :TargetType, :Protocol, :Port, :Strategy, :Status, :Detail, :AclTags, :IsNew, :Region, :IsDelay, :ServiceTemplateId, :SouInstanceName, :SouPublicIp, :SouPrivateIp, :SouCidr, :SouParameterName, :InstanceName, :PublicIp, :PrivateIp, :Cidr, :ParameterName, :ProtocolPortName, :BetaList, :Id, :DnsParseCount, :CreateTime, :UpdateTime, :RulePartition, :Scope

        def initialize(orderindex=nil, ruleuuid=nil, uuid=nil, sourceid=nil, sourcetype=nil, targetid=nil, targettype=nil, protocol=nil, port=nil, strategy=nil, status=nil, detail=nil, acltags=nil, isnew=nil, region=nil, isdelay=nil, servicetemplateid=nil, souinstancename=nil, soupublicip=nil, souprivateip=nil, soucidr=nil, souparametername=nil, instancename=nil, publicip=nil, privateip=nil, cidr=nil, parametername=nil, protocolportname=nil, betalist=nil, id=nil, dnsparsecount=nil, createtime=nil, updatetime=nil, rulepartition=nil, scope=nil)
          @OrderIndex = orderindex
          @RuleUuid = ruleuuid
          @Uuid = uuid
          @SourceId = sourceid
          @SourceType = sourcetype
          @TargetId = targetid
          @TargetType = targettype
          @Protocol = protocol
          @Port = port
          @Strategy = strategy
          @Status = status
          @Detail = detail
          @AclTags = acltags
          @IsNew = isnew
          @Region = region
          @IsDelay = isdelay
          @ServiceTemplateId = servicetemplateid
          @SouInstanceName = souinstancename
          @SouPublicIp = soupublicip
          @SouPrivateIp = souprivateip
          @SouCidr = soucidr
          @SouParameterName = souparametername
          @InstanceName = instancename
          @PublicIp = publicip
          @PrivateIp = privateip
          @Cidr = cidr
          @ParameterName = parametername
          @ProtocolPortName = protocolportname
          @BetaList = betalist
          @Id = id
          @DnsParseCount = dnsparsecount
          @CreateTime = createtime
          @UpdateTime = updatetime
          @RulePartition = rulepartition
          @Scope = scope
        end

        def deserialize(params)
          @OrderIndex = params['OrderIndex']
          @RuleUuid = params['RuleUuid']
          @Uuid = params['Uuid']
          @SourceId = params['SourceId']
          @SourceType = params['SourceType']
          @TargetId = params['TargetId']
          @TargetType = params['TargetType']
          @Protocol = params['Protocol']
          @Port = params['Port']
          @Strategy = params['Strategy']
          @Status = params['Status']
          @Detail = params['Detail']
          @AclTags = params['AclTags']
          @IsNew = params['IsNew']
          @Region = params['Region']
          @IsDelay = params['IsDelay']
          @ServiceTemplateId = params['ServiceTemplateId']
          @SouInstanceName = params['SouInstanceName']
          @SouPublicIp = params['SouPublicIp']
          @SouPrivateIp = params['SouPrivateIp']
          @SouCidr = params['SouCidr']
          @SouParameterName = params['SouParameterName']
          @InstanceName = params['InstanceName']
          @PublicIp = params['PublicIp']
          @PrivateIp = params['PrivateIp']
          @Cidr = params['Cidr']
          @ParameterName = params['ParameterName']
          @ProtocolPortName = params['ProtocolPortName']
          unless params['BetaList'].nil?
            @BetaList = []
            params['BetaList'].each do |i|
              enterprisesecuritygrouprulebetainfo_tmp = EnterpriseSecurityGroupRuleBetaInfo.new
              enterprisesecuritygrouprulebetainfo_tmp.deserialize(i)
              @BetaList << enterprisesecuritygrouprulebetainfo_tmp
            end
          end
          @Id = params['Id']
          unless params['DnsParseCount'].nil?
            @DnsParseCount = SgDnsParseCount.new
            @DnsParseCount.deserialize(params['DnsParseCount'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @RulePartition = params['RulePartition']
          @Scope = params['Scope']
        end
      end

      # ExpandCfwVertical请求参数结构体
      class ExpandCfwVerticalRequest < TencentCloud::Common::AbstractModel
        # @param FwType: <p>nat：nat防火墙，ew：东西向防火墙</p>
        # @type FwType: String
        # @param Width: <p>带宽值，单位：Mbps</p>
        # @type Width: Integer
        # @param CfwInstance: <p>防火墙实例id</p>
        # @type CfwInstance: String
        # @param ElasticBandwidth: <p>弹性带宽上限，单位Mbps</p>
        # @type ElasticBandwidth: Integer
        # @param ElasticSwitch: <p>弹性开关 1打开 0 关闭</p>
        # @type ElasticSwitch: Integer
        # @param ElasticTrafficSwitch: <p>按流量弹性开关</p><p>取值范围：[0, 1]</p><p>默认值：0</p>
        # @type ElasticTrafficSwitch: Integer
        # @param Tags: <p>按量计费标签</p>
        # @type Tags: Array

        attr_accessor :FwType, :Width, :CfwInstance, :ElasticBandwidth, :ElasticSwitch, :ElasticTrafficSwitch, :Tags

        def initialize(fwtype=nil, width=nil, cfwinstance=nil, elasticbandwidth=nil, elasticswitch=nil, elastictrafficswitch=nil, tags=nil)
          @FwType = fwtype
          @Width = width
          @CfwInstance = cfwinstance
          @ElasticBandwidth = elasticbandwidth
          @ElasticSwitch = elasticswitch
          @ElasticTrafficSwitch = elastictrafficswitch
          @Tags = tags
        end

        def deserialize(params)
          @FwType = params['FwType']
          @Width = params['Width']
          @CfwInstance = params['CfwInstance']
          @ElasticBandwidth = params['ElasticBandwidth']
          @ElasticSwitch = params['ElasticSwitch']
          @ElasticTrafficSwitch = params['ElasticTrafficSwitch']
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

      # ExpandCfwVertical返回参数结构体
      class ExpandCfwVerticalResponse < TencentCloud::Common::AbstractModel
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

      # ExportLogsOffline请求参数结构体
      class ExportLogsOfflineRequest < TencentCloud::Common::AbstractModel
        # @param Index: <p>日志类型标识</p><p>枚举值：</p><ul><li>cfw_netflow_border： 流量日志-互联网边界</li><li>cfw_netflow_vpc： 流量日志-VPC边界</li><li>cfw_netflow_nat： 流量日志-NAT边界</li><li>cfw_rule_acl： 访问控制-互联网边界</li><li>cfw_rule_vpc_acl： 访问控制-VPC边界</li><li>cfw_rule_nat_acl： 访问控制-NAT边界</li><li>cfw_rule_threatinfo： 入侵防御-入侵防御</li><li>cfw_netflow_nta： 全流量检测与响应-流量分析</li><li>cfw_ndr_subject_risk： 全流量检测与响应-流量风险</li><li>cfw_ndr_ai_audit： 全流量检测与响应-AI流量风险</li><li>operate_log_all： 操作日志</li></ul>
        # @type Index: String
        # @param StartTime: <p>筛选开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>筛选结束时间</p>
        # @type EndTime: String
        # @param TaskName: <p>任务名称</p>
        # @type TaskName: String
        # @param DataFormat: <p>数据格式</p><p>枚举值：</p><ul><li>.json： JSON格式</li><li>.csv： CSV格式</li></ul>
        # @type DataFormat: String
        # @param CompressionFormat: <p>压缩方式，.zip、.tar.gz、.tar.zst、.tar.lz4、传空不压缩</p>
        # @type CompressionFormat: String
        # @param Order: <p>日志排序，desc时间降序，asc时间升序</p>
        # @type Order: String
        # @param Length: <p>日志数量，传0按单次上限导出</p>
        # @type Length: Integer
        # @param Filters: <p>过滤条件组合</p>
        # @type Filters: Array
        # @param BucketName: <p>COS存储桶名称</p>
        # @type BucketName: String
        # @param BucketRegion: <p>COS存储桶地域</p>
        # @type BucketRegion: String
        # @param StorageDays: <p>文件过期时长，1一天，7七天，-1永久</p>
        # @type StorageDays: Integer
        # @param Query: <p>日志分析查询语句，Query和Filters不能同时使用，在一次请求中有且只能选择一个</p>
        # @type Query: String
        # @param TaskType: <p>导出任务类型，LogAnalysis日志分析导出，LogSearch日志审计导出</p>
        # @type TaskType: String

        attr_accessor :Index, :StartTime, :EndTime, :TaskName, :DataFormat, :CompressionFormat, :Order, :Length, :Filters, :BucketName, :BucketRegion, :StorageDays, :Query, :TaskType

        def initialize(index=nil, starttime=nil, endtime=nil, taskname=nil, dataformat=nil, compressionformat=nil, order=nil, length=nil, filters=nil, bucketname=nil, bucketregion=nil, storagedays=nil, query=nil, tasktype=nil)
          @Index = index
          @StartTime = starttime
          @EndTime = endtime
          @TaskName = taskname
          @DataFormat = dataformat
          @CompressionFormat = compressionformat
          @Order = order
          @Length = length
          @Filters = filters
          @BucketName = bucketname
          @BucketRegion = bucketregion
          @StorageDays = storagedays
          @Query = query
          @TaskType = tasktype
        end

        def deserialize(params)
          @Index = params['Index']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TaskName = params['TaskName']
          @DataFormat = params['DataFormat']
          @CompressionFormat = params['CompressionFormat']
          @Order = params['Order']
          @Length = params['Length']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              commonfilter_tmp = CommonFilter.new
              commonfilter_tmp.deserialize(i)
              @Filters << commonfilter_tmp
            end
          end
          @BucketName = params['BucketName']
          @BucketRegion = params['BucketRegion']
          @StorageDays = params['StorageDays']
          @Query = params['Query']
          @TaskType = params['TaskType']
        end
      end

      # ExportLogsOffline返回参数结构体
      class ExportLogsOfflineResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: <p>返回状态码 0 成功 非0不成功</p>
        # @type ReturnCode: Integer
        # @param ReturnMsg: <p>返回信息  success 成功 其他 不成功</p>
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :RequestId

        def initialize(returncode=nil, returnmsg=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # 字段可选项枚举值
      class FieldOption < TencentCloud::Common::AbstractModel
        # @param Text: 字段展示值
        # @type Text: String
        # @param Value: 字段存储值
        # @type Value: String

        attr_accessor :Text, :Value

        def initialize(text=nil, value=nil)
          @Text = text
          @Value = value
        end

        def deserialize(params)
          @Text = params['Text']
          @Value = params['Value']
        end
      end

      # 查询下拉选择选项数据
      class FilterDataObject < TencentCloud::Common::AbstractModel
        # @param Text: 显示名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Text: String
        # @param Value: 实际值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String

        attr_accessor :Text, :Value

        def initialize(text=nil, value=nil)
          @Text = text
          @Value = value
        end

        def deserialize(params)
          @Text = params['Text']
          @Value = params['Value']
        end
      end

      # 防火墙网段信息
      class FwCidrInfo < TencentCloud::Common::AbstractModel
        # @param FwCidrType: 防火墙使用的网段类型，值VpcSelf/Assis/Custom分别代表自有网段优先/扩展网段优先/自定义
        # @type FwCidrType: String
        # @param ComFwCidr: 其他防火墙占用网段，一般是防火墙需要独占vpc时指定的网段
        # @type ComFwCidr: String
        # @param FwCidrLst: 为每个vpc指定防火墙的网段
        # @type FwCidrLst: Array

        attr_accessor :FwCidrType, :ComFwCidr, :FwCidrLst

        def initialize(fwcidrtype=nil, comfwcidr=nil, fwcidrlst=nil)
          @FwCidrType = fwcidrtype
          @ComFwCidr = comfwcidr
          @FwCidrLst = fwcidrlst
        end

        def deserialize(params)
          @FwCidrType = params['FwCidrType']
          @ComFwCidr = params['ComFwCidr']
          unless params['FwCidrLst'].nil?
            @FwCidrLst = []
            params['FwCidrLst'].each do |i|
              fwvpccidr_tmp = FwVpcCidr.new
              fwvpccidr_tmp.deserialize(i)
              @FwCidrLst << fwvpccidr_tmp
            end
          end
        end
      end

      # 防火墙部署输入参数列表
      class FwDeploy < TencentCloud::Common::AbstractModel
        # @param DeployRegion: 防火墙部署地域
        # @type DeployRegion: String
        # @param Width: 带宽，单位：Mbps
        # @type Width: Integer
        # @param CdcId: 若为cdc防火墙时填充该id
        # @type CdcId: String
        # @param CrossAZone: 异地灾备 1：使用异地灾备；0：不使用异地灾备；为空则默认不使用异地灾备
        # @type CrossAZone: Integer
        # @param Zone: 主可用区，为空则选择默认可用区
        # @type Zone: String
        # @param ZoneBak: 备可用区，为空则选择默认可用区
        # @type ZoneBak: String

        attr_accessor :DeployRegion, :Width, :CdcId, :CrossAZone, :Zone, :ZoneBak

        def initialize(deployregion=nil, width=nil, cdcid=nil, crossazone=nil, zone=nil, zonebak=nil)
          @DeployRegion = deployregion
          @Width = width
          @CdcId = cdcid
          @CrossAZone = crossazone
          @Zone = zone
          @ZoneBak = zonebak
        end

        def deserialize(params)
          @DeployRegion = params['DeployRegion']
          @Width = params['Width']
          @CdcId = params['CdcId']
          @CrossAZone = params['CrossAZone']
          @Zone = params['Zone']
          @ZoneBak = params['ZoneBak']
        end
      end

      # 防火墙引流网关信息
      class FwGateway < TencentCloud::Common::AbstractModel
        # @param GatewayId: 防火墙网关id
        # @type GatewayId: String
        # @param IpAddress: 网关ip地址
        # @type IpAddress: String
        # @param VpcId: 网关所属vpc id
        # @type VpcId: String

        attr_accessor :GatewayId, :IpAddress, :VpcId

        def initialize(gatewayid=nil, ipaddress=nil, vpcid=nil)
          @GatewayId = gatewayid
          @IpAddress = ipaddress
          @VpcId = vpcid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @IpAddress = params['IpAddress']
          @VpcId = params['VpcId']
        end
      end

      # 防火墙(组)ID 和 名称
      class FwGroupIdName < TencentCloud::Common::AbstractModel
        # @param FwGroupId: 防火墙(组)ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FwGroupId: String
        # @param FwGroupName: 防火墙(组)名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FwGroupName: String

        attr_accessor :FwGroupId, :FwGroupName

        def initialize(fwgroupid=nil, fwgroupname=nil)
          @FwGroupId = fwgroupid
          @FwGroupName = fwgroupname
        end

        def deserialize(params)
          @FwGroupId = params['FwGroupId']
          @FwGroupName = params['FwGroupName']
        end
      end

      # VPC防火墙状态监控图
      class FwGroupIpFlowStat < TencentCloud::Common::AbstractModel
        # @param FlowAvg: 均值带宽，单位：bps
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlowAvg: Float
        # @param FlowMax: 峰值流量，单位：bps
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FlowMax: Integer
        # @param FwInsId: 防火墙ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FwInsId: String
        # @param InstanceId: 实例ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param InstanceName: 实例名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceName: String
        # @param Ip: IP
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ip: String
        # @param IpVersion: 0 IPV4 , 1 IPV6
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IpVersion: Integer
        # @param TcRuleStatus: 限速状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TcRuleStatus: Integer
        # @param VpcId: VPCID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param VpcName: VPC 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcName: String

        attr_accessor :FlowAvg, :FlowMax, :FwInsId, :InstanceId, :InstanceName, :Ip, :IpVersion, :TcRuleStatus, :VpcId, :VpcName

        def initialize(flowavg=nil, flowmax=nil, fwinsid=nil, instanceid=nil, instancename=nil, ip=nil, ipversion=nil, tcrulestatus=nil, vpcid=nil, vpcname=nil)
          @FlowAvg = flowavg
          @FlowMax = flowmax
          @FwInsId = fwinsid
          @InstanceId = instanceid
          @InstanceName = instancename
          @Ip = ip
          @IpVersion = ipversion
          @TcRuleStatus = tcrulestatus
          @VpcId = vpcid
          @VpcName = vpcname
        end

        def deserialize(params)
          @FlowAvg = params['FlowAvg']
          @FlowMax = params['FlowMax']
          @FwInsId = params['FwInsId']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Ip = params['Ip']
          @IpVersion = params['IpVersion']
          @TcRuleStatus = params['TcRuleStatus']
          @VpcId = params['VpcId']
          @VpcName = params['VpcName']
        end
      end

      # 多种VPC墙模式开关结构
      class FwGroupSwitch < TencentCloud::Common::AbstractModel
        # @param SwitchMode: 防火墙实例的开关模式 1: 单点互通 2: 多点互通 3: 全互通 4: 自定义路由
        # @type SwitchMode: Integer
        # @param SwitchId: 防火墙开关ID
        # 支持三种类型
        # 1. 边开关(单点互通)
        # 2. 点开关(多点互通)
        # 3. 全开关(全互通)
        # @type SwitchId: String

        attr_accessor :SwitchMode, :SwitchId

        def initialize(switchmode=nil, switchid=nil)
          @SwitchMode = switchmode
          @SwitchId = switchid
        end

        def deserialize(params)
          @SwitchMode = params['SwitchMode']
          @SwitchId = params['SwitchId']
        end
      end

      # VPC防火墙(组)四种开关展示
      class FwGroupSwitchShow < TencentCloud::Common::AbstractModel
        # @param AttachWithEdge: 0-非sase实例，忽略，1-未绑定状态，2-已绑定
        # @type AttachWithEdge: Integer
        # @param BypassStatus: 开关是否处于bypass状态
        # 0：正常状态
        # 1：bypass状态
        # @type BypassStatus: Integer
        # @param ConnectId: 连接ID
        # @type ConnectId: String
        # @param ConnectName: 连接名称
        # @type ConnectName: String
        # @param ConnectType: 开关边连接类型 0：对等连接， 1：云连网
        # @type ConnectType: Integer
        # @param CrossEdgeStatus: 对等防火墙和开关状态 0：正常， 1：对等未创建防火墙，2：对等已创建防火墙，未打开开关
        # @type CrossEdgeStatus: Integer
        # @param DstInstancesInfo: 目的实例信息
        # @type DstInstancesInfo: Array
        # @param Enable: 开关状态 0：关 ， 1：开
        # @type Enable: Integer
        # @param FwGroupId: 防火墙(组)数据
        # @type FwGroupId: String
        # @param FwGroupName: 防火墙(组)名称
        # @type FwGroupName: String
        # @param FwInsLst: 开关关联的防火墙实例列表
        # @type FwInsLst: Array
        # @param FwInsRegion: 网络经过VPC防火墙CVM所在地域
        # @type FwInsRegion: Array
        # @param IpVersion: 0: ipv4 , 1:ipv6
        # @type IpVersion: Integer
        # @param IpsAction: 0 观察 1 拦截 2 严格 3 关闭 4 不支持ips 前端展示tag
        # @type IpsAction: Integer
        # @param SrcInstancesInfo: 源实例信息
        # @type SrcInstancesInfo: Array
        # @param Status: 开关的状态 0：正常， 1：转换中
        # @type Status: Integer
        # @param SwitchId: 防火墙开关ID
        # @type SwitchId: String
        # @param SwitchMode: 互通模式
        # @type SwitchMode: Integer
        # @param SwitchName: 防火墙开关NAME
        # @type SwitchName: String

        attr_accessor :AttachWithEdge, :BypassStatus, :ConnectId, :ConnectName, :ConnectType, :CrossEdgeStatus, :DstInstancesInfo, :Enable, :FwGroupId, :FwGroupName, :FwInsLst, :FwInsRegion, :IpVersion, :IpsAction, :SrcInstancesInfo, :Status, :SwitchId, :SwitchMode, :SwitchName

        def initialize(attachwithedge=nil, bypassstatus=nil, connectid=nil, connectname=nil, connecttype=nil, crossedgestatus=nil, dstinstancesinfo=nil, enable=nil, fwgroupid=nil, fwgroupname=nil, fwinslst=nil, fwinsregion=nil, ipversion=nil, ipsaction=nil, srcinstancesinfo=nil, status=nil, switchid=nil, switchmode=nil, switchname=nil)
          @AttachWithEdge = attachwithedge
          @BypassStatus = bypassstatus
          @ConnectId = connectid
          @ConnectName = connectname
          @ConnectType = connecttype
          @CrossEdgeStatus = crossedgestatus
          @DstInstancesInfo = dstinstancesinfo
          @Enable = enable
          @FwGroupId = fwgroupid
          @FwGroupName = fwgroupname
          @FwInsLst = fwinslst
          @FwInsRegion = fwinsregion
          @IpVersion = ipversion
          @IpsAction = ipsaction
          @SrcInstancesInfo = srcinstancesinfo
          @Status = status
          @SwitchId = switchid
          @SwitchMode = switchmode
          @SwitchName = switchname
        end

        def deserialize(params)
          @AttachWithEdge = params['AttachWithEdge']
          @BypassStatus = params['BypassStatus']
          @ConnectId = params['ConnectId']
          @ConnectName = params['ConnectName']
          @ConnectType = params['ConnectType']
          @CrossEdgeStatus = params['CrossEdgeStatus']
          unless params['DstInstancesInfo'].nil?
            @DstInstancesInfo = []
            params['DstInstancesInfo'].each do |i|
              netinstancesinfo_tmp = NetInstancesInfo.new
              netinstancesinfo_tmp.deserialize(i)
              @DstInstancesInfo << netinstancesinfo_tmp
            end
          end
          @Enable = params['Enable']
          @FwGroupId = params['FwGroupId']
          @FwGroupName = params['FwGroupName']
          unless params['FwInsLst'].nil?
            @FwInsLst = []
            params['FwInsLst'].each do |i|
              vpcfwinstanceshow_tmp = VpcFwInstanceShow.new
              vpcfwinstanceshow_tmp.deserialize(i)
              @FwInsLst << vpcfwinstanceshow_tmp
            end
          end
          @FwInsRegion = params['FwInsRegion']
          @IpVersion = params['IpVersion']
          @IpsAction = params['IpsAction']
          unless params['SrcInstancesInfo'].nil?
            @SrcInstancesInfo = []
            params['SrcInstancesInfo'].each do |i|
              netinstancesinfo_tmp = NetInstancesInfo.new
              netinstancesinfo_tmp.deserialize(i)
              @SrcInstancesInfo << netinstancesinfo_tmp
            end
          end
          @Status = params['Status']
          @SwitchId = params['SwitchId']
          @SwitchMode = params['SwitchMode']
          @SwitchName = params['SwitchName']
        end
      end

      # vpc的防火墙网段
      class FwVpcCidr < TencentCloud::Common::AbstractModel
        # @param FwCidr: 防火墙网段，最少/24的网段
        # @type FwCidr: String
        # @param VpcId: vpc的id
        # @type VpcId: String

        attr_accessor :FwCidr, :VpcId

        def initialize(fwcidr=nil, vpcid=nil)
          @FwCidr = fwcidr
          @VpcId = vpcid
        end

        def deserialize(params)
          @FwCidr = params['FwCidr']
          @VpcId = params['VpcId']
        end
      end

      # ip防护状态
      class IPDefendStatus < TencentCloud::Common::AbstractModel
        # @param IP: ip地址
        # @type IP: String
        # @param Status: 防护状态   1:防护打开; -1:地址错误; 其他:未防护
        # @type Status: Integer

        attr_accessor :IP, :Status

        def initialize(ip=nil, status=nil)
          @IP = ip
          @Status = status
        end

        def deserialize(params)
          @IP = params['IP']
          @Status = params['Status']
        end
      end

      # 入侵防御白名单策略。必填字段：RuleName、FwType、EndTime、Info；Comment 选填
      class IdsWhiteRule < TencentCloud::Common::AbstractModel
        # @param Comment: 策略备注，最多 200 个字符；可省略或传空字符串。
        # @type Comment: String
        # @param EndTime: 策略截止时间，北京时间（UTC+8）YYYY-MM-DD HH:MM:SS，必须晚于当前时间；永久有效传 3000-01-01 00:00:00。
        # @type EndTime: String
        # @param FwType: 使用 JSON integer 表示生效范围位图，取值 1–31；各项按位相加：1 互联网旁路、2 NAT、4 VPC、8 互联网串行、16 NDR。
        # 例如：12 表示 VPC+互联网串行，31 表示全部范围。
        # 匹配条件支持的范围：
        # - 源/目的 IP、域名、IPS 规则：支持 1、2、4、8、16 及其组合。
        # - 威胁情报：固定为 1。
        # - 资产：使用 4、16 或 20。
        # - UserAgent、Url、XForwardedFor、HostName、FileName、FileMd5：固定为 16；RuleType=9 同样固定为 16。
        # @type FwType: Integer
        # @param Info: 匹配条件。按 RuleType 填写对应字段，无值字段省略。除 UserAgent 外，同字段多值用逗号分隔；UserAgent 多值用 <#cfw-splite#>。
        # @type Info: :class:`Tencentcloud::Cfw.v20190904.models.WhiteRuleInfo`
        # @param RuleName: 策略名称，填写 1–50 个字符。
        # @type RuleName: String

        attr_accessor :Comment, :EndTime, :FwType, :Info, :RuleName

        def initialize(comment=nil, endtime=nil, fwtype=nil, info=nil, rulename=nil)
          @Comment = comment
          @EndTime = endtime
          @FwType = fwtype
          @Info = info
          @RuleName = rulename
        end

        def deserialize(params)
          @Comment = params['Comment']
          @EndTime = params['EndTime']
          @FwType = params['FwType']
          unless params['Info'].nil?
            @Info = WhiteRuleInfo.new
            @Info.deserialize(params['Info'])
          end
          @RuleName = params['RuleName']
        end
      end

      # 实例详情结果
      class InstanceInfo < TencentCloud::Common::AbstractModel
        # @param AppId: appid信息
        # @type AppId: String
        # @param InsSource: 资产来源
        # 1公网 2内网
        # @type InsSource: String
        # @param InsType: 资产类型
        #  3是cvm实例,4是clb实例,5是eni实例,6是mysql,7是redis,8是NAT,9是VPN,10是ES,11是MARIADB,12是KAFKA 13 NATFW
        # @type InsType: Integer
        # @param InstanceId: 资产id
        # @type InstanceId: String
        # @param InstanceName: 资产名
        # @type InstanceName: String
        # @param LeakNum: 漏洞数
        # @type LeakNum: String
        # @param PortNum: 端口数
        # @type PortNum: String
        # @param PrivateIp: 内网ip
        # @type PrivateIp: String
        # @param PublicIp: 公网ip
        # @type PublicIp: String
        # @param Region: 地域
        # @type Region: String
        # @param RegionKey: 地域
        # @type RegionKey: String
        # @param ResourcePath: 资产路径
        # @type ResourcePath: Array
        # @param Server: 扫描结果
        # @type Server: Array
        # @param SubnetId: 子网id
        # @type SubnetId: String
        # @param VPCName: vpc名称
        # @type VPCName: String
        # @param VpcId: vpcid信息
        # @type VpcId: String

        attr_accessor :AppId, :InsSource, :InsType, :InstanceId, :InstanceName, :LeakNum, :PortNum, :PrivateIp, :PublicIp, :Region, :RegionKey, :ResourcePath, :Server, :SubnetId, :VPCName, :VpcId

        def initialize(appid=nil, inssource=nil, instype=nil, instanceid=nil, instancename=nil, leaknum=nil, portnum=nil, privateip=nil, publicip=nil, region=nil, regionkey=nil, resourcepath=nil, server=nil, subnetid=nil, vpcname=nil, vpcid=nil)
          @AppId = appid
          @InsSource = inssource
          @InsType = instype
          @InstanceId = instanceid
          @InstanceName = instancename
          @LeakNum = leaknum
          @PortNum = portnum
          @PrivateIp = privateip
          @PublicIp = publicip
          @Region = region
          @RegionKey = regionkey
          @ResourcePath = resourcepath
          @Server = server
          @SubnetId = subnetid
          @VPCName = vpcname
          @VpcId = vpcid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @InsSource = params['InsSource']
          @InsType = params['InsType']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @LeakNum = params['LeakNum']
          @PortNum = params['PortNum']
          @PrivateIp = params['PrivateIp']
          @PublicIp = params['PublicIp']
          @Region = params['Region']
          @RegionKey = params['RegionKey']
          @ResourcePath = params['ResourcePath']
          @Server = params['Server']
          @SubnetId = params['SubnetId']
          @VPCName = params['VPCName']
          @VpcId = params['VpcId']
        end
      end

      # 用于构造二维数组
      class IntArray < TencentCloud::Common::AbstractModel
        # @param List: 数组
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type List: Array

        attr_accessor :List

        def initialize(list=nil)
          @List = list
        end

        def deserialize(params)
          @List = params['List']
        end
      end

      # 接入防火墙的互联集合对
      class InterconnectPair < TencentCloud::Common::AbstractModel
        # @param GroupA: 集合A
        # @type GroupA: Array
        # @param GroupB: 集合B
        # @type GroupB: Array
        # @param InterconnectMode: 互联模式："CrossConnect": 交叉互联（组A内每个实例和组B内每个实例互联），"FullMesh": 全互联（组A实际和组B内容一致，相当于组内两两互联）
        # @type InterconnectMode: String

        attr_accessor :GroupA, :GroupB, :InterconnectMode

        def initialize(groupa=nil, groupb=nil, interconnectmode=nil)
          @GroupA = groupa
          @GroupB = groupb
          @InterconnectMode = interconnectmode
        end

        def deserialize(params)
          unless params['GroupA'].nil?
            @GroupA = []
            params['GroupA'].each do |i|
              accessinstanceinfo_tmp = AccessInstanceInfo.new
              accessinstanceinfo_tmp.deserialize(i)
              @GroupA << accessinstanceinfo_tmp
            end
          end
          unless params['GroupB'].nil?
            @GroupB = []
            params['GroupB'].each do |i|
              accessinstanceinfo_tmp = AccessInstanceInfo.new
              accessinstanceinfo_tmp.deserialize(i)
              @GroupB << accessinstanceinfo_tmp
            end
          end
          @InterconnectMode = params['InterconnectMode']
        end
      end

      # 入侵防御封禁列表、放通列表添加规则入参
      class IntrusionDefenseRule < TencentCloud::Common::AbstractModel
        # @param Direction: 规则方向，0出站，1入站，3内网间
        # @type Direction: Integer
        # @param EndTime: 规则结束时间，格式：2006-01-02 15:04:05，必须大于当前时间
        # @type EndTime: String
        # @param Comment: 备注信息，长度不能超过50
        # @type Comment: String
        # @param Domain: 规则域名，IP与Domain必填其中之一
        # @type Domain: String
        # @param IP: 规则IP地址，IP与Domain必填其中之一
        # @type IP: String
        # @param StartTime: 规则开始时间
        # @type StartTime: String

        attr_accessor :Direction, :EndTime, :Comment, :Domain, :IP, :StartTime

        def initialize(direction=nil, endtime=nil, comment=nil, domain=nil, ip=nil, starttime=nil)
          @Direction = direction
          @EndTime = endtime
          @Comment = comment
          @Domain = domain
          @IP = ip
          @StartTime = starttime
        end

        def deserialize(params)
          @Direction = params['Direction']
          @EndTime = params['EndTime']
          @Comment = params['Comment']
          @Domain = params['Domain']
          @IP = params['IP']
          @StartTime = params['StartTime']
        end
      end

      # 封禁放通IOC列表
      class IocListData < TencentCloud::Common::AbstractModel
        # @param Direction: 只能为0或者1   0代表出站 1代表入站
        # @type Direction: Integer
        # @param IP: 待处置IP地址，IP/Domain字段二选一
        # @type IP: String
        # @param Domain: 待处置域名，IP/Domain字段二选一
        # @type Domain: String

        attr_accessor :Direction, :IP, :Domain

        def initialize(direction=nil, ip=nil, domain=nil)
          @Direction = direction
          @IP = ip
          @Domain = domain
        end

        def deserialize(params)
          @Direction = params['Direction']
          @IP = params['IP']
          @Domain = params['Domain']
        end
      end

      # 统计折线图通用结构体
      class IpStatic < TencentCloud::Common::AbstractModel
        # @param Num: 值
        # @type Num: Integer
        # @param StatTime: 折线图横坐标时间
        # @type StatTime: String

        attr_accessor :Num, :StatTime

        def initialize(num=nil, stattime=nil)
          @Num = num
          @StatTime = stattime
        end

        def deserialize(params)
          @Num = params['Num']
          @StatTime = params['StatTime']
        end
      end

      # IPS规则展示字段相关结构
      class IpsRuleDetailNew < TencentCloud::Common::AbstractModel
        # @param RuleID: <p>规则ID</p>
        # @type RuleID: String
        # @param EventName: <p>规则名称</p>
        # @type EventName: String
        # @param EventNameDesc: <p>规则描述</p>
        # @type EventNameDesc: String
        # @param Category: <p>规则类型</p>
        # @type Category: String
        # @param Confidence: <p>置信度</p>
        # @type Confidence: String
        # @param Id: <p>自增id</p>
        # @type Id: Integer
        # @param VulTarget: <p>漏洞对象</p>
        # @type VulTarget: String
        # @param Cve: <p>漏洞编号</p>
        # @type Cve: String
        # @param Status: <p>状态 0 关闭 1打开</p>
        # @type Status: Integer
        # @param Action: <p>0观察, 1阻断</p>
        # @type Action: Integer
        # @param DefaultAction: <p>默认策略</p>
        # @type DefaultAction: Integer
        # @param RuleType: <p>基础防御/虚拟补丁</p>
        # @type RuleType: Integer
        # @param Level: <p>危险等级</p>
        # @type Level: String
        # @param FwType: <p>FwType字段 1 border 2 nat 4 vpc</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FwType: Integer

        attr_accessor :RuleID, :EventName, :EventNameDesc, :Category, :Confidence, :Id, :VulTarget, :Cve, :Status, :Action, :DefaultAction, :RuleType, :Level, :FwType

        def initialize(ruleid=nil, eventname=nil, eventnamedesc=nil, category=nil, confidence=nil, id=nil, vultarget=nil, cve=nil, status=nil, action=nil, defaultaction=nil, ruletype=nil, level=nil, fwtype=nil)
          @RuleID = ruleid
          @EventName = eventname
          @EventNameDesc = eventnamedesc
          @Category = category
          @Confidence = confidence
          @Id = id
          @VulTarget = vultarget
          @Cve = cve
          @Status = status
          @Action = action
          @DefaultAction = defaultaction
          @RuleType = ruletype
          @Level = level
          @FwType = fwtype
        end

        def deserialize(params)
          @RuleID = params['RuleID']
          @EventName = params['EventName']
          @EventNameDesc = params['EventNameDesc']
          @Category = params['Category']
          @Confidence = params['Confidence']
          @Id = params['Id']
          @VulTarget = params['VulTarget']
          @Cve = params['Cve']
          @Status = params['Status']
          @Action = params['Action']
          @DefaultAction = params['DefaultAction']
          @RuleType = params['RuleType']
          @Level = params['Level']
          @FwType = params['FwType']
        end
      end

      # 日志结果信息
      class LogInfo < TencentCloud::Common::AbstractModel
        # @param Time: 日志时间，单位ms
        # @type Time: Integer
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param TopicName: 日志主题名称
        # @type TopicName: String
        # @param Source: 日志来源IP
        # @type Source: String
        # @param FileName: 日志文件名称
        # @type FileName: String
        # @param PkgId: 日志上报请求包的ID
        # @type PkgId: String
        # @param PkgLogId: 请求包内日志的ID
        # @type PkgLogId: String
        # @param LogJson: 日志内容的Json序列化字符串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogJson: String
        # @param HostName: 日志来源主机名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HostName: String
        # @param RawLog: 原始日志(仅在日志创建索引异常时有值)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RawLog: String
        # @param IndexStatus: 日志创建索引异常原因(仅在日志创建索引异常时有值)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexStatus: String

        attr_accessor :Time, :TopicId, :TopicName, :Source, :FileName, :PkgId, :PkgLogId, :LogJson, :HostName, :RawLog, :IndexStatus

        def initialize(time=nil, topicid=nil, topicname=nil, source=nil, filename=nil, pkgid=nil, pkglogid=nil, logjson=nil, hostname=nil, rawlog=nil, indexstatus=nil)
          @Time = time
          @TopicId = topicid
          @TopicName = topicname
          @Source = source
          @FileName = filename
          @PkgId = pkgid
          @PkgLogId = pkglogid
          @LogJson = logjson
          @HostName = hostname
          @RawLog = rawlog
          @IndexStatus = indexstatus
        end

        def deserialize(params)
          @Time = params['Time']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @Source = params['Source']
          @FileName = params['FileName']
          @PkgId = params['PkgId']
          @PkgLogId = params['PkgLogId']
          @LogJson = params['LogJson']
          @HostName = params['HostName']
          @RawLog = params['RawLog']
          @IndexStatus = params['IndexStatus']
        end
      end

      # 日志中的KV对
      class LogItem < TencentCloud::Common::AbstractModel
        # @param Key: 日志Key
        # @type Key: String
        # @param Value: 日志Value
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

      # LogItem的数组
      class LogItems < TencentCloud::Common::AbstractModel
        # @param Data: 分析结果返回的KV数据对
        # @type Data: Array

        attr_accessor :Data

        def initialize(data=nil)
          @Data = data
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              logitem_tmp = LogItem.new
              logitem_tmp.deserialize(i)
              @Data << logitem_tmp
            end
          end
        end
      end

      # 入侵防御防护模式相关
      class ModeInfo < TencentCloud::Common::AbstractModel
        # @param Mode: 0-观察模式, 1-拦截模式, 2-严格模式
        # @type Mode: Integer

        attr_accessor :Mode

        def initialize(mode=nil)
          @Mode = mode
        end

        def deserialize(params)
          @Mode = params['Mode']
        end
      end

      # ModifyAcRule请求参数结构体
      class ModifyAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param Data: 规则数组
        # @type Data: Array
        # @param Area: NAT地域
        # @type Area: String
        # @param EdgeId: VPC 间防火墙两个 VPC 之间的边 ID，可通过 DescribeVpcFwGroupSwitch 或 DescribeVpcAclEdgeRange 接口获取
        # @type EdgeId: String
        # @param Enable: 访问规则状态
        # @type Enable: Integer

        attr_accessor :Data, :Area, :EdgeId, :Enable

        def initialize(data=nil, area=nil, edgeid=nil, enable=nil)
          @Data = data
          @Area = area
          @EdgeId = edgeid
          @Enable = enable
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              ruleinfodata_tmp = RuleInfoData.new
              ruleinfodata_tmp.deserialize(i)
              @Data << ruleinfodata_tmp
            end
          end
          @Area = params['Area']
          @EdgeId = params['EdgeId']
          @Enable = params['Enable']
        end
      end

      # ModifyAcRule返回参数结构体
      class ModifyAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param Info: 返回多余的信息
        # @type Info: String
        # @param Status: 状态值，0:操作成功，非0：操作失败
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Info, :Status, :RequestId

        def initialize(info=nil, status=nil, requestid=nil)
          @Info = info
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Info = params['Info']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAclRule请求参数结构体
      class ModifyAclRuleRequest < TencentCloud::Common::AbstractModel
        # @param Rules: 待修改的规则数组，必须恰好包含一条完整规则，不是局部更新。调用 DescribeCfwRules，传 RuleType=border、目标 RuleUuid、ExpandNames=false 获取原规则。字段转换：uuid→Uuid，sequence→OrderIndex，src_ip→SourceContent，src_type→SourceType，dst_content→TargetContent，dst_type→TargetType，dst_port→Port，detail→Description；action 的 0、1、2 分别转换为 log、drop、accept，enabled 的布尔值转换为字符串 true、false；protocol、direction、scope、param_template_id、rule_source、log_id 分别写入 Protocol、Direction、Scope、ParamTemplateId、RuleSource、LogId。src_type 和 dst_type 的 1、2、3、4/5、6、8、9、10、100、101、102 分别对应 net、url、domain、template、instance、tag、dnsparse、domainiptwoverify、group、location、vendor；仅当转换结果属于对应 SourceType 或 TargetType 的有效取值时才能提交。用户要求改为某地域时，调用 DescribeAclRegInfo：Scope=serial 传 FwType=["SERIAL"]，Scope=side 传 FwType=["BYPASS"]，Scope=all 同时传两项，按用户地域名称匹配 Data[].RegionName，并将对应 Data[].RegionCode 写入 location 类型的 Content；不得使用 ap-guangzhou 等云资源地域、中文地域名称或自行拼接代码。vendor 类型的 Content 仅使用 tencent、aliyun、aws、huawei、azure 或 all，不使用“腾讯云”等展示名称。省略的可写字段不会继承旧值。
        # @type Rules: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String

        attr_accessor :Rules, :CfwAiAgentOperationSource

        def initialize(rules=nil, cfwaiagentoperationsource=nil)
          @Rules = rules
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              createruleitem_tmp = CreateRuleItem.new
              createruleitem_tmp.deserialize(i)
              @Rules << createruleitem_tmp
            end
          end
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
        end
      end

      # ModifyAclRule返回参数结构体
      class ModifyAclRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuid: 修改后的规则 ID 列表，成功时包含请求规则的 Uuid。
        # @type RuleUuid: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuid, :RequestId

        def initialize(ruleuuid=nil, requestid=nil)
          @RuleUuid = ruleuuid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAddressTemplate请求参数结构体
      class ModifyAddressTemplateRequest < TencentCloud::Common::AbstractModel
        # @param Detail: 模板描述
        # @type Detail: String
        # @param IpString: Type为1，ip模板eg：1.1.1.1,2.2.2.2；
        # Type为5，域名模板eg：www.qq.com,www.tencent.com
        # @type IpString: String
        # @param Name: 模板名称
        # @type Name: String
        # @param Type: 1 ip模板  5 域名模板
        # @type Type: Integer
        # @param Uuid: 地址模板唯一Id
        # @type Uuid: String
        # @param ProtocolType: 协议端口模板，协议类型，4:4层协议，7:7层协议。Type=6时必填。
        # @type ProtocolType: String

        attr_accessor :Detail, :IpString, :Name, :Type, :Uuid, :ProtocolType

        def initialize(detail=nil, ipstring=nil, name=nil, type=nil, uuid=nil, protocoltype=nil)
          @Detail = detail
          @IpString = ipstring
          @Name = name
          @Type = type
          @Uuid = uuid
          @ProtocolType = protocoltype
        end

        def deserialize(params)
          @Detail = params['Detail']
          @IpString = params['IpString']
          @Name = params['Name']
          @Type = params['Type']
          @Uuid = params['Uuid']
          @ProtocolType = params['ProtocolType']
        end
      end

      # ModifyAddressTemplate返回参数结构体
      class ModifyAddressTemplateResponse < TencentCloud::Common::AbstractModel
        # @param RuleLimitNum: 规则数上限配置
        # @type RuleLimitNum: Integer
        # @param Status: 修改结果，0成功
        # @type Status: Integer
        # @param Uuid: 唯一Id
        # @type Uuid: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleLimitNum, :Status, :Uuid, :RequestId

        def initialize(rulelimitnum=nil, status=nil, uuid=nil, requestid=nil)
          @RuleLimitNum = rulelimitnum
          @Status = status
          @Uuid = uuid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleLimitNum = params['RuleLimitNum']
          @Status = params['Status']
          @Uuid = params['Uuid']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAllPublicIPSwitchStatus请求参数结构体
      class ModifyAllPublicIPSwitchStatusRequest < TencentCloud::Common::AbstractModel
        # @param Status: 状态，0：关闭，1：开启
        # @type Status: Integer
        # @param FireWallPublicIPs: 选中的防火墙公网 IP 列表
        # @type FireWallPublicIPs: Array

        attr_accessor :Status, :FireWallPublicIPs

        def initialize(status=nil, firewallpublicips=nil)
          @Status = status
          @FireWallPublicIPs = firewallpublicips
        end

        def deserialize(params)
          @Status = params['Status']
          @FireWallPublicIPs = params['FireWallPublicIPs']
        end
      end

      # ModifyAllPublicIPSwitchStatus返回参数结构体
      class ModifyAllPublicIPSwitchStatusResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 接口返回错误码，0请求成功  非0失败
        # @type ReturnCode: Integer
        # @param ReturnMsg: 接口返回信息
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :RequestId

        def initialize(returncode=nil, returnmsg=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAllRuleStatus请求参数结构体
      class ModifyAllRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Status: 状态，0：全部停用，1：全部启用
        # @type Status: Integer
        # @param Direction: 方向，0：出站，1：入站
        # @type Direction: Integer
        # @param EdgeId: Edge ID值
        # @type EdgeId: String
        # @param Area: NAT地域
        # @type Area: String

        attr_accessor :Status, :Direction, :EdgeId, :Area

        def initialize(status=nil, direction=nil, edgeid=nil, area=nil)
          @Status = status
          @Direction = direction
          @EdgeId = edgeid
          @Area = area
        end

        def deserialize(params)
          @Status = params['Status']
          @Direction = params['Direction']
          @EdgeId = params['EdgeId']
          @Area = params['Area']
        end
      end

      # ModifyAllRuleStatus返回参数结构体
      class ModifyAllRuleStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: 0: 修改成功, 其他: 修改失败
        # @type Status: Integer
        # @param RuleLimitNum: 规则限制数量
        # @type RuleLimitNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RuleLimitNum, :RequestId

        def initialize(status=nil, rulelimitnum=nil, requestid=nil)
          @Status = status
          @RuleLimitNum = rulelimitnum
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @RuleLimitNum = params['RuleLimitNum']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAssetScan请求参数结构体
      class ModifyAssetScanRequest < TencentCloud::Common::AbstractModel
        # @param RangeType: 扫描类型：1立即扫描 2 周期任务
        # @type RangeType: Integer
        # @param ScanDeep: 扫描深度：'heavy', 'medium', 'light'
        # @type ScanDeep: String
        # @param ScanRange: 扫描范围：1端口, 2端口+漏扫
        # @type ScanRange: Integer
        # @param ScanFilterIp: 立即扫描这个字段传过滤的扫描集合
        # @type ScanFilterIp: Array
        # @param ScanPeriod: RangeType为2 时必须添加，定时任务时间
        # @type ScanPeriod: String
        # @param ScanType: 1全量2单个
        # @type ScanType: Integer

        attr_accessor :RangeType, :ScanDeep, :ScanRange, :ScanFilterIp, :ScanPeriod, :ScanType

        def initialize(rangetype=nil, scandeep=nil, scanrange=nil, scanfilterip=nil, scanperiod=nil, scantype=nil)
          @RangeType = rangetype
          @ScanDeep = scandeep
          @ScanRange = scanrange
          @ScanFilterIp = scanfilterip
          @ScanPeriod = scanperiod
          @ScanType = scantype
        end

        def deserialize(params)
          @RangeType = params['RangeType']
          @ScanDeep = params['ScanDeep']
          @ScanRange = params['ScanRange']
          @ScanFilterIp = params['ScanFilterIp']
          @ScanPeriod = params['ScanPeriod']
          @ScanType = params['ScanType']
        end
      end

      # ModifyAssetScan返回参数结构体
      class ModifyAssetScanResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 接口返回错误码，0请求成功  非0失败
        # @type ReturnCode: Integer
        # @param ReturnMsg: 接口返回信息
        # @type ReturnMsg: String
        # @param Status: 状态值 0：成功，1 执行扫描中,其他：失败
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :Status, :RequestId

        def initialize(returncode=nil, returnmsg=nil, status=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAssetSync请求参数结构体
      class ModifyAssetSyncRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ModifyAssetSync返回参数结构体
      class ModifyAssetSyncResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>返回状态<br>0 请求成功<br>2 请求失败<br>3 请求失败-频率限制</p>
        # @type Status: Integer
        # @param ReturnMsg: <p>success 成功<br>其他失败</p>
        # @type ReturnMsg: String
        # @param ReturnCode: <p>0 成功<br>非0 失败</p>
        # @type ReturnCode: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :ReturnMsg, :ReturnCode, :RequestId

        def initialize(status=nil, returnmsg=nil, returncode=nil, requestid=nil)
          @Status = status
          @ReturnMsg = returnmsg
          @ReturnCode = returncode
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @ReturnMsg = params['ReturnMsg']
          @ReturnCode = params['ReturnCode']
          @RequestId = params['RequestId']
        end
      end

      # ModifyBlockIgnoreList请求参数结构体
      class ModifyBlockIgnoreListRequest < TencentCloud::Common::AbstractModel
        # @param IOC: <p>IP、Domain二选一（注：封禁列表，只能填写IP），不能同时为空</p>
        # @type IOC: Array
        # @param IocAction: <p>可选值：delete（删除）、edit（编辑）、add（添加）  其他值无效</p>
        # @type IocAction: String
        # @param RuleType: <p>1封禁列表 2 放通列表</p>
        # @type RuleType: Integer
        # @param EndTime: <p>时间格式：yyyy-MM-dd HH:mm:ss，IocAction 为edit或add时必填，必须大于当前时间且大于StartTime</p>
        # @type EndTime: String
        # @param IsFromWeChat: <p>是否来自微信</p><p>取值范围：[0, 1]</p>
        # @type IsFromWeChat: Integer
        # @param StartTime: <p>时间格式：yyyy-MM-dd HH:mm:ss，IocAction 为edit或add时必填</p>
        # @type StartTime: String

        attr_accessor :IOC, :IocAction, :RuleType, :EndTime, :IsFromWeChat, :StartTime

        def initialize(ioc=nil, iocaction=nil, ruletype=nil, endtime=nil, isfromwechat=nil, starttime=nil)
          @IOC = ioc
          @IocAction = iocaction
          @RuleType = ruletype
          @EndTime = endtime
          @IsFromWeChat = isfromwechat
          @StartTime = starttime
        end

        def deserialize(params)
          unless params['IOC'].nil?
            @IOC = []
            params['IOC'].each do |i|
              ioclistdata_tmp = IocListData.new
              ioclistdata_tmp.deserialize(i)
              @IOC << ioclistdata_tmp
            end
          end
          @IocAction = params['IocAction']
          @RuleType = params['RuleType']
          @EndTime = params['EndTime']
          @IsFromWeChat = params['IsFromWeChat']
          @StartTime = params['StartTime']
        end
      end

      # ModifyBlockIgnoreList返回参数结构体
      class ModifyBlockIgnoreListResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: <p>接口返回错误码，0请求成功  非0失败</p>
        # @type ReturnCode: Integer
        # @param ReturnMsg: <p>接口返回信息</p>
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :RequestId

        def initialize(returncode=nil, returnmsg=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyBlockIgnoreRuleNew请求参数结构体
      class ModifyBlockIgnoreRuleNewRequest < TencentCloud::Common::AbstractModel
        # @param Rule: <p>规则</p>
        # @type Rule: :class:`Tencentcloud::Cfw.v20190904.models.BanAndAllowRule`
        # @param RuleType: <p>RuleType: 1放通列表 2外部IP 3域名 4情报 5资产 6自定义规则  7入侵防御规则</p>
        # @type RuleType: Integer
        # @param CoverDuplicate: <p>冲突选择</p><p>枚举值：</p><ul><li>1： 删除对端写入</li><li>0： 跳过写入</li></ul>
        # @type CoverDuplicate: Integer

        attr_accessor :Rule, :RuleType, :CoverDuplicate

        def initialize(rule=nil, ruletype=nil, coverduplicate=nil)
          @Rule = rule
          @RuleType = ruletype
          @CoverDuplicate = coverduplicate
        end

        def deserialize(params)
          unless params['Rule'].nil?
            @Rule = BanAndAllowRule.new
            @Rule.deserialize(params['Rule'])
          end
          @RuleType = params['RuleType']
          @CoverDuplicate = params['CoverDuplicate']
        end
      end

      # ModifyBlockIgnoreRuleNew返回参数结构体
      class ModifyBlockIgnoreRuleNewResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBlockIgnoreRule请求参数结构体
      class ModifyBlockIgnoreRuleRequest < TencentCloud::Common::AbstractModel
        # @param Rule: 规则列表
        # @type Rule: :class:`Tencentcloud::Cfw.v20190904.models.IntrusionDefenseRule`
        # @param RuleType: 规则类型，1封禁，2放通
        # @type RuleType: Integer

        attr_accessor :Rule, :RuleType

        def initialize(rule=nil, ruletype=nil)
          @Rule = rule
          @RuleType = ruletype
        end

        def deserialize(params)
          unless params['Rule'].nil?
            @Rule = IntrusionDefenseRule.new
            @Rule.deserialize(params['Rule'])
          end
          @RuleType = params['RuleType']
        end
      end

      # ModifyBlockIgnoreRule返回参数结构体
      class ModifyBlockIgnoreRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyBlockTop请求参数结构体
      class ModifyBlockTopRequest < TencentCloud::Common::AbstractModel
        # @param OpeType: 操作类型 1 置顶 0取消
        # @type OpeType: String
        # @param UniqueId: 记录id
        # @type UniqueId: String

        attr_accessor :OpeType, :UniqueId

        def initialize(opetype=nil, uniqueid=nil)
          @OpeType = opetype
          @UniqueId = uniqueid
        end

        def deserialize(params)
          @OpeType = params['OpeType']
          @UniqueId = params['UniqueId']
        end
      end

      # ModifyBlockTop返回参数结构体
      class ModifyBlockTopResponse < TencentCloud::Common::AbstractModel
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

      # ModifyClusterFwBypass请求参数结构体
      class ModifyClusterFwBypassRequest < TencentCloud::Common::AbstractModel
        # @param CcnId: <p>云联网实例ID，可通过云联网 DescribeCcns 接口查询获取，或在云联网控制台查看</p>
        # @type CcnId: String
        # @param Enable: <p>Bypass开关，true-开启Bypass（禁用正常下一跳，流量绕过防火墙），false-关闭Bypass（启用正常下一跳，流量经过防火墙）</p>
        # @type Enable: Boolean
        # @param FwType: <p>防火墙类型，&quot;VPC_FW&quot;-VPC防火墙，&quot;NAT_FW&quot;-NAT防火墙</p>
        # @type FwType: String
        # @param NatInsId: <p>NAT防火墙实例ID，FwType为nat时必填</p>
        # @type NatInsId: String

        attr_accessor :CcnId, :Enable, :FwType, :NatInsId

        def initialize(ccnid=nil, enable=nil, fwtype=nil, natinsid=nil)
          @CcnId = ccnid
          @Enable = enable
          @FwType = fwtype
          @NatInsId = natinsid
        end

        def deserialize(params)
          @CcnId = params['CcnId']
          @Enable = params['Enable']
          @FwType = params['FwType']
          @NatInsId = params['NatInsId']
        end
      end

      # ModifyClusterFwBypass返回参数结构体
      class ModifyClusterFwBypassResponse < TencentCloud::Common::AbstractModel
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

      # ModifyClusterNatFwSwitch请求参数结构体
      class ModifyClusterNatFwSwitchRequest < TencentCloud::Common::AbstractModel
        # @param NatCcnSwitch: <p>NAT CCN防火墙开关配置</p>
        # @type NatCcnSwitch: :class:`Tencentcloud::Cfw.v20190904.models.NatCcnSwitchConfig`

        attr_accessor :NatCcnSwitch

        def initialize(natccnswitch=nil)
          @NatCcnSwitch = natccnswitch
        end

        def deserialize(params)
          unless params['NatCcnSwitch'].nil?
            @NatCcnSwitch = NatCcnSwitchConfig.new
            @NatCcnSwitch.deserialize(params['NatCcnSwitch'])
          end
        end
      end

      # ModifyClusterNatFwSwitch返回参数结构体
      class ModifyClusterNatFwSwitchResponse < TencentCloud::Common::AbstractModel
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

      # ModifyClusterVpcFwSwitch请求参数结构体
      class ModifyClusterVpcFwSwitchRequest < TencentCloud::Common::AbstractModel
        # @param Enable: <p>开关，0：关闭，1：开启</p>
        # @type Enable: Integer
        # @param CcnSwitch: <p>集群模式vpc间防火墙ccn开关信息</p>
        # @type CcnSwitch: Array

        attr_accessor :Enable, :CcnSwitch

        def initialize(enable=nil, ccnswitch=nil)
          @Enable = enable
          @CcnSwitch = ccnswitch
        end

        def deserialize(params)
          @Enable = params['Enable']
          unless params['CcnSwitch'].nil?
            @CcnSwitch = []
            params['CcnSwitch'].each do |i|
              ccnswitchinfo_tmp = CcnSwitchInfo.new
              ccnswitchinfo_tmp.deserialize(i)
              @CcnSwitch << ccnswitchinfo_tmp
            end
          end
        end
      end

      # ModifyClusterVpcFwSwitch返回参数结构体
      class ModifyClusterVpcFwSwitchResponse < TencentCloud::Common::AbstractModel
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

      # ModifyEWRuleStatus请求参数结构体
      class ModifyEWRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param EdgeId: vpc规则必填，边id
        # @type EdgeId: String
        # @param Status: 是否开关开启，0：未开启，1：开启
        # @type Status: Integer
        # @param Direction: 规则方向，0：出站，1：入站，默认1
        # @type Direction: Integer
        # @param RuleSequence: 更改的规则当前执行顺序
        # @type RuleSequence: Integer
        # @param RuleType: 规则类型，vpc：VPC间规则、nat：Nat边界规则
        # @type RuleType: String

        attr_accessor :EdgeId, :Status, :Direction, :RuleSequence, :RuleType

        def initialize(edgeid=nil, status=nil, direction=nil, rulesequence=nil, ruletype=nil)
          @EdgeId = edgeid
          @Status = status
          @Direction = direction
          @RuleSequence = rulesequence
          @RuleType = ruletype
        end

        def deserialize(params)
          @EdgeId = params['EdgeId']
          @Status = params['Status']
          @Direction = params['Direction']
          @RuleSequence = params['RuleSequence']
          @RuleType = params['RuleType']
        end
      end

      # ModifyEWRuleStatus返回参数结构体
      class ModifyEWRuleStatusResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 状态值，0：修改成功，非0：修改失败
        # @type ReturnCode: Integer
        # @param ReturnMsg: 状态信息，success：查询成功，fail：查询失败
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :RequestId

        def initialize(returncode=nil, returnmsg=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyEdgeIpSwitch请求参数结构体
      class ModifyEdgeIpSwitchRequest < TencentCloud::Common::AbstractModel
        # @param Enable: <p>0 关闭开关<br>1 打开开关<br>2 不操作开关，此次切换模式</p>
        # @type Enable: Integer
        # @param EdgeIpSwitchLst: <p>操作开关详情</p>
        # @type EdgeIpSwitchLst: Array
        # @param AutoChooseSubnet: <p>0 不自动选择子网<br>1 自动选择子网创建私有连接</p>
        # @type AutoChooseSubnet: Integer
        # @param SwitchMode: <p>0 切换为旁路<br>1 切换为串行<br>2 不切换模式，此次操作开关</p>
        # @type SwitchMode: Integer

        attr_accessor :Enable, :EdgeIpSwitchLst, :AutoChooseSubnet, :SwitchMode

        def initialize(enable=nil, edgeipswitchlst=nil, autochoosesubnet=nil, switchmode=nil)
          @Enable = enable
          @EdgeIpSwitchLst = edgeipswitchlst
          @AutoChooseSubnet = autochoosesubnet
          @SwitchMode = switchmode
        end

        def deserialize(params)
          @Enable = params['Enable']
          unless params['EdgeIpSwitchLst'].nil?
            @EdgeIpSwitchLst = []
            params['EdgeIpSwitchLst'].each do |i|
              edgeipswitch_tmp = EdgeIpSwitch.new
              edgeipswitch_tmp.deserialize(i)
              @EdgeIpSwitchLst << edgeipswitch_tmp
            end
          end
          @AutoChooseSubnet = params['AutoChooseSubnet']
          @SwitchMode = params['SwitchMode']
        end
      end

      # ModifyEdgeIpSwitch返回参数结构体
      class ModifyEdgeIpSwitchResponse < TencentCloud::Common::AbstractModel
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

      # ModifyEnterpriseSecurityDispatchStatus请求参数结构体
      class ModifyEnterpriseSecurityDispatchStatusRequest < TencentCloud::Common::AbstractModel
        # @param Status: <p>0：打开立即下发开关；</p><p>1：关闭立即下发开关；</p><p>2：关闭立即下发开关情况下，触发开始下发</p>
        # @type Status: Integer
        # @param BindFallbackOnce: <p>开启自动下发时，注明本次修改是否为空绑资产绑定兜底安全组</p>
        # @type BindFallbackOnce: Integer

        attr_accessor :Status, :BindFallbackOnce

        def initialize(status=nil, bindfallbackonce=nil)
          @Status = status
          @BindFallbackOnce = bindfallbackonce
        end

        def deserialize(params)
          @Status = params['Status']
          @BindFallbackOnce = params['BindFallbackOnce']
        end
      end

      # ModifyEnterpriseSecurityDispatchStatus返回参数结构体
      class ModifyEnterpriseSecurityDispatchStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>0: 修改成功, 其他: 修改失败</p>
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

      # ModifyEnterpriseSecurityGroupRule请求参数结构体
      class ModifyEnterpriseSecurityGroupRuleRequest < TencentCloud::Common::AbstractModel
        # @param ModifyType: <p>修改类型，0：修改规则内容；1：修改单条规则开关状态；2：修改所有规则开关状态</p>
        # @type ModifyType: Integer
        # @param RuleUuid: <p>规则的uuid，可通过查询规则列表获取</p>
        # @type RuleUuid: Integer
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param Data: <p>编辑后的企业安全组规则数据；修改规则状态不用填该字段</p>
        # @type Data: :class:`Tencentcloud::Cfw.v20190904.models.SecurityGroupRule`
        # @param Enable: <p>0是关闭,1是开启</p>
        # @type Enable: Integer

        attr_accessor :ModifyType, :RuleUuid, :CfwAiAgentOperationSource, :Data, :Enable

        def initialize(modifytype=nil, ruleuuid=nil, cfwaiagentoperationsource=nil, data=nil, enable=nil)
          @ModifyType = modifytype
          @RuleUuid = ruleuuid
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @Data = data
          @Enable = enable
        end

        def deserialize(params)
          @ModifyType = params['ModifyType']
          @RuleUuid = params['RuleUuid']
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          unless params['Data'].nil?
            @Data = SecurityGroupRule.new
            @Data.deserialize(params['Data'])
          end
          @Enable = params['Enable']
        end
      end

      # ModifyEnterpriseSecurityGroupRule返回参数结构体
      class ModifyEnterpriseSecurityGroupRuleResponse < TencentCloud::Common::AbstractModel
        # @param NewRuleUuid: <p>编辑后新生成规则的Id</p>
        # @type NewRuleUuid: Integer
        # @param Status: <p>状态值，0：编辑成功，非0：编辑失败</p>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NewRuleUuid, :Status, :RequestId

        def initialize(newruleuuid=nil, status=nil, requestid=nil)
          @NewRuleUuid = newruleuuid
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @NewRuleUuid = params['NewRuleUuid']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # ModifyFwGroupSwitch请求参数结构体
      class ModifyFwGroupSwitchRequest < TencentCloud::Common::AbstractModel
        # @param Enable: <p>打开或关闭开关<br>0：关闭开关<br>1：打开开关</p>
        # @type Enable: Integer
        # @param AllSwitch: <p>是否操作全部开关 0 不操作全部开关，1 操作全部开关</p>
        # @type AllSwitch: Integer
        # @param SwitchList: <p>开关列表</p>
        # @type SwitchList: Array

        attr_accessor :Enable, :AllSwitch, :SwitchList

        def initialize(enable=nil, allswitch=nil, switchlist=nil)
          @Enable = enable
          @AllSwitch = allswitch
          @SwitchList = switchlist
        end

        def deserialize(params)
          @Enable = params['Enable']
          @AllSwitch = params['AllSwitch']
          unless params['SwitchList'].nil?
            @SwitchList = []
            params['SwitchList'].each do |i|
              fwgroupswitch_tmp = FwGroupSwitch.new
              fwgroupswitch_tmp.deserialize(i)
              @SwitchList << fwgroupswitch_tmp
            end
          end
        end
      end

      # ModifyFwGroupSwitch返回参数结构体
      class ModifyFwGroupSwitchResponse < TencentCloud::Common::AbstractModel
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

      # ModifyIpsModeSwitch请求参数结构体
      class ModifyIpsModeSwitchRequest < TencentCloud::Common::AbstractModel
        # @param Mode: 防护模式：0-观察模式, 1-拦截模式, 2-严格模式
        # @type Mode: Integer

        attr_accessor :Mode

        def initialize(mode=nil)
          @Mode = mode
        end

        def deserialize(params)
          @Mode = params['Mode']
        end
      end

      # ModifyIpsModeSwitch返回参数结构体
      class ModifyIpsModeSwitchResponse < TencentCloud::Common::AbstractModel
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

      # ModifyIsolateTable请求参数结构体
      class ModifyIsolateTableRequest < TencentCloud::Common::AbstractModel
        # @param ButtonAction: <p>操作动作，仅接受精确值 edit 或 delete。ButtonAction 为 edit 时修改该资产所有匹配隔离记录的有效期，需传 StartTime 和 EndTime；ButtonAction 为 delete 时解除该资产的全部匹配隔离，StartTime 和 EndTime 可省略。</p>
        # @type ButtonAction: String
        # @param InstanceID: <p>必填的资产实例 ID。调用 DescribeCfwRules，传 RuleType=intrusion_prevention、ListType=isolate 和目标 InstanceId，并使用完全匹配的 rules[].instance_id。edit 或 delete 作用于该实例的全部隔离记录。</p>
        # @type InstanceID: String
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param EndTime: <p>隔离结束时间。ButtonAction 为 edit 时必填，格式为 YYYY-MM-DD HH:MM:SS，且不得早于 StartTime；除永久隔离值 3000-01-01 00:00:00 外，必须晚于当前时间。ButtonAction 为 delete 时可省略。</p>
        # @type EndTime: String
        # @param StartTime: <p>隔离起始时间。ButtonAction 为 edit 时必填，格式为 YYYY-MM-DD HH:MM:SS，且不得晚于 EndTime；该时间将应用于该实例的全部匹配隔离记录。ButtonAction 为 delete 时可省略。</p>
        # @type StartTime: String

        attr_accessor :ButtonAction, :InstanceID, :CfwAiAgentOperationSource, :EndTime, :StartTime

        def initialize(buttonaction=nil, instanceid=nil, cfwaiagentoperationsource=nil, endtime=nil, starttime=nil)
          @ButtonAction = buttonaction
          @InstanceID = instanceid
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @EndTime = endtime
          @StartTime = starttime
        end

        def deserialize(params)
          @ButtonAction = params['ButtonAction']
          @InstanceID = params['InstanceID']
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @EndTime = params['EndTime']
          @StartTime = params['StartTime']
        end
      end

      # ModifyIsolateTable返回参数结构体
      class ModifyIsolateTableResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 处理返回码：0 表示成功。
        # @type ReturnCode: Integer
        # @param ReturnMsg: 处理结果信息，成功时为 success。
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :RequestId

        def initialize(returncode=nil, returnmsg=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyNatAcRule请求参数结构体
      class ModifyNatAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param Rules: <p>待修改的规则数组，必须恰好包含一条完整规则，不是局部更新。调用 DescribeCfwRules，传 RuleType=nat、目标 RuleUuid、ExpandNames=false 获取原规则。字段转换：uuid→Uuid，sequence→OrderIndex，src_ip→SourceContent，src_type→SourceType，dst_content→TargetContent，dst_type→TargetType，dst_port→Port，detail→Description；action 的 0、1、2 分别转换为 log、drop、accept，enabled 的布尔值转换为字符串 true、false；protocol、direction、scope、param_template_id 分别写入 Protocol、Direction、Scope、ParamTemplateId。src_type 和 dst_type 的 1、2、3、4/5、6、8、9、10、100、101、102 分别对应 net、url、domain、template、instance、tag、dnsparse、domainiptwoverify、group、location、vendor；仅当转换结果属于对应 SourceType 或 TargetType 的有效取值时才能提交。用户要求改为某地域时，调用 DescribeAclRegInfo，传 FwType=["NAT"]，按用户地域名称匹配 Data[].RegionName，并将对应 Data[].RegionCode 写入 location 类型的 Content；不得使用 ap-guangzhou 等云资源地域、中文地域名称或自行拼接代码。vendor 类型的 Content 仅使用 tencent、aliyun、aws、huawei、azure 或 all，不使用“腾讯云”等展示名称。省略字段使用对应参数的默认值或空值，不继承旧值。地址模板和协议端口模板通过 DescribeAddressTemplateList 查询，资产实例通过 DescribeCfwAssets 查询，资源组和标签通过 DescribeResourceGroupNew 查询。</p>
        # @type Rules: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String

        attr_accessor :Rules, :CfwAiAgentOperationSource

        def initialize(rules=nil, cfwaiagentoperationsource=nil)
          @Rules = rules
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              createnatruleitem_tmp = CreateNatRuleItem.new
              createnatruleitem_tmp.deserialize(i)
              @Rules << createnatruleitem_tmp
            end
          end
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
        end
      end

      # ModifyNatAcRule返回参数结构体
      class ModifyNatAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuid: 修改后的规则 ID 列表，成功时包含请求规则的 Uuid。
        # @type RuleUuid: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuid, :RequestId

        def initialize(ruleuuid=nil, requestid=nil)
          @RuleUuid = ruleuuid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @RequestId = params['RequestId']
        end
      end

      # ModifyNatFwReSelect请求参数结构体
      class ModifyNatFwReSelectRequest < TencentCloud::Common::AbstractModel
        # @param CfwInstance: <p>防火墙实例id</p>
        # @type CfwInstance: String
        # @param Mode: <p>模式 1：接入模式；0：新增模式</p>
        # @type Mode: Integer
        # @param FwCidrInfo: <p>指定防火墙使用网段信息</p>
        # @type FwCidrInfo: :class:`Tencentcloud::Cfw.v20190904.models.FwCidrInfo`
        # @param NatGwList: <p>接入模式重新接入的nat网关列表，其中NatGwList和VpcList只能传递一个。</p>
        # @type NatGwList: Array
        # @param VpcList: <p>新增模式重新接入的vpc列表，其中NatGwList和VpcList只能传递一个。</p>
        # @type VpcList: Array

        attr_accessor :CfwInstance, :Mode, :FwCidrInfo, :NatGwList, :VpcList

        def initialize(cfwinstance=nil, mode=nil, fwcidrinfo=nil, natgwlist=nil, vpclist=nil)
          @CfwInstance = cfwinstance
          @Mode = mode
          @FwCidrInfo = fwcidrinfo
          @NatGwList = natgwlist
          @VpcList = vpclist
        end

        def deserialize(params)
          @CfwInstance = params['CfwInstance']
          @Mode = params['Mode']
          unless params['FwCidrInfo'].nil?
            @FwCidrInfo = FwCidrInfo.new
            @FwCidrInfo.deserialize(params['FwCidrInfo'])
          end
          @NatGwList = params['NatGwList']
          @VpcList = params['VpcList']
        end
      end

      # ModifyNatFwReSelect返回参数结构体
      class ModifyNatFwReSelectResponse < TencentCloud::Common::AbstractModel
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

      # ModifyNatFwSwitch请求参数结构体
      class ModifyNatFwSwitchRequest < TencentCloud::Common::AbstractModel
        # @param Enable: <p>开关，0：关闭，1：开启</p>
        # @type Enable: Integer
        # @param CfwInsIdList: <p>防火墙实例id列表，其中CfwInsIdList，SubnetIdList和RouteTableIdList只能传递一种。</p>
        # @type CfwInsIdList: Array
        # @param SubnetIdList: <p>子网id列表，其中CfwInsIdList，SubnetIdList和RouteTableIdList只能传递一种。</p>
        # @type SubnetIdList: Array
        # @param RouteTableIdList: <p>路由表id列表，其中CfwInsIdList，SubnetIdList和RouteTableIdList只能传递一种。</p>
        # @type RouteTableIdList: Array

        attr_accessor :Enable, :CfwInsIdList, :SubnetIdList, :RouteTableIdList

        def initialize(enable=nil, cfwinsidlist=nil, subnetidlist=nil, routetableidlist=nil)
          @Enable = enable
          @CfwInsIdList = cfwinsidlist
          @SubnetIdList = subnetidlist
          @RouteTableIdList = routetableidlist
        end

        def deserialize(params)
          @Enable = params['Enable']
          @CfwInsIdList = params['CfwInsIdList']
          @SubnetIdList = params['SubnetIdList']
          @RouteTableIdList = params['RouteTableIdList']
        end
      end

      # ModifyNatFwSwitch返回参数结构体
      class ModifyNatFwSwitchResponse < TencentCloud::Common::AbstractModel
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

      # ModifyNatFwVpcDnsSwitch请求参数结构体
      class ModifyNatFwVpcDnsSwitchRequest < TencentCloud::Common::AbstractModel
        # @param NatFwInsId: <p>nat 防火墙 id</p>
        # @type NatFwInsId: String
        # @param DnsVpcSwitchLst: <p>DNS 开关切换列表</p>
        # @type DnsVpcSwitchLst: Array

        attr_accessor :NatFwInsId, :DnsVpcSwitchLst

        def initialize(natfwinsid=nil, dnsvpcswitchlst=nil)
          @NatFwInsId = natfwinsid
          @DnsVpcSwitchLst = dnsvpcswitchlst
        end

        def deserialize(params)
          @NatFwInsId = params['NatFwInsId']
          unless params['DnsVpcSwitchLst'].nil?
            @DnsVpcSwitchLst = []
            params['DnsVpcSwitchLst'].each do |i|
              dnsvpcswitch_tmp = DnsVpcSwitch.new
              dnsvpcswitch_tmp.deserialize(i)
              @DnsVpcSwitchLst << dnsvpcswitch_tmp
            end
          end
        end
      end

      # ModifyNatFwVpcDnsSwitch返回参数结构体
      class ModifyNatFwVpcDnsSwitchResponse < TencentCloud::Common::AbstractModel
        # @param ReturnMsg: <p>修改成功</p>
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnMsg, :RequestId

        def initialize(returnmsg=nil, requestid=nil)
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # ModifyNatInstance请求参数结构体
      class ModifyNatInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceName: <p>NAT防火墙实例名称</p>
        # @type InstanceName: String
        # @param NatInstanceId: <p>NAT防火墙实例ID</p>
        # @type NatInstanceId: String

        attr_accessor :InstanceName, :NatInstanceId

        def initialize(instancename=nil, natinstanceid=nil)
          @InstanceName = instancename
          @NatInstanceId = natinstanceid
        end

        def deserialize(params)
          @InstanceName = params['InstanceName']
          @NatInstanceId = params['NatInstanceId']
        end
      end

      # ModifyNatInstance返回参数结构体
      class ModifyNatInstanceResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>0 正常<br>-1 异常</p>
        # @type Status: Integer
        # @param NatInstanceId: <p>nat实例唯一ID</p>
        # @type NatInstanceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :NatInstanceId, :RequestId

        def initialize(status=nil, natinstanceid=nil, requestid=nil)
          @Status = status
          @NatInstanceId = natinstanceid
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @NatInstanceId = params['NatInstanceId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyNatSequenceRules请求参数结构体
      class ModifyNatSequenceRulesRequest < TencentCloud::Common::AbstractModel
        # @param RuleChangeItems: 规则快速排序：OrderIndex，原始序号；NewOrderIndex：新序号
        # @type RuleChangeItems: Array
        # @param Direction: 规则方向：1，入站；0，出站
        # @type Direction: Integer

        attr_accessor :RuleChangeItems, :Direction

        def initialize(rulechangeitems=nil, direction=nil)
          @RuleChangeItems = rulechangeitems
          @Direction = direction
        end

        def deserialize(params)
          unless params['RuleChangeItems'].nil?
            @RuleChangeItems = []
            params['RuleChangeItems'].each do |i|
              rulechangeitem_tmp = RuleChangeItem.new
              rulechangeitem_tmp.deserialize(i)
              @RuleChangeItems << rulechangeitem_tmp
            end
          end
          @Direction = params['Direction']
        end
      end

      # ModifyNatSequenceRules返回参数结构体
      class ModifyNatSequenceRulesResponse < TencentCloud::Common::AbstractModel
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

      # ModifyResourceGroup请求参数结构体
      class ModifyResourceGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 资产组id
        # @type GroupId: String
        # @param GroupName: 组名称
        # @type GroupName: String
        # @param ParentId: 上级组资产组id
        # @type ParentId: String

        attr_accessor :GroupId, :GroupName, :ParentId

        def initialize(groupid=nil, groupname=nil, parentid=nil)
          @GroupId = groupid
          @GroupName = groupname
          @ParentId = parentid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @ParentId = params['ParentId']
        end
      end

      # ModifyResourceGroup返回参数结构体
      class ModifyResourceGroupResponse < TencentCloud::Common::AbstractModel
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

      # ModifyRunSyncAsset请求参数结构体
      class ModifyRunSyncAssetRequest < TencentCloud::Common::AbstractModel
        # @param Type: <p>0: 互联网防火墙开关，1：vpc 防火墙开关</p>
        # @type Type: Integer

        attr_accessor :Type

        def initialize(type=nil)
          @Type = type
        end

        def deserialize(params)
          @Type = params['Type']
        end
      end

      # ModifyRunSyncAsset返回参数结构体
      class ModifyRunSyncAssetResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>0：同步成功，1：资产更新中，2：后台同步调用失败</p>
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

      # ModifySecurityGroupItemRuleStatus请求参数结构体
      class ModifySecurityGroupItemRuleStatusRequest < TencentCloud::Common::AbstractModel
        # @param Direction: 方向，0：出站，1：入站，默认1
        # @type Direction: Integer
        # @param Status: 是否开关开启，0：未开启，1：开启
        # @type Status: Integer
        # @param RuleSequence: 更改的企业安全组规则的执行顺序
        # @type RuleSequence: Integer

        attr_accessor :Direction, :Status, :RuleSequence

        def initialize(direction=nil, status=nil, rulesequence=nil)
          @Direction = direction
          @Status = status
          @RuleSequence = rulesequence
        end

        def deserialize(params)
          @Direction = params['Direction']
          @Status = params['Status']
          @RuleSequence = params['RuleSequence']
        end
      end

      # ModifySecurityGroupItemRuleStatus返回参数结构体
      class ModifySecurityGroupItemRuleStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值，0：修改成功，非0：修改失败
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

      # ModifySecurityGroupRule请求参数结构体
      class ModifySecurityGroupRuleRequest < TencentCloud::Common::AbstractModel
        # @param Direction: 方向，0：出站，1：入站，默认1
        # @type Direction: Integer
        # @param Enable: 编辑后是否启用规则，0：不启用，1：启用，默认1
        # @type Enable: Integer
        # @param Data: 编辑的企业安全组规则数据
        # @type Data: Array
        # @param SgRuleOriginSequence: 编辑的企业安全组规则的原始执行顺序
        # @type SgRuleOriginSequence: Integer

        attr_accessor :Direction, :Enable, :Data, :SgRuleOriginSequence

        def initialize(direction=nil, enable=nil, data=nil, sgruleoriginsequence=nil)
          @Direction = direction
          @Enable = enable
          @Data = data
          @SgRuleOriginSequence = sgruleoriginsequence
        end

        def deserialize(params)
          @Direction = params['Direction']
          @Enable = params['Enable']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              securitygrouplistdata_tmp = SecurityGroupListData.new
              securitygrouplistdata_tmp.deserialize(i)
              @Data << securitygrouplistdata_tmp
            end
          end
          @SgRuleOriginSequence = params['SgRuleOriginSequence']
        end
      end

      # ModifySecurityGroupRule返回参数结构体
      class ModifySecurityGroupRuleResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值，0：编辑成功，非0：编辑失败
        # @type Status: Integer
        # @param NewRuleId: 编辑后新生成规则的Id
        # @type NewRuleId: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :NewRuleId, :RequestId

        def initialize(status=nil, newruleid=nil, requestid=nil)
          @Status = status
          @NewRuleId = newruleid
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @NewRuleId = params['NewRuleId']
          @RequestId = params['RequestId']
        end
      end

      # ModifySecurityGroupSequenceRules请求参数结构体
      class ModifySecurityGroupSequenceRulesRequest < TencentCloud::Common::AbstractModel
        # @param Direction: 方向，0：出站，1：入站，默认1
        # @type Direction: Integer
        # @param Data: 企业安全组规则快速排序数据
        # @type Data: Array

        attr_accessor :Direction, :Data

        def initialize(direction=nil, data=nil)
          @Direction = direction
          @Data = data
        end

        def deserialize(params)
          @Direction = params['Direction']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              securitygrouporderindexdata_tmp = SecurityGroupOrderIndexData.new
              securitygrouporderindexdata_tmp.deserialize(i)
              @Data << securitygrouporderindexdata_tmp
            end
          end
        end
      end

      # ModifySecurityGroupSequenceRules返回参数结构体
      class ModifySecurityGroupSequenceRulesResponse < TencentCloud::Common::AbstractModel
        # @param Status: 状态值，0：修改成功，非0：修改失败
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

      # ModifySequenceAclRules请求参数结构体
      class ModifySequenceAclRulesRequest < TencentCloud::Common::AbstractModel
        # @param RuleChangeItems: 规则快速排序：OrderIndex，原始序号；NewOrderIndex：新序号
        # @type RuleChangeItems: Array
        # @param Direction: 规则方向：1，入站；0，出站
        # @type Direction: Integer

        attr_accessor :RuleChangeItems, :Direction

        def initialize(rulechangeitems=nil, direction=nil)
          @RuleChangeItems = rulechangeitems
          @Direction = direction
        end

        def deserialize(params)
          unless params['RuleChangeItems'].nil?
            @RuleChangeItems = []
            params['RuleChangeItems'].each do |i|
              rulechangeitem_tmp = RuleChangeItem.new
              rulechangeitem_tmp.deserialize(i)
              @RuleChangeItems << rulechangeitem_tmp
            end
          end
          @Direction = params['Direction']
        end
      end

      # ModifySequenceAclRules返回参数结构体
      class ModifySequenceAclRulesResponse < TencentCloud::Common::AbstractModel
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

      # ModifySequenceRules请求参数结构体
      class ModifySequenceRulesRequest < TencentCloud::Common::AbstractModel
        # @param EdgeId: 边Id值
        # @type EdgeId: String
        # @param Data: 修改数据
        # @type Data: Array
        # @param Area: NAT地域
        # @type Area: String
        # @param Direction: 方向，0：出向，1：入向
        # @type Direction: Integer

        attr_accessor :EdgeId, :Data, :Area, :Direction

        def initialize(edgeid=nil, data=nil, area=nil, direction=nil)
          @EdgeId = edgeid
          @Data = data
          @Area = area
          @Direction = direction
        end

        def deserialize(params)
          @EdgeId = params['EdgeId']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              sequencedata_tmp = SequenceData.new
              sequencedata_tmp.deserialize(i)
              @Data << sequencedata_tmp
            end
          end
          @Area = params['Area']
          @Direction = params['Direction']
        end
      end

      # ModifySequenceRules返回参数结构体
      class ModifySequenceRulesResponse < TencentCloud::Common::AbstractModel
        # @param Status: 0: 修改成功, 非0: 修改失败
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

      # ModifyStorageSetting请求参数结构体
      class ModifyStorageSettingRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ModifyStorageSetting返回参数结构体
      class ModifyStorageSettingResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>操作状态</p><p>枚举值：</p><ul><li>processing： 进行中</li><li>success： 成功</li></ul>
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

      # ModifyTableStatus请求参数结构体
      class ModifyTableStatusRequest < TencentCloud::Common::AbstractModel
        # @param EdgeId: EdgeId值两个vpc间的边id
        # @type EdgeId: String
        # @param Status: 状态值，1：锁表，2：解锁表
        # @type Status: Integer
        # @param Area: Nat所在地域
        # @type Area: String
        # @param Direction: 0： 出向，1：入向
        # @type Direction: Integer

        attr_accessor :EdgeId, :Status, :Area, :Direction

        def initialize(edgeid=nil, status=nil, area=nil, direction=nil)
          @EdgeId = edgeid
          @Status = status
          @Area = area
          @Direction = direction
        end

        def deserialize(params)
          @EdgeId = params['EdgeId']
          @Status = params['Status']
          @Area = params['Area']
          @Direction = params['Direction']
        end
      end

      # ModifyTableStatus返回参数结构体
      class ModifyTableStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: 0：正常，-1：不正常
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

      # ModifyVpcAcRule请求参数结构体
      class ModifyVpcAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param Rules: 待修改的规则数组，必须恰好包含一条完整规则，不是局部更新。调用 DescribeCfwRules，传 RuleType=vpc、目标 RuleUuid、ExpandNames=false 获取原规则。字段转换：uuid→Uuid，sequence→OrderIndex，src_ip→SourceContent，src_type→SourceType，dst_content→DestContent，dst_type→DestType，dst_port→Port，detail→Description，edge_id→EdgeId，fwgroupid→FwGroupId，ip_version→IpVersion；action 的 0、1、2 分别转换为 log、drop、accept，enabled 的布尔值转换为字符串 true、false；protocol、param_template_id、dest_value_type 分别写入 Protocol、ParamTemplateId、DestValueType。src_type 和 dst_type 的 1、2、3、4/5、6、8、9、10、100 分别对应 net、url、domain、template、instance、tag、dnsparse、domainiptwoverify、group；仅当转换结果属于对应 SourceType 或 DestType 的有效取值时才能提交。省略的可写字段不会继承旧值，IpVersion=0 也必须传入。不修改生效范围时，将原规则的 edge_id 和 fwgroupid 原样写入 EdgeId 和 FwGroupId；主动更换时，EdgeId 通过 DescribeVpcAclEdgeRange 查询，FwGroupId 通过 DescribeFwGroupIdNames 查询。
        # @type Rules: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String

        attr_accessor :Rules, :CfwAiAgentOperationSource

        def initialize(rules=nil, cfwaiagentoperationsource=nil)
          @Rules = rules
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              vpcruleitem_tmp = VpcRuleItem.new
              vpcruleitem_tmp.deserialize(i)
              @Rules << vpcruleitem_tmp
            end
          end
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
        end
      end

      # ModifyVpcAcRule返回参数结构体
      class ModifyVpcAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuids: 修改后的规则 ID 列表，成功时包含请求规则的 Uuid。
        # @type RuleUuids: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuids, :RequestId

        def initialize(ruleuuids=nil, requestid=nil)
          @RuleUuids = ruleuuids
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuids = params['RuleUuids']
          @RequestId = params['RequestId']
        end
      end

      # ModifyVpcFwGroup请求参数结构体
      class ModifyVpcFwGroupRequest < TencentCloud::Common::AbstractModel
        # @param FwGroupId: <p>编辑的防火墙(组)ID</p>
        # @type FwGroupId: String
        # @param Name: <p>修改防火墙(组)名称</p>
        # @type Name: String
        # @param VpcFwInstances: <p>编辑的防火墙实例列表</p>
        # @type VpcFwInstances: Array
        # @param FwCidrInfo: <p>指定防火墙使用网段信息</p>
        # @type FwCidrInfo: :class:`Tencentcloud::Cfw.v20190904.models.FwCidrInfo`

        attr_accessor :FwGroupId, :Name, :VpcFwInstances, :FwCidrInfo

        def initialize(fwgroupid=nil, name=nil, vpcfwinstances=nil, fwcidrinfo=nil)
          @FwGroupId = fwgroupid
          @Name = name
          @VpcFwInstances = vpcfwinstances
          @FwCidrInfo = fwcidrinfo
        end

        def deserialize(params)
          @FwGroupId = params['FwGroupId']
          @Name = params['Name']
          unless params['VpcFwInstances'].nil?
            @VpcFwInstances = []
            params['VpcFwInstances'].each do |i|
              vpcfwinstance_tmp = VpcFwInstance.new
              vpcfwinstance_tmp.deserialize(i)
              @VpcFwInstances << vpcfwinstance_tmp
            end
          end
          unless params['FwCidrInfo'].nil?
            @FwCidrInfo = FwCidrInfo.new
            @FwCidrInfo.deserialize(params['FwCidrInfo'])
          end
        end
      end

      # ModifyVpcFwGroup返回参数结构体
      class ModifyVpcFwGroupResponse < TencentCloud::Common::AbstractModel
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

      # ModifyVpcFwSequenceRules请求参数结构体
      class ModifyVpcFwSequenceRulesRequest < TencentCloud::Common::AbstractModel
        # @param RuleChangeItems: 规则快速排序：OrderIndex，原始序号；NewOrderIndex：新序号
        # @type RuleChangeItems: Array

        attr_accessor :RuleChangeItems

        def initialize(rulechangeitems=nil)
          @RuleChangeItems = rulechangeitems
        end

        def deserialize(params)
          unless params['RuleChangeItems'].nil?
            @RuleChangeItems = []
            params['RuleChangeItems'].each do |i|
              rulechangeitem_tmp = RuleChangeItem.new
              rulechangeitem_tmp.deserialize(i)
              @RuleChangeItems << rulechangeitem_tmp
            end
          end
        end
      end

      # ModifyVpcFwSequenceRules返回参数结构体
      class ModifyVpcFwSequenceRulesResponse < TencentCloud::Common::AbstractModel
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

      # ModifyWhiteRule请求参数结构体
      class ModifyWhiteRuleRequest < TencentCloud::Common::AbstractModel
        # @param Rule: JSON object，提交完整策略。将 DescribeWhiteRule.Data[].WhiteId 写入 Rule.Info.WhiteId；RuleName、FwType、EndTime、Comment、Info 按本次请求整体保存，Id 和 IdsRuleName 由服务端管理。
        # @type Rule: :class:`Tencentcloud::Cfw.v20190904.models.IdsWhiteRule`
        # @param RuleType: 使用 JSON integer，沿用 DescribeWhiteRule.Data[].RuleType：
        # - 2 精确外部 IP：Rule.Info.SrcIP、Rule.Info.DstIP 两个字段中恰好填写一个。
        # - 3 域名。
        # - 4 威胁情报。
        # - 5 资产：Rule.Info.SrcIP、Rule.Info.DstIP 两个字段中恰好填写一个。
        # - 6 IPS 自定义：Rule.Info.IdsRuleId 必填，Rule.Info.SrcIP、Rule.Info.DstIP 至少一项为具体 IP；Rule.FwType=16 时目的 IPv4 可带端口；Rule.FwType 包含 1 时具体 IP 至少一项属于当前账号资产。
        # - 8 IP 扩展：在 Rule.Info 中填写 CIDR、端口或源/目的组合。
        # - 9 NDR 扩展：Rule.FwType=16，Rule.Info 至少包含一个 NDR 专属条件；搭配 IdsRuleId 时同时填写 Rule.Info.SrcIP 或 Rule.Info.DstIP。
        # @type RuleType: Integer
        # @param CoverDuplicate: 使用 JSON integer。仅 RuleType=2 使用：0 或省略表示保留冲突封禁；1 表示删除同 IP、同方向冲突封禁后保存，选择 1 前先确认该删除操作。其它 RuleType 省略本参数。
        # @type CoverDuplicate: Integer

        attr_accessor :Rule, :RuleType, :CoverDuplicate

        def initialize(rule=nil, ruletype=nil, coverduplicate=nil)
          @Rule = rule
          @RuleType = ruletype
          @CoverDuplicate = coverduplicate
        end

        def deserialize(params)
          unless params['Rule'].nil?
            @Rule = IdsWhiteRule.new
            @Rule.deserialize(params['Rule'])
          end
          @RuleType = params['RuleType']
          @CoverDuplicate = params['CoverDuplicate']
        end
      end

      # ModifyWhiteRule返回参数结构体
      class ModifyWhiteRuleResponse < TencentCloud::Common::AbstractModel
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

      # 多日志主题检索相关信息
      class MultiTopicSearchInformation < TencentCloud::Common::AbstractModel
        # @param TopicId: 要检索分析的日志主题ID
        # @type TopicId: String
        # @param Context: 透传上次接口返回的Context值，可获取后续更多日志，总计最多可获取1万条原始日志，过期时间1小时
        # @type Context: String

        attr_accessor :TopicId, :Context

        def initialize(topicid=nil, context=nil)
          @TopicId = topicid
          @Context = context
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Context = params['Context']
        end
      end

      # NDR资产识别服务类型统计结果
      class NDRAssetCategoryStats < TencentCloud::Common::AbstractModel
        # @param Name: 服务类型
        # @type Name: String
        # @param Services: 服务统计结果
        # @type Services: Array

        attr_accessor :Name, :Services

        def initialize(name=nil, services=nil)
          @Name = name
          @Services = services
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['Services'].nil?
            @Services = []
            params['Services'].each do |i|
              ndrassetservicestats_tmp = NDRAssetServiceStats.new
              ndrassetservicestats_tmp.deserialize(i)
              @Services << ndrassetservicestats_tmp
            end
          end
        end
      end

      # NDR资产识别信息
      class NDRAssetServiceInfo < TencentCloud::Common::AbstractModel
        # @param AssetId: 资产ID
        # @type AssetId: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param InstanceType: 实例类型
        # @type InstanceType: String
        # @param Region: 地域
        # @type Region: String
        # @param VpcId: 私有网络ID
        # @type VpcId: String
        # @param VpcName: 私有网络名称
        # @type VpcName: String
        # @param Ip: 服务IP
        # @type Ip: String
        # @param Port: 服务端口
        # @type Port: Integer
        # @param IpVersion: IP版本
        # "0": IPv4
        # "1": IPv6
        # @type IpVersion: String
        # @param IpType: IP类型
        # "0": 公网IP
        # "1": EIP
        # "-1": 内网IP
        # @type IpType: String
        # @param AssetService: 服务名称
        # @type AssetService: String
        # @param AssetVersion: 服务版本
        # @type AssetVersion: String
        # @param AssetCategory: 服务类型
        # @type AssetCategory: String
        # @param Protocol: 协议
        # @type Protocol: String
        # @param IdentificationSource: 识别来源
        # "0": 流量识别
        # "1": 云资产实例
        # @type IdentificationSource: String
        # @param FirstIdentificationTime: 首次识别时间
        # @type FirstIdentificationTime: String
        # @param LatestIdentificationTime: 最近识别时间
        # @type LatestIdentificationTime: String
        # @param ServerAddr: 服务地址
        # @type ServerAddr: String

        attr_accessor :AssetId, :InstanceId, :InstanceName, :InstanceType, :Region, :VpcId, :VpcName, :Ip, :Port, :IpVersion, :IpType, :AssetService, :AssetVersion, :AssetCategory, :Protocol, :IdentificationSource, :FirstIdentificationTime, :LatestIdentificationTime, :ServerAddr

        def initialize(assetid=nil, instanceid=nil, instancename=nil, instancetype=nil, region=nil, vpcid=nil, vpcname=nil, ip=nil, port=nil, ipversion=nil, iptype=nil, assetservice=nil, assetversion=nil, assetcategory=nil, protocol=nil, identificationsource=nil, firstidentificationtime=nil, latestidentificationtime=nil, serveraddr=nil)
          @AssetId = assetid
          @InstanceId = instanceid
          @InstanceName = instancename
          @InstanceType = instancetype
          @Region = region
          @VpcId = vpcid
          @VpcName = vpcname
          @Ip = ip
          @Port = port
          @IpVersion = ipversion
          @IpType = iptype
          @AssetService = assetservice
          @AssetVersion = assetversion
          @AssetCategory = assetcategory
          @Protocol = protocol
          @IdentificationSource = identificationsource
          @FirstIdentificationTime = firstidentificationtime
          @LatestIdentificationTime = latestidentificationtime
          @ServerAddr = serveraddr
        end

        def deserialize(params)
          @AssetId = params['AssetId']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @InstanceType = params['InstanceType']
          @Region = params['Region']
          @VpcId = params['VpcId']
          @VpcName = params['VpcName']
          @Ip = params['Ip']
          @Port = params['Port']
          @IpVersion = params['IpVersion']
          @IpType = params['IpType']
          @AssetService = params['AssetService']
          @AssetVersion = params['AssetVersion']
          @AssetCategory = params['AssetCategory']
          @Protocol = params['Protocol']
          @IdentificationSource = params['IdentificationSource']
          @FirstIdentificationTime = params['FirstIdentificationTime']
          @LatestIdentificationTime = params['LatestIdentificationTime']
          @ServerAddr = params['ServerAddr']
        end
      end

      # NDR资产服务统计结果
      class NDRAssetServiceStats < TencentCloud::Common::AbstractModel
        # @param Name: 服务名称
        # @type Name: String
        # @param Count: 服务计数
        # @type Count: Integer

        attr_accessor :Name, :Count

        def initialize(name=nil, count=nil)
          @Name = name
          @Count = count
        end

        def deserialize(params)
          @Name = params['Name']
          @Count = params['Count']
        end
      end

      # NAT CCN防火墙开关配置
      class NatCcnSwitchConfig < TencentCloud::Common::AbstractModel
        # @param CcnId: <p>云联网实例ID，可通过云联网 DescribeCcns 接口查询获取，或在云联网控制台查看</p>
        # @type CcnId: String
        # @param NatInsId: <p>NAT防火墙实例ID</p>
        # @type NatInsId: String
        # @param RoutingMode: <p>引流路由方法，0:多路由表，1:策略路由。自动接入模式仅支持策略路由(1)；手动接入模式支持多路由表(0)和策略路由(1)</p>
        # @type RoutingMode: Integer
        # @param SwitchMode: <p>开关接入模式，1:自动接入，2:手动接入</p>
        # @type SwitchMode: Integer
        # @param AccessInstanceList: <p>接入的实例列表</p>
        # @type AccessInstanceList: Array
        # @param LeadVpcCidr: <p>引流VPC的CIDR网段</p>
        # @type LeadVpcCidr: String

        attr_accessor :CcnId, :NatInsId, :RoutingMode, :SwitchMode, :AccessInstanceList, :LeadVpcCidr

        def initialize(ccnid=nil, natinsid=nil, routingmode=nil, switchmode=nil, accessinstancelist=nil, leadvpccidr=nil)
          @CcnId = ccnid
          @NatInsId = natinsid
          @RoutingMode = routingmode
          @SwitchMode = switchmode
          @AccessInstanceList = accessinstancelist
          @LeadVpcCidr = leadvpccidr
        end

        def deserialize(params)
          @CcnId = params['CcnId']
          @NatInsId = params['NatInsId']
          @RoutingMode = params['RoutingMode']
          @SwitchMode = params['SwitchMode']
          unless params['AccessInstanceList'].nil?
            @AccessInstanceList = []
            params['AccessInstanceList'].each do |i|
              accessinstanceinfo_tmp = AccessInstanceInfo.new
              accessinstanceinfo_tmp.deserialize(i)
              @AccessInstanceList << accessinstanceinfo_tmp
            end
          end
          @LeadVpcCidr = params['LeadVpcCidr']
        end
      end

      # NAT集群模式开关信息
      class NatClusterInfo < TencentCloud::Common::AbstractModel
        # @param NatInsId: <p>nat网关ID</p>
        # @type NatInsId: String
        # @param NatInsName: <p>nat网关名称</p>
        # @type NatInsName: String

        attr_accessor :NatInsId, :NatInsName

        def initialize(natinsid=nil, natinsname=nil)
          @NatInsId = natinsid
          @NatInsName = natinsname
        end

        def deserialize(params)
          @NatInsId = params['NatInsId']
          @NatInsName = params['NatInsName']
        end
      end

      # NAT集群防火墙地域部署状态查询
      class NatClusterRegionStatusQuery < TencentCloud::Common::AbstractModel
        # @param CcnId: <p>云联网ID</p>
        # @type CcnId: String
        # @param NatInsId: <p>NAT网关ID</p>
        # @type NatInsId: String
        # @param AssetType: <p>资产类型，取值：nat_ccn-CCN+NAT场景，nat-独立NAT场景</p>
        # @type AssetType: String
        # @param RoutingMode: <p>引流路由方法，0-多路由表模式，1-策略路由模式</p>
        # @type RoutingMode: Integer

        attr_accessor :CcnId, :NatInsId, :AssetType, :RoutingMode

        def initialize(ccnid=nil, natinsid=nil, assettype=nil, routingmode=nil)
          @CcnId = ccnid
          @NatInsId = natinsid
          @AssetType = assettype
          @RoutingMode = routingmode
        end

        def deserialize(params)
          @CcnId = params['CcnId']
          @NatInsId = params['NatInsId']
          @AssetType = params['AssetType']
          @RoutingMode = params['RoutingMode']
        end
      end

      # NAT防火墙引流集群地域状态
      class NatFwClusterRegionStatus < TencentCloud::Common::AbstractModel
        # @param NatInsId: <p>NAT网关ID</p>
        # @type NatInsId: String
        # @param CcnId: <p>云联网ID</p>
        # @type CcnId: String
        # @param Region: <p>地域，如 ap-guangzhou</p>
        # @type Region: String
        # @param Status: <p>地域集群状态，取值：<br>NotDeployed-未部署集群，<br>Deployed-已部署集群但未创建引流网络，<br>DeployedCustomOnly-已部署集群但内网段被覆盖，无法自动选择引流网段，需自定义设置引流网段<br>Auto-已创建引流网络(自动分配CIDR)，<br>Custom-已创建引流网络(自定义CIDR)</p>
        # @type Status: String
        # @param Cidr: <p>引流网络 CIDR，仅当 Status 为 Auto 或 Custom 时有值</p>
        # @type Cidr: String
        # @param RoutingMode: <p>引流路由方法，0-多路由表模式，1-策略路由模式</p>
        # @type RoutingMode: Integer

        attr_accessor :NatInsId, :CcnId, :Region, :Status, :Cidr, :RoutingMode

        def initialize(natinsid=nil, ccnid=nil, region=nil, status=nil, cidr=nil, routingmode=nil)
          @NatInsId = natinsid
          @CcnId = ccnid
          @Region = region
          @Status = status
          @Cidr = cidr
          @RoutingMode = routingmode
        end

        def deserialize(params)
          @NatInsId = params['NatInsId']
          @CcnId = params['CcnId']
          @Region = params['Region']
          @Status = params['Status']
          @Cidr = params['Cidr']
          @RoutingMode = params['RoutingMode']
        end
      end

      # Nat防火墙弹性公网ip列表
      class NatFwEipsInfo < TencentCloud::Common::AbstractModel
        # @param Eip: 弹性公网ip
        # @type Eip: String
        # @param NatGatewayId: 所属的Nat网关Id
        # @type NatGatewayId: String
        # @param NatGatewayName: Nat网关名称
        # @type NatGatewayName: String

        attr_accessor :Eip, :NatGatewayId, :NatGatewayName

        def initialize(eip=nil, natgatewayid=nil, natgatewayname=nil)
          @Eip = eip
          @NatGatewayId = natgatewayid
          @NatGatewayName = natgatewayname
        end

        def deserialize(params)
          @Eip = params['Eip']
          @NatGatewayId = params['NatGatewayId']
          @NatGatewayName = params['NatGatewayName']
        end
      end

      # nat fw 实例展示的过滤列表
      class NatFwFilter < TencentCloud::Common::AbstractModel
        # @param FilterType: 过滤的类型，例如实例id
        # @type FilterType: String
        # @param FilterContent: 过滤的内容，以',' 分隔
        # @type FilterContent: String

        attr_accessor :FilterType, :FilterContent

        def initialize(filtertype=nil, filtercontent=nil)
          @FilterType = filtertype
          @FilterContent = filtercontent
        end

        def deserialize(params)
          @FilterType = params['FilterType']
          @FilterContent = params['FilterContent']
        end
      end

      # Nat实例类型
      class NatFwInstance < TencentCloud::Common::AbstractModel
        # @param NatinsId: nat实例id
        # @type NatinsId: String
        # @param NatinsName: nat实例名称
        # @type NatinsName: String
        # @param Region: 实例所在地域
        # @type Region: String
        # @param FwMode: 0:新增模式，1:接入模式
        # @type FwMode: Integer
        # @param Status: 0:正常状态， 1: 正在创建
        # @type Status: Integer
        # @param NatIp: nat公网ip
        # @type NatIp: String

        attr_accessor :NatinsId, :NatinsName, :Region, :FwMode, :Status, :NatIp

        def initialize(natinsid=nil, natinsname=nil, region=nil, fwmode=nil, status=nil, natip=nil)
          @NatinsId = natinsid
          @NatinsName = natinsname
          @Region = region
          @FwMode = fwmode
          @Status = status
          @NatIp = natip
        end

        def deserialize(params)
          @NatinsId = params['NatinsId']
          @NatinsName = params['NatinsName']
          @Region = params['Region']
          @FwMode = params['FwMode']
          @Status = params['Status']
          @NatIp = params['NatIp']
        end
      end

      # NAT防火墙开关详情
      class NatFwSwitchDetailS < TencentCloud::Common::AbstractModel
        # @param InsObj: <p>NAT实例ID</p>
        # @type InsObj: String
        # @param ObjName: <p>实例名称</p>
        # @type ObjName: String
        # @param FwType: <p>防火墙类型</p>
        # @type FwType: String
        # @param AssetType: <p>资产类型，nat-VPC内防护，nat_ccn-CCN集群模式</p>
        # @type AssetType: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param SwitchMode: <p>开关接入模式，1-自动接入，2-手动接入</p>
        # @type SwitchMode: Integer
        # @param RoutingMode: <p>引流路由方法，0-多路由表，1-策略路由</p>
        # @type RoutingMode: Integer
        # @param Status: <p>开关状态，0-未开启，1-已开启，2-开启中，3-关闭中</p>
        # @type Status: Integer
        # @param IpVersion: <p>ip版本，0：ipv4；1：ipv6</p>
        # @type IpVersion: Integer
        # @param NonCluster: <p>是否非集群模式，0-集群模式，1-非集群模式</p>
        # @type NonCluster: Integer
        # @param IpsAction: <p>入侵防御动作</p>
        # @type IpsAction: Integer
        # @param TransEnable: <p>流量监控开关</p>
        # @type TransEnable: Integer
        # @param Bypass: <p>Bypass状态，0-关闭，1-开启</p>
        # @type Bypass: Integer
        # @param AttachId: <p>关联ID，nat_ccn资产类型时为云联网实例ID, nat资产类型时为空</p>
        # @type AttachId: String
        # @param AttachName: <p>关联ID的实例名称，nat_ccn资产类型时为云联网名称</p>
        # @type AttachName: String
        # @param NatVpcId: <p>NAT防火墙所在VPC ID</p>
        # @type NatVpcId: String
        # @param NatVpcName: <p>NAT防火墙所在VPC的VPC名称</p>
        # @type NatVpcName: String
        # @param AttachIns: <p>CCN关联实例列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AttachIns: Array
        # @param Endpoints: <p>终端节点列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Endpoints: Array
        # @param Progress: <p>防火墙开关操作时的进度状态：</p><p>// 开启 — 自动模式（3步）<br>&quot;AUTO_OPEN_ORCHESTRATING&quot;      // 步骤1: 预编排策略路由<br>&quot;AUTO_OPEN_CREATING_RESOURCES&quot; // 步骤2: 创建引流网络和资源<br>&quot;AUTO_OPEN_PUSHING_ROUTES&quot;     // 步骤3: 创建策略路由</p><p>// 开启 — 手动模式（1步）<br>&quot;MANUAL_OPEN_CREATING_RESOURCES&quot; // 步骤1: 创建引流网络和资源</p><p>// 关闭 — 自动模式（2步）<br>&quot;AUTO_CLOSE_DELETING_ROUTES&quot;    // 步骤1: 删除策略路由<br>&quot;AUTO_CLOSE_DELETING_RESOURCES&quot; // 步骤2: 删除引流网络和资源<br>// 关闭 — 手动模式（1步）<br>&quot;MANUAL_CLOSE_DELETING_RESOURCES&quot; // 步骤1: 删除引流网络和资源</p><p>// 修改 — 自动模式（3步）<br>&quot;AUTO_MODIFY_ORCHESTRATING&quot;   // 步骤1: 预编排策略路由<br>&quot;AUTO_MODIFY_DELETING_ROUTES&quot; // 步骤2: 删除旧策略路由<br>&quot;AUTO_MODIFY_PUSHING_ROUTES&quot;  // 步骤3: 创建新策略路由</p><p>// 修改 — 手动模式（1步，仅 VPC 防火墙存在手动模式修改）<br>&quot;MANUAL_MODIFY_UPDATING_RESOURCES&quot; // 步骤1: 更新引流网络和资源</p>
        # @type Progress: String
        # @param CheckResult: <p>预接入检查结果</p>
        # @type CheckResult: :class:`Tencentcloud::Cfw.v20190904.models.ClusterFwPreAccessCheckResult`
        # @param ForbidMode: <p>NAT 集群防火墙开关的可用模式</p><p>枚举值：</p><ul><li>0： 开关无额外限制</li><li>1： 自动接入不可用</li><li>2： 手动接入不可用</li><li>3： 开关不可用，开关不被允许任何操作</li></ul><p>默认值：0</p>
        # @type ForbidMode: Integer
        # @param ForbidCode: <p>开关被限制使用的原因。格式为原因码或 原因码:关联资源ID，按第一个 : 拆分</p><p>枚举值：</p><ul><li>SAME_VPC_OCCUPIED:{NatInsId}： CCN 内同一 VPC 开启一个 NAT 防火墙开关即可。本开关与 NAT 网关 {NatInsId} 状态同步，请通过该网关操作</li><li>SAME_VPC_DUPLICATE:{NatInsId}： CCN 内同一 VPC 开启一个 NAT 防火墙开关即可，请通过 NAT 网关 {NatInsId} 开启</li><li>CCN_HAS_AUTO_MODE:{NatInsId}： 该云联网下的 NAT 网关 {NatInsId} 已使用自动接入。请先关闭该防火墙或改为手动接入后，再操作本开关</li><li>VPCFW_MODE_INCOMPATIBLE:{防火墙组ID}： 该云联网下的 VPC 防火墙 {FwGroupId} 为主备模式且非自定义开关，与 NAT 集群防火墙不兼容。请先将其调整为自定义开关模式或关闭</li><li>POLICY_ROUTE_UNSUPPORTED： 云联网未开通策略路由，暂不支持自动接入。请提交工单联系云联网开通，或使用手动接入</li><li>AUTO_MODE_EXCLUSIVE:{NatInsId}： 该云联网下的 NAT 网关 {NatInsId} 已开启防火墙。自动接入要求该云联网下没有其他 NAT 防火墙，请改用手动接入</li></ul>
        # @type ForbidCode: String

        attr_accessor :InsObj, :ObjName, :FwType, :AssetType, :Region, :SwitchMode, :RoutingMode, :Status, :IpVersion, :NonCluster, :IpsAction, :TransEnable, :Bypass, :AttachId, :AttachName, :NatVpcId, :NatVpcName, :AttachIns, :Endpoints, :Progress, :CheckResult, :ForbidMode, :ForbidCode

        def initialize(insobj=nil, objname=nil, fwtype=nil, assettype=nil, region=nil, switchmode=nil, routingmode=nil, status=nil, ipversion=nil, noncluster=nil, ipsaction=nil, transenable=nil, bypass=nil, attachid=nil, attachname=nil, natvpcid=nil, natvpcname=nil, attachins=nil, endpoints=nil, progress=nil, checkresult=nil, forbidmode=nil, forbidcode=nil)
          @InsObj = insobj
          @ObjName = objname
          @FwType = fwtype
          @AssetType = assettype
          @Region = region
          @SwitchMode = switchmode
          @RoutingMode = routingmode
          @Status = status
          @IpVersion = ipversion
          @NonCluster = noncluster
          @IpsAction = ipsaction
          @TransEnable = transenable
          @Bypass = bypass
          @AttachId = attachid
          @AttachName = attachname
          @NatVpcId = natvpcid
          @NatVpcName = natvpcname
          @AttachIns = attachins
          @Endpoints = endpoints
          @Progress = progress
          @CheckResult = checkresult
          @ForbidMode = forbidmode
          @ForbidCode = forbidcode
        end

        def deserialize(params)
          @InsObj = params['InsObj']
          @ObjName = params['ObjName']
          @FwType = params['FwType']
          @AssetType = params['AssetType']
          @Region = params['Region']
          @SwitchMode = params['SwitchMode']
          @RoutingMode = params['RoutingMode']
          @Status = params['Status']
          @IpVersion = params['IpVersion']
          @NonCluster = params['NonCluster']
          @IpsAction = params['IpsAction']
          @TransEnable = params['TransEnable']
          @Bypass = params['Bypass']
          @AttachId = params['AttachId']
          @AttachName = params['AttachName']
          @NatVpcId = params['NatVpcId']
          @NatVpcName = params['NatVpcName']
          unless params['AttachIns'].nil?
            @AttachIns = []
            params['AttachIns'].each do |i|
              attachinsinfo_tmp = AttachInsInfo.new
              attachinsinfo_tmp.deserialize(i)
              @AttachIns << attachinsinfo_tmp
            end
          end
          unless params['Endpoints'].nil?
            @Endpoints = []
            params['Endpoints'].each do |i|
              endpointinfo_tmp = EndpointInfo.new
              endpointinfo_tmp.deserialize(i)
              @Endpoints << endpointinfo_tmp
            end
          end
          @Progress = params['Progress']
          unless params['CheckResult'].nil?
            @CheckResult = ClusterFwPreAccessCheckResult.new
            @CheckResult.deserialize(params['CheckResult'])
          end
          @ForbidMode = params['ForbidMode']
          @ForbidCode = params['ForbidCode']
        end
      end

      # Nat实例卡片详细信息
      class NatInstanceInfo < TencentCloud::Common::AbstractModel
        # @param BandWidth: <p>实例带宽大小 Mbps</p>
        # @type BandWidth: Integer
        # @param EipAddress: <p>公网ip数组</p>
        # @type EipAddress: Array
        # @param ElasticBandwidth: <p>弹性带宽，单位Mbps</p>
        # @type ElasticBandwidth: Integer
        # @param ElasticSwitch: <p>弹性开关<br>1 打开<br>0 关闭</p>
        # @type ElasticSwitch: Integer
        # @param ElasticTrafficSwitch: <p>按流量弹性开关</p><p>默认值：0</p>
        # @type ElasticTrafficSwitch: Integer
        # @param EngineVersion: <p>实例引擎版本</p>
        # @type EngineVersion: String
        # @param FwMode: <p>0: 新增模式，1:接入模式</p>
        # @type FwMode: Integer
        # @param InFlowMax: <p>入向带宽峰值 bps</p>
        # @type InFlowMax: Integer
        # @param IsFirstAfterPay: <p>是否首次开通按量付费<br>1 是<br>0 不是</p>
        # @type IsFirstAfterPay: Integer
        # @param NatinsId: <p>nat实例id</p>
        # @type NatinsId: String
        # @param NatinsName: <p>nat实例名称</p>
        # @type NatinsName: String
        # @param NeedProbeEngineUpdate: <p>是否需要升级引擎 支持 nat拨测 1需要 0不需要</p>
        # @type NeedProbeEngineUpdate: Integer
        # @param OutFlowMax: <p>出向带宽峰值 bps</p>
        # @type OutFlowMax: Integer
        # @param Region: <p>实例所在地域</p>
        # @type Region: String
        # @param RegionDetail: <p>地域区域信息</p>
        # @type RegionDetail: String
        # @param RegionZh: <p>地域中文信息</p>
        # @type RegionZh: String
        # @param ReserveTime: <p>引擎预约升级时间</p>
        # @type ReserveTime: String
        # @param ReserveVersion: <p>引擎预约升级版本</p>
        # @type ReserveVersion: String
        # @param ReserveVersionState: <p>引擎预约升级版本状态 stable:稳定版；previewed:预览版</p>
        # @type ReserveVersionState: String
        # @param RuleMax: <p>实例的规则限制最大规格数</p>
        # @type RuleMax: Integer
        # @param RuleUsed: <p>已使用规则数</p>
        # @type RuleUsed: Integer
        # @param Status: <p>0 :正常 1：正在初始化</p>
        # @type Status: Integer
        # @param Subnets: <p>实例关联子网数组</p>
        # @type Subnets: Array
        # @param TrafficMode: <p>引擎运行模式，Normal:正常, OnlyRoute:透明模式</p>
        # @type TrafficMode: String
        # @param UpdateEnable: <p>引擎是否可升级：0，不可升级；1，可升级</p>
        # @type UpdateEnable: Integer
        # @param VpcIp: <p>内外使用ip数组</p>
        # @type VpcIp: Array
        # @param Zone: <p>实例主所在可用区</p>
        # @type Zone: String
        # @param ZoneBak: <p>实例备所在可用区</p>
        # @type ZoneBak: String
        # @param ZoneZh: <p>实例所在可用区</p>
        # @type ZoneZh: String
        # @param ZoneZhBak: <p>实例所在可用区</p>
        # @type ZoneZhBak: String

        attr_accessor :BandWidth, :EipAddress, :ElasticBandwidth, :ElasticSwitch, :ElasticTrafficSwitch, :EngineVersion, :FwMode, :InFlowMax, :IsFirstAfterPay, :NatinsId, :NatinsName, :NeedProbeEngineUpdate, :OutFlowMax, :Region, :RegionDetail, :RegionZh, :ReserveTime, :ReserveVersion, :ReserveVersionState, :RuleMax, :RuleUsed, :Status, :Subnets, :TrafficMode, :UpdateEnable, :VpcIp, :Zone, :ZoneBak, :ZoneZh, :ZoneZhBak

        def initialize(bandwidth=nil, eipaddress=nil, elasticbandwidth=nil, elasticswitch=nil, elastictrafficswitch=nil, engineversion=nil, fwmode=nil, inflowmax=nil, isfirstafterpay=nil, natinsid=nil, natinsname=nil, needprobeengineupdate=nil, outflowmax=nil, region=nil, regiondetail=nil, regionzh=nil, reservetime=nil, reserveversion=nil, reserveversionstate=nil, rulemax=nil, ruleused=nil, status=nil, subnets=nil, trafficmode=nil, updateenable=nil, vpcip=nil, zone=nil, zonebak=nil, zonezh=nil, zonezhbak=nil)
          @BandWidth = bandwidth
          @EipAddress = eipaddress
          @ElasticBandwidth = elasticbandwidth
          @ElasticSwitch = elasticswitch
          @ElasticTrafficSwitch = elastictrafficswitch
          @EngineVersion = engineversion
          @FwMode = fwmode
          @InFlowMax = inflowmax
          @IsFirstAfterPay = isfirstafterpay
          @NatinsId = natinsid
          @NatinsName = natinsname
          @NeedProbeEngineUpdate = needprobeengineupdate
          @OutFlowMax = outflowmax
          @Region = region
          @RegionDetail = regiondetail
          @RegionZh = regionzh
          @ReserveTime = reservetime
          @ReserveVersion = reserveversion
          @ReserveVersionState = reserveversionstate
          @RuleMax = rulemax
          @RuleUsed = ruleused
          @Status = status
          @Subnets = subnets
          @TrafficMode = trafficmode
          @UpdateEnable = updateenable
          @VpcIp = vpcip
          @Zone = zone
          @ZoneBak = zonebak
          @ZoneZh = zonezh
          @ZoneZhBak = zonezhbak
        end

        def deserialize(params)
          @BandWidth = params['BandWidth']
          @EipAddress = params['EipAddress']
          @ElasticBandwidth = params['ElasticBandwidth']
          @ElasticSwitch = params['ElasticSwitch']
          @ElasticTrafficSwitch = params['ElasticTrafficSwitch']
          @EngineVersion = params['EngineVersion']
          @FwMode = params['FwMode']
          @InFlowMax = params['InFlowMax']
          @IsFirstAfterPay = params['IsFirstAfterPay']
          @NatinsId = params['NatinsId']
          @NatinsName = params['NatinsName']
          @NeedProbeEngineUpdate = params['NeedProbeEngineUpdate']
          @OutFlowMax = params['OutFlowMax']
          @Region = params['Region']
          @RegionDetail = params['RegionDetail']
          @RegionZh = params['RegionZh']
          @ReserveTime = params['ReserveTime']
          @ReserveVersion = params['ReserveVersion']
          @ReserveVersionState = params['ReserveVersionState']
          @RuleMax = params['RuleMax']
          @RuleUsed = params['RuleUsed']
          @Status = params['Status']
          @Subnets = params['Subnets']
          @TrafficMode = params['TrafficMode']
          @UpdateEnable = params['UpdateEnable']
          @VpcIp = params['VpcIp']
          @Zone = params['Zone']
          @ZoneBak = params['ZoneBak']
          @ZoneZh = params['ZoneZh']
          @ZoneZhBak = params['ZoneZhBak']
        end
      end

      # NAT防火墙开关列表数据
      class NatSwitchListData < TencentCloud::Common::AbstractModel
        # @param Id: 列表ID
        # @type Id: Integer
        # @param SubnetId: 子网ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param SubnetName: 子网名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetName: String
        # @param SubnetCidr: IPv4 CIDR
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetCidr: String
        # @param RouteId: 关联路由ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RouteId: String
        # @param RouteName: 关联路由名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RouteName: String
        # @param CvmNum: 云服务器个数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CvmNum: Integer
        # @param VpcId: 所属VPC ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param VpcName: 所属VPC名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcName: String
        # @param Enable: 是否生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enable: Integer
        # @param Status: 开关状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param NatId: NAT网关ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NatId: String
        # @param NatName: NAT网关名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NatName: String
        # @param NatInsId: NAT防火墙实例ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NatInsId: String
        # @param NatInsName: NAT防火墙实例名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NatInsName: String
        # @param Region: 地域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param Abnormal: 开关是否异常,0:正常,1:异常
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Abnormal: Integer
        # @param ORTableId: nat防火墙出口路由表id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ORTableId: String
        # @param ORTableName: nat防火墙出口路由表名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ORTableName: String
        # @param Ohavips: 出口Snat Ip列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ohavips: Array

        attr_accessor :Id, :SubnetId, :SubnetName, :SubnetCidr, :RouteId, :RouteName, :CvmNum, :VpcId, :VpcName, :Enable, :Status, :NatId, :NatName, :NatInsId, :NatInsName, :Region, :Abnormal, :ORTableId, :ORTableName, :Ohavips

        def initialize(id=nil, subnetid=nil, subnetname=nil, subnetcidr=nil, routeid=nil, routename=nil, cvmnum=nil, vpcid=nil, vpcname=nil, enable=nil, status=nil, natid=nil, natname=nil, natinsid=nil, natinsname=nil, region=nil, abnormal=nil, ortableid=nil, ortablename=nil, ohavips=nil)
          @Id = id
          @SubnetId = subnetid
          @SubnetName = subnetname
          @SubnetCidr = subnetcidr
          @RouteId = routeid
          @RouteName = routename
          @CvmNum = cvmnum
          @VpcId = vpcid
          @VpcName = vpcname
          @Enable = enable
          @Status = status
          @NatId = natid
          @NatName = natname
          @NatInsId = natinsid
          @NatInsName = natinsname
          @Region = region
          @Abnormal = abnormal
          @ORTableId = ortableid
          @ORTableName = ortablename
          @Ohavips = ohavips
        end

        def deserialize(params)
          @Id = params['Id']
          @SubnetId = params['SubnetId']
          @SubnetName = params['SubnetName']
          @SubnetCidr = params['SubnetCidr']
          @RouteId = params['RouteId']
          @RouteName = params['RouteName']
          @CvmNum = params['CvmNum']
          @VpcId = params['VpcId']
          @VpcName = params['VpcName']
          @Enable = params['Enable']
          @Status = params['Status']
          @NatId = params['NatId']
          @NatName = params['NatName']
          @NatInsId = params['NatInsId']
          @NatInsName = params['NatInsName']
          @Region = params['Region']
          @Abnormal = params['Abnormal']
          @ORTableId = params['ORTableId']
          @ORTableName = params['ORTableName']
          @Ohavips = params['Ohavips']
        end
      end

      # 网络实例信息
      class NetInstancesInfo < TencentCloud::Common::AbstractModel
        # @param InstanceCidr: 网络cidr (多段以逗号分隔)
        # @type InstanceCidr: String
        # @param InstanceId: 网络实例ID
        # @type InstanceId: String
        # @param InstanceName: 网络实例名称
        # @type InstanceName: String
        # @param Region: 网络实例所在地域
        # @type Region: String

        attr_accessor :InstanceCidr, :InstanceId, :InstanceName, :Region

        def initialize(instancecidr=nil, instanceid=nil, instancename=nil, region=nil)
          @InstanceCidr = instancecidr
          @InstanceId = instanceid
          @InstanceName = instancename
          @Region = region
        end

        def deserialize(params)
          @InstanceCidr = params['InstanceCidr']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Region = params['Region']
        end
      end

      # 新增模式传递参数
      class NewModeItems < TencentCloud::Common::AbstractModel
        # @param VpcList: 新增模式下接入的vpc列表
        # @type VpcList: Array
        # @param AddCount: 新增模式下新增绑定的出口弹性公网ip个数，其中Eips和AddCount至少传递一个。
        # @type AddCount: Integer
        # @param Eips: 新增模式下绑定的出口弹性公网ip列表，其中Eips和AddCount至少传递一个。
        # @type Eips: Array

        attr_accessor :VpcList, :AddCount, :Eips

        def initialize(vpclist=nil, addcount=nil, eips=nil)
          @VpcList = vpclist
          @AddCount = addcount
          @Eips = eips
        end

        def deserialize(params)
          @VpcList = params['VpcList']
          @AddCount = params['AddCount']
          @Eips = params['Eips']
        end
      end

      # 离线导出任务
      class OfflineExportTask < TencentCloud::Common::AbstractModel
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param DataLength: 日志总数
        # @type DataLength: Integer
        # @param ErrorInfo: 导出失败信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorInfo: String
        # @param ExpireTime: 文件过期时间
        # @type ExpireTime: String
        # @param Progress: 下载进度
        # @type Progress: Float
        # @param Status: 任务状态，0等待下载，1下载中，2下载完成，3下载失败，4文件过期
        # @type Status: Integer
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param TaskName: 任务名称
        # @type TaskName: String
        # @param UseUserCos: 是否使用Cos
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UseUserCos: Integer

        attr_accessor :CreateTime, :DataLength, :ErrorInfo, :ExpireTime, :Progress, :Status, :TaskId, :TaskName, :UseUserCos

        def initialize(createtime=nil, datalength=nil, errorinfo=nil, expiretime=nil, progress=nil, status=nil, taskid=nil, taskname=nil, useusercos=nil)
          @CreateTime = createtime
          @DataLength = datalength
          @ErrorInfo = errorinfo
          @ExpireTime = expiretime
          @Progress = progress
          @Status = status
          @TaskId = taskid
          @TaskName = taskname
          @UseUserCos = useusercos
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @DataLength = params['DataLength']
          @ErrorInfo = params['ErrorInfo']
          @ExpireTime = params['ExpireTime']
          @Progress = params['Progress']
          @Status = params['Status']
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @UseUserCos = params['UseUserCos']
        end
      end

      # OpenClusterNatFwSwitch请求参数结构体
      class OpenClusterNatFwSwitchRequest < TencentCloud::Common::AbstractModel
        # @param NatCcnSwitch: <p>NAT CCN防火墙开关配置</p>
        # @type NatCcnSwitch: :class:`Tencentcloud::Cfw.v20190904.models.NatCcnSwitchConfig`

        attr_accessor :NatCcnSwitch

        def initialize(natccnswitch=nil)
          @NatCcnSwitch = natccnswitch
        end

        def deserialize(params)
          unless params['NatCcnSwitch'].nil?
            @NatCcnSwitch = NatCcnSwitchConfig.new
            @NatCcnSwitch.deserialize(params['NatCcnSwitch'])
          end
        end
      end

      # OpenClusterNatFwSwitch返回参数结构体
      class OpenClusterNatFwSwitchResponse < TencentCloud::Common::AbstractModel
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

      # 查询过滤条件
      class OperatorFilter < TencentCloud::Common::AbstractModel
        # @param Name: 过滤字段
        # @type Name: String
        # @param Values: 匹配的值
        # @type Values: Array
        # @param OperatorType: 操作类型：
        # 1：等于 field = value
        # 2：大于 field > value
        # 3：小于 field < value
        # 4：大于等于 field >= value
        # 5：小于等于 field <= value
        # 6：不等于 field <> value
        # 7：IN field IN (value1, value2...)
        # 8：NOT IN field NOT IN (value1, value2...)
        # 9：模糊匹配 field LIKE value
        # 13：非模糊匹配 field NOT LIKE value
        # 14：按位与 field & value = value
        # 15：between and field between value1 and value2
        # @type OperatorType: Integer

        attr_accessor :Name, :Values, :OperatorType

        def initialize(name=nil, values=nil, operatortype=nil)
          @Name = name
          @Values = values
          @OperatorType = operatortype
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
          @OperatorType = params['OperatorType']
        end
      end

      # 概览封禁列表配额
      class OverviewBlockListQuota < TencentCloud::Common::AbstractModel
        # @param TotalCnt: <p>封禁列表总配额数量。</p>
        # @type TotalCnt: Integer
        # @param UsedCnt: <p>封禁列表已使用数量。</p>
        # @type UsedCnt: Integer
        # @param InUsedCnt: <p>入站方向已使用的封禁列表记录。</p>
        # @type InUsedCnt: Integer
        # @param OutUsedCnt: <p>出方向封禁列表已使用数量。</p>
        # @type OutUsedCnt: Integer

        attr_accessor :TotalCnt, :UsedCnt, :InUsedCnt, :OutUsedCnt

        def initialize(totalcnt=nil, usedcnt=nil, inusedcnt=nil, outusedcnt=nil)
          @TotalCnt = totalcnt
          @UsedCnt = usedcnt
          @InUsedCnt = inusedcnt
          @OutUsedCnt = outusedcnt
        end

        def deserialize(params)
          @TotalCnt = params['TotalCnt']
          @UsedCnt = params['UsedCnt']
          @InUsedCnt = params['InUsedCnt']
          @OutUsedCnt = params['OutUsedCnt']
        end
      end

      # 概览封禁列表配额详情
      class OverviewBlockListQuotaDetail < TencentCloud::Common::AbstractModel
        # @param TotalCnt: <p>封禁列表总配额数量。</p>
        # @type TotalCnt: Integer
        # @param UsedCnt: <p>封禁列表已使用数量。</p>
        # @type UsedCnt: Integer
        # @param RemainCnt: <p>封禁列表剩余配额数量。</p>
        # @type RemainCnt: Integer
        # @param BaseTotalCnt: <p>基础配额总数量。</p>
        # @type BaseTotalCnt: Integer
        # @param BaseUsedCnt: <p>基础配额已使用数量。</p>
        # @type BaseUsedCnt: Integer
        # @param BaseRemainCnt: <p>基础配额剩余数量。</p>
        # @type BaseRemainCnt: Integer
        # @param ExtensionTotalCnt: <p>扩容配额总数量。</p>
        # @type ExtensionTotalCnt: Integer
        # @param ExtensionUsedCnt: <p>扩容配额已使用数量。</p>
        # @type ExtensionUsedCnt: Integer
        # @param ExtensionRemainCnt: <p>扩容配额剩余数量。</p>
        # @type ExtensionRemainCnt: Integer

        attr_accessor :TotalCnt, :UsedCnt, :RemainCnt, :BaseTotalCnt, :BaseUsedCnt, :BaseRemainCnt, :ExtensionTotalCnt, :ExtensionUsedCnt, :ExtensionRemainCnt

        def initialize(totalcnt=nil, usedcnt=nil, remaincnt=nil, basetotalcnt=nil, baseusedcnt=nil, baseremaincnt=nil, extensiontotalcnt=nil, extensionusedcnt=nil, extensionremaincnt=nil)
          @TotalCnt = totalcnt
          @UsedCnt = usedcnt
          @RemainCnt = remaincnt
          @BaseTotalCnt = basetotalcnt
          @BaseUsedCnt = baseusedcnt
          @BaseRemainCnt = baseremaincnt
          @ExtensionTotalCnt = extensiontotalcnt
          @ExtensionUsedCnt = extensionusedcnt
          @ExtensionRemainCnt = extensionremaincnt
        end

        def deserialize(params)
          @TotalCnt = params['TotalCnt']
          @UsedCnt = params['UsedCnt']
          @RemainCnt = params['RemainCnt']
          @BaseTotalCnt = params['BaseTotalCnt']
          @BaseUsedCnt = params['BaseUsedCnt']
          @BaseRemainCnt = params['BaseRemainCnt']
          @ExtensionTotalCnt = params['ExtensionTotalCnt']
          @ExtensionUsedCnt = params['ExtensionUsedCnt']
          @ExtensionRemainCnt = params['ExtensionRemainCnt']
        end
      end

      # 概览通用规则配额详情
      class OverviewCommonRuleQuotaDetail < TencentCloud::Common::AbstractModel
        # @param AllowedNum: <p>允许使用的规则总数。</p>
        # @type AllowedNum: Integer
        # @param UsedNum: <p>已使用规则数量。</p>
        # @type UsedNum: Integer
        # @param RemainQuota: <p>剩余规则配额数量。</p>
        # @type RemainQuota: Integer
        # @param RemainExtensionNum: <p>剩余扩容规则数量。</p>
        # @type RemainExtensionNum: Integer
        # @param InTotal: <p>入方向规则总数。</p>
        # @type InTotal: Integer
        # @param InEnableNum: <p>入方向启用规则数。</p>
        # @type InEnableNum: Integer
        # @param OutTotal: <p>出方向规则总数。</p>
        # @type OutTotal: Integer
        # @param OutEnableNum: <p>出方向启用规则数。</p>
        # @type OutEnableNum: Integer

        attr_accessor :AllowedNum, :UsedNum, :RemainQuota, :RemainExtensionNum, :InTotal, :InEnableNum, :OutTotal, :OutEnableNum

        def initialize(allowednum=nil, usednum=nil, remainquota=nil, remainextensionnum=nil, intotal=nil, inenablenum=nil, outtotal=nil, outenablenum=nil)
          @AllowedNum = allowednum
          @UsedNum = usednum
          @RemainQuota = remainquota
          @RemainExtensionNum = remainextensionnum
          @InTotal = intotal
          @InEnableNum = inenablenum
          @OutTotal = outtotal
          @OutEnableNum = outenablenum
        end

        def deserialize(params)
          @AllowedNum = params['AllowedNum']
          @UsedNum = params['UsedNum']
          @RemainQuota = params['RemainQuota']
          @RemainExtensionNum = params['RemainExtensionNum']
          @InTotal = params['InTotal']
          @InEnableNum = params['InEnableNum']
          @OutTotal = params['OutTotal']
          @OutEnableNum = params['OutEnableNum']
        end
      end

      # 概览东西向带宽详情
      class OverviewEastWestDetail < TencentCloud::Common::AbstractModel
        # @param TotalMbps: <p>东西向总带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type TotalMbps: Integer
        # @param UsedBps: <p>当前已使用流量，单位为 bps。</p><p>单位：bps</p>
        # @type UsedBps: Integer
        # @param UsagePercent: <p>当前带宽使用率。</p><p>单位：%</p>
        # @type UsagePercent: Float
        # @param AllocatedBandwidthUsedMbps: <p>已分配并使用的带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type AllocatedBandwidthUsedMbps: Integer
        # @param CanUsedBandwidthMbps: <p>当前仍可使用带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type CanUsedBandwidthMbps: Integer
        # @param ClusterModeWidthMbps: <p>集群模式带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type ClusterModeWidthMbps: Integer
        # @param MasterSlaveModeWidthMbps: <p>主备模式带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type MasterSlaveModeWidthMbps: Integer
        # @param SameRegionFwInsId: <p>同地域防火墙实例 ID。</p>
        # @type SameRegionFwInsId: String
        # @param SameRegionFwInsName: <p>同地域防火墙实例名称。</p>
        # @type SameRegionFwInsName: String
        # @param SameRegionMaxFlowBps: <p>同地域防火墙实例峰值流量，单位为 bps。</p><p>单位：bps</p>
        # @type SameRegionMaxFlowBps: Integer
        # @param DiffRegionFwInsId: <p>跨地域防火墙实例 ID。</p>
        # @type DiffRegionFwInsId: String
        # @param DiffRegionFwInsName: <p>跨地域防火墙实例名称。</p>
        # @type DiffRegionFwInsName: String
        # @param DiffRegionMaxFlowBps: <p>跨地域防火墙实例峰值流量，单位为 bps。</p><p>单位：bps</p>
        # @type DiffRegionMaxFlowBps: Integer
        # @param FwGroupId: <p>防火墙实例组 ID。</p>
        # @type FwGroupId: String
        # @param FwGroupName: <p>防火墙实例组名称。</p>
        # @type FwGroupName: String
        # @param FwGroupMaxFlowBps: <p>防火墙实例组峰值流量，单位为 bps。</p><p>单位：bps</p>
        # @type FwGroupMaxFlowBps: Integer
        # @param FwInsId: <p>防火墙实例 ID。</p>
        # @type FwInsId: String
        # @param FwInsName: <p>防火墙实例名称。</p>
        # @type FwInsName: String
        # @param FwInsMaxFlowBps: <p>防火墙实例峰值流量，单位为 bps。</p><p>单位：bps</p>
        # @type FwInsMaxFlowBps: Integer
        # @param ClusterVpcMaxFlowBps: <p>集群 VPC 峰值流量，单位为 bps。</p><p>单位：bps</p>
        # @type ClusterVpcMaxFlowBps: Integer

        attr_accessor :TotalMbps, :UsedBps, :UsagePercent, :AllocatedBandwidthUsedMbps, :CanUsedBandwidthMbps, :ClusterModeWidthMbps, :MasterSlaveModeWidthMbps, :SameRegionFwInsId, :SameRegionFwInsName, :SameRegionMaxFlowBps, :DiffRegionFwInsId, :DiffRegionFwInsName, :DiffRegionMaxFlowBps, :FwGroupId, :FwGroupName, :FwGroupMaxFlowBps, :FwInsId, :FwInsName, :FwInsMaxFlowBps, :ClusterVpcMaxFlowBps

        def initialize(totalmbps=nil, usedbps=nil, usagepercent=nil, allocatedbandwidthusedmbps=nil, canusedbandwidthmbps=nil, clustermodewidthmbps=nil, masterslavemodewidthmbps=nil, sameregionfwinsid=nil, sameregionfwinsname=nil, sameregionmaxflowbps=nil, diffregionfwinsid=nil, diffregionfwinsname=nil, diffregionmaxflowbps=nil, fwgroupid=nil, fwgroupname=nil, fwgroupmaxflowbps=nil, fwinsid=nil, fwinsname=nil, fwinsmaxflowbps=nil, clustervpcmaxflowbps=nil)
          @TotalMbps = totalmbps
          @UsedBps = usedbps
          @UsagePercent = usagepercent
          @AllocatedBandwidthUsedMbps = allocatedbandwidthusedmbps
          @CanUsedBandwidthMbps = canusedbandwidthmbps
          @ClusterModeWidthMbps = clustermodewidthmbps
          @MasterSlaveModeWidthMbps = masterslavemodewidthmbps
          @SameRegionFwInsId = sameregionfwinsid
          @SameRegionFwInsName = sameregionfwinsname
          @SameRegionMaxFlowBps = sameregionmaxflowbps
          @DiffRegionFwInsId = diffregionfwinsid
          @DiffRegionFwInsName = diffregionfwinsname
          @DiffRegionMaxFlowBps = diffregionmaxflowbps
          @FwGroupId = fwgroupid
          @FwGroupName = fwgroupname
          @FwGroupMaxFlowBps = fwgroupmaxflowbps
          @FwInsId = fwinsid
          @FwInsName = fwinsname
          @FwInsMaxFlowBps = fwinsmaxflowbps
          @ClusterVpcMaxFlowBps = clustervpcmaxflowbps
        end

        def deserialize(params)
          @TotalMbps = params['TotalMbps']
          @UsedBps = params['UsedBps']
          @UsagePercent = params['UsagePercent']
          @AllocatedBandwidthUsedMbps = params['AllocatedBandwidthUsedMbps']
          @CanUsedBandwidthMbps = params['CanUsedBandwidthMbps']
          @ClusterModeWidthMbps = params['ClusterModeWidthMbps']
          @MasterSlaveModeWidthMbps = params['MasterSlaveModeWidthMbps']
          @SameRegionFwInsId = params['SameRegionFwInsId']
          @SameRegionFwInsName = params['SameRegionFwInsName']
          @SameRegionMaxFlowBps = params['SameRegionMaxFlowBps']
          @DiffRegionFwInsId = params['DiffRegionFwInsId']
          @DiffRegionFwInsName = params['DiffRegionFwInsName']
          @DiffRegionMaxFlowBps = params['DiffRegionMaxFlowBps']
          @FwGroupId = params['FwGroupId']
          @FwGroupName = params['FwGroupName']
          @FwGroupMaxFlowBps = params['FwGroupMaxFlowBps']
          @FwInsId = params['FwInsId']
          @FwInsName = params['FwInsName']
          @FwInsMaxFlowBps = params['FwInsMaxFlowBps']
          @ClusterVpcMaxFlowBps = params['ClusterVpcMaxFlowBps']
        end
      end

      # 概览日志存储详情
      class OverviewLogStorageDetail < TencentCloud::Common::AbstractModel
        # @param UsedBytes: <p>日志已使用存储容量，单位为 Byte。</p><p>单位：Byte</p>
        # @type UsedBytes: Integer
        # @param TotalBytes: <p>日志总存储容量，单位为 Byte。</p><p>单位：Byte</p>
        # @type TotalBytes: Integer
        # @param StorageDay: <p>日志保留天数。</p><p>单位：天</p>
        # @type StorageDay: Integer
        # @param NDRStorageDay: <p>NDR 日志保留天数。</p><p>单位：天</p>
        # @type NDRStorageDay: Integer
        # @param AclSize: <p>访问控制日志占用容量，单位为 Byte。</p><p>单位：Byte</p>
        # @type AclSize: Integer
        # @param IdsSize: <p>入侵检测日志占用容量，单位为 Byte。</p><p>单位：Byte</p>
        # @type IdsSize: Integer
        # @param NetFlowSize: <p>流量日志占用容量，单位为 Byte。</p><p>单位：Byte</p>
        # @type NetFlowSize: Integer
        # @param OperateSize: <p>操作日志占用容量，单位为 Byte。</p><p>单位：Byte</p>
        # @type OperateSize: Integer
        # @param NDRRiskSize: <p>NDR 风险日志占用容量，单位为 Byte。</p><p>单位：Byte</p>
        # @type NDRRiskSize: Integer
        # @param NDRNetFlowSize: <p>NDR 流量日志占用容量，单位为 Byte。</p><p>单位：Byte</p>
        # @type NDRNetFlowSize: Integer
        # @param PayMode: <p>日志存储计费模式标识。</p>
        # @type PayMode: Integer
        # @param ArrearsStopWriting: <p>是否因欠费停止写入日志的状态标识。</p>
        # @type ArrearsStopWriting: Integer

        attr_accessor :UsedBytes, :TotalBytes, :StorageDay, :NDRStorageDay, :AclSize, :IdsSize, :NetFlowSize, :OperateSize, :NDRRiskSize, :NDRNetFlowSize, :PayMode, :ArrearsStopWriting

        def initialize(usedbytes=nil, totalbytes=nil, storageday=nil, ndrstorageday=nil, aclsize=nil, idssize=nil, netflowsize=nil, operatesize=nil, ndrrisksize=nil, ndrnetflowsize=nil, paymode=nil, arrearsstopwriting=nil)
          @UsedBytes = usedbytes
          @TotalBytes = totalbytes
          @StorageDay = storageday
          @NDRStorageDay = ndrstorageday
          @AclSize = aclsize
          @IdsSize = idssize
          @NetFlowSize = netflowsize
          @OperateSize = operatesize
          @NDRRiskSize = ndrrisksize
          @NDRNetFlowSize = ndrnetflowsize
          @PayMode = paymode
          @ArrearsStopWriting = arrearsstopwriting
        end

        def deserialize(params)
          @UsedBytes = params['UsedBytes']
          @TotalBytes = params['TotalBytes']
          @StorageDay = params['StorageDay']
          @NDRStorageDay = params['NDRStorageDay']
          @AclSize = params['AclSize']
          @IdsSize = params['IdsSize']
          @NetFlowSize = params['NetFlowSize']
          @OperateSize = params['OperateSize']
          @NDRRiskSize = params['NDRRiskSize']
          @NDRNetFlowSize = params['NDRNetFlowSize']
          @PayMode = params['PayMode']
          @ArrearsStopWriting = params['ArrearsStopWriting']
        end
      end

      # 概览 NDR 带宽详情
      class OverviewNDRDetail < TencentCloud::Common::AbstractModel
        # @param Status: <p>NDR 能力或服务状态标识。</p>
        # @type Status: Integer
        # @param TotalMbps: <p>NDR 总带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type TotalMbps: Integer
        # @param InMaxBps: <p>入方向峰值流量，单位为 bps。</p><p>单位：bps</p>
        # @type InMaxBps: Integer
        # @param OutMaxBps: <p>出方向峰值流量，单位为 bps。</p><p>单位：bps</p>
        # @type OutMaxBps: Integer
        # @param MaxFlowBps: <p>总体峰值流量，单位为 bps。</p><p>单位：bps</p>
        # @type MaxFlowBps: Integer
        # @param FlowPercent: <p>当前流量使用率。</p><p>单位：%</p>
        # @type FlowPercent: Float

        attr_accessor :Status, :TotalMbps, :InMaxBps, :OutMaxBps, :MaxFlowBps, :FlowPercent

        def initialize(status=nil, totalmbps=nil, inmaxbps=nil, outmaxbps=nil, maxflowbps=nil, flowpercent=nil)
          @Status = status
          @TotalMbps = totalmbps
          @InMaxBps = inmaxbps
          @OutMaxBps = outmaxbps
          @MaxFlowBps = maxflowbps
          @FlowPercent = flowpercent
        end

        def deserialize(params)
          @Status = params['Status']
          @TotalMbps = params['TotalMbps']
          @InMaxBps = params['InMaxBps']
          @OutMaxBps = params['OutMaxBps']
          @MaxFlowBps = params['MaxFlowBps']
          @FlowPercent = params['FlowPercent']
        end
      end

      # 概览南北向带宽详情
      class OverviewNorthSouthDetail < TencentCloud::Common::AbstractModel
        # @param InternetBandwidthTotalMbps: <p>南北向互联网总带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type InternetBandwidthTotalMbps: Float
        # @param NetMaxFlowBps: <p>南北向网络峰值流量，单位为 bps。</p><p>单位：bps</p>
        # @type NetMaxFlowBps: Float
        # @param SerialBandwidthTotalMbps: <p>串行接入总带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type SerialBandwidthTotalMbps: Integer
        # @param NatBandwidthTotalMbps: <p>NAT 防火墙总带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type NatBandwidthTotalMbps: Integer
        # @param BypassOnlyBandwidthMbps: <p>仅旁路接入带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type BypassOnlyBandwidthMbps: Integer
        # @param UnusedBandwidthMbps: <p>未使用带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type UnusedBandwidthMbps: Integer
        # @param CanUsedBandwidthMbps: <p>当前仍可使用带宽，单位为 Mbps。</p><p>单位：Mbps</p>
        # @type CanUsedBandwidthMbps: Integer
        # @param MaxSerialRegion: <p>串行链路峰值流量最高的地域名称。</p>
        # @type MaxSerialRegion: String
        # @param SerialRegionInFlowMax: <p>峰值最高地域的入站流量峰值，单位为 bps。</p><p>单位：bps</p>
        # @type SerialRegionInFlowMax: Integer
        # @param SerialRegionOutFlowMax: <p>峰值最高地域的出方向最大流量，单位为 bps。</p><p>单位：bps</p>
        # @type SerialRegionOutFlowMax: Integer

        attr_accessor :InternetBandwidthTotalMbps, :NetMaxFlowBps, :SerialBandwidthTotalMbps, :NatBandwidthTotalMbps, :BypassOnlyBandwidthMbps, :UnusedBandwidthMbps, :CanUsedBandwidthMbps, :MaxSerialRegion, :SerialRegionInFlowMax, :SerialRegionOutFlowMax

        def initialize(internetbandwidthtotalmbps=nil, netmaxflowbps=nil, serialbandwidthtotalmbps=nil, natbandwidthtotalmbps=nil, bypassonlybandwidthmbps=nil, unusedbandwidthmbps=nil, canusedbandwidthmbps=nil, maxserialregion=nil, serialregioninflowmax=nil, serialregionoutflowmax=nil)
          @InternetBandwidthTotalMbps = internetbandwidthtotalmbps
          @NetMaxFlowBps = netmaxflowbps
          @SerialBandwidthTotalMbps = serialbandwidthtotalmbps
          @NatBandwidthTotalMbps = natbandwidthtotalmbps
          @BypassOnlyBandwidthMbps = bypassonlybandwidthmbps
          @UnusedBandwidthMbps = unusedbandwidthmbps
          @CanUsedBandwidthMbps = canusedbandwidthmbps
          @MaxSerialRegion = maxserialregion
          @SerialRegionInFlowMax = serialregioninflowmax
          @SerialRegionOutFlowMax = serialregionoutflowmax
        end

        def deserialize(params)
          @InternetBandwidthTotalMbps = params['InternetBandwidthTotalMbps']
          @NetMaxFlowBps = params['NetMaxFlowBps']
          @SerialBandwidthTotalMbps = params['SerialBandwidthTotalMbps']
          @NatBandwidthTotalMbps = params['NatBandwidthTotalMbps']
          @BypassOnlyBandwidthMbps = params['BypassOnlyBandwidthMbps']
          @UnusedBandwidthMbps = params['UnusedBandwidthMbps']
          @CanUsedBandwidthMbps = params['CanUsedBandwidthMbps']
          @MaxSerialRegion = params['MaxSerialRegion']
          @SerialRegionInFlowMax = params['SerialRegionInFlowMax']
          @SerialRegionOutFlowMax = params['SerialRegionOutFlowMax']
        end
      end

      # 概览资源与配额详情
      class OverviewQuotaDetail < TencentCloud::Common::AbstractModel
        # @param PublicIpUsed: <p>已使用公网 IP 数量。</p>
        # @type PublicIpUsed: Integer
        # @param PublicIpTotal: <p>公网 IP 总配额数量。</p>
        # @type PublicIpTotal: Integer
        # @param CommonInstanceTotal: <p>通用实例总配额数量。</p>
        # @type CommonInstanceTotal: Integer
        # @param CommonInstanceRemain: <p>通用实例剩余配额数量。</p>
        # @type CommonInstanceRemain: Integer
        # @param CommonInstanceUsed: <p>通用实例已使用数量。</p>
        # @type CommonInstanceUsed: Integer
        # @param AccessControlRuleUsed: <p>访问控制规则已使用数量。</p>
        # @type AccessControlRuleUsed: Integer
        # @param AccessControlRuleTotal: <p>访问控制规则总配额数量。</p>
        # @type AccessControlRuleTotal: Integer
        # @param SerialRegionUsed: <p>已使用串行地域数量。</p>
        # @type SerialRegionUsed: Integer
        # @param NatInstanceUsed: <p>已使用 NAT 防火墙实例数量。</p>
        # @type NatInstanceUsed: Integer
        # @param VpcInstanceUsed: <p>已使用 VPC 防火墙实例数量。</p>
        # @type VpcInstanceUsed: Integer
        # @param BorderRuleQuota: <p>边界规则配额详情。</p>
        # @type BorderRuleQuota: :class:`Tencentcloud::Cfw.v20190904.models.OverviewCommonRuleQuotaDetail`
        # @param NatRuleQuota: <p>NAT 规则配额详情。</p>
        # @type NatRuleQuota: :class:`Tencentcloud::Cfw.v20190904.models.OverviewCommonRuleQuotaDetail`
        # @param VpcRuleQuota: <p>VPC 规则配额详情。</p>
        # @type VpcRuleQuota: :class:`Tencentcloud::Cfw.v20190904.models.OverviewVpcRuleQuotaDetail`
        # @param BlockListQuota: <p>封禁列表配额统计信息。</p>
        # @type BlockListQuota: :class:`Tencentcloud::Cfw.v20190904.models.OverviewBlockListQuota`
        # @param BlockIpCount: <p>封禁 IP 总数量。</p>
        # @type BlockIpCount: Integer
        # @param BlockIpUsed: <p>已使用封禁 IP 数量。</p>
        # @type BlockIpUsed: Integer
        # @param BlockIpTotal: <p>封禁 IP 总配额数量。</p>
        # @type BlockIpTotal: Integer
        # @param BlockListQuotaDetail: <p>封禁列表基础包与扩容包配额详情。</p>
        # @type BlockListQuotaDetail: :class:`Tencentcloud::Cfw.v20190904.models.OverviewBlockListQuotaDetail`
        # @param SgRuleQuotaUsed: <p>安全组规则已使用数量。</p>
        # @type SgRuleQuotaUsed: Integer
        # @param SgRuleQuotaTotal: <p>安全组规则总配额数量。</p>
        # @type SgRuleQuotaTotal: Integer
        # @param TotalExtensionUsed: <p>总扩容资源已使用数量。</p>
        # @type TotalExtensionUsed: Integer
        # @param TotalExtensionNum: <p>总扩容资源配额数量。</p>
        # @type TotalExtensionNum: Integer
        # @param AddressTemplateUsed: <p>地址模板已使用数量。</p>
        # @type AddressTemplateUsed: Integer
        # @param AddressTemplateTotal: <p>地址模板总配额数量。</p>
        # @type AddressTemplateTotal: Integer
        # @param HoneyPotUsed: <p>蜜罐已使用数量。</p>
        # @type HoneyPotUsed: Integer
        # @param HoneyPotTotal: <p>蜜罐总配额数量。</p>
        # @type HoneyPotTotal: Integer

        attr_accessor :PublicIpUsed, :PublicIpTotal, :CommonInstanceTotal, :CommonInstanceRemain, :CommonInstanceUsed, :AccessControlRuleUsed, :AccessControlRuleTotal, :SerialRegionUsed, :NatInstanceUsed, :VpcInstanceUsed, :BorderRuleQuota, :NatRuleQuota, :VpcRuleQuota, :BlockListQuota, :BlockIpCount, :BlockIpUsed, :BlockIpTotal, :BlockListQuotaDetail, :SgRuleQuotaUsed, :SgRuleQuotaTotal, :TotalExtensionUsed, :TotalExtensionNum, :AddressTemplateUsed, :AddressTemplateTotal, :HoneyPotUsed, :HoneyPotTotal

        def initialize(publicipused=nil, publiciptotal=nil, commoninstancetotal=nil, commoninstanceremain=nil, commoninstanceused=nil, accesscontrolruleused=nil, accesscontrolruletotal=nil, serialregionused=nil, natinstanceused=nil, vpcinstanceused=nil, borderrulequota=nil, natrulequota=nil, vpcrulequota=nil, blocklistquota=nil, blockipcount=nil, blockipused=nil, blockiptotal=nil, blocklistquotadetail=nil, sgrulequotaused=nil, sgrulequotatotal=nil, totalextensionused=nil, totalextensionnum=nil, addresstemplateused=nil, addresstemplatetotal=nil, honeypotused=nil, honeypottotal=nil)
          @PublicIpUsed = publicipused
          @PublicIpTotal = publiciptotal
          @CommonInstanceTotal = commoninstancetotal
          @CommonInstanceRemain = commoninstanceremain
          @CommonInstanceUsed = commoninstanceused
          @AccessControlRuleUsed = accesscontrolruleused
          @AccessControlRuleTotal = accesscontrolruletotal
          @SerialRegionUsed = serialregionused
          @NatInstanceUsed = natinstanceused
          @VpcInstanceUsed = vpcinstanceused
          @BorderRuleQuota = borderrulequota
          @NatRuleQuota = natrulequota
          @VpcRuleQuota = vpcrulequota
          @BlockListQuota = blocklistquota
          @BlockIpCount = blockipcount
          @BlockIpUsed = blockipused
          @BlockIpTotal = blockiptotal
          @BlockListQuotaDetail = blocklistquotadetail
          @SgRuleQuotaUsed = sgrulequotaused
          @SgRuleQuotaTotal = sgrulequotatotal
          @TotalExtensionUsed = totalextensionused
          @TotalExtensionNum = totalextensionnum
          @AddressTemplateUsed = addresstemplateused
          @AddressTemplateTotal = addresstemplatetotal
          @HoneyPotUsed = honeypotused
          @HoneyPotTotal = honeypottotal
        end

        def deserialize(params)
          @PublicIpUsed = params['PublicIpUsed']
          @PublicIpTotal = params['PublicIpTotal']
          @CommonInstanceTotal = params['CommonInstanceTotal']
          @CommonInstanceRemain = params['CommonInstanceRemain']
          @CommonInstanceUsed = params['CommonInstanceUsed']
          @AccessControlRuleUsed = params['AccessControlRuleUsed']
          @AccessControlRuleTotal = params['AccessControlRuleTotal']
          @SerialRegionUsed = params['SerialRegionUsed']
          @NatInstanceUsed = params['NatInstanceUsed']
          @VpcInstanceUsed = params['VpcInstanceUsed']
          unless params['BorderRuleQuota'].nil?
            @BorderRuleQuota = OverviewCommonRuleQuotaDetail.new
            @BorderRuleQuota.deserialize(params['BorderRuleQuota'])
          end
          unless params['NatRuleQuota'].nil?
            @NatRuleQuota = OverviewCommonRuleQuotaDetail.new
            @NatRuleQuota.deserialize(params['NatRuleQuota'])
          end
          unless params['VpcRuleQuota'].nil?
            @VpcRuleQuota = OverviewVpcRuleQuotaDetail.new
            @VpcRuleQuota.deserialize(params['VpcRuleQuota'])
          end
          unless params['BlockListQuota'].nil?
            @BlockListQuota = OverviewBlockListQuota.new
            @BlockListQuota.deserialize(params['BlockListQuota'])
          end
          @BlockIpCount = params['BlockIpCount']
          @BlockIpUsed = params['BlockIpUsed']
          @BlockIpTotal = params['BlockIpTotal']
          unless params['BlockListQuotaDetail'].nil?
            @BlockListQuotaDetail = OverviewBlockListQuotaDetail.new
            @BlockListQuotaDetail.deserialize(params['BlockListQuotaDetail'])
          end
          @SgRuleQuotaUsed = params['SgRuleQuotaUsed']
          @SgRuleQuotaTotal = params['SgRuleQuotaTotal']
          @TotalExtensionUsed = params['TotalExtensionUsed']
          @TotalExtensionNum = params['TotalExtensionNum']
          @AddressTemplateUsed = params['AddressTemplateUsed']
          @AddressTemplateTotal = params['AddressTemplateTotal']
          @HoneyPotUsed = params['HoneyPotUsed']
          @HoneyPotTotal = params['HoneyPotTotal']
        end
      end

      # 资源与配额详情返回数据，包含详情字段和能力标识
      class OverviewResourceQuotaDataLite < TencentCloud::Common::AbstractModel
        # @param Detail: <p>资源与配额详情核心数据，包含南北向带宽、东西向带宽、NDR 带宽、资源配额和日志存储信息。</p>
        # @type Detail: :class:`Tencentcloud::Cfw.v20190904.models.OverviewResourceQuotaDetail`
        # @param VolumeUsageDetail: <p>纯按量计费使用情况</p>
        # @type VolumeUsageDetail: :class:`Tencentcloud::Cfw.v20190904.models.VolumeUsageDetail`

        attr_accessor :Detail, :VolumeUsageDetail

        def initialize(detail=nil, volumeusagedetail=nil)
          @Detail = detail
          @VolumeUsageDetail = volumeusagedetail
        end

        def deserialize(params)
          unless params['Detail'].nil?
            @Detail = OverviewResourceQuotaDetail.new
            @Detail.deserialize(params['Detail'])
          end
          unless params['VolumeUsageDetail'].nil?
            @VolumeUsageDetail = VolumeUsageDetail.new
            @VolumeUsageDetail.deserialize(params['VolumeUsageDetail'])
          end
        end
      end

      # 概览资源与配额详情字段
      class OverviewResourceQuotaDetail < TencentCloud::Common::AbstractModel
        # @param NorthSouthDetail: <p>南北向带宽与流量详情数据。</p>
        # @type NorthSouthDetail: :class:`Tencentcloud::Cfw.v20190904.models.OverviewNorthSouthDetail`
        # @param EastWestDetail: <p>东西向带宽与流量详情数据。</p>
        # @type EastWestDetail: :class:`Tencentcloud::Cfw.v20190904.models.OverviewEastWestDetail`
        # @param NDRDetail: <p>NDR 带宽与流量详情数据。</p>
        # @type NDRDetail: :class:`Tencentcloud::Cfw.v20190904.models.OverviewNDRDetail`
        # @param QuotaDetail: <p>账号下资源、实例、规则和扩容配额详情数据。</p>
        # @type QuotaDetail: :class:`Tencentcloud::Cfw.v20190904.models.OverviewQuotaDetail`
        # @param LogStorageDetail: <p>日志存储使用量、保留天数和各类日志容量详情数据。</p>
        # @type LogStorageDetail: :class:`Tencentcloud::Cfw.v20190904.models.OverviewLogStorageDetail`

        attr_accessor :NorthSouthDetail, :EastWestDetail, :NDRDetail, :QuotaDetail, :LogStorageDetail

        def initialize(northsouthdetail=nil, eastwestdetail=nil, ndrdetail=nil, quotadetail=nil, logstoragedetail=nil)
          @NorthSouthDetail = northsouthdetail
          @EastWestDetail = eastwestdetail
          @NDRDetail = ndrdetail
          @QuotaDetail = quotadetail
          @LogStorageDetail = logstoragedetail
        end

        def deserialize(params)
          unless params['NorthSouthDetail'].nil?
            @NorthSouthDetail = OverviewNorthSouthDetail.new
            @NorthSouthDetail.deserialize(params['NorthSouthDetail'])
          end
          unless params['EastWestDetail'].nil?
            @EastWestDetail = OverviewEastWestDetail.new
            @EastWestDetail.deserialize(params['EastWestDetail'])
          end
          unless params['NDRDetail'].nil?
            @NDRDetail = OverviewNDRDetail.new
            @NDRDetail.deserialize(params['NDRDetail'])
          end
          unless params['QuotaDetail'].nil?
            @QuotaDetail = OverviewQuotaDetail.new
            @QuotaDetail.deserialize(params['QuotaDetail'])
          end
          unless params['LogStorageDetail'].nil?
            @LogStorageDetail = OverviewLogStorageDetail.new
            @LogStorageDetail.deserialize(params['LogStorageDetail'])
          end
        end
      end

      # 概览 VPC 规则配额详情
      class OverviewVpcRuleQuotaDetail < TencentCloud::Common::AbstractModel
        # @param AllowedNum: <p>允许使用的规则总数。</p>
        # @type AllowedNum: Integer
        # @param UsedNum: <p>已使用规则数量。</p>
        # @type UsedNum: Integer
        # @param RemainQuota: <p>剩余规则配额数量。</p>
        # @type RemainQuota: Integer
        # @param RemainExtensionNum: <p>剩余扩容规则数量。</p>
        # @type RemainExtensionNum: Integer
        # @param GlobalRuleNum: <p>全局规则总数。</p>
        # @type GlobalRuleNum: Integer
        # @param GlobalEnableRuleNum: <p>当前已启用的全局规则条目。</p>
        # @type GlobalEnableRuleNum: Integer
        # @param EdgeRuleNum: <p>边界规则总数。</p>
        # @type EdgeRuleNum: Integer
        # @param EdgeEnableRuleNum: <p>边界启用规则数。</p>
        # @type EdgeEnableRuleNum: Integer
        # @param V4RuleTotal: <p>IPv4 规则总数。</p>
        # @type V4RuleTotal: Integer
        # @param V4EnableRuleTotal: <p>当前已启用的 IPv4 规则条目。</p>
        # @type V4EnableRuleTotal: Integer
        # @param V6RuleTotal: <p>IPv6 规则总数。</p>
        # @type V6RuleTotal: Integer
        # @param V6EnableRuleTotal: <p>当前已启用的 IPv6 规则条目。</p>
        # @type V6EnableRuleTotal: Integer
        # @param IsSwitchEnable: <p>VPC 防火墙开关状态标识。</p>
        # @type IsSwitchEnable: Integer

        attr_accessor :AllowedNum, :UsedNum, :RemainQuota, :RemainExtensionNum, :GlobalRuleNum, :GlobalEnableRuleNum, :EdgeRuleNum, :EdgeEnableRuleNum, :V4RuleTotal, :V4EnableRuleTotal, :V6RuleTotal, :V6EnableRuleTotal, :IsSwitchEnable

        def initialize(allowednum=nil, usednum=nil, remainquota=nil, remainextensionnum=nil, globalrulenum=nil, globalenablerulenum=nil, edgerulenum=nil, edgeenablerulenum=nil, v4ruletotal=nil, v4enableruletotal=nil, v6ruletotal=nil, v6enableruletotal=nil, isswitchenable=nil)
          @AllowedNum = allowednum
          @UsedNum = usednum
          @RemainQuota = remainquota
          @RemainExtensionNum = remainextensionnum
          @GlobalRuleNum = globalrulenum
          @GlobalEnableRuleNum = globalenablerulenum
          @EdgeRuleNum = edgerulenum
          @EdgeEnableRuleNum = edgeenablerulenum
          @V4RuleTotal = v4ruletotal
          @V4EnableRuleTotal = v4enableruletotal
          @V6RuleTotal = v6ruletotal
          @V6EnableRuleTotal = v6enableruletotal
          @IsSwitchEnable = isswitchenable
        end

        def deserialize(params)
          @AllowedNum = params['AllowedNum']
          @UsedNum = params['UsedNum']
          @RemainQuota = params['RemainQuota']
          @RemainExtensionNum = params['RemainExtensionNum']
          @GlobalRuleNum = params['GlobalRuleNum']
          @GlobalEnableRuleNum = params['GlobalEnableRuleNum']
          @EdgeRuleNum = params['EdgeRuleNum']
          @EdgeEnableRuleNum = params['EdgeEnableRuleNum']
          @V4RuleTotal = params['V4RuleTotal']
          @V4EnableRuleTotal = params['V4EnableRuleTotal']
          @V6RuleTotal = params['V6RuleTotal']
          @V6EnableRuleTotal = params['V6EnableRuleTotal']
          @IsSwitchEnable = params['IsSwitchEnable']
        end
      end

      # 策略路由预编排配额报告
      class PolicyRoutePreCheckReport < TencentCloud::Common::AbstractModel
        # @param NextHopCount: 本次编排生成的下一跳数量
        # @type NextHopCount: Integer
        # @param NextHopLimit: 下一跳上限
        # @type NextHopLimit: Integer
        # @param MatchRuleCount: 本次编排生成的匹配规则数
        # @type MatchRuleCount: Integer
        # @param MatchRuleLimit: 匹配规则上限
        # @type MatchRuleLimit: Integer
        # @param CloudExistingRuleCount: 云上已有匹配规则数（其他防火墙类型占用）
        # @type CloudExistingRuleCount: Integer
        # @param CloudExistingNextHopCount: 云上已有下一跳数（其他防火墙类型占用）
        # @type CloudExistingNextHopCount: Integer
        # @param AvailableRuleQuota: 可用匹配规则配额 = MatchRuleLimit - CloudExistingRuleCount - MatchRuleCount
        # @type AvailableRuleQuota: Integer
        # @param AvailableNextHopQuota: 可用下一跳配额 = NextHopLimit - CloudExistingNextHopCount - NextHopCount
        # @type AvailableNextHopQuota: Integer

        attr_accessor :NextHopCount, :NextHopLimit, :MatchRuleCount, :MatchRuleLimit, :CloudExistingRuleCount, :CloudExistingNextHopCount, :AvailableRuleQuota, :AvailableNextHopQuota

        def initialize(nexthopcount=nil, nexthoplimit=nil, matchrulecount=nil, matchrulelimit=nil, cloudexistingrulecount=nil, cloudexistingnexthopcount=nil, availablerulequota=nil, availablenexthopquota=nil)
          @NextHopCount = nexthopcount
          @NextHopLimit = nexthoplimit
          @MatchRuleCount = matchrulecount
          @MatchRuleLimit = matchrulelimit
          @CloudExistingRuleCount = cloudexistingrulecount
          @CloudExistingNextHopCount = cloudexistingnexthopcount
          @AvailableRuleQuota = availablerulequota
          @AvailableNextHopQuota = availablenexthopquota
        end

        def deserialize(params)
          @NextHopCount = params['NextHopCount']
          @NextHopLimit = params['NextHopLimit']
          @MatchRuleCount = params['MatchRuleCount']
          @MatchRuleLimit = params['MatchRuleLimit']
          @CloudExistingRuleCount = params['CloudExistingRuleCount']
          @CloudExistingNextHopCount = params['CloudExistingNextHopCount']
          @AvailableRuleQuota = params['AvailableRuleQuota']
          @AvailableNextHopQuota = params['AvailableNextHopQuota']
        end
      end

      # 引流地域CIDR配置
      class RegionCidrConfig < TencentCloud::Common::AbstractModel
        # @param Region: 引流地域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param CidrMode: CIDR模式：0-跳过，1-自动，2-自定义
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CidrMode: Integer
        # @param CustomCidr: 自定义CIDR（CidrMode=2时必填），其它时候为空字符串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomCidr: String

        attr_accessor :Region, :CidrMode, :CustomCidr

        def initialize(region=nil, cidrmode=nil, customcidr=nil)
          @Region = region
          @CidrMode = cidrmode
          @CustomCidr = customcidr
        end

        def deserialize(params)
          @Region = params['Region']
          @CidrMode = params['CidrMode']
          @CustomCidr = params['CustomCidr']
        end
      end

      # 地域的防火墙引流网络状态
      class RegionFwStatus < TencentCloud::Common::AbstractModel
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Status: <p>引流网络部署状态</p><ol><li>&quot;NotDeployed&quot;  防火墙集群未部署</li><li>&quot;Deployed&quot;        防火墙集群已部署，但未创建引流网络</li><li>&quot;DeployedCustomOnly&quot;  防火墙集群已部署，但内网段被全覆盖，无法自动选择引流网络，需自定义设置引流网段</li><li>&quot;Auto&quot;                防火墙集群已部署，并自动选择网段创建了引流网络</li><li>&quot;Custom&quot;            防火墙集群已部署，并根据用户自定义网段创建了引流网络</li></ol>
        # @type Status: String
        # @param Cidr: <p>引流网络的cidr，如果没有部署引流网络则为空</p>
        # @type Cidr: String

        attr_accessor :Region, :Status, :Cidr

        def initialize(region=nil, status=nil, cidr=nil)
          @Region = region
          @Status = status
          @Cidr = cidr
        end

        def deserialize(params)
          @Region = params['Region']
          @Status = params['Status']
          @Cidr = params['Cidr']
        end
      end

      # RemoveAcRule请求参数结构体
      class RemoveAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param RuleUuid: 规则的uuid，可通过查询规则列表获取
        # @type RuleUuid: Integer

        attr_accessor :RuleUuid

        def initialize(ruleuuid=nil)
          @RuleUuid = ruleuuid
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
        end
      end

      # RemoveAcRule返回参数结构体
      class RemoveAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuid: 删除成功后返回被删除策略的uuid
        # @type RuleUuid: Integer
        # @param ReturnCode: 0代表成功，-1代表失败
        # @type ReturnCode: Integer
        # @param ReturnMsg: success代表成功，failed代表失败
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuid, :ReturnCode, :ReturnMsg, :RequestId

        def initialize(ruleuuid=nil, returncode=nil, returnmsg=nil, requestid=nil)
          @RuleUuid = ruleuuid
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # RemoveAclRule请求参数结构体
      class RemoveAclRuleRequest < TencentCloud::Common::AbstractModel
        # @param RuleUuid: <p>必填的规则 ID 列表。具体规则 ID 通过 DescribeCfwRules 查询 RuleType=border 和目标 RuleUuid，并使用返回的 rules[].uuid。列表恰为 [-1] 时删除 Direction 指定方向下当前账号的全部可操作规则，风险极高；其它列表按 ID 删除匹配规则。空列表返回 InternalError，不删除规则。成功响应回显请求中的 ID 列表。</p>
        # @type RuleUuid: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param Direction: <p>规则方向，JSON 整数：1 表示入站，0 表示出站。</p><p>RuleUuid 恰为 [-1] 时，本字段决定全量删除的方向；RuleUuid 为具体 ID 列表时，仅按 ID 匹配，不使用 Direction 筛选。字段省略时取值为 -1，不会按出站处理。</p>
        # @type Direction: Integer

        attr_accessor :RuleUuid, :CfwAiAgentOperationSource, :Direction

        def initialize(ruleuuid=nil, cfwaiagentoperationsource=nil, direction=nil)
          @RuleUuid = ruleuuid
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @Direction = direction
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @Direction = params['Direction']
        end
      end

      # RemoveAclRule返回参数结构体
      class RemoveAclRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuid: 回显请求中的规则 ID 列表；全量删除返回 [-1]。
        # @type RuleUuid: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuid, :RequestId

        def initialize(ruleuuid=nil, requestid=nil)
          @RuleUuid = ruleuuid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @RequestId = params['RequestId']
        end
      end

      # RemoveEnterpriseSecurityGroupRule请求参数结构体
      class RemoveEnterpriseSecurityGroupRuleRequest < TencentCloud::Common::AbstractModel
        # @param RemoveType: <p>必填的删除类型，只使用 0 或 1。0 表示删除 RuleUuid 指定的单条规则；1 表示删除当前账号的全部可操作企业安全组规则，风险极高。</p>
        # @type RemoveType: Integer
        # @param RuleUuid: <p>必填的规则数值 ID。RemoveType=0 时，调用 DescribeCfwRules，传 RuleType=enterprise_sg、RuleId=&lt;数值 RuleUuid&gt;，并使用返回的 rules[].uuid；规则不存在时返回 ResourceNotFound。RemoveType=1 时传 0，删除当前账号的全部可操作企业安全组规则。成功响应回显请求中的 RuleUuid。</p>
        # @type RuleUuid: Integer
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String

        attr_accessor :RemoveType, :RuleUuid, :CfwAiAgentOperationSource

        def initialize(removetype=nil, ruleuuid=nil, cfwaiagentoperationsource=nil)
          @RemoveType = removetype
          @RuleUuid = ruleuuid
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
        end

        def deserialize(params)
          @RemoveType = params['RemoveType']
          @RuleUuid = params['RuleUuid']
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
        end
      end

      # RemoveEnterpriseSecurityGroupRule返回参数结构体
      class RemoveEnterpriseSecurityGroupRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuid: 回显请求中的 RuleUuid。
        # @type RuleUuid: Integer
        # @param Status: 处理状态：0 表示成功。
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuid, :Status, :RequestId

        def initialize(ruleuuid=nil, status=nil, requestid=nil)
          @RuleUuid = ruleuuid
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # RemoveNatAcRule请求参数结构体
      class RemoveNatAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param RuleUuid: <p>NAT 边界访问控制规则 ID 列表。具体规则 ID 通过 DescribeCfwRules 查询 RuleType=nat 和目标 RuleUuid，并使用返回的 rules[].uuid。数组仅含 -1 时删除 Direction 指定方向下当前账号的全部可操作规则，风险极高；其它数组按 ID 删除。至少匹配一条即成功；具体 ID 删除不按 Direction 筛选。成功响应回显请求中的 ID 列表。</p>
        # @type RuleUuid: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param Direction: <p>规则方向：1 表示入站，0 表示出站。仅 RuleUuid 恰好为 [-1] 时用于选择全删方向；按具体 ID 删除时可省略，Direction 不参与 ID 筛选。全删时必须使用 0 或 1。</p>
        # @type Direction: Integer

        attr_accessor :RuleUuid, :CfwAiAgentOperationSource, :Direction

        def initialize(ruleuuid=nil, cfwaiagentoperationsource=nil, direction=nil)
          @RuleUuid = ruleuuid
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @Direction = direction
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @Direction = params['Direction']
        end
      end

      # RemoveNatAcRule返回参数结构体
      class RemoveNatAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuid: 回显请求中的规则 ID 列表；全量删除返回 [-1]。
        # @type RuleUuid: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuid, :RequestId

        def initialize(ruleuuid=nil, requestid=nil)
          @RuleUuid = ruleuuid
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuid = params['RuleUuid']
          @RequestId = params['RequestId']
        end
      end

      # RemoveOfflineExportTask请求参数结构体
      class RemoveOfflineExportTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param KeepFile: 是否保留文件，1保留，非1删除
        # @type KeepFile: Integer

        attr_accessor :TaskId, :KeepFile

        def initialize(taskid=nil, keepfile=nil)
          @TaskId = taskid
          @KeepFile = keepfile
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @KeepFile = params['KeepFile']
        end
      end

      # RemoveOfflineExportTask返回参数结构体
      class RemoveOfflineExportTaskResponse < TencentCloud::Common::AbstractModel
        # @param ReturnCode: 返回状态码 0 成功 非0不成功
        # @type ReturnCode: Integer
        # @param ReturnMsg: 返回信息  success 成功 其他 不成功
        # @type ReturnMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReturnCode, :ReturnMsg, :RequestId

        def initialize(returncode=nil, returnmsg=nil, requestid=nil)
          @ReturnCode = returncode
          @ReturnMsg = returnmsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ReturnCode = params['ReturnCode']
          @ReturnMsg = params['ReturnMsg']
          @RequestId = params['RequestId']
        end
      end

      # RemoveVpcAcRule请求参数结构体
      class RemoveVpcAcRuleRequest < TencentCloud::Common::AbstractModel
        # @param RuleUuids: <p>待删除规则 ID 列表。具体规则 ID 通过 DescribeCfwRules 查询 RuleType=vpc 和目标 RuleUuid，并使用返回的 rules[].uuid。数组恰为 [-1] 时删除当前账号中 IpVersion 指定版本的全部可操作规则，风险极高；其它数组按 ID 批量删除。具体 ID 删除忽略 IpVersion；至少匹配一条即成功，全部未找到时返回 ResourceNotFound。成功响应回显请求中的 ID 列表。</p>
        # @type RuleUuids: Array
        # @param CfwAiAgentOperationSource: <p>AI操作来源</p><p>枚举值：</p><ul><li>console： 控制台来源值</li><li>wechat： 微信</li></ul>。
        # @type CfwAiAgentOperationSource: String
        # @param IpVersion: <p>IP 版本，仅 RuleUuids 恰为 [-1] 时生效：1 表示 IPv6，0、省略或其它整数表示 IPv4。按具体规则 ID 删除时忽略。</p>
        # @type IpVersion: Integer

        attr_accessor :RuleUuids, :CfwAiAgentOperationSource, :IpVersion

        def initialize(ruleuuids=nil, cfwaiagentoperationsource=nil, ipversion=nil)
          @RuleUuids = ruleuuids
          @CfwAiAgentOperationSource = cfwaiagentoperationsource
          @IpVersion = ipversion
        end

        def deserialize(params)
          @RuleUuids = params['RuleUuids']
          @CfwAiAgentOperationSource = params['CfwAiAgentOperationSource']
          @IpVersion = params['IpVersion']
        end
      end

      # RemoveVpcAcRule返回参数结构体
      class RemoveVpcAcRuleResponse < TencentCloud::Common::AbstractModel
        # @param RuleUuids: 回显请求中的规则 ID 列表；全量删除返回 [-1]。
        # @type RuleUuids: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RuleUuids, :RequestId

        def initialize(ruleuuids=nil, requestid=nil)
          @RuleUuids = ruleuuids
          @RequestId = requestid
        end

        def deserialize(params)
          @RuleUuids = params['RuleUuids']
          @RequestId = params['RequestId']
        end
      end

      # 规则顺序变更项，由原始id值变为新的id值。
      class RuleChangeItem < TencentCloud::Common::AbstractModel
        # @param OrderIndex: 原始sequence 值
        # @type OrderIndex: Integer
        # @param NewOrderIndex: 新的sequence 值
        # @type NewOrderIndex: Integer
        # @param IpVersion: Ip版本，0：IPv4，1：IPv6，默认为IPv4
        # @type IpVersion: Integer

        attr_accessor :OrderIndex, :NewOrderIndex, :IpVersion

        def initialize(orderindex=nil, neworderindex=nil, ipversion=nil)
          @OrderIndex = orderindex
          @NewOrderIndex = neworderindex
          @IpVersion = ipversion
        end

        def deserialize(params)
          @OrderIndex = params['OrderIndex']
          @NewOrderIndex = params['NewOrderIndex']
          @IpVersion = params['IpVersion']
        end
      end

      # 规则输入对象
      class RuleInfoData < TencentCloud::Common::AbstractModel
        # @param Detail: 描述
        # @type Detail: String
        # @param Direction: 方向，0：出站，1：入站
        # @type Direction: Integer
        # @param OrderIndex: 执行顺序
        # @type OrderIndex: Integer
        # @param Protocol: 协议
        # @type Protocol: String
        # @param SourceIp: 访问源
        # @type SourceIp: String
        # @param SourceType: 访问源类型，1是IP，3是域名，4是IP地址模板，5是域名地址模板
        # @type SourceType: Integer
        # @param Strategy: 策略, 0：观察，1：阻断，2：放行
        # @type Strategy: String
        # @param TargetIp: 访问目的
        # @type TargetIp: String
        # @param TargetType: 访问目的类型，1是IP，3是域名，4是IP地址模板，5是域名地址模板
        # @type TargetType: Integer
        # @param City: 城市Code
        # @type City: Integer
        # @param CityName: 城市名
        # @type CityName: String
        # @param CloudCode: 云厂商，支持多个，以逗号分隔， 1:腾讯云（仅中国香港及海外）,2:阿里云,3:亚马逊云,4:华为云,5:微软云
        # @type CloudCode: String
        # @param Country: 国家Code
        # @type Country: Integer
        # @param CountryName: 国家名
        # @type CountryName: String
        # @param Id: id值
        # @type Id: Integer
        # @param IsRegion: 是否为地域
        # @type IsRegion: Integer
        # @param LogId: 日志id，从告警处创建必传，其它为空
        # @type LogId: String
        # @param Port: 端口
        # @type Port: String
        # @param RegionIso: 国家二位iso代码或者省份缩写代码
        # @type RegionIso: String

        attr_accessor :Detail, :Direction, :OrderIndex, :Protocol, :SourceIp, :SourceType, :Strategy, :TargetIp, :TargetType, :City, :CityName, :CloudCode, :Country, :CountryName, :Id, :IsRegion, :LogId, :Port, :RegionIso

        def initialize(detail=nil, direction=nil, orderindex=nil, protocol=nil, sourceip=nil, sourcetype=nil, strategy=nil, targetip=nil, targettype=nil, city=nil, cityname=nil, cloudcode=nil, country=nil, countryname=nil, id=nil, isregion=nil, logid=nil, port=nil, regioniso=nil)
          @Detail = detail
          @Direction = direction
          @OrderIndex = orderindex
          @Protocol = protocol
          @SourceIp = sourceip
          @SourceType = sourcetype
          @Strategy = strategy
          @TargetIp = targetip
          @TargetType = targettype
          @City = city
          @CityName = cityname
          @CloudCode = cloudcode
          @Country = country
          @CountryName = countryname
          @Id = id
          @IsRegion = isregion
          @LogId = logid
          @Port = port
          @RegionIso = regioniso
        end

        def deserialize(params)
          @Detail = params['Detail']
          @Direction = params['Direction']
          @OrderIndex = params['OrderIndex']
          @Protocol = params['Protocol']
          @SourceIp = params['SourceIp']
          @SourceType = params['SourceType']
          @Strategy = params['Strategy']
          @TargetIp = params['TargetIp']
          @TargetType = params['TargetType']
          @City = params['City']
          @CityName = params['CityName']
          @CloudCode = params['CloudCode']
          @Country = params['Country']
          @CountryName = params['CountryName']
          @Id = params['Id']
          @IsRegion = params['IsRegion']
          @LogId = params['LogId']
          @Port = params['Port']
          @RegionIso = params['RegionIso']
        end
      end

      # 规则生效范围信息
      class RuleScopeInfo < TencentCloud::Common::AbstractModel
        # @param Scope: NAT边界防火墙：ALL，全局生效；ap-guangzhou，生效的地域；cfwnat-xxx，生效基于实例维度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Scope: String
        # @param ScopeDesc: 生效范围描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScopeDesc: String

        attr_accessor :Scope, :ScopeDesc

        def initialize(scope=nil, scopedesc=nil)
          @Scope = scope
          @ScopeDesc = scopedesc
        end

        def deserialize(params)
          @Scope = params['Scope']
          @ScopeDesc = params['ScopeDesc']
        end
      end

      # 新手引导扫描信息
      class ScanInfo < TencentCloud::Common::AbstractModel
        # @param ScanPercent: 进度
        # @type ScanPercent: Float
        # @param ScanResultInfo: 扫描结果信息
        # @type ScanResultInfo: :class:`Tencentcloud::Cfw.v20190904.models.ScanResultInfo`
        # @param ScanStatus: 扫描状态 0扫描中 1完成  2未勾选自动扫描
        # @type ScanStatus: Integer
        # @param ScanTime: 预计完成时间
        # @type ScanTime: String

        attr_accessor :ScanPercent, :ScanResultInfo, :ScanStatus, :ScanTime

        def initialize(scanpercent=nil, scanresultinfo=nil, scanstatus=nil, scantime=nil)
          @ScanPercent = scanpercent
          @ScanResultInfo = scanresultinfo
          @ScanStatus = scanstatus
          @ScanTime = scantime
        end

        def deserialize(params)
          @ScanPercent = params['ScanPercent']
          unless params['ScanResultInfo'].nil?
            @ScanResultInfo = ScanResultInfo.new
            @ScanResultInfo.deserialize(params['ScanResultInfo'])
          end
          @ScanStatus = params['ScanStatus']
          @ScanTime = params['ScanTime']
        end
      end

      # 新手引导扫描结果信息
      class ScanResultInfo < TencentCloud::Common::AbstractModel
        # @param BanStatus: 是否禁封端口
        # @type BanStatus: Boolean
        # @param IPNum: 防护ip数量
        # @type IPNum: Integer
        # @param IPStatus: 是否开启防护
        # @type IPStatus: Boolean
        # @param IdpStatus: 是否拦截攻击
        # @type IdpStatus: Boolean
        # @param LeakNum: 暴露漏洞数量
        # @type LeakNum: Integer
        # @param PortNum: 暴露端口数量
        # @type PortNum: Integer

        attr_accessor :BanStatus, :IPNum, :IPStatus, :IdpStatus, :LeakNum, :PortNum

        def initialize(banstatus=nil, ipnum=nil, ipstatus=nil, idpstatus=nil, leaknum=nil, portnum=nil)
          @BanStatus = banstatus
          @IPNum = ipnum
          @IPStatus = ipstatus
          @IdpStatus = idpstatus
          @LeakNum = leaknum
          @PortNum = portnum
        end

        def deserialize(params)
          @BanStatus = params['BanStatus']
          @IPNum = params['IPNum']
          @IPStatus = params['IPStatus']
          @IdpStatus = params['IdpStatus']
          @LeakNum = params['LeakNum']
          @PortNum = params['PortNum']
        end
      end

      # 多日志主题检索错误信息
      class SearchLogErrors < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicId: String
        # @param ErrorMsg: 错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMsg: String
        # @param ErrorCodeStr: 错误码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCodeStr: String

        attr_accessor :TopicId, :ErrorMsg, :ErrorCodeStr

        def initialize(topicid=nil, errormsg=nil, errorcodestr=nil)
          @TopicId = topicid
          @ErrorMsg = errormsg
          @ErrorCodeStr = errorcodestr
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @ErrorMsg = params['ErrorMsg']
          @ErrorCodeStr = params['ErrorCodeStr']
        end
      end

      # 多日志主题检索topic信息
      class SearchLogInfos < TencentCloud::Common::AbstractModel
        # @param Context: 透传本次接口返回的Context值，可获取后续更多日志，过期时间1小时
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Context: String
        # @param Period: 日志存储生命周期，单位：天
        # @type Period: Integer
        # @param TopicId: 日志主题ID
        # @type TopicId: String

        attr_accessor :Context, :Period, :TopicId

        def initialize(context=nil, period=nil, topicid=nil)
          @Context = context
          @Period = period
          @TopicId = topicid
        end

        def deserialize(params)
          @Context = params['Context']
          @Period = params['Period']
          @TopicId = params['TopicId']
        end
      end

      # SearchLog请求参数结构体
      class SearchLogRequest < TencentCloud::Common::AbstractModel
        # @param From: <p>要检索分析的日志的起始时间，Unix时间戳（毫秒）</p>
        # @type From: Integer
        # @param To: <p>要检索分析的日志的结束时间，Unix时间戳（毫秒）</p>
        # @type To: Integer
        # @param Query: <p>检索分析语句，最大长度为12KB<br>语句由 <a href="https://cloud.tencent.com/document/product/614/47044" target="_blank">[检索条件]</a> | <a href="https://cloud.tencent.com/document/product/614/44061" target="_blank">[SQL语句]</a>构成，无需对日志进行统计分析时，可省略其中的管道符<code> | </code>及SQL语句<br>使用*或空字符串可查询所有日志</p>
        # @type Query: String
        # @param SyntaxRule: <p>检索语法规则，默认值为0，推荐使用1 。</p><ul><li>0：Lucene语法</li><li>1：CQL语法（日志服务专用检索语法，控制台默认也使用该语法规则）。</li></ul><p>详细说明参见<a href="https://cloud.tencent.com/document/product/614/47044#RetrievesConditionalRules" target="_blank">检索条件语法规则</a></p>
        # @type SyntaxRule: Integer
        # @param TopicId: <ul><li>要检索分析的日志主题ID，仅能指定一个日志主题。</li><li>如需同时检索多个日志主题，请使用Topics参数。</li><li>TopicId 和 Topics 不能同时使用，在一次请求中有且只能选择一个。<br>各日志主题ID如下<br>访问控制-互联网边界 cfw_rule_acl<br>访问控制-NAT边界 cfw_rule_nat_acl<br>访问控制-VPC边界 cfw_rule_vpc_acl<br>访问控制-DNS开关 cfw_rule_dns_acl<br>入侵防御 cfw_rule_threatinfo<br>全流量检测与响应日志-流量分析 cfw_netflow_nta<br>全流量检测与响应日志-流量告警 cfw_rule_ndr_threatinfo<br>零信任运维-数据库登录 cfw_operate_db<br>零信任运维-服务器访问 operate_remote_om<br>零信任运维-Web服务访问 operate_web_access<br>零信任运维-行为审计 remoteom_commands<br>流量日志-互联网边界 cfw_netflow_border<br>流量日志-NAT边界 cfw_netflow_nat<br>流量日志-VPC边界 cfw_netflow_vpc<br>流量日志-DNS开关 cfw_netflow_dns<br>流量日志-内网流量 cfw_netflow_fl<br>操作日志 operate_log_all</li></ul>
        # @type TopicId: String
        # @param Topics: <ul><li>要检索分析的日志主题列表，最大支持50个日志主题。</li><li>检索单个日志主题时请使用TopicId。</li><li>TopicId 和 Topics 不能同时使用，在一次请求中有且只能选择一个。</li></ul>
        # @type Topics: Array
        # @param Sort: <p>原始日志是否按时间排序返回；可选值：asc(升序)、desc(降序)，默认为 desc<br>注意：</p><ul><li>仅当检索分析语句(Query)不包含SQL时有效</li><li>SQL结果排序方式参考<a href="https://cloud.tencent.com/document/product/614/58978" target="_blank">SQL ORDER BY语法</a></li></ul>
        # @type Sort: String
        # @param Limit: <p>表示单次查询返回的原始日志条数，默认为100，最大值为1000。<br>注意：</p><ul><li>仅当检索分析语句(Query)不包含SQL时有效</li><li>SQL结果条数指定方式参考<a href="https://cloud.tencent.com/document/product/614/58977" target="_blank">SQL LIMIT语法</a></li></ul><p>可通过两种方式获取后续更多日志：</p><ul><li>Context:透传上次接口返回的Context值，获取后续更多日志，总计最多可获取1万条原始日志</li><li>Offset:偏移量，表示从第几行开始返回原始日志，无日志条数限制</li></ul>
        # @type Limit: Integer
        # @param Offset: <p>查询原始日志的偏移量，表示从第几行开始返回原始日志，默认为0。<br>注意：</p><ul><li>仅当检索分析语句(Query)不包含SQL时有效</li><li>不能与Context参数同时使用</li><li>仅适用于单日志主题检索</li></ul>
        # @type Offset: Integer
        # @param Context: <p>透传上次接口返回的Context值，可获取后续更多日志，总计最多可获取1万条原始日志，过期时间1小时。<br>注意：</p><ul><li>透传该参数时，请勿修改除该参数外的其它参数</li><li>仅适用于单日志主题检索，检索多个日志主题时，请使用Topics中的Context</li><li>仅当检索分析语句(Query)不包含SQL时有效，SQL获取后续结果参考<a href="https://cloud.tencent.com/document/product/614/58977" target="_blank">SQL LIMIT语法</a></li></ul>
        # @type Context: String
        # @param SamplingRate: <p>执行统计分析（Query中包含SQL）时，是否对原始日志先进行采样，再进行统计分析。<br>0：自动采样;<br>0～1：按指定采样率采样，例如0.02;<br>1：不采样，即精确分析<br>默认值为1</p>
        # @type SamplingRate: Float
        # @param UseNewAnalysis: <p>为true代表使用新的检索结果返回方式，输出参数AnalysisRecords和Columns有效<br>为false时代表使用老的检索结果返回方式, 输出AnalysisResults和ColNames有效<br>两种返回方式在编码格式上有少量区别，建议使用true</p>
        # @type UseNewAnalysis: Boolean

        attr_accessor :From, :To, :Query, :SyntaxRule, :TopicId, :Topics, :Sort, :Limit, :Offset, :Context, :SamplingRate, :UseNewAnalysis

        def initialize(from=nil, to=nil, query=nil, syntaxrule=nil, topicid=nil, topics=nil, sort=nil, limit=nil, offset=nil, context=nil, samplingrate=nil, usenewanalysis=nil)
          @From = from
          @To = to
          @Query = query
          @SyntaxRule = syntaxrule
          @TopicId = topicid
          @Topics = topics
          @Sort = sort
          @Limit = limit
          @Offset = offset
          @Context = context
          @SamplingRate = samplingrate
          @UseNewAnalysis = usenewanalysis
        end

        def deserialize(params)
          @From = params['From']
          @To = params['To']
          @Query = params['Query']
          @SyntaxRule = params['SyntaxRule']
          @TopicId = params['TopicId']
          unless params['Topics'].nil?
            @Topics = []
            params['Topics'].each do |i|
              multitopicsearchinformation_tmp = MultiTopicSearchInformation.new
              multitopicsearchinformation_tmp.deserialize(i)
              @Topics << multitopicsearchinformation_tmp
            end
          end
          @Sort = params['Sort']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Context = params['Context']
          @SamplingRate = params['SamplingRate']
          @UseNewAnalysis = params['UseNewAnalysis']
        end
      end

      # SearchLog返回参数结构体
      class SearchLogResponse < TencentCloud::Common::AbstractModel
        # @param Context: <p>透传本次接口返回的Context值，可获取后续更多日志，过期时间1小时。<br>注意：</p><ul><li>仅适用于单日志主题检索，检索多个日志主题时，请使用Topics中的Context</li></ul>
        # @type Context: String
        # @param ListOver: <p>符合检索条件的日志是否已全部返回，如未全部返回可使用Context参数获取后续更多日志<br>注意：仅当检索分析语句(Query)不包含SQL时有效</p>
        # @type ListOver: Boolean
        # @param Analysis: <p>返回的是否为统计分析（即SQL）结果</p>
        # @type Analysis: Boolean
        # @param Results: <p>匹配检索条件的原始日志</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Results: Array
        # @param ColNames: <p>日志统计分析结果的列名<br>当UseNewAnalysis为false时生效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColNames: Array
        # @param AnalysisResults: <p>日志统计分析结果<br>当UseNewAnalysis为false时生效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisResults: Array
        # @param AnalysisRecords: <p>日志统计分析结果<br>当UseNewAnalysis为true时生效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisRecords: Array
        # @param Columns: <p>日志统计分析结果的列属性<br>当UseNewAnalysis为true时生效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Columns: Array
        # @param SamplingRate: <p>本次统计分析使用的采样率</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SamplingRate: Float
        # @param Topics: <p>使用多日志主题检索时，各个日志主题的基本信息，例如报错信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Topics: :class:`Tencentcloud::Cfw.v20190904.models.SearchLogTopics`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Context, :ListOver, :Analysis, :Results, :ColNames, :AnalysisResults, :AnalysisRecords, :Columns, :SamplingRate, :Topics, :RequestId

        def initialize(context=nil, listover=nil, analysis=nil, results=nil, colnames=nil, analysisresults=nil, analysisrecords=nil, columns=nil, samplingrate=nil, topics=nil, requestid=nil)
          @Context = context
          @ListOver = listover
          @Analysis = analysis
          @Results = results
          @ColNames = colnames
          @AnalysisResults = analysisresults
          @AnalysisRecords = analysisrecords
          @Columns = columns
          @SamplingRate = samplingrate
          @Topics = topics
          @RequestId = requestid
        end

        def deserialize(params)
          @Context = params['Context']
          @ListOver = params['ListOver']
          @Analysis = params['Analysis']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              loginfo_tmp = LogInfo.new
              loginfo_tmp.deserialize(i)
              @Results << loginfo_tmp
            end
          end
          @ColNames = params['ColNames']
          unless params['AnalysisResults'].nil?
            @AnalysisResults = []
            params['AnalysisResults'].each do |i|
              logitems_tmp = LogItems.new
              logitems_tmp.deserialize(i)
              @AnalysisResults << logitems_tmp
            end
          end
          @AnalysisRecords = params['AnalysisRecords']
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              column_tmp = Column.new
              column_tmp.deserialize(i)
              @Columns << column_tmp
            end
          end
          @SamplingRate = params['SamplingRate']
          unless params['Topics'].nil?
            @Topics = SearchLogTopics.new
            @Topics.deserialize(params['Topics'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 多主题检索返回信息
      class SearchLogTopics < TencentCloud::Common::AbstractModel
        # @param Errors: 多日志主题检索对应的错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Errors: Array
        # @param Infos: 多日志主题检索各日志主题信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Infos: Array

        attr_accessor :Errors, :Infos

        def initialize(errors=nil, infos=nil)
          @Errors = errors
          @Infos = infos
        end

        def deserialize(params)
          unless params['Errors'].nil?
            @Errors = []
            params['Errors'].each do |i|
              searchlogerrors_tmp = SearchLogErrors.new
              searchlogerrors_tmp.deserialize(i)
              @Errors << searchlogerrors_tmp
            end
          end
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              searchloginfos_tmp = SearchLogInfos.new
              searchloginfos_tmp.deserialize(i)
              @Infos << searchloginfos_tmp
            end
          end
        end
      end

      # 双向下发的企业安全组规则
      class SecurityGroupBothWayInfo < TencentCloud::Common::AbstractModel
        # @param Direction: 方向，0：出站，1：入站，默认1
        # @type Direction: Integer
        # @param OrderIndex: 执行顺序
        # @type OrderIndex: Integer
        # @param Port: 目的端口
        # @type Port: String
        # @param Protocol: 协议
        # @type Protocol: String
        # @param Region: 地域
        # @type Region: String
        # @param SourceId: 访问源
        # @type SourceId: String
        # @param SourceType: 访问源类型，默认为0，0: IP, 1: VPC, 2: SUBNET, 3: CVM, 4: CLB, 5: ENI, 6: CDB, 7: 参数模板, 100: 资产分组
        # @type SourceType: Integer
        # @param Strategy: 策略, 1：阻断，2：放行
        # @type Strategy: Integer
        # @param TargetId: 访问目的
        # @type TargetId: String
        # @param TargetType: 访问目的类型，默认为0，0: IP, 1: VPC, 2: SUBNET, 3: CVM, 4: CLB, 5: ENI, 6: CDB, 7: 参数模板, 100: 资产分组
        # @type TargetType: Integer
        # @param BothWay: 单/双向下发，0:单向下发，1：双向下发
        # @type BothWay: Integer
        # @param Cidr: 掩码地址，多个以英文逗号分隔
        # @type Cidr: String
        # @param Detail: 描述
        # @type Detail: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param IsNew: 是否是正常规则，0：正常，1：异常
        # @type IsNew: Integer
        # @param PrivateIp: 内网IP，多个以英文逗号分隔
        # @type PrivateIp: String
        # @param ProtocolPortType: 是否使用端口协议模板，0：否，1：是
        # @type ProtocolPortType: Integer
        # @param PublicIp: 公网IP，多个以英文逗号分隔
        # @type PublicIp: String
        # @param ServiceTemplateId: 端口协议类型参数模板id
        # @type ServiceTemplateId: String
        # @param Status: 是否开关开启，0：未开启，1：开启
        # @type Status: Integer
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param VpcId: 私有网络ID
        # @type VpcId: String

        attr_accessor :Direction, :OrderIndex, :Port, :Protocol, :Region, :SourceId, :SourceType, :Strategy, :TargetId, :TargetType, :BothWay, :Cidr, :Detail, :InstanceName, :IsNew, :PrivateIp, :ProtocolPortType, :PublicIp, :ServiceTemplateId, :Status, :SubnetId, :VpcId

        def initialize(direction=nil, orderindex=nil, port=nil, protocol=nil, region=nil, sourceid=nil, sourcetype=nil, strategy=nil, targetid=nil, targettype=nil, bothway=nil, cidr=nil, detail=nil, instancename=nil, isnew=nil, privateip=nil, protocolporttype=nil, publicip=nil, servicetemplateid=nil, status=nil, subnetid=nil, vpcid=nil)
          @Direction = direction
          @OrderIndex = orderindex
          @Port = port
          @Protocol = protocol
          @Region = region
          @SourceId = sourceid
          @SourceType = sourcetype
          @Strategy = strategy
          @TargetId = targetid
          @TargetType = targettype
          @BothWay = bothway
          @Cidr = cidr
          @Detail = detail
          @InstanceName = instancename
          @IsNew = isnew
          @PrivateIp = privateip
          @ProtocolPortType = protocolporttype
          @PublicIp = publicip
          @ServiceTemplateId = servicetemplateid
          @Status = status
          @SubnetId = subnetid
          @VpcId = vpcid
        end

        def deserialize(params)
          @Direction = params['Direction']
          @OrderIndex = params['OrderIndex']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @Region = params['Region']
          @SourceId = params['SourceId']
          @SourceType = params['SourceType']
          @Strategy = params['Strategy']
          @TargetId = params['TargetId']
          @TargetType = params['TargetType']
          @BothWay = params['BothWay']
          @Cidr = params['Cidr']
          @Detail = params['Detail']
          @InstanceName = params['InstanceName']
          @IsNew = params['IsNew']
          @PrivateIp = params['PrivateIp']
          @ProtocolPortType = params['ProtocolPortType']
          @PublicIp = params['PublicIp']
          @ServiceTemplateId = params['ServiceTemplateId']
          @Status = params['Status']
          @SubnetId = params['SubnetId']
          @VpcId = params['VpcId']
        end
      end

      # 安全组列表数据
      class SecurityGroupListData < TencentCloud::Common::AbstractModel
        # @param BothWay: 单/双向下发，0:单向下发，1：双向下发
        # @type BothWay: Integer
        # @param Detail: 描述
        # @type Detail: String
        # @param OrderIndex: 执行顺序
        # @type OrderIndex: Integer
        # @param Port: 目的端口
        # @type Port: String
        # @param Protocol: 协议
        # @type Protocol: String
        # @param SourceId: 访问源
        # @type SourceId: String
        # @param SourceType: 访问源类型，默认为0，1: VPC, 2: SUBNET, 3: CVM, 4: CLB, 5: ENI, 6: CDB, 7: 参数模板, 100: 资源组
        # @type SourceType: Integer
        # @param Strategy: 策略, 1：阻断，2：放行
        # @type Strategy: Integer
        # @param TargetId: 访问目的
        # @type TargetId: String
        # @param TargetType: 访问目的类型，默认为0，1: VPC, 2: SUBNET, 3: CVM, 4: CLB, 5: ENI, 6: CDB, 7: 参数模板, 100:资源组
        # @type TargetType: Integer
        # @param AssetGroupNameIn: 资产分组名称
        # @type AssetGroupNameIn: String
        # @param AssetGroupNameOut: 资产分组名称
        # @type AssetGroupNameOut: String
        # @param BothWayInfo: 生成双向下发规则
        # @type BothWayInfo: Array
        # @param Cidr: 掩码地址，多个以英文逗号分隔
        # @type Cidr: String
        # @param Direction: 方向，0：出站，1：入站，默认1
        # @type Direction: Integer
        # @param Id: 规则ID
        # @type Id: Integer
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param IsNew: 是否是正常规则，0：正常，1：异常
        # @type IsNew: Integer
        # @param ParameterName: 模板名称
        # @type ParameterName: String
        # @param PrivateIp: 内网IP，多个以英文逗号分隔
        # @type PrivateIp: String
        # @param ProtocolPortName: 端口协议类型参数模板名称
        # @type ProtocolPortName: String
        # @param ProtocolPortType: 是否使用端口协议模板，0：否，1：是
        # @type ProtocolPortType: Integer
        # @param PublicIp: 公网IP，多个以英文逗号分隔
        # @type PublicIp: String
        # @param Region: 地域
        # @type Region: String
        # @param ServiceTemplateId: 端口协议类型参数模板id
        # @type ServiceTemplateId: String
        # @param Status: 是否开关开启，0：未开启，1：开启
        # @type Status: Integer
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param Uuid: 安全组规则唯一标识 ID
        # @type Uuid: String
        # @param VpcId: 私有网络ID
        # @type VpcId: String

        attr_accessor :BothWay, :Detail, :OrderIndex, :Port, :Protocol, :SourceId, :SourceType, :Strategy, :TargetId, :TargetType, :AssetGroupNameIn, :AssetGroupNameOut, :BothWayInfo, :Cidr, :Direction, :Id, :InstanceName, :IsNew, :ParameterName, :PrivateIp, :ProtocolPortName, :ProtocolPortType, :PublicIp, :Region, :ServiceTemplateId, :Status, :SubnetId, :Uuid, :VpcId

        def initialize(bothway=nil, detail=nil, orderindex=nil, port=nil, protocol=nil, sourceid=nil, sourcetype=nil, strategy=nil, targetid=nil, targettype=nil, assetgroupnamein=nil, assetgroupnameout=nil, bothwayinfo=nil, cidr=nil, direction=nil, id=nil, instancename=nil, isnew=nil, parametername=nil, privateip=nil, protocolportname=nil, protocolporttype=nil, publicip=nil, region=nil, servicetemplateid=nil, status=nil, subnetid=nil, uuid=nil, vpcid=nil)
          @BothWay = bothway
          @Detail = detail
          @OrderIndex = orderindex
          @Port = port
          @Protocol = protocol
          @SourceId = sourceid
          @SourceType = sourcetype
          @Strategy = strategy
          @TargetId = targetid
          @TargetType = targettype
          @AssetGroupNameIn = assetgroupnamein
          @AssetGroupNameOut = assetgroupnameout
          @BothWayInfo = bothwayinfo
          @Cidr = cidr
          @Direction = direction
          @Id = id
          @InstanceName = instancename
          @IsNew = isnew
          @ParameterName = parametername
          @PrivateIp = privateip
          @ProtocolPortName = protocolportname
          @ProtocolPortType = protocolporttype
          @PublicIp = publicip
          @Region = region
          @ServiceTemplateId = servicetemplateid
          @Status = status
          @SubnetId = subnetid
          @Uuid = uuid
          @VpcId = vpcid
        end

        def deserialize(params)
          @BothWay = params['BothWay']
          @Detail = params['Detail']
          @OrderIndex = params['OrderIndex']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @SourceId = params['SourceId']
          @SourceType = params['SourceType']
          @Strategy = params['Strategy']
          @TargetId = params['TargetId']
          @TargetType = params['TargetType']
          @AssetGroupNameIn = params['AssetGroupNameIn']
          @AssetGroupNameOut = params['AssetGroupNameOut']
          unless params['BothWayInfo'].nil?
            @BothWayInfo = []
            params['BothWayInfo'].each do |i|
              securitygroupbothwayinfo_tmp = SecurityGroupBothWayInfo.new
              securitygroupbothwayinfo_tmp.deserialize(i)
              @BothWayInfo << securitygroupbothwayinfo_tmp
            end
          end
          @Cidr = params['Cidr']
          @Direction = params['Direction']
          @Id = params['Id']
          @InstanceName = params['InstanceName']
          @IsNew = params['IsNew']
          @ParameterName = params['ParameterName']
          @PrivateIp = params['PrivateIp']
          @ProtocolPortName = params['ProtocolPortName']
          @ProtocolPortType = params['ProtocolPortType']
          @PublicIp = params['PublicIp']
          @Region = params['Region']
          @ServiceTemplateId = params['ServiceTemplateId']
          @Status = params['Status']
          @SubnetId = params['SubnetId']
          @Uuid = params['Uuid']
          @VpcId = params['VpcId']
        end
      end

      # 企业安全组规则执行顺序修改对象
      class SecurityGroupOrderIndexData < TencentCloud::Common::AbstractModel
        # @param OrderIndex: 企业安全组规则当前执行顺序
        # @type OrderIndex: Integer
        # @param NewOrderIndex: 企业安全组规则更新目标执行顺序
        # @type NewOrderIndex: Integer

        attr_accessor :OrderIndex, :NewOrderIndex

        def initialize(orderindex=nil, neworderindex=nil)
          @OrderIndex = orderindex
          @NewOrderIndex = neworderindex
        end

        def deserialize(params)
          @OrderIndex = params['OrderIndex']
          @NewOrderIndex = params['NewOrderIndex']
        end
      end

      # 安全组地域配置
      class SecurityGroupRegion < TencentCloud::Common::AbstractModel
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param RegionId: <p>地域Id</p>
        # @type RegionId: String
        # @param RegionName: <p>地域中文</p>
        # @type RegionName: String

        attr_accessor :Region, :RegionId, :RegionName

        def initialize(region=nil, regionid=nil, regionname=nil)
          @Region = region
          @RegionId = regionid
          @RegionName = regionname
        end

        def deserialize(params)
          @Region = params['Region']
          @RegionId = params['RegionId']
          @RegionName = params['RegionName']
        end
      end

      # 企业安全组规则内容。新增和修改规则内容共用此结构；字段的校验、缺省、归一化及在两种操作中的处理行为见各字段说明。
      class SecurityGroupRule < TencentCloud::Common::AbstractModel
        # @param Description: 规则用途或使用场景的描述，不能为空，最多 100 个 Unicode 字符。
        # @type Description: String
        # @param DestContent: 访问目的内容，非空且最多 512 字节，格式由 DestType 决定：net 使用 IPv4 IP/CIDR，且不接受裸地址 0.0.0.0，表示全部 IPv4 地址时使用 0.0.0.0/0；template 使用通过 VPC DescribeAddressTemplates 或 DescribeAddressTemplateGroups 查询的广州地域（ap-guangzhou）地址模板 ID，即 AddressTemplateId（ipm-）或 AddressTemplateGroupId（ipmg-）；instance 使用 DescribeCfwAssets 返回的 assets[].instance_id；resourcegroup 使用 DescribeResourceGroupNew（QueryType=resource）返回的 GroupId；tag 根据 DescribeResourceGroupNew（QueryType=tag）返回的 GroupName 构造 {\"Key\":\"标签键\",\"Value\":\"标签值\"}；region 使用 DescribeSecurityGroupRegionList 返回的 Data[].Region；dnsparse 使用合法域名并按小写处理，同时受域名解析配额限制。
        # @type DestContent: String
        # @param DestType: 访问目的类型，不区分大小写：net 表示 IP/CIDR，template 表示地址模板，instance 表示资产实例，resourcegroup 表示资产分组，tag 表示资源标签，region 表示资产地域，dnsparse 表示 DNS 解析匹配。内容必须与类型匹配，并且对当前账号有效。
        # @type DestType: String
        # @param OrderIndex: 规则顺序的十进制整数字符串；-1 转换为 uint32 最大值。新增时 Type=0 或 1 会按 Data 数组顺序重新计算最终 Sequence；Type=2 使用首条规则的 OrderIndex 作为插入位置，超过当前最大 Sequence 时按末尾新增处理。修改规则内容时 -1 会被拒绝，超过当前最大 Sequence 的值归一化为当前最大 Sequence。
        # @type OrderIndex: String
        # @param RuleAction: 访问控制动作，不区分大小写：accept 表示放行，drop 表示拒绝，log 表示观察；isolateinaccept 表示放行访问隔离资产的白名单流量，isolateindrop 表示阻断访问隔离资产的其它流量，isolateoutaccept 表示放行隔离资产访问白名单目标，isolateoutdrop 表示阻断隔离资产访问其它目标。
        # @type RuleAction: String
        # @param SourceContent: 访问源内容，非空且最多 512 字节，格式由 SourceType 决定：net 使用 IPv4 IP/CIDR，且不接受裸地址 0.0.0.0，表示全部 IPv4 地址时使用 0.0.0.0/0；template 使用通过 VPC DescribeAddressTemplates 或 DescribeAddressTemplateGroups 查询的广州地域（ap-guangzhou）地址模板 ID，即 AddressTemplateId（ipm-）或 AddressTemplateGroupId（ipmg-）；instance 使用 DescribeCfwAssets 返回的 assets[].instance_id；resourcegroup 使用 DescribeResourceGroupNew（QueryType=resource）返回的 GroupId；tag 根据 DescribeResourceGroupNew（QueryType=tag）返回的 GroupName 构造 {\"Key\":\"标签键\",\"Value\":\"标签值\"}；region 使用 DescribeSecurityGroupRegionList 返回的 Data[].Region。
        # @type SourceContent: String
        # @param SourceType: 访问源类型，不区分大小写：net 表示 IP/CIDR，template 表示地址模板，instance 表示资产实例，resourcegroup 表示资产分组，tag 表示资源标签，region 表示资产地域。内容必须与类型匹配，并且对当前账号有效；dnsparse 作为 SourceType 时仅按普通字符串保存，不提供 DNS 解析匹配，请勿使用；DNS 解析匹配仅用于 DestType。
        # @type SourceType: String
        # @param Enable: 规则状态字符串，不区分大小写；true 表示启用，false 表示禁用，省略或空字符串在结构转换时按 true 解析。普通新增最终使用账号的新增规则默认状态；batch_import 和 batch_import_cover 新增保留 Data.Enable 的解析结果；修改规则内容时保留原规则状态，因此 Data.Enable 不改变该修改的启停结果。
        # @type Enable: String
        # @param Id: 规则 ID，使用十进制数字字符串。普通新增由系统分配；仅 IsUseId=1 的新增请求采用 Data.Id。修改规则内容时忽略 Data.Id，并保留 RuleUuid 指定的规则 ID。
        # @type Id: String
        # @param Port: 访问控制端口字符串，最多 200 字节。未使用服务模板时必填，可传 1..65535 的单端口、斜杠连接的端口范围、最多 15 个逗号分隔项，或 -1/-1 表示全部端口；Protocol 为 ANY 或 ICMP 时必须为 -1/-1。使用 ServiceTemplateId 时，Protocol 和 Port 可同时省略或留空；如填写非空值则必须为 Protocol=ANY、Port=-1/-1。
        # @type Port: String
        # @param Protocol: IPv4 企业安全组协议，使用区分大小写的大写值 ANY、TCP、UDP 或 ICMP；ANY 表示所有 IPv4 协议。未使用服务模板时必填，ANY 和 ICMP 必须搭配 Port=-1/-1；使用 ServiceTemplateId 时，Protocol 和 Port 可同时省略或留空，如填写非空值则必须为 Protocol=ANY、Port=-1/-1。ICMPv6 使用独立的 IPv6 企业安全组接口。
        # @type Protocol: String
        # @param Scope: 规则生效范围，使用大写 SG、LH、NONE 或无空格的逗号分隔组合；SG 表示安全组，LH 表示轻量应用服务器，NONE 表示未设置范围。新增时省略默认为 SG；修改规则内容时省略或使用 NONE 均保留原范围。组合项会去重。范围包含 LH 时，SourceType、DestType 均不能为 template，且不能使用 ServiceTemplateId。
        # @type Scope: String
        # @param ServiceTemplateId: 协议端口模板 ID，最多 50 字节。仅支持通过 VPC DescribeServiceTemplates 或 DescribeServiceTemplateGroups 查询的广州地域（ap-guangzhou）服务模板，即 ServiceTemplateId（ppm-）或 ServiceTemplateGroupId（ppmg-）。非空时 Protocol 和 Port 可同时省略或留空；如填写非空值则必须为 Protocol=ANY、Port=-1/-1。Scope 包含 LH 时不能使用服务模板。
        # @type ServiceTemplateId: String
        # @param Uid: 保留字段。新增和修改请求均忽略 Uid，无法通过该字段指定或保留规则标识，建议省略。
        # @type Uid: String

        attr_accessor :Description, :DestContent, :DestType, :OrderIndex, :RuleAction, :SourceContent, :SourceType, :Enable, :Id, :Port, :Protocol, :Scope, :ServiceTemplateId, :Uid

        def initialize(description=nil, destcontent=nil, desttype=nil, orderindex=nil, ruleaction=nil, sourcecontent=nil, sourcetype=nil, enable=nil, id=nil, port=nil, protocol=nil, scope=nil, servicetemplateid=nil, uid=nil)
          @Description = description
          @DestContent = destcontent
          @DestType = desttype
          @OrderIndex = orderindex
          @RuleAction = ruleaction
          @SourceContent = sourcecontent
          @SourceType = sourcetype
          @Enable = enable
          @Id = id
          @Port = port
          @Protocol = protocol
          @Scope = scope
          @ServiceTemplateId = servicetemplateid
          @Uid = uid
        end

        def deserialize(params)
          @Description = params['Description']
          @DestContent = params['DestContent']
          @DestType = params['DestType']
          @OrderIndex = params['OrderIndex']
          @RuleAction = params['RuleAction']
          @SourceContent = params['SourceContent']
          @SourceType = params['SourceType']
          @Enable = params['Enable']
          @Id = params['Id']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @Scope = params['Scope']
          @ServiceTemplateId = params['ServiceTemplateId']
          @Uid = params['Uid']
        end
      end

      # 企业安全组规则摘要。
      class SecurityGroupSimplifyRule < TencentCloud::Common::AbstractModel
        # @param Description: 规则描述。
        # @type Description: String
        # @param DestContent: 访问目的示例：
        # net：IP/CIDR(192.168.0.2)
        # template：参数模板(ipm-dyodhpby)
        # instance：资产实例(ins-123456)
        # resourcegroup：资产分组(/全部分组/分组1/子分组1)
        # tag：资源标签({"Key":"标签key值","Value":"标签Value值"})
        # region：地域(ap-guangzhou)
        # @type DestContent: String
        # @param Protocol: 写入规则的协议。普通 IPv4 规则返回 ANY、TCP、UDP 或 ICMP；使用服务模板时，Protocol 可省略或留空，此时返回空字符串；若仍显式填写 Protocol，则只接受 ANY 并返回 ANY。
        # @type Protocol: String
        # @param RuleUuid: 规则 ID。
        # @type RuleUuid: Integer
        # @param Scope: 写入后的规则生效范围；SG 表示安全组，LH 表示轻量应用服务器，组合范围以逗号分隔。
        # @type Scope: String
        # @param Sequence: 写入后的实际规则顺序。
        # @type Sequence: Integer
        # @param SourceContent: 访问源示例：
        # net：IP/CIDR(192.168.0.2)
        # template：参数模板(ipm-dyodhpby)
        # instance：资产实例(ins-123456)
        # resourcegroup：资产分组(/全部分组/分组1/子分组1)
        # tag：资源标签({"Key":"标签key值","Value":"标签Value值"})
        # region：地域(ap-guangzhou)
        # @type SourceContent: String

        attr_accessor :Description, :DestContent, :Protocol, :RuleUuid, :Scope, :Sequence, :SourceContent

        def initialize(description=nil, destcontent=nil, protocol=nil, ruleuuid=nil, scope=nil, sequence=nil, sourcecontent=nil)
          @Description = description
          @DestContent = destcontent
          @Protocol = protocol
          @RuleUuid = ruleuuid
          @Scope = scope
          @Sequence = sequence
          @SourceContent = sourcecontent
        end

        def deserialize(params)
          @Description = params['Description']
          @DestContent = params['DestContent']
          @Protocol = params['Protocol']
          @RuleUuid = params['RuleUuid']
          @Scope = params['Scope']
          @Sequence = params['Sequence']
          @SourceContent = params['SourceContent']
        end
      end

      # 执行顺序对象
      class SequenceData < TencentCloud::Common::AbstractModel
        # @param Id: 规则Id值
        # @type Id: Integer
        # @param OrderIndex: 修改前执行顺序
        # @type OrderIndex: Integer
        # @param NewOrderIndex: 修改后执行顺序
        # @type NewOrderIndex: Integer

        attr_accessor :Id, :OrderIndex, :NewOrderIndex

        def initialize(id=nil, orderindex=nil, neworderindex=nil)
          @Id = id
          @OrderIndex = orderindex
          @NewOrderIndex = neworderindex
        end

        def deserialize(params)
          @Id = params['Id']
          @OrderIndex = params['OrderIndex']
          @NewOrderIndex = params['NewOrderIndex']
        end
      end

      # 防火墙串行地域带宽分配情况
      class SerialRegionInfo < TencentCloud::Common::AbstractModel
        # @param Region: <p>地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param ElasticBandwidth: <p>弹性带宽上限，单位Mbps</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ElasticBandwidth: Integer
        # @param ElasticSwitch: <p>弹性开关</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ElasticSwitch: Integer
        # @param ElasticTrafficSwitch: <p>边界按流量弹性开关</p><p>取值范围：[0, 1]</p><p>默认值：0</p>
        # @type ElasticTrafficSwitch: Integer
        # @param InFlowMax: <p>七天入向峰值带宽，单位bps</p>
        # @type InFlowMax: Integer
        # @param OutFlowMax: <p>七天出向峰值带宽，单位bps</p>
        # @type OutFlowMax: Integer
        # @param Width: <p>分配带宽值 单位Mbps</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Width: Integer

        attr_accessor :Region, :ElasticBandwidth, :ElasticSwitch, :ElasticTrafficSwitch, :InFlowMax, :OutFlowMax, :Width

        def initialize(region=nil, elasticbandwidth=nil, elasticswitch=nil, elastictrafficswitch=nil, inflowmax=nil, outflowmax=nil, width=nil)
          @Region = region
          @ElasticBandwidth = elasticbandwidth
          @ElasticSwitch = elasticswitch
          @ElasticTrafficSwitch = elastictrafficswitch
          @InFlowMax = inflowmax
          @OutFlowMax = outflowmax
          @Width = width
        end

        def deserialize(params)
          @Region = params['Region']
          @ElasticBandwidth = params['ElasticBandwidth']
          @ElasticSwitch = params['ElasticSwitch']
          @ElasticTrafficSwitch = params['ElasticTrafficSwitch']
          @InFlowMax = params['InFlowMax']
          @OutFlowMax = params['OutFlowMax']
          @Width = params['Width']
        end
      end

      # SetNatFwDnatRule请求参数结构体
      class SetNatFwDnatRuleRequest < TencentCloud::Common::AbstractModel
        # @param Mode: 0：cfw新增模式，1：cfw接入模式。
        # @type Mode: Integer
        # @param OperationType: 操作类型，可选值：add，del，modify。
        # @type OperationType: String
        # @param CfwInstance: 防火墙实例id，该字段必须传递。
        # @type CfwInstance: String
        # @param AddOrDelDnatRules: 添加或删除操作的Dnat规则列表。
        # @type AddOrDelDnatRules: Array
        # @param OriginDnat: 修改操作的原始Dnat规则
        # @type OriginDnat: :class:`Tencentcloud::Cfw.v20190904.models.CfwNatDnatRule`
        # @param NewDnat: 修改操作的新的Dnat规则
        # @type NewDnat: :class:`Tencentcloud::Cfw.v20190904.models.CfwNatDnatRule`

        attr_accessor :Mode, :OperationType, :CfwInstance, :AddOrDelDnatRules, :OriginDnat, :NewDnat

        def initialize(mode=nil, operationtype=nil, cfwinstance=nil, addordeldnatrules=nil, origindnat=nil, newdnat=nil)
          @Mode = mode
          @OperationType = operationtype
          @CfwInstance = cfwinstance
          @AddOrDelDnatRules = addordeldnatrules
          @OriginDnat = origindnat
          @NewDnat = newdnat
        end

        def deserialize(params)
          @Mode = params['Mode']
          @OperationType = params['OperationType']
          @CfwInstance = params['CfwInstance']
          unless params['AddOrDelDnatRules'].nil?
            @AddOrDelDnatRules = []
            params['AddOrDelDnatRules'].each do |i|
              cfwnatdnatrule_tmp = CfwNatDnatRule.new
              cfwnatdnatrule_tmp.deserialize(i)
              @AddOrDelDnatRules << cfwnatdnatrule_tmp
            end
          end
          unless params['OriginDnat'].nil?
            @OriginDnat = CfwNatDnatRule.new
            @OriginDnat.deserialize(params['OriginDnat'])
          end
          unless params['NewDnat'].nil?
            @NewDnat = CfwNatDnatRule.new
            @NewDnat.deserialize(params['NewDnat'])
          end
        end
      end

      # SetNatFwDnatRule返回参数结构体
      class SetNatFwDnatRuleResponse < TencentCloud::Common::AbstractModel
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

      # SetNatFwEip请求参数结构体
      class SetNatFwEipRequest < TencentCloud::Common::AbstractModel
        # @param OperationType: <p>bind：绑定eip；unbind：解绑eip；newAdd：新增防火墙弹性公网ip</p>
        # @type OperationType: String
        # @param CfwInstance: <p>防火墙实例id</p>
        # @type CfwInstance: String
        # @param EipList: <p>当OperationType 为bind或unbind操作时，使用该字段。</p>
        # @type EipList: Array

        attr_accessor :OperationType, :CfwInstance, :EipList

        def initialize(operationtype=nil, cfwinstance=nil, eiplist=nil)
          @OperationType = operationtype
          @CfwInstance = cfwinstance
          @EipList = eiplist
        end

        def deserialize(params)
          @OperationType = params['OperationType']
          @CfwInstance = params['CfwInstance']
          @EipList = params['EipList']
        end
      end

      # SetNatFwEip返回参数结构体
      class SetNatFwEipResponse < TencentCloud::Common::AbstractModel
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

      # 企业安全组域名解析的IP统计
      class SgDnsParseCount < TencentCloud::Common::AbstractModel
        # @param ValidCount: 有效下发的IP个数，离散数据
        # @type ValidCount: Integer
        # @param InvalidCount: 未下发的IP个数，离散数据
        # @type InvalidCount: Integer

        attr_accessor :ValidCount, :InvalidCount

        def initialize(validcount=nil, invalidcount=nil)
          @ValidCount = validcount
          @InvalidCount = invalidcount
        end

        def deserialize(params)
          @ValidCount = params['ValidCount']
          @InvalidCount = params['InvalidCount']
        end
      end

      # StaticInfo 告警柱形图统计信息
      class StaticInfo < TencentCloud::Common::AbstractModel
        # @param Address: 地址
        # @type Address: String
        # @param InsID: 资产id
        # @type InsID: String
        # @param InsName: 资产名称
        # @type InsName: String
        # @param Ip: ip信息
        # @type Ip: String
        # @param Num: 数
        # @type Num: Integer
        # @param Port: 端口
        # @type Port: String

        attr_accessor :Address, :InsID, :InsName, :Ip, :Num, :Port

        def initialize(address=nil, insid=nil, insname=nil, ip=nil, num=nil, port=nil)
          @Address = address
          @InsID = insid
          @InsName = insname
          @Ip = ip
          @Num = num
          @Port = port
        end

        def deserialize(params)
          @Address = params['Address']
          @InsID = params['InsID']
          @InsName = params['InsName']
          @Ip = params['Ip']
          @Num = params['Num']
          @Port = params['Port']
        end
      end

      # StopSecurityGroupRuleDispatch请求参数结构体
      class StopSecurityGroupRuleDispatchRequest < TencentCloud::Common::AbstractModel
        # @param StopType: 值为1，中止全部
        # @type StopType: Integer

        attr_accessor :StopType

        def initialize(stoptype=nil)
          @StopType = stoptype
        end

        def deserialize(params)
          @StopType = params['StopType']
        end
      end

      # StopSecurityGroupRuleDispatch返回参数结构体
      class StopSecurityGroupRuleDispatchResponse < TencentCloud::Common::AbstractModel
        # @param Status: true代表成功，false代表错误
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

      # 日志存储统计柱形图
      class StorageHistogram < TencentCloud::Common::AbstractModel
        # @param AclSize: 访问控制日志存储量，单位B
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AclSize: Integer
        # @param IdsSize: 入侵防御日志存储量，单位B
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdsSize: Integer
        # @param NetFlowSize: 流量日志存储量，单位B
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NetFlowSize: Integer
        # @param OperateSize: 操作日志存储量，单位B
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperateSize: Integer
        # @param Time: 统计时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Time: String
        # @param NDRNetflowSize: NDR流量日志存储量，单位B
        # @type NDRNetflowSize: Integer
        # @param NDRRiskSize: NDR风险日志存储量，单位B
        # @type NDRRiskSize: Integer

        attr_accessor :AclSize, :IdsSize, :NetFlowSize, :OperateSize, :Time, :NDRNetflowSize, :NDRRiskSize

        def initialize(aclsize=nil, idssize=nil, netflowsize=nil, operatesize=nil, time=nil, ndrnetflowsize=nil, ndrrisksize=nil)
          @AclSize = aclsize
          @IdsSize = idssize
          @NetFlowSize = netflowsize
          @OperateSize = operatesize
          @Time = time
          @NDRNetflowSize = ndrnetflowsize
          @NDRRiskSize = ndrrisksize
        end

        def deserialize(params)
          @AclSize = params['AclSize']
          @IdsSize = params['IdsSize']
          @NetFlowSize = params['NetFlowSize']
          @OperateSize = params['OperateSize']
          @Time = params['Time']
          @NDRNetflowSize = params['NDRNetflowSize']
          @NDRRiskSize = params['NDRRiskSize']
        end
      end

      # 前端图表使用日志存储统计柱形图数据
      class StorageHistogramShow < TencentCloud::Common::AbstractModel
        # @param StorageType: 存储类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: Array
        # @param Dates: 日期
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Dates: Array
        # @param Data: 数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array

        attr_accessor :StorageType, :Dates, :Data

        def initialize(storagetype=nil, dates=nil, data=nil)
          @StorageType = storagetype
          @Dates = dates
          @Data = data
        end

        def deserialize(params)
          @StorageType = params['StorageType']
          @Dates = params['Dates']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              intarray_tmp = IntArray.new
              intarray_tmp.deserialize(i)
              @Data << intarray_tmp
            end
          end
        end
      end

      # 开关切换错误
      class SwitchError < TencentCloud::Common::AbstractModel
        # @param ErrIns: 开关唯一标识
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrIns: String
        # @param ErrMsg: 错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrMsg: String
        # @param ErrKey: 错误类型区分
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrKey: String
        # @param InsertTime: 错误时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InsertTime: String

        attr_accessor :ErrIns, :ErrMsg, :ErrKey, :InsertTime

        def initialize(errins=nil, errmsg=nil, errkey=nil, inserttime=nil)
          @ErrIns = errins
          @ErrMsg = errmsg
          @ErrKey = errkey
          @InsertTime = inserttime
        end

        def deserialize(params)
          @ErrIns = params['ErrIns']
          @ErrMsg = params['ErrMsg']
          @ErrKey = params['ErrKey']
          @InsertTime = params['InsertTime']
        end
      end

      # 开关开启错误码数据
      class SwitchFailInfo < TencentCloud::Common::AbstractModel
        # @param Id: 自增唯一ID
        # @type Id: Integer
        # @param Name: 开关名称
        # @type Name: String
        # @param Status: 防火墙开关变动状态，小于0
        # @type Status: Integer

        attr_accessor :Id, :Name, :Status

        def initialize(id=nil, name=nil, status=nil)
          @Id = id
          @Name = name
          @Status = status
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Status = params['Status']
        end
      end

      # 防火墙开关列表对象
      class SwitchListsData < TencentCloud::Common::AbstractModel
        # @param Area: 地域
        # @type Area: String
        # @param AssetType: 资产类型
        # @type AssetType: String
        # @param Id: id值
        # @type Id: Integer
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名
        # @type InstanceName: String
        # @param IntranetIp: 内网IP
        # @type IntranetIp: String
        # @param LastTime: 最近扫描时间
        # @type LastTime: String
        # @param PortTimes: 风险端口数
        # @type PortTimes: Integer
        # @param PublicIp: 公网IP
        # @type PublicIp: String
        # @param PublicIpType: 公网 IP 类型
        # @type PublicIpType: Integer
        # @param ScanMode: 扫描深度
        # @type ScanMode: String
        # @param ScanStatus: 扫描状态
        # @type ScanStatus: Integer
        # @param Switch: 防火墙开关
        # @type Switch: Integer

        attr_accessor :Area, :AssetType, :Id, :InstanceId, :InstanceName, :IntranetIp, :LastTime, :PortTimes, :PublicIp, :PublicIpType, :ScanMode, :ScanStatus, :Switch

        def initialize(area=nil, assettype=nil, id=nil, instanceid=nil, instancename=nil, intranetip=nil, lasttime=nil, porttimes=nil, publicip=nil, publiciptype=nil, scanmode=nil, scanstatus=nil, switch=nil)
          @Area = area
          @AssetType = assettype
          @Id = id
          @InstanceId = instanceid
          @InstanceName = instancename
          @IntranetIp = intranetip
          @LastTime = lasttime
          @PortTimes = porttimes
          @PublicIp = publicip
          @PublicIpType = publiciptype
          @ScanMode = scanmode
          @ScanStatus = scanstatus
          @Switch = switch
        end

        def deserialize(params)
          @Area = params['Area']
          @AssetType = params['AssetType']
          @Id = params['Id']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @IntranetIp = params['IntranetIp']
          @LastTime = params['LastTime']
          @PortTimes = params['PortTimes']
          @PublicIp = params['PublicIp']
          @PublicIpType = params['PublicIpType']
          @ScanMode = params['ScanMode']
          @ScanStatus = params['ScanStatus']
          @Switch = params['Switch']
        end
      end

      # SyncFwOperate请求参数结构体
      class SyncFwOperateRequest < TencentCloud::Common::AbstractModel
        # @param SyncType: <p>同步操作类型：Route，同步防火墙路由</p>
        # @type SyncType: String
        # @param FwType: <p>防火墙类型；nat,nat防火墙;ew,vpc间防火墙</p>
        # @type FwType: String

        attr_accessor :SyncType, :FwType

        def initialize(synctype=nil, fwtype=nil)
          @SyncType = synctype
          @FwType = fwtype
        end

        def deserialize(params)
          @SyncType = params['SyncType']
          @FwType = params['FwType']
        end
      end

      # SyncFwOperate返回参数结构体
      class SyncFwOperateResponse < TencentCloud::Common::AbstractModel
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

      # 告警中心概览数据
      class TLogInfo < TencentCloud::Common::AbstractModel
        # @param BanNum: 封禁列表
        # @type BanNum: Integer
        # @param BruteForceNum: 暴力破解
        # @type BruteForceNum: Integer
        # @param HandleNum: 待处置告警
        # @type HandleNum: Integer
        # @param NetworkNum: 网络探测
        # @type NetworkNum: Integer
        # @param OutNum: 失陷主机
        # @type OutNum: Integer
        # @param VulNum: 漏洞攻击
        # @type VulNum: Integer

        attr_accessor :BanNum, :BruteForceNum, :HandleNum, :NetworkNum, :OutNum, :VulNum

        def initialize(bannum=nil, bruteforcenum=nil, handlenum=nil, networknum=nil, outnum=nil, vulnum=nil)
          @BanNum = bannum
          @BruteForceNum = bruteforcenum
          @HandleNum = handlenum
          @NetworkNum = networknum
          @OutNum = outnum
          @VulNum = vulnum
        end

        def deserialize(params)
          @BanNum = params['BanNum']
          @BruteForceNum = params['BruteForceNum']
          @HandleNum = params['HandleNum']
          @NetworkNum = params['NetworkNum']
          @OutNum = params['OutNum']
          @VulNum = params['VulNum']
        end
      end

      # 标签信息
      class TagInfo < TencentCloud::Common::AbstractModel
        # @param TagKey: 目标key
        # @type TagKey: String
        # @param TagValue: 目标值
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

      # 地址模板列表数据
      class TemplateListInfo < TencentCloud::Common::AbstractModel
        # @param Uuid: <p>模板ID</p>
        # @type Uuid: String
        # @param Name: <p>模板名称</p>
        # @type Name: String
        # @param Detail: <p>描述</p>
        # @type Detail: String
        # @param IpString: <p>IP模板</p>
        # @type IpString: String
        # @param InsertTime: <p>插入时间</p>
        # @type InsertTime: String
        # @param UpdateTime: <p>修改时间</p>
        # @type UpdateTime: String
        # @param Type: <p>模板类型</p>
        # @type Type: Integer
        # @param RulesNum: <p>关联规则条数</p>
        # @type RulesNum: Integer
        # @param TemplateId: <p>模板Id</p>
        # @type TemplateId: String
        # @param ProtocolType: <p>协议端口模板，协议类型，4:4层协议，7:7层协议</p>
        # @type ProtocolType: String
        # @param IPNum: <p>模板包含地址数量</p>
        # @type IPNum: Integer
        # @param IpVersion: <p>IP版本,0,IPv4;1,IPv6</p>
        # @type IpVersion: Integer

        attr_accessor :Uuid, :Name, :Detail, :IpString, :InsertTime, :UpdateTime, :Type, :RulesNum, :TemplateId, :ProtocolType, :IPNum, :IpVersion

        def initialize(uuid=nil, name=nil, detail=nil, ipstring=nil, inserttime=nil, updatetime=nil, type=nil, rulesnum=nil, templateid=nil, protocoltype=nil, ipnum=nil, ipversion=nil)
          @Uuid = uuid
          @Name = name
          @Detail = detail
          @IpString = ipstring
          @InsertTime = inserttime
          @UpdateTime = updatetime
          @Type = type
          @RulesNum = rulesnum
          @TemplateId = templateid
          @ProtocolType = protocoltype
          @IPNum = ipnum
          @IpVersion = ipversion
        end

        def deserialize(params)
          @Uuid = params['Uuid']
          @Name = params['Name']
          @Detail = params['Detail']
          @IpString = params['IpString']
          @InsertTime = params['InsertTime']
          @UpdateTime = params['UpdateTime']
          @Type = params['Type']
          @RulesNum = params['RulesNum']
          @TemplateId = params['TemplateId']
          @ProtocolType = params['ProtocolType']
          @IPNum = params['IPNum']
          @IpVersion = params['IpVersion']
        end
      end

      # 未处置事件详情
      class UnHandleEvent < TencentCloud::Common::AbstractModel
        # @param BaseLineInSwitch: 1 打开 0 关闭
        # @type BaseLineInSwitch: Integer
        # @param BaseLineOutSwitch: 1 打开 0 关闭
        # @type BaseLineOutSwitch: Integer
        # @param BaseLineUser: 1 是  0否
        # @type BaseLineUser: Integer
        # @param EventTableListStruct: 伪攻击链类型
        # @type EventTableListStruct: Array
        # @param VpcFwCount: vpc间防火墙实例数量
        # @type VpcFwCount: Integer

        attr_accessor :BaseLineInSwitch, :BaseLineOutSwitch, :BaseLineUser, :EventTableListStruct, :VpcFwCount

        def initialize(baselineinswitch=nil, baselineoutswitch=nil, baselineuser=nil, eventtableliststruct=nil, vpcfwcount=nil)
          @BaseLineInSwitch = baselineinswitch
          @BaseLineOutSwitch = baselineoutswitch
          @BaseLineUser = baselineuser
          @EventTableListStruct = eventtableliststruct
          @VpcFwCount = vpcfwcount
        end

        def deserialize(params)
          @BaseLineInSwitch = params['BaseLineInSwitch']
          @BaseLineOutSwitch = params['BaseLineOutSwitch']
          @BaseLineUser = params['BaseLineUser']
          unless params['EventTableListStruct'].nil?
            @EventTableListStruct = []
            params['EventTableListStruct'].each do |i|
              unhandleeventdetail_tmp = UnHandleEventDetail.new
              unhandleeventdetail_tmp.deserialize(i)
              @EventTableListStruct << unhandleeventdetail_tmp
            end
          end
          @VpcFwCount = params['VpcFwCount']
        end
      end

      # 未处置事件信息汇总
      class UnHandleEventDetail < TencentCloud::Common::AbstractModel
        # @param EventName: 安全事件名称
        # @type EventName: String
        # @param Total: 未处置事件数量
        # @type Total: Integer

        attr_accessor :EventName, :Total

        def initialize(eventname=nil, total=nil)
          @EventName = eventname
          @Total = total
        end

        def deserialize(params)
          @EventName = params['EventName']
          @Total = params['Total']
        end
      end

      # UpdateCheckCcnNonDirectFlag请求参数结构体
      class UpdateCheckCcnNonDirectFlagRequest < TencentCloud::Common::AbstractModel
        # @param CcnId: <p>云联网实例ID，可通过云联网 DescribeCcns 接口查询获取，或在云联网控制台查看</p>
        # @type CcnId: String

        attr_accessor :CcnId

        def initialize(ccnid=nil)
          @CcnId = ccnid
        end

        def deserialize(params)
          @CcnId = params['CcnId']
        end
      end

      # UpdateCheckCcnNonDirectFlag返回参数结构体
      class UpdateCheckCcnNonDirectFlagResponse < TencentCloud::Common::AbstractModel
        # @param Message: <p>检测更新状态<br>&quot;Checked&quot;：重新检测完成<br>&quot;Checking&quot;: 正在重新检测中，请稍后刷新状态查看</p>
        # @type Message: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Message, :RequestId

        def initialize(message=nil, requestid=nil)
          @Message = message
          @RequestId = requestid
        end

        def deserialize(params)
          @Message = params['Message']
          @RequestId = params['RequestId']
        end
      end

      # UpdateClusterVpcFw请求参数结构体
      class UpdateClusterVpcFwRequest < TencentCloud::Common::AbstractModel
        # @param CcnSwitch: <p>ccn防火墙开关配置信息</p>
        # @type CcnSwitch: :class:`Tencentcloud::Cfw.v20190904.models.CcnSwitchInfo`

        attr_accessor :CcnSwitch

        def initialize(ccnswitch=nil)
          @CcnSwitch = ccnswitch
        end

        def deserialize(params)
          unless params['CcnSwitch'].nil?
            @CcnSwitch = CcnSwitchInfo.new
            @CcnSwitch.deserialize(params['CcnSwitch'])
          end
        end
      end

      # UpdateClusterVpcFw返回参数结构体
      class UpdateClusterVpcFwResponse < TencentCloud::Common::AbstractModel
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

      # 纯按量计费版本使用详情
      class VolumeUsageDetail < TencentCloud::Common::AbstractModel
        # @param PublicIpUsed: <p>防护IP数</p><p>默认值：0</p>
        # @type PublicIpUsed: Integer
        # @param InstanceUsed: <p>防护实例数</p><p>默认值：0</p>
        # @type InstanceUsed: Integer
        # @param StatDate: <p>统计日期</p>
        # @type StatDate: String
        # @param TodayTrafficGB: <p>处理流量</p>
        # @type TodayTrafficGB: Float
        # @param ProtectDays: <p>防护天数</p>
        # @type ProtectDays: Integer

        attr_accessor :PublicIpUsed, :InstanceUsed, :StatDate, :TodayTrafficGB, :ProtectDays

        def initialize(publicipused=nil, instanceused=nil, statdate=nil, todaytrafficgb=nil, protectdays=nil)
          @PublicIpUsed = publicipused
          @InstanceUsed = instanceused
          @StatDate = statdate
          @TodayTrafficGB = todaytrafficgb
          @ProtectDays = protectdays
        end

        def deserialize(params)
          @PublicIpUsed = params['PublicIpUsed']
          @InstanceUsed = params['InstanceUsed']
          @StatDate = params['StatDate']
          @TodayTrafficGB = params['TodayTrafficGB']
          @ProtectDays = params['ProtectDays']
        end
      end

      # nat防火墙 vpc dns 开关信息
      class VpcDnsInfo < TencentCloud::Common::AbstractModel
        # @param VpcId: vpc id
        # @type VpcId: String
        # @param VpcName: vpc 名称
        # @type VpcName: String
        # @param FwMode: nat 防火墙模式 0：新增模式， 1: 接入模式
        # @type FwMode: Integer
        # @param VpcIpv4Cidr: vpc ipv4网段范围 CIDR（Classless Inter-Domain Routing，无类域间路由选择）
        # @type VpcIpv4Cidr: String
        # @param DNSEip: 外网弹性ip，防火墙 dns解析地址
        # @type DNSEip: String
        # @param NatInsId: nat网关id
        # @type NatInsId: String
        # @param NatInsName: nat网关名称
        # @type NatInsName: String
        # @param SwitchStatus: 0：开关关闭 ， 1: 开关打开
        # @type SwitchStatus: Integer
        # @param ProtectedStatus: 0：未防护， 1: 已防护，2：忽略此字段
        # @type ProtectedStatus: Integer
        # @param SupportDNSFW: 是否支持DNS FW，0-不支持、1-支持
        # @type SupportDNSFW: Integer

        attr_accessor :VpcId, :VpcName, :FwMode, :VpcIpv4Cidr, :DNSEip, :NatInsId, :NatInsName, :SwitchStatus, :ProtectedStatus, :SupportDNSFW

        def initialize(vpcid=nil, vpcname=nil, fwmode=nil, vpcipv4cidr=nil, dnseip=nil, natinsid=nil, natinsname=nil, switchstatus=nil, protectedstatus=nil, supportdnsfw=nil)
          @VpcId = vpcid
          @VpcName = vpcname
          @FwMode = fwmode
          @VpcIpv4Cidr = vpcipv4cidr
          @DNSEip = dnseip
          @NatInsId = natinsid
          @NatInsName = natinsname
          @SwitchStatus = switchstatus
          @ProtectedStatus = protectedstatus
          @SupportDNSFW = supportdnsfw
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @VpcName = params['VpcName']
          @FwMode = params['FwMode']
          @VpcIpv4Cidr = params['VpcIpv4Cidr']
          @DNSEip = params['DNSEip']
          @NatInsId = params['NatInsId']
          @NatInsName = params['NatInsName']
          @SwitchStatus = params['SwitchStatus']
          @ProtectedStatus = params['ProtectedStatus']
          @SupportDNSFW = params['SupportDNSFW']
        end
      end

      # VPC防火墙实例的CVM信息
      class VpcFwCvmInsInfo < TencentCloud::Common::AbstractModel
        # @param FwInsId: VPC防火墙实例ID
        # @type FwInsId: String
        # @param BandWidth: 防火墙CVM带宽值，单位：Mbps
        # @type BandWidth: Integer
        # @param Region: CVM所在地域
        # @type Region: String
        # @param RegionDetail: CVM所在地域详情
        # @type RegionDetail: String
        # @param RegionZh: CVM所在地域中文
        # @type RegionZh: String
        # @param Zone: 实例主机所在可用区
        # @type Zone: String
        # @param ZoneBak: 实例备机所在可用区
        # @type ZoneBak: String
        # @param ZoneZh: 主机所在可用区
        # @type ZoneZh: String
        # @param ZoneZhBack: 备机所在可用区
        # @type ZoneZhBack: String

        attr_accessor :FwInsId, :BandWidth, :Region, :RegionDetail, :RegionZh, :Zone, :ZoneBak, :ZoneZh, :ZoneZhBack

        def initialize(fwinsid=nil, bandwidth=nil, region=nil, regiondetail=nil, regionzh=nil, zone=nil, zonebak=nil, zonezh=nil, zonezhback=nil)
          @FwInsId = fwinsid
          @BandWidth = bandwidth
          @Region = region
          @RegionDetail = regiondetail
          @RegionZh = regionzh
          @Zone = zone
          @ZoneBak = zonebak
          @ZoneZh = zonezh
          @ZoneZhBack = zonezhback
        end

        def deserialize(params)
          @FwInsId = params['FwInsId']
          @BandWidth = params['BandWidth']
          @Region = params['Region']
          @RegionDetail = params['RegionDetail']
          @RegionZh = params['RegionZh']
          @Zone = params['Zone']
          @ZoneBak = params['ZoneBak']
          @ZoneZh = params['ZoneZh']
          @ZoneZhBack = params['ZoneZhBack']
        end
      end

      # VPC防火墙(组)及防火墙实例详情信息
      class VpcFwGroupInfo < TencentCloud::Common::AbstractModel
        # @param CcnId: 云联网模式下，实例关联的云联网id
        # @type CcnId: String
        # @param CdcId: cdc专用集群场景时表示部署所属的cdc
        # @type CdcId: String
        # @param CdcName: cdc专用集群场景时表示cdc名称
        # @type CdcName: String
        # @param CrossUserMode: 跨租户模式 1管理员 2单边 0 非跨租户
        # @type CrossUserMode: String
        # @param FwGroupId: 防火墙(组)ID
        # @type FwGroupId: String
        # @param FwGroupName: 防火墙(组)名称
        # @type FwGroupName: String
        # @param FwInstanceLst: VPC防火墙实例卡片信息数组
        # @type FwInstanceLst: Array
        # @param FwSwitchNum: 防火墙组涉及到的开关个数
        # @type FwSwitchNum: Integer
        # @param FwVpcCidr: auto :自动选择
        # 如果为网段，则为用户自定义 192.168.0.0/20
        # @type FwVpcCidr: String
        # @param Mode: 模式 1：CCN云联网模式；0：私有网络模式 2: sase 模式 3：ccn 高级模式 4: 私有网络(跨租户单边模式)
        # @type Mode: Integer
        # @param NeedSwitchCcnOverlap: 云联网模式下，当前实例是否需要开启重叠路由开关，1：需要开启，0：不需要开启
        # @type NeedSwitchCcnOverlap: Integer
        # @param RegionLst: 防火墙(组)部署的地域
        # @type RegionLst: Array
        # @param Status: 防火墙(状态) 0：正常 1: 初始化或操作中
        # @type Status: Integer
        # @param SwitchMode: 防火墙实例的开关模式 1: 单点互通 2: 多点互通 3: 全互通 4: 自定义路由
        # @type SwitchMode: Integer

        attr_accessor :CcnId, :CdcId, :CdcName, :CrossUserMode, :FwGroupId, :FwGroupName, :FwInstanceLst, :FwSwitchNum, :FwVpcCidr, :Mode, :NeedSwitchCcnOverlap, :RegionLst, :Status, :SwitchMode

        def initialize(ccnid=nil, cdcid=nil, cdcname=nil, crossusermode=nil, fwgroupid=nil, fwgroupname=nil, fwinstancelst=nil, fwswitchnum=nil, fwvpccidr=nil, mode=nil, needswitchccnoverlap=nil, regionlst=nil, status=nil, switchmode=nil)
          @CcnId = ccnid
          @CdcId = cdcid
          @CdcName = cdcname
          @CrossUserMode = crossusermode
          @FwGroupId = fwgroupid
          @FwGroupName = fwgroupname
          @FwInstanceLst = fwinstancelst
          @FwSwitchNum = fwswitchnum
          @FwVpcCidr = fwvpccidr
          @Mode = mode
          @NeedSwitchCcnOverlap = needswitchccnoverlap
          @RegionLst = regionlst
          @Status = status
          @SwitchMode = switchmode
        end

        def deserialize(params)
          @CcnId = params['CcnId']
          @CdcId = params['CdcId']
          @CdcName = params['CdcName']
          @CrossUserMode = params['CrossUserMode']
          @FwGroupId = params['FwGroupId']
          @FwGroupName = params['FwGroupName']
          unless params['FwInstanceLst'].nil?
            @FwInstanceLst = []
            params['FwInstanceLst'].each do |i|
              vpcfwinstanceinfo_tmp = VpcFwInstanceInfo.new
              vpcfwinstanceinfo_tmp.deserialize(i)
              @FwInstanceLst << vpcfwinstanceinfo_tmp
            end
          end
          @FwSwitchNum = params['FwSwitchNum']
          @FwVpcCidr = params['FwVpcCidr']
          @Mode = params['Mode']
          @NeedSwitchCcnOverlap = params['NeedSwitchCcnOverlap']
          @RegionLst = params['RegionLst']
          @Status = params['Status']
          @SwitchMode = params['SwitchMode']
        end
      end

      # vpc 防火墙下单防火墙实例结构体
      class VpcFwInstance < TencentCloud::Common::AbstractModel
        # @param FwDeploy: 部署地域信息
        # @type FwDeploy: :class:`Tencentcloud::Cfw.v20190904.models.FwDeploy`
        # @param Name: 防火墙实例名称
        # @type Name: String
        # @param VpcIds: 私有网络模式下接入的VpcId列表（仅私有网络模式使用），可通过私有网络 DescribeVpcs 接口查询获取，或在私有网络控制台查看
        # @type VpcIds: Array
        # @param FwInsId: 防火墙实例ID (编辑场景传)
        # @type FwInsId: String

        attr_accessor :FwDeploy, :Name, :VpcIds, :FwInsId

        def initialize(fwdeploy=nil, name=nil, vpcids=nil, fwinsid=nil)
          @FwDeploy = fwdeploy
          @Name = name
          @VpcIds = vpcids
          @FwInsId = fwinsid
        end

        def deserialize(params)
          unless params['FwDeploy'].nil?
            @FwDeploy = FwDeploy.new
            @FwDeploy.deserialize(params['FwDeploy'])
          end
          @Name = params['Name']
          @VpcIds = params['VpcIds']
          @FwInsId = params['FwInsId']
        end
      end

      # VPC防火墙实例卡片信息
      class VpcFwInstanceInfo < TencentCloud::Common::AbstractModel
        # @param FwInsId: <p>VPC防火墙实例ID</p>
        # @type FwInsId: String
        # @param FwInsName: <p>VPC防火墙实例名称</p>
        # @type FwInsName: String
        # @param FwMode: <p>VPC防火墙实例模式 0: 旧VPC模式防火墙 1: CCN模式防火墙</p>
        # @type FwMode: Integer
        # @param FwSwitchNum: <p>VPC防火墙开关个数</p>
        # @type FwSwitchNum: Integer
        # @param JoinInsNum: <p>VPC防火墙接入网络实例个数</p>
        # @type JoinInsNum: Integer
        # @param Status: <p>VPC防火墙状态 0:正常 ， 1：创建中 2: 变更中</p>
        # @type Status: Integer
        # @param Time: <p>VPC防火墙创建时间</p>
        # @type Time: String
        # @param CcnId: <p>VPC 相关云联网ID列表，可通过云联网 DescribeCcns 接口查询获取，或在云联网控制台查看</p>
        # @type CcnId: Array
        # @param CcnName: <p>VPC 相关云联网名称列表</p>
        # @type CcnName: Array
        # @param ElasticBandwidth: <p>弹性带宽，单位Mbps</p>
        # @type ElasticBandwidth: Integer
        # @param ElasticSwitch: <p>弹性开关 1打开 0关闭</p>
        # @type ElasticSwitch: Integer
        # @param ElasticTrafficSwitch: <p>按流量弹性开关</p><p>取值范围：[0, 1]</p><p>默认值：0</p>
        # @type ElasticTrafficSwitch: Integer
        # @param EngineVersion: <p>实例引擎版本</p>
        # @type EngineVersion: String
        # @param FlowMax: <p>内网间峰值带宽 (单位 bps )</p>
        # @type FlowMax: Integer
        # @param FwCvmLst: <p>VPC防火墙CVM的列表</p>
        # @type FwCvmLst: Array
        # @param FwGateway: <p>防火墙网关信息</p>
        # @type FwGateway: Array
        # @param FwGroupId: <p>防火墙(组)ID</p>
        # @type FwGroupId: String
        # @param IsFirstAfterPay: <p>是否首次开通按量付费<br>1 是<br>0 不是</p>
        # @type IsFirstAfterPay: Integer
        # @param JoinInsIdLst: <p>接入的vpc列表</p>
        # @type JoinInsIdLst: Array
        # @param JoinInsLst: <p>VPC防火墙接入网络实例类型列表</p>
        # @type JoinInsLst: Array
        # @param PeerConnectionId: <p>VPC 相关对等连接ID列表，可通过私有网络 DescribeVpcPeeringConnections 接口查询获取，或在私有网络控制台对等连接页查看</p>
        # @type PeerConnectionId: Array
        # @param PeerConnectionName: <p>VPC 相关对等连接名称列表</p>
        # @type PeerConnectionName: Array
        # @param ReserveTime: <p>引擎预约升级时间</p>
        # @type ReserveTime: String
        # @param ReserveVersion: <p>预约引擎升级版本</p>
        # @type ReserveVersion: String
        # @param ReserveVersionState: <p>引擎预约升级版本状态</p>
        # @type ReserveVersionState: String
        # @param RuleMax: <p>最大规则数</p>
        # @type RuleMax: Integer
        # @param RuleUsed: <p>已使用规则数</p>
        # @type RuleUsed: Integer
        # @param TrafficMode: <p>引擎运行模式，Normal:正常, OnlyRoute:透明模式</p>
        # @type TrafficMode: String
        # @param UpdateEnable: <p>引擎是否可升级：0，不可升级；1，可升级</p>
        # @type UpdateEnable: Integer
        # @param UserVpcWidth: <p>用户VPC墙总带宽，单位：Mbps</p>
        # @type UserVpcWidth: Integer
        # @param Width: <p>防火墙实例带宽，单位：Mbps</p>
        # @type Width: Integer

        attr_accessor :FwInsId, :FwInsName, :FwMode, :FwSwitchNum, :JoinInsNum, :Status, :Time, :CcnId, :CcnName, :ElasticBandwidth, :ElasticSwitch, :ElasticTrafficSwitch, :EngineVersion, :FlowMax, :FwCvmLst, :FwGateway, :FwGroupId, :IsFirstAfterPay, :JoinInsIdLst, :JoinInsLst, :PeerConnectionId, :PeerConnectionName, :ReserveTime, :ReserveVersion, :ReserveVersionState, :RuleMax, :RuleUsed, :TrafficMode, :UpdateEnable, :UserVpcWidth, :Width

        def initialize(fwinsid=nil, fwinsname=nil, fwmode=nil, fwswitchnum=nil, joininsnum=nil, status=nil, time=nil, ccnid=nil, ccnname=nil, elasticbandwidth=nil, elasticswitch=nil, elastictrafficswitch=nil, engineversion=nil, flowmax=nil, fwcvmlst=nil, fwgateway=nil, fwgroupid=nil, isfirstafterpay=nil, joininsidlst=nil, joininslst=nil, peerconnectionid=nil, peerconnectionname=nil, reservetime=nil, reserveversion=nil, reserveversionstate=nil, rulemax=nil, ruleused=nil, trafficmode=nil, updateenable=nil, uservpcwidth=nil, width=nil)
          @FwInsId = fwinsid
          @FwInsName = fwinsname
          @FwMode = fwmode
          @FwSwitchNum = fwswitchnum
          @JoinInsNum = joininsnum
          @Status = status
          @Time = time
          @CcnId = ccnid
          @CcnName = ccnname
          @ElasticBandwidth = elasticbandwidth
          @ElasticSwitch = elasticswitch
          @ElasticTrafficSwitch = elastictrafficswitch
          @EngineVersion = engineversion
          @FlowMax = flowmax
          @FwCvmLst = fwcvmlst
          @FwGateway = fwgateway
          @FwGroupId = fwgroupid
          @IsFirstAfterPay = isfirstafterpay
          @JoinInsIdLst = joininsidlst
          @JoinInsLst = joininslst
          @PeerConnectionId = peerconnectionid
          @PeerConnectionName = peerconnectionname
          @ReserveTime = reservetime
          @ReserveVersion = reserveversion
          @ReserveVersionState = reserveversionstate
          @RuleMax = rulemax
          @RuleUsed = ruleused
          @TrafficMode = trafficmode
          @UpdateEnable = updateenable
          @UserVpcWidth = uservpcwidth
          @Width = width
        end

        def deserialize(params)
          @FwInsId = params['FwInsId']
          @FwInsName = params['FwInsName']
          @FwMode = params['FwMode']
          @FwSwitchNum = params['FwSwitchNum']
          @JoinInsNum = params['JoinInsNum']
          @Status = params['Status']
          @Time = params['Time']
          @CcnId = params['CcnId']
          @CcnName = params['CcnName']
          @ElasticBandwidth = params['ElasticBandwidth']
          @ElasticSwitch = params['ElasticSwitch']
          @ElasticTrafficSwitch = params['ElasticTrafficSwitch']
          @EngineVersion = params['EngineVersion']
          @FlowMax = params['FlowMax']
          unless params['FwCvmLst'].nil?
            @FwCvmLst = []
            params['FwCvmLst'].each do |i|
              vpcfwcvminsinfo_tmp = VpcFwCvmInsInfo.new
              vpcfwcvminsinfo_tmp.deserialize(i)
              @FwCvmLst << vpcfwcvminsinfo_tmp
            end
          end
          unless params['FwGateway'].nil?
            @FwGateway = []
            params['FwGateway'].each do |i|
              fwgateway_tmp = FwGateway.new
              fwgateway_tmp.deserialize(i)
              @FwGateway << fwgateway_tmp
            end
          end
          @FwGroupId = params['FwGroupId']
          @IsFirstAfterPay = params['IsFirstAfterPay']
          @JoinInsIdLst = params['JoinInsIdLst']
          unless params['JoinInsLst'].nil?
            @JoinInsLst = []
            params['JoinInsLst'].each do |i|
              vpcfwjoininstancetype_tmp = VpcFwJoinInstanceType.new
              vpcfwjoininstancetype_tmp.deserialize(i)
              @JoinInsLst << vpcfwjoininstancetype_tmp
            end
          end
          @PeerConnectionId = params['PeerConnectionId']
          @PeerConnectionName = params['PeerConnectionName']
          @ReserveTime = params['ReserveTime']
          @ReserveVersion = params['ReserveVersion']
          @ReserveVersionState = params['ReserveVersionState']
          @RuleMax = params['RuleMax']
          @RuleUsed = params['RuleUsed']
          @TrafficMode = params['TrafficMode']
          @UpdateEnable = params['UpdateEnable']
          @UserVpcWidth = params['UserVpcWidth']
          @Width = params['Width']
        end
      end

      # VPC防火墙实例信息
      class VpcFwInstanceShow < TencentCloud::Common::AbstractModel
        # @param FwInsId: VPC防火墙实例ID
        # @type FwInsId: String
        # @param FwInsName: VPC防火墙实例名称
        # @type FwInsName: String
        # @param FwInsRegion: 网络经过VPC防火墙CVM所在地域
        # @type FwInsRegion: String

        attr_accessor :FwInsId, :FwInsName, :FwInsRegion

        def initialize(fwinsid=nil, fwinsname=nil, fwinsregion=nil)
          @FwInsId = fwinsid
          @FwInsName = fwinsname
          @FwInsRegion = fwinsregion
        end

        def deserialize(params)
          @FwInsId = params['FwInsId']
          @FwInsName = params['FwInsName']
          @FwInsRegion = params['FwInsRegion']
        end
      end

      # VPC防火墙接入的网络实例类型及数量
      class VpcFwJoinInstanceType < TencentCloud::Common::AbstractModel
        # @param JoinType: 接入实例类型，VPC、DIRECTCONNECT、 VPNGW 等
        # @type JoinType: String
        # @param Num: 接入的对应网络实例类型的数量
        # @type Num: Integer

        attr_accessor :JoinType, :Num

        def initialize(jointype=nil, num=nil)
          @JoinType = jointype
          @Num = num
        end

        def deserialize(params)
          @JoinType = params['JoinType']
          @Num = params['Num']
        end
      end

      # VPC边界访问控制规则参数结构，供新增和修改共用。修改时整条替换，省略的可写字段不会继承旧值；查询展示字段在新增和修改请求中均忽略。
      class VpcRuleItem < TencentCloud::Common::AbstractModel
        # @param Description: 规则描述，不超过 100 个字符。新增时按请求值保存；修改时完整替换，不继承旧值。
        # @type Description: String
        # @param DestContent: 访问目的内容，由 DestType 决定格式和校验。net/ip 接受合法 IP 或 CIDR 的逗号分隔列表，最多 10 项；domain 接受合法域名的逗号分隔列表或单独的 *，最多 10 项，通配域名最多 5 级，段内通配域名还要求引擎支持对应能力；template 接受当前租户的地址模板标识并归一化为模板 UUID，IP 地址模板必须与 IpVersion 一致，域名地址模板按域名目的校验；dnsparse 接受单个非 IP 域名或当前租户的域名模板，可使用符合级数限制的 *. 前缀泛域名，但不接受单独的 * 或段内通配；domainiptwoverify 接受单个非 IP 精确域名或不含任何通配符的当前租户域名模板；instance 和 tag 必须在当前租户存在，其中 instance 必须具有 IpVersion 对应的私网地址；group 接受资源组标识。归一化后的目的内容超过 1023 字节时请求失败。
        # @type DestContent: String
        # @param DestType: 访问目的类型，不区分大小写。net、ip 均表示 IP/CIDR，template 表示地址模板，instance 表示资产实例，group 表示资产分组，tag 表示资源标签，domain 表示 FQDN 匹配，dnsparse 表示宽松匹配：Host/SNI 与域名匹配，或目的 IP 属于该域名当前 DNS 解析结果，满足任一条件即命中；domainiptwoverify 表示严格匹配：上述两个条件必须同时满足。url 虽可被通用类型映射识别，但 VPC 目的内容不支持。地址模板和部分域名模式要求当前 VPC 防火墙引擎支持对应能力；类型及模板实际类型共同决定 DestContent 和 Protocol 的校验。
        # @type DestType: String
        # @param EdgeId: 规则生效的 VPC 边范围，不区分大小写。ALL 表示全部 VPC 边，cfws- 前缀表示指定 VPC 边；其它格式无效。ALL 要求当前环境支持 VPC 全局规则。
        # @type EdgeId: String
        # @param Enable: 规则状态，不区分大小写：true 表示启用，false 表示禁用。省略或为空时使用账号默认状态；没有可用默认值时启用。
        # @type Enable: String
        # @param OrderIndex: 规则在相同 IpVersion 下的顺序。-1 表示追加到末尾；正序号表示在对应位置插入并顺延后续规则。0、其它负数及超范围值不应使用。批量新增按 Rules 顺序依次处理。
        # @type OrderIndex: Integer
        # @param Port: 访问端口。除 ICMP 和 ICMPV6 外，支持逗号分隔的正整数单端口或“起始/结束”范围，且起始值不大于结束值；-1/-1 表示全部端口。ICMP 和 ICMPV6 忽略该字段；FTP 仅支持单个正整数端口。
        # @type Port: String
        # @param Protocol: 协议名称，不区分大小写并归一化。ANY 表示不限定协议，不表示省略 Protocol。IP、instance、tag、group 及 IP 地址模板目的支持 TCP、UDP、ICMP、ICMPV6、ANY 和 FTP，其中 FTP 只接受单端口；domain 及域名地址模板目的支持 ANY、HTTP、HTTPS、HTTP/HTTPS、TLS/SSL、SMTP、SMTPS、SMTP/SMTPS 和 DNS，不支持 FTP，domain、tls、ssl 归一化为 TLS/SSL；dnsparse 和 domainiptwoverify 仅支持 TCP 或 UDP。template 按查询到的实际模板类型应用上述限制；填写 ParamTemplateId 时，组内每个协议端口项还会应用相同的目的类型限制。
        # @type Protocol: String
        # @param RuleAction: 流量通过云防火墙时的处理方式，不区分大小写。accept 表示放行，drop 表示拒绝，log 表示观察；isolateinaccept 表示放行访问隔离资产的白名单流量，isolateindrop 表示阻断访问隔离资产的其它流量，isolateoutaccept 表示放行隔离资产访问白名单目标，isolateoutdrop 表示阻断隔离资产访问其它目标；其它值返回参数错误。
        # @type RuleAction: String
        # @param SourceContent: 访问源内容，格式由 SourceType 决定：net/ip 使用最多 10 个逗号分隔的 IP 或 CIDR；template 使用当前账号且匹配 IpVersion 的 IP 地址模板 ID，不支持域名模板；instance、tag 必须属于当前账号，instance 须有对应 IpVersion 的私网地址；group 使用资源组 ID。
        # @type SourceContent: String
        # @param SourceType: 访问源类型，不区分大小写：net、ip 均表示 IP/CIDR，template 表示地址模板，instance 表示资产实例，tag 表示资源标签，group 表示资产分组。类型及模板实际类型决定 SourceContent 的格式；template 要求当前环境支持地址模板。
        # @type SourceType: String
        # @param BetaList: 规则关联的 beta 任务详情。请求中的该字段不参与新增或修改规则构造，主要用于查询返回。
        # @type BetaList: Array
        # @param CreateTime: 规则创建时间。请求中的该字段不参与新增或修改规则构造，主要用于查询返回。
        # @type CreateTime: String
        # @param Deleted: 规则删除标记，1 表示已删除，0 表示未删除。请求中的该字段不参与新增或修改规则构造，主要用于查询返回。
        # @type Deleted: Integer
        # @param DestValueType: 目的实际类型提示，例如区分 IP 地址模板和域名地址模板；新增和修改请求中忽略。
        # @type DestValueType: String
        # @param DetectedTimes: 规则命中次数。请求中的该字段不参与新增或修改规则构造，主要用于查询返回。
        # @type DetectedTimes: Integer
        # @param EdgeName: EdgeId 对应的 VPC 边名称。请求中的该字段不参与新增或修改规则构造，主要用于查询返回和操作记录展示。
        # @type EdgeName: String
        # @param FwGroupId: 规则生效的防火墙组或 CCN 范围，不区分大小写。支持 ALL、cfwg- 前缀和 ccn- 前缀；省略、为空或格式无效时按 ALL 处理。
        # @type FwGroupId: String
        # @param FwGroupName: 防火墙组或 CCN 名称。请求中的该字段不参与新增或修改规则构造，主要用于查询返回和操作记录展示。
        # @type FwGroupName: String
        # @param InternalUuid: 覆盖导入规则标识。仅 batch_import_cover 接受正整数值；其它新增方式和修改请求中忽略。
        # @type InternalUuid: Integer
        # @param Invalid: 查询结果中的规则有效性标记，0 表示有效，1 表示无效。请求中的该字段不参与新增或修改规则构造。
        # @type Invalid: Integer
        # @param IpVersion: IP 版本：0 表示 IPv4，1 表示 IPv6；省略或传入其它整数时按 IPv4 处理。instance 和 IP 地址模板须匹配该版本；直接填写的 net IP/CIDR 也应使用相同版本。
        # @type IpVersion: Integer
        # @param ParamTemplateId: 端口协议组 ID。省略或为空时使用 Protocol 和 Port；非空时必须是当前账号可用的端口协议组，组内协议端口须满足目的类型限制。Protocol 和非 ICMP/ICMPV6 的 Port 仍须使用有效格式。
        # @type ParamTemplateId: String
        # @param ParamTemplateName: 端口协议组名称。请求中的该字段不参与新增或修改规则构造，主要用于查询返回。
        # @type ParamTemplateName: String
        # @param RulePartition: 规则位置展示值：1 表示最前，2 表示中间，3 表示最后。新增和修改请求中忽略；仅位置为 2 的规则可修改。
        # @type RulePartition: Integer
        # @param SourceName: 访问源名称。请求中的该字段不参与新增或修改规则构造，主要用于查询返回和操作记录展示。
        # @type SourceName: String
        # @param TargetName: 访问目的名称。请求中的该字段不参与新增或修改规则构造，主要用于查询返回和操作记录展示。
        # @type TargetName: String
        # @param UpdateTime: 规则最近更新时间。请求中的该字段不参与新增或修改规则构造，主要用于查询返回。
        # @type UpdateTime: String
        # @param Uuid: 规则 ID。修改时必须提供当前账号已有且可修改的正整数 Uuid，并完整替换该规则。普通新增、insert_rule 和 batch_import 忽略该字段；batch_import_cover 可使用正整数 ID，非正数值由系统分配。
        # @type Uuid: Integer

        attr_accessor :Description, :DestContent, :DestType, :EdgeId, :Enable, :OrderIndex, :Port, :Protocol, :RuleAction, :SourceContent, :SourceType, :BetaList, :CreateTime, :Deleted, :DestValueType, :DetectedTimes, :EdgeName, :FwGroupId, :FwGroupName, :InternalUuid, :Invalid, :IpVersion, :ParamTemplateId, :ParamTemplateName, :RulePartition, :SourceName, :TargetName, :UpdateTime, :Uuid

        def initialize(description=nil, destcontent=nil, desttype=nil, edgeid=nil, enable=nil, orderindex=nil, port=nil, protocol=nil, ruleaction=nil, sourcecontent=nil, sourcetype=nil, betalist=nil, createtime=nil, deleted=nil, destvaluetype=nil, detectedtimes=nil, edgename=nil, fwgroupid=nil, fwgroupname=nil, internaluuid=nil, invalid=nil, ipversion=nil, paramtemplateid=nil, paramtemplatename=nil, rulepartition=nil, sourcename=nil, targetname=nil, updatetime=nil, uuid=nil)
          @Description = description
          @DestContent = destcontent
          @DestType = desttype
          @EdgeId = edgeid
          @Enable = enable
          @OrderIndex = orderindex
          @Port = port
          @Protocol = protocol
          @RuleAction = ruleaction
          @SourceContent = sourcecontent
          @SourceType = sourcetype
          @BetaList = betalist
          @CreateTime = createtime
          @Deleted = deleted
          @DestValueType = destvaluetype
          @DetectedTimes = detectedtimes
          @EdgeName = edgename
          @FwGroupId = fwgroupid
          @FwGroupName = fwgroupname
          @InternalUuid = internaluuid
          @Invalid = invalid
          @IpVersion = ipversion
          @ParamTemplateId = paramtemplateid
          @ParamTemplateName = paramtemplatename
          @RulePartition = rulepartition
          @SourceName = sourcename
          @TargetName = targetname
          @UpdateTime = updatetime
          @Uuid = uuid
        end

        def deserialize(params)
          @Description = params['Description']
          @DestContent = params['DestContent']
          @DestType = params['DestType']
          @EdgeId = params['EdgeId']
          @Enable = params['Enable']
          @OrderIndex = params['OrderIndex']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @RuleAction = params['RuleAction']
          @SourceContent = params['SourceContent']
          @SourceType = params['SourceType']
          unless params['BetaList'].nil?
            @BetaList = []
            params['BetaList'].each do |i|
              betainfobyacl_tmp = BetaInfoByACL.new
              betainfobyacl_tmp.deserialize(i)
              @BetaList << betainfobyacl_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @Deleted = params['Deleted']
          @DestValueType = params['DestValueType']
          @DetectedTimes = params['DetectedTimes']
          @EdgeName = params['EdgeName']
          @FwGroupId = params['FwGroupId']
          @FwGroupName = params['FwGroupName']
          @InternalUuid = params['InternalUuid']
          @Invalid = params['Invalid']
          @IpVersion = params['IpVersion']
          @ParamTemplateId = params['ParamTemplateId']
          @ParamTemplateName = params['ParamTemplateName']
          @RulePartition = params['RulePartition']
          @SourceName = params['SourceName']
          @TargetName = params['TargetName']
          @UpdateTime = params['UpdateTime']
          @Uuid = params['Uuid']
        end
      end

      # vpc区域数据详情
      class VpcZoneData < TencentCloud::Common::AbstractModel
        # @param Zone: 可用区
        # @type Zone: String
        # @param Region: vpc节点地域
        # @type Region: String

        attr_accessor :Zone, :Region

        def initialize(zone=nil, region=nil)
          @Zone = zone
          @Region = region
        end

        def deserialize(params)
          @Zone = params['Zone']
          @Region = params['Region']
        end
      end

      # 白名单匹配条件；各字段的适用 RuleType 和取值要求见字段说明。
      class WhiteRuleInfo < TencentCloud::Common::AbstractModel
        # @param DstIP: <p>访问目的。RuleType=2：本字段与 SrcIP 两个字段中恰好填写一个，值为精确 IP；RuleType=5：本字段与 SrcIP 两个字段中恰好填写一个，值为资产 instance_id；RuleType=6：与 SrcIP 至少一项为具体 IP，另一项可省略或使用同 IP 版本的 0.0.0.0/0、::/0，两项均为具体 IP 时使用相同 IP 版本；FwType=16 时具体目的 IPv4 可带端口。RuleType=8：IP、CIDR、IP:端口或 CIDR:端口，可与 SrcIP 组合；RuleType=9：IP、CIDR 或带端口地址，可与 NDR 专属条件组合；搭配 IdsRuleId 时使用 IPv4 或 IPv4:端口。IPv6 带端口时使用 [IPv6]:端口；已选字段的多值用逗号分隔。</p>
        # @type DstIP: String
        # @param FileMd5: <p>文件 MD5，仅 RuleType=9。32 位十六进制；多值逗号分隔，最多 10 个。</p>
        # @type FileMd5: String
        # @param FileName: <p>文件名，仅 RuleType=9；支持精确匹配及 ?、* 通配符，区分大小写；多值用逗号分隔，最多 10 个。</p>
        # @type FileName: String
        # @param HostName: <p>HTTP Host，仅 RuleType=9；填写主机名或 IP，支持 ?、* 通配符并区分大小写；多值用逗号分隔。</p>
        # @type HostName: String
        # @param Id: <p>服务端内部字段。</p>
        # @type Id: Integer
        # @param IdsRuleId: <p>IPS 规则 ID，取自 DescribeIpsRuleListNew.Data[].RuleID。RuleType=6 必填；RuleType=9 可选，填写时同时填写 SrcIP 或 DstIP。</p>
        # @type IdsRuleId: String
        # @param IdsRuleName: <p>服务端保留字段。</p>
        # @type IdsRuleName: String
        # @param Ioc: <p>RuleType=3 填一个合法域名；RuleType=4 填情报 IP、CIDR 或域名。</p>
        # @type Ioc: String
        # @param SrcIP: <p>访问源。RuleType=2：本字段与 DstIP 两个字段中恰好填写一个，值为精确 IP；RuleType=5：本字段与 DstIP 两个字段中恰好填写一个，值为资产 instance_id；RuleType=6：与 DstIP 至少一项为具体 IP，另一项可省略或使用同 IP 版本的 0.0.0.0/0、::/0，两项均为具体 IP 时使用相同 IP 版本；RuleType=8：IP 或 CIDR；RuleType=9：IP 或 CIDR，可与 NDR 专属条件组合；搭配 IdsRuleId 时使用 IPv4。源地址使用无端口格式；已选字段的多值用逗号分隔。</p>
        # @type SrcIP: String
        # @param Url: <p>HTTP URL，仅 RuleType=9；支持精确匹配及 ?、* 通配符，区分大小写；多值用逗号分隔，最多 10 个。</p>
        # @type Url: String
        # @param UserAgent: <p>HTTP User-Agent，仅 RuleType=9；支持精确匹配及 ?、* 通配符，区分大小写；单值少于 255 个字符，最多 2 个，多值用 &lt;#cfw-splite#&gt; 分隔。</p>
        # @type UserAgent: String
        # @param WhiteId: <p>白名单策略唯一 ID。</p>
        # @type WhiteId: String
        # @param XForwardedFor: <p>HTTP X-Forwarded-For，仅 RuleType=9；精确 IP，多值逗号分隔，最多 50 个。</p>
        # @type XForwardedFor: String
        # @param RiskEventType: <p>风险事件类型</p>
        # @type RiskEventType: String

        attr_accessor :DstIP, :FileMd5, :FileName, :HostName, :Id, :IdsRuleId, :IdsRuleName, :Ioc, :SrcIP, :Url, :UserAgent, :WhiteId, :XForwardedFor, :RiskEventType

        def initialize(dstip=nil, filemd5=nil, filename=nil, hostname=nil, id=nil, idsruleid=nil, idsrulename=nil, ioc=nil, srcip=nil, url=nil, useragent=nil, whiteid=nil, xforwardedfor=nil, riskeventtype=nil)
          @DstIP = dstip
          @FileMd5 = filemd5
          @FileName = filename
          @HostName = hostname
          @Id = id
          @IdsRuleId = idsruleid
          @IdsRuleName = idsrulename
          @Ioc = ioc
          @SrcIP = srcip
          @Url = url
          @UserAgent = useragent
          @WhiteId = whiteid
          @XForwardedFor = xforwardedfor
          @RiskEventType = riskeventtype
        end

        def deserialize(params)
          @DstIP = params['DstIP']
          @FileMd5 = params['FileMd5']
          @FileName = params['FileName']
          @HostName = params['HostName']
          @Id = params['Id']
          @IdsRuleId = params['IdsRuleId']
          @IdsRuleName = params['IdsRuleName']
          @Ioc = params['Ioc']
          @SrcIP = params['SrcIP']
          @Url = params['Url']
          @UserAgent = params['UserAgent']
          @WhiteId = params['WhiteId']
          @XForwardedFor = params['XForwardedFor']
          @RiskEventType = params['RiskEventType']
        end
      end

    end
  end
end

