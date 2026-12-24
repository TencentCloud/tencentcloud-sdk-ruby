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
  module Ioa
    module V20220601
      # 账户标识项(目录MenuId+登录账号UserId)，用于以(菜单目录、登录账号)代替账号Id标识账户
      class AccountUserIdItem < TencentCloud::Common::AbstractModel
        # @param MenuId: <p>Comment: 账号所在目录ID(MenuId)，与accounts表menu_id一致，用于同一登录账号在不同目录下去重;Required:true</p>
        # @type MenuId: Integer
        # @param UserId: <p>Comment: 登录账号(UserId)，对应DescribeLocalAccount -&gt; UserId;Required:true</p>
        # @type UserId: String

        attr_accessor :MenuId, :UserId

        def initialize(menuid=nil, userid=nil)
          @MenuId = menuid
          @UserId = userid
        end

        def deserialize(params)
          @MenuId = params['MenuId']
          @UserId = params['UserId']
        end
      end

      # 按版本聚合后的软件列表
      class AggrCategorySoftDetailRow < TencentCloud::Common::AbstractModel
        # @param ID: <p>软件列表行序号（从 0 开始递增）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ID: Integer
        # @param Name: <p>软件名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param PiracyRisk: <p>盗版风险</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyRisk: Integer
        # @param OsType: <p>系统平台</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OsType: Integer
        # @param CorpName: <p>企业名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CorpName: String
        # @param InstalledDeviceNum: <p>安装设备数量(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstalledDeviceNum: Integer
        # @param PiracyInstalledDeviceNum: <p>盗版安装设备数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyInstalledDeviceNum: Integer
        # @param InstalledUserNum: <p>已安装用户数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstalledUserNum: Integer
        # @param PiracyInstalledUserNum: <p>盗版软件用户数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyInstalledUserNum: Integer
        # @param AuthNum: <p>授权总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthNum: Integer
        # @param GenuineRate: <p>正版率</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GenuineRate: Float
        # @param UpgradableDeviceNum: <p>有新版本可升级的设备数量</p>
        # @type UpgradableDeviceNum: Integer
        # @param UpgradeDeviceNum: <p>有新版本可升级的设备数量（下线废弃）</p>
        # @type UpgradeDeviceNum: Integer

        attr_accessor :ID, :Name, :PiracyRisk, :OsType, :CorpName, :InstalledDeviceNum, :PiracyInstalledDeviceNum, :InstalledUserNum, :PiracyInstalledUserNum, :AuthNum, :GenuineRate, :UpgradableDeviceNum, :UpgradeDeviceNum

        def initialize(id=nil, name=nil, piracyrisk=nil, ostype=nil, corpname=nil, installeddevicenum=nil, piracyinstalleddevicenum=nil, installedusernum=nil, piracyinstalledusernum=nil, authnum=nil, genuinerate=nil, upgradabledevicenum=nil, upgradedevicenum=nil)
          @ID = id
          @Name = name
          @PiracyRisk = piracyrisk
          @OsType = ostype
          @CorpName = corpname
          @InstalledDeviceNum = installeddevicenum
          @PiracyInstalledDeviceNum = piracyinstalleddevicenum
          @InstalledUserNum = installedusernum
          @PiracyInstalledUserNum = piracyinstalledusernum
          @AuthNum = authnum
          @GenuineRate = genuinerate
          @UpgradableDeviceNum = upgradabledevicenum
          @UpgradeDeviceNum = upgradedevicenum
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @PiracyRisk = params['PiracyRisk']
          @OsType = params['OsType']
          @CorpName = params['CorpName']
          @InstalledDeviceNum = params['InstalledDeviceNum']
          @PiracyInstalledDeviceNum = params['PiracyInstalledDeviceNum']
          @InstalledUserNum = params['InstalledUserNum']
          @PiracyInstalledUserNum = params['PiracyInstalledUserNum']
          @AuthNum = params['AuthNum']
          @GenuineRate = params['GenuineRate']
          @UpgradableDeviceNum = params['UpgradableDeviceNum']
          @UpgradeDeviceNum = params['UpgradeDeviceNum']
        end
      end

      # 聚合软件的已安装终端列表中的一行数据
      class AggrSoftDeviceRow < TencentCloud::Common::AbstractModel
        # @param DeviceName: <p>终端名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeviceName: String
        # @param LastLoginAccount: <p>最近登录账号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastLoginAccount: String
        # @param DeviceUserName: <p>终端用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeviceUserName: String
        # @param Version: <p>软件版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param PiracyRisk: <p>是否盗版</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyRisk: Integer
        # @param PiracyReason: <p>盗版原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyReason: String
        # @param InstallTime: <p>安装时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstallTime: String
        # @param UserPath: <p>用户目录</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserPath: String
        # @param UserGroup: <p>所在分组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserGroup: String
        # @param IP: <p>IP</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IP: String
        # @param MAC: <p>MAC</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MAC: String
        # @param UseTime: <p>使用时长</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UseTime: Integer
        # @param DeviceId: <p>设备ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeviceId: Integer
        # @param FullSoftName: <p>软件全名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullSoftName: String
        # @param Id: <p>数据ID（唯一）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param NewVersion: <p>该终端此款软件可升级到的目标版本号</p>
        # @type NewVersion: String
        # @param UpgradeSoftId: <p>该软件对应运营配置的可升级id</p>
        # @type UpgradeSoftId: Integer
        # @param RemarkName: <p>终端备注名</p>
        # @type RemarkName: String
        # @param SoftwareId: <p>软件id</p>
        # @type SoftwareId: Integer
        # @param OsType: <p>0:win 2:mac</p>
        # @type OsType: Integer
        # @param AssetType: <p>所有权</p>
        # @type AssetType: String

        attr_accessor :DeviceName, :LastLoginAccount, :DeviceUserName, :Version, :PiracyRisk, :PiracyReason, :InstallTime, :UserPath, :UserGroup, :IP, :MAC, :UseTime, :DeviceId, :FullSoftName, :Id, :NewVersion, :UpgradeSoftId, :RemarkName, :SoftwareId, :OsType, :AssetType

        def initialize(devicename=nil, lastloginaccount=nil, deviceusername=nil, version=nil, piracyrisk=nil, piracyreason=nil, installtime=nil, userpath=nil, usergroup=nil, ip=nil, mac=nil, usetime=nil, deviceid=nil, fullsoftname=nil, id=nil, newversion=nil, upgradesoftid=nil, remarkname=nil, softwareid=nil, ostype=nil, assettype=nil)
          @DeviceName = devicename
          @LastLoginAccount = lastloginaccount
          @DeviceUserName = deviceusername
          @Version = version
          @PiracyRisk = piracyrisk
          @PiracyReason = piracyreason
          @InstallTime = installtime
          @UserPath = userpath
          @UserGroup = usergroup
          @IP = ip
          @MAC = mac
          @UseTime = usetime
          @DeviceId = deviceid
          @FullSoftName = fullsoftname
          @Id = id
          @NewVersion = newversion
          @UpgradeSoftId = upgradesoftid
          @RemarkName = remarkname
          @SoftwareId = softwareid
          @OsType = ostype
          @AssetType = assettype
        end

        def deserialize(params)
          @DeviceName = params['DeviceName']
          @LastLoginAccount = params['LastLoginAccount']
          @DeviceUserName = params['DeviceUserName']
          @Version = params['Version']
          @PiracyRisk = params['PiracyRisk']
          @PiracyReason = params['PiracyReason']
          @InstallTime = params['InstallTime']
          @UserPath = params['UserPath']
          @UserGroup = params['UserGroup']
          @IP = params['IP']
          @MAC = params['MAC']
          @UseTime = params['UseTime']
          @DeviceId = params['DeviceId']
          @FullSoftName = params['FullSoftName']
          @Id = params['Id']
          @NewVersion = params['NewVersion']
          @UpgradeSoftId = params['UpgradeSoftId']
          @RemarkName = params['RemarkName']
          @SoftwareId = params['SoftwareId']
          @OsType = params['OsType']
          @AssetType = params['AssetType']
        end
      end

      # BindBusinessResourceConnectorGroup请求参数结构体
      class BindBusinessResourceConnectorGroupRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>要绑定连接器的业务资源id，创建时候响应会返回，修改调用端自己获取传递</p>
        # @type ServiceId: Integer
        # @param ConnectorGroupId: <p>业务资源要绑定的连接器 ID，可通过查询连接器分组列表接口获取，或在控制台查看</p>
        # @type ConnectorGroupId: String

        attr_accessor :ServiceId, :ConnectorGroupId

        def initialize(serviceid=nil, connectorgroupid=nil)
          @ServiceId = serviceid
          @ConnectorGroupId = connectorgroupid
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @ConnectorGroupId = params['ConnectorGroupId']
        end
      end

      # BindBusinessResourceConnectorGroup返回参数结构体
      class BindBusinessResourceConnectorGroupResponse < TencentCloud::Common::AbstractModel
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

      # 绑定账户虚拟组响应数据
      class BindVirtualAccountData < TencentCloud::Common::AbstractModel
        # @param FailItems: <p>绑定失败明细（含失败原因）</p>
        # @type FailItems: Array
        # @param SuccessItems: <p>绑定成功明细（含幂等场景：已存在绑定的账号也归入成功）</p>
        # @type SuccessItems: Array

        attr_accessor :FailItems, :SuccessItems

        def initialize(failitems=nil, successitems=nil)
          @FailItems = failitems
          @SuccessItems = successitems
        end

        def deserialize(params)
          unless params['FailItems'].nil?
            @FailItems = []
            params['FailItems'].each do |i|
              bindvirtualaccountresultdata_tmp = BindVirtualAccountResultData.new
              bindvirtualaccountresultdata_tmp.deserialize(i)
              @FailItems << bindvirtualaccountresultdata_tmp
            end
          end
          unless params['SuccessItems'].nil?
            @SuccessItems = []
            params['SuccessItems'].each do |i|
              bindvirtualaccountresultdata_tmp = BindVirtualAccountResultData.new
              bindvirtualaccountresultdata_tmp.deserialize(i)
              @SuccessItems << bindvirtualaccountresultdata_tmp
            end
          end
        end
      end

      # 绑定虚拟组结果明细项
      class BindVirtualAccountResultData < TencentCloud::Common::AbstractModel
        # @param AccountId: <p>账号Id（通过AccountIdList传入时回显）</p>
        # @type AccountId: Integer
        # @param MenuId: <p>目录ID（通过AccountUserList传入时回显，否则为0）</p>
        # @type MenuId: Integer
        # @param Reason: <p>失败原因，仅失败项有值：ACCOUNT_NOT_FOUND / ACCOUNT_NOT_IN_GROUP / DB_ERROR</p>
        # @type Reason: String
        # @param UserId: <p>登录账号（通过AccountUserList传入时回显，否则为空）</p>
        # @type UserId: String

        attr_accessor :AccountId, :MenuId, :Reason, :UserId

        def initialize(accountid=nil, menuid=nil, reason=nil, userid=nil)
          @AccountId = accountid
          @MenuId = menuid
          @Reason = reason
          @UserId = userid
        end

        def deserialize(params)
          @AccountId = params['AccountId']
          @MenuId = params['MenuId']
          @Reason = params['Reason']
          @UserId = params['UserId']
        end
      end

      # BindVirtualAccounts请求参数结构体
      class BindVirtualAccountsRequest < TencentCloud::Common::AbstractModel
        # @param VirtualGroupId: <p>Comment: 虚拟组id;Required:true</p>
        # @type VirtualGroupId: Integer
        # @param AccountIdList: <p>Comment: 要绑定的账户Id集合，这里的Id指的是DescribeLocalAccountsData结构体里返回的Id;Required:true</p>
        # @type AccountIdList: Array
        # @param AccountUserList: <p>Comment: 要绑定的账户(目录MenuId+登录账号UserId)集合，与AccountIdList二选一或并用，查不到的账号会被跳过;Required:false</p>
        # @type AccountUserList: Array
        # @param DomainInstanceId: <p>管理域ID，用于表示管理员当前所处的管辖范围。若企业未进行管理域的划分，可直接传入根域&quot;1&quot;，此时表示针对当前企业的全部设备和账号进行接口CRUD。若企业配置了管理域划分，可结合当前管理员有权限管辖的域，传入对应的域 ID，域 ID 对应数值在页面「系统通用设置」-「管理员及权限」-「管理域列表」-“域ID”列</p>
        # @type DomainInstanceId: String

        attr_accessor :VirtualGroupId, :AccountIdList, :AccountUserList, :DomainInstanceId

        def initialize(virtualgroupid=nil, accountidlist=nil, accountuserlist=nil, domaininstanceid=nil)
          @VirtualGroupId = virtualgroupid
          @AccountIdList = accountidlist
          @AccountUserList = accountuserlist
          @DomainInstanceId = domaininstanceid
        end

        def deserialize(params)
          @VirtualGroupId = params['VirtualGroupId']
          @AccountIdList = params['AccountIdList']
          unless params['AccountUserList'].nil?
            @AccountUserList = []
            params['AccountUserList'].each do |i|
              accountuseriditem_tmp = AccountUserIdItem.new
              accountuseriditem_tmp.deserialize(i)
              @AccountUserList << accountuseriditem_tmp
            end
          end
          @DomainInstanceId = params['DomainInstanceId']
        end
      end

      # BindVirtualAccounts返回参数结构体
      class BindVirtualAccountsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>业务响应数据</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.BindVirtualAccountData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = BindVirtualAccountData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 自动划分规则数据
      class ComplexRule < TencentCloud::Common::AbstractModel
        # @param SimpleRules: 简单规则表达式
        # @type SimpleRules: Array
        # @param Relation: 表达式间逻辑关系
        # @type Relation: String

        attr_accessor :SimpleRules, :Relation

        def initialize(simplerules=nil, relation=nil)
          @SimpleRules = simplerules
          @Relation = relation
        end

        def deserialize(params)
          unless params['SimpleRules'].nil?
            @SimpleRules = []
            params['SimpleRules'].each do |i|
              simplerule_tmp = SimpleRule.new
              simplerule_tmp.deserialize(i)
              @SimpleRules << simplerule_tmp
            end
          end
          @Relation = params['Relation']
        end
      end

      # 这是一个多接口的公共数据结构，用于接口根据条件进行过滤和分页。具体支持哪些过滤条件，参考具体使用该结构的接口字段描述
      class Condition < TencentCloud::Common::AbstractModel
        # @param Filters: Filters 条件过滤
        # @type Filters: Array
        # @param FilterGroups: FilterGroups 条件过滤组
        # @type FilterGroups: Array
        # @param Sort: Sort 排序字段
        # @type Sort: :class:`Tencentcloud::Ioa.v20220601.models.Sort`
        # @param PageSize: PageSize 每页获取数(只支持32位)
        # @type PageSize: Integer
        # @param PageNum: PageNum 获取第几页(只支持32位)
        # @type PageNum: Integer
        # @param RulePayload: 复杂查询规则条件查询项（支持任意层级AND/OR组合）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RulePayload: :class:`Tencentcloud::Ioa.v20220601.models.RulePayload`
        # @param RulePayloadMode: 规则模式：0-使用旧的FilterGroups，1-使用新的RulePayload
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RulePayloadMode: Integer

        attr_accessor :Filters, :FilterGroups, :Sort, :PageSize, :PageNum, :RulePayload, :RulePayloadMode

        def initialize(filters=nil, filtergroups=nil, sort=nil, pagesize=nil, pagenum=nil, rulepayload=nil, rulepayloadmode=nil)
          @Filters = filters
          @FilterGroups = filtergroups
          @Sort = sort
          @PageSize = pagesize
          @PageNum = pagenum
          @RulePayload = rulepayload
          @RulePayloadMode = rulepayloadmode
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
          unless params['FilterGroups'].nil?
            @FilterGroups = []
            params['FilterGroups'].each do |i|
              filtergroup_tmp = FilterGroup.new
              filtergroup_tmp.deserialize(i)
              @FilterGroups << filtergroup_tmp
            end
          end
          unless params['Sort'].nil?
            @Sort = Sort.new
            @Sort.deserialize(params['Sort'])
          end
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
          unless params['RulePayload'].nil?
            @RulePayload = RulePayload.new
            @RulePayload.deserialize(params['RulePayload'])
          end
          @RulePayloadMode = params['RulePayloadMode']
        end
      end

      # 创建业务资源响应的数据
      class CreateBusinessResourceData < TencentCloud::Common::AbstractModel
        # @param ServiceId: 创建成功的业务资源数据id
        # @type ServiceId: Integer

        attr_accessor :ServiceId

        def initialize(serviceid=nil)
          @ServiceId = serviceid
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
        end
      end

      # CreateBusinessResource请求参数结构体
      class CreateBusinessResourceRequest < TencentCloud::Common::AbstractModel
        # @param AreaId: <p>业务资源所在的模块id，没有资源模块先创建资源模块(只支持32位)</p>
        # @type AreaId: Integer
        # @param Levels: <p>业务资源优先级 1-65535(只支持32位)</p>
        # @type Levels: Integer
        # @param Protocol: <p>业务资源协议类型, 1:UDP, 2:TCP, 3:所有协议(只支持32位)</p>
        # @type Protocol: Integer
        # @param ServiceAddress: <p>业务资源地址(ip、域名、ip段)</p>
        # @type ServiceAddress: String
        # @param ServiceName: <p>业务资源名称，同一个资源模块下面不可重复</p>
        # @type ServiceName: String
        # @param ServicePort: <p>业务资源端口 all,1-65535</p>
        # @type ServicePort: String
        # @param ServiceType: <p>业务资源类型:ip,domain,ip_section，对应ip、域名、ip段</p>
        # @type ServiceType: String
        # @param ConnectivityCheckInterval: <p>连通性检查测试间隔数值，最小为1，默认1(只支持32位)</p>
        # @type ConnectivityCheckInterval: Integer
        # @param ConnectivityCheckIntervalUnit: <p>连通性检查测试间隔单位 minutes/hours/days，默认hours</p>
        # @type ConnectivityCheckIntervalUnit: String
        # @param ConnectivityCheckSwitch: <p>连通性检查开关，0-关闭 1-开启，默认1(只支持32位)</p>
        # @type ConnectivityCheckSwitch: Integer
        # @param Description: <p>资源描述</p>
        # @type Description: String
        # @param DirectConn: <p>是否走代理,该参数不传，默认为0, 2：内外网直连，1：内网直连， 0：不启用代理配置(只支持32位)</p>
        # @type DirectConn: Integer
        # @param SSLCertId: <p>证书Id</p>
        # @type SSLCertId: String
        # @param ServiceNetwork: <p>资源网络类型：1-内网资源 2-外网资源，默认1</p>
        # @type ServiceNetwork: Integer
        # @param URLAuditId: <p>URL审计证书ID列表，多个用分号分隔</p>
        # @type URLAuditId: String
        # @param URLAuditState: <p>URL审计开关：0-关闭 1-开启，默认0</p><p>枚举值：</p><ul><li>0： 关闭</li><li>1： 开启</li></ul>
        # @type URLAuditState: Integer
        # @param URLPath: <p>URL审计路径，多个用分号分隔</p>
        # @type URLPath: String
        # @param WireGuardTunnel: <p>是否启用L3网络：1-不启用 2-启用，默认1</p>
        # @type WireGuardTunnel: Integer

        attr_accessor :AreaId, :Levels, :Protocol, :ServiceAddress, :ServiceName, :ServicePort, :ServiceType, :ConnectivityCheckInterval, :ConnectivityCheckIntervalUnit, :ConnectivityCheckSwitch, :Description, :DirectConn, :SSLCertId, :ServiceNetwork, :URLAuditId, :URLAuditState, :URLPath, :WireGuardTunnel

        def initialize(areaid=nil, levels=nil, protocol=nil, serviceaddress=nil, servicename=nil, serviceport=nil, servicetype=nil, connectivitycheckinterval=nil, connectivitycheckintervalunit=nil, connectivitycheckswitch=nil, description=nil, directconn=nil, sslcertid=nil, servicenetwork=nil, urlauditid=nil, urlauditstate=nil, urlpath=nil, wireguardtunnel=nil)
          @AreaId = areaid
          @Levels = levels
          @Protocol = protocol
          @ServiceAddress = serviceaddress
          @ServiceName = servicename
          @ServicePort = serviceport
          @ServiceType = servicetype
          @ConnectivityCheckInterval = connectivitycheckinterval
          @ConnectivityCheckIntervalUnit = connectivitycheckintervalunit
          @ConnectivityCheckSwitch = connectivitycheckswitch
          @Description = description
          @DirectConn = directconn
          @SSLCertId = sslcertid
          @ServiceNetwork = servicenetwork
          @URLAuditId = urlauditid
          @URLAuditState = urlauditstate
          @URLPath = urlpath
          @WireGuardTunnel = wireguardtunnel
        end

        def deserialize(params)
          @AreaId = params['AreaId']
          @Levels = params['Levels']
          @Protocol = params['Protocol']
          @ServiceAddress = params['ServiceAddress']
          @ServiceName = params['ServiceName']
          @ServicePort = params['ServicePort']
          @ServiceType = params['ServiceType']
          @ConnectivityCheckInterval = params['ConnectivityCheckInterval']
          @ConnectivityCheckIntervalUnit = params['ConnectivityCheckIntervalUnit']
          @ConnectivityCheckSwitch = params['ConnectivityCheckSwitch']
          @Description = params['Description']
          @DirectConn = params['DirectConn']
          @SSLCertId = params['SSLCertId']
          @ServiceNetwork = params['ServiceNetwork']
          @URLAuditId = params['URLAuditId']
          @URLAuditState = params['URLAuditState']
          @URLPath = params['URLPath']
          @WireGuardTunnel = params['WireGuardTunnel']
        end
      end

      # CreateBusinessResource返回参数结构体
      class CreateBusinessResourceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建业务资源响应的数据</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.CreateBusinessResourceData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateBusinessResourceData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCompanyDirectoryConfig请求参数结构体
      class CreateCompanyDirectoryConfigRequest < TencentCloud::Common::AbstractModel
        # @param Type: <p>企业目录类型</p>
        # @type Type: String
        # @param Name: <p>企业目录名</p>
        # @type Name: String
        # @param Config: <p>配置是通过 SM2 加密再 Hex 之后的数据</p>
        # @type Config: String
        # @param SyncEnable: <p>是否开启定时同步</p>
        # @type SyncEnable: Boolean
        # @param SyncPolicy: <p>定时同步的策略，枚举值：支持每4小时（4hours）/每日定时（daily）/每周定时（weekly）</p>
        # @type SyncPolicy: String
        # @param SyncPolicyParams: <p>JSON 字符串，针对不同类型的同步策略，提取对应不同的值</p>
        # @type SyncPolicyParams: String
        # @param CreateAuthConfig: <p>是否同步创建认证源</p>
        # @type CreateAuthConfig: Boolean
        # @param DisplayOnLoginPage: <p>是否在登录页展示</p>
        # @type DisplayOnLoginPage: Boolean
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Scene: <p>使用场景：API 创建，快速上手，普通配置等</p>
        # @type Scene: String
        # @param NameI18n: <p>名称多语言</p>
        # @type NameI18n: Array

        attr_accessor :Type, :Name, :Config, :SyncEnable, :SyncPolicy, :SyncPolicyParams, :CreateAuthConfig, :DisplayOnLoginPage, :Description, :Scene, :NameI18n

        def initialize(type=nil, name=nil, config=nil, syncenable=nil, syncpolicy=nil, syncpolicyparams=nil, createauthconfig=nil, displayonloginpage=nil, description=nil, scene=nil, namei18n=nil)
          @Type = type
          @Name = name
          @Config = config
          @SyncEnable = syncenable
          @SyncPolicy = syncpolicy
          @SyncPolicyParams = syncpolicyparams
          @CreateAuthConfig = createauthconfig
          @DisplayOnLoginPage = displayonloginpage
          @Description = description
          @Scene = scene
          @NameI18n = namei18n
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @Config = params['Config']
          @SyncEnable = params['SyncEnable']
          @SyncPolicy = params['SyncPolicy']
          @SyncPolicyParams = params['SyncPolicyParams']
          @CreateAuthConfig = params['CreateAuthConfig']
          @DisplayOnLoginPage = params['DisplayOnLoginPage']
          @Description = params['Description']
          @Scene = params['Scene']
          unless params['NameI18n'].nil?
            @NameI18n = []
            params['NameI18n'].each do |i|
              i18nstring_tmp = I18nString.new
              i18nstring_tmp.deserialize(i)
              @NameI18n << i18nstring_tmp
            end
          end
        end
      end

      # CreateCompanyDirectoryConfig返回参数结构体
      class CreateCompanyDirectoryConfigResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建企业目录配置的结果</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DirectoryConfigResultData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DirectoryConfigResultData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 文件鉴定任务分页数据
      class CreateDLPFileDetectTaskData < TencentCloud::Common::AbstractModel
        # @param TaskRequestId: 任务请求唯一Id
        # @type TaskRequestId: Array

        attr_accessor :TaskRequestId

        def initialize(taskrequestid=nil)
          @TaskRequestId = taskrequestid
        end

        def deserialize(params)
          @TaskRequestId = params['TaskRequestId']
        end
      end

      # CreateDLPFileDetectTask请求参数结构体
      class CreateDLPFileDetectTaskRequest < TencentCloud::Common::AbstractModel
        # @param DownloadUrl: 文件下载Url
        # @type DownloadUrl: String
        # @param FileName: 文件名
        # @type FileName: String
        # @param FileMd5: 文件Md5
        # @type FileMd5: String
        # @param BalanceType: 负载类型  1 从GroupId中选一节点 鉴定  2使用所有SelectNodeIds节点鉴定
        # @type BalanceType: Integer
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param SelectNodeIds: 选中节点唯一Id列表,BalanceType=2时必填
        # @type SelectNodeIds: Array
        # @param GroupId: 节点组唯一Id,BalanceType=1时必填
        # @type GroupId: String

        attr_accessor :DownloadUrl, :FileName, :FileMd5, :BalanceType, :DomainInstanceId, :SelectNodeIds, :GroupId

        def initialize(downloadurl=nil, filename=nil, filemd5=nil, balancetype=nil, domaininstanceid=nil, selectnodeids=nil, groupid=nil)
          @DownloadUrl = downloadurl
          @FileName = filename
          @FileMd5 = filemd5
          @BalanceType = balancetype
          @DomainInstanceId = domaininstanceid
          @SelectNodeIds = selectnodeids
          @GroupId = groupid
        end

        def deserialize(params)
          @DownloadUrl = params['DownloadUrl']
          @FileName = params['FileName']
          @FileMd5 = params['FileMd5']
          @BalanceType = params['BalanceType']
          @DomainInstanceId = params['DomainInstanceId']
          @SelectNodeIds = params['SelectNodeIds']
          @GroupId = params['GroupId']
        end
      end

      # CreateDLPFileDetectTask返回参数结构体
      class CreateDLPFileDetectTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: 创建文件鉴定任务数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.CreateDLPFileDetectTaskData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateDLPFileDetectTaskData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 提交送检任务相应数据
      class CreateDLPFileDetectionTaskData < TencentCloud::Common::AbstractModel
        # @param DLPFileDetectionTaskID: 提交任务生成的id，也即requestID。用于后续查询
        # @type DLPFileDetectionTaskID: String

        attr_accessor :DLPFileDetectionTaskID

        def initialize(dlpfiledetectiontaskid=nil)
          @DLPFileDetectionTaskID = dlpfiledetectiontaskid
        end

        def deserialize(params)
          @DLPFileDetectionTaskID = params['DLPFileDetectionTaskID']
        end
      end

      # CreateDLPFileDetectionTask请求参数结构体
      class CreateDLPFileDetectionTaskRequest < TencentCloud::Common::AbstractModel
        # @param Url: 文件下载链接，要求公网可访问，GET方式访问后为文件
        # @type Url: String
        # @param FileName: 文件名，带后缀
        # @type FileName: String
        # @param FileMd5:  文件md5，传入相同md5会直接使用之前缓存的结果。

        # > 请注意：不同文件使用相同md5送检，会命中缓存得到旧的检测结果
        # @type FileMd5: String
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配
        # @type DomainInstanceId: String
        # @param CallBackUrl: 回调地址，暂时未使用
        # @type CallBackUrl: String

        attr_accessor :Url, :FileName, :FileMd5, :DomainInstanceId, :CallBackUrl

        def initialize(url=nil, filename=nil, filemd5=nil, domaininstanceid=nil, callbackurl=nil)
          @Url = url
          @FileName = filename
          @FileMd5 = filemd5
          @DomainInstanceId = domaininstanceid
          @CallBackUrl = callbackurl
        end

        def deserialize(params)
          @Url = params['Url']
          @FileName = params['FileName']
          @FileMd5 = params['FileMd5']
          @DomainInstanceId = params['DomainInstanceId']
          @CallBackUrl = params['CallBackUrl']
        end
      end

      # CreateDLPFileDetectionTask返回参数结构体
      class CreateDLPFileDetectionTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: 创建送检任务响应数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.CreateDLPFileDetectionTaskData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateDLPFileDetectionTaskData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateDeviceTask请求参数结构体
      class CreateDeviceTaskRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Mid: 终端id
        # @type Mid: String

        attr_accessor :DomainInstanceId, :Mid

        def initialize(domaininstanceid=nil, mid=nil)
          @DomainInstanceId = domaininstanceid
          @Mid = mid
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          @Mid = params['Mid']
        end
      end

      # CreateDeviceTask返回参数结构体
      class CreateDeviceTaskResponse < TencentCloud::Common::AbstractModel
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

      # CreateDeviceVirtualGroup请求参数结构体
      class CreateDeviceVirtualGroupRequest < TencentCloud::Common::AbstractModel
        # @param DeviceVirtualGroupName: 必填，终端自定义分组名
        # @type DeviceVirtualGroupName: String
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Description: 详情
        # @type Description: String
        # @param OsType: 系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本） ； 不传默认为0）(只支持32位)
        # @type OsType: Integer
        # @param TimeType: 分组类型（0:手动分组；非0为自动划分分组；具体枚举值为：1:自动每小时划分分组、2:自动每天划分分组、3:自定义时间划分分组； 默认值0）(只支持32位)
        # @type TimeType: Integer
        # @param AutoMinute: 选填，TimeType=3时的自动划分时间，其他情况为0（单位min）(只支持32位)
        # @type AutoMinute: Integer
        # @param AutoRules: 选填，手动分组不填，自动划分分组的划分规则数据
        # @type AutoRules: :class:`Tencentcloud::Ioa.v20220601.models.ComplexRule`

        attr_accessor :DeviceVirtualGroupName, :DomainInstanceId, :Description, :OsType, :TimeType, :AutoMinute, :AutoRules

        def initialize(devicevirtualgroupname=nil, domaininstanceid=nil, description=nil, ostype=nil, timetype=nil, autominute=nil, autorules=nil)
          @DeviceVirtualGroupName = devicevirtualgroupname
          @DomainInstanceId = domaininstanceid
          @Description = description
          @OsType = ostype
          @TimeType = timetype
          @AutoMinute = autominute
          @AutoRules = autorules
        end

        def deserialize(params)
          @DeviceVirtualGroupName = params['DeviceVirtualGroupName']
          @DomainInstanceId = params['DomainInstanceId']
          @Description = params['Description']
          @OsType = params['OsType']
          @TimeType = params['TimeType']
          @AutoMinute = params['AutoMinute']
          unless params['AutoRules'].nil?
            @AutoRules = ComplexRule.new
            @AutoRules.deserialize(params['AutoRules'])
          end
        end
      end

      # CreateDeviceVirtualGroup返回参数结构体
      class CreateDeviceVirtualGroupResponse < TencentCloud::Common::AbstractModel
        # @param Data: 响应返回的data
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.CreateDeviceVirtualGroupRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateDeviceVirtualGroupRspData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 响应返回的data
      class CreateDeviceVirtualGroupRspData < TencentCloud::Common::AbstractModel
        # @param Id: 返回的自定义分组id
        # @type Id: Integer

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # 创建网络设备响应返回数据
      class CreateINacNetDevData < TencentCloud::Common::AbstractModel
        # @param Id: <p>新建设备ID</p>
        # @type Id: Integer

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # CreateINacNetDev请求参数结构体
      class CreateINacNetDevRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>设备名称</p>
        # @type Name: String
        # @param Brand: <p>品牌</p>
        # @type Brand: String
        # @param Ip: <p>IP地址</p>
        # @type Ip: String
        # @param Mac: <p>MAC地址</p>
        # @type Mac: String
        # @param CoAPort: <p>CoA端口</p>
        # @type CoAPort: Integer
        # @param UseType: <p>开启能力类型（1:访客wifi, 2:员工wifi, 3:有线）</p>
        # @type UseType: Array
        # @param AuthAddress: <p>认证地址</p>
        # @type AuthAddress: String
        # @param UsernameField: <p>用户名字段</p>
        # @type UsernameField: String
        # @param PasswordField: <p>密码字段</p>
        # @type PasswordField: String
        # @param CustomField: <p>自定义字段</p>
        # @type CustomField: String

        attr_accessor :Name, :Brand, :Ip, :Mac, :CoAPort, :UseType, :AuthAddress, :UsernameField, :PasswordField, :CustomField

        def initialize(name=nil, brand=nil, ip=nil, mac=nil, coaport=nil, usetype=nil, authaddress=nil, usernamefield=nil, passwordfield=nil, customfield=nil)
          @Name = name
          @Brand = brand
          @Ip = ip
          @Mac = mac
          @CoAPort = coaport
          @UseType = usetype
          @AuthAddress = authaddress
          @UsernameField = usernamefield
          @PasswordField = passwordfield
          @CustomField = customfield
        end

        def deserialize(params)
          @Name = params['Name']
          @Brand = params['Brand']
          @Ip = params['Ip']
          @Mac = params['Mac']
          @CoAPort = params['CoAPort']
          @UseType = params['UseType']
          @AuthAddress = params['AuthAddress']
          @UsernameField = params['UsernameField']
          @PasswordField = params['PasswordField']
          @CustomField = params['CustomField']
        end
      end

      # CreateINacNetDev返回参数结构体
      class CreateINacNetDevResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回数据</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.CreateINacNetDevData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateINacNetDevData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreatePrivilegeCode请求参数结构体
      class CreatePrivilegeCodeRequest < TencentCloud::Common::AbstractModel
        # @param Mid: 必填；设备唯一标识符;
        # @type Mid: String
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param OsType: 系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本） ； 不传默认为0）(只支持32位)
        # @type OsType: Integer

        attr_accessor :Mid, :DomainInstanceId, :OsType

        def initialize(mid=nil, domaininstanceid=nil, ostype=nil)
          @Mid = mid
          @DomainInstanceId = domaininstanceid
          @OsType = ostype
        end

        def deserialize(params)
          @Mid = params['Mid']
          @DomainInstanceId = params['DomainInstanceId']
          @OsType = params['OsType']
        end
      end

      # CreatePrivilegeCode返回参数结构体
      class CreatePrivilegeCodeResponse < TencentCloud::Common::AbstractModel
        # @param Data: 业务响应数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.CreatePrivilegeCodeRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreatePrivilegeCodeRspData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 业务响应数据
      class CreatePrivilegeCodeRspData < TencentCloud::Common::AbstractModel
        # @param Code: 特权码数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code: String

        attr_accessor :Code

        def initialize(code=nil)
          @Code = code
        end

        def deserialize(params)
          @Code = params['Code']
        end
      end

      # DeleteAccountGroup请求参数结构体
      class DeleteAccountGroupRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param AccountGroupId: <p>分组或者目录id(只支持32位)</p>
        # @type AccountGroupId: Integer

        attr_accessor :DomainInstanceId, :AccountGroupId

        def initialize(domaininstanceid=nil, accountgroupid=nil)
          @DomainInstanceId = domaininstanceid
          @AccountGroupId = accountgroupid
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          @AccountGroupId = params['AccountGroupId']
        end
      end

      # DeleteAccountGroupResources请求参数结构体
      class DeleteAccountGroupResourcesRequest < TencentCloud::Common::AbstractModel
        # @param ResourceList: 资源集
        # @type ResourceList: Array
        # @param AccountGroupId: 账户组Id(只支持32位)
        # @type AccountGroupId: Integer

        attr_accessor :ResourceList, :AccountGroupId

        def initialize(resourcelist=nil, accountgroupid=nil)
          @ResourceList = resourcelist
          @AccountGroupId = accountgroupid
        end

        def deserialize(params)
          unless params['ResourceList'].nil?
            @ResourceList = []
            params['ResourceList'].each do |i|
              deleteresourcedata_tmp = DeleteResourceData.new
              deleteresourcedata_tmp.deserialize(i)
              @ResourceList << deleteresourcedata_tmp
            end
          end
          @AccountGroupId = params['AccountGroupId']
        end
      end

      # DeleteAccountGroupResources返回参数结构体
      class DeleteAccountGroupResourcesResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAccountGroup返回参数结构体
      class DeleteAccountGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteBusinessResource请求参数结构体
      class DeleteBusinessResourceRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>删除的业务资源id数组(只支持32位)</p>
        # @type ServiceId: Array

        attr_accessor :ServiceId

        def initialize(serviceid=nil)
          @ServiceId = serviceid
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
        end
      end

      # DeleteBusinessResource返回参数结构体
      class DeleteBusinessResourceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDeliveryServer请求参数结构体
      class DeleteDeliveryServerRequest < TencentCloud::Common::AbstractModel
        # @param ID: <p>服务器id</p>
        # @type ID: Integer

        attr_accessor :ID

        def initialize(id=nil)
          @ID = id
        end

        def deserialize(params)
          @ID = params['ID']
        end
      end

      # DeleteDeliveryServer返回参数结构体
      class DeleteDeliveryServerResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDeliveryStrategy请求参数结构体
      class DeleteDeliveryStrategyRequest < TencentCloud::Common::AbstractModel
        # @param ID: <p>转发策略id</p>
        # @type ID: Integer

        attr_accessor :ID

        def initialize(id=nil)
          @ID = id
        end

        def deserialize(params)
          @ID = params['ID']
        end
      end

      # DeleteDeliveryStrategy返回参数结构体
      class DeleteDeliveryStrategyResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDeviceVirtualGroup请求参数结构体
      class DeleteDeviceVirtualGroupRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param DeviceVirtualGroupId: 必填，终端自定义分组id
        # @type DeviceVirtualGroupId: Integer
        # @param OsType: 必填，系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本） ； 不传默认为0）(只支持32位)
        # @type OsType: Integer

        attr_accessor :DomainInstanceId, :DeviceVirtualGroupId, :OsType

        def initialize(domaininstanceid=nil, devicevirtualgroupid=nil, ostype=nil)
          @DomainInstanceId = domaininstanceid
          @DeviceVirtualGroupId = devicevirtualgroupid
          @OsType = ostype
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          @DeviceVirtualGroupId = params['DeviceVirtualGroupId']
          @OsType = params['OsType']
        end
      end

      # DeleteDeviceVirtualGroup返回参数结构体
      class DeleteDeviceVirtualGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteINacNetDev请求参数结构体
      class DeleteINacNetDevRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>设备ID</p>
        # @type Id: Integer

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # DeleteINacNetDev返回参数结构体
      class DeleteINacNetDevResponse < TencentCloud::Common::AbstractModel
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

      # 资源集
      class DeleteResourceData < TencentCloud::Common::AbstractModel
        # @param ResourceType: 资源类型 ,1:资源 2:资源组(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceType: Integer
        # @param ResourceId: 资源或资源组Id(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceId: Integer

        attr_accessor :ResourceType, :ResourceId

        def initialize(resourcetype=nil, resourceid=nil)
          @ResourceType = resourcetype
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
        end
      end

      # 编辑的数据内容
      class DeliverServerItem < TencentCloud::Common::AbstractModel
        # @param ID: <p>服务器id  (创建时忽略)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ID: Integer
        # @param Name: <p>服务器名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Type: <p>转发服务器地址类型 4:syslog, 2:kafka, 3:http(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param Description: <p>服务器描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param TargetSyslogAddress: <p>syslog服务器地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetSyslogAddress: String
        # @param TargetSyslogProtocol: <p>syslog协议类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetSyslogProtocol: String
        # @param TargetSyslogPort: <p>syslog协议端口(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetSyslogPort: Integer
        # @param SyslogFacility: <p>syslog设备/Facility</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SyslogFacility: String
        # @param TargetKafkaAddress: <p>Kafka服务器地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetKafkaAddress: String
        # @param TargetKafkaTopic: <p>Kafka主题</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetKafkaTopic: String
        # @param KafkaVersion: <p>Kafka版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KafkaVersion: String
        # @param KafkaSaslUserName: <p>Kafka sasl用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KafkaSaslUserName: String
        # @param KafkaSaslPassword: <p>Kafka sasl密码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KafkaSaslPassword: String
        # @param TargetHttpUrl: <p>http服务器地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetHttpUrl: String
        # @param TargetHttpTimeout: <p>http服务超时时间(只支持32位)</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetHttpTimeout: Integer
        # @param ConnectorGroupId: <p>连接器分组ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectorGroupId: String
        # @param ConnectorGroupName: <p>连接器分组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectorGroupName: String
        # @param KafkaSSLEnable: <p>KAFKA是否启用SSL</p>
        # @type KafkaSSLEnable: Boolean
        # @param SSLSkipVerify: <p>跳过证书检查</p>
        # @type SSLSkipVerify: Boolean

        attr_accessor :ID, :Name, :Type, :Description, :TargetSyslogAddress, :TargetSyslogProtocol, :TargetSyslogPort, :SyslogFacility, :TargetKafkaAddress, :TargetKafkaTopic, :KafkaVersion, :KafkaSaslUserName, :KafkaSaslPassword, :TargetHttpUrl, :TargetHttpTimeout, :ConnectorGroupId, :ConnectorGroupName, :KafkaSSLEnable, :SSLSkipVerify

        def initialize(id=nil, name=nil, type=nil, description=nil, targetsyslogaddress=nil, targetsyslogprotocol=nil, targetsyslogport=nil, syslogfacility=nil, targetkafkaaddress=nil, targetkafkatopic=nil, kafkaversion=nil, kafkasaslusername=nil, kafkasaslpassword=nil, targethttpurl=nil, targethttptimeout=nil, connectorgroupid=nil, connectorgroupname=nil, kafkasslenable=nil, sslskipverify=nil)
          @ID = id
          @Name = name
          @Type = type
          @Description = description
          @TargetSyslogAddress = targetsyslogaddress
          @TargetSyslogProtocol = targetsyslogprotocol
          @TargetSyslogPort = targetsyslogport
          @SyslogFacility = syslogfacility
          @TargetKafkaAddress = targetkafkaaddress
          @TargetKafkaTopic = targetkafkatopic
          @KafkaVersion = kafkaversion
          @KafkaSaslUserName = kafkasaslusername
          @KafkaSaslPassword = kafkasaslpassword
          @TargetHttpUrl = targethttpurl
          @TargetHttpTimeout = targethttptimeout
          @ConnectorGroupId = connectorgroupid
          @ConnectorGroupName = connectorgroupname
          @KafkaSSLEnable = kafkasslenable
          @SSLSkipVerify = sslskipverify
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @Type = params['Type']
          @Description = params['Description']
          @TargetSyslogAddress = params['TargetSyslogAddress']
          @TargetSyslogProtocol = params['TargetSyslogProtocol']
          @TargetSyslogPort = params['TargetSyslogPort']
          @SyslogFacility = params['SyslogFacility']
          @TargetKafkaAddress = params['TargetKafkaAddress']
          @TargetKafkaTopic = params['TargetKafkaTopic']
          @KafkaVersion = params['KafkaVersion']
          @KafkaSaslUserName = params['KafkaSaslUserName']
          @KafkaSaslPassword = params['KafkaSaslPassword']
          @TargetHttpUrl = params['TargetHttpUrl']
          @TargetHttpTimeout = params['TargetHttpTimeout']
          @ConnectorGroupId = params['ConnectorGroupId']
          @ConnectorGroupName = params['ConnectorGroupName']
          @KafkaSSLEnable = params['KafkaSSLEnable']
          @SSLSkipVerify = params['SSLSkipVerify']
        end
      end

      # 数据
      class DeliveryStrategyData < TencentCloud::Common::AbstractModel
        # @param Data: <p>数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DeliveryStrategyItem`

        attr_accessor :Data

        def initialize(data=nil)
          @Data = data
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeliveryStrategyItem.new
            @Data.deserialize(params['Data'])
          end
        end
      end

      # 数据
      class DeliveryStrategyItem < TencentCloud::Common::AbstractModel
        # @param Name: <p>策略名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Type: <p>转发方式 0:syslog, 2:kafka, 3:http(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param LogTypes: <p>转发日志类型列表 身份安全:&quot;040201000000&quot;,资源访问日志:&quot;040203000000&quot;,客户端操作日志:&quot;040202000000&quot;,终端安全日志:&quot;040205000000&quot;,终端管控日志:&quot;040206000000&quot;,终端合规日志:&quot;040207000000&quot;,license授权日志:&quot;040212000000&quot;</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogTypes: Array
        # @param ConfigName: <p>转发配置服务器名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigName: String
        # @param Description: <p>策略描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param ID: <p>转发策略id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ID: Integer
        # @param ConfigId: <p>转发服务器id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigId: Integer

        attr_accessor :Name, :Type, :LogTypes, :ConfigName, :Description, :ID, :ConfigId

        def initialize(name=nil, type=nil, logtypes=nil, configname=nil, description=nil, id=nil, configid=nil)
          @Name = name
          @Type = type
          @LogTypes = logtypes
          @ConfigName = configname
          @Description = description
          @ID = id
          @ConfigId = configid
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @LogTypes = params['LogTypes']
          @ConfigName = params['ConfigName']
          @Description = params['Description']
          @ID = params['ID']
          @ConfigId = params['ConfigId']
        end
      end

      # 多OU组信息
      class DescribeAccountAccountGroupsData < TencentCloud::Common::AbstractModel
        # @param AccountGroupId: <p>组Id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupId: Integer
        # @param AccountGroupName: <p>组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupName: String
        # @param MasterFlag: <p>主组标识(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MasterFlag: Integer
        # @param AccountGroupNamePaths: <p>组路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupNamePaths: Array
        # @param AccountGroupPathIds: <p>组路径Id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupPathIds: Array

        attr_accessor :AccountGroupId, :AccountGroupName, :MasterFlag, :AccountGroupNamePaths, :AccountGroupPathIds

        def initialize(accountgroupid=nil, accountgroupname=nil, masterflag=nil, accountgroupnamepaths=nil, accountgrouppathids=nil)
          @AccountGroupId = accountgroupid
          @AccountGroupName = accountgroupname
          @MasterFlag = masterflag
          @AccountGroupNamePaths = accountgroupnamepaths
          @AccountGroupPathIds = accountgrouppathids
        end

        def deserialize(params)
          @AccountGroupId = params['AccountGroupId']
          @AccountGroupName = params['AccountGroupName']
          @MasterFlag = params['MasterFlag']
          @AccountGroupNamePaths = params['AccountGroupNamePaths']
          @AccountGroupPathIds = params['AccountGroupPathIds']
        end
      end

      # 账号分组信息
      class DescribeAccountGroupsData < TencentCloud::Common::AbstractModel
        # @param NamePath: <p>账号分组名全路径，点分格式</p>
        # @type NamePath: String
        # @param IdPathArr: <p>账号分组ID全路径，数组格式</p>
        # @type IdPathArr: Array
        # @param ExtraInfo: <p>扩展信息</p>
        # @type ExtraInfo: String
        # @param Utime: <p>最后更新时间</p>
        # @type Utime: String
        # @param ParentId: <p>父分组ID</p>
        # @type ParentId: Integer
        # @param OrgId: <p>源账号组织ID。使用第三方导入用户源时，记录该分组在源组织架构下的分组ID</p>
        # @type OrgId: String
        # @param Name: <p>分组名称</p>
        # @type Name: String
        # @param Id: <p>分组ID</p>
        # @type Id: Integer
        # @param Description: <p>分组描述</p>
        # @type Description: String
        # @param Source: <p>同步数据源</p>
        # @type Source: Integer
        # @param IdPath: <p>账号分组ID全路径，点分格式</p>
        # @type IdPath: String
        # @param Itime: <p>创建时间</p>
        # @type Itime: String
        # @param ParentOrgId: <p>父源账号组织ID。使用第三方导入用户源时，记录该分组在源组织架构下的分组ID</p>
        # @type ParentOrgId: String
        # @param ImportType: <p>导入类型</p>
        # @type ImportType: String
        # @param MiniIamId: <p>miniIAM id</p>
        # @type MiniIamId: String
        # @param UserTotal: <p>该分组下含子组的所有用户总数</p>
        # @type UserTotal: Integer
        # @param IsLeaf: <p>是否叶子节点</p>
        # @type IsLeaf: Boolean
        # @param ReadOnly: <p>是否该账户的直接权限</p>
        # @type ReadOnly: Boolean
        # @param LatestSyncResult: <p>最新一次同步任务的结果</p>
        # @type LatestSyncResult: String
        # @param LatestSyncTime: <p>最新一次同步任务的结束时间</p>
        # @type LatestSyncTime: String
        # @param NamePathArr: <p>分组名称数组</p>
        # @type NamePathArr: Array

        attr_accessor :NamePath, :IdPathArr, :ExtraInfo, :Utime, :ParentId, :OrgId, :Name, :Id, :Description, :Source, :IdPath, :Itime, :ParentOrgId, :ImportType, :MiniIamId, :UserTotal, :IsLeaf, :ReadOnly, :LatestSyncResult, :LatestSyncTime, :NamePathArr

        def initialize(namepath=nil, idpatharr=nil, extrainfo=nil, utime=nil, parentid=nil, orgid=nil, name=nil, id=nil, description=nil, source=nil, idpath=nil, itime=nil, parentorgid=nil, importtype=nil, miniiamid=nil, usertotal=nil, isleaf=nil, readonly=nil, latestsyncresult=nil, latestsynctime=nil, namepatharr=nil)
          @NamePath = namepath
          @IdPathArr = idpatharr
          @ExtraInfo = extrainfo
          @Utime = utime
          @ParentId = parentid
          @OrgId = orgid
          @Name = name
          @Id = id
          @Description = description
          @Source = source
          @IdPath = idpath
          @Itime = itime
          @ParentOrgId = parentorgid
          @ImportType = importtype
          @MiniIamId = miniiamid
          @UserTotal = usertotal
          @IsLeaf = isleaf
          @ReadOnly = readonly
          @LatestSyncResult = latestsyncresult
          @LatestSyncTime = latestsynctime
          @NamePathArr = namepatharr
        end

        def deserialize(params)
          @NamePath = params['NamePath']
          @IdPathArr = params['IdPathArr']
          @ExtraInfo = params['ExtraInfo']
          @Utime = params['Utime']
          @ParentId = params['ParentId']
          @OrgId = params['OrgId']
          @Name = params['Name']
          @Id = params['Id']
          @Description = params['Description']
          @Source = params['Source']
          @IdPath = params['IdPath']
          @Itime = params['Itime']
          @ParentOrgId = params['ParentOrgId']
          @ImportType = params['ImportType']
          @MiniIamId = params['MiniIamId']
          @UserTotal = params['UserTotal']
          @IsLeaf = params['IsLeaf']
          @ReadOnly = params['ReadOnly']
          @LatestSyncResult = params['LatestSyncResult']
          @LatestSyncTime = params['LatestSyncTime']
          @NamePathArr = params['NamePathArr']
        end
      end

      # 账户分组详情响应数据
      class DescribeAccountGroupsPageResp < TencentCloud::Common::AbstractModel
        # @param Items: <p>账户分组响应对象集合</p>
        # @type Items: Array
        # @param Page: 分页公共对象
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`

        attr_accessor :Items, :Page

        def initialize(items=nil, page=nil)
          @Items = items
          @Page = page
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describeaccountgroupsdata_tmp = DescribeAccountGroupsData.new
              describeaccountgroupsdata_tmp.deserialize(i)
              @Items << describeaccountgroupsdata_tmp
            end
          end
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
        end
      end

      # DescribeAccountGroups请求参数结构体
      class DescribeAccountGroupsRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: <p>管理域ID，用于表示管理员当前所处的管辖范围。若企业未进行管理域的划分，可直接传入根域&quot;1&quot;，此时表示针对当前企业的全部设备和账号进行接口CRUD。若企业配置了管理域划分，可结合当前管理员有权限管辖的域，传入对应的域 ID，域 ID 对应数值在页面「系统通用设置」-「管理员及权限」-「管理域列表」-“域ID”列</p>
        # @type DomainInstanceId: String
        # @param Deepin: （仅SaaS版本适用）搜索范围：0-仅当前分组的直接子组，1-当前分组的所有子组。默认为0。
        # @type Deepin: Integer
        # @param Condition: 查询条件

        # 过滤参数
        # 1、Name，string类型，按分组名过滤
        # 是否必填：否
        # 操作符: like

        # 排序条件
        # 1、Itime，string类型，按分组创建时间排序
        # 是否必填：否
        # 2、Utime，string类型，按分组更新时间排序
        # 是否必填：否
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param ParentId: 父分组ID，获取该分组下的子组信息。默认查询全网根分组下子组信息。
        # @type ParentId: Integer

        attr_accessor :DomainInstanceId, :Deepin, :Condition, :ParentId

        def initialize(domaininstanceid=nil, deepin=nil, condition=nil, parentid=nil)
          @DomainInstanceId = domaininstanceid
          @Deepin = deepin
          @Condition = condition
          @ParentId = parentid
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          @Deepin = params['Deepin']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @ParentId = params['ParentId']
        end
      end

      # DescribeAccountGroups返回参数结构体
      class DescribeAccountGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 账号分组详情响应数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeAccountGroupsPageResp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeAccountGroupsPageResp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 数据集
      class DescribeAccountResourcesData < TencentCloud::Common::AbstractModel
        # @param Items: 资源对象
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Items

        def initialize(items=nil)
          @Items = items
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describeaccountresourcesitems_tmp = DescribeAccountResourcesItems.new
              describeaccountresourcesitems_tmp.deserialize(i)
              @Items << describeaccountresourcesitems_tmp
            end
          end
        end
      end

      # 资源对象
      class DescribeAccountResourcesItems < TencentCloud::Common::AbstractModel
        # @param AreaId: 资源组id(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AreaId: Integer
        # @param Description: 描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param ResourceType: 资源类型(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceType: Integer
        # @param ResourceId: 资源id(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceId: Integer
        # @param FromSourceId: 一般同id字段相同(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FromSourceId: Integer
        # @param IsInherited: 是否继承过来的资源
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsInherited: Boolean
        # @param ExpireTime: 资源过期时间(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireTime: Integer
        # @param NamePath: 账户组的namepath
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NamePath: String
        # @param AccessType: 访问类型:0-NGN 1-web(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessType: Integer
        # @param ResourceName: 资源名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceName: String
        # @param IsInheritedSwitch: 继承开关状态(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsInheritedSwitch: Integer
        # @param Id: 关系id(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param AreaName: <p>所属资源组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AreaName: String

        attr_accessor :AreaId, :Description, :ResourceType, :ResourceId, :FromSourceId, :IsInherited, :ExpireTime, :NamePath, :AccessType, :ResourceName, :IsInheritedSwitch, :Id, :AreaName

        def initialize(areaid=nil, description=nil, resourcetype=nil, resourceid=nil, fromsourceid=nil, isinherited=nil, expiretime=nil, namepath=nil, accesstype=nil, resourcename=nil, isinheritedswitch=nil, id=nil, areaname=nil)
          @AreaId = areaid
          @Description = description
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @FromSourceId = fromsourceid
          @IsInherited = isinherited
          @ExpireTime = expiretime
          @NamePath = namepath
          @AccessType = accesstype
          @ResourceName = resourcename
          @IsInheritedSwitch = isinheritedswitch
          @Id = id
          @AreaName = areaname
        end

        def deserialize(params)
          @AreaId = params['AreaId']
          @Description = params['Description']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @FromSourceId = params['FromSourceId']
          @IsInherited = params['IsInherited']
          @ExpireTime = params['ExpireTime']
          @NamePath = params['NamePath']
          @AccessType = params['AccessType']
          @ResourceName = params['ResourceName']
          @IsInheritedSwitch = params['IsInheritedSwitch']
          @Id = params['Id']
          @AreaName = params['AreaName']
        end
      end

      # 列表账户虚拟组分页数据集
      class DescribeAccountVirtualGroupsData < TencentCloud::Common::AbstractModel
        # @param Id: <p>id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param AccountGroupId: <p>分组id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupId: Integer
        # @param Name: <p>账户虚拟组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param SourceType: <p>源类型，手动、自动(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceType: Integer
        # @param ExtraInfo: <p>扩展信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraInfo: String
        # @param UserTotal: <p>用户总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserTotal: Integer
        # @param Itime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Itime: String
        # @param Utime: <p>最后更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Utime: String

        attr_accessor :Id, :AccountGroupId, :Name, :Description, :SourceType, :ExtraInfo, :UserTotal, :Itime, :Utime

        def initialize(id=nil, accountgroupid=nil, name=nil, description=nil, sourcetype=nil, extrainfo=nil, usertotal=nil, itime=nil, utime=nil)
          @Id = id
          @AccountGroupId = accountgroupid
          @Name = name
          @Description = description
          @SourceType = sourcetype
          @ExtraInfo = extrainfo
          @UserTotal = usertotal
          @Itime = itime
          @Utime = utime
        end

        def deserialize(params)
          @Id = params['Id']
          @AccountGroupId = params['AccountGroupId']
          @Name = params['Name']
          @Description = params['Description']
          @SourceType = params['SourceType']
          @ExtraInfo = params['ExtraInfo']
          @UserTotal = params['UserTotal']
          @Itime = params['Itime']
          @Utime = params['Utime']
        end
      end

      # 业务响应数据
      class DescribeAccountVirtualGroupsPageData < TencentCloud::Common::AbstractModel
        # @param Page: <p>分页公共对象</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Items: <p>列表账户虚拟组分页数据集</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Page, :Items

        def initialize(page=nil, items=nil)
          @Page = page
          @Items = items
        end

        def deserialize(params)
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describeaccountvirtualgroupsdata_tmp = DescribeAccountVirtualGroupsData.new
              describeaccountvirtualgroupsdata_tmp.deserialize(i)
              @Items << describeaccountvirtualgroupsdata_tmp
            end
          end
        end
      end

      # DescribeAccountVirtualGroups请求参数结构体
      class DescribeAccountVirtualGroupsRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: <p>管理域ID，用于表示管理员当前所处的管辖范围。若企业未进行管理域的划分，可直接传入根域&quot;1&quot;，此时表示针对当前企业的全部设备和账号进行接口CRUD。若企业配置了管理域划分，可结合当前管理员有权限管辖的域，传入对应的域 ID，域 ID 对应数值在页面「系统通用设置」-「管理员及权限」-「管理域列表」-“域ID”列</p>
        # @type DomainInstanceId: String
        # @param Condition: <p>过滤条件、分页参数</p><li>Name - String - 是否必填：否 - 操作符: eq,like  - 排序支持：否- 按账号虚拟组名称过滤。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param AccountGroupId: <p>顶层目录分组ID，表示要查询哪个目录下的虚拟组</p>
        # @type AccountGroupId: Integer

        attr_accessor :DomainInstanceId, :Condition, :AccountGroupId

        def initialize(domaininstanceid=nil, condition=nil, accountgroupid=nil)
          @DomainInstanceId = domaininstanceid
          @Condition = condition
          @AccountGroupId = accountgroupid
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @AccountGroupId = params['AccountGroupId']
        end
      end

      # DescribeAccountVirtualGroups返回参数结构体
      class DescribeAccountVirtualGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>业务响应数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeAccountVirtualGroupsPageData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeAccountVirtualGroupsPageData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 业务响应数据
      class DescribeAggrSoftCategorySoftListData < TencentCloud::Common::AbstractModel
        # @param Page: 分页公共对象
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Total: 总数(只支持32位)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param AggrSoftCategorySoftList: 行数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AggrSoftCategorySoftList: Array

        attr_accessor :Page, :Total, :AggrSoftCategorySoftList

        def initialize(page=nil, total=nil, aggrsoftcategorysoftlist=nil)
          @Page = page
          @Total = total
          @AggrSoftCategorySoftList = aggrsoftcategorysoftlist
        end

        def deserialize(params)
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
          @Total = params['Total']
          unless params['AggrSoftCategorySoftList'].nil?
            @AggrSoftCategorySoftList = []
            params['AggrSoftCategorySoftList'].each do |i|
              aggrcategorysoftdetailrow_tmp = AggrCategorySoftDetailRow.new
              aggrcategorysoftdetailrow_tmp.deserialize(i)
              @AggrSoftCategorySoftList << aggrcategorysoftdetailrow_tmp
            end
          end
        end
      end

      # DescribeAggrSoftCategorySoftList请求参数结构体
      class DescribeAggrSoftCategorySoftListRequest < TencentCloud::Common::AbstractModel
        # @param Condition: 过滤条件、分页参数<li>Name - String - 过滤支持：是 - 操作符:eq,neq,like,ilike,nlike - 排序支持：是 - 按类别名称过滤或排序。</li><li>CorpName - String - 过滤支持：是 - 操作符:eq,neq,like,ilike,nlike - 排序支持：是 - 按CorpName过滤或排序。</li><li>Version - String - 过滤支持：否 - 操作符:eq,like - 排序支持：是 - 按版本排序。</li><li>InstalledDeviceCount - int - 过滤支持：否 - 操作符:eq,like - 排序支持：是 - 按安装设备数量排序。</li><li>GenuineRate - float - 过滤支持：否 - 操作符:eq,like - 排序支持：是 - 按正版率排序。</li><li>AuthNum - int - 过滤支持：否 - 操作符:eq,like - 排序支持：是 - 按授权数量排序。</li><li>CategoryNamePath - String - 过滤支持：否 - 操作符:eq,like - 排序支持：是 - 按类别路径名排序。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param OsType: 操作系统类型（0: win，1：linux，2: mac，4：android，5：ios 默认值0）
        # @type OsType: Integer

        attr_accessor :Condition, :OsType

        def initialize(condition=nil, ostype=nil)
          @Condition = condition
          @OsType = ostype
        end

        def deserialize(params)
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @OsType = params['OsType']
        end
      end

      # DescribeAggrSoftCategorySoftList返回参数结构体
      class DescribeAggrSoftCategorySoftListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeAggrSoftCategorySoftListData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeAggrSoftCategorySoftListData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 聚合软件详情数据
      class DescribeAggrSoftDetailData < TencentCloud::Common::AbstractModel
        # @param Name: 软件名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param OsType: 平台
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OsType: Integer
        # @param PiracyRisk: 盗版风险
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyRisk: Integer
        # @param Corp: 厂商
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Corp: String
        # @param SoftVersionDist: 已安装版本分布
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SoftVersionDist: Array
        # @param PiracyVersionDist: 盗版版本安装
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyVersionDist: Array
        # @param InstalledDeviceNum: 安装设备数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstalledDeviceNum: Integer
        # @param PiracyInstalledDeviceNum: 盗版安装设备数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyInstalledDeviceNum: Integer
        # @param InstalledUserNum: 安装用户数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstalledUserNum: Integer
        # @param PiracyInstalledUserNum: 盗版安装用户数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyInstalledUserNum: Integer
        # @param AuthNum: 授权数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthNum: Integer
        # @param GenuineRate: 正版率
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GenuineRate: Float
        # @param UpgradableDeviceNum: 有新版本可升级的设备数量
        # @type UpgradableDeviceNum: Integer
        # @param UpgradableVersions: 当前可升级的最新版本信息, 每一项均为json字符串
        # @type UpgradableVersions: Array

        attr_accessor :Name, :OsType, :PiracyRisk, :Corp, :SoftVersionDist, :PiracyVersionDist, :InstalledDeviceNum, :PiracyInstalledDeviceNum, :InstalledUserNum, :PiracyInstalledUserNum, :AuthNum, :GenuineRate, :UpgradableDeviceNum, :UpgradableVersions

        def initialize(name=nil, ostype=nil, piracyrisk=nil, corp=nil, softversiondist=nil, piracyversiondist=nil, installeddevicenum=nil, piracyinstalleddevicenum=nil, installedusernum=nil, piracyinstalledusernum=nil, authnum=nil, genuinerate=nil, upgradabledevicenum=nil, upgradableversions=nil)
          @Name = name
          @OsType = ostype
          @PiracyRisk = piracyrisk
          @Corp = corp
          @SoftVersionDist = softversiondist
          @PiracyVersionDist = piracyversiondist
          @InstalledDeviceNum = installeddevicenum
          @PiracyInstalledDeviceNum = piracyinstalleddevicenum
          @InstalledUserNum = installedusernum
          @PiracyInstalledUserNum = piracyinstalledusernum
          @AuthNum = authnum
          @GenuineRate = genuinerate
          @UpgradableDeviceNum = upgradabledevicenum
          @UpgradableVersions = upgradableversions
        end

        def deserialize(params)
          @Name = params['Name']
          @OsType = params['OsType']
          @PiracyRisk = params['PiracyRisk']
          @Corp = params['Corp']
          unless params['SoftVersionDist'].nil?
            @SoftVersionDist = []
            params['SoftVersionDist'].each do |i|
              softversionandnum_tmp = SoftVersionAndNum.new
              softversionandnum_tmp.deserialize(i)
              @SoftVersionDist << softversionandnum_tmp
            end
          end
          unless params['PiracyVersionDist'].nil?
            @PiracyVersionDist = []
            params['PiracyVersionDist'].each do |i|
              softversionandnum_tmp = SoftVersionAndNum.new
              softversionandnum_tmp.deserialize(i)
              @PiracyVersionDist << softversionandnum_tmp
            end
          end
          @InstalledDeviceNum = params['InstalledDeviceNum']
          @PiracyInstalledDeviceNum = params['PiracyInstalledDeviceNum']
          @InstalledUserNum = params['InstalledUserNum']
          @PiracyInstalledUserNum = params['PiracyInstalledUserNum']
          @AuthNum = params['AuthNum']
          @GenuineRate = params['GenuineRate']
          @UpgradableDeviceNum = params['UpgradableDeviceNum']
          @UpgradableVersions = params['UpgradableVersions']
        end
      end

      # DescribeAggrSoftDetail请求参数结构体
      class DescribeAggrSoftDetailRequest < TencentCloud::Common::AbstractModel
        # @param Name: 软件名称
        # @type Name: String
        # @param OsType: 操作系统
        # @type OsType: Integer

        attr_accessor :Name, :OsType

        def initialize(name=nil, ostype=nil)
          @Name = name
          @OsType = ostype
        end

        def deserialize(params)
          @Name = params['Name']
          @OsType = params['OsType']
        end
      end

      # DescribeAggrSoftDetail返回参数结构体
      class DescribeAggrSoftDetailResponse < TencentCloud::Common::AbstractModel
        # @param Data: 数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeAggrSoftDetailData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeAggrSoftDetailData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 聚合软件-已安装终端列表
      class DescribeAggrSoftDeviceListData < TencentCloud::Common::AbstractModel
        # @param Page: 分页公共对象
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Total: 总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param AggrSoftDeviceList: 详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AggrSoftDeviceList: Array

        attr_accessor :Page, :Total, :AggrSoftDeviceList

        def initialize(page=nil, total=nil, aggrsoftdevicelist=nil)
          @Page = page
          @Total = total
          @AggrSoftDeviceList = aggrsoftdevicelist
        end

        def deserialize(params)
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
          @Total = params['Total']
          unless params['AggrSoftDeviceList'].nil?
            @AggrSoftDeviceList = []
            params['AggrSoftDeviceList'].each do |i|
              aggrsoftdevicerow_tmp = AggrSoftDeviceRow.new
              aggrsoftdevicerow_tmp.deserialize(i)
              @AggrSoftDeviceList << aggrsoftdevicerow_tmp
            end
          end
        end
      end

      # DescribeAggrSoftDeviceList请求参数结构体
      class DescribeAggrSoftDeviceListRequest < TencentCloud::Common::AbstractModel
        # @param Condition: 过滤条件
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param Name: 软件名
        # @type Name: String
        # @param OsType: 0:win 2:mac
        # @type OsType: Integer
        # @param GroupId: 分组ID
        # @type GroupId: Integer
        # @param GroupType: 分组类型 1-终端分组 2-组织架构(账号分组) 3/4-虚拟分组
        # @type GroupType: Integer

        attr_accessor :Condition, :Name, :OsType, :GroupId, :GroupType

        def initialize(condition=nil, name=nil, ostype=nil, groupid=nil, grouptype=nil)
          @Condition = condition
          @Name = name
          @OsType = ostype
          @GroupId = groupid
          @GroupType = grouptype
        end

        def deserialize(params)
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @Name = params['Name']
          @OsType = params['OsType']
          @GroupId = params['GroupId']
          @GroupType = params['GroupType']
        end
      end

      # DescribeAggrSoftDeviceList返回参数结构体
      class DescribeAggrSoftDeviceListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 已安装终端列表
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeAggrSoftDeviceListData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeAggrSoftDeviceListData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 业务资源列表数据对象集合
      class DescribeBusinessResourceData < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>业务资源id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceId: Integer
        # @param ServiceName: <p>业务资源名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceName: String
        # @param ServiceType: <p>资源类型:ip,domain,ip_section，对应ip，域名，ip段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceType: String
        # @param ServiceAddress: <p>业务资源地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceAddress: String
        # @param ServicePort: <p>业务资源端口 all,1-65535</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServicePort: String
        # @param CreateTime: <p>业务资源创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>业务资源最后修改时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param Remark: <p>说明字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param AreaId: <p>资源模块ID(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AreaId: Integer
        # @param SmartGateIds: <p>零信任网关id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SmartGateIds: Array
        # @param Protocol: <p>业务资源协议类型,3：所有,2：UDP，1：TCP(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Protocol: Integer
        # @param Levels: <p>业务资源等级(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Levels: Integer
        # @param SmartGateNames: <p>零信任网关名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SmartGateNames: String
        # @param DirectConn: <p>网关连通性(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DirectConn: Integer
        # @param DetectState: <p>网关连通性状态(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DetectState: Integer
        # @param DetectInfo: <p>网关连通性信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DetectInfo: String
        # @param DetectTime: <p>网关连通性创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DetectTime: String
        # @param ConnectorGroupId: <p>绑定的连接器组Id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectorGroupId: String
        # @param ConnectorGroupName: <p>绑定的连接器组的名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectorGroupName: String
        # @param ReachableTime: <p>资源连通性可达最后的检测时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReachableTime: String
        # @param ReachableState: <p>资源连通性可达状态,0：未检测，1：未连通，2：已连通</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReachableState: Integer
        # @param AccessType: <p>访问类型:0-NGN 1-web(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessType: Integer
        # @param BackendScheme: <p>web资源-后端协议</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackendScheme: String
        # @param BackendPath: <p>web资源-后端路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackendPath: String
        # @param FrontScheme: <p>web资源-前端协议</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrontScheme: String
        # @param FrontHost: <p>web资源-前端host</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrontHost: String
        # @param FrontPort: <p>web资源-前端host(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrontPort: Integer
        # @param FrontPath: <p>web资源-前端路径 默认&quot;/&quot;</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrontPath: String
        # @param DisableFront: <p>web资源-是否禁用外网访问：0-可通过外网访问 1-不能通过外网访问(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisableFront: Integer
        # @param CustomDomain: <p>web资源-租户自定义域名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomDomain: String
        # @param CustomHost: <p>web资源-自定义host</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomHost: String
        # @param CnameStatus: <p>web资源-Cname状态(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CnameStatus: Integer
        # @param CertificateId: <p>web资源-关联证书ID(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CertificateId: Integer
        # @param WebGwResourceType: <p>web资源类型：0-应用 1-API(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WebGwResourceType: Integer
        # @param APISecretId: <p>web资源-如果选择API类型资源，则需要配置密钥(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type APISecretId: Integer
        # @param AreaName: <p>所属资源组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AreaName: String
        # @param SSLCertId: <p>web资源-前端协议是HTTPS类型，需要配置证书</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SSLCertId: String
        # @param EnableDependentAddr: <p>web资源-是否启用依赖地址：0-不启用 1-启用(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableDependentAddr: Integer
        # @param DependentAddr: <p>web资源-依赖地址的后端服务器地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependentAddr: String
        # @param WebGwNoAuth: <p>web免鉴权：1-鉴权 2-免鉴权</p>
        # @type WebGwNoAuth: Integer
        # @param ConnectorGroupType: <p>通道类型</p><p>枚举值：</p><ul><li>vpc： vpc类型</li><li>native： 专线类型</li></ul><p>默认值：native</p>
        # @type ConnectorGroupType: String
        # @param DomainSuffix: <p>域名后缀</p>
        # @type DomainSuffix: String
        # @param ConnectivityCheckSwitch: <p>连通性检查开关，0-关闭 1-开启，默认1(只支持32位)</p>
        # @type ConnectivityCheckSwitch: Integer
        # @param ConnectivityCheckInterval: <p>连通性检查测试间隔数值，最小为1，默认1(只支持32位)</p>
        # @type ConnectivityCheckInterval: Integer
        # @param ConnectivityCheckIntervalUnit: <p>连通性检查测试间隔单位 minutes/hours/days，默认hours</p>
        # @type ConnectivityCheckIntervalUnit: String
        # @param URLAuditState: <p>URL审计开关：0-关闭 1-开启，默认0</p>
        # @type URLAuditState: Integer
        # @param URLAuditId: <p>URL审计证书ID列表，多个用分号分隔</p>
        # @type URLAuditId: String
        # @param URLPath: <p>URL审计路径，多个用分号分隔</p>
        # @type URLPath: String
        # @param ReachableType: <p>检测方式：0-未检测 1-主动 2-流量</p>
        # @type ReachableType: Integer
        # @param APISecretName: <p>API密钥名称</p>
        # @type APISecretName: String
        # @param APISecretKey: <p>API密钥Key</p>
        # @type APISecretKey: String
        # @param EnableSensitiveRes: <p>是否为敏感资源：0-否 1-是</p>
        # @type EnableSensitiveRes: Integer
        # @param EnableIPPolicy: <p>用户接入IP限制开关：0-不启用 1-启用</p>
        # @type EnableIPPolicy: Integer
        # @param IPPolicyAttr: <p>IP分组属性：0-白名单 1-黑名单</p>
        # @type IPPolicyAttr: Integer
        # @param IPPolicyIds: <p>IP分组ID列表</p>
        # @type IPPolicyIds: Array
        # @param IPPolicyNames: <p>IP分组名称（分号分隔）</p>
        # @type IPPolicyNames: String
        # @param EnableUserAgent: <p>访问浏览器规则开关：0-不启用 1-启用</p>
        # @type EnableUserAgent: Integer
        # @param UserAgentAttr: <p>浏览器规则属性：0-白名单 1-黑名单</p>
        # @type UserAgentAttr: Integer
        # @param UserAgentIds: <p>浏览器规则ID列表</p>
        # @type UserAgentIds: Array
        # @param UserAgentNames: <p>浏览器规则名称（分号分隔）</p>
        # @type UserAgentNames: String

        attr_accessor :ServiceId, :ServiceName, :ServiceType, :ServiceAddress, :ServicePort, :CreateTime, :UpdateTime, :Remark, :AreaId, :SmartGateIds, :Protocol, :Levels, :SmartGateNames, :DirectConn, :DetectState, :DetectInfo, :DetectTime, :ConnectorGroupId, :ConnectorGroupName, :ReachableTime, :ReachableState, :AccessType, :BackendScheme, :BackendPath, :FrontScheme, :FrontHost, :FrontPort, :FrontPath, :DisableFront, :CustomDomain, :CustomHost, :CnameStatus, :CertificateId, :WebGwResourceType, :APISecretId, :AreaName, :SSLCertId, :EnableDependentAddr, :DependentAddr, :WebGwNoAuth, :ConnectorGroupType, :DomainSuffix, :ConnectivityCheckSwitch, :ConnectivityCheckInterval, :ConnectivityCheckIntervalUnit, :URLAuditState, :URLAuditId, :URLPath, :ReachableType, :APISecretName, :APISecretKey, :EnableSensitiveRes, :EnableIPPolicy, :IPPolicyAttr, :IPPolicyIds, :IPPolicyNames, :EnableUserAgent, :UserAgentAttr, :UserAgentIds, :UserAgentNames

        def initialize(serviceid=nil, servicename=nil, servicetype=nil, serviceaddress=nil, serviceport=nil, createtime=nil, updatetime=nil, remark=nil, areaid=nil, smartgateids=nil, protocol=nil, levels=nil, smartgatenames=nil, directconn=nil, detectstate=nil, detectinfo=nil, detecttime=nil, connectorgroupid=nil, connectorgroupname=nil, reachabletime=nil, reachablestate=nil, accesstype=nil, backendscheme=nil, backendpath=nil, frontscheme=nil, fronthost=nil, frontport=nil, frontpath=nil, disablefront=nil, customdomain=nil, customhost=nil, cnamestatus=nil, certificateid=nil, webgwresourcetype=nil, apisecretid=nil, areaname=nil, sslcertid=nil, enabledependentaddr=nil, dependentaddr=nil, webgwnoauth=nil, connectorgrouptype=nil, domainsuffix=nil, connectivitycheckswitch=nil, connectivitycheckinterval=nil, connectivitycheckintervalunit=nil, urlauditstate=nil, urlauditid=nil, urlpath=nil, reachabletype=nil, apisecretname=nil, apisecretkey=nil, enablesensitiveres=nil, enableippolicy=nil, ippolicyattr=nil, ippolicyids=nil, ippolicynames=nil, enableuseragent=nil, useragentattr=nil, useragentids=nil, useragentnames=nil)
          @ServiceId = serviceid
          @ServiceName = servicename
          @ServiceType = servicetype
          @ServiceAddress = serviceaddress
          @ServicePort = serviceport
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Remark = remark
          @AreaId = areaid
          @SmartGateIds = smartgateids
          @Protocol = protocol
          @Levels = levels
          @SmartGateNames = smartgatenames
          @DirectConn = directconn
          @DetectState = detectstate
          @DetectInfo = detectinfo
          @DetectTime = detecttime
          @ConnectorGroupId = connectorgroupid
          @ConnectorGroupName = connectorgroupname
          @ReachableTime = reachabletime
          @ReachableState = reachablestate
          @AccessType = accesstype
          @BackendScheme = backendscheme
          @BackendPath = backendpath
          @FrontScheme = frontscheme
          @FrontHost = fronthost
          @FrontPort = frontport
          @FrontPath = frontpath
          @DisableFront = disablefront
          @CustomDomain = customdomain
          @CustomHost = customhost
          @CnameStatus = cnamestatus
          @CertificateId = certificateid
          @WebGwResourceType = webgwresourcetype
          @APISecretId = apisecretid
          @AreaName = areaname
          @SSLCertId = sslcertid
          @EnableDependentAddr = enabledependentaddr
          @DependentAddr = dependentaddr
          @WebGwNoAuth = webgwnoauth
          @ConnectorGroupType = connectorgrouptype
          @DomainSuffix = domainsuffix
          @ConnectivityCheckSwitch = connectivitycheckswitch
          @ConnectivityCheckInterval = connectivitycheckinterval
          @ConnectivityCheckIntervalUnit = connectivitycheckintervalunit
          @URLAuditState = urlauditstate
          @URLAuditId = urlauditid
          @URLPath = urlpath
          @ReachableType = reachabletype
          @APISecretName = apisecretname
          @APISecretKey = apisecretkey
          @EnableSensitiveRes = enablesensitiveres
          @EnableIPPolicy = enableippolicy
          @IPPolicyAttr = ippolicyattr
          @IPPolicyIds = ippolicyids
          @IPPolicyNames = ippolicynames
          @EnableUserAgent = enableuseragent
          @UserAgentAttr = useragentattr
          @UserAgentIds = useragentids
          @UserAgentNames = useragentnames
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @ServiceName = params['ServiceName']
          @ServiceType = params['ServiceType']
          @ServiceAddress = params['ServiceAddress']
          @ServicePort = params['ServicePort']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Remark = params['Remark']
          @AreaId = params['AreaId']
          @SmartGateIds = params['SmartGateIds']
          @Protocol = params['Protocol']
          @Levels = params['Levels']
          @SmartGateNames = params['SmartGateNames']
          @DirectConn = params['DirectConn']
          @DetectState = params['DetectState']
          @DetectInfo = params['DetectInfo']
          @DetectTime = params['DetectTime']
          @ConnectorGroupId = params['ConnectorGroupId']
          @ConnectorGroupName = params['ConnectorGroupName']
          @ReachableTime = params['ReachableTime']
          @ReachableState = params['ReachableState']
          @AccessType = params['AccessType']
          @BackendScheme = params['BackendScheme']
          @BackendPath = params['BackendPath']
          @FrontScheme = params['FrontScheme']
          @FrontHost = params['FrontHost']
          @FrontPort = params['FrontPort']
          @FrontPath = params['FrontPath']
          @DisableFront = params['DisableFront']
          @CustomDomain = params['CustomDomain']
          @CustomHost = params['CustomHost']
          @CnameStatus = params['CnameStatus']
          @CertificateId = params['CertificateId']
          @WebGwResourceType = params['WebGwResourceType']
          @APISecretId = params['APISecretId']
          @AreaName = params['AreaName']
          @SSLCertId = params['SSLCertId']
          @EnableDependentAddr = params['EnableDependentAddr']
          @DependentAddr = params['DependentAddr']
          @WebGwNoAuth = params['WebGwNoAuth']
          @ConnectorGroupType = params['ConnectorGroupType']
          @DomainSuffix = params['DomainSuffix']
          @ConnectivityCheckSwitch = params['ConnectivityCheckSwitch']
          @ConnectivityCheckInterval = params['ConnectivityCheckInterval']
          @ConnectivityCheckIntervalUnit = params['ConnectivityCheckIntervalUnit']
          @URLAuditState = params['URLAuditState']
          @URLAuditId = params['URLAuditId']
          @URLPath = params['URLPath']
          @ReachableType = params['ReachableType']
          @APISecretName = params['APISecretName']
          @APISecretKey = params['APISecretKey']
          @EnableSensitiveRes = params['EnableSensitiveRes']
          @EnableIPPolicy = params['EnableIPPolicy']
          @IPPolicyAttr = params['IPPolicyAttr']
          @IPPolicyIds = params['IPPolicyIds']
          @IPPolicyNames = params['IPPolicyNames']
          @EnableUserAgent = params['EnableUserAgent']
          @UserAgentAttr = params['UserAgentAttr']
          @UserAgentIds = params['UserAgentIds']
          @UserAgentNames = params['UserAgentNames']
        end
      end

      # 业务资源分页返回对象
      class DescribeBusinessResourcePageRsp < TencentCloud::Common::AbstractModel
        # @param Page: 分页公共对象
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Items: 业务资源列表数据对象集合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Page, :Items

        def initialize(page=nil, items=nil)
          @Page = page
          @Items = items
        end

        def deserialize(params)
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describebusinessresourcedata_tmp = DescribeBusinessResourceData.new
              describebusinessresourcedata_tmp.deserialize(i)
              @Items << describebusinessresourcedata_tmp
            end
          end
        end
      end

      # DescribeBusinessResources请求参数结构体
      class DescribeBusinessResourcesRequest < TencentCloud::Common::AbstractModel
        # @param Condition: <p>滤条件、分页参数。分页内容不传，默认获取第1页，10条数据<br>排序条件</p><li>CreateTime - string - 是否必填：否 - 排序支持：是 - 按业务资源创建时间排序。</li><li>Levels - int - 是否必填：否 - 排序支持：是 - 按业务资源优先级排序。</li><li>ReachableState - int - 是否必填：否 - 排序支持：是 - 按业务资源连通性排序(私有化版本不支持)。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param AreaId: <p>资源模块Id</p>
        # @type AreaId: Integer
        # @param ServiceName: <p>服务名称</p>
        # @type ServiceName: String
        # @param Keywords: <p>搜索关键字</p>
        # @type Keywords: String
        # @param StartTime: <p>获取业务资源列表的开始时间，时间格式：2006-01-02</p>
        # @type StartTime: String
        # @param EndTime: <p>获取业务资源列表的结束时间，时间格式：2006-01-02</p>
        # @type EndTime: String
        # @param AccessType: <p>资源类型</p>
        # @type AccessType: String
        # @param FrontAddr: <p>web资源前端地址</p>
        # @type FrontAddr: String

        attr_accessor :Condition, :AreaId, :ServiceName, :Keywords, :StartTime, :EndTime, :AccessType, :FrontAddr

        def initialize(condition=nil, areaid=nil, servicename=nil, keywords=nil, starttime=nil, endtime=nil, accesstype=nil, frontaddr=nil)
          @Condition = condition
          @AreaId = areaid
          @ServiceName = servicename
          @Keywords = keywords
          @StartTime = starttime
          @EndTime = endtime
          @AccessType = accesstype
          @FrontAddr = frontaddr
        end

        def deserialize(params)
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @AreaId = params['AreaId']
          @ServiceName = params['ServiceName']
          @Keywords = params['Keywords']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @AccessType = params['AccessType']
          @FrontAddr = params['FrontAddr']
        end
      end

      # DescribeBusinessResources返回参数结构体
      class DescribeBusinessResourcesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>业务资源分页返回对象</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeBusinessResourcePageRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeBusinessResourcePageRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCompanyDirectoryConfig请求参数结构体
      class DescribeCompanyDirectoryConfigRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>企业目录 ID</p>
        # @type Id: Integer

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # DescribeCompanyDirectoryConfig返回参数结构体
      class DescribeCompanyDirectoryConfigResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>企业目录配置详情</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DirectoryConfigData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DirectoryConfigData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDLPEdgeNodeGroups请求参数结构体
      class DescribeDLPEdgeNodeGroupsRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Condition: 过滤条件
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`

        attr_accessor :DomainInstanceId, :Condition

        def initialize(domaininstanceid=nil, condition=nil)
          @DomainInstanceId = domaininstanceid
          @Condition = condition
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
        end
      end

      # DescribeDLPEdgeNodeGroups返回参数结构体
      class DescribeDLPEdgeNodeGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 业务响应数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDLPEdgeNodeGroupsRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDLPEdgeNodeGroupsRspData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 业务响应数据
      class DescribeDLPEdgeNodeGroupsRspData < TencentCloud::Common::AbstractModel
        # @param Items: 分组信息
        # @type Items: Array
        # @param Page: 分页信息
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`

        attr_accessor :Items, :Page

        def initialize(items=nil, page=nil)
          @Items = items
          @Page = page
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describedlpedgenodegroupsrspitem_tmp = DescribeDLPEdgeNodeGroupsRspItem.new
              describedlpedgenodegroupsrspitem_tmp.deserialize(i)
              @Items << describedlpedgenodegroupsrspitem_tmp
            end
          end
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
        end
      end

      # 节点分组信息
      class DescribeDLPEdgeNodeGroupsRspItem < TencentCloud::Common::AbstractModel
        # @param Id: <p>自增id，数据库中唯一</p>
        # @type Id: Integer
        # @param GroupName: <p>节点分组名称</p>
        # @type GroupName: String
        # @param GroupId: <p>节点分组id</p>
        # @type GroupId: String
        # @param EdgeCount: <p>包含边缘节点数量</p>
        # @type EdgeCount: Integer
        # @param GroupNameI18n: <p>分组中英文</p>
        # @type GroupNameI18n: Array

        attr_accessor :Id, :GroupName, :GroupId, :EdgeCount, :GroupNameI18n

        def initialize(id=nil, groupname=nil, groupid=nil, edgecount=nil, groupnamei18n=nil)
          @Id = id
          @GroupName = groupname
          @GroupId = groupid
          @EdgeCount = edgecount
          @GroupNameI18n = groupnamei18n
        end

        def deserialize(params)
          @Id = params['Id']
          @GroupName = params['GroupName']
          @GroupId = params['GroupId']
          @EdgeCount = params['EdgeCount']
          unless params['GroupNameI18n'].nil?
            @GroupNameI18n = []
            params['GroupNameI18n'].each do |i|
              i18nstring_tmp = I18nString.new
              i18nstring_tmp.deserialize(i)
              @GroupNameI18n << i18nstring_tmp
            end
          end
        end
      end

      # 业务响应数据
      class DescribeDLPEdgeNodesPageData < TencentCloud::Common::AbstractModel
        # @param Page: 分页信息
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Items: 节点列表
        # @type Items: Array

        attr_accessor :Page, :Items

        def initialize(page=nil, items=nil)
          @Page = page
          @Items = items
        end

        def deserialize(params)
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describedlpedgenodesrspitem_tmp = DescribeDLPEdgeNodesRspItem.new
              describedlpedgenodesrspitem_tmp.deserialize(i)
              @Items << describedlpedgenodesrspitem_tmp
            end
          end
        end
      end

      # DescribeDLPEdgeNodes请求参数结构体
      class DescribeDLPEdgeNodesRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Condition: 过滤条件、分页参数<li>EdgeNodeName - string - 是否必填：否 - 操作符: ilike  - 排序支持：否- 按节点名称过滤。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`

        attr_accessor :DomainInstanceId, :Condition

        def initialize(domaininstanceid=nil, condition=nil)
          @DomainInstanceId = domaininstanceid
          @Condition = condition
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
        end
      end

      # DescribeDLPEdgeNodes返回参数结构体
      class DescribeDLPEdgeNodesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 业务响应数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDLPEdgeNodesPageData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDLPEdgeNodesPageData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 边缘节点信息
      class DescribeDLPEdgeNodesRspItem < TencentCloud::Common::AbstractModel
        # @param Id: 自增id，数据库中唯一
        # @type Id: Integer
        # @param GroupId: 节点分组唯一id
        # @type GroupId: String
        # @param EdgeNodeId: 节点id
        # @type EdgeNodeId: String
        # @param EdgeNodeName: 节点名称
        # @type EdgeNodeName: String
        # @param IsActive: 是否活跃/连通
        # @type IsActive: Boolean
        # @param GroupName: 节点分组名称
        # @type GroupName: String
        # @param Ip: 节点IP
        # @type Ip: String
        # @param Version: 节点版本
        # @type Version: String
        # @param IsUpgradeEnable: 是否支持升级连接器
        # @type IsUpgradeEnable: Boolean
        # @param UpgradeStatus: 升级状态: 0(升级中) , 1(升级失败) 或 2(升级成功)
        # @type UpgradeStatus: Integer
        # @param UpgradeDescription: 升级状态描述
        # @type UpgradeDescription: String
        # @param RuleVersion: 规则版本
        # @type RuleVersion: String

        attr_accessor :Id, :GroupId, :EdgeNodeId, :EdgeNodeName, :IsActive, :GroupName, :Ip, :Version, :IsUpgradeEnable, :UpgradeStatus, :UpgradeDescription, :RuleVersion

        def initialize(id=nil, groupid=nil, edgenodeid=nil, edgenodename=nil, isactive=nil, groupname=nil, ip=nil, version=nil, isupgradeenable=nil, upgradestatus=nil, upgradedescription=nil, ruleversion=nil)
          @Id = id
          @GroupId = groupid
          @EdgeNodeId = edgenodeid
          @EdgeNodeName = edgenodename
          @IsActive = isactive
          @GroupName = groupname
          @Ip = ip
          @Version = version
          @IsUpgradeEnable = isupgradeenable
          @UpgradeStatus = upgradestatus
          @UpgradeDescription = upgradedescription
          @RuleVersion = ruleversion
        end

        def deserialize(params)
          @Id = params['Id']
          @GroupId = params['GroupId']
          @EdgeNodeId = params['EdgeNodeId']
          @EdgeNodeName = params['EdgeNodeName']
          @IsActive = params['IsActive']
          @GroupName = params['GroupName']
          @Ip = params['Ip']
          @Version = params['Version']
          @IsUpgradeEnable = params['IsUpgradeEnable']
          @UpgradeStatus = params['UpgradeStatus']
          @UpgradeDescription = params['UpgradeDescription']
          @RuleVersion = params['RuleVersion']
        end
      end

      # 查询文件检测结果响应数据
      class DescribeDLPFileDetectResultData < TencentCloud::Common::AbstractModel
        # @param FileMd5: 提交任务时的文件md5
        # @type FileMd5: String
        # @param FileName: 提交任务时的文件名
        # @type FileName: String
        # @param Status: 状态：等待检测->正在检测->检测失败/检测成功。或任务不存在
        # @type Status: String
        # @param DetectResult: 文件检测结果，json字符串。包含文件基本信息如type，path，md5以及命中的信息。其中State为检测状态，0为待解析文件，1为检测中，2为检测完成；FileAbstract为命中的上下文摘要信息，HitRuleid是命中的规则唯一ID，HitRuleCategoryId是规则分类唯一id，HitLevel是文件的等级，HitRuleDesc是规则的名称，HitContent是具体命中的规则以及词库信息，以及命中的内容。EngineConfigVersion是当前词库版本号
        # @type DetectResult: String

        attr_accessor :FileMd5, :FileName, :Status, :DetectResult

        def initialize(filemd5=nil, filename=nil, status=nil, detectresult=nil)
          @FileMd5 = filemd5
          @FileName = filename
          @Status = status
          @DetectResult = detectresult
        end

        def deserialize(params)
          @FileMd5 = params['FileMd5']
          @FileName = params['FileName']
          @Status = params['Status']
          @DetectResult = params['DetectResult']
        end
      end

      # DescribeDLPFileDetectResult请求参数结构体
      class DescribeDLPFileDetectResultRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param QueryID: <p>查询ID，即提交送检任务接口（CreateDLPFileDetectionTask）返回的任务ID（DLPFileDetectionTaskID）</p>
        # @type QueryID: String

        attr_accessor :DomainInstanceId, :QueryID

        def initialize(domaininstanceid=nil, queryid=nil)
          @DomainInstanceId = domaininstanceid
          @QueryID = queryid
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          @QueryID = params['QueryID']
        end
      end

      # DescribeDLPFileDetectResult返回参数结构体
      class DescribeDLPFileDetectResultResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>文件鉴定任务结果数据。详情查看具体数据结构</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDLPFileDetectResultData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDLPFileDetectResultData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询文件检测结果响应数据
      class DescribeDLPFileDetectTaskResult < TencentCloud::Common::AbstractModel
        # @param FileMd5: 提交任务时的文件md5
        # @type FileMd5: String
        # @param FileName: 提交任务时的文件名
        # @type FileName: String
        # @param Status: 检测执行状态：0未执行 1等待执行 2执行中 3执行失败 4执行完成
        # @type Status: Integer
        # @param DetectResult: <p>FileAbstract:文件摘要<br>    FileAttr:文件属性<br>    FileCategory:命中分级分类 array<br>    FileContent:命中信息json(array)<br>                RuleId:规则Id<br>                RuleName:规则名称<br>                RuleLevel:规则等级<br>                Hits：命中词库内容<br>                    LibraryId：词库Id<br>                    LibraryType:词库类型<br>                    LibraryName:词库名称<br>                    Attribute: 命中属性 doc.Content文件内容|doc.FileSize文件大小|doc.Name文件名|doc.Type文件类型<br>                    String  待匹配内容<br>                    Content 命中内容<br>                HitsTotal 规则命中次数<br>    FileMd5 文件MD5<br>    FileName 文件名<br>    FileSize 文件大小<br>    FileType 文件后缀<br>    FileTypeName 文件类型名称<br>    FinalDataLevel 命中最高等级<br>    NodeId 节点唯一Id<br>    NodeIp 节点IP<br>    NodeName 节点名称<br>    OperateTime 文件操作时间<br>    Url 文件下载Url</p>
        # @type DetectResult: String
        # @param Message: 检测执行状态描述
        # @type Message: String

        attr_accessor :FileMd5, :FileName, :Status, :DetectResult, :Message

        def initialize(filemd5=nil, filename=nil, status=nil, detectresult=nil, message=nil)
          @FileMd5 = filemd5
          @FileName = filename
          @Status = status
          @DetectResult = detectresult
          @Message = message
        end

        def deserialize(params)
          @FileMd5 = params['FileMd5']
          @FileName = params['FileName']
          @Status = params['Status']
          @DetectResult = params['DetectResult']
          @Message = params['Message']
        end
      end

      # DescribeDLPFileDetectTaskResult请求参数结构体
      class DescribeDLPFileDetectTaskResultRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: <p>管理域ID，用于表示管理员当前所处的管辖范围。若企业未进行管理域的划分，可直接传入根域&quot;1&quot;，此时表示针对当前企业的全部设备和账号进行接口CRUD。若企业配置了管理域划分，可结合当前管理员有权限管辖的域，传入对应的域 ID，域 ID 对应数值在页面「系统通用设置」-「管理员及权限」-「管理域列表」-“域ID”列</p>
        # @type DomainInstanceId: String
        # @param TaskRequestId: 任务请求Id
        # @type TaskRequestId: String

        attr_accessor :DomainInstanceId, :TaskRequestId

        def initialize(domaininstanceid=nil, taskrequestid=nil)
          @DomainInstanceId = domaininstanceid
          @TaskRequestId = taskrequestid
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          @TaskRequestId = params['TaskRequestId']
        end
      end

      # DescribeDLPFileDetectTaskResult返回参数结构体
      class DescribeDLPFileDetectTaskResultResponse < TencentCloud::Common::AbstractModel
        # @param Data: 文件鉴定任务结果数据。详情查看具体数据结构
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDLPFileDetectTaskResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDLPFileDetectTaskResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeliveryServer请求参数结构体
      class DescribeDeliveryServerRequest < TencentCloud::Common::AbstractModel
        # @param ID: <p>服务器id</p>
        # @type ID: Integer

        attr_accessor :ID

        def initialize(id=nil)
          @ID = id
        end

        def deserialize(params)
          @ID = params['ID']
        end
      end

      # DescribeDeliveryServer返回参数结构体
      class DescribeDeliveryServerResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DeliverServerItem`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeliverServerItem.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeliveryStrategy请求参数结构体
      class DescribeDeliveryStrategyRequest < TencentCloud::Common::AbstractModel
        # @param ID: <p>转发策略id</p>
        # @type ID: Integer

        attr_accessor :ID

        def initialize(id=nil)
          @ID = id
        end

        def deserialize(params)
          @ID = params['ID']
        end
      end

      # DescribeDeliveryStrategy返回参数结构体
      class DescribeDeliveryStrategyResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DeliveryStrategyData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeliveryStrategyData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceChildGroups请求参数结构体
      class DescribeDeviceChildGroupsRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Condition: 过滤条件参数（字段含义请参考接口返回值）
        # - Name, 类型String，支持操作：【like，ilike】，支持排序




        # 分页参数
        # - PageNum 从1开始，小于等于0时使用默认参数
        # - PageSize 最大值5000，最好不超过100
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param ParentId: 父分组id，默认0：表示获取全网终端分组
        # @type ParentId: Integer
        # @param OsType: 系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本） ； 不传默认为0）(只支持32位)
        # @type OsType: Integer

        attr_accessor :DomainInstanceId, :Condition, :ParentId, :OsType

        def initialize(domaininstanceid=nil, condition=nil, parentid=nil, ostype=nil)
          @DomainInstanceId = domaininstanceid
          @Condition = condition
          @ParentId = parentid
          @OsType = ostype
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @ParentId = params['ParentId']
          @OsType = params['OsType']
        end
      end

      # DescribeDeviceChildGroups返回参数结构体
      class DescribeDeviceChildGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询设备组子分组详情响应结构
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDeviceChildGroupsRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDeviceChildGroupsRspData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询设备组子分组详情响应结构
      class DescribeDeviceChildGroupsRspData < TencentCloud::Common::AbstractModel
        # @param Items: 返回的数组列表
        # @type Items: Array

        attr_accessor :Items

        def initialize(items=nil)
          @Items = items
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              devicegroupdetail_tmp = DeviceGroupDetail.new
              devicegroupdetail_tmp.deserialize(i)
              @Items << devicegroupdetail_tmp
            end
          end
        end
      end

      # 终端详情响应对象集合
      class DescribeDeviceDetailListData < TencentCloud::Common::AbstractModel
        # @param UserName: <p>账号名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserName: String
        # @param ComputerName: <p>计算机名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ComputerName: String
        # @param Name: <p>名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param AccountGroupIdPath: <p>用户组IdPath</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupIdPath: String
        # @param AccountGroupId: <p>用户组id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupId: Integer
        # @param GroupNamePath: <p>终端组名path</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupNamePath: String
        # @param Ip: <p>Ip地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ip: String
        # @param AccountGroupName: <p>用户组名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupName: String
        # @param GroupIdPath: <p>终端组IdPath</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupIdPath: String
        # @param Mid: <p>唯一标识Mid</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mid: String
        # @param IoaUserName: <p>IOA账号名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IoaUserName: String
        # @param GroupId: <p>所在分组Id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupId: Integer
        # @param GroupName: <p>所在分组Name</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupName: String
        # @param Mac: <p>Mac地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mac: String
        # @param Version: <p>软件版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param AccountGroupNamePath: <p>用户组名Path</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupNamePath: String
        # @param Id: <p>列表Id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer

        attr_accessor :UserName, :ComputerName, :Name, :AccountGroupIdPath, :AccountGroupId, :GroupNamePath, :Ip, :AccountGroupName, :GroupIdPath, :Mid, :IoaUserName, :GroupId, :GroupName, :Mac, :Version, :AccountGroupNamePath, :Id

        def initialize(username=nil, computername=nil, name=nil, accountgroupidpath=nil, accountgroupid=nil, groupnamepath=nil, ip=nil, accountgroupname=nil, groupidpath=nil, mid=nil, ioausername=nil, groupid=nil, groupname=nil, mac=nil, version=nil, accountgroupnamepath=nil, id=nil)
          @UserName = username
          @ComputerName = computername
          @Name = name
          @AccountGroupIdPath = accountgroupidpath
          @AccountGroupId = accountgroupid
          @GroupNamePath = groupnamepath
          @Ip = ip
          @AccountGroupName = accountgroupname
          @GroupIdPath = groupidpath
          @Mid = mid
          @IoaUserName = ioausername
          @GroupId = groupid
          @GroupName = groupname
          @Mac = mac
          @Version = version
          @AccountGroupNamePath = accountgroupnamepath
          @Id = id
        end

        def deserialize(params)
          @UserName = params['UserName']
          @ComputerName = params['ComputerName']
          @Name = params['Name']
          @AccountGroupIdPath = params['AccountGroupIdPath']
          @AccountGroupId = params['AccountGroupId']
          @GroupNamePath = params['GroupNamePath']
          @Ip = params['Ip']
          @AccountGroupName = params['AccountGroupName']
          @GroupIdPath = params['GroupIdPath']
          @Mid = params['Mid']
          @IoaUserName = params['IoaUserName']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @Mac = params['Mac']
          @Version = params['Version']
          @AccountGroupNamePath = params['AccountGroupNamePath']
          @Id = params['Id']
        end
      end

      # 业务响应数据
      class DescribeDeviceDetailListPageData < TencentCloud::Common::AbstractModel
        # @param Items: 终端详情响应对象集合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param Page: 分页公共对象
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`

        attr_accessor :Items, :Page

        def initialize(items=nil, page=nil)
          @Items = items
          @Page = page
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describedevicedetaillistdata_tmp = DescribeDeviceDetailListData.new
              describedevicedetaillistdata_tmp.deserialize(i)
              @Items << describedevicedetaillistdata_tmp
            end
          end
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
        end
      end

      # DescribeDeviceDetailList请求参数结构体
      class DescribeDeviceDetailListRequest < TencentCloud::Common::AbstractModel
        # @param OsType: 系统类型(只支持32位)
        # @type OsType: Integer
        # @param GroupId: 终端分组id(只支持32位)
        # @type GroupId: Integer
        # @param Condition: 过滤条件、分页参数
        # <li>Name - String - 过滤支持：是 - 操作符:eq,like - 排序支持：是 。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`

        attr_accessor :OsType, :GroupId, :Condition

        def initialize(ostype=nil, groupid=nil, condition=nil)
          @OsType = ostype
          @GroupId = groupid
          @Condition = condition
        end

        def deserialize(params)
          @OsType = params['OsType']
          @GroupId = params['GroupId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
        end
      end

      # DescribeDeviceDetailList返回参数结构体
      class DescribeDeviceDetailListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 业务响应数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDeviceDetailListPageData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDeviceDetailListPageData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 终端硬件信息列表Item数据
      class DescribeDeviceHardwareInfoItem < TencentCloud::Common::AbstractModel
        # @param Id: <p>设备ID</p>
        # @type Id: Integer
        # @param Mid: <p>设备唯一标识符</p>
        # @type Mid: String
        # @param OsType: <p>OS平台 0 Windows 1 Linux 2 macOS 4 Android 5 iOS</p>
        # @type OsType: Integer
        # @param Name: <p>终端名</p>
        # @type Name: String
        # @param UserName: <p>终端用户名</p>
        # @type UserName: String
        # @param Status: <p>授权状态（ 4未授权 5已授权）</p>
        # @type Status: Integer
        # @param GroupId: <p>设备所属分组ID</p>
        # @type GroupId: Integer
        # @param GroupName: <p>设备所属分组名</p>
        # @type GroupName: String
        # @param GroupNamePath: <p>设备所属分组路径</p>
        # @type GroupNamePath: String
        # @param AccountName: <p>最近登录账户的姓名</p>
        # @type AccountName: String
        # @param Ip: <p>出口IP</p>
        # @type Ip: String
        # @param MacAddr: <p>MAC地址</p>
        # @type MacAddr: String
        # @param Cpu: <p>CPU品牌型号</p>
        # @type Cpu: String
        # @param Memory: <p>内存信息</p>
        # @type Memory: String
        # @param HardDiskSize: <p>硬盘信息</p>
        # @type HardDiskSize: String
        # @param Monitor: <p>显示器品牌型号</p>
        # @type Monitor: String
        # @param RemarkName: <p>终端备注名</p>
        # @type RemarkName: String
        # @param BiosUuid: <p>BiosUUID（启动盘标识符）</p>
        # @type BiosUuid: String
        # @param NetworkCards: <p>多网卡数据</p>
        # @type NetworkCards: Array
        # @param VideoCards: <p>多显卡数据</p>
        # @type VideoCards: Array
        # @param MainBoard: <p>主板型号</p>
        # @type MainBoard: String
        # @param BaseBoardSn: <p>主板序列号</p>
        # @type BaseBoardSn: String
        # @param BaseBoardManufacturer: <p>主板制造商</p>
        # @type BaseBoardManufacturer: String
        # @param AudioCard: <p>声卡</p>
        # @type AudioCard: String

        attr_accessor :Id, :Mid, :OsType, :Name, :UserName, :Status, :GroupId, :GroupName, :GroupNamePath, :AccountName, :Ip, :MacAddr, :Cpu, :Memory, :HardDiskSize, :Monitor, :RemarkName, :BiosUuid, :NetworkCards, :VideoCards, :MainBoard, :BaseBoardSn, :BaseBoardManufacturer, :AudioCard

        def initialize(id=nil, mid=nil, ostype=nil, name=nil, username=nil, status=nil, groupid=nil, groupname=nil, groupnamepath=nil, accountname=nil, ip=nil, macaddr=nil, cpu=nil, memory=nil, harddisksize=nil, monitor=nil, remarkname=nil, biosuuid=nil, networkcards=nil, videocards=nil, mainboard=nil, baseboardsn=nil, baseboardmanufacturer=nil, audiocard=nil)
          @Id = id
          @Mid = mid
          @OsType = ostype
          @Name = name
          @UserName = username
          @Status = status
          @GroupId = groupid
          @GroupName = groupname
          @GroupNamePath = groupnamepath
          @AccountName = accountname
          @Ip = ip
          @MacAddr = macaddr
          @Cpu = cpu
          @Memory = memory
          @HardDiskSize = harddisksize
          @Monitor = monitor
          @RemarkName = remarkname
          @BiosUuid = biosuuid
          @NetworkCards = networkcards
          @VideoCards = videocards
          @MainBoard = mainboard
          @BaseBoardSn = baseboardsn
          @BaseBoardManufacturer = baseboardmanufacturer
          @AudioCard = audiocard
        end

        def deserialize(params)
          @Id = params['Id']
          @Mid = params['Mid']
          @OsType = params['OsType']
          @Name = params['Name']
          @UserName = params['UserName']
          @Status = params['Status']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @GroupNamePath = params['GroupNamePath']
          @AccountName = params['AccountName']
          @Ip = params['Ip']
          @MacAddr = params['MacAddr']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @HardDiskSize = params['HardDiskSize']
          @Monitor = params['Monitor']
          @RemarkName = params['RemarkName']
          @BiosUuid = params['BiosUuid']
          unless params['NetworkCards'].nil?
            @NetworkCards = []
            params['NetworkCards'].each do |i|
              devicenetworkcardbrief_tmp = DeviceNetworkCardBrief.new
              devicenetworkcardbrief_tmp.deserialize(i)
              @NetworkCards << devicenetworkcardbrief_tmp
            end
          end
          unless params['VideoCards'].nil?
            @VideoCards = []
            params['VideoCards'].each do |i|
              devicevideocardbrief_tmp = DeviceVideoCardBrief.new
              devicevideocardbrief_tmp.deserialize(i)
              @VideoCards << devicevideocardbrief_tmp
            end
          end
          @MainBoard = params['MainBoard']
          @BaseBoardSn = params['BaseBoardSn']
          @BaseBoardManufacturer = params['BaseBoardManufacturer']
          @AudioCard = params['AudioCard']
        end
      end

      # DescribeDeviceHardwareInfoList请求参数结构体
      class DescribeDeviceHardwareInfoListRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: <p>【必填】设备分组id（需要和OsType匹配），下面是私有化场景下默认id：id-名称-操作系统1    全网终端    Win2    未分组终端    Win30000000    服务器    Win40000101    全网终端    Linux40000102    未分组终端    Linux40000103    服务器    Linux40000201    全网终端    macOS40000202    未分组终端    macOS40000203    服务器    macOS40000401    全网终端    Android40000402    未分组终端    Android40000501    全网终端    iOS40000502    未分组终端    iOSSaaS需要调用分组接口DescribeDeviceChildGroups获取对应分组id</p>
        # @type GroupId: Integer
        # @param OsType: <p>【必填】系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本））(只支持32位)，需要和GroupId或者GroupIds匹配</p><p>枚举值：</p><ul><li>0： Windows</li><li>1： Linux</li><li>2： macOS</li><li>4： Android</li><li>5： iOS</li><li>-1： 全系统（SaaS一体化版本）</li></ul>
        # @type OsType: Integer
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Condition: <p>过滤条件参数（字段含义请参考接口返回值）  - Name, 类型String，支持操作：【eq，like，ilike】，支持排序  - UserName, 类型String，支持操作：【eq，like，ilike】，支持排序  - IoaUserName，类型String，支持操作：【eq，like，ilike】，支持排序  - MacAddr, 类型String，支持操作：【eq，like，ilike】，支持排序  - Ip, 类型String，支持操作：【eq，like，ilike】，支持排序  - Mid, 类型String，支持操作：【eq，like，ilike】，支持排序  ，支持排序分页参数  - PageNum 从1开始，小于等于0时使用默认参数 - PageSize 最大值5000，最好不超过100</p>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`

        attr_accessor :GroupId, :OsType, :DomainInstanceId, :Condition

        def initialize(groupid=nil, ostype=nil, domaininstanceid=nil, condition=nil)
          @GroupId = groupid
          @OsType = ostype
          @DomainInstanceId = domaininstanceid
          @Condition = condition
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @OsType = params['OsType']
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
        end
      end

      # DescribeDeviceHardwareInfoList返回参数结构体
      class DescribeDeviceHardwareInfoListResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>分页的data数据</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDeviceHardwareInfoListRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDeviceHardwareInfoListRspData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 终端硬件信息列表响应详情
      class DescribeDeviceHardwareInfoListRspData < TencentCloud::Common::AbstractModel
        # @param Page: 分页数据
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Items: 终端硬件信息数据数组
        # @type Items: Array

        attr_accessor :Page, :Items

        def initialize(page=nil, items=nil)
          @Page = page
          @Items = items
        end

        def deserialize(params)
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describedevicehardwareinfoitem_tmp = DescribeDeviceHardwareInfoItem.new
              describedevicehardwareinfoitem_tmp.deserialize(i)
              @Items << describedevicehardwareinfoitem_tmp
            end
          end
        end
      end

      # DescribeDeviceInfo请求参数结构体
      class DescribeDeviceInfoRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Mid: 终端id
        # @type Mid: String
        # @param Type: 查询类型  process_list network_list service_list
        # @type Type: String

        attr_accessor :DomainInstanceId, :Mid, :Type

        def initialize(domaininstanceid=nil, mid=nil, type=nil)
          @DomainInstanceId = domaininstanceid
          @Mid = mid
          @Type = type
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          @Mid = params['Mid']
          @Type = params['Type']
        end
      end

      # DescribeDeviceInfo返回参数结构体
      class DescribeDeviceInfoResponse < TencentCloud::Common::AbstractModel
        # @param Data: 业务响应数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDeviceInfoRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDeviceInfoRspData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 业务响应数据
      class DescribeDeviceInfoRspData < TencentCloud::Common::AbstractModel
        # @param ProcessList: 分页的具体数据对象
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessList: Array
        # @param NetworkList: 分页的具体数据对象
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NetworkList: Array
        # @param ServiceList: 分页的具体数据对象
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceList: Array

        attr_accessor :ProcessList, :NetworkList, :ServiceList

        def initialize(processlist=nil, networklist=nil, servicelist=nil)
          @ProcessList = processlist
          @NetworkList = networklist
          @ServiceList = servicelist
        end

        def deserialize(params)
          unless params['ProcessList'].nil?
            @ProcessList = []
            params['ProcessList'].each do |i|
              deviceprocessinfo_tmp = DeviceProcessInfo.new
              deviceprocessinfo_tmp.deserialize(i)
              @ProcessList << deviceprocessinfo_tmp
            end
          end
          unless params['NetworkList'].nil?
            @NetworkList = []
            params['NetworkList'].each do |i|
              devicenetworkinfo_tmp = DeviceNetworkInfo.new
              devicenetworkinfo_tmp.deserialize(i)
              @NetworkList << devicenetworkinfo_tmp
            end
          end
          unless params['ServiceList'].nil?
            @ServiceList = []
            params['ServiceList'].each do |i|
              deviceserviceinfo_tmp = DeviceServiceInfo.new
              deviceserviceinfo_tmp.deserialize(i)
              @ServiceList << deviceserviceinfo_tmp
            end
          end
        end
      end

      # 终端安全信息
      class DescribeDeviceSecurityInfoData < TencentCloud::Common::AbstractModel
        # @param FirewallStatus: <p>防火墙状态</p><p>枚举值：</p><ul><li>0：未开启</li><li>1：已开启</li></ul>
        # @type FirewallStatus: Integer
        # @param RealTimeProtectionStatus: <p>实时防护状态</p><p>枚举值：</p><ul><li>0：未开启</li><li>1：部分开启</li><li>2：已开启</li><li>-1：未知</li></ul>
        # @type RealTimeProtectionStatus: Integer
        # @param SysRepVersion: <p>系统修复引擎版本</p>
        # @type SysRepVersion: String
        # @param VirusVer: <p>病毒库版本</p>
        # @type VirusVer: String
        # @param VulVersion: <p>漏洞库版本</p>
        # @type VulVersion: String

        attr_accessor :FirewallStatus, :RealTimeProtectionStatus, :SysRepVersion, :VirusVer, :VulVersion

        def initialize(firewallstatus=nil, realtimeprotectionstatus=nil, sysrepversion=nil, virusver=nil, vulversion=nil)
          @FirewallStatus = firewallstatus
          @RealTimeProtectionStatus = realtimeprotectionstatus
          @SysRepVersion = sysrepversion
          @VirusVer = virusver
          @VulVersion = vulversion
        end

        def deserialize(params)
          @FirewallStatus = params['FirewallStatus']
          @RealTimeProtectionStatus = params['RealTimeProtectionStatus']
          @SysRepVersion = params['SysRepVersion']
          @VirusVer = params['VirusVer']
          @VulVersion = params['VulVersion']
        end
      end

      # DescribeDeviceSecurityInfo请求参数结构体
      class DescribeDeviceSecurityInfoRequest < TencentCloud::Common::AbstractModel
        # @param Mid: <p>设备唯一标识符</p>
        # @type Mid: String
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String

        attr_accessor :Mid, :DomainInstanceId

        def initialize(mid=nil, domaininstanceid=nil)
          @Mid = mid
          @DomainInstanceId = domaininstanceid
        end

        def deserialize(params)
          @Mid = params['Mid']
          @DomainInstanceId = params['DomainInstanceId']
        end
      end

      # DescribeDeviceSecurityInfo返回参数结构体
      class DescribeDeviceSecurityInfoResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>终端安全信息</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDeviceSecurityInfoData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDeviceSecurityInfoData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询返回终端自定义分组的Data数据
      class DescribeDeviceVirtualGroupsPageRsp < TencentCloud::Common::AbstractModel
        # @param Page: 分页公共对象
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Items: 终端自定义分组列表数据
        # @type Items: Array

        attr_accessor :Page, :Items

        def initialize(page=nil, items=nil)
          @Page = page
          @Items = items
        end

        def deserialize(params)
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              devicevirtualdevicegroupsdetail_tmp = DeviceVirtualDeviceGroupsDetail.new
              devicevirtualdevicegroupsdetail_tmp.deserialize(i)
              @Items << devicevirtualdevicegroupsdetail_tmp
            end
          end
        end
      end

      # DescribeDeviceVirtualGroups请求参数结构体
      class DescribeDeviceVirtualGroupsRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Condition: 滤条件、分页参数 <li>Name - String - 是否必填：否 - 操作符: like  - 排序支持：否- 按终端自定义分组过滤。</li> <li>DeviceVirtualGroupName - String - 是否必填：否 - 操作符: like  - 排序支持：否- 按终端自定义分组过滤。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param OsType: 系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本） ； 不传默认为0）(只支持32位)
        # @type OsType: Integer
        # @param VirtualGroupIds: 非必填，自定义分组ids
        # @type VirtualGroupIds: Array

        attr_accessor :DomainInstanceId, :Condition, :OsType, :VirtualGroupIds

        def initialize(domaininstanceid=nil, condition=nil, ostype=nil, virtualgroupids=nil)
          @DomainInstanceId = domaininstanceid
          @Condition = condition
          @OsType = ostype
          @VirtualGroupIds = virtualgroupids
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @OsType = params['OsType']
          @VirtualGroupIds = params['VirtualGroupIds']
        end
      end

      # DescribeDeviceVirtualGroups返回参数结构体
      class DescribeDeviceVirtualGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询终端自定义分组的Data数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDeviceVirtualGroupsPageRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDeviceVirtualGroupsPageRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 分页的data数据
      class DescribeDevicesPageRsp < TencentCloud::Common::AbstractModel
        # @param Paging: 数据分页信息
        # @type Paging: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Items: 业务响应数据
        # @type Items: Array

        attr_accessor :Paging, :Items

        def initialize(paging=nil, items=nil)
          @Paging = paging
          @Items = items
        end

        def deserialize(params)
          unless params['Paging'].nil?
            @Paging = Paging.new
            @Paging.deserialize(params['Paging'])
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              devicedetail_tmp = DeviceDetail.new
              devicedetail_tmp.deserialize(i)
              @Items << devicedetail_tmp
            end
          end
        end
      end

      # DescribeDevices请求参数结构体
      class DescribeDevicesRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Condition: <p>过滤条件参数（字段含义请参考接口返回值）</p><ul><li>Mid, 类型String，支持操作：【eq，like，ilike】，支持排序</li><li>Name, 类型String，支持操作：【eq，like，ilike】，支持排序</li><li>Itime, 类型String，支持操作：【eq，like，ilike】，支持排序</li><li>UserName, 类型String，支持操作：【eq，like，ilike】，支持排序</li><li>MacAddr, 类型String，支持操作：【eq，like，ilike】，支持排序</li><li>UserId, 类型String，支持操作：【eq，like，ilike】，支持排序</li><li>Ip, 类型String，支持操作：【eq，like，ilike】，支持排序</li><li>Tags，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>LocalIpList，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>SerialNum，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>Version，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>StrVersion，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>RtpStatus，类型String，支持操作：【eq，like，ilike】，<strong>不支持排序</strong></li><li>HostName，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>IoaUserName，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>GroupName，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>CriticalVulListCount，<strong>类型Int</strong>，支持操作：【eq】，<strong>不支持排序</strong></li><li>RiskCount，<strong>类型Int</strong>，支持操作：【eq】，<strong>不支持排序</strong></li><li>VulVersion，类型String，支持操作：【eq，like，ilike】，<strong>不支持排序</strong></li><li>Virusver，类型String，支持操作：【eq，like，ilike】，<strong>不支持排序</strong></li><li>SysRepver，类型String，支持操作：【eq，like，ilike】，<strong>不支持排序</strong></li><li>BaseBoardSn，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>Os，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>ConnActiveTime，类型String，支持操作：【eq，like，ilike】，<strong>不支持排序</strong></li><li>FirewallStatus，<strong>类型Int</strong>，支持操作：【eq】，<strong>不支持排序</strong></li><li>DomainName，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>SysRepVersion，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>VirusVer，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>Cpu，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>Memory，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>HardDiskSize，类型String，支持操作：【eq，like，ilike】，支持排序</li><li>AccountName，类型String，支持操作：【like.ilike】，支持排序</li><li>AccountGroupName，类型String，支持操作：【like.ilike】，支持排序</li><li>profile_{FieldId}，类型String，支持操作：【eq,like,ilike】，不支持排序，根据信息登记数据查询，其中{FieldId}为信息登记的id，可通过DescribeProfileFieldsMenu接口获取</li></ul><p>分页参数</p><ul><li>PageNum 从1开始，小于等于0时使用默认参数</li><li>PageSize 最大值5000，最好不超过100</li></ul>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param GroupId: <p>【和GroupIds必须有一个填写】设备分组id（需要和OsType匹配），下面是私有化场景下默认id：<br>id-名称-操作系统<br>1    全网终端    Win<br>2    未分组终端    Win<br>30000000    服务器    Win<br>40000101    全网终端    Linux<br>40000102    未分组终端    Linux<br>40000103    服务器    Linux<br>40000201    全网终端    macOS<br>40000202    未分组终端    macOS<br>40000203    服务器    macOS<br>40000401    全网终端    Android<br>40000402    未分组终端    Android<br>40000501    全网终端    iOS<br>40000502    未分组终端    iOS</p><p>SaaS需要调用分组接口DescribeDeviceChildGroups获取对应分组id</p>
        # @type GroupId: Integer
        # @param OsType: <p>系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本） ； 不传默认为0）(只支持32位)，需要和GroupId或者GroupIds匹配</p>
        # @type OsType: Integer
        # @param OnlineStatus: <p>在线状态 （2表示在线，0或者1表示离线）</p>
        # @type OnlineStatus: Integer
        # @param Filters: <p>过滤条件--兼容旧接口,参数同Condition</p>
        # @type Filters: Array
        # @param Sort: <p>排序字段--兼容旧接口,参数同Condition</p>
        # @type Sort: :class:`Tencentcloud::Ioa.v20220601.models.Sort`
        # @param PageNum: <p>获取第几页--兼容旧接口,参数同Condition</p>
        # @type PageNum: Integer
        # @param PageSize: <p>每页获取数--兼容旧接口,参数同Condition</p>
        # @type PageSize: Integer
        # @param Status: <p>授权状态： 4基础授权 5高级授权</p>
        # @type Status: Integer
        # @param GroupIds: <p>【和GroupId必须有一个填写】设备分组id列表（需要和OsType匹配）</p>
        # @type GroupIds: Array

        attr_accessor :DomainInstanceId, :Condition, :GroupId, :OsType, :OnlineStatus, :Filters, :Sort, :PageNum, :PageSize, :Status, :GroupIds

        def initialize(domaininstanceid=nil, condition=nil, groupid=nil, ostype=nil, onlinestatus=nil, filters=nil, sort=nil, pagenum=nil, pagesize=nil, status=nil, groupids=nil)
          @DomainInstanceId = domaininstanceid
          @Condition = condition
          @GroupId = groupid
          @OsType = ostype
          @OnlineStatus = onlinestatus
          @Filters = filters
          @Sort = sort
          @PageNum = pagenum
          @PageSize = pagesize
          @Status = status
          @GroupIds = groupids
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @GroupId = params['GroupId']
          @OsType = params['OsType']
          @OnlineStatus = params['OnlineStatus']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['Sort'].nil?
            @Sort = Sort.new
            @Sort.deserialize(params['Sort'])
          end
          @PageNum = params['PageNum']
          @PageSize = params['PageSize']
          @Status = params['Status']
          @GroupIds = params['GroupIds']
        end
      end

      # DescribeDevices返回参数结构体
      class DescribeDevicesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>分页的data数据</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeDevicesPageRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDevicesPageRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDirectAccountGroupResources请求参数结构体
      class DescribeDirectAccountGroupResourcesRequest < TencentCloud::Common::AbstractModel
        # @param AccountGroupId: 账户组Id(只支持32位)
        # @type AccountGroupId: Integer

        attr_accessor :AccountGroupId

        def initialize(accountgroupid=nil)
          @AccountGroupId = accountgroupid
        end

        def deserialize(params)
          @AccountGroupId = params['AccountGroupId']
        end
      end

      # DescribeDirectAccountGroupResources返回参数结构体
      class DescribeDirectAccountGroupResourcesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询的数据集合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeAccountResourcesData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeAccountResourcesData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取网络设备列表响应返回数据
      class DescribeINacNetDeviceListData < TencentCloud::Common::AbstractModel
        # @param Count: <p>总数</p>
        # @type Count: Integer
        # @param NetDeviceList: <p>网络设备列表</p>
        # @type NetDeviceList: Array
        # @param RadiusList: <p>Radius列表</p>
        # @type RadiusList: Array

        attr_accessor :Count, :NetDeviceList, :RadiusList

        def initialize(count=nil, netdevicelist=nil, radiuslist=nil)
          @Count = count
          @NetDeviceList = netdevicelist
          @RadiusList = radiuslist
        end

        def deserialize(params)
          @Count = params['Count']
          unless params['NetDeviceList'].nil?
            @NetDeviceList = []
            params['NetDeviceList'].each do |i|
              netdevicedetail_tmp = NetDeviceDetail.new
              netdevicedetail_tmp.deserialize(i)
              @NetDeviceList << netdevicedetail_tmp
            end
          end
          unless params['RadiusList'].nil?
            @RadiusList = []
            params['RadiusList'].each do |i|
              netdevradiusinfo_tmp = NetDevRadiusInfo.new
              netdevradiusinfo_tmp.deserialize(i)
              @RadiusList << netdevradiusinfo_tmp
            end
          end
        end
      end

      # DescribeINacNetDeviceList请求参数结构体
      class DescribeINacNetDeviceListRequest < TencentCloud::Common::AbstractModel
        # @param Condition: <p>分页查询条件</p>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`

        attr_accessor :Condition

        def initialize(condition=nil)
          @Condition = condition
        end

        def deserialize(params)
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
        end
      end

      # DescribeINacNetDeviceList返回参数结构体
      class DescribeINacNetDeviceListResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回数据</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeINacNetDeviceListData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeINacNetDeviceListData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 所属组
      class DescribeLocalAccountAccountGroupsData < TencentCloud::Common::AbstractModel
        # @param AccountGroupId: <p>组Id(只支持32位)</p>
        # @type AccountGroupId: Integer

        attr_accessor :AccountGroupId

        def initialize(accountgroupid=nil)
          @AccountGroupId = accountgroupid
        end

        def deserialize(params)
          @AccountGroupId = params['AccountGroupId']
        end
      end

      # 获取账号列表响应的单个对象
      class DescribeLocalAccountsData < TencentCloud::Common::AbstractModel
        # @param Id: <p>uid，数据库中唯一</p>
        # @type Id: Integer
        # @param UserId: <p>账号，登录账号</p>
        # @type UserId: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param AccountId: <p>账号id，同Id字段</p>
        # @type AccountId: Integer
        # @param GroupId: <p>账号所在的分组id</p>
        # @type GroupId: Integer
        # @param GroupName: <p>账号所在的分组名称</p>
        # @type GroupName: String
        # @param NamePath: <p>账号所在的分组名称路径，用英文.分割</p>
        # @type NamePath: String
        # @param Source: <p>账号来源,0表示本地账号(只支持32位)</p>
        # @type Source: Integer
        # @param Status: <p>账号状态,0禁用，1启用(只支持32位)</p>
        # @type Status: Integer
        # @param Itime: <p>账号的创建时间</p>
        # @type Itime: String
        # @param Utime: <p>账号的最后更新时间</p>
        # @type Utime: String
        # @param ExtraInfo: <p>账号的扩展信息，包含邮箱、手机号、身份证、职位等信息</p>
        # @type ExtraInfo: String
        # @param RiskLevel: <p>用户风险等级，枚举：none, low, middle, high</p>
        # @type RiskLevel: String
        # @param AccountGroups: <p>所属组</p>
        # @type AccountGroups: Array
        # @param MobileBindNum: <p>绑定手机端设备数</p>
        # @type MobileBindNum: Integer
        # @param PcBindNum: <p>绑定Pc端设备数</p>
        # @type PcBindNum: Integer
        # @param OnlineStatus: <p>账号在线状态 1：在线 2：离线</p>
        # @type OnlineStatus: Integer
        # @param ActiveStatus: <p>账号活跃状态 1：活跃 2：非活跃</p>
        # @type ActiveStatus: Integer
        # @param LoginTime: <p>账号登录时间</p>
        # @type LoginTime: String
        # @param LogoutTime: <p>账号登出时间</p>
        # @type LogoutTime: String

        attr_accessor :Id, :UserId, :UserName, :AccountId, :GroupId, :GroupName, :NamePath, :Source, :Status, :Itime, :Utime, :ExtraInfo, :RiskLevel, :AccountGroups, :MobileBindNum, :PcBindNum, :OnlineStatus, :ActiveStatus, :LoginTime, :LogoutTime

        def initialize(id=nil, userid=nil, username=nil, accountid=nil, groupid=nil, groupname=nil, namepath=nil, source=nil, status=nil, itime=nil, utime=nil, extrainfo=nil, risklevel=nil, accountgroups=nil, mobilebindnum=nil, pcbindnum=nil, onlinestatus=nil, activestatus=nil, logintime=nil, logouttime=nil)
          @Id = id
          @UserId = userid
          @UserName = username
          @AccountId = accountid
          @GroupId = groupid
          @GroupName = groupname
          @NamePath = namepath
          @Source = source
          @Status = status
          @Itime = itime
          @Utime = utime
          @ExtraInfo = extrainfo
          @RiskLevel = risklevel
          @AccountGroups = accountgroups
          @MobileBindNum = mobilebindnum
          @PcBindNum = pcbindnum
          @OnlineStatus = onlinestatus
          @ActiveStatus = activestatus
          @LoginTime = logintime
          @LogoutTime = logouttime
        end

        def deserialize(params)
          @Id = params['Id']
          @UserId = params['UserId']
          @UserName = params['UserName']
          @AccountId = params['AccountId']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @NamePath = params['NamePath']
          @Source = params['Source']
          @Status = params['Status']
          @Itime = params['Itime']
          @Utime = params['Utime']
          @ExtraInfo = params['ExtraInfo']
          @RiskLevel = params['RiskLevel']
          unless params['AccountGroups'].nil?
            @AccountGroups = []
            params['AccountGroups'].each do |i|
              describelocalaccountaccountgroupsdata_tmp = DescribeLocalAccountAccountGroupsData.new
              describelocalaccountaccountgroupsdata_tmp.deserialize(i)
              @AccountGroups << describelocalaccountaccountgroupsdata_tmp
            end
          end
          @MobileBindNum = params['MobileBindNum']
          @PcBindNum = params['PcBindNum']
          @OnlineStatus = params['OnlineStatus']
          @ActiveStatus = params['ActiveStatus']
          @LoginTime = params['LoginTime']
          @LogoutTime = params['LogoutTime']
        end
      end

      # 获取账号列表响应的分页对象
      class DescribeLocalAccountsPage < TencentCloud::Common::AbstractModel
        # @param Page: 公共分页对象
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Items: 获取账号列表响应的单个对象
        # @type Items: Array

        attr_accessor :Page, :Items

        def initialize(page=nil, items=nil)
          @Page = page
          @Items = items
        end

        def deserialize(params)
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describelocalaccountsdata_tmp = DescribeLocalAccountsData.new
              describelocalaccountsdata_tmp.deserialize(i)
              @Items << describelocalaccountsdata_tmp
            end
          end
        end
      end

      # DescribeLocalAccounts请求参数结构体
      class DescribeLocalAccountsRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Condition: 查询条件：过滤或排序
        # 1、UserName，string类型，姓名
        # 是否必填：否
        # 过滤支持：是，支持eq、like、ilike
        # 排序支持：否
        # 2、UserId，string类型，账户
        # 是否必填：否
        # 过滤支持：是，支持eq、like、ilike
        # 排序支持：否
        # 3、Phone，string类型，手机号
        # 是否必填：否
        # 过滤支持：是，支持eq、like、ilike
        # 排序支持：否
        # 4、Email，string类型，邮箱
        # 是否必填：否
        # 过滤支持：是，支持eq、like、ilike
        # 排序支持：否
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param AccountGroupId: 获取账号的分组ID，不传默认获取全网根账号组
        # @type AccountGroupId: Integer
        # @param ShowFlag: 是否仅展示当前目录下用户 1： 递归显示 2：仅显示当前目录下用户
        # @type ShowFlag: Integer

        attr_accessor :DomainInstanceId, :Condition, :AccountGroupId, :ShowFlag

        def initialize(domaininstanceid=nil, condition=nil, accountgroupid=nil, showflag=nil)
          @DomainInstanceId = domaininstanceid
          @Condition = condition
          @AccountGroupId = accountgroupid
          @ShowFlag = showflag
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @AccountGroupId = params['AccountGroupId']
          @ShowFlag = params['ShowFlag']
        end
      end

      # DescribeLocalAccounts返回参数结构体
      class DescribeLocalAccountsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 获取账号列表响应的分页对象
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeLocalAccountsPage`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeLocalAccountsPage.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProfileFieldsMenu请求参数结构体
      class DescribeProfileFieldsMenuRequest < TencentCloud::Common::AbstractModel
        # @param OnlyRule: <p>查找自动填写字段</p>
        # @type OnlyRule: Boolean
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String

        attr_accessor :OnlyRule, :DomainInstanceId

        def initialize(onlyrule=nil, domaininstanceid=nil)
          @OnlyRule = onlyrule
          @DomainInstanceId = domaininstanceid
        end

        def deserialize(params)
          @OnlyRule = params['OnlyRule']
          @DomainInstanceId = params['DomainInstanceId']
        end
      end

      # DescribeProfileFieldsMenu返回参数结构体
      class DescribeProfileFieldsMenuResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>描述字段数据</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeProfileFieldsRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeProfileFieldsRspData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 描述字段数据
      class DescribeProfileFieldsRspData < TencentCloud::Common::AbstractModel
        # @param Item: <p>详情item</p>
        # @type Item: Array
        # @param ProfileTips: <p>profile开关配置</p>
        # @type ProfileTips: :class:`Tencentcloud::Ioa.v20220601.models.ProfileTips`

        attr_accessor :Item, :ProfileTips

        def initialize(item=nil, profiletips=nil)
          @Item = item
          @ProfileTips = profiletips
        end

        def deserialize(params)
          unless params['Item'].nil?
            @Item = []
            params['Item'].each do |i|
              profilefielditem_tmp = ProfileFieldItem.new
              profilefielditem_tmp.deserialize(i)
              @Item << profilefielditem_tmp
            end
          end
          unless params['ProfileTips'].nil?
            @ProfileTips = ProfileTips.new
            @ProfileTips.deserialize(params['ProfileTips'])
          end
        end
      end

      # 获取公钥加密的key数据
      class DescribePublicEncryptKeyData < TencentCloud::Common::AbstractModel
        # @param PublicEncryptKey: <p>返回公钥，base64编码后返回，使用需要base64解码</p>
        # @type PublicEncryptKey: String

        attr_accessor :PublicEncryptKey

        def initialize(publicencryptkey=nil)
          @PublicEncryptKey = publicencryptkey
        end

        def deserialize(params)
          @PublicEncryptKey = params['PublicEncryptKey']
        end
      end

      # DescribePublicEncryptKey请求参数结构体
      class DescribePublicEncryptKeyRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribePublicEncryptKey返回参数结构体
      class DescribePublicEncryptKeyResponse < TencentCloud::Common::AbstractModel
        # @param Data: 获取公钥加密的key数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribePublicEncryptKeyData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribePublicEncryptKeyData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 账号分组授权信息
      class DescribeResourceGrantedAccountGroupsData < TencentCloud::Common::AbstractModel
        # @param Items: <p>授权信息</p>
        # @type Items: Array

        attr_accessor :Items

        def initialize(items=nil)
          @Items = items
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              grantedaccountgroupitem_tmp = GrantedAccountGroupItem.new
              grantedaccountgroupitem_tmp.deserialize(i)
              @Items << grantedaccountgroupitem_tmp
            end
          end
        end
      end

      # DescribeResourceGrantedAccountGroups请求参数结构体
      class DescribeResourceGrantedAccountGroupsRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源或资源组Id;
        # @type ResourceId: Integer

        attr_accessor :ResourceId

        def initialize(resourceid=nil)
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
        end
      end

      # DescribeResourceGrantedAccountGroups返回参数结构体
      class DescribeResourceGrantedAccountGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询的数据集合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeResourceGrantedAccountGroupsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeResourceGrantedAccountGroupsData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGrantedAccountsData
      class DescribeResourceGrantedAccountsData < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param Items: <p>授权信息</p>
        # @type Items: Array

        attr_accessor :TotalCount, :Items

        def initialize(totalcount=nil, items=nil)
          @TotalCount = totalcount
          @Items = items
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              grantedaccountitem_tmp = GrantedAccountItem.new
              grantedaccountitem_tmp.deserialize(i)
              @Items << grantedaccountitem_tmp
            end
          end
        end
      end

      # DescribeResourceGrantedAccounts请求参数结构体
      class DescribeResourceGrantedAccountsRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 账户组Id(只支持32位)
        # @type ResourceId: Integer

        attr_accessor :ResourceId

        def initialize(resourceid=nil)
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
        end
      end

      # DescribeResourceGrantedAccounts返回参数结构体
      class DescribeResourceGrantedAccountsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询的数据集合
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeResourceGrantedAccountsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeResourceGrantedAccountsData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGrantedAccountsData
      class DescribeResourceGrantedVirtualGroupsData < TencentCloud::Common::AbstractModel
        # @param Items: <p>授权信息</p>
        # @type Items: Array

        attr_accessor :Items

        def initialize(items=nil)
          @Items = items
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              grantedvirtualgroupitem_tmp = GrantedVirtualGroupItem.new
              grantedvirtualgroupitem_tmp.deserialize(i)
              @Items << grantedvirtualgroupitem_tmp
            end
          end
        end
      end

      # DescribeResourceGrantedVirtualGroups请求参数结构体
      class DescribeResourceGrantedVirtualGroupsRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 资源ID
        # @type ResourceId: Integer
        # @param ResourceType: 资源类型
        # @type ResourceType: Integer

        attr_accessor :ResourceId, :ResourceType

        def initialize(resourceid=nil, resourcetype=nil)
          @ResourceId = resourceid
          @ResourceType = resourcetype
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
        end
      end

      # DescribeResourceGrantedVirtualGroups返回参数结构体
      class DescribeResourceGrantedVirtualGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询的数据集合
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeResourceGrantedVirtualGroupsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeResourceGrantedVirtualGroupsData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRootAccountGroup请求参数结构体
      class DescribeRootAccountGroupRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeRootAccountGroup返回参数结构体
      class DescribeRootAccountGroupResponse < TencentCloud::Common::AbstractModel
        # @param Data: 账号根分组响应详情
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.GetAccountGroupData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetAccountGroupData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 软件统计响应对象集合
      class DescribeSoftCensusListByDeviceData < TencentCloud::Common::AbstractModel
        # @param UserName: <p>终端用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserName: String
        # @param MacAddr: <p>mac地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MacAddr: String
        # @param Name: <p>终端计算机名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param GroupNamePath: <p>终端组路径名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupNamePath: String
        # @param Ip: <p>IP地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ip: String
        # @param Mid: <p>唯一标识Mid</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mid: String
        # @param IoaUserName: <p>企业账户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IoaUserName: String
        # @param GroupId: <p>终端分组Id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupId: Integer
        # @param GroupName: <p>终端组名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupName: String
        # @param Id: <p>终端列表Id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param SoftNum: <p>软件数量(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SoftNum: Integer
        # @param PiracyRisk: <p>盗版风险（1=风险;2=未知）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PiracyRisk: Integer
        # @param RemarkName: <p>终端备注名</p>
        # @type RemarkName: String

        attr_accessor :UserName, :MacAddr, :Name, :GroupNamePath, :Ip, :Mid, :IoaUserName, :GroupId, :GroupName, :Id, :SoftNum, :PiracyRisk, :RemarkName

        def initialize(username=nil, macaddr=nil, name=nil, groupnamepath=nil, ip=nil, mid=nil, ioausername=nil, groupid=nil, groupname=nil, id=nil, softnum=nil, piracyrisk=nil, remarkname=nil)
          @UserName = username
          @MacAddr = macaddr
          @Name = name
          @GroupNamePath = groupnamepath
          @Ip = ip
          @Mid = mid
          @IoaUserName = ioausername
          @GroupId = groupid
          @GroupName = groupname
          @Id = id
          @SoftNum = softnum
          @PiracyRisk = piracyrisk
          @RemarkName = remarkname
        end

        def deserialize(params)
          @UserName = params['UserName']
          @MacAddr = params['MacAddr']
          @Name = params['Name']
          @GroupNamePath = params['GroupNamePath']
          @Ip = params['Ip']
          @Mid = params['Mid']
          @IoaUserName = params['IoaUserName']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @Id = params['Id']
          @SoftNum = params['SoftNum']
          @PiracyRisk = params['PiracyRisk']
          @RemarkName = params['RemarkName']
        end
      end

      # 业务响应数据
      class DescribeSoftCensusListByDevicePageData < TencentCloud::Common::AbstractModel
        # @param Items: 软件统计响应对象集合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param Page: 分页公共对象
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`

        attr_accessor :Items, :Page

        def initialize(items=nil, page=nil)
          @Items = items
          @Page = page
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describesoftcensuslistbydevicedata_tmp = DescribeSoftCensusListByDeviceData.new
              describesoftcensuslistbydevicedata_tmp.deserialize(i)
              @Items << describesoftcensuslistbydevicedata_tmp
            end
          end
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
        end
      end

      # DescribeSoftCensusListByDevice请求参数结构体
      class DescribeSoftCensusListByDeviceRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 必填，终端分组ID
        # @type GroupId: Integer
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param OsType: 系统类型（0: win，1：linux，2: mac，4：android，5：ios  ）；默认值0
        # @type OsType: Integer
        # @param Condition: 过滤条件、分页参数   <li>Name - String - 是否必填：否 - 操作符: eq,like,ilike  - 排序支持：否 - 备注：字段含义，终端名。</li> 	<li>UserName - String - 是否必填：否 - 操作符: eq,like,ilike  - 排序支持：否 - 备注：字段含义，终端用户名。</li> 	<li>IoaUserName - String - 是否必填：否 - 操作符: eq,like,ilike  - 排序支持：否 - 备注：字段含义，最近登录账号。</li> 	<li>Ip - String - 是否必填：否 - 操作符: eq,like,ilike  - 排序支持：否 - 备注：字段含义，IP地址。</li> 	<li>MacAddr - String - 是否必填：否 - 操作符: eq,like,ilike  - 排序支持：否 - 备注：字段含义，MAC地址。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`

        attr_accessor :GroupId, :DomainInstanceId, :OsType, :Condition

        def initialize(groupid=nil, domaininstanceid=nil, ostype=nil, condition=nil)
          @GroupId = groupid
          @DomainInstanceId = domaininstanceid
          @OsType = ostype
          @Condition = condition
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @DomainInstanceId = params['DomainInstanceId']
          @OsType = params['OsType']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
        end
      end

      # DescribeSoftCensusListByDevice返回参数结构体
      class DescribeSoftCensusListByDeviceResponse < TencentCloud::Common::AbstractModel
        # @param Data: 业务响应数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeSoftCensusListByDevicePageData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeSoftCensusListByDevicePageData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 业务响应数据
      class DescribeSoftwareInformationPageData < TencentCloud::Common::AbstractModel
        # @param Items: 软件详情响应对象集合
        # @type Items: Array
        # @param Page: 分页公共对象
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`

        attr_accessor :Items, :Page

        def initialize(items=nil, page=nil)
          @Items = items
          @Page = page
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              softwareinformationdata_tmp = SoftwareInformationData.new
              softwareinformationdata_tmp.deserialize(i)
              @Items << softwareinformationdata_tmp
            end
          end
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
        end
      end

      # DescribeSoftwareInformation请求参数结构体
      class DescribeSoftwareInformationRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Mid: <p>终端唯一标识Mid</p>
        # @type Mid: String
        # @param Condition: <p>过滤条件、分页参数</p><li>Name - String - 过滤支持：是 - 操作符:eq,like - 排序支持：是 。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param OsType: <p>0:win 2:mac</p>
        # @type OsType: Integer

        attr_accessor :DomainInstanceId, :Mid, :Condition, :OsType

        def initialize(domaininstanceid=nil, mid=nil, condition=nil, ostype=nil)
          @DomainInstanceId = domaininstanceid
          @Mid = mid
          @Condition = condition
          @OsType = ostype
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          @Mid = params['Mid']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @OsType = params['OsType']
        end
      end

      # DescribeSoftwareInformation返回参数结构体
      class DescribeSoftwareInformationResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>业务响应数据</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeSoftwareInformationPageData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeSoftwareInformationPageData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 列表虚拟组的账户分页数据集合
      class DescribeVirtualAccountsData < TencentCloud::Common::AbstractModel
        # @param Id: <p>Id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: Integer
        # @param UserId: <p>用户账号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserId: String
        # @param UserName: <p>用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserName: String
        # @param AccountGroupId: <p>账户分组Id(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroupId: Integer
        # @param GroupName: <p>账户组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupName: String
        # @param AccountId: <p>账户 ID（只支持 32 位）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountId: Integer
        # @param Source: <p>账户源(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Source: Integer
        # @param Status: <p>状态(只支持32位)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param NamePath: <p>账户namepath</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NamePath: String
        # @param ExtraInfo: <p>账户扩展信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraInfo: String
        # @param Itime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Itime: String
        # @param Utime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Utime: String
        # @param AccountGroups: <p>多OU组信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountGroups: Array
        # @param PcBindNum: <p>绑定PC端数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PcBindNum: Integer
        # @param MobileBindNum: <p>绑定移动端数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MobileBindNum: Integer

        attr_accessor :Id, :UserId, :UserName, :AccountGroupId, :GroupName, :AccountId, :Source, :Status, :NamePath, :ExtraInfo, :Itime, :Utime, :AccountGroups, :PcBindNum, :MobileBindNum

        def initialize(id=nil, userid=nil, username=nil, accountgroupid=nil, groupname=nil, accountid=nil, source=nil, status=nil, namepath=nil, extrainfo=nil, itime=nil, utime=nil, accountgroups=nil, pcbindnum=nil, mobilebindnum=nil)
          @Id = id
          @UserId = userid
          @UserName = username
          @AccountGroupId = accountgroupid
          @GroupName = groupname
          @AccountId = accountid
          @Source = source
          @Status = status
          @NamePath = namepath
          @ExtraInfo = extrainfo
          @Itime = itime
          @Utime = utime
          @AccountGroups = accountgroups
          @PcBindNum = pcbindnum
          @MobileBindNum = mobilebindnum
        end

        def deserialize(params)
          @Id = params['Id']
          @UserId = params['UserId']
          @UserName = params['UserName']
          @AccountGroupId = params['AccountGroupId']
          @GroupName = params['GroupName']
          @AccountId = params['AccountId']
          @Source = params['Source']
          @Status = params['Status']
          @NamePath = params['NamePath']
          @ExtraInfo = params['ExtraInfo']
          @Itime = params['Itime']
          @Utime = params['Utime']
          unless params['AccountGroups'].nil?
            @AccountGroups = []
            params['AccountGroups'].each do |i|
              describeaccountaccountgroupsdata_tmp = DescribeAccountAccountGroupsData.new
              describeaccountaccountgroupsdata_tmp.deserialize(i)
              @AccountGroups << describeaccountaccountgroupsdata_tmp
            end
          end
          @PcBindNum = params['PcBindNum']
          @MobileBindNum = params['MobileBindNum']
        end
      end

      # 业务响应数据
      class DescribeVirtualAccountsPageData < TencentCloud::Common::AbstractModel
        # @param Page: <p>分页公共对象</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Page: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Items: <p>列表虚拟组的账户分页数据集合</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Page, :Items

        def initialize(page=nil, items=nil)
          @Page = page
          @Items = items
        end

        def deserialize(params)
          unless params['Page'].nil?
            @Page = Paging.new
            @Page.deserialize(params['Page'])
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              describevirtualaccountsdata_tmp = DescribeVirtualAccountsData.new
              describevirtualaccountsdata_tmp.deserialize(i)
              @Items << describevirtualaccountsdata_tmp
            end
          end
        end
      end

      # DescribeVirtualAccounts请求参数结构体
      class DescribeVirtualAccountsRequest < TencentCloud::Common::AbstractModel
        # @param VirtualGroupId: <p>账户虚拟组Id(只支持32位)</p>
        # @type VirtualGroupId: Integer
        # @param DomainInstanceId: <p>管理域ID，用于表示管理员当前所处的管辖范围。若企业未进行管理域的划分，可直接传入根域&quot;1&quot;，此时表示针对当前企业的全部设备和账号进行接口CRUD。若企业配置了管理域划分，可结合当前管理员有权限管辖的域，传入对应的域 ID，域 ID 对应数值在页面「系统通用设置」-「管理员及权限」-「管理域列表」-“域ID”列</p>
        # @type DomainInstanceId: String
        # @param Condition: <p>过滤条件、分页参数</p><li>UserName - String - 是否必填：否 - 操作符: eq,like  - 排序支持：否- 按用户名称过滤。</li><li>UserId - String - 是否必填：否 - 操作符: eq,like  - 排序支持：否- 按用户账号过滤。</li><li>Phone - String - 是否必填：否 - 操作符: eq,like  - 排序支持：否- 按电话过滤。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`

        attr_accessor :VirtualGroupId, :DomainInstanceId, :Condition

        def initialize(virtualgroupid=nil, domaininstanceid=nil, condition=nil)
          @VirtualGroupId = virtualgroupid
          @DomainInstanceId = domaininstanceid
          @Condition = condition
        end

        def deserialize(params)
          @VirtualGroupId = params['VirtualGroupId']
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
        end
      end

      # DescribeVirtualAccounts返回参数结构体
      class DescribeVirtualAccountsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>业务响应数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeVirtualAccountsPageData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeVirtualAccountsPageData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 返回的具体Data数据
      class DescribeVirtualDevicesPageRsp < TencentCloud::Common::AbstractModel
        # @param Paging: 数据分页信息
        # @type Paging: :class:`Tencentcloud::Ioa.v20220601.models.Paging`
        # @param Items: 设备列表
        # @type Items: Array

        attr_accessor :Paging, :Items

        def initialize(paging=nil, items=nil)
          @Paging = paging
          @Items = items
        end

        def deserialize(params)
          unless params['Paging'].nil?
            @Paging = Paging.new
            @Paging.deserialize(params['Paging'])
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              devicedetail_tmp = DeviceDetail.new
              devicedetail_tmp.deserialize(i)
              @Items << devicedetail_tmp
            end
          end
        end
      end

      # DescribeVirtualDevices请求参数结构体
      class DescribeVirtualDevicesRequest < TencentCloud::Common::AbstractModel
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param Condition: 过滤条件参数（字段含义请参考接口返回值）- Mid, 类型String，支持操作：【eq，like，ilike】，支持排序- Name, 类型String，支持操作：【eq，like，ilike】，支持排序- Itime, 类型String，支持操作：【eq，like，ilike】，支持排序- UserName, 类型String，支持操作：【eq，like，ilike】，支持排序- MacAddr, 类型String，支持操作：【eq，like，ilike】，支持排序- UserId, 类型String，支持操作：【eq，like，ilike】，支持排序- Ip, 类型String，支持操作：【eq，like，ilike】，支持排序- Tags，类型String，支持操作：【eq，like，ilike】，支持排序- LocalIpList，类型String，支持操作：【eq，like，ilike】，支持排序- SerialNum，类型String，支持操作：【eq，like，ilike】，支持排序- Version，类型String，支持操作：【eq，like，ilike】，支持排序- StrVersion，类型String，支持操作：【eq，like，ilike】，支持排序- RtpStatus，类型String，支持操作：【eq，like，ilike】，**不支持排序**- HostName，类型String，支持操作：【eq，like，ilike】，支持排序- IoaUserName，类型String，支持操作：【eq，like，ilike】，支持排序- GroupName，类型String，支持操作：【eq，like，ilike】，支持排序- CriticalVulListCount，**类型Int**，支持操作：【eq】，**不支持排序**- RiskCount，**类型Int**，支持操作：【eq】，**不支持排序**- VulVersion，类型String，支持操作：【eq，like，ilike】，**不支持排序**- Virusver，类型String，支持操作：【eq，like，ilike】，**不支持排序**- SysRepver，类型String，支持操作：【eq，like，ilike】，**不支持排序**- BaseBoardSn，类型String，支持操作：【eq，like，ilike】，支持排序- Os，类型String，支持操作：【eq，like，ilike】，支持排序- ConnActiveTime，类型String，支持操作：【eq，like，ilike】，**不支持排序**- FirewallStatus，**类型Int**，支持操作：【eq】，**不支持排序**- ProfileName，类型String，支持操作：【eq，like，ilike】，支持排序- DomainName，类型String，支持操作：【eq，like，ilike】，支持排序- SysRepVersion，类型String，支持操作：【eq，like，ilike】，支持排序- VirusVer，类型String，支持操作：【eq，like，ilike】，支持排序- Cpu，类型String，支持操作：【eq，like，ilike】，支持排序- Memory，类型String，支持操作：【eq，like，ilike】，支持排序- HardDiskSize，类型String，支持操作：【eq，like，ilike】，支持排序- HardwareChangeCount，**类型Int**，支持操作：【eq】，支持排序- AccountName，类型String，支持操作：【like.ilike】，支持排序- AccountGroupName，类型String，支持操作：【like.ilike】，支持排序- ScreenRecordingPermission，**类型Int**，支持操作：【eq】，支持排序- DiskAccessPermission，**类型Int**，支持操作：【eq】，支持排序分页参数- PageNum 从1开始，小于等于0时使用默认参数- PageSize 最大值5000，最好不超过100
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param DeviceVirtualGroupId: 终端自定义分组ID（0：获取租户全部自定义分组下的终端数据；其他值：获取具体ID分组下的终端数据）
        # @type DeviceVirtualGroupId: Integer
        # @param OsType: 系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本） ； 不传默认为0）(只支持32位)
        # @type OsType: Integer
        # @param OnlineStatus: 选填，在线状态 （2表示在线，0或者1表示离线）
        # @type OnlineStatus: Integer

        attr_accessor :DomainInstanceId, :Condition, :DeviceVirtualGroupId, :OsType, :OnlineStatus

        def initialize(domaininstanceid=nil, condition=nil, devicevirtualgroupid=nil, ostype=nil, onlinestatus=nil)
          @DomainInstanceId = domaininstanceid
          @Condition = condition
          @DeviceVirtualGroupId = devicevirtualgroupid
          @OsType = ostype
          @OnlineStatus = onlinestatus
        end

        def deserialize(params)
          @DomainInstanceId = params['DomainInstanceId']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @DeviceVirtualGroupId = params['DeviceVirtualGroupId']
          @OsType = params['OsType']
          @OnlineStatus = params['OnlineStatus']
        end
      end

      # DescribeVirtualDevices返回参数结构体
      class DescribeVirtualDevicesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回的具体Data数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DescribeVirtualDevicesPageRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeVirtualDevicesPageRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 业务响应数据
      class DeviceDetail < TencentCloud::Common::AbstractModel
        # @param Id: <p>设备ID</p>
        # @type Id: Integer
        # @param Mid: <p>设备唯一标识码，在ioa中每个设备有唯一标识码</p>
        # @type Mid: String
        # @param Name: <p>终端名（设备名）</p>
        # @type Name: String
        # @param GroupId: <p>设备所在分组ID</p>
        # @type GroupId: Integer
        # @param OsType: <p>OS平台，0：Windows 、1： Linux、 2：macOS 、4： Android、 5: iOS。默认是0</p>
        # @type OsType: Integer
        # @param Ip: <p>设备IP地址（出口IP）</p>
        # @type Ip: String
        # @param OnlineStatus: <p>在线状态，2：在线、0或者1:离线</p>
        # @type OnlineStatus: Integer
        # @param Version: <p>客户端版本号-大整数</p>
        # @type Version: String
        # @param StrVersion: <p>客户端版本号-点分字符串</p>
        # @type StrVersion: String
        # @param Itime: <p>首次在线时间</p>
        # @type Itime: String
        # @param ConnActiveTime: <p>最后一次在线时间</p>
        # @type ConnActiveTime: String
        # @param Locked: <p>设备是否加锁 ，1：锁定 0或者2：未锁定。</p>
        # @type Locked: Integer
        # @param LocalIpList: <p>设备本地IP列表, 包括IP</p>
        # @type LocalIpList: String
        # @param HostId: <p>宿主机id（需要宿主机也安装iOA才能显示）</p>
        # @type HostId: Integer
        # @param GroupName: <p>设备所属分组名</p>
        # @type GroupName: String
        # @param GroupNamePath: <p>设备所属分组路径</p>
        # @type GroupNamePath: String
        # @param CriticalVulListCount: <p>未修复高危漏洞数(只支持32位)</p>
        # @type CriticalVulListCount: Integer
        # @param Os: <p>操作系统名称</p>
        # @type Os: String
        # @param OsBits: <p>操作系统位数</p>
        # @type OsBits: Integer
        # @param OsVersion: <p>操作系统版本</p>
        # @type OsVersion: String
        # @param OsLanguage: <p>操作系统语言</p>
        # @type OsLanguage: String
        # @param OsInstallDate: <p>操作系统安装时间</p>
        # @type OsInstallDate: String
        # @param ComputerName: <p>设备名，和Name相同</p>
        # @type ComputerName: String
        # @param DomainName: <p>登录域名</p>
        # @type DomainName: String
        # @param MacAddr: <p>MAC地址</p>
        # @type MacAddr: String
        # @param VulCount: <p>漏洞数</p>
        # @type VulCount: Integer
        # @param RiskCount: <p>病毒风险数</p>
        # @type RiskCount: Integer
        # @param VirusVer: <p>病毒库版本</p>
        # @type VirusVer: String
        # @param VulVersion: <p>漏洞库版本</p>
        # @type VulVersion: String
        # @param SysRepVersion: <p>系统修复引擎版本</p>
        # @type SysRepVersion: String
        # @param VulCriticalList: <p>高危补丁列表</p>
        # @type VulCriticalList: Array
        # @param Tags: <p>标签</p>
        # @type Tags: String
        # @param UserName: <p>终端用户名</p>
        # @type UserName: String
        # @param FirewallStatus: <p>防火墙状态，不等于0表示开启</p>
        # @type FirewallStatus: Integer
        # @param SerialNum: <p>SN序列号</p>
        # @type SerialNum: String
        # @param DeviceStrategyVer: <p>设备管控策略版本</p>
        # @type DeviceStrategyVer: String
        # @param NGNStrategyVer: <p>NGN策略版本</p>
        # @type NGNStrategyVer: String
        # @param IOAUserName: <p>最近登录账户的账号(账号系统用户账号)</p>
        # @type IOAUserName: String
        # @param DeviceNewStrategyVer: <p>设备管控新策略</p>
        # @type DeviceNewStrategyVer: String
        # @param NGNNewStrategyVer: <p>NGN策略新版本</p>
        # @type NGNNewStrategyVer: String
        # @param HostName: <p>宿主机名称（需要宿主机也安装iOA才能显示）</p>
        # @type HostName: String
        # @param Profiles: <p>信息登记数据</p>
        # @type Profiles: Array
        # @param BaseBoardSn: <p>主板序列号</p>
        # @type BaseBoardSn: String
        # @param AccountUsers: <p>绑定账户名称</p>
        # @type AccountUsers: String
        # @param IdentityStrategyVer: <p>身份策略版本</p>
        # @type IdentityStrategyVer: String
        # @param IdentityNewStrategyVer: <p>身份策略新版本</p>
        # @type IdentityNewStrategyVer: String
        # @param AccountGroupName: <p>最近登录账号部门</p>
        # @type AccountGroupName: String
        # @param AccountName: <p>最近登录账户的姓名(账号系统用户姓名)</p>
        # @type AccountName: String
        # @param AccountGroupId: <p>账号组id</p>
        # @type AccountGroupId: Integer
        # @param ActiveStatus: <p>活跃状态 ，1： 活跃、 0： 不活跃</p>
        # @type ActiveStatus: Integer
        # @param LatestLoginTime: <p>最新登录时间</p>
        # @type LatestLoginTime: String
        # @param ScreenRecordingPermission: <p>是否开启录屏权限，仅macOS， 0： 未开启 、1： 开启</p>
        # @type ScreenRecordingPermission: Integer
        # @param DiskAccessPermission: <p>是否开启磁盘访问权限，仅macOS， 0： 未开启、 1： 开启</p>
        # @type DiskAccessPermission: Integer
        # @param InstallationStatus: <p>安装状态（私有化：0: 已安装 1: 已卸载 ）（SaaS及一体化：0: 未知 1: 已安装 2: 已卸载）</p>
        # @type InstallationStatus: Integer
        # @param RemarkName: <p>终端备注名</p>
        # @type RemarkName: String
        # @param BiosUuid: <p>BiosUUID（启动盘标识符）</p>
        # @type BiosUuid: String

        attr_accessor :Id, :Mid, :Name, :GroupId, :OsType, :Ip, :OnlineStatus, :Version, :StrVersion, :Itime, :ConnActiveTime, :Locked, :LocalIpList, :HostId, :GroupName, :GroupNamePath, :CriticalVulListCount, :Os, :OsBits, :OsVersion, :OsLanguage, :OsInstallDate, :ComputerName, :DomainName, :MacAddr, :VulCount, :RiskCount, :VirusVer, :VulVersion, :SysRepVersion, :VulCriticalList, :Tags, :UserName, :FirewallStatus, :SerialNum, :DeviceStrategyVer, :NGNStrategyVer, :IOAUserName, :DeviceNewStrategyVer, :NGNNewStrategyVer, :HostName, :Profiles, :BaseBoardSn, :AccountUsers, :IdentityStrategyVer, :IdentityNewStrategyVer, :AccountGroupName, :AccountName, :AccountGroupId, :ActiveStatus, :LatestLoginTime, :ScreenRecordingPermission, :DiskAccessPermission, :InstallationStatus, :RemarkName, :BiosUuid

        def initialize(id=nil, mid=nil, name=nil, groupid=nil, ostype=nil, ip=nil, onlinestatus=nil, version=nil, strversion=nil, itime=nil, connactivetime=nil, locked=nil, localiplist=nil, hostid=nil, groupname=nil, groupnamepath=nil, criticalvullistcount=nil, os=nil, osbits=nil, osversion=nil, oslanguage=nil, osinstalldate=nil, computername=nil, domainname=nil, macaddr=nil, vulcount=nil, riskcount=nil, virusver=nil, vulversion=nil, sysrepversion=nil, vulcriticallist=nil, tags=nil, username=nil, firewallstatus=nil, serialnum=nil, devicestrategyver=nil, ngnstrategyver=nil, ioausername=nil, devicenewstrategyver=nil, ngnnewstrategyver=nil, hostname=nil, profiles=nil, baseboardsn=nil, accountusers=nil, identitystrategyver=nil, identitynewstrategyver=nil, accountgroupname=nil, accountname=nil, accountgroupid=nil, activestatus=nil, latestlogintime=nil, screenrecordingpermission=nil, diskaccesspermission=nil, installationstatus=nil, remarkname=nil, biosuuid=nil)
          @Id = id
          @Mid = mid
          @Name = name
          @GroupId = groupid
          @OsType = ostype
          @Ip = ip
          @OnlineStatus = onlinestatus
          @Version = version
          @StrVersion = strversion
          @Itime = itime
          @ConnActiveTime = connactivetime
          @Locked = locked
          @LocalIpList = localiplist
          @HostId = hostid
          @GroupName = groupname
          @GroupNamePath = groupnamepath
          @CriticalVulListCount = criticalvullistcount
          @Os = os
          @OsBits = osbits
          @OsVersion = osversion
          @OsLanguage = oslanguage
          @OsInstallDate = osinstalldate
          @ComputerName = computername
          @DomainName = domainname
          @MacAddr = macaddr
          @VulCount = vulcount
          @RiskCount = riskcount
          @VirusVer = virusver
          @VulVersion = vulversion
          @SysRepVersion = sysrepversion
          @VulCriticalList = vulcriticallist
          @Tags = tags
          @UserName = username
          @FirewallStatus = firewallstatus
          @SerialNum = serialnum
          @DeviceStrategyVer = devicestrategyver
          @NGNStrategyVer = ngnstrategyver
          @IOAUserName = ioausername
          @DeviceNewStrategyVer = devicenewstrategyver
          @NGNNewStrategyVer = ngnnewstrategyver
          @HostName = hostname
          @Profiles = profiles
          @BaseBoardSn = baseboardsn
          @AccountUsers = accountusers
          @IdentityStrategyVer = identitystrategyver
          @IdentityNewStrategyVer = identitynewstrategyver
          @AccountGroupName = accountgroupname
          @AccountName = accountname
          @AccountGroupId = accountgroupid
          @ActiveStatus = activestatus
          @LatestLoginTime = latestlogintime
          @ScreenRecordingPermission = screenrecordingpermission
          @DiskAccessPermission = diskaccesspermission
          @InstallationStatus = installationstatus
          @RemarkName = remarkname
          @BiosUuid = biosuuid
        end

        def deserialize(params)
          @Id = params['Id']
          @Mid = params['Mid']
          @Name = params['Name']
          @GroupId = params['GroupId']
          @OsType = params['OsType']
          @Ip = params['Ip']
          @OnlineStatus = params['OnlineStatus']
          @Version = params['Version']
          @StrVersion = params['StrVersion']
          @Itime = params['Itime']
          @ConnActiveTime = params['ConnActiveTime']
          @Locked = params['Locked']
          @LocalIpList = params['LocalIpList']
          @HostId = params['HostId']
          @GroupName = params['GroupName']
          @GroupNamePath = params['GroupNamePath']
          @CriticalVulListCount = params['CriticalVulListCount']
          @Os = params['Os']
          @OsBits = params['OsBits']
          @OsVersion = params['OsVersion']
          @OsLanguage = params['OsLanguage']
          @OsInstallDate = params['OsInstallDate']
          @ComputerName = params['ComputerName']
          @DomainName = params['DomainName']
          @MacAddr = params['MacAddr']
          @VulCount = params['VulCount']
          @RiskCount = params['RiskCount']
          @VirusVer = params['VirusVer']
          @VulVersion = params['VulVersion']
          @SysRepVersion = params['SysRepVersion']
          @VulCriticalList = params['VulCriticalList']
          @Tags = params['Tags']
          @UserName = params['UserName']
          @FirewallStatus = params['FirewallStatus']
          @SerialNum = params['SerialNum']
          @DeviceStrategyVer = params['DeviceStrategyVer']
          @NGNStrategyVer = params['NGNStrategyVer']
          @IOAUserName = params['IOAUserName']
          @DeviceNewStrategyVer = params['DeviceNewStrategyVer']
          @NGNNewStrategyVer = params['NGNNewStrategyVer']
          @HostName = params['HostName']
          unless params['Profiles'].nil?
            @Profiles = []
            params['Profiles'].each do |i|
              deviceprofile_tmp = DeviceProfile.new
              deviceprofile_tmp.deserialize(i)
              @Profiles << deviceprofile_tmp
            end
          end
          @BaseBoardSn = params['BaseBoardSn']
          @AccountUsers = params['AccountUsers']
          @IdentityStrategyVer = params['IdentityStrategyVer']
          @IdentityNewStrategyVer = params['IdentityNewStrategyVer']
          @AccountGroupName = params['AccountGroupName']
          @AccountName = params['AccountName']
          @AccountGroupId = params['AccountGroupId']
          @ActiveStatus = params['ActiveStatus']
          @LatestLoginTime = params['LatestLoginTime']
          @ScreenRecordingPermission = params['ScreenRecordingPermission']
          @DiskAccessPermission = params['DiskAccessPermission']
          @InstallationStatus = params['InstallationStatus']
          @RemarkName = params['RemarkName']
          @BiosUuid = params['BiosUuid']
        end
      end

      # 业务响应数据
      class DeviceDownloadTask < TencentCloud::Common::AbstractModel
        # @param DownloadURL: 同步数据下载的url
        # @type DownloadURL: String
        # @param TaskId: 异步任务id，需要根据id去任务中心下载
        # @type TaskId: Integer

        attr_accessor :DownloadURL, :TaskId

        def initialize(downloadurl=nil, taskid=nil)
          @DownloadURL = downloadurl
          @TaskId = taskid
        end

        def deserialize(params)
          @DownloadURL = params['DownloadURL']
          @TaskId = params['TaskId']
        end
      end

      # 返回的数组列表
      class DeviceGroupDetail < TencentCloud::Common::AbstractModel
        # @param Id: <p>设备组id</p>
        # @type Id: Integer
        # @param Name: <p>设备组名称</p>
        # @type Name: String
        # @param Description: <p>设备组描述</p>
        # @type Description: String
        # @param ParentId: <p>父节点id</p>
        # @type ParentId: Integer
        # @param IdPath: <p>基于id的节点路径</p>
        # @type IdPath: String
        # @param NamePath: <p>基于名称的节点路径</p>
        # @type NamePath: String
        # @param Locked: <p>分组锁定状态</p>
        # @type Locked: Integer
        # @param OsType: <p>系统类型（0: win，1：linux，2: mac，4：android，5：ios   ）</p>
        # @type OsType: Integer
        # @param Sort: <p>排序</p>
        # @type Sort: Integer
        # @param FromAuto: <p>是否自动调整</p>
        # @type FromAuto: Integer
        # @param Count: <p>子节点数量</p>
        # @type Count: Integer
        # @param Icon: <p>图标</p>
        # @type Icon: String
        # @param WithIp: <p>是否有ip</p>
        # @type WithIp: Integer
        # @param HasIp: <p>是否有组ip</p>
        # @type HasIp: Boolean
        # @param IsLeaf: <p>是否是叶子节点</p>
        # @type IsLeaf: Boolean
        # @param ReadOnly: <p>是否只读</p>
        # @type ReadOnly: Boolean
        # @param BindAccount: <p>对应绑定的账号id</p>
        # @type BindAccount: Integer
        # @param BindAccountName: <p>绑定账号的用户名</p>
        # @type BindAccountName: String

        attr_accessor :Id, :Name, :Description, :ParentId, :IdPath, :NamePath, :Locked, :OsType, :Sort, :FromAuto, :Count, :Icon, :WithIp, :HasIp, :IsLeaf, :ReadOnly, :BindAccount, :BindAccountName

        def initialize(id=nil, name=nil, description=nil, parentid=nil, idpath=nil, namepath=nil, locked=nil, ostype=nil, sort=nil, fromauto=nil, count=nil, icon=nil, withip=nil, hasip=nil, isleaf=nil, readonly=nil, bindaccount=nil, bindaccountname=nil)
          @Id = id
          @Name = name
          @Description = description
          @ParentId = parentid
          @IdPath = idpath
          @NamePath = namepath
          @Locked = locked
          @OsType = ostype
          @Sort = sort
          @FromAuto = fromauto
          @Count = count
          @Icon = icon
          @WithIp = withip
          @HasIp = hasip
          @IsLeaf = isleaf
          @ReadOnly = readonly
          @BindAccount = bindaccount
          @BindAccountName = bindaccountname
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Description = params['Description']
          @ParentId = params['ParentId']
          @IdPath = params['IdPath']
          @NamePath = params['NamePath']
          @Locked = params['Locked']
          @OsType = params['OsType']
          @Sort = params['Sort']
          @FromAuto = params['FromAuto']
          @Count = params['Count']
          @Icon = params['Icon']
          @WithIp = params['WithIp']
          @HasIp = params['HasIp']
          @IsLeaf = params['IsLeaf']
          @ReadOnly = params['ReadOnly']
          @BindAccount = params['BindAccount']
          @BindAccountName = params['BindAccountName']
        end
      end

      # 多网卡MAC地址等列表数据
      class DeviceNetworkCardBrief < TencentCloud::Common::AbstractModel
        # @param MacAddress: <p>MAC地址</p>
        # @type MacAddress: String
        # @param NetworkCardName: <p>网卡名称</p>
        # @type NetworkCardName: String
        # @param NetworkCardType: <p>网卡类型</p><p>枚举值：</p><ul><li>1： 物理网卡</li><li>2： 虚拟网卡</li></ul>
        # @type NetworkCardType: Integer
        # @param NetworkCardStatus: <p>网卡状态</p><p>枚举值：</p><ul><li>1： 启用中</li><li>2： 未启用</li></ul>
        # @type NetworkCardStatus: Integer
        # @param Ipv4Address: <p>IPv4地址</p>
        # @type Ipv4Address: String
        # @param Ipv6Address: <p>IPv6地址</p>
        # @type Ipv6Address: String

        attr_accessor :MacAddress, :NetworkCardName, :NetworkCardType, :NetworkCardStatus, :Ipv4Address, :Ipv6Address

        def initialize(macaddress=nil, networkcardname=nil, networkcardtype=nil, networkcardstatus=nil, ipv4address=nil, ipv6address=nil)
          @MacAddress = macaddress
          @NetworkCardName = networkcardname
          @NetworkCardType = networkcardtype
          @NetworkCardStatus = networkcardstatus
          @Ipv4Address = ipv4address
          @Ipv6Address = ipv6address
        end

        def deserialize(params)
          @MacAddress = params['MacAddress']
          @NetworkCardName = params['NetworkCardName']
          @NetworkCardType = params['NetworkCardType']
          @NetworkCardStatus = params['NetworkCardStatus']
          @Ipv4Address = params['Ipv4Address']
          @Ipv6Address = params['Ipv6Address']
        end
      end

      # 分页的具体数据对象
      class DeviceNetworkInfo < TencentCloud::Common::AbstractModel
        # @param LocalAddr: 本地地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LocalAddr: String
        # @param LocalPort: 本地端口
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LocalPort: Integer
        # @param ProcessId: 进程id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessId: Integer
        # @param ProcessName: 进程名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessName: String
        # @param Protocol: 协议
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Protocol: String
        # @param RemoteAddr: 远程地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RemoteAddr: String
        # @param RemotePort: 远程端口
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RemotePort: Integer
        # @param State: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: Integer

        attr_accessor :LocalAddr, :LocalPort, :ProcessId, :ProcessName, :Protocol, :RemoteAddr, :RemotePort, :State

        def initialize(localaddr=nil, localport=nil, processid=nil, processname=nil, protocol=nil, remoteaddr=nil, remoteport=nil, state=nil)
          @LocalAddr = localaddr
          @LocalPort = localport
          @ProcessId = processid
          @ProcessName = processname
          @Protocol = protocol
          @RemoteAddr = remoteaddr
          @RemotePort = remoteport
          @State = state
        end

        def deserialize(params)
          @LocalAddr = params['LocalAddr']
          @LocalPort = params['LocalPort']
          @ProcessId = params['ProcessId']
          @ProcessName = params['ProcessName']
          @Protocol = params['Protocol']
          @RemoteAddr = params['RemoteAddr']
          @RemotePort = params['RemotePort']
          @State = params['State']
        end
      end

      # 分页的具体数据对象
      class DeviceProcessInfo < TencentCloud::Common::AbstractModel
        # @param CmdLine: 命令行
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CmdLine: String
        # @param Memory: 内存
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Memory: String
        # @param Name: 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Path: 路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param ProcessId: 进程id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessId: Integer
        # @param User: 启动用户
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type User: String

        attr_accessor :CmdLine, :Memory, :Name, :Path, :ProcessId, :User

        def initialize(cmdline=nil, memory=nil, name=nil, path=nil, processid=nil, user=nil)
          @CmdLine = cmdline
          @Memory = memory
          @Name = name
          @Path = path
          @ProcessId = processid
          @User = user
        end

        def deserialize(params)
          @CmdLine = params['CmdLine']
          @Memory = params['Memory']
          @Name = params['Name']
          @Path = params['Path']
          @ProcessId = params['ProcessId']
          @User = params['User']
        end
      end

      # 信息登记数据
      class DeviceProfile < TencentCloud::Common::AbstractModel
        # @param Value: <p>值</p>
        # @type Value: String
        # @param FieldId: <p>属性ID(只支持32位)</p>
        # @type FieldId: Integer
        # @param Mid: <p>设备唯一标识码</p>
        # @type Mid: String
        # @param Title: <p>名称</p>
        # @type Title: String
        # @param Type: <p>类型(只支持32位)</p>
        # @type Type: Integer
        # @param Options: <p>可选数据</p>
        # @type Options: String
        # @param IsMust: <p>必填数据</p>
        # @type IsMust: String
        # @param IsCustom: <p>必填数据</p>
        # @type IsCustom: String

        attr_accessor :Value, :FieldId, :Mid, :Title, :Type, :Options, :IsMust, :IsCustom

        def initialize(value=nil, fieldid=nil, mid=nil, title=nil, type=nil, options=nil, ismust=nil, iscustom=nil)
          @Value = value
          @FieldId = fieldid
          @Mid = mid
          @Title = title
          @Type = type
          @Options = options
          @IsMust = ismust
          @IsCustom = iscustom
        end

        def deserialize(params)
          @Value = params['Value']
          @FieldId = params['FieldId']
          @Mid = params['Mid']
          @Title = params['Title']
          @Type = params['Type']
          @Options = params['Options']
          @IsMust = params['IsMust']
          @IsCustom = params['IsCustom']
        end
      end

      # 分页的具体数据对象
      class DeviceServiceInfo < TencentCloud::Common::AbstractModel
        # @param CmdLine: 命令行
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CmdLine: String
        # @param Description: 内存
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Name: 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param ProcessId: 进程id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProcessId: Integer
        # @param StartType: 启动类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartType: Integer
        # @param State: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: Integer
        # @param User: 启动用户
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type User: String

        attr_accessor :CmdLine, :Description, :Name, :ProcessId, :StartType, :State, :User

        def initialize(cmdline=nil, description=nil, name=nil, processid=nil, starttype=nil, state=nil, user=nil)
          @CmdLine = cmdline
          @Description = description
          @Name = name
          @ProcessId = processid
          @StartType = starttype
          @State = state
          @User = user
        end

        def deserialize(params)
          @CmdLine = params['CmdLine']
          @Description = params['Description']
          @Name = params['Name']
          @ProcessId = params['ProcessId']
          @StartType = params['StartType']
          @State = params['State']
          @User = params['User']
        end
      end

      # 设备显卡简要信息
      class DeviceVideoCardBrief < TencentCloud::Common::AbstractModel
        # @param VideoCardName: <p>显卡名称</p>
        # @type VideoCardName: String

        attr_accessor :VideoCardName

        def initialize(videocardname=nil)
          @VideoCardName = videocardname
        end

        def deserialize(params)
          @VideoCardName = params['VideoCardName']
        end
      end

      # 终端自定义分组列表数据
      class DeviceVirtualDeviceGroupsDetail < TencentCloud::Common::AbstractModel
        # @param Id: <p>终端自定义分组id</p>
        # @type Id: Integer
        # @param DeviceVirtualGroupName: <p>自定义分组名称</p>
        # @type DeviceVirtualGroupName: String
        # @param DeviceCount: <p>设备数</p>
        # @type DeviceCount: Integer
        # @param OsType: <p>系统类型（0: win，1：linux，2: mac，4：android，5：ios  ）</p>
        # @type OsType: Integer
        # @param Itime: <p>创建时间</p>
        # @type Itime: String
        # @param Utime: <p>更新时间</p>
        # @type Utime: String

        attr_accessor :Id, :DeviceVirtualGroupName, :DeviceCount, :OsType, :Itime, :Utime

        def initialize(id=nil, devicevirtualgroupname=nil, devicecount=nil, ostype=nil, itime=nil, utime=nil)
          @Id = id
          @DeviceVirtualGroupName = devicevirtualgroupname
          @DeviceCount = devicecount
          @OsType = ostype
          @Itime = itime
          @Utime = utime
        end

        def deserialize(params)
          @Id = params['Id']
          @DeviceVirtualGroupName = params['DeviceVirtualGroupName']
          @DeviceCount = params['DeviceCount']
          @OsType = params['OsType']
          @Itime = params['Itime']
          @Utime = params['Utime']
        end
      end

      # 企业目录的配置数据
      class DirectoryConfigData < TencentCloud::Common::AbstractModel
        # @param Id: <p>企业目录 ID</p>
        # @type Id: Integer
        # @param Type: <p>目录对应身份源类型</p><p>枚举值：</p><ul><li>WeCom： 企业微信</li><li>Lark： 飞书</li><li>DingTalk： 钉钉</li><li>MicrosoftEntraID： 微软 AAD</li></ul>
        # @type Type: String
        # @param Name: <p>企业目录名称</p>
        # @type Name: String
        # @param Config: <p>使用 JSON 字符串表示的配置信息</p>
        # @type Config: String
        # @param SyncEnable: <p>是否开启了定时同步</p>
        # @type SyncEnable: Boolean
        # @param SyncPolicy: <p>定时同步的策略</p><p>枚举值：</p><ul><li>4hours： 按创建时间开始的每 4 小时</li><li>daily： 每日</li><li>weekly： 每周</li></ul>
        # @type SyncPolicy: String
        # @param SyncPolicyParams: <p>JSON 字符串，针对不同类型的同步策略，提取对应不同的值</p>
        # @type SyncPolicyParams: String
        # @param CreateAuthConfig: <p>是否配置了同步创建认证配置</p>
        # @type CreateAuthConfig: Boolean
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param SourceId: <p>对应 Config 的配置 ID</p>
        # @type SourceId: String
        # @param DisplayOnLoginPage: <p>是否在登录页展示</p>
        # @type DisplayOnLoginPage: Boolean
        # @param NameI18n: <p>名称多语言</p>
        # @type NameI18n: Array

        attr_accessor :Id, :Type, :Name, :Config, :SyncEnable, :SyncPolicy, :SyncPolicyParams, :CreateAuthConfig, :Description, :SourceId, :DisplayOnLoginPage, :NameI18n

        def initialize(id=nil, type=nil, name=nil, config=nil, syncenable=nil, syncpolicy=nil, syncpolicyparams=nil, createauthconfig=nil, description=nil, sourceid=nil, displayonloginpage=nil, namei18n=nil)
          @Id = id
          @Type = type
          @Name = name
          @Config = config
          @SyncEnable = syncenable
          @SyncPolicy = syncpolicy
          @SyncPolicyParams = syncpolicyparams
          @CreateAuthConfig = createauthconfig
          @Description = description
          @SourceId = sourceid
          @DisplayOnLoginPage = displayonloginpage
          @NameI18n = namei18n
        end

        def deserialize(params)
          @Id = params['Id']
          @Type = params['Type']
          @Name = params['Name']
          @Config = params['Config']
          @SyncEnable = params['SyncEnable']
          @SyncPolicy = params['SyncPolicy']
          @SyncPolicyParams = params['SyncPolicyParams']
          @CreateAuthConfig = params['CreateAuthConfig']
          @Description = params['Description']
          @SourceId = params['SourceId']
          @DisplayOnLoginPage = params['DisplayOnLoginPage']
          unless params['NameI18n'].nil?
            @NameI18n = []
            params['NameI18n'].each do |i|
              i18nstring_tmp = I18nString.new
              i18nstring_tmp.deserialize(i)
              @NameI18n << i18nstring_tmp
            end
          end
        end
      end

      # 创建/编辑企业目录配置之后返回结果数据
      class DirectoryConfigResultData < TencentCloud::Common::AbstractModel
        # @param Id: <p>企业目录 ID</p>
        # @type Id: Integer
        # @param Name: <p>企业目录名称</p>
        # @type Name: String
        # @param IdentifySourceId: <p>身份源配置 ID</p>
        # @type IdentifySourceId: String
        # @param CreateAuthConfig: <p>是否同步创建了认证配置</p>
        # @type CreateAuthConfig: Boolean
        # @param AuthSourceId: <p>认证源配置 ID</p>
        # @type AuthSourceId: String
        # @param AuthConfigId: <p>认证配置 ID</p>
        # @type AuthConfigId: Integer
        # @param AuthPolicyId: <p>认证策略 ID</p>
        # @type AuthPolicyId: Integer
        # @param AuthSupportPlatforms: <p>认证支持的平台, PC 或 Mobile</p>
        # @type AuthSupportPlatforms: Array
        # @param AuthMethods: <p>认证方式，授权认证/扫码认证 等</p>
        # @type AuthMethods: Array
        # @param NameI18n: <p>名称多语言支持</p>
        # @type NameI18n: Array

        attr_accessor :Id, :Name, :IdentifySourceId, :CreateAuthConfig, :AuthSourceId, :AuthConfigId, :AuthPolicyId, :AuthSupportPlatforms, :AuthMethods, :NameI18n

        def initialize(id=nil, name=nil, identifysourceid=nil, createauthconfig=nil, authsourceid=nil, authconfigid=nil, authpolicyid=nil, authsupportplatforms=nil, authmethods=nil, namei18n=nil)
          @Id = id
          @Name = name
          @IdentifySourceId = identifysourceid
          @CreateAuthConfig = createauthconfig
          @AuthSourceId = authsourceid
          @AuthConfigId = authconfigid
          @AuthPolicyId = authpolicyid
          @AuthSupportPlatforms = authsupportplatforms
          @AuthMethods = authmethods
          @NameI18n = namei18n
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @IdentifySourceId = params['IdentifySourceId']
          @CreateAuthConfig = params['CreateAuthConfig']
          @AuthSourceId = params['AuthSourceId']
          @AuthConfigId = params['AuthConfigId']
          @AuthPolicyId = params['AuthPolicyId']
          @AuthSupportPlatforms = params['AuthSupportPlatforms']
          @AuthMethods = params['AuthMethods']
          unless params['NameI18n'].nil?
            @NameI18n = []
            params['NameI18n'].each do |i|
              i18nstring_tmp = I18nString.new
              i18nstring_tmp.deserialize(i)
              @NameI18n << i18nstring_tmp
            end
          end
        end
      end

      # ExportDeviceDownloadTask请求参数结构体
      class ExportDeviceDownloadTaskRequest < TencentCloud::Common::AbstractModel
        # @param OsType: 系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本） ； 不传默认为0）(只支持32位)
        # @type OsType: Integer
        # @param DomainInstanceId: 管理域实例ID，用于CAM管理域权限分配。若企业未进行管理域的划分，可直接传入根域"1"，此时表示针对当前企业的全部设备和账号进行接口CRUD，具体CRUD的影响范围限制于相应接口的入参。
        # @type DomainInstanceId: String
        # @param GroupId: 分组id
        # @type GroupId: Integer
        # @param OnlineStatus:  在线状态 2 在线 0，1 离线
        # @type OnlineStatus: Integer
        # @param ExportOrder: 导出顺序，接口返回的数据字段
        # @type ExportOrder: String
        # @param ExportType:  导出类型， 0：终端树；7:硬件信息列表导出；
        # @type ExportType: Integer
        # @param Condition: 过滤条件。同DescribeDevices接口
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`

        attr_accessor :OsType, :DomainInstanceId, :GroupId, :OnlineStatus, :ExportOrder, :ExportType, :Condition

        def initialize(ostype=nil, domaininstanceid=nil, groupid=nil, onlinestatus=nil, exportorder=nil, exporttype=nil, condition=nil)
          @OsType = ostype
          @DomainInstanceId = domaininstanceid
          @GroupId = groupid
          @OnlineStatus = onlinestatus
          @ExportOrder = exportorder
          @ExportType = exporttype
          @Condition = condition
        end

        def deserialize(params)
          @OsType = params['OsType']
          @DomainInstanceId = params['DomainInstanceId']
          @GroupId = params['GroupId']
          @OnlineStatus = params['OnlineStatus']
          @ExportOrder = params['ExportOrder']
          @ExportType = params['ExportType']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
        end
      end

      # ExportDeviceDownloadTask返回参数结构体
      class ExportDeviceDownloadTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: 业务响应数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DeviceDownloadTask`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeviceDownloadTask.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 业务响应数据
      class ExportSoftwareDownloadUrlRspData < TencentCloud::Common::AbstractModel
        # @param DownloadURL: 下载的url
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DownloadURL: String
        # @param TaskId: 超过一定时间走异步任务
        # @type TaskId: Integer

        attr_accessor :DownloadURL, :TaskId

        def initialize(downloadurl=nil, taskid=nil)
          @DownloadURL = downloadurl
          @TaskId = taskid
        end

        def deserialize(params)
          @DownloadURL = params['DownloadURL']
          @TaskId = params['TaskId']
        end
      end

      # ExportSoftwareInformationList请求参数结构体
      class ExportSoftwareInformationListRequest < TencentCloud::Common::AbstractModel
        # @param Mid: 终端唯一标识Mid
        # @type Mid: String
        # @param Condition: 过滤条件、分页参数
        # <li>Name - String - 过滤支持：是 - 操作符:eq,like - 排序支持：是 。</li>
        # @type Condition: :class:`Tencentcloud::Ioa.v20220601.models.Condition`
        # @param OsType: 系统类型0:win 2:mac
        # @type OsType: Integer

        attr_accessor :Mid, :Condition, :OsType

        def initialize(mid=nil, condition=nil, ostype=nil)
          @Mid = mid
          @Condition = condition
          @OsType = ostype
        end

        def deserialize(params)
          @Mid = params['Mid']
          unless params['Condition'].nil?
            @Condition = Condition.new
            @Condition.deserialize(params['Condition'])
          end
          @OsType = params['OsType']
        end
      end

      # ExportSoftwareInformationList返回参数结构体
      class ExportSoftwareInformationListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 业务响应数据
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.ExportSoftwareDownloadUrlRspData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ExportSoftwareDownloadUrlRspData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # Filters 条件过滤
      class Filter < TencentCloud::Common::AbstractModel
        # @param Field: 过滤字段
        # @type Field: String
        # @param Operator: 过滤方式： eq:等于,net:不等于,like,nlike,gt:大于,lt:小于,egt:大于等于,elt:小于等于。具体支持哪些过滤方式，结合具体接口字段描述来定
        # @type Operator: String
        # @param Values: 过滤条件
        # @type Values: Array

        attr_accessor :Field, :Operator, :Values

        def initialize(field=nil, operator=nil, values=nil)
          @Field = field
          @Operator = operator
          @Values = values
        end

        def deserialize(params)
          @Field = params['Field']
          @Operator = params['Operator']
          @Values = params['Values']
        end
      end

      # FilterGroups 条件过滤组
      class FilterGroup < TencentCloud::Common::AbstractModel
        # @param Filters: Filters 条件过滤
        # @type Filters: Array

        attr_accessor :Filters

        def initialize(filters=nil)
          @Filters = filters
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
        end
      end

      # 账号分组详情响应数据
      class GetAccountGroupData < TencentCloud::Common::AbstractModel
        # @param NamePath: <p>分组名称全路径，点分格式</p>
        # @type NamePath: String
        # @param IdPathArr: <p>分组ID全路径，数组格式</p>
        # @type IdPathArr: Array
        # @param ExtraInfo: <p>分组扩展信息</p>
        # @type ExtraInfo: String
        # @param Utime: <p>最后更新时间</p>
        # @type Utime: String
        # @param ParentId: <p>当前分组的父分组ID</p>
        # @type ParentId: Integer
        # @param OrgId: <p>源账号组ID，该字段仅适用于第三方同步的组织架构，通过OrgId-Id构成源组织架构分组ID-现组织架构分组ID映射关系</p>
        # @type OrgId: String
        # @param Name: <p>分组名称</p>
        # @type Name: String
        # @param Id: <p>分组ID</p>
        # @type Id: Integer
        # @param Description: <p>分组描述</p>
        # @type Description: String
        # @param Source: <p>分组导入源(只支持32位)</p>
        # @type Source: Integer
        # @param IdPath: <p>分组ID全路径，点分格式</p>
        # @type IdPath: String
        # @param Itime: <p>创建时间</p>
        # @type Itime: String
        # @param ParentOrgId: <p>父源账号组ID，该字段仅适用于第三方同步的组织架构</p>
        # @type ParentOrgId: String
        # @param Import: <p>导入信息,json格式</p>
        # @type Import: String
        # @param ImportEnable: <p>是否开启导入架构</p>
        # @type ImportEnable: Boolean
        # @param ImportType: <p>导入类型</p>
        # @type ImportType: String
        # @param MiniIamId: <p>miniIAMId，MiniIAM源才有</p>
        # @type MiniIamId: String

        attr_accessor :NamePath, :IdPathArr, :ExtraInfo, :Utime, :ParentId, :OrgId, :Name, :Id, :Description, :Source, :IdPath, :Itime, :ParentOrgId, :Import, :ImportEnable, :ImportType, :MiniIamId

        def initialize(namepath=nil, idpatharr=nil, extrainfo=nil, utime=nil, parentid=nil, orgid=nil, name=nil, id=nil, description=nil, source=nil, idpath=nil, itime=nil, parentorgid=nil, import=nil, importenable=nil, importtype=nil, miniiamid=nil)
          @NamePath = namepath
          @IdPathArr = idpatharr
          @ExtraInfo = extrainfo
          @Utime = utime
          @ParentId = parentid
          @OrgId = orgid
          @Name = name
          @Id = id
          @Description = description
          @Source = source
          @IdPath = idpath
          @Itime = itime
          @ParentOrgId = parentorgid
          @Import = import
          @ImportEnable = importenable
          @ImportType = importtype
          @MiniIamId = miniiamid
        end

        def deserialize(params)
          @NamePath = params['NamePath']
          @IdPathArr = params['IdPathArr']
          @ExtraInfo = params['ExtraInfo']
          @Utime = params['Utime']
          @ParentId = params['ParentId']
          @OrgId = params['OrgId']
          @Name = params['Name']
          @Id = params['Id']
          @Description = params['Description']
          @Source = params['Source']
          @IdPath = params['IdPath']
          @Itime = params['Itime']
          @ParentOrgId = params['ParentOrgId']
          @Import = params['Import']
          @ImportEnable = params['ImportEnable']
          @ImportType = params['ImportType']
          @MiniIamId = params['MiniIamId']
        end
      end

      # 授权操作
      class GrantResourceOperationByAccountGroups < TencentCloud::Common::AbstractModel
        # @param OperationType: 操作类型: 1-增加授权 2-删除授权;
        # @type OperationType: Integer
        # @param ResourceId: 资源或资源组Id
        # @type ResourceId: Integer
        # @param ResourceType: 资源类型 ,1:资源 2:资源组
        # @type ResourceType: Integer
        # @param ExpireTime: 过期时间,时间戳(秒)
        # @type ExpireTime: Integer
        # @param AccountGroupId: 分组id
        # @type AccountGroupId: Integer

        attr_accessor :OperationType, :ResourceId, :ResourceType, :ExpireTime, :AccountGroupId

        def initialize(operationtype=nil, resourceid=nil, resourcetype=nil, expiretime=nil, accountgroupid=nil)
          @OperationType = operationtype
          @ResourceId = resourceid
          @ResourceType = resourcetype
          @ExpireTime = expiretime
          @AccountGroupId = accountgroupid
        end

        def deserialize(params)
          @OperationType = params['OperationType']
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
          @ExpireTime = params['ExpireTime']
          @AccountGroupId = params['AccountGroupId']
        end
      end

      # 授权操作
      class GrantResourceOperationByAccounts < TencentCloud::Common::AbstractModel
        # @param OperationType: 操作类型: 1-增加授权 2-删除授权;
        # @type OperationType: Integer
        # @param ResourceId: 资源或资源组Id
        # @type ResourceId: Integer
        # @param ResourceType: 资源类型 ,1:资源 2:资源组
        # @type ResourceType: Integer
        # @param ExpireTime: 过期时间,时间戳(秒)
        # @type ExpireTime: Integer
        # @param AccountUserId: 账号userid
        # @type AccountUserId: String
        # @param MenuId: 账号目录ID
        # @type MenuId: Integer

        attr_accessor :OperationType, :ResourceId, :ResourceType, :ExpireTime, :AccountUserId, :MenuId

        def initialize(operationtype=nil, resourceid=nil, resourcetype=nil, expiretime=nil, accountuserid=nil, menuid=nil)
          @OperationType = operationtype
          @ResourceId = resourceid
          @ResourceType = resourcetype
          @ExpireTime = expiretime
          @AccountUserId = accountuserid
          @MenuId = menuid
        end

        def deserialize(params)
          @OperationType = params['OperationType']
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
          @ExpireTime = params['ExpireTime']
          @AccountUserId = params['AccountUserId']
          @MenuId = params['MenuId']
        end
      end

      # 授权操作
      class GrantResourceOperationByVirtualGroups < TencentCloud::Common::AbstractModel
        # @param OperationType: 操作类型: 1-增加授权 2-删除授权;
        # @type OperationType: Integer
        # @param ResourceId: 资源或资源组Id
        # @type ResourceId: Integer
        # @param ResourceType: 资源类型 ,1:资源 2:资源组
        # @type ResourceType: Integer
        # @param ExpireTime: 过期时间,时间戳(秒)
        # @type ExpireTime: Integer
        # @param VirtualAccountGroupId: 分组id
        # @type VirtualAccountGroupId: Integer

        attr_accessor :OperationType, :ResourceId, :ResourceType, :ExpireTime, :VirtualAccountGroupId

        def initialize(operationtype=nil, resourceid=nil, resourcetype=nil, expiretime=nil, virtualaccountgroupid=nil)
          @OperationType = operationtype
          @ResourceId = resourceid
          @ResourceType = resourcetype
          @ExpireTime = expiretime
          @VirtualAccountGroupId = virtualaccountgroupid
        end

        def deserialize(params)
          @OperationType = params['OperationType']
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
          @ExpireTime = params['ExpireTime']
          @VirtualAccountGroupId = params['VirtualAccountGroupId']
        end
      end

      # GrantResourcesByAccountGroups请求参数结构体
      class GrantResourcesByAccountGroupsRequest < TencentCloud::Common::AbstractModel
        # @param Operations: 
        # @type Operations: Array

        attr_accessor :Operations

        def initialize(operations=nil)
          @Operations = operations
        end

        def deserialize(params)
          unless params['Operations'].nil?
            @Operations = []
            params['Operations'].each do |i|
              grantresourceoperationbyaccountgroups_tmp = GrantResourceOperationByAccountGroups.new
              grantresourceoperationbyaccountgroups_tmp.deserialize(i)
              @Operations << grantresourceoperationbyaccountgroups_tmp
            end
          end
        end
      end

      # GrantResourcesByAccountGroups返回参数结构体
      class GrantResourcesByAccountGroupsResponse < TencentCloud::Common::AbstractModel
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

      # GrantResourcesByAccounts请求参数结构体
      class GrantResourcesByAccountsRequest < TencentCloud::Common::AbstractModel
        # @param Operations: 
        # @type Operations: Array

        attr_accessor :Operations

        def initialize(operations=nil)
          @Operations = operations
        end

        def deserialize(params)
          unless params['Operations'].nil?
            @Operations = []
            params['Operations'].each do |i|
              grantresourceoperationbyaccounts_tmp = GrantResourceOperationByAccounts.new
              grantresourceoperationbyaccounts_tmp.deserialize(i)
              @Operations << grantresourceoperationbyaccounts_tmp
            end
          end
        end
      end

      # GrantResourcesByAccounts返回参数结构体
      class GrantResourcesByAccountsResponse < TencentCloud::Common::AbstractModel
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

      # GrantResourcesByVirtualGroups请求参数结构体
      class GrantResourcesByVirtualGroupsRequest < TencentCloud::Common::AbstractModel
        # @param Operations: 
        # @type Operations: Array

        attr_accessor :Operations

        def initialize(operations=nil)
          @Operations = operations
        end

        def deserialize(params)
          unless params['Operations'].nil?
            @Operations = []
            params['Operations'].each do |i|
              grantresourceoperationbyvirtualgroups_tmp = GrantResourceOperationByVirtualGroups.new
              grantresourceoperationbyvirtualgroups_tmp.deserialize(i)
              @Operations << grantresourceoperationbyvirtualgroups_tmp
            end
          end
        end
      end

      # GrantResourcesByVirtualGroups返回参数结构体
      class GrantResourcesByVirtualGroupsResponse < TencentCloud::Common::AbstractModel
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

      # 账号分组授权信息
      class GrantedAccountGroupItem < TencentCloud::Common::AbstractModel
        # @param AccountGroupId: <p>账户组Id</p>
        # @type AccountGroupId: Integer
        # @param Name: <p>分组名称</p>
        # @type Name: String
        # @param IdPathArray: <p>所属分组Id</p>
        # @type IdPathArray: Array
        # @param NamePathArray: <p>所属分组NamePathArray</p>
        # @type NamePathArray: Array
        # @param AccountCount: <p>目录id</p>
        # @type AccountCount: Integer
        # @param ExpireTime: <p>过期时间</p>
        # @type ExpireTime: Integer
        # @param RelationId: <p>关联id</p>
        # @type RelationId: Integer

        attr_accessor :AccountGroupId, :Name, :IdPathArray, :NamePathArray, :AccountCount, :ExpireTime, :RelationId

        def initialize(accountgroupid=nil, name=nil, idpatharray=nil, namepatharray=nil, accountcount=nil, expiretime=nil, relationid=nil)
          @AccountGroupId = accountgroupid
          @Name = name
          @IdPathArray = idpatharray
          @NamePathArray = namepatharray
          @AccountCount = accountcount
          @ExpireTime = expiretime
          @RelationId = relationid
        end

        def deserialize(params)
          @AccountGroupId = params['AccountGroupId']
          @Name = params['Name']
          @IdPathArray = params['IdPathArray']
          @NamePathArray = params['NamePathArray']
          @AccountCount = params['AccountCount']
          @ExpireTime = params['ExpireTime']
          @RelationId = params['RelationId']
        end
      end

      # GrantedAccountItem
      class GrantedAccountItem < TencentCloud::Common::AbstractModel
        # @param AccountId: 账户Id
        # @type AccountId: Integer
        # @param UserId: 用户UserId
        # @type UserId: String
        # @param UserName: 用户名称
        # @type UserName: String
        # @param GroupId: 所属分组Id
        # @type GroupId: Integer
        # @param GroupIdPathArray: 分组路劲GroupIdPathArray
        # @type GroupIdPathArray: Array
        # @param GroupNamePathArray: 所属分组NamePathArray
        # @type GroupNamePathArray: Array
        # @param MenuId: 目录id
        # @type MenuId: Integer
        # @param ExpireTime: 过期时间
        # @type ExpireTime: Integer
        # @param RelationId: 关联id
        # @type RelationId: Integer

        attr_accessor :AccountId, :UserId, :UserName, :GroupId, :GroupIdPathArray, :GroupNamePathArray, :MenuId, :ExpireTime, :RelationId

        def initialize(accountid=nil, userid=nil, username=nil, groupid=nil, groupidpatharray=nil, groupnamepatharray=nil, menuid=nil, expiretime=nil, relationid=nil)
          @AccountId = accountid
          @UserId = userid
          @UserName = username
          @GroupId = groupid
          @GroupIdPathArray = groupidpatharray
          @GroupNamePathArray = groupnamepatharray
          @MenuId = menuid
          @ExpireTime = expiretime
          @RelationId = relationid
        end

        def deserialize(params)
          @AccountId = params['AccountId']
          @UserId = params['UserId']
          @UserName = params['UserName']
          @GroupId = params['GroupId']
          @GroupIdPathArray = params['GroupIdPathArray']
          @GroupNamePathArray = params['GroupNamePathArray']
          @MenuId = params['MenuId']
          @ExpireTime = params['ExpireTime']
          @RelationId = params['RelationId']
        end
      end

      # GrantedAccountItem
      class GrantedVirtualGroupItem < TencentCloud::Common::AbstractModel
        # @param VirtualGroupId: 账户组Id
        # @type VirtualGroupId: Integer
        # @param Name: 分组名称
        # @type Name: String
        # @param Description: 描述信息
        # @type Description: String
        # @param AccountCount: 目录id
        # @type AccountCount: Integer
        # @param ExpireTime: 过期时间
        # @type ExpireTime: Integer
        # @param RelationId: 关联id
        # @type RelationId: Integer

        attr_accessor :VirtualGroupId, :Name, :Description, :AccountCount, :ExpireTime, :RelationId

        def initialize(virtualgroupid=nil, name=nil, description=nil, accountcount=nil, expiretime=nil, relationid=nil)
          @VirtualGroupId = virtualgroupid
          @Name = name
          @Description = description
          @AccountCount = accountcount
          @ExpireTime = expiretime
          @RelationId = relationid
        end

        def deserialize(params)
          @VirtualGroupId = params['VirtualGroupId']
          @Name = params['Name']
          @Description = params['Description']
          @AccountCount = params['AccountCount']
          @ExpireTime = params['ExpireTime']
          @RelationId = params['RelationId']
        end
      end

      # I18nString 国际化字符串（对齐云API平台已注册数据结构 ID:131745，用途：入参/出参） 使用方式：通常以 repeated I18nString 数组承载多语言，一条元素装一种语言。 出参示例：[{"Lang":"zh-CN","Value":"策略名"},{"Lang":"en-US","Value":"Policy Name"}] 入参约定：客户端至少提供 zh-CN 一条；后端建议在业务层调用 i18n.MustZhCn 校验。
      class I18nString < TencentCloud::Common::AbstractModel
        # @param Lang: <p>语言枚举</p><p>枚举值：</p><ul><li>zh-CN： 简体中文</li><li>en-US： 英文</li></ul>
        # @type Lang: String
        # @param Value: <p>这是一段业务字符串</p>
        # @type Value: String

        attr_accessor :Lang, :Value

        def initialize(lang=nil, value=nil)
          @Lang = lang
          @Value = value
        end

        def deserialize(params)
          @Lang = params['Lang']
          @Value = params['Value']
        end
      end

      # ModifyBusinessResource请求参数结构体
      class ModifyBusinessResourceRequest < TencentCloud::Common::AbstractModel
        # @param AreaId: <p>业务资源所在的模块id，没有资源模块先创建资源模块(只支持32位)</p>
        # @type AreaId: Integer
        # @param Levels: <p>业务资源优先级 1-65535(只支持32位)</p>
        # @type Levels: Integer
        # @param Protocol: <p>业务资源协议类型,3：所有,2：UDP，1：TCP(只支持32位)</p>
        # @type Protocol: Integer
        # @param ServiceAddress: <p>业务资源地址(ip、域名、ip段)</p>
        # @type ServiceAddress: String
        # @param ServiceId: <p>修改业务资源的id(只支持32位)</p>
        # @type ServiceId: Integer
        # @param ServiceName: <p>业务资源名称，同一个资源模块下面不可重复</p>
        # @type ServiceName: String
        # @param ServicePort: <p>业务资源端口 all,1-65535</p>
        # @type ServicePort: String
        # @param ServiceType: <p>业务资源类型:ip,domain,ip_section，对应ip、域名、ip段</p>
        # @type ServiceType: String
        # @param ConnectivityCheckInterval: <p>连通性检查测试间隔数值，最小为1，默认1(只支持32位)</p>
        # @type ConnectivityCheckInterval: Integer
        # @param ConnectivityCheckIntervalUnit: <p>连通性检查测试间隔单位 minutes/hours/days，默认hours</p>
        # @type ConnectivityCheckIntervalUnit: String
        # @param ConnectivityCheckSwitch: <p>连通性检查开关，0-关闭 1-开启，默认1(只支持32位)</p>
        # @type ConnectivityCheckSwitch: Integer
        # @param Description: <p>资源描述</p>
        # @type Description: String
        # @param DirectConn: <p>是否走代理,该参数不传，默认为0, 2：内外网直连，1：内网直连， 0：不启用代理配置(只支持32位)</p>
        # @type DirectConn: Integer
        # @param ServiceNetwork: <p>资源网络类型：1-内网资源 2-外网资源，默认1</p>
        # @type ServiceNetwork: Integer
        # @param URLAuditId: <p>URL审计证书ID列表，多个用分号分隔</p>
        # @type URLAuditId: String
        # @param URLAuditState: <p>URL审计开关：0-关闭 1-开启，默认0</p>
        # @type URLAuditState: Integer
        # @param URLPath: <p>URL审计路径，多个用分号分隔</p>
        # @type URLPath: String
        # @param WireGuardTunnel: <p>是否启用L3网络：1-不启用 2-启用，默认1</p>
        # @type WireGuardTunnel: Integer

        attr_accessor :AreaId, :Levels, :Protocol, :ServiceAddress, :ServiceId, :ServiceName, :ServicePort, :ServiceType, :ConnectivityCheckInterval, :ConnectivityCheckIntervalUnit, :ConnectivityCheckSwitch, :Description, :DirectConn, :ServiceNetwork, :URLAuditId, :URLAuditState, :URLPath, :WireGuardTunnel

        def initialize(areaid=nil, levels=nil, protocol=nil, serviceaddress=nil, serviceid=nil, servicename=nil, serviceport=nil, servicetype=nil, connectivitycheckinterval=nil, connectivitycheckintervalunit=nil, connectivitycheckswitch=nil, description=nil, directconn=nil, servicenetwork=nil, urlauditid=nil, urlauditstate=nil, urlpath=nil, wireguardtunnel=nil)
          @AreaId = areaid
          @Levels = levels
          @Protocol = protocol
          @ServiceAddress = serviceaddress
          @ServiceId = serviceid
          @ServiceName = servicename
          @ServicePort = serviceport
          @ServiceType = servicetype
          @ConnectivityCheckInterval = connectivitycheckinterval
          @ConnectivityCheckIntervalUnit = connectivitycheckintervalunit
          @ConnectivityCheckSwitch = connectivitycheckswitch
          @Description = description
          @DirectConn = directconn
          @ServiceNetwork = servicenetwork
          @URLAuditId = urlauditid
          @URLAuditState = urlauditstate
          @URLPath = urlpath
          @WireGuardTunnel = wireguardtunnel
        end

        def deserialize(params)
          @AreaId = params['AreaId']
          @Levels = params['Levels']
          @Protocol = params['Protocol']
          @ServiceAddress = params['ServiceAddress']
          @ServiceId = params['ServiceId']
          @ServiceName = params['ServiceName']
          @ServicePort = params['ServicePort']
          @ServiceType = params['ServiceType']
          @ConnectivityCheckInterval = params['ConnectivityCheckInterval']
          @ConnectivityCheckIntervalUnit = params['ConnectivityCheckIntervalUnit']
          @ConnectivityCheckSwitch = params['ConnectivityCheckSwitch']
          @Description = params['Description']
          @DirectConn = params['DirectConn']
          @ServiceNetwork = params['ServiceNetwork']
          @URLAuditId = params['URLAuditId']
          @URLAuditState = params['URLAuditState']
          @URLPath = params['URLPath']
          @WireGuardTunnel = params['WireGuardTunnel']
        end
      end

      # ModifyBusinessResource返回参数结构体
      class ModifyBusinessResourceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCompanyDirectoryConfig请求参数结构体
      class ModifyCompanyDirectoryConfigRequest < TencentCloud::Common::AbstractModel
        # @param Type: <p>企业目录类型</p>
        # @type Type: String
        # @param Name: <p>企业目录名</p>
        # @type Name: String
        # @param Config: <p>使用 JSON 字符串表示的配置信息</p><p>调用此接口前，需要先调用DescribeCompanyDirectoryConfig获取完整的配置，然后对里面需要更新的配置进行修改，请求的时候必须传完整配置，否则可能导致配置缺失出现错误。如果是脱敏的信息，保持原样的脱敏格式提交，如果和脱敏格式不一致，会认为是新的配置值更新原有配置</p>
        # @type Config: String
        # @param SyncEnable: <p>是否开启定时同步</p>
        # @type SyncEnable: Boolean
        # @param SyncPolicy: <p>定时同步的策略，枚举值：支持每4小时（4hours）/每日定时（daily）/每周定时（weekly）</p>
        # @type SyncPolicy: String
        # @param SyncPolicyParams: <p>JSON 字符串，针对不同类型的同步策略，提取对应不同的值</p>
        # @type SyncPolicyParams: String
        # @param CreateAuthConfig: <p>是否同步创建认证源</p>
        # @type CreateAuthConfig: Boolean
        # @param DisplayOnLoginPage: <p>是否在登录页展示</p>
        # @type DisplayOnLoginPage: Boolean
        # @param Id: <p>企业目录 ID</p>
        # @type Id: Integer
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param NameI18n: <p>名称多语言</p>
        # @type NameI18n: Array

        attr_accessor :Type, :Name, :Config, :SyncEnable, :SyncPolicy, :SyncPolicyParams, :CreateAuthConfig, :DisplayOnLoginPage, :Id, :Description, :NameI18n

        def initialize(type=nil, name=nil, config=nil, syncenable=nil, syncpolicy=nil, syncpolicyparams=nil, createauthconfig=nil, displayonloginpage=nil, id=nil, description=nil, namei18n=nil)
          @Type = type
          @Name = name
          @Config = config
          @SyncEnable = syncenable
          @SyncPolicy = syncpolicy
          @SyncPolicyParams = syncpolicyparams
          @CreateAuthConfig = createauthconfig
          @DisplayOnLoginPage = displayonloginpage
          @Id = id
          @Description = description
          @NameI18n = namei18n
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @Config = params['Config']
          @SyncEnable = params['SyncEnable']
          @SyncPolicy = params['SyncPolicy']
          @SyncPolicyParams = params['SyncPolicyParams']
          @CreateAuthConfig = params['CreateAuthConfig']
          @DisplayOnLoginPage = params['DisplayOnLoginPage']
          @Id = params['Id']
          @Description = params['Description']
          unless params['NameI18n'].nil?
            @NameI18n = []
            params['NameI18n'].each do |i|
              i18nstring_tmp = I18nString.new
              i18nstring_tmp.deserialize(i)
              @NameI18n << i18nstring_tmp
            end
          end
        end
      end

      # ModifyCompanyDirectoryConfig返回参数结构体
      class ModifyCompanyDirectoryConfigResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>编辑企业目录配置的结果</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DirectoryConfigResultData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DirectoryConfigResultData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改转发服务器返回数据
      class ModifyDeliveryServerData < TencentCloud::Common::AbstractModel
        # @param ID: <p>服务器ID</p>
        # @type ID: Integer

        attr_accessor :ID

        def initialize(id=nil)
          @ID = id
        end

        def deserialize(params)
          @ID = params['ID']
        end
      end

      # ModifyDeliveryServer请求参数结构体
      class ModifyDeliveryServerRequest < TencentCloud::Common::AbstractModel
        # @param Data: <p>编辑的数据内容</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.DeliverServerItem`

        attr_accessor :Data

        def initialize(data=nil)
          @Data = data
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeliverServerItem.new
            @Data.deserialize(params['Data'])
          end
        end
      end

      # ModifyDeliveryServer返回参数结构体
      class ModifyDeliveryServerResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>转发服务器返回内容</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.ModifyDeliveryServerData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ModifyDeliveryServerData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改转发策略返回数据
      class ModifyDeliveryStrategyData < TencentCloud::Common::AbstractModel
        # @param ID: <p>策略ID</p>
        # @type ID: Integer

        attr_accessor :ID

        def initialize(id=nil)
          @ID = id
        end

        def deserialize(params)
          @ID = params['ID']
        end
      end

      # ModifyDeliveryStrategy请求参数结构体
      class ModifyDeliveryStrategyRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>策略名称</p>
        # @type Name: String
        # @param LogTypes: <p>转发日志类型列表 身份安全:&quot;040201000000&quot;,资源访问日志:&quot;040203000000&quot;,客户端操作日志:&quot;040202000000&quot;,终端安全日志:&quot;040205000000&quot;,终端管控日志:&quot;040206000000&quot;,终端合规日志:&quot;040207000000&quot;,license授权日志:&quot;040212000000&quot;</p>
        # @type LogTypes: Array
        # @param Type: <p>转发方式 0:syslog, 2:kafka, 3:http(只支持32位)</p>
        # @type Type: Integer
        # @param ConfigId: <p>转发服务器id(只支持32位)</p>
        # @type ConfigId: Integer
        # @param Description: <p>转发策略描述</p>
        # @type Description: String
        # @param Enabled: <p>是否开启</p>
        # @type Enabled: Boolean
        # @param ID: <p>转发策略id 创建时传递 编辑时候无需传递(只支持32位)</p>
        # @type ID: Integer

        attr_accessor :Name, :LogTypes, :Type, :ConfigId, :Description, :Enabled, :ID

        def initialize(name=nil, logtypes=nil, type=nil, configid=nil, description=nil, enabled=nil, id=nil)
          @Name = name
          @LogTypes = logtypes
          @Type = type
          @ConfigId = configid
          @Description = description
          @Enabled = enabled
          @ID = id
        end

        def deserialize(params)
          @Name = params['Name']
          @LogTypes = params['LogTypes']
          @Type = params['Type']
          @ConfigId = params['ConfigId']
          @Description = params['Description']
          @Enabled = params['Enabled']
          @ID = params['ID']
        end
      end

      # ModifyDeliveryStrategy返回参数结构体
      class ModifyDeliveryStrategyResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>策略返回内容</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.ModifyDeliveryStrategyData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ModifyDeliveryStrategyData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyDeviceTrustStatus请求参数结构体
      class ModifyDeviceTrustStatusRequest < TencentCloud::Common::AbstractModel
        # @param Status: <p>设备状态，1表示拉黑，0表示加白</p>
        # @type Status: Integer
        # @param DeviceIDList: <p>设备MID列表</p>
        # @type DeviceIDList: Array
        # @param BlackStatusDeadline: <p>设备拉黑有效期，UnixTime, 单位是 ms,0表示永久有效，默认值是0</p>
        # @type BlackStatusDeadline: Integer
        # @param IdList: <p>DescribeAccuserList返回的Id 列表</p>
        # @type IdList: Array
        # @param UpdateFlags: <p>默认值：0，根据id更新，1根据DeviceIDList</p>
        # @type UpdateFlags: Integer

        attr_accessor :Status, :DeviceIDList, :BlackStatusDeadline, :IdList, :UpdateFlags

        def initialize(status=nil, deviceidlist=nil, blackstatusdeadline=nil, idlist=nil, updateflags=nil)
          @Status = status
          @DeviceIDList = deviceidlist
          @BlackStatusDeadline = blackstatusdeadline
          @IdList = idlist
          @UpdateFlags = updateflags
        end

        def deserialize(params)
          @Status = params['Status']
          @DeviceIDList = params['DeviceIDList']
          @BlackStatusDeadline = params['BlackStatusDeadline']
          @IdList = params['IdList']
          @UpdateFlags = params['UpdateFlags']
        end
      end

      # ModifyDeviceTrustStatus返回参数结构体
      class ModifyDeviceTrustStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyINacNetDevConfig请求参数结构体
      class ModifyINacNetDevConfigRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>设备ID</p>
        # @type Id: Integer
        # @param Name: <p>设备名称</p>
        # @type Name: String
        # @param Ip: <p>IP地址</p>
        # @type Ip: String
        # @param Mac: <p>MAC地址</p>
        # @type Mac: String
        # @param CoAPort: <p>CoA端口</p>
        # @type CoAPort: Integer
        # @param UseType: <p>开启能力类型（1:访客wifi, 2:员工wifi, 3:有线）</p>
        # @type UseType: Array
        # @param AuthAddress: <p>认证地址</p>
        # @type AuthAddress: String
        # @param UsernameField: <p>用户名字段</p>
        # @type UsernameField: String
        # @param PasswordField: <p>密码字段</p>
        # @type PasswordField: String
        # @param Brand: <p>品牌</p>
        # @type Brand: String
        # @param CustomField: <p>自定义字段</p>
        # @type CustomField: String

        attr_accessor :Id, :Name, :Ip, :Mac, :CoAPort, :UseType, :AuthAddress, :UsernameField, :PasswordField, :Brand, :CustomField

        def initialize(id=nil, name=nil, ip=nil, mac=nil, coaport=nil, usetype=nil, authaddress=nil, usernamefield=nil, passwordfield=nil, brand=nil, customfield=nil)
          @Id = id
          @Name = name
          @Ip = ip
          @Mac = mac
          @CoAPort = coaport
          @UseType = usetype
          @AuthAddress = authaddress
          @UsernameField = usernamefield
          @PasswordField = passwordfield
          @Brand = brand
          @CustomField = customfield
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Ip = params['Ip']
          @Mac = params['Mac']
          @CoAPort = params['CoAPort']
          @UseType = params['UseType']
          @AuthAddress = params['AuthAddress']
          @UsernameField = params['UsernameField']
          @PasswordField = params['PasswordField']
          @Brand = params['Brand']
          @CustomField = params['CustomField']
        end
      end

      # ModifyINacNetDevConfig返回参数结构体
      class ModifyINacNetDevConfigResponse < TencentCloud::Common::AbstractModel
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

      # 操作的设备列表
      class ModifyVirtualDeviceGroupsReqItem < TencentCloud::Common::AbstractModel
        # @param DeviceMid: 设备mid
        # @type DeviceMid: String
        # @param Operation: 操作标识  0:删除设备 1:添加设备
        # @type Operation: Integer

        attr_accessor :DeviceMid, :Operation

        def initialize(devicemid=nil, operation=nil)
          @DeviceMid = devicemid
          @Operation = operation
        end

        def deserialize(params)
          @DeviceMid = params['DeviceMid']
          @Operation = params['Operation']
        end
      end

      # ModifyVirtualDeviceGroups请求参数结构体
      class ModifyVirtualDeviceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param DeviceList: 必填，操作的设备列表数据
        # @type DeviceList: Array
        # @param DomainInstanceId: <p>管理域ID，用于表示管理员当前所处的管辖范围。若企业未进行管理域的划分，可直接传入根域&quot;1&quot;，此时表示针对当前企业的全部设备和账号进行接口CRUD。若企业配置了管理域划分，可结合当前管理员有权限管辖的域，传入对应的域 ID，域 ID 对应数值在页面「系统通用设置」-「管理员及权限」-「管理域列表」-“域ID”列</p>
        # @type DomainInstanceId: String
        # @param DeviceVirtualGroupId: 添加到的终端自定义分组id。和DeviceVirtualGroupIds互斥，必填其一，优先使用本参数
        # @type DeviceVirtualGroupId: Integer
        # @param DeviceVirtualGroupIds: 要添加的终端自定义分组id列表
        # @type DeviceVirtualGroupIds: Array
        # @param OsType: 系统类型（0: win，1：linux，2: mac，4：android，5：ios，-1：全系统（SaaS一体化版本） ； 不传默认为0）(只支持32位)
        # @type OsType: Integer

        attr_accessor :DeviceList, :DomainInstanceId, :DeviceVirtualGroupId, :DeviceVirtualGroupIds, :OsType

        def initialize(devicelist=nil, domaininstanceid=nil, devicevirtualgroupid=nil, devicevirtualgroupids=nil, ostype=nil)
          @DeviceList = devicelist
          @DomainInstanceId = domaininstanceid
          @DeviceVirtualGroupId = devicevirtualgroupid
          @DeviceVirtualGroupIds = devicevirtualgroupids
          @OsType = ostype
        end

        def deserialize(params)
          unless params['DeviceList'].nil?
            @DeviceList = []
            params['DeviceList'].each do |i|
              modifyvirtualdevicegroupsreqitem_tmp = ModifyVirtualDeviceGroupsReqItem.new
              modifyvirtualdevicegroupsreqitem_tmp.deserialize(i)
              @DeviceList << modifyvirtualdevicegroupsreqitem_tmp
            end
          end
          @DomainInstanceId = params['DomainInstanceId']
          @DeviceVirtualGroupId = params['DeviceVirtualGroupId']
          @DeviceVirtualGroupIds = params['DeviceVirtualGroupIds']
          @OsType = params['OsType']
        end
      end

      # ModifyVirtualDeviceGroups返回参数结构体
      class ModifyVirtualDeviceGroupsResponse < TencentCloud::Common::AbstractModel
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

      # Radius列表
      class NetDevRadiusInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Ip: <p>IP地址</p>
        # @type Ip: String
        # @param EmployeeAuthPort: <p>员工认证端口</p>
        # @type EmployeeAuthPort: Integer
        # @param EmployeeAccountingPort: <p>员工计费端口</p>
        # @type EmployeeAccountingPort: Integer
        # @param GuestAuthPort: <p>访客认证端口</p>
        # @type GuestAuthPort: Integer
        # @param GuestAccountingPort: <p>访客计费端口</p>
        # @type GuestAccountingPort: Integer
        # @param WiredAccountingPort: <p>有线计费端口</p>
        # @type WiredAccountingPort: Integer
        # @param WiredAuthPort: <p>有线认证端口</p>
        # @type WiredAuthPort: Integer

        attr_accessor :Name, :Ip, :EmployeeAuthPort, :EmployeeAccountingPort, :GuestAuthPort, :GuestAccountingPort, :WiredAccountingPort, :WiredAuthPort

        def initialize(name=nil, ip=nil, employeeauthport=nil, employeeaccountingport=nil, guestauthport=nil, guestaccountingport=nil, wiredaccountingport=nil, wiredauthport=nil)
          @Name = name
          @Ip = ip
          @EmployeeAuthPort = employeeauthport
          @EmployeeAccountingPort = employeeaccountingport
          @GuestAuthPort = guestauthport
          @GuestAccountingPort = guestaccountingport
          @WiredAccountingPort = wiredaccountingport
          @WiredAuthPort = wiredauthport
        end

        def deserialize(params)
          @Name = params['Name']
          @Ip = params['Ip']
          @EmployeeAuthPort = params['EmployeeAuthPort']
          @EmployeeAccountingPort = params['EmployeeAccountingPort']
          @GuestAuthPort = params['GuestAuthPort']
          @GuestAccountingPort = params['GuestAccountingPort']
          @WiredAccountingPort = params['WiredAccountingPort']
          @WiredAuthPort = params['WiredAuthPort']
        end
      end

      # 网络设备列表
      class NetDeviceDetail < TencentCloud::Common::AbstractModel
        # @param Id: <p>设备ID</p>
        # @type Id: Integer
        # @param Name: <p>设备名称</p>
        # @type Name: String
        # @param Ip: <p>IP地址</p>
        # @type Ip: String
        # @param Mac: <p>MAC地址</p>
        # @type Mac: String
        # @param CoAPort: <p>CoA端口</p>
        # @type CoAPort: Integer
        # @param UseType: <p>开启能力类型（1:访客wifi, 2:员工wifi, 3:有线）</p>
        # @type UseType: Array
        # @param Secret: <p>共享密钥</p>
        # @type Secret: String
        # @param AuthAddress: <p>认证地址</p>
        # @type AuthAddress: String
        # @param UsernameField: <p>用户名字段</p>
        # @type UsernameField: String
        # @param PasswordField: <p>密码字段</p>
        # @type PasswordField: String
        # @param Brand: <p>品牌</p>
        # @type Brand: String
        # @param CustomField: <p>自定义字段</p>
        # @type CustomField: String

        attr_accessor :Id, :Name, :Ip, :Mac, :CoAPort, :UseType, :Secret, :AuthAddress, :UsernameField, :PasswordField, :Brand, :CustomField

        def initialize(id=nil, name=nil, ip=nil, mac=nil, coaport=nil, usetype=nil, secret=nil, authaddress=nil, usernamefield=nil, passwordfield=nil, brand=nil, customfield=nil)
          @Id = id
          @Name = name
          @Ip = ip
          @Mac = mac
          @CoAPort = coaport
          @UseType = usetype
          @Secret = secret
          @AuthAddress = authaddress
          @UsernameField = usernamefield
          @PasswordField = passwordfield
          @Brand = brand
          @CustomField = customfield
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Ip = params['Ip']
          @Mac = params['Mac']
          @CoAPort = params['CoAPort']
          @UseType = params['UseType']
          @Secret = params['Secret']
          @AuthAddress = params['AuthAddress']
          @UsernameField = params['UsernameField']
          @PasswordField = params['PasswordField']
          @Brand = params['Brand']
          @CustomField = params['CustomField']
        end
      end

      # 多项选择数据
      class OptionsItem < TencentCloud::Common::AbstractModel
        # @param ValueCh: <p>中文值</p>
        # @type ValueCh: String
        # @param ValueEn: <p>英文值</p>
        # @type ValueEn: String
        # @param OptionKey: <p>每一项的Key值</p>
        # @type OptionKey: Integer

        attr_accessor :ValueCh, :ValueEn, :OptionKey

        def initialize(valuech=nil, valueen=nil, optionkey=nil)
          @ValueCh = valuech
          @ValueEn = valueen
          @OptionKey = optionkey
        end

        def deserialize(params)
          @ValueCh = params['ValueCh']
          @ValueEn = params['ValueEn']
          @OptionKey = params['OptionKey']
        end
      end

      # 页码
      class Paging < TencentCloud::Common::AbstractModel
        # @param PageSize: 每页条数
        # @type PageSize: Integer
        # @param PageNum: 页码
        # @type PageNum: Integer
        # @param PageCount: 总页数
        # @type PageCount: Integer
        # @param Total: 记录总数
        # @type Total: Integer

        attr_accessor :PageSize, :PageNum, :PageCount, :Total

        def initialize(pagesize=nil, pagenum=nil, pagecount=nil, total=nil)
          @PageSize = pagesize
          @PageNum = pagenum
          @PageCount = pagecount
          @Total = total
        end

        def deserialize(params)
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
          @PageCount = params['PageCount']
          @Total = params['Total']
        end
      end

      # 登记信息数据
      class ProfileFieldItem < TencentCloud::Common::AbstractModel
        # @param Id: <p>键值id</p>
        # @type Id: Integer
        # @param Key: <p>排序key(只支持32位)</p>
        # @type Key: Integer
        # @param Title: <p>名称</p>
        # @type Title: String
        # @param Type: <p>输入类型(只支持32位)</p>
        # @type Type: Integer
        # @param IsMust: <p>是否必选(只支持32位)</p>
        # @type IsMust: Integer
        # @param IsShow: <p>是否显示(只支持32位)</p>
        # @type IsShow: Integer
        # @param IsCustom: <p>是否自定义(只支持32位)</p>
        # @type IsCustom: Integer
        # @param NextOptionKey: <p>下一个选项key(只支持32位)</p>
        # @type NextOptionKey: Integer
        # @param Options: <p>选项数据</p>
        # @type Options: String
        # @param IsReplace: <p>是否覆盖(只支持32位)</p>
        # @type IsReplace: Integer
        # @param GroupEditable: <p>是否可以修改分组</p>
        # @type GroupEditable: Boolean
        # @param HasRules: <p>是否有规则</p>
        # @type HasRules: Boolean
        # @param RuleId: <p>规则id</p>
        # @type RuleId: Integer
        # @param TitleEn: <p>名称-英文</p>
        # @type TitleEn: String
        # @param OptionsEn: <p>选项数据-英文</p>
        # @type OptionsEn: String
        # @param OptionsItem: <p>选项数据(包含中英文)</p>
        # @type OptionsItem: Array

        attr_accessor :Id, :Key, :Title, :Type, :IsMust, :IsShow, :IsCustom, :NextOptionKey, :Options, :IsReplace, :GroupEditable, :HasRules, :RuleId, :TitleEn, :OptionsEn, :OptionsItem

        def initialize(id=nil, key=nil, title=nil, type=nil, ismust=nil, isshow=nil, iscustom=nil, nextoptionkey=nil, options=nil, isreplace=nil, groupeditable=nil, hasrules=nil, ruleid=nil, titleen=nil, optionsen=nil, optionsitem=nil)
          @Id = id
          @Key = key
          @Title = title
          @Type = type
          @IsMust = ismust
          @IsShow = isshow
          @IsCustom = iscustom
          @NextOptionKey = nextoptionkey
          @Options = options
          @IsReplace = isreplace
          @GroupEditable = groupeditable
          @HasRules = hasrules
          @RuleId = ruleid
          @TitleEn = titleen
          @OptionsEn = optionsen
          @OptionsItem = optionsitem
        end

        def deserialize(params)
          @Id = params['Id']
          @Key = params['Key']
          @Title = params['Title']
          @Type = params['Type']
          @IsMust = params['IsMust']
          @IsShow = params['IsShow']
          @IsCustom = params['IsCustom']
          @NextOptionKey = params['NextOptionKey']
          @Options = params['Options']
          @IsReplace = params['IsReplace']
          @GroupEditable = params['GroupEditable']
          @HasRules = params['HasRules']
          @RuleId = params['RuleId']
          @TitleEn = params['TitleEn']
          @OptionsEn = params['OptionsEn']
          unless params['OptionsItem'].nil?
            @OptionsItem = []
            params['OptionsItem'].each do |i|
              optionsitem_tmp = OptionsItem.new
              optionsitem_tmp.deserialize(i)
              @OptionsItem << optionsitem_tmp
            end
          end
        end
      end

      # profile开关配置
      class ProfileTips < TencentCloud::Common::AbstractModel
        # @param Id: 配置id
        # @type Id: Integer
        # @param Value: 各开关值(json)
        # @type Value: String

        attr_accessor :Id, :Value

        def initialize(id=nil, value=nil)
          @Id = id
          @Value = value
        end

        def deserialize(params)
          @Id = params['Id']
          @Value = params['Value']
        end
      end

      # 规则表达式
      class RuleExpression < TencentCloud::Common::AbstractModel
        # @param Items: 规则元数据
        # @type Items: Array
        # @param Relation: 关系
        # @type Relation: String

        attr_accessor :Items, :Relation

        def initialize(items=nil, relation=nil)
          @Items = items
          @Relation = relation
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              ruleitem_tmp = RuleItem.new
              ruleitem_tmp.deserialize(i)
              @Items << ruleitem_tmp
            end
          end
          @Relation = params['Relation']
        end
      end

      # 规则元数据
      class RuleItem < TencentCloud::Common::AbstractModel
        # @param Key: 字段名称
        # @type Key: String
        # @param Operate: 操作关系（等于、不等于、包含、不包含）
        # @type Operate: String
        # @param Value: 内容
        # @type Value: String
        # @param Values: 内容，v2多值版本使用
        # @type Values: Array

        attr_accessor :Key, :Operate, :Value, :Values

        def initialize(key=nil, operate=nil, value=nil, values=nil)
          @Key = key
          @Operate = operate
          @Value = value
          @Values = values
        end

        def deserialize(params)
          @Key = params['Key']
          @Operate = params['Operate']
          @Value = params['Value']
          @Values = params['Values']
        end
      end

      # 条件筛选
      class RulePayload < TencentCloud::Common::AbstractModel
        # @param Groups: 条件组
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Groups: Array
        # @param RelateOption: 条件关系 or/and
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RelateOption: String

        attr_accessor :Groups, :RelateOption

        def initialize(groups=nil, relateoption=nil)
          @Groups = groups
          @RelateOption = relateoption
        end

        def deserialize(params)
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              rulepayloaditem_tmp = RulePayloadItem.new
              rulepayloaditem_tmp.deserialize(i)
              @Groups << rulepayloaditem_tmp
            end
          end
          @RelateOption = params['RelateOption']
        end
      end

      # 条件
      class RulePayloadItem < TencentCloud::Common::AbstractModel
        # @param FieldKey: <p>条件字段名，须为该接口条件字段声明中已注册的 Key；与 Option、Value 组成叶子条件，Groups 为空时生效，未注册会返回字段未注册错误</p>
        # @type FieldKey: String
        # @param Option: <p>条件操作符。通用取值：eq、neq、like、nlike、ilike（包含文本，不区分大小写）、nilike、gt、lt、egt、elt、any（数组列）；like/ilike 按字面子串匹配，% 与 _ 会转义。具体字段可用操作符以该接口条件字段声明的子集为准，未声明的操作符会被拒绝</p>
        # @type Option: String
        # @param Value: <p>条件值列表，同一条件多个值之间按 OR 连接（等价 IN 语义）；为空时该条件被跳过；模糊匹配时自动包裹 % 并转义通配符</p>
        # @type Value: Array
        # @param Groups: <p>嵌套条件组，递归引用本结构；非空时本节点为分组节点，组内条件由本节点的 RelateOption 连接，叶子节点传空数组</p>
        # @type Groups: Array
        # @param RelateOption: <p>组内条件关系操作符，取值 and 或 or，用于当前节点下多个子条件（含嵌套组）的连接；子条件多于 1 个时必须显式指定</p>
        # @type RelateOption: String
        # @param ValueType: <p>条件值类型，取值 string、int、float、bool、json；用于条件值的校验与转换</p>
        # @type ValueType: String

        attr_accessor :FieldKey, :Option, :Value, :Groups, :RelateOption, :ValueType

        def initialize(fieldkey=nil, option=nil, value=nil, groups=nil, relateoption=nil, valuetype=nil)
          @FieldKey = fieldkey
          @Option = option
          @Value = value
          @Groups = groups
          @RelateOption = relateoption
          @ValueType = valuetype
        end

        def deserialize(params)
          @FieldKey = params['FieldKey']
          @Option = params['Option']
          @Value = params['Value']
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              rulepayloaditem_tmp = RulePayloadItem.new
              rulepayloaditem_tmp.deserialize(i)
              @Groups << rulepayloaditem_tmp
            end
          end
          @RelateOption = params['RelateOption']
          @ValueType = params['ValueType']
        end
      end

      # 简单规则表达式
      class SimpleRule < TencentCloud::Common::AbstractModel
        # @param Expressions: 规则表达式
        # @type Expressions: Array
        # @param Relation: 表达式间逻辑关系
        # @type Relation: String

        attr_accessor :Expressions, :Relation

        def initialize(expressions=nil, relation=nil)
          @Expressions = expressions
          @Relation = relation
        end

        def deserialize(params)
          unless params['Expressions'].nil?
            @Expressions = []
            params['Expressions'].each do |i|
              ruleexpression_tmp = RuleExpression.new
              ruleexpression_tmp.deserialize(i)
              @Expressions << ruleexpression_tmp
            end
          end
          @Relation = params['Relation']
        end
      end

      # 软件版本与安装数量
      class SoftVersionAndNum < TencentCloud::Common::AbstractModel
        # @param Version: 软件版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param Num: 安装数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Num: Integer

        attr_accessor :Version, :Num

        def initialize(version=nil, num=nil)
          @Version = version
          @Num = num
        end

        def deserialize(params)
          @Version = params['Version']
          @Num = params['Num']
        end
      end

      # 软件详情响应对象集合
      class SoftwareInformationData < TencentCloud::Common::AbstractModel
        # @param Name: 软件名称
        # @type Name: String
        # @param InstallDate: 安装时间
        # @type InstallDate: String
        # @param SoftwareId: 软件列表id(只支持32位)
        # @type SoftwareId: Integer
        # @param Mid: 唯一标识Mid
        # @type Mid: String
        # @param Version: 软件版本
        # @type Version: String
        # @param CorpName: 公司名
        # @type CorpName: String
        # @param Id: 列表Id(只支持32位)
        # @type Id: Integer
        # @param PiracyRisk: 盗版风险（0:未支持，1:风险，2:未发现，3:未开启）
        # @type PiracyRisk: Integer
        # @param DeviceId: 设备id
        # @type DeviceId: Integer
        # @param OsType: 平台类型
        # @type OsType: Integer

        attr_accessor :Name, :InstallDate, :SoftwareId, :Mid, :Version, :CorpName, :Id, :PiracyRisk, :DeviceId, :OsType

        def initialize(name=nil, installdate=nil, softwareid=nil, mid=nil, version=nil, corpname=nil, id=nil, piracyrisk=nil, deviceid=nil, ostype=nil)
          @Name = name
          @InstallDate = installdate
          @SoftwareId = softwareid
          @Mid = mid
          @Version = version
          @CorpName = corpname
          @Id = id
          @PiracyRisk = piracyrisk
          @DeviceId = deviceid
          @OsType = ostype
        end

        def deserialize(params)
          @Name = params['Name']
          @InstallDate = params['InstallDate']
          @SoftwareId = params['SoftwareId']
          @Mid = params['Mid']
          @Version = params['Version']
          @CorpName = params['CorpName']
          @Id = params['Id']
          @PiracyRisk = params['PiracyRisk']
          @DeviceId = params['DeviceId']
          @OsType = params['OsType']
        end
      end

      # Sort 排序字段
      class Sort < TencentCloud::Common::AbstractModel
        # @param Field: 排序字段
        # @type Field: String
        # @param Order: 排序方式
        # @type Order: String

        attr_accessor :Field, :Order

        def initialize(field=nil, order=nil)
          @Field = field
          @Order = order
        end

        def deserialize(params)
          @Field = params['Field']
          @Order = params['Order']
        end
      end

      # 取消绑定账户虚拟组响应数据
      class UnbindVirtualAccountData < TencentCloud::Common::AbstractModel
        # @param FailItems: <p>解绑失败明细（含失败原因）</p>
        # @type FailItems: Array
        # @param SuccessItems: <p>解绑成功明细（含幂等场景：本就未绑定的账号也归入成功）</p>
        # @type SuccessItems: Array

        attr_accessor :FailItems, :SuccessItems

        def initialize(failitems=nil, successitems=nil)
          @FailItems = failitems
          @SuccessItems = successitems
        end

        def deserialize(params)
          unless params['FailItems'].nil?
            @FailItems = []
            params['FailItems'].each do |i|
              bindvirtualaccountresultdata_tmp = BindVirtualAccountResultData.new
              bindvirtualaccountresultdata_tmp.deserialize(i)
              @FailItems << bindvirtualaccountresultdata_tmp
            end
          end
          unless params['SuccessItems'].nil?
            @SuccessItems = []
            params['SuccessItems'].each do |i|
              bindvirtualaccountresultdata_tmp = BindVirtualAccountResultData.new
              bindvirtualaccountresultdata_tmp.deserialize(i)
              @SuccessItems << bindvirtualaccountresultdata_tmp
            end
          end
        end
      end

      # UnbindVirtualAccounts请求参数结构体
      class UnbindVirtualAccountsRequest < TencentCloud::Common::AbstractModel
        # @param VirtualGroupId: <p>Comment: 虚拟组id;Required:true</p>
        # @type VirtualGroupId: Integer
        # @param AccountIdList: <p>Comment: 要取消绑定的账户Id集合，这里的Id指的是DescribeLocalAccountsData结构体里返回的Id;Required:true</p>
        # @type AccountIdList: Array
        # @param AccountUserList: <p>Comment: 要取消绑定的账户(目录MenuId+登录账号UserId)集合，与AccountIdList二选一或并用，查不到的账号会被跳过;Required:false</p>
        # @type AccountUserList: Array
        # @param DomainInstanceId: <p>管理域ID，用于表示管理员当前所处的管辖范围。若企业未进行管理域的划分，可直接传入根域&quot;1&quot;，此时表示针对当前企业的全部设备和账号进行接口CRUD。若企业配置了管理域划分，可结合当前管理员有权限管辖的域，传入对应的域 ID，域 ID 对应数值在页面「系统通用设置」-「管理员及权限」-「管理域列表」-“域ID”列</p>
        # @type DomainInstanceId: String

        attr_accessor :VirtualGroupId, :AccountIdList, :AccountUserList, :DomainInstanceId

        def initialize(virtualgroupid=nil, accountidlist=nil, accountuserlist=nil, domaininstanceid=nil)
          @VirtualGroupId = virtualgroupid
          @AccountIdList = accountidlist
          @AccountUserList = accountuserlist
          @DomainInstanceId = domaininstanceid
        end

        def deserialize(params)
          @VirtualGroupId = params['VirtualGroupId']
          @AccountIdList = params['AccountIdList']
          unless params['AccountUserList'].nil?
            @AccountUserList = []
            params['AccountUserList'].each do |i|
              accountuseriditem_tmp = AccountUserIdItem.new
              accountuseriditem_tmp.deserialize(i)
              @AccountUserList << accountuseriditem_tmp
            end
          end
          @DomainInstanceId = params['DomainInstanceId']
        end
      end

      # UnbindVirtualAccounts返回参数结构体
      class UnbindVirtualAccountsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>业务响应数据</p>
        # @type Data: :class:`Tencentcloud::Ioa.v20220601.models.UnbindVirtualAccountData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UnbindVirtualAccountData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

    end
  end
end

