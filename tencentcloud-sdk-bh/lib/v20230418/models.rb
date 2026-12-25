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
  module Bh
    module V20230418
      # 权限控制模板对象
      class ACTemplate < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板id
        # @type TemplateId: String
        # @param TemplateName: 模板名称
        # @type TemplateName: String
        # @param Description: 模板描述
        # @type Description: String

        attr_accessor :TemplateId, :TemplateName, :Description

        def initialize(templateid=nil, templatename=nil, description=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @Description = description
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Description = params['Description']
        end
      end

      # AccessDevices请求参数结构体
      class AccessDevicesRequest < TencentCloud::Common::AbstractModel
        # @param Account: 资产的登录账号
        # @type Account: String
        # @param LoginAccount: 运维端登录账号
        # @type LoginAccount: String
        # @param LoginPassword: 运维端登录密码
        # @type LoginPassword: String
        # @param DeviceId: 资产ID
        # @type DeviceId: Integer
        # @param InstanceId: 资源id(优先使用DeviceId)
        # @type InstanceId: String
        # @param Password: 未托管密码私钥时，填入
        # @type Password: String
        # @param PrivateKey: 未托管密码私钥时，填入
        # @type PrivateKey: String
        # @param PrivateKeyPassword: 未托管密码私钥时，填入
        # @type PrivateKeyPassword: String
        # @param Exe: 客户端工具
        # @type Exe: String
        # @param Drivers: RDP挂载盘符驱动（mstsc支持）
        # @type Drivers: Array
        # @param Width: 窗口宽度（RDP支持）
        # @type Width: Integer
        # @param Height: 窗口高度（RDP支持）
        # @type Height: Integer
        # @param IntranetAccess: 是否内网访问（默认不是）
        # @type IntranetAccess: Boolean
        # @param AutoManageAccessCredential: 是否自动管理访问串，删掉过期的，新建可用的（默认false）
        # @type AutoManageAccessCredential: Boolean

        attr_accessor :Account, :LoginAccount, :LoginPassword, :DeviceId, :InstanceId, :Password, :PrivateKey, :PrivateKeyPassword, :Exe, :Drivers, :Width, :Height, :IntranetAccess, :AutoManageAccessCredential
        extend Gem::Deprecate
        deprecate :LoginAccount, :none, 2026, 12
        deprecate :LoginAccount=, :none, 2026, 12
        deprecate :LoginPassword, :none, 2026, 12
        deprecate :LoginPassword=, :none, 2026, 12

        def initialize(account=nil, loginaccount=nil, loginpassword=nil, deviceid=nil, instanceid=nil, password=nil, privatekey=nil, privatekeypassword=nil, exe=nil, drivers=nil, width=nil, height=nil, intranetaccess=nil, automanageaccesscredential=nil)
          @Account = account
          @LoginAccount = loginaccount
          @LoginPassword = loginpassword
          @DeviceId = deviceid
          @InstanceId = instanceid
          @Password = password
          @PrivateKey = privatekey
          @PrivateKeyPassword = privatekeypassword
          @Exe = exe
          @Drivers = drivers
          @Width = width
          @Height = height
          @IntranetAccess = intranetaccess
          @AutoManageAccessCredential = automanageaccesscredential
        end

        def deserialize(params)
          @Account = params['Account']
          @LoginAccount = params['LoginAccount']
          @LoginPassword = params['LoginPassword']
          @DeviceId = params['DeviceId']
          @InstanceId = params['InstanceId']
          @Password = params['Password']
          @PrivateKey = params['PrivateKey']
          @PrivateKeyPassword = params['PrivateKeyPassword']
          @Exe = params['Exe']
          @Drivers = params['Drivers']
          @Width = params['Width']
          @Height = params['Height']
          @IntranetAccess = params['IntranetAccess']
          @AutoManageAccessCredential = params['AutoManageAccessCredential']
        end
      end

      # AccessDevices返回参数结构体
      class AccessDevicesResponse < TencentCloud::Common::AbstractModel
        # @param AccessInfo: 认证信息
        # @type AccessInfo: :class:`Tencentcloud::Bh.v20230418.models.AccessInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AccessInfo, :RequestId

        def initialize(accessinfo=nil, requestid=nil)
          @AccessInfo = accessinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AccessInfo'].nil?
            @AccessInfo = AccessInfo.new
            @AccessInfo.deserialize(params['AccessInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 认证信息
      class AccessInfo < TencentCloud::Common::AbstractModel
        # @param Ip: 地址
        # @type Ip: String
        # @param Port: 端口
        # @type Port: Integer
        # @param User: 账号
        # @type User: String
        # @param Password: 密码
        # @type Password: String
        # @param AccessURL: 唤起链接｜wss链接
        # @type AccessURL: String

        attr_accessor :Ip, :Port, :User, :Password, :AccessURL

        def initialize(ip=nil, port=nil, user=nil, password=nil, accessurl=nil)
          @Ip = ip
          @Port = port
          @User = user
          @Password = password
          @AccessURL = accessurl
        end

        def deserialize(params)
          @Ip = params['Ip']
          @Port = params['Port']
          @User = params['User']
          @Password = params['Password']
          @AccessURL = params['AccessURL']
        end
      end

      # 访问白名单规则
      class AccessWhiteListRule < TencentCloud::Common::AbstractModel
        # @param Id: 规则ID
        # @type Id: Integer
        # @param Source: IP或者网段
        # @type Source: String
        # @param Remark: 备注信息
        # @type Remark: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String

        attr_accessor :Id, :Source, :Remark, :ModifyTime

        def initialize(id=nil, source=nil, remark=nil, modifytime=nil)
          @Id = id
          @Source = source
          @Remark = remark
          @ModifyTime = modifytime
        end

        def deserialize(params)
          @Id = params['Id']
          @Source = params['Source']
          @Remark = params['Remark']
          @ModifyTime = params['ModifyTime']
        end
      end

      # ioa账号组
      class AccountGroup < TencentCloud::Common::AbstractModel
        # @param Id: 账号组id
        # @type Id: Integer
        # @param Name: 账号组名称
        # @type Name: String
        # @param IdPath: 账号组id路径
        # @type IdPath: String
        # @param NamePath: 账号组名称路径
        # @type NamePath: String
        # @param ParentId: 父账号组id
        # @type ParentId: Integer
        # @param Source: 账号组来源
        # @type Source: Integer
        # @param UserTotal: 账号组下用户总数
        # @type UserTotal: Integer
        # @param IsLeaf: 是否叶子节点
        # @type IsLeaf: Boolean
        # @param ImportType: 账号组导入类型
        # @type ImportType: String
        # @param Description: 账号组描述
        # @type Description: String
        # @param ParentOrgId: 父源账号组织ID。使用第三方导入用户源时，记录该分组在源组织架构下的分组ID
        # @type ParentOrgId: String
        # @param OrgId: 源账号组织ID。使用第三方导入用户源时，记录该分组在源组织架构下的分组ID
        # @type OrgId: String
        # @param Status: 账号组是否已经接入，0表示未接入，1表示接入
        # @type Status: Integer

        attr_accessor :Id, :Name, :IdPath, :NamePath, :ParentId, :Source, :UserTotal, :IsLeaf, :ImportType, :Description, :ParentOrgId, :OrgId, :Status

        def initialize(id=nil, name=nil, idpath=nil, namepath=nil, parentid=nil, source=nil, usertotal=nil, isleaf=nil, importtype=nil, description=nil, parentorgid=nil, orgid=nil, status=nil)
          @Id = id
          @Name = name
          @IdPath = idpath
          @NamePath = namepath
          @ParentId = parentid
          @Source = source
          @UserTotal = usertotal
          @IsLeaf = isleaf
          @ImportType = importtype
          @Description = description
          @ParentOrgId = parentorgid
          @OrgId = orgid
          @Status = status
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @IdPath = params['IdPath']
          @NamePath = params['NamePath']
          @ParentId = params['ParentId']
          @Source = params['Source']
          @UserTotal = params['UserTotal']
          @IsLeaf = params['IsLeaf']
          @ImportType = params['ImportType']
          @Description = params['Description']
          @ParentOrgId = params['ParentOrgId']
          @OrgId = params['OrgId']
          @Status = params['Status']
        end
      end

      # 访问权限
      class Acl < TencentCloud::Common::AbstractModel
        # @param Id: <p>访问权限ID</p>
        # @type Id: Integer
        # @param Name: <p>访问权限名称</p>
        # @type Name: String
        # @param AllowDiskRedirect: <p>是否开启磁盘映射</p>
        # @type AllowDiskRedirect: Boolean
        # @param AllowClipFileUp: <p>是否开启剪贴板文件上行</p>
        # @type AllowClipFileUp: Boolean
        # @param AllowClipFileDown: <p>是否开启剪贴板文件下行</p>
        # @type AllowClipFileDown: Boolean
        # @param AllowClipTextUp: <p>是否开启剪贴板文本（目前含图片）上行</p>
        # @type AllowClipTextUp: Boolean
        # @param AllowClipTextDown: <p>是否开启剪贴板文本（目前含图片）下行</p>
        # @type AllowClipTextDown: Boolean
        # @param AllowFileUp: <p>是否开启文件传输上传</p>
        # @type AllowFileUp: Boolean
        # @param MaxFileUpSize: <p>文件传输上传大小限制（预留参数，暂未启用）</p><p>单位：Byte</p>
        # @type MaxFileUpSize: Integer
        # @param AllowFileDown: <p>是否开启文件传输下载</p>
        # @type AllowFileDown: Boolean
        # @param MaxFileDownSize: <p>文件传输下载大小限制（预留参数，暂未启用）</p><p>单位：Byte</p>
        # @type MaxFileDownSize: Integer
        # @param AllowAnyAccount: <p>是否允许任意账号登录</p>
        # @type AllowAnyAccount: Boolean
        # @param UserSet: <p>关联的用户列表</p>
        # @type UserSet: Array
        # @param UserGroupSet: <p>关联的用户组列表</p>
        # @type UserGroupSet: Array
        # @param DeviceSet: <p>关联的资产列表</p>
        # @type DeviceSet: Array
        # @param DeviceGroupSet: <p>关联的资产组列表</p>
        # @type DeviceGroupSet: Array
        # @param AccountSet: <p>关联的账号列表</p>
        # @type AccountSet: Array
        # @param CmdTemplateSet: <p>关联的高危命令模板列表</p>
        # @type CmdTemplateSet: Array
        # @param AllowDiskFileUp: <p>是否开启 RDP 磁盘映射文件上传</p>
        # @type AllowDiskFileUp: Boolean
        # @param AllowDiskFileDown: <p>是否开启 RDP 磁盘映射文件下载</p>
        # @type AllowDiskFileDown: Boolean
        # @param AllowShellFileUp: <p>是否开启 rz sz 文件上传</p>
        # @type AllowShellFileUp: Boolean
        # @param AllowShellFileDown: <p>是否开启 rz sz 文件下载</p>
        # @type AllowShellFileDown: Boolean
        # @param AllowFileDel: <p>是否开启 SFTP 文件删除</p>
        # @type AllowFileDel: Boolean
        # @param ValidateFrom: <p>访问权限生效时间，如:&quot;2021-09-22T00:00:00+00:00&quot;<br>生效、失效时间不填则访问权限长期有效</p>
        # @type ValidateFrom: String
        # @param ValidateTo: <p>访问权限失效时间，如:&quot;2021-09-23T00:00:00+00:00&quot;<br>生效、失效时间不填则访问权限长期有效</p>
        # @type ValidateTo: String
        # @param Status: <p>访问权限状态，1 - 已生效，2 - 未生效，3 - 已过期</p>
        # @type Status: Integer
        # @param Department: <p>所属部门的信息</p>
        # @type Department: :class:`Tencentcloud::Bh.v20230418.models.Department`
        # @param AllowAccessCredential: <p>是否允许使用访问串，默认允许</p>
        # @type AllowAccessCredential: Boolean
        # @param ACTemplateSet: <p>关联的数据库高危命令列表</p>
        # @type ACTemplateSet: Array
        # @param WhiteCmds: <p>关联的白命令命令</p>
        # @type WhiteCmds: Array
        # @param AllowKeyboardLogger: <p>是否允许记录键盘</p>
        # @type AllowKeyboardLogger: Boolean
        # @param AppAssetSet: <p>关联的应用资产列表</p>
        # @type AppAssetSet: Array
        # @param AclType: <p>权限类型 0-默认普通权限 1-工单权限,2-权限工单权限</p>
        # @type AclType: Integer
        # @param TicketId: <p>权限所属工单id</p>
        # @type TicketId: String
        # @param TicketName: <p>权限所属工单名称</p>
        # @type TicketName: String
        # @param MaxAccessCredentialDuration: <p>访问串有效期最大时长，秒数，允许使用访问串时需大于0且必须为86400整数倍</p>
        # @type MaxAccessCredentialDuration: Integer

        attr_accessor :Id, :Name, :AllowDiskRedirect, :AllowClipFileUp, :AllowClipFileDown, :AllowClipTextUp, :AllowClipTextDown, :AllowFileUp, :MaxFileUpSize, :AllowFileDown, :MaxFileDownSize, :AllowAnyAccount, :UserSet, :UserGroupSet, :DeviceSet, :DeviceGroupSet, :AccountSet, :CmdTemplateSet, :AllowDiskFileUp, :AllowDiskFileDown, :AllowShellFileUp, :AllowShellFileDown, :AllowFileDel, :ValidateFrom, :ValidateTo, :Status, :Department, :AllowAccessCredential, :ACTemplateSet, :WhiteCmds, :AllowKeyboardLogger, :AppAssetSet, :AclType, :TicketId, :TicketName, :MaxAccessCredentialDuration

        def initialize(id=nil, name=nil, allowdiskredirect=nil, allowclipfileup=nil, allowclipfiledown=nil, allowcliptextup=nil, allowcliptextdown=nil, allowfileup=nil, maxfileupsize=nil, allowfiledown=nil, maxfiledownsize=nil, allowanyaccount=nil, userset=nil, usergroupset=nil, deviceset=nil, devicegroupset=nil, accountset=nil, cmdtemplateset=nil, allowdiskfileup=nil, allowdiskfiledown=nil, allowshellfileup=nil, allowshellfiledown=nil, allowfiledel=nil, validatefrom=nil, validateto=nil, status=nil, department=nil, allowaccesscredential=nil, actemplateset=nil, whitecmds=nil, allowkeyboardlogger=nil, appassetset=nil, acltype=nil, ticketid=nil, ticketname=nil, maxaccesscredentialduration=nil)
          @Id = id
          @Name = name
          @AllowDiskRedirect = allowdiskredirect
          @AllowClipFileUp = allowclipfileup
          @AllowClipFileDown = allowclipfiledown
          @AllowClipTextUp = allowcliptextup
          @AllowClipTextDown = allowcliptextdown
          @AllowFileUp = allowfileup
          @MaxFileUpSize = maxfileupsize
          @AllowFileDown = allowfiledown
          @MaxFileDownSize = maxfiledownsize
          @AllowAnyAccount = allowanyaccount
          @UserSet = userset
          @UserGroupSet = usergroupset
          @DeviceSet = deviceset
          @DeviceGroupSet = devicegroupset
          @AccountSet = accountset
          @CmdTemplateSet = cmdtemplateset
          @AllowDiskFileUp = allowdiskfileup
          @AllowDiskFileDown = allowdiskfiledown
          @AllowShellFileUp = allowshellfileup
          @AllowShellFileDown = allowshellfiledown
          @AllowFileDel = allowfiledel
          @ValidateFrom = validatefrom
          @ValidateTo = validateto
          @Status = status
          @Department = department
          @AllowAccessCredential = allowaccesscredential
          @ACTemplateSet = actemplateset
          @WhiteCmds = whitecmds
          @AllowKeyboardLogger = allowkeyboardlogger
          @AppAssetSet = appassetset
          @AclType = acltype
          @TicketId = ticketid
          @TicketName = ticketname
          @MaxAccessCredentialDuration = maxaccesscredentialduration
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @AllowDiskRedirect = params['AllowDiskRedirect']
          @AllowClipFileUp = params['AllowClipFileUp']
          @AllowClipFileDown = params['AllowClipFileDown']
          @AllowClipTextUp = params['AllowClipTextUp']
          @AllowClipTextDown = params['AllowClipTextDown']
          @AllowFileUp = params['AllowFileUp']
          @MaxFileUpSize = params['MaxFileUpSize']
          @AllowFileDown = params['AllowFileDown']
          @MaxFileDownSize = params['MaxFileDownSize']
          @AllowAnyAccount = params['AllowAnyAccount']
          unless params['UserSet'].nil?
            @UserSet = []
            params['UserSet'].each do |i|
              user_tmp = User.new
              user_tmp.deserialize(i)
              @UserSet << user_tmp
            end
          end
          unless params['UserGroupSet'].nil?
            @UserGroupSet = []
            params['UserGroupSet'].each do |i|
              group_tmp = Group.new
              group_tmp.deserialize(i)
              @UserGroupSet << group_tmp
            end
          end
          unless params['DeviceSet'].nil?
            @DeviceSet = []
            params['DeviceSet'].each do |i|
              device_tmp = Device.new
              device_tmp.deserialize(i)
              @DeviceSet << device_tmp
            end
          end
          unless params['DeviceGroupSet'].nil?
            @DeviceGroupSet = []
            params['DeviceGroupSet'].each do |i|
              group_tmp = Group.new
              group_tmp.deserialize(i)
              @DeviceGroupSet << group_tmp
            end
          end
          @AccountSet = params['AccountSet']
          unless params['CmdTemplateSet'].nil?
            @CmdTemplateSet = []
            params['CmdTemplateSet'].each do |i|
              cmdtemplate_tmp = CmdTemplate.new
              cmdtemplate_tmp.deserialize(i)
              @CmdTemplateSet << cmdtemplate_tmp
            end
          end
          @AllowDiskFileUp = params['AllowDiskFileUp']
          @AllowDiskFileDown = params['AllowDiskFileDown']
          @AllowShellFileUp = params['AllowShellFileUp']
          @AllowShellFileDown = params['AllowShellFileDown']
          @AllowFileDel = params['AllowFileDel']
          @ValidateFrom = params['ValidateFrom']
          @ValidateTo = params['ValidateTo']
          @Status = params['Status']
          unless params['Department'].nil?
            @Department = Department.new
            @Department.deserialize(params['Department'])
          end
          @AllowAccessCredential = params['AllowAccessCredential']
          unless params['ACTemplateSet'].nil?
            @ACTemplateSet = []
            params['ACTemplateSet'].each do |i|
              actemplate_tmp = ACTemplate.new
              actemplate_tmp.deserialize(i)
              @ACTemplateSet << actemplate_tmp
            end
          end
          @WhiteCmds = params['WhiteCmds']
          @AllowKeyboardLogger = params['AllowKeyboardLogger']
          unless params['AppAssetSet'].nil?
            @AppAssetSet = []
            params['AppAssetSet'].each do |i|
              appasset_tmp = AppAsset.new
              appasset_tmp.deserialize(i)
              @AppAssetSet << appasset_tmp
            end
          end
          @AclType = params['AclType']
          @TicketId = params['TicketId']
          @TicketName = params['TicketName']
          @MaxAccessCredentialDuration = params['MaxAccessCredentialDuration']
        end
      end

      # AddDeviceGroupMembers请求参数结构体
      class AddDeviceGroupMembersRequest < TencentCloud::Common::AbstractModel
        # @param Id: 资产组ID
        # @type Id: Integer
        # @param MemberIdSet: 需要添加到资产组的资产ID集合
        # @type MemberIdSet: Array

        attr_accessor :Id, :MemberIdSet

        def initialize(id=nil, memberidset=nil)
          @Id = id
          @MemberIdSet = memberidset
        end

        def deserialize(params)
          @Id = params['Id']
          @MemberIdSet = params['MemberIdSet']
        end
      end

      # AddDeviceGroupMembers返回参数结构体
      class AddDeviceGroupMembersResponse < TencentCloud::Common::AbstractModel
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

      # AddUserGroupMembers请求参数结构体
      class AddUserGroupMembersRequest < TencentCloud::Common::AbstractModel
        # @param Id: 用户组ID
        # @type Id: Integer
        # @param MemberIdSet: 成员用户ID集合
        # @type MemberIdSet: Array

        attr_accessor :Id, :MemberIdSet

        def initialize(id=nil, memberidset=nil)
          @Id = id
          @MemberIdSet = memberidset
        end

        def deserialize(params)
          @Id = params['Id']
          @MemberIdSet = params['MemberIdSet']
        end
      end

      # AddUserGroupMembers返回参数结构体
      class AddUserGroupMembersResponse < TencentCloud::Common::AbstractModel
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

      # 应用资产信息
      class AppAsset < TencentCloud::Common::AbstractModel
        # @param Id: <p>应用资产id</p>
        # @type Id: Integer
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param Name: <p>资产名称</p>
        # @type Name: String
        # @param DeviceId: <p>应用服务器id</p>
        # @type DeviceId: Integer
        # @param DeviceAccountId: <p>应用服务器账号id</p>
        # @type DeviceAccountId: Integer
        # @param Kind: <p>应用资产类型。1-web应用</p>
        # @type Kind: Integer
        # @param ClientAppPath: <p>客户端工具路径</p>
        # @type ClientAppPath: String
        # @param ClientAppKind: <p>客户端工具类型</p>
        # @type ClientAppKind: String
        # @param ClientAppArgs: <p>客户端工具启动参数</p>
        # @type ClientAppArgs: Array
        # @param Url: <p>应用资产url</p>
        # @type Url: String
        # @param BindStatus: <p>托管状态</p><p>枚举值：</p><ul><li>0： 未托管</li><li>1： 已托管</li></ul>
        # @type BindStatus: Integer
        # @param DeviceInstanceId: <p>应用服务器实例id</p>
        # @type DeviceInstanceId: String
        # @param DeviceName: <p>应用服务器名称</p>
        # @type DeviceName: String
        # @param DeviceAccountName: <p>应用服务器账号名称</p>
        # @type DeviceAccountName: String
        # @param ResourceId: <p>堡垒机实例id</p>
        # @type ResourceId: String
        # @param Resource: <p>堡垒机实例信息</p>
        # @type Resource: :class:`Tencentcloud::Bh.v20230418.models.Resource`
        # @param DomainId: <p>网络域id</p>
        # @type DomainId: String
        # @param DomainName: <p>网络域名称</p>
        # @type DomainName: String
        # @param GroupSet: <p>资产组信息</p>
        # @type GroupSet: Array
        # @param Department: <p>资产所属部门</p>
        # @type Department: :class:`Tencentcloud::Bh.v20230418.models.Department`
        # @param AccountCount: <p>账号数量</p>
        # @type AccountCount: Integer
        # @param AgentInputType: <p>代填类型</p><p>枚举值：</p><ul><li>0： 不支持代填</li><li>1： 元素定位代填</li></ul>
        # @type AgentInputType: Integer
        # @param AgentInputSubmit: <p>是否自动提交</p><p>枚举值：</p><ul><li>0： 不自动提交</li><li>1： 自动提交</li></ul>
        # @type AgentInputSubmit: Integer
        # @param UserNameType: <p>用户名输入框选择器类型</p><p>枚举值：</p><ul><li>id： html标签id属性</li><li>name： html标签name属性</li><li>selector： css选择器</li><li>xpath： xpath</li></ul>
        # @type UserNameType: String
        # @param UserNameValue: <p>用户名输入框选择器属性</p>
        # @type UserNameValue: String
        # @param PasswordType: <p>密码输入框选择器类型</p><p>枚举值：</p><ul><li>id： html标签id属性</li><li>name： html标签name属性</li><li>selector： css选择器</li><li>xpath： xpath</li></ul>
        # @type PasswordType: String
        # @param PasswordValue: <p>密码输入框选择器属性</p>
        # @type PasswordValue: String
        # @param SubmitType: <p>提交按钮选择器类型，为空表示不支持自动提交</p><p>枚举值：</p><ul><li>id： html标签id属性</li><li>name： html标签name属性</li><li>selector： css选择器</li><li>xpath： xpath</li></ul>
        # @type SubmitType: String
        # @param SubmitValue: <p>提交按钮选择器属性值</p>
        # @type SubmitValue: String

        attr_accessor :Id, :InstanceId, :Name, :DeviceId, :DeviceAccountId, :Kind, :ClientAppPath, :ClientAppKind, :ClientAppArgs, :Url, :BindStatus, :DeviceInstanceId, :DeviceName, :DeviceAccountName, :ResourceId, :Resource, :DomainId, :DomainName, :GroupSet, :Department, :AccountCount, :AgentInputType, :AgentInputSubmit, :UserNameType, :UserNameValue, :PasswordType, :PasswordValue, :SubmitType, :SubmitValue

        def initialize(id=nil, instanceid=nil, name=nil, deviceid=nil, deviceaccountid=nil, kind=nil, clientapppath=nil, clientappkind=nil, clientappargs=nil, url=nil, bindstatus=nil, deviceinstanceid=nil, devicename=nil, deviceaccountname=nil, resourceid=nil, resource=nil, domainid=nil, domainname=nil, groupset=nil, department=nil, accountcount=nil, agentinputtype=nil, agentinputsubmit=nil, usernametype=nil, usernamevalue=nil, passwordtype=nil, passwordvalue=nil, submittype=nil, submitvalue=nil)
          @Id = id
          @InstanceId = instanceid
          @Name = name
          @DeviceId = deviceid
          @DeviceAccountId = deviceaccountid
          @Kind = kind
          @ClientAppPath = clientapppath
          @ClientAppKind = clientappkind
          @ClientAppArgs = clientappargs
          @Url = url
          @BindStatus = bindstatus
          @DeviceInstanceId = deviceinstanceid
          @DeviceName = devicename
          @DeviceAccountName = deviceaccountname
          @ResourceId = resourceid
          @Resource = resource
          @DomainId = domainid
          @DomainName = domainname
          @GroupSet = groupset
          @Department = department
          @AccountCount = accountcount
          @AgentInputType = agentinputtype
          @AgentInputSubmit = agentinputsubmit
          @UserNameType = usernametype
          @UserNameValue = usernamevalue
          @PasswordType = passwordtype
          @PasswordValue = passwordvalue
          @SubmitType = submittype
          @SubmitValue = submitvalue
        end

        def deserialize(params)
          @Id = params['Id']
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @DeviceId = params['DeviceId']
          @DeviceAccountId = params['DeviceAccountId']
          @Kind = params['Kind']
          @ClientAppPath = params['ClientAppPath']
          @ClientAppKind = params['ClientAppKind']
          @ClientAppArgs = params['ClientAppArgs']
          @Url = params['Url']
          @BindStatus = params['BindStatus']
          @DeviceInstanceId = params['DeviceInstanceId']
          @DeviceName = params['DeviceName']
          @DeviceAccountName = params['DeviceAccountName']
          @ResourceId = params['ResourceId']
          unless params['Resource'].nil?
            @Resource = Resource.new
            @Resource.deserialize(params['Resource'])
          end
          @DomainId = params['DomainId']
          @DomainName = params['DomainName']
          unless params['GroupSet'].nil?
            @GroupSet = []
            params['GroupSet'].each do |i|
              group_tmp = Group.new
              group_tmp.deserialize(i)
              @GroupSet << group_tmp
            end
          end
          unless params['Department'].nil?
            @Department = Department.new
            @Department.deserialize(params['Department'])
          end
          @AccountCount = params['AccountCount']
          @AgentInputType = params['AgentInputType']
          @AgentInputSubmit = params['AgentInputSubmit']
          @UserNameType = params['UserNameType']
          @UserNameValue = params['UserNameValue']
          @PasswordType = params['PasswordType']
          @PasswordValue = params['PasswordValue']
          @SubmitType = params['SubmitType']
          @SubmitValue = params['SubmitValue']
        end
      end

      # ApproveTicket请求参数结构体
      class ApproveTicketRequest < TencentCloud::Common::AbstractModel
        # @param Id: 工单唯一id，数据库索引id
        # @type Id: Integer
        # @param Status: 2-审批通过，4-审批驳回
        # @type Status: Integer
        # @param ApproveDesc: 审批意见
        # @type ApproveDesc: String
        # @param ApplyTimeVersion: 申请时间戳，单位微妙
        # @type ApplyTimeVersion: Integer
        # @param StartTime: 审批权限工单时，设置的有效期开始时间，默认为当前时间
        # @type StartTime: String
        # @param EndTime: 审批权限工单时，设置的有效期的结束时间，默认有限期为1天
        # @type EndTime: String
        # @param AllowDiskRedirect: 是否开启磁盘映射
        # @type AllowDiskRedirect: Boolean
        # @param AllowClipFileUp: 是否开启剪贴板文件上行
        # @type AllowClipFileUp: Boolean
        # @param AllowClipFileDown: 是否开启剪贴板文件下行
        # @type AllowClipFileDown: Boolean
        # @param AllowClipTextUp: 是否开启剪贴板文本（含图片）上行
        # @type AllowClipTextUp: Boolean
        # @param AllowClipTextDown: 是否开启剪贴板文本（含图片）下行
        # @type AllowClipTextDown: Boolean
        # @param AllowFileUp: 是否开启 SFTP 文件上传
        # @type AllowFileUp: Boolean
        # @param MaxFileUpSize: 文件传输上传大小限制（预留参数，目前暂未使用）
        # @type MaxFileUpSize: Integer
        # @param AllowFileDown: 是否开启 SFTP 文件下载
        # @type AllowFileDown: Boolean
        # @param MaxFileDownSize: 文件传输下载大小限制（预留参数，目前暂未使用）
        # @type MaxFileDownSize: Integer
        # @param AllowDiskFileUp: 是否开启rdp磁盘映射文件上传
        # @type AllowDiskFileUp: Boolean
        # @param AllowDiskFileDown: 是否开启rdp磁盘映射文件下载
        # @type AllowDiskFileDown: Boolean
        # @param AllowShellFileUp: 是否开启rz sz文件上传
        # @type AllowShellFileUp: Boolean
        # @param AllowShellFileDown: 是否开启rz sz文件下载
        # @type AllowShellFileDown: Boolean
        # @param AllowFileDel: 是否开启 SFTP 文件删除
        # @type AllowFileDel: Boolean
        # @param AllowAccessCredential: 是否允许使用访问串，默认允许
        # @type AllowAccessCredential: Boolean
        # @param CmdTemplateIdSet: 关联的高危命令模板ID
        # @type CmdTemplateIdSet: Array
        # @param ACTemplateIdSet: 关联高危DB模板ID
        # @type ACTemplateIdSet: Array
        # @param DepartmentId: 部门id
        # @type DepartmentId: String
        # @param AllowKeyboardLogger: 是否允许键盘记录
        # @type AllowKeyboardLogger: Boolean

        attr_accessor :Id, :Status, :ApproveDesc, :ApplyTimeVersion, :StartTime, :EndTime, :AllowDiskRedirect, :AllowClipFileUp, :AllowClipFileDown, :AllowClipTextUp, :AllowClipTextDown, :AllowFileUp, :MaxFileUpSize, :AllowFileDown, :MaxFileDownSize, :AllowDiskFileUp, :AllowDiskFileDown, :AllowShellFileUp, :AllowShellFileDown, :AllowFileDel, :AllowAccessCredential, :CmdTemplateIdSet, :ACTemplateIdSet, :DepartmentId, :AllowKeyboardLogger

        def initialize(id=nil, status=nil, approvedesc=nil, applytimeversion=nil, starttime=nil, endtime=nil, allowdiskredirect=nil, allowclipfileup=nil, allowclipfiledown=nil, allowcliptextup=nil, allowcliptextdown=nil, allowfileup=nil, maxfileupsize=nil, allowfiledown=nil, maxfiledownsize=nil, allowdiskfileup=nil, allowdiskfiledown=nil, allowshellfileup=nil, allowshellfiledown=nil, allowfiledel=nil, allowaccesscredential=nil, cmdtemplateidset=nil, actemplateidset=nil, departmentid=nil, allowkeyboardlogger=nil)
          @Id = id
          @Status = status
          @ApproveDesc = approvedesc
          @ApplyTimeVersion = applytimeversion
          @StartTime = starttime
          @EndTime = endtime
          @AllowDiskRedirect = allowdiskredirect
          @AllowClipFileUp = allowclipfileup
          @AllowClipFileDown = allowclipfiledown
          @AllowClipTextUp = allowcliptextup
          @AllowClipTextDown = allowcliptextdown
          @AllowFileUp = allowfileup
          @MaxFileUpSize = maxfileupsize
          @AllowFileDown = allowfiledown
          @MaxFileDownSize = maxfiledownsize
          @AllowDiskFileUp = allowdiskfileup
          @AllowDiskFileDown = allowdiskfiledown
          @AllowShellFileUp = allowshellfileup
          @AllowShellFileDown = allowshellfiledown
          @AllowFileDel = allowfiledel
          @AllowAccessCredential = allowaccesscredential
          @CmdTemplateIdSet = cmdtemplateidset
          @ACTemplateIdSet = actemplateidset
          @DepartmentId = departmentid
          @AllowKeyboardLogger = allowkeyboardlogger
        end

        def deserialize(params)
          @Id = params['Id']
          @Status = params['Status']
          @ApproveDesc = params['ApproveDesc']
          @ApplyTimeVersion = params['ApplyTimeVersion']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @AllowDiskRedirect = params['AllowDiskRedirect']
          @AllowClipFileUp = params['AllowClipFileUp']
          @AllowClipFileDown = params['AllowClipFileDown']
          @AllowClipTextUp = params['AllowClipTextUp']
          @AllowClipTextDown = params['AllowClipTextDown']
          @AllowFileUp = params['AllowFileUp']
          @MaxFileUpSize = params['MaxFileUpSize']
          @AllowFileDown = params['AllowFileDown']
          @MaxFileDownSize = params['MaxFileDownSize']
          @AllowDiskFileUp = params['AllowDiskFileUp']
          @AllowDiskFileDown = params['AllowDiskFileDown']
          @AllowShellFileUp = params['AllowShellFileUp']
          @AllowShellFileDown = params['AllowShellFileDown']
          @AllowFileDel = params['AllowFileDel']
          @AllowAccessCredential = params['AllowAccessCredential']
          @CmdTemplateIdSet = params['CmdTemplateIdSet']
          @ACTemplateIdSet = params['ACTemplateIdSet']
          @DepartmentId = params['DepartmentId']
          @AllowKeyboardLogger = params['AllowKeyboardLogger']
        end
      end

      # ApproveTicket返回参数结构体
      class ApproveTicketResponse < TencentCloud::Common::AbstractModel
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

      # 资产同步标志
      class AssetSyncFlags < TencentCloud::Common::AbstractModel
        # @param RoleGranted: 是否已完成角色授权
        # @type RoleGranted: Boolean
        # @param AutoSync: 是否已开启自动资产同步
        # @type AutoSync: Boolean

        attr_accessor :RoleGranted, :AutoSync

        def initialize(rolegranted=nil, autosync=nil)
          @RoleGranted = rolegranted
          @AutoSync = autosync
        end

        def deserialize(params)
          @RoleGranted = params['RoleGranted']
          @AutoSync = params['AutoSync']
        end
      end

      # 资产同步状态
      class AssetSyncStatus < TencentCloud::Common::AbstractModel
        # @param LastTime: 上一次同步完成的时间
        # @type LastTime: String
        # @param LastStatus: 上一次同步的结果。 0 - 从未进行, 1 - 成功， 2 - 失败
        # @type LastStatus: Integer
        # @param InProcess: 同步任务是否正在进行中
        # @type InProcess: Boolean
        # @param ErrMsg: 任务错误消息
        # @type ErrMsg: String

        attr_accessor :LastTime, :LastStatus, :InProcess, :ErrMsg

        def initialize(lasttime=nil, laststatus=nil, inprocess=nil, errmsg=nil)
          @LastTime = lasttime
          @LastStatus = laststatus
          @InProcess = inprocess
          @ErrMsg = errmsg
        end

        def deserialize(params)
          @LastTime = params['LastTime']
          @LastStatus = params['LastStatus']
          @InProcess = params['InProcess']
          @ErrMsg = params['ErrMsg']
        end
      end

      # 认证方式设置
      class AuthModeSetting < TencentCloud::Common::AbstractModel
        # @param AuthMode: 双因子认证，0-不开启，1-OTP，2-短信
        # @type AuthMode: Integer

        attr_accessor :AuthMode

        def initialize(authmode=nil)
          @AuthMode = authmode
        end

        def deserialize(params)
          @AuthMode = params['AuthMode']
        end
      end

      # BindDeviceAccountKubeconfig请求参数结构体
      class BindDeviceAccountKubeconfigRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>容器账号Id</p>
        # @type Id: Integer
        # @param Kubeconfig: <p>容器账号凭据</p>
        # @type Kubeconfig: String
        # @param ManageDimension: <p>托管维度（未使用）</p>
        # @type ManageDimension: Integer

        attr_accessor :Id, :Kubeconfig, :ManageDimension

        def initialize(id=nil, kubeconfig=nil, managedimension=nil)
          @Id = id
          @Kubeconfig = kubeconfig
          @ManageDimension = managedimension
        end

        def deserialize(params)
          @Id = params['Id']
          @Kubeconfig = params['Kubeconfig']
          @ManageDimension = params['ManageDimension']
        end
      end

      # BindDeviceAccountKubeconfig返回参数结构体
      class BindDeviceAccountKubeconfigResponse < TencentCloud::Common::AbstractModel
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

      # BindDeviceAccountPassword请求参数结构体
      class BindDeviceAccountPasswordRequest < TencentCloud::Common::AbstractModel
        # @param Id: 主机账号ID
        # @type Id: Integer
        # @param Password: 主机账号密码
        # @type Password: String

        attr_accessor :Id, :Password

        def initialize(id=nil, password=nil)
          @Id = id
          @Password = password
        end

        def deserialize(params)
          @Id = params['Id']
          @Password = params['Password']
        end
      end

      # BindDeviceAccountPassword返回参数结构体
      class BindDeviceAccountPasswordResponse < TencentCloud::Common::AbstractModel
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

      # BindDeviceAccountPrivateKey请求参数结构体
      class BindDeviceAccountPrivateKeyRequest < TencentCloud::Common::AbstractModel
        # @param Id: 主机账号ID
        # @type Id: Integer
        # @param PrivateKey: 主机账号私钥，最小长度128字节，最大长度8192字节
        # @type PrivateKey: String
        # @param PrivateKeyPassword: 主机账号私钥口令，最大长度256字节
        # @type PrivateKeyPassword: String

        attr_accessor :Id, :PrivateKey, :PrivateKeyPassword

        def initialize(id=nil, privatekey=nil, privatekeypassword=nil)
          @Id = id
          @PrivateKey = privatekey
          @PrivateKeyPassword = privatekeypassword
        end

        def deserialize(params)
          @Id = params['Id']
          @PrivateKey = params['PrivateKey']
          @PrivateKeyPassword = params['PrivateKeyPassword']
        end
      end

      # BindDeviceAccountPrivateKey返回参数结构体
      class BindDeviceAccountPrivateKeyResponse < TencentCloud::Common::AbstractModel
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

      # BindDeviceResource请求参数结构体
      class BindDeviceResourceRequest < TencentCloud::Common::AbstractModel
        # @param DeviceIdSet: 资产ID集合
        # @type DeviceIdSet: Array
        # @param ResourceId: 堡垒机服务ID
        # @type ResourceId: String
        # @param DomainId: 网络域ID
        # @type DomainId: String
        # @param ManageDimension: K8S集群托管账号维度。1-集群，2-命名空间，3-工作负载
        # @type ManageDimension: Integer
        # @param ManageAccountId: K8S集群托管账号id
        # @type ManageAccountId: Integer
        # @param ManageAccount: K8S集群托管账号名称
        # @type ManageAccount: String
        # @param ManageKubeconfig: K8S集群托管账号凭证
        # @type ManageKubeconfig: String
        # @param Namespace: K8S集群托管的namespace
        # @type Namespace: String
        # @param Workload: K8S集群托管的workload
        # @type Workload: String

        attr_accessor :DeviceIdSet, :ResourceId, :DomainId, :ManageDimension, :ManageAccountId, :ManageAccount, :ManageKubeconfig, :Namespace, :Workload

        def initialize(deviceidset=nil, resourceid=nil, domainid=nil, managedimension=nil, manageaccountid=nil, manageaccount=nil, managekubeconfig=nil, namespace=nil, workload=nil)
          @DeviceIdSet = deviceidset
          @ResourceId = resourceid
          @DomainId = domainid
          @ManageDimension = managedimension
          @ManageAccountId = manageaccountid
          @ManageAccount = manageaccount
          @ManageKubeconfig = managekubeconfig
          @Namespace = namespace
          @Workload = workload
        end

        def deserialize(params)
          @DeviceIdSet = params['DeviceIdSet']
          @ResourceId = params['ResourceId']
          @DomainId = params['DomainId']
          @ManageDimension = params['ManageDimension']
          @ManageAccountId = params['ManageAccountId']
          @ManageAccount = params['ManageAccount']
          @ManageKubeconfig = params['ManageKubeconfig']
          @Namespace = params['Namespace']
          @Workload = params['Workload']
        end
      end

      # BindDeviceResource返回参数结构体
      class BindDeviceResourceResponse < TencentCloud::Common::AbstractModel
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

      # 查询改密计划详情
      class ChangePwdTaskDetail < TencentCloud::Common::AbstractModel
        # @param Device: 资产信息
        # @type Device: :class:`Tencentcloud::Bh.v20230418.models.Device`
        # @param Account: 资产账号
        # @type Account: String
        # @param LastChangeStatus: 上次改密结果。0-未改密  1-改密成功 2-改密失败,3-改密中，4-改密超时
        # @type LastChangeStatus: Integer
        # @param TaskStatus: 改密任务状态，0-待执行，1-执行完成，2-执行失败，3-执行中，4-执行超时
        # @type TaskStatus: Integer

        attr_accessor :Device, :Account, :LastChangeStatus, :TaskStatus

        def initialize(device=nil, account=nil, lastchangestatus=nil, taskstatus=nil)
          @Device = device
          @Account = account
          @LastChangeStatus = lastchangestatus
          @TaskStatus = taskstatus
        end

        def deserialize(params)
          unless params['Device'].nil?
            @Device = Device.new
            @Device.deserialize(params['Device'])
          end
          @Account = params['Account']
          @LastChangeStatus = params['LastChangeStatus']
          @TaskStatus = params['TaskStatus']
        end
      end

      # 修改密码任务信息
      class ChangePwdTaskInfo < TencentCloud::Common::AbstractModel
        # @param Id: <p>id</p>
        # @type Id: Integer
        # @param OperationId: <p>任务id</p>
        # @type OperationId: String
        # @param TaskName: <p>任务名</p>
        # @type TaskName: String
        # @param Department: <p>所属部门信息</p>
        # @type Department: :class:`Tencentcloud::Bh.v20230418.models.Department`
        # @param ChangeMethod: <p>改密方式。1：使用执行账号。2：修改自身密码</p>
        # @type ChangeMethod: Integer
        # @param RunAccount: <p>执行账号</p>
        # @type RunAccount: String
        # @param AuthGenerationStrategy: <p>密码生成策略</p>
        # @type AuthGenerationStrategy: Integer
        # @param PasswordLength: <p>密码长度</p>
        # @type PasswordLength: Integer
        # @param SmallLetter: <p>包含小写字母</p>
        # @type SmallLetter: Integer
        # @param BigLetter: <p>包含大写字母</p>
        # @type BigLetter: Integer
        # @param Digit: <p>包含数字</p>
        # @type Digit: Integer
        # @param Symbol: <p>包含的特殊字符，入参base64</p>
        # @type Symbol: String
        # @param CompleteNotify: <p>改密完成通知。0-通知，1-不通知</p>
        # @type CompleteNotify: Integer
        # @param NotifyEmails: <p>通知人邮箱</p>
        # @type NotifyEmails: Array
        # @param FilePassword: <p>加密附件密码</p>
        # @type FilePassword: String
        # @param AccountSet: <p>需要改密的账户</p>
        # @type AccountSet: Array
        # @param DeviceSet: <p>需要改密的主机</p>
        # @type DeviceSet: Array
        # @param Type: <p>任务类型：4手动，5自动</p>
        # @type Type: Integer
        # @param Period: <p>周期</p>
        # @type Period: Integer
        # @param FirstTime: <p>首次执行时间</p>
        # @type FirstTime: String
        # @param NextTime: <p>下次执行时间</p>
        # @type NextTime: String
        # @param LastTime: <p>上次执行时间</p>
        # @type LastTime: String
        # @param Status: <p>改密任务状态，0-待执行，1-执行完成，2-执行失败，3-执行中，4-执行超时</p>
        # @type Status: Integer
        # @param Category: <p>改密任务类别</p><p>枚举值：</p><ul><li>0： Linux 类型改密任务</li><li>1： Windows 类型改密任务</li></ul><p>默认值：0</p>
        # @type Category: Integer
        # @param Protocol: <p>改密任务协议类型</p><p>枚举值：</p><ul><li>0： 未定义，Linux 改密任务类型默认值</li><li>1： Windows OpenSSH 协议</li></ul><p>默认值：0</p>
        # @type Protocol: Integer
        # @param Port: <p>改密协议端口号. Linux 改密协议类型端口号值为0</p><p>默认值：0</p>
        # @type Port: Integer

        attr_accessor :Id, :OperationId, :TaskName, :Department, :ChangeMethod, :RunAccount, :AuthGenerationStrategy, :PasswordLength, :SmallLetter, :BigLetter, :Digit, :Symbol, :CompleteNotify, :NotifyEmails, :FilePassword, :AccountSet, :DeviceSet, :Type, :Period, :FirstTime, :NextTime, :LastTime, :Status, :Category, :Protocol, :Port

        def initialize(id=nil, operationid=nil, taskname=nil, department=nil, changemethod=nil, runaccount=nil, authgenerationstrategy=nil, passwordlength=nil, smallletter=nil, bigletter=nil, digit=nil, symbol=nil, completenotify=nil, notifyemails=nil, filepassword=nil, accountset=nil, deviceset=nil, type=nil, period=nil, firsttime=nil, nexttime=nil, lasttime=nil, status=nil, category=nil, protocol=nil, port=nil)
          @Id = id
          @OperationId = operationid
          @TaskName = taskname
          @Department = department
          @ChangeMethod = changemethod
          @RunAccount = runaccount
          @AuthGenerationStrategy = authgenerationstrategy
          @PasswordLength = passwordlength
          @SmallLetter = smallletter
          @BigLetter = bigletter
          @Digit = digit
          @Symbol = symbol
          @CompleteNotify = completenotify
          @NotifyEmails = notifyemails
          @FilePassword = filepassword
          @AccountSet = accountset
          @DeviceSet = deviceset
          @Type = type
          @Period = period
          @FirstTime = firsttime
          @NextTime = nexttime
          @LastTime = lasttime
          @Status = status
          @Category = category
          @Protocol = protocol
          @Port = port
        end

        def deserialize(params)
          @Id = params['Id']
          @OperationId = params['OperationId']
          @TaskName = params['TaskName']
          unless params['Department'].nil?
            @Department = Department.new
            @Department.deserialize(params['Department'])
          end
          @ChangeMethod = params['ChangeMethod']
          @RunAccount = params['RunAccount']
          @AuthGenerationStrategy = params['AuthGenerationStrategy']
          @PasswordLength = params['PasswordLength']
          @SmallLetter = params['SmallLetter']
          @BigLetter = params['BigLetter']
          @Digit = params['Digit']
          @Symbol = params['Symbol']
          @CompleteNotify = params['CompleteNotify']
          @NotifyEmails = params['NotifyEmails']
          @FilePassword = params['FilePassword']
          @AccountSet = params['AccountSet']
          unless params['DeviceSet'].nil?
            @DeviceSet = []
            params['DeviceSet'].each do |i|
              device_tmp = Device.new
              device_tmp.deserialize(i)
              @DeviceSet << device_tmp
            end
          end
          @Type = params['Type']
          @Period = params['Period']
          @FirstTime = params['FirstTime']
          @NextTime = params['NextTime']
          @LastTime = params['LastTime']
          @Status = params['Status']
          @Category = params['Category']
          @Protocol = params['Protocol']
          @Port = params['Port']
        end
      end

      # CheckLDAPConnection请求参数结构体
      class CheckLDAPConnectionRequest < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开启LDAP认证，必须为true</p>
        # @type Enable: Boolean
        # @param Ip: <p>服务器地址</p>
        # @type Ip: String
        # @param Port: <p>服务端口</p>
        # @type Port: Integer
        # @param EnableSSL: <p>是否开启SSL，false-不开启，true-开启</p>
        # @type EnableSSL: Boolean
        # @param BaseDN: <p>Base DN</p>
        # @type BaseDN: String
        # @param AdminAccount: <p>管理员账号</p>
        # @type AdminAccount: String
        # @param AdminPassword: <p>管理员密码</p>
        # @type AdminPassword: String
        # @param IpBackup: <p>备用服务器地址</p>
        # @type IpBackup: String
        # @param DomainId: <p>网络域id</p>
        # @type DomainId: String
        # @param AttributeUserName: <p>用户名称映射属性</p>
        # @type AttributeUserName: String
        # @param ResourceId: <p>堡垒机实例ID</p>
        # @type ResourceId: String

        attr_accessor :Enable, :Ip, :Port, :EnableSSL, :BaseDN, :AdminAccount, :AdminPassword, :IpBackup, :DomainId, :AttributeUserName, :ResourceId

        def initialize(enable=nil, ip=nil, port=nil, enablessl=nil, basedn=nil, adminaccount=nil, adminpassword=nil, ipbackup=nil, domainid=nil, attributeusername=nil, resourceid=nil)
          @Enable = enable
          @Ip = ip
          @Port = port
          @EnableSSL = enablessl
          @BaseDN = basedn
          @AdminAccount = adminaccount
          @AdminPassword = adminpassword
          @IpBackup = ipbackup
          @DomainId = domainid
          @AttributeUserName = attributeusername
          @ResourceId = resourceid
        end

        def deserialize(params)
          @Enable = params['Enable']
          @Ip = params['Ip']
          @Port = params['Port']
          @EnableSSL = params['EnableSSL']
          @BaseDN = params['BaseDN']
          @AdminAccount = params['AdminAccount']
          @AdminPassword = params['AdminPassword']
          @IpBackup = params['IpBackup']
          @DomainId = params['DomainId']
          @AttributeUserName = params['AttributeUserName']
          @ResourceId = params['ResourceId']
        end
      end

      # CheckLDAPConnection返回参数结构体
      class CheckLDAPConnectionResponse < TencentCloud::Common::AbstractModel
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

      # 负载均衡
      class Clb < TencentCloud::Common::AbstractModel
        # @param ClbIp: 负载均衡IP
        # @type ClbIp: String

        attr_accessor :ClbIp

        def initialize(clbip=nil)
          @ClbIp = clbip
        end

        def deserialize(params)
          @ClbIp = params['ClbIp']
        end
      end

      # 高危命令模板
      class CmdTemplate < TencentCloud::Common::AbstractModel
        # @param Id: 高危命令模板ID
        # @type Id: Integer
        # @param Name: 高危命令模板名称
        # @type Name: String
        # @param CmdList: 命令列表，命令之间用换行符（"\n"）分隔
        # @type CmdList: String
        # @param Type: 命令模板类型 1-内置 2-自定义
        # @type Type: Integer

        attr_accessor :Id, :Name, :CmdList, :Type

        def initialize(id=nil, name=nil, cmdlist=nil, type=nil)
          @Id = id
          @Name = name
          @CmdList = cmdlist
          @Type = type
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @CmdList = params['CmdList']
          @Type = params['Type']
        end
      end

      # 命令集合
      class Command < TencentCloud::Common::AbstractModel
        # @param Cmd: <p>命令</p>
        # @type Cmd: String
        # @param Time: <p>命令输入的时间</p>
        # @type Time: String
        # @param TimeOffset: <p>命令执行时间相对于所属会话开始时间的偏移量，单位ms</p>
        # @type TimeOffset: Integer
        # @param Action: <p>命令执行情况，1--已放行，2--已阻断，3--确认</p>
        # @type Action: Integer
        # @param Sid: <p>会话id</p>
        # @type Sid: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param Account: <p>设备account</p>
        # @type Account: String
        # @param InstanceId: <p>设备ip</p>
        # @type InstanceId: String
        # @param FromIp: <p>source ip</p>
        # @type FromIp: String
        # @param SessTime: <p>该命令所属会话的会话开始时间</p>
        # @type SessTime: String
        # @param SessionTime: <p>该命令所属会话的会话开始时间</p>
        # @type SessionTime: String
        # @param ConfirmTime: <p>复核时间</p>
        # @type ConfirmTime: String
        # @param UserDepartmentId: <p>用户部门id</p>
        # @type UserDepartmentId: String
        # @param UserDepartmentName: <p>用户部门name</p>
        # @type UserDepartmentName: String
        # @param DeviceDepartmentId: <p>设备部门id</p>
        # @type DeviceDepartmentId: String
        # @param DeviceDepartmentName: <p>设备部门name</p>
        # @type DeviceDepartmentName: String
        # @param Size: <p>会话大小</p>
        # @type Size: Integer
        # @param SignValue: <p>签名值</p>
        # @type SignValue: String
        # @param DeviceKind: <p>资产类型</p>
        # @type DeviceKind: String

        attr_accessor :Cmd, :Time, :TimeOffset, :Action, :Sid, :UserName, :Account, :InstanceId, :FromIp, :SessTime, :SessionTime, :ConfirmTime, :UserDepartmentId, :UserDepartmentName, :DeviceDepartmentId, :DeviceDepartmentName, :Size, :SignValue, :DeviceKind

        def initialize(cmd=nil, time=nil, timeoffset=nil, action=nil, sid=nil, username=nil, account=nil, instanceid=nil, fromip=nil, sesstime=nil, sessiontime=nil, confirmtime=nil, userdepartmentid=nil, userdepartmentname=nil, devicedepartmentid=nil, devicedepartmentname=nil, size=nil, signvalue=nil, devicekind=nil)
          @Cmd = cmd
          @Time = time
          @TimeOffset = timeoffset
          @Action = action
          @Sid = sid
          @UserName = username
          @Account = account
          @InstanceId = instanceid
          @FromIp = fromip
          @SessTime = sesstime
          @SessionTime = sessiontime
          @ConfirmTime = confirmtime
          @UserDepartmentId = userdepartmentid
          @UserDepartmentName = userdepartmentname
          @DeviceDepartmentId = devicedepartmentid
          @DeviceDepartmentName = devicedepartmentname
          @Size = size
          @SignValue = signvalue
          @DeviceKind = devicekind
        end

        def deserialize(params)
          @Cmd = params['Cmd']
          @Time = params['Time']
          @TimeOffset = params['TimeOffset']
          @Action = params['Action']
          @Sid = params['Sid']
          @UserName = params['UserName']
          @Account = params['Account']
          @InstanceId = params['InstanceId']
          @FromIp = params['FromIp']
          @SessTime = params['SessTime']
          @SessionTime = params['SessionTime']
          @ConfirmTime = params['ConfirmTime']
          @UserDepartmentId = params['UserDepartmentId']
          @UserDepartmentName = params['UserDepartmentName']
          @DeviceDepartmentId = params['DeviceDepartmentId']
          @DeviceDepartmentName = params['DeviceDepartmentName']
          @Size = params['Size']
          @SignValue = params['SignValue']
          @DeviceKind = params['DeviceKind']
        end
      end

      # CreateAccessWhiteListRule请求参数结构体
      class CreateAccessWhiteListRuleRequest < TencentCloud::Common::AbstractModel
        # @param Source: ip 10.10.10.1或者网段10.10.10.0/24，最小长度4字节，最大长度40字节。
        # @type Source: String
        # @param Remark: 备注信息，最小长度0字符，最大长度40字符。
        # @type Remark: String

        attr_accessor :Source, :Remark

        def initialize(source=nil, remark=nil)
          @Source = source
          @Remark = remark
        end

        def deserialize(params)
          @Source = params['Source']
          @Remark = params['Remark']
        end
      end

      # CreateAccessWhiteListRule返回参数结构体
      class CreateAccessWhiteListRuleResponse < TencentCloud::Common::AbstractModel
        # @param Id: 新建成功后返回的记录ID
        # @type Id: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateAcl请求参数结构体
      class CreateAclRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>权限名称，最大32字符，不能包含空白字符</p>
        # @type Name: String
        # @param AllowDiskRedirect: <p>是否开启磁盘映射</p>
        # @type AllowDiskRedirect: Boolean
        # @param AllowAnyAccount: <p>是否允许任意账号登录</p>
        # @type AllowAnyAccount: Boolean
        # @param AllowClipFileUp: <p>是否开启剪贴板文件上行</p>
        # @type AllowClipFileUp: Boolean
        # @param AllowClipFileDown: <p>是否开启剪贴板文件下行</p>
        # @type AllowClipFileDown: Boolean
        # @param AllowClipTextUp: <p>是否开启剪贴板文本（含图片）上行</p>
        # @type AllowClipTextUp: Boolean
        # @param AllowClipTextDown: <p>是否开启剪贴板文本（含图片）下行</p>
        # @type AllowClipTextDown: Boolean
        # @param AllowFileUp: <p>是否开启 SFTP 文件上传</p>
        # @type AllowFileUp: Boolean
        # @param MaxFileUpSize: <p>文件传输上传大小限制（预留参数，目前暂未使用）</p><p>单位：Byte</p>
        # @type MaxFileUpSize: Integer
        # @param AllowFileDown: <p>是否开启 SFTP 文件下载</p>
        # @type AllowFileDown: Boolean
        # @param MaxFileDownSize: <p>文件传输下载大小限制（预留参数，目前暂未使用）</p><p>单位：Byte</p>
        # @type MaxFileDownSize: Integer
        # @param UserIdSet: <p>关联的用户ID集合</p>
        # @type UserIdSet: Array
        # @param UserGroupIdSet: <p>关联的用户组ID</p>
        # @type UserGroupIdSet: Array
        # @param DeviceIdSet: <p>关联的资产ID集合</p>
        # @type DeviceIdSet: Array
        # @param AppAssetIdSet: <p>关联的应用资产ID集合</p>
        # @type AppAssetIdSet: Array
        # @param DeviceGroupIdSet: <p>关联的资产组ID</p>
        # @type DeviceGroupIdSet: Array
        # @param AccountSet: <p>关联的账号</p>
        # @type AccountSet: Array
        # @param CmdTemplateIdSet: <p>关联的高危命令模板ID</p>
        # @type CmdTemplateIdSet: Array
        # @param ACTemplateIdSet: <p>关联高危DB模板ID</p>
        # @type ACTemplateIdSet: Array
        # @param AllowDiskFileUp: <p>是否开启rdp磁盘映射文件上传</p>
        # @type AllowDiskFileUp: Boolean
        # @param AllowDiskFileDown: <p>是否开启rdp磁盘映射文件下载</p>
        # @type AllowDiskFileDown: Boolean
        # @param AllowShellFileUp: <p>是否开启rz sz文件上传</p>
        # @type AllowShellFileUp: Boolean
        # @param AllowShellFileDown: <p>是否开启rz sz文件下载</p>
        # @type AllowShellFileDown: Boolean
        # @param AllowFileDel: <p>是否开启 SFTP 文件删除</p>
        # @type AllowFileDel: Boolean
        # @param ValidateFrom: <p>访问权限生效时间，如:&quot;2021-09-22T00:00:00+00:00&quot;<br>生效、失效时间不填则访问权限长期有效</p>
        # @type ValidateFrom: String
        # @param ValidateTo: <p>访问权限失效时间，如:&quot;2021-09-23T00:00:00+00:00&quot;<br>生效、失效时间不填则访问权限长期有效</p>
        # @type ValidateTo: String
        # @param DepartmentId: <p>访问权限所属部门的ID</p>
        # @type DepartmentId: String
        # @param AllowAccessCredential: <p>是否允许使用访问串，默认允许</p>
        # @type AllowAccessCredential: Boolean
        # @param AllowKeyboardLogger: <p>是否允许键盘记录</p>
        # @type AllowKeyboardLogger: Boolean
        # @param MaxAccessCredentialDuration: <p>访问串有效期最大时长，秒数，允许使用访问串时需大于0且必须为86400整数倍</p>
        # @type MaxAccessCredentialDuration: Integer

        attr_accessor :Name, :AllowDiskRedirect, :AllowAnyAccount, :AllowClipFileUp, :AllowClipFileDown, :AllowClipTextUp, :AllowClipTextDown, :AllowFileUp, :MaxFileUpSize, :AllowFileDown, :MaxFileDownSize, :UserIdSet, :UserGroupIdSet, :DeviceIdSet, :AppAssetIdSet, :DeviceGroupIdSet, :AccountSet, :CmdTemplateIdSet, :ACTemplateIdSet, :AllowDiskFileUp, :AllowDiskFileDown, :AllowShellFileUp, :AllowShellFileDown, :AllowFileDel, :ValidateFrom, :ValidateTo, :DepartmentId, :AllowAccessCredential, :AllowKeyboardLogger, :MaxAccessCredentialDuration

        def initialize(name=nil, allowdiskredirect=nil, allowanyaccount=nil, allowclipfileup=nil, allowclipfiledown=nil, allowcliptextup=nil, allowcliptextdown=nil, allowfileup=nil, maxfileupsize=nil, allowfiledown=nil, maxfiledownsize=nil, useridset=nil, usergroupidset=nil, deviceidset=nil, appassetidset=nil, devicegroupidset=nil, accountset=nil, cmdtemplateidset=nil, actemplateidset=nil, allowdiskfileup=nil, allowdiskfiledown=nil, allowshellfileup=nil, allowshellfiledown=nil, allowfiledel=nil, validatefrom=nil, validateto=nil, departmentid=nil, allowaccesscredential=nil, allowkeyboardlogger=nil, maxaccesscredentialduration=nil)
          @Name = name
          @AllowDiskRedirect = allowdiskredirect
          @AllowAnyAccount = allowanyaccount
          @AllowClipFileUp = allowclipfileup
          @AllowClipFileDown = allowclipfiledown
          @AllowClipTextUp = allowcliptextup
          @AllowClipTextDown = allowcliptextdown
          @AllowFileUp = allowfileup
          @MaxFileUpSize = maxfileupsize
          @AllowFileDown = allowfiledown
          @MaxFileDownSize = maxfiledownsize
          @UserIdSet = useridset
          @UserGroupIdSet = usergroupidset
          @DeviceIdSet = deviceidset
          @AppAssetIdSet = appassetidset
          @DeviceGroupIdSet = devicegroupidset
          @AccountSet = accountset
          @CmdTemplateIdSet = cmdtemplateidset
          @ACTemplateIdSet = actemplateidset
          @AllowDiskFileUp = allowdiskfileup
          @AllowDiskFileDown = allowdiskfiledown
          @AllowShellFileUp = allowshellfileup
          @AllowShellFileDown = allowshellfiledown
          @AllowFileDel = allowfiledel
          @ValidateFrom = validatefrom
          @ValidateTo = validateto
          @DepartmentId = departmentid
          @AllowAccessCredential = allowaccesscredential
          @AllowKeyboardLogger = allowkeyboardlogger
          @MaxAccessCredentialDuration = maxaccesscredentialduration
        end

        def deserialize(params)
          @Name = params['Name']
          @AllowDiskRedirect = params['AllowDiskRedirect']
          @AllowAnyAccount = params['AllowAnyAccount']
          @AllowClipFileUp = params['AllowClipFileUp']
          @AllowClipFileDown = params['AllowClipFileDown']
          @AllowClipTextUp = params['AllowClipTextUp']
          @AllowClipTextDown = params['AllowClipTextDown']
          @AllowFileUp = params['AllowFileUp']
          @MaxFileUpSize = params['MaxFileUpSize']
          @AllowFileDown = params['AllowFileDown']
          @MaxFileDownSize = params['MaxFileDownSize']
          @UserIdSet = params['UserIdSet']
          @UserGroupIdSet = params['UserGroupIdSet']
          @DeviceIdSet = params['DeviceIdSet']
          @AppAssetIdSet = params['AppAssetIdSet']
          @DeviceGroupIdSet = params['DeviceGroupIdSet']
          @AccountSet = params['AccountSet']
          @CmdTemplateIdSet = params['CmdTemplateIdSet']
          @ACTemplateIdSet = params['ACTemplateIdSet']
          @AllowDiskFileUp = params['AllowDiskFileUp']
          @AllowDiskFileDown = params['AllowDiskFileDown']
          @AllowShellFileUp = params['AllowShellFileUp']
          @AllowShellFileDown = params['AllowShellFileDown']
          @AllowFileDel = params['AllowFileDel']
          @ValidateFrom = params['ValidateFrom']
          @ValidateTo = params['ValidateTo']
          @DepartmentId = params['DepartmentId']
          @AllowAccessCredential = params['AllowAccessCredential']
          @AllowKeyboardLogger = params['AllowKeyboardLogger']
          @MaxAccessCredentialDuration = params['MaxAccessCredentialDuration']
        end
      end

      # CreateAcl返回参数结构体
      class CreateAclResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>新建成功的访问权限ID</p>
        # @type Id: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateAssetSyncJob请求参数结构体
      class CreateAssetSyncJobRequest < TencentCloud::Common::AbstractModel
        # @param Category: 同步资产类别，1 - 主机资产, 2 - 数据库资产，3-容器资产
        # @type Category: Integer

        attr_accessor :Category

        def initialize(category=nil)
          @Category = category
        end

        def deserialize(params)
          @Category = params['Category']
        end
      end

      # CreateAssetSyncJob返回参数结构体
      class CreateAssetSyncJobResponse < TencentCloud::Common::AbstractModel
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

      # CreateChangePwdTask请求参数结构体
      class CreateChangePwdTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskName: <p>任务名</p>
        # @type TaskName: String
        # @param DeviceIdSet: <p>资产id数组</p>
        # @type DeviceIdSet: Array
        # @param AccountSet: <p>修改的账户数组</p>
        # @type AccountSet: Array
        # @param ChangeMethod: <p>改密方式。1：使用执行账号修改密码；2：修改自身密码</p>
        # @type ChangeMethod: Integer
        # @param AuthGenerationStrategy: <p>认证生成方式。 1:自动生成相同密码 2:自动生成不同密码 3:手动指定相同密码</p>
        # @type AuthGenerationStrategy: Integer
        # @param RunAccount: <p>执行账号</p>
        # @type RunAccount: String
        # @param Password: <p>手动指定密码时必传</p>
        # @type Password: String
        # @param PasswordLength: <p>密码限制长度，长度大于 12 位</p>
        # @type PasswordLength: Integer
        # @param SmallLetter: <p>密码包含小写字母。0：否，1：是</p>
        # @type SmallLetter: Integer
        # @param BigLetter: <p>密码包含大写字母。0：否，1：是</p>
        # @type BigLetter: Integer
        # @param Digit: <p>密码包含数字。0：否，1：是</p>
        # @type Digit: Integer
        # @param Symbol: <p>密码包含的特殊字符（base64编码），包含：^[-_#();%~!+=]*$</p>
        # @type Symbol: String
        # @param CompleteNotify: <p>改密完成通知。0：不通知<br>  1：通知</p>
        # @type CompleteNotify: Integer
        # @param NotifyEmails: <p>通知邮箱</p>
        # @type NotifyEmails: Array
        # @param FilePassword: <p>加密压缩文件密码</p>
        # @type FilePassword: String
        # @param DepartmentId: <p>所属部门id。“1.2.3”</p>
        # @type DepartmentId: String
        # @param Type: <p>任务类型  4-手工执行  5-周期自动执行</p>
        # @type Type: Integer
        # @param Period: <p>执行周期，单位天（大于等于 1，小于等于 365）</p>
        # @type Period: Integer
        # @param FirstTime: <p>周期任务首次执行时间</p>
        # @type FirstTime: String
        # @param Category: <p>改密任务类别</p><p>枚举值：</p><ul><li>0： Linux 类型改密任务</li><li>1： Windows 类型改密任务</li></ul><p>默认值：0</p>
        # @type Category: Integer
        # @param Protocol: <p>改密任务协议类型</p><p>枚举值：</p><ul><li>0： 未定义，Linux改密任务类型默认值</li><li>1： Windows OpenSSH 协议</li></ul><p>默认值：0</p>
        # @type Protocol: Integer
        # @param Port: <p>改密协议端口号. Linux 改密类型协议端口号需设置为0</p><p>取值范围：[0, 65535]</p><p>默认值：0</p>
        # @type Port: Integer

        attr_accessor :TaskName, :DeviceIdSet, :AccountSet, :ChangeMethod, :AuthGenerationStrategy, :RunAccount, :Password, :PasswordLength, :SmallLetter, :BigLetter, :Digit, :Symbol, :CompleteNotify, :NotifyEmails, :FilePassword, :DepartmentId, :Type, :Period, :FirstTime, :Category, :Protocol, :Port

        def initialize(taskname=nil, deviceidset=nil, accountset=nil, changemethod=nil, authgenerationstrategy=nil, runaccount=nil, password=nil, passwordlength=nil, smallletter=nil, bigletter=nil, digit=nil, symbol=nil, completenotify=nil, notifyemails=nil, filepassword=nil, departmentid=nil, type=nil, period=nil, firsttime=nil, category=nil, protocol=nil, port=nil)
          @TaskName = taskname
          @DeviceIdSet = deviceidset
          @AccountSet = accountset
          @ChangeMethod = changemethod
          @AuthGenerationStrategy = authgenerationstrategy
          @RunAccount = runaccount
          @Password = password
          @PasswordLength = passwordlength
          @SmallLetter = smallletter
          @BigLetter = bigletter
          @Digit = digit
          @Symbol = symbol
          @CompleteNotify = completenotify
          @NotifyEmails = notifyemails
          @FilePassword = filepassword
          @DepartmentId = departmentid
          @Type = type
          @Period = period
          @FirstTime = firsttime
          @Category = category
          @Protocol = protocol
          @Port = port
        end

        def deserialize(params)
          @TaskName = params['TaskName']
          @DeviceIdSet = params['DeviceIdSet']
          @AccountSet = params['AccountSet']
          @ChangeMethod = params['ChangeMethod']
          @AuthGenerationStrategy = params['AuthGenerationStrategy']
          @RunAccount = params['RunAccount']
          @Password = params['Password']
          @PasswordLength = params['PasswordLength']
          @SmallLetter = params['SmallLetter']
          @BigLetter = params['BigLetter']
          @Digit = params['Digit']
          @Symbol = params['Symbol']
          @CompleteNotify = params['CompleteNotify']
          @NotifyEmails = params['NotifyEmails']
          @FilePassword = params['FilePassword']
          @DepartmentId = params['DepartmentId']
          @Type = params['Type']
          @Period = params['Period']
          @FirstTime = params['FirstTime']
          @Category = params['Category']
          @Protocol = params['Protocol']
          @Port = params['Port']
        end
      end

      # CreateChangePwdTask返回参数结构体
      class CreateChangePwdTaskResponse < TencentCloud::Common::AbstractModel
        # @param OperationId: <p>任务id</p>
        # @type OperationId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OperationId, :RequestId

        def initialize(operationid=nil, requestid=nil)
          @OperationId = operationid
          @RequestId = requestid
        end

        def deserialize(params)
          @OperationId = params['OperationId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCmdTemplate请求参数结构体
      class CreateCmdTemplateRequest < TencentCloud::Common::AbstractModel
        # @param Name: 模板名，最大长度32字符，不能包含空白字符
        # @type Name: String
        # @param CmdList: 命令列表，\n分隔，最大长度32768字节
        # @type CmdList: String
        # @param Encoding: 标识CmdList字段前端是否为base64加密传值.0:表示非base64加密1:表示是base64加密
        # @type Encoding: Integer

        attr_accessor :Name, :CmdList, :Encoding

        def initialize(name=nil, cmdlist=nil, encoding=nil)
          @Name = name
          @CmdList = cmdlist
          @Encoding = encoding
        end

        def deserialize(params)
          @Name = params['Name']
          @CmdList = params['CmdList']
          @Encoding = params['Encoding']
        end
      end

      # CreateCmdTemplate返回参数结构体
      class CreateCmdTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Id: 新建成功后返回的记录ID
        # @type Id: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateDeviceAccount请求参数结构体
      class CreateDeviceAccountRequest < TencentCloud::Common::AbstractModel
        # @param DeviceId: 主机记录ID
        # @type DeviceId: Integer
        # @param Account: 账号名
        # @type Account: String

        attr_accessor :DeviceId, :Account

        def initialize(deviceid=nil, account=nil)
          @DeviceId = deviceid
          @Account = account
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Account = params['Account']
        end
      end

      # CreateDeviceAccount返回参数结构体
      class CreateDeviceAccountResponse < TencentCloud::Common::AbstractModel
        # @param Id: 新建成功后返回的记录ID
        # @type Id: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateDeviceGroup请求参数结构体
      class CreateDeviceGroupRequest < TencentCloud::Common::AbstractModel
        # @param Name: 资产组名，最大长度32字符
        # @type Name: String
        # @param DepartmentId: 资产组所属部门ID，如：1.2.3
        # @type DepartmentId: String

        attr_accessor :Name, :DepartmentId

        def initialize(name=nil, departmentid=nil)
          @Name = name
          @DepartmentId = departmentid
        end

        def deserialize(params)
          @Name = params['Name']
          @DepartmentId = params['DepartmentId']
        end
      end

      # CreateDeviceGroup返回参数结构体
      class CreateDeviceGroupResponse < TencentCloud::Common::AbstractModel
        # @param Id: 新建成功的资产组ID
        # @type Id: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateOperationTask请求参数结构体
      class CreateOperationTaskRequest < TencentCloud::Common::AbstractModel
        # @param Name: 运维任务名称
        # @type Name: String
        # @param Type: 运维任务类型,1 - 手工执行, 2 - 周期性自动执行
        # @type Type: Integer
        # @param Account: 执行账号
        # @type Account: String
        # @param Timeout: 超时时间,单位秒
        # @type Timeout: Integer
        # @param Script: 执行脚本内容
        # @type Script: String
        # @param DeviceIdSet: 执行主机集合，满足条件以下三个条件：1. 资产绑定可用的专业版或国密版堡垒机服务；2、资产类型为linux资产；3、用户具有资产权限，且资产添加了指定执行账号
        # @type DeviceIdSet: Array
        # @param Period: 执行间隔，单位天. 手工执行时无需传入
        # @type Period: Integer
        # @param FirstTime: 首次执行日期 默认1970-01-01T08:00:01+08:00,手工执行时无需传入
        # @type FirstTime: String
        # @param Encoding: Script参数是否需要进行base64编码后传递，1-需要进行base64编码后传递，非1值-不需要进行base64编码后传递
        # @type Encoding: Integer

        attr_accessor :Name, :Type, :Account, :Timeout, :Script, :DeviceIdSet, :Period, :FirstTime, :Encoding

        def initialize(name=nil, type=nil, account=nil, timeout=nil, script=nil, deviceidset=nil, period=nil, firsttime=nil, encoding=nil)
          @Name = name
          @Type = type
          @Account = account
          @Timeout = timeout
          @Script = script
          @DeviceIdSet = deviceidset
          @Period = period
          @FirstTime = firsttime
          @Encoding = encoding
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Account = params['Account']
          @Timeout = params['Timeout']
          @Script = params['Script']
          @DeviceIdSet = params['DeviceIdSet']
          @Period = params['Period']
          @FirstTime = params['FirstTime']
          @Encoding = params['Encoding']
        end
      end

      # CreateOperationTask返回参数结构体
      class CreateOperationTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 运维任务ID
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

      # CreateResource请求参数结构体
      class CreateResourceRequest < TencentCloud::Common::AbstractModel
        # @param DeployRegion: <p>部署region</p>
        # @type DeployRegion: String
        # @param VpcId: <p>部署堡垒机的VpcId</p>
        # @type VpcId: String
        # @param SubnetId: <p>部署堡垒机的SubnetId</p>
        # @type SubnetId: String
        # @param ResourceEdition: <p>资源类型</p><p>枚举值：</p><ul><li>free： 免费版</li><li>standard： 标准版</li><li>pro： 专业版</li><li>gm： 国密版</li></ul>
        # @type ResourceEdition: String
        # @param ResourceNode: <p>资源节点数</p>
        # @type ResourceNode: Integer
        # @param TimeUnit: <p>计费周期</p>
        # @type TimeUnit: String
        # @param TimeSpan: <p>计费时长</p>
        # @type TimeSpan: Integer
        # @param PayMode: <p>计费模式 1预付费</p>
        # @type PayMode: Integer
        # @param AutoRenewFlag: <p>自动续费</p>
        # @type AutoRenewFlag: Integer
        # @param IOAResource: <p>零信任堡垒机功能包</p><p>枚举值：</p><ul><li>0： 不开通</li><li>1： 付费版（含 20 用户 / 10Mbps 带宽）</li></ul>
        # @type IOAResource: Integer
        # @param PackageIOAUserCount: <p>零信任用户扩展包，1 个 = 20 用户</p><p>取值范围：[0, 999]</p>
        # @type PackageIOAUserCount: Integer
        # @param PackageIOABandwidth: <p>零信任带宽扩展包，1 个 = 4Mbps</p><p>取值范围：[0, 509]</p>
        # @type PackageIOABandwidth: Integer
        # @param DeployZone: <p>部署zone</p>
        # @type DeployZone: String
        # @param Trial: <p>0非试用版，1试用版</p>
        # @type Trial: Integer
        # @param ShareClb: <p>是否共享clb</p><p>枚举值：</p><ul><li>0： 不共享</li><li>1： 共享</li></ul><p>默认值：0</p><p>公有云传0</p>
        # @type ShareClb: Integer

        attr_accessor :DeployRegion, :VpcId, :SubnetId, :ResourceEdition, :ResourceNode, :TimeUnit, :TimeSpan, :PayMode, :AutoRenewFlag, :IOAResource, :PackageIOAUserCount, :PackageIOABandwidth, :DeployZone, :Trial, :ShareClb

        def initialize(deployregion=nil, vpcid=nil, subnetid=nil, resourceedition=nil, resourcenode=nil, timeunit=nil, timespan=nil, paymode=nil, autorenewflag=nil, ioaresource=nil, packageioausercount=nil, packageioabandwidth=nil, deployzone=nil, trial=nil, shareclb=nil)
          @DeployRegion = deployregion
          @VpcId = vpcid
          @SubnetId = subnetid
          @ResourceEdition = resourceedition
          @ResourceNode = resourcenode
          @TimeUnit = timeunit
          @TimeSpan = timespan
          @PayMode = paymode
          @AutoRenewFlag = autorenewflag
          @IOAResource = ioaresource
          @PackageIOAUserCount = packageioausercount
          @PackageIOABandwidth = packageioabandwidth
          @DeployZone = deployzone
          @Trial = trial
          @ShareClb = shareclb
        end

        def deserialize(params)
          @DeployRegion = params['DeployRegion']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @ResourceEdition = params['ResourceEdition']
          @ResourceNode = params['ResourceNode']
          @TimeUnit = params['TimeUnit']
          @TimeSpan = params['TimeSpan']
          @PayMode = params['PayMode']
          @AutoRenewFlag = params['AutoRenewFlag']
          @IOAResource = params['IOAResource']
          @PackageIOAUserCount = params['PackageIOAUserCount']
          @PackageIOABandwidth = params['PackageIOABandwidth']
          @DeployZone = params['DeployZone']
          @Trial = params['Trial']
          @ShareClb = params['ShareClb']
        end
      end

      # CreateResource返回参数结构体
      class CreateResourceResponse < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>实例Id</p>
        # @type ResourceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceId, :RequestId

        def initialize(resourceid=nil, requestid=nil)
          @ResourceId = resourceid
          @RequestId = requestid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @RequestId = params['RequestId']
        end
      end

      # CreateSyncUserTask请求参数结构体
      class CreateSyncUserTaskRequest < TencentCloud::Common::AbstractModel
        # @param UserKind: 同步用户类型, 1-同步ioa用户
        # @type UserKind: Integer

        attr_accessor :UserKind

        def initialize(userkind=nil)
          @UserKind = userkind
        end

        def deserialize(params)
          @UserKind = params['UserKind']
        end
      end

      # CreateSyncUserTask返回参数结构体
      class CreateSyncUserTaskResponse < TencentCloud::Common::AbstractModel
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

      # CreateUserDirectory请求参数结构体
      class CreateUserDirectoryRequest < TencentCloud::Common::AbstractModel
        # @param DirId: <p>目录id</p>
        # @type DirId: Integer
        # @param DirName: <p>目录名称</p>
        # @type DirName: String
        # @param UserOrgSet: <p>ioa分组信息</p>
        # @type UserOrgSet: Array
        # @param Source: <p>ioa关联用户源类型</p>
        # @type Source: Integer
        # @param SourceName: <p>ioa关联用户源名称</p>
        # @type SourceName: String
        # @param UserCount: <p>目录包含用户数</p>
        # @type UserCount: Integer
        # @param AutoSync: <p>是否开启自动同步</p>
        # @type AutoSync: Boolean
        # @param SyncCron: <p>同步周期（5段式 crontab 表达式）</p>
        # @type SyncCron: String

        attr_accessor :DirId, :DirName, :UserOrgSet, :Source, :SourceName, :UserCount, :AutoSync, :SyncCron

        def initialize(dirid=nil, dirname=nil, userorgset=nil, source=nil, sourcename=nil, usercount=nil, autosync=nil, synccron=nil)
          @DirId = dirid
          @DirName = dirname
          @UserOrgSet = userorgset
          @Source = source
          @SourceName = sourcename
          @UserCount = usercount
          @AutoSync = autosync
          @SyncCron = synccron
        end

        def deserialize(params)
          @DirId = params['DirId']
          @DirName = params['DirName']
          unless params['UserOrgSet'].nil?
            @UserOrgSet = []
            params['UserOrgSet'].each do |i|
              userorg_tmp = UserOrg.new
              userorg_tmp.deserialize(i)
              @UserOrgSet << userorg_tmp
            end
          end
          @Source = params['Source']
          @SourceName = params['SourceName']
          @UserCount = params['UserCount']
          @AutoSync = params['AutoSync']
          @SyncCron = params['SyncCron']
        end
      end

      # CreateUserDirectory返回参数结构体
      class CreateUserDirectoryResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>目录Id</p>
        # @type Id: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateUserGroup请求参数结构体
      class CreateUserGroupRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>用户组名，最大长度32字符</p>
        # @type Name: String
        # @param DepartmentId: <p>用户组所属部门的ID，如：1.2.3</p><p>若未开启部门管理，不用设置该字段。来源：API接口 DescribeDepartments 结果返回的部门ID</p>
        # @type DepartmentId: String

        attr_accessor :Name, :DepartmentId

        def initialize(name=nil, departmentid=nil)
          @Name = name
          @DepartmentId = departmentid
        end

        def deserialize(params)
          @Name = params['Name']
          @DepartmentId = params['DepartmentId']
        end
      end

      # CreateUserGroup返回参数结构体
      class CreateUserGroupResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>新建成功的用户组ID</p>
        # @type Id: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateUser请求参数结构体
      class CreateUserRequest < TencentCloud::Common::AbstractModel
        # @param UserName: <p>用户名, 3-20个字符, 必须以英文字母开头，且不能包含字母、数字、.、_、-以外的字符</p>
        # @type UserName: String
        # @param RealName: <p>用户姓名，最大长度20个字符，不能包含空白字符</p>
        # @type RealName: String
        # @param Phone: <p>按照&quot;国家地区代码|手机号&quot;的格式输入，如: &quot;+86|xxxxxxxx&quot;。手机号和邮箱参数至少传一项</p>
        # @type Phone: String
        # @param Email: <p>电子邮件。手机号和邮箱参数至少传一项</p>
        # @type Email: String
        # @param ValidateFrom: <p>用户生效时间，如:&quot;2021-09-22T00:00:00+00:00&quot;<br>生效、失效时间不填则用户长期有效</p>
        # @type ValidateFrom: String
        # @param ValidateTo: <p>用户失效时间，如:&quot;2021-09-23T00:00:00+00:00&quot;<br>生效、失效时间不填则用户长期有效</p>
        # @type ValidateTo: String
        # @param GroupIdSet: <p>所属用户组ID集合</p>
        # @type GroupIdSet: Array
        # @param AuthType: <p>认证方式，0 - 本地， 1 - LDAP， 2 - OAuth 不传则默认为0</p>
        # @type AuthType: Integer
        # @param ValidateTime: <p>访问时间段限制， 由0、1组成的字符串，长度168(7 × 24)，代表该用户在一周中允许访问的时间段。字符串中第N个字符代表在一周中的第N个小时， 0 - 代表不允许访问，1 - 代表允许访问</p>
        # @type ValidateTime: String
        # @param DepartmentId: <p>所属部门ID，如：“1.2.3”</p>
        # @type DepartmentId: String

        attr_accessor :UserName, :RealName, :Phone, :Email, :ValidateFrom, :ValidateTo, :GroupIdSet, :AuthType, :ValidateTime, :DepartmentId

        def initialize(username=nil, realname=nil, phone=nil, email=nil, validatefrom=nil, validateto=nil, groupidset=nil, authtype=nil, validatetime=nil, departmentid=nil)
          @UserName = username
          @RealName = realname
          @Phone = phone
          @Email = email
          @ValidateFrom = validatefrom
          @ValidateTo = validateto
          @GroupIdSet = groupidset
          @AuthType = authtype
          @ValidateTime = validatetime
          @DepartmentId = departmentid
        end

        def deserialize(params)
          @UserName = params['UserName']
          @RealName = params['RealName']
          @Phone = params['Phone']
          @Email = params['Email']
          @ValidateFrom = params['ValidateFrom']
          @ValidateTo = params['ValidateTo']
          @GroupIdSet = params['GroupIdSet']
          @AuthType = params['AuthType']
          @ValidateTime = params['ValidateTime']
          @DepartmentId = params['DepartmentId']
        end
      end

      # CreateUser返回参数结构体
      class CreateUserResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>新建用户的ID</p>
        # @type Id: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # DeleteAccessWhiteListRules请求参数结构体
      class DeleteAccessWhiteListRulesRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 待删除的ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteAccessWhiteListRules返回参数结构体
      class DeleteAccessWhiteListRulesResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAcls请求参数结构体
      class DeleteAclsRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 待删除的权限ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteAcls返回参数结构体
      class DeleteAclsResponse < TencentCloud::Common::AbstractModel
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

      # DeleteChangePwdTask请求参数结构体
      class DeleteChangePwdTaskRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 改密任务id列表
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteChangePwdTask返回参数结构体
      class DeleteChangePwdTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCmdTemplates请求参数结构体
      class DeleteCmdTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 待删除的ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteCmdTemplates返回参数结构体
      class DeleteCmdTemplatesResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDeviceAccounts请求参数结构体
      class DeleteDeviceAccountsRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 待删除的ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteDeviceAccounts返回参数结构体
      class DeleteDeviceAccountsResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDeviceGroupMembers请求参数结构体
      class DeleteDeviceGroupMembersRequest < TencentCloud::Common::AbstractModel
        # @param Id: 资产组ID
        # @type Id: Integer
        # @param MemberIdSet: 需要删除的资产ID集合
        # @type MemberIdSet: Array

        attr_accessor :Id, :MemberIdSet

        def initialize(id=nil, memberidset=nil)
          @Id = id
          @MemberIdSet = memberidset
        end

        def deserialize(params)
          @Id = params['Id']
          @MemberIdSet = params['MemberIdSet']
        end
      end

      # DeleteDeviceGroupMembers返回参数结构体
      class DeleteDeviceGroupMembersResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDeviceGroups请求参数结构体
      class DeleteDeviceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 待删除的资产组ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteDeviceGroups返回参数结构体
      class DeleteDeviceGroupsResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDevices请求参数结构体
      class DeleteDevicesRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 待删除的ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteDevices返回参数结构体
      class DeleteDevicesResponse < TencentCloud::Common::AbstractModel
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

      # DeleteOperationTasks请求参数结构体
      class DeleteOperationTasksRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 运维任务ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteOperationTasks返回参数结构体
      class DeleteOperationTasksResponse < TencentCloud::Common::AbstractModel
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

      # DeleteUserDirectory请求参数结构体
      class DeleteUserDirectoryRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 目录id集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteUserDirectory返回参数结构体
      class DeleteUserDirectoryResponse < TencentCloud::Common::AbstractModel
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

      # DeleteUserGroupMembers请求参数结构体
      class DeleteUserGroupMembersRequest < TencentCloud::Common::AbstractModel
        # @param Id: 用户组ID
        # @type Id: Integer
        # @param MemberIdSet: 需删除的成员用户ID集合
        # @type MemberIdSet: Array

        attr_accessor :Id, :MemberIdSet

        def initialize(id=nil, memberidset=nil)
          @Id = id
          @MemberIdSet = memberidset
        end

        def deserialize(params)
          @Id = params['Id']
          @MemberIdSet = params['MemberIdSet']
        end
      end

      # DeleteUserGroupMembers返回参数结构体
      class DeleteUserGroupMembersResponse < TencentCloud::Common::AbstractModel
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

      # DeleteUserGroups请求参数结构体
      class DeleteUserGroupsRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 待删除的用户组ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteUserGroups返回参数结构体
      class DeleteUserGroupsResponse < TencentCloud::Common::AbstractModel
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

      # DeleteUsers请求参数结构体
      class DeleteUsersRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 待删除的用户ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # DeleteUsers返回参数结构体
      class DeleteUsersResponse < TencentCloud::Common::AbstractModel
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

      # 部门信息
      class Department < TencentCloud::Common::AbstractModel
        # @param Id: <p>部门ID</p>
        # @type Id: String
        # @param Name: <p>部门名称，1 - 256个字符</p>
        # @type Name: String
        # @param Managers: <p>部门管理员账号ID</p>
        # @type Managers: Array
        # @param ManagerUsers: <p>管理员用户</p>
        # @type ManagerUsers: Array

        attr_accessor :Id, :Name, :Managers, :ManagerUsers

        def initialize(id=nil, name=nil, managers=nil, managerusers=nil)
          @Id = id
          @Name = name
          @Managers = managers
          @ManagerUsers = managerusers
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Managers = params['Managers']
          unless params['ManagerUsers'].nil?
            @ManagerUsers = []
            params['ManagerUsers'].each do |i|
              departmentmanageruser_tmp = DepartmentManagerUser.new
              departmentmanageruser_tmp.deserialize(i)
              @ManagerUsers << departmentmanageruser_tmp
            end
          end
        end
      end

      # 部门管理员信息
      class DepartmentManagerUser < TencentCloud::Common::AbstractModel
        # @param ManagerId: 管理员Id
        # @type ManagerId: String
        # @param ManagerName: 管理员姓名
        # @type ManagerName: String

        attr_accessor :ManagerId, :ManagerName

        def initialize(managerid=nil, managername=nil)
          @ManagerId = managerid
          @ManagerName = managername
        end

        def deserialize(params)
          @ManagerId = params['ManagerId']
          @ManagerName = params['ManagerName']
        end
      end

      # 部门列表
      class Departments < TencentCloud::Common::AbstractModel
        # @param DepartmentSet: 部门列表
        # @type DepartmentSet: Array
        # @param Enabled: 是否开启了部门管理 true - 已开启, false - 未开启
        # @type Enabled: Boolean
        # @param RootManager: 当前操作UIN是否是根部门管理员
        # @type RootManager: Boolean

        attr_accessor :DepartmentSet, :Enabled, :RootManager

        def initialize(departmentset=nil, enabled=nil, rootmanager=nil)
          @DepartmentSet = departmentset
          @Enabled = enabled
          @RootManager = rootmanager
        end

        def deserialize(params)
          unless params['DepartmentSet'].nil?
            @DepartmentSet = []
            params['DepartmentSet'].each do |i|
              department_tmp = Department.new
              department_tmp.deserialize(i)
              @DepartmentSet << department_tmp
            end
          end
          @Enabled = params['Enabled']
          @RootManager = params['RootManager']
        end
      end

      # DeployResource请求参数结构体
      class DeployResourceRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>需要开通服务的资源ID</p>
        # @type ResourceId: String
        # @param ApCode: <p>需要开通服务的地域</p>
        # @type ApCode: String
        # @param Zone: <p>子网所在可用区</p>
        # @type Zone: String
        # @param VpcId: <p>需要开通服务的VPC</p>
        # @type VpcId: String
        # @param SubnetId: <p>需要开通服务的子网ID，此字段即将废除，请填写DeploySubnets包含的子网</p>
        # @type SubnetId: String
        # @param CidrBlock: <p>需要开通服务的子网网段，此字段即将废除，请填写DeploySubnets包含的子网</p>
        # @type CidrBlock: String
        # @param VpcName: <p>需要开通服务的VPC名称</p>
        # @type VpcName: String
        # @param VpcCidrBlock: <p>需要开通服务的VPC对应的网段</p>
        # @type VpcCidrBlock: String
        # @param SubnetName: <p>需要开通服务的子网名称，此字段即将废除，请填写DeploySubnets包含的子网</p>
        # @type SubnetName: String
        # @param CdcClusterId: <p>需要开通实例所属的CDC集群ID</p>
        # @type CdcClusterId: String
        # @param ShareClbId: <p>开通堡垒机指定共享的clbId</p>
        # @type ShareClbId: String
        # @param WebAccess: <p>0-关闭web访问堡垒机，1-开启web访问堡垒机</p>
        # @type WebAccess: Integer
        # @param ClientAccess: <p>0-关闭客户端访问堡垒机，1-开启客户端访问堡垒机</p>
        # @type ClientAccess: Integer
        # @param IntranetAccess: <p>0-关闭内网访问堡垒机，1-开启内网访问堡垒机</p>
        # @type IntranetAccess: Integer
        # @param ExternalAccess: <p>0-关闭公网访问堡垒机，1-开启公网访问堡垒机</p>
        # @type ExternalAccess: Integer
        # @param DeploySubnets: <p>开通堡垒机的子网信息，最多支持2个子网</p>
        # @type DeploySubnets: Array
        # @param IntranetVpcId: <p>开通内网访问的VPC ID</p>
        # @type IntranetVpcId: String
        # @param IntranetVpcCidrBlock: <p>开通内网访问的VPC 网段</p>
        # @type IntranetVpcCidrBlock: String
        # @param IntranetVpcName: <p>开通内网访问的VPC名称</p>
        # @type IntranetVpcName: String
        # @param IntranetSubnets: <p>开通内网访问的子网信息，最多支持2个子网</p>
        # @type IntranetSubnets: Array

        attr_accessor :ResourceId, :ApCode, :Zone, :VpcId, :SubnetId, :CidrBlock, :VpcName, :VpcCidrBlock, :SubnetName, :CdcClusterId, :ShareClbId, :WebAccess, :ClientAccess, :IntranetAccess, :ExternalAccess, :DeploySubnets, :IntranetVpcId, :IntranetVpcCidrBlock, :IntranetVpcName, :IntranetSubnets

        def initialize(resourceid=nil, apcode=nil, zone=nil, vpcid=nil, subnetid=nil, cidrblock=nil, vpcname=nil, vpccidrblock=nil, subnetname=nil, cdcclusterid=nil, shareclbid=nil, webaccess=nil, clientaccess=nil, intranetaccess=nil, externalaccess=nil, deploysubnets=nil, intranetvpcid=nil, intranetvpccidrblock=nil, intranetvpcname=nil, intranetsubnets=nil)
          @ResourceId = resourceid
          @ApCode = apcode
          @Zone = zone
          @VpcId = vpcid
          @SubnetId = subnetid
          @CidrBlock = cidrblock
          @VpcName = vpcname
          @VpcCidrBlock = vpccidrblock
          @SubnetName = subnetname
          @CdcClusterId = cdcclusterid
          @ShareClbId = shareclbid
          @WebAccess = webaccess
          @ClientAccess = clientaccess
          @IntranetAccess = intranetaccess
          @ExternalAccess = externalaccess
          @DeploySubnets = deploysubnets
          @IntranetVpcId = intranetvpcid
          @IntranetVpcCidrBlock = intranetvpccidrblock
          @IntranetVpcName = intranetvpcname
          @IntranetSubnets = intranetsubnets
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @ApCode = params['ApCode']
          @Zone = params['Zone']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @CidrBlock = params['CidrBlock']
          @VpcName = params['VpcName']
          @VpcCidrBlock = params['VpcCidrBlock']
          @SubnetName = params['SubnetName']
          @CdcClusterId = params['CdcClusterId']
          @ShareClbId = params['ShareClbId']
          @WebAccess = params['WebAccess']
          @ClientAccess = params['ClientAccess']
          @IntranetAccess = params['IntranetAccess']
          @ExternalAccess = params['ExternalAccess']
          unless params['DeploySubnets'].nil?
            @DeploySubnets = []
            params['DeploySubnets'].each do |i|
              paraminitresourcesubnet_tmp = ParamInitResourceSubnet.new
              paraminitresourcesubnet_tmp.deserialize(i)
              @DeploySubnets << paraminitresourcesubnet_tmp
            end
          end
          @IntranetVpcId = params['IntranetVpcId']
          @IntranetVpcCidrBlock = params['IntranetVpcCidrBlock']
          @IntranetVpcName = params['IntranetVpcName']
          unless params['IntranetSubnets'].nil?
            @IntranetSubnets = []
            params['IntranetSubnets'].each do |i|
              paraminitresourcesubnet_tmp = ParamInitResourceSubnet.new
              paraminitresourcesubnet_tmp.deserialize(i)
              @IntranetSubnets << paraminitresourcesubnet_tmp
            end
          end
        end
      end

      # DeployResource返回参数结构体
      class DeployResourceResponse < TencentCloud::Common::AbstractModel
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

      # DescribeAccessWhiteListRules请求参数结构体
      class DescribeAccessWhiteListRulesRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 用户ID集合，非必需，如果使用IdSet参数则忽略Name参数
        # @type IdSet: Array
        # @param Name: 来源IP或网段，模糊查询，最大长度64字符
        # @type Name: String
        # @param Offset: 分页偏移位置，默认0
        # @type Offset: Integer
        # @param Limit: 每页条目数量，默认20
        # @type Limit: Integer

        attr_accessor :IdSet, :Name, :Offset, :Limit

        def initialize(idset=nil, name=nil, offset=nil, limit=nil)
          @IdSet = idset
          @Name = name
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @IdSet = params['IdSet']
          @Name = params['Name']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAccessWhiteListRules返回参数结构体
      class DescribeAccessWhiteListRulesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 记录总数
        # @type TotalCount: Integer
        # @param AccessWhiteListRuleSet: 访问白名单规则列表
        # @type AccessWhiteListRuleSet: Array
        # @param AllowAny: 是否放开全部来源IP，如果为true，TotalCount为0，AccessWhiteListRuleSet为空
        # @type AllowAny: Boolean
        # @param AllowAuto: 是否开启自动添加来源IP, 如果为true, 在开启访问白名单的情况下将自动添加来源IP
        # @type AllowAuto: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :AccessWhiteListRuleSet, :AllowAny, :AllowAuto, :RequestId

        def initialize(totalcount=nil, accesswhitelistruleset=nil, allowany=nil, allowauto=nil, requestid=nil)
          @TotalCount = totalcount
          @AccessWhiteListRuleSet = accesswhitelistruleset
          @AllowAny = allowany
          @AllowAuto = allowauto
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['AccessWhiteListRuleSet'].nil?
            @AccessWhiteListRuleSet = []
            params['AccessWhiteListRuleSet'].each do |i|
              accesswhitelistrule_tmp = AccessWhiteListRule.new
              accesswhitelistrule_tmp.deserialize(i)
              @AccessWhiteListRuleSet << accesswhitelistrule_tmp
            end
          end
          @AllowAny = params['AllowAny']
          @AllowAuto = params['AllowAuto']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAccountGroups请求参数结构体
      class DescribeAccountGroupsRequest < TencentCloud::Common::AbstractModel
        # @param DeepIn: 是否递归查询，0为不递归，1为递归
        # @type DeepIn: Integer
        # @param ParentId: 父账号组ID, 默认0,查询根账号组下所有分组
        # @type ParentId: Integer
        # @param GroupName: 账号组名称，模糊查询
        # @type GroupName: String
        # @param PageSize: 分页查询，每页条数
        # @type PageSize: Integer
        # @param PageNum: 获取第几页的数据
        # @type PageNum: Integer

        attr_accessor :DeepIn, :ParentId, :GroupName, :PageSize, :PageNum

        def initialize(deepin=nil, parentid=nil, groupname=nil, pagesize=nil, pagenum=nil)
          @DeepIn = deepin
          @ParentId = parentid
          @GroupName = groupname
          @PageSize = pagesize
          @PageNum = pagenum
        end

        def deserialize(params)
          @DeepIn = params['DeepIn']
          @ParentId = params['ParentId']
          @GroupName = params['GroupName']
          @PageSize = params['PageSize']
          @PageNum = params['PageNum']
        end
      end

      # DescribeAccountGroups返回参数结构体
      class DescribeAccountGroupsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 账号组总数
        # @type TotalCount: Integer
        # @param AccountGroupSet: 账号组信息
        # @type AccountGroupSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :AccountGroupSet, :RequestId

        def initialize(totalcount=nil, accountgroupset=nil, requestid=nil)
          @TotalCount = totalcount
          @AccountGroupSet = accountgroupset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['AccountGroupSet'].nil?
            @AccountGroupSet = []
            params['AccountGroupSet'].each do |i|
              accountgroup_tmp = AccountGroup.new
              accountgroup_tmp.deserialize(i)
              @AccountGroupSet << accountgroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAcls请求参数结构体
      class DescribeAclsRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: <p>访问权限ID集合</p>
        # @type IdSet: Array
        # @param Name: <p>访问权限名称，模糊查询，最长64字符</p>
        # @type Name: String
        # @param Offset: <p>分页偏移位置，默认值为0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页条目数量，默认20，最大500</p>
        # @type Limit: Integer
        # @param Exact: <p>是否根据Name进行精确查询，默认值false</p>
        # @type Exact: Boolean
        # @param AuthorizedUserIdSet: <p>有访问权限的用户ID集合</p>
        # @type AuthorizedUserIdSet: Array
        # @param AuthorizedDeviceIdSet: <p>有访问权限的资产ID集合</p>
        # @type AuthorizedDeviceIdSet: Array
        # @param AuthorizedAppAssetIdSet: <p>有访问权限的应用资产ID集合</p>
        # @type AuthorizedAppAssetIdSet: Array
        # @param Status: <p>访问权限状态</p><p>枚举值：</p><ul><li>0： 所有状态</li><li>1： 已生效</li><li>2： 未生效</li><li>3： 已过期</li></ul><p>默认值：0</p>
        # @type Status: Integer
        # @param StatusSet: <p>访问权限状态，1 - 已生效，2 - 未生效，3 - 已过期</p>
        # @type StatusSet: Array
        # @param DepartmentId: <p>部门ID，用于过滤属于某个部门的访问权限</p>
        # @type DepartmentId: String
        # @param ExactAccount: <p>是否根据AuthorizedDeviceIdSet,对资产账号进行精确匹配，默认false, 设置true时，确保AuthorizedDeviceIdSet只有一个元素</p>
        # @type ExactAccount: Boolean
        # @param Filters: <p>过滤数组</p>
        # @type Filters: Array

        attr_accessor :IdSet, :Name, :Offset, :Limit, :Exact, :AuthorizedUserIdSet, :AuthorizedDeviceIdSet, :AuthorizedAppAssetIdSet, :Status, :StatusSet, :DepartmentId, :ExactAccount, :Filters

        def initialize(idset=nil, name=nil, offset=nil, limit=nil, exact=nil, authorizeduseridset=nil, authorizeddeviceidset=nil, authorizedappassetidset=nil, status=nil, statusset=nil, departmentid=nil, exactaccount=nil, filters=nil)
          @IdSet = idset
          @Name = name
          @Offset = offset
          @Limit = limit
          @Exact = exact
          @AuthorizedUserIdSet = authorizeduseridset
          @AuthorizedDeviceIdSet = authorizeddeviceidset
          @AuthorizedAppAssetIdSet = authorizedappassetidset
          @Status = status
          @StatusSet = statusset
          @DepartmentId = departmentid
          @ExactAccount = exactaccount
          @Filters = filters
        end

        def deserialize(params)
          @IdSet = params['IdSet']
          @Name = params['Name']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Exact = params['Exact']
          @AuthorizedUserIdSet = params['AuthorizedUserIdSet']
          @AuthorizedDeviceIdSet = params['AuthorizedDeviceIdSet']
          @AuthorizedAppAssetIdSet = params['AuthorizedAppAssetIdSet']
          @Status = params['Status']
          @StatusSet = params['StatusSet']
          @DepartmentId = params['DepartmentId']
          @ExactAccount = params['ExactAccount']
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

      # DescribeAcls返回参数结构体
      class DescribeAclsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>访问权限总数</p>
        # @type TotalCount: Integer
        # @param AclSet: <p>访问权限列表</p>
        # @type AclSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :AclSet, :RequestId

        def initialize(totalcount=nil, aclset=nil, requestid=nil)
          @TotalCount = totalcount
          @AclSet = aclset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['AclSet'].nil?
            @AclSet = []
            params['AclSet'].each do |i|
              acl_tmp = Acl.new
              acl_tmp.deserialize(i)
              @AclSet << acl_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAssetSyncFlag请求参数结构体
      class DescribeAssetSyncFlagRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeAssetSyncFlag返回参数结构体
      class DescribeAssetSyncFlagResponse < TencentCloud::Common::AbstractModel
        # @param AssetSyncFlags: 资产同步标志
        # @type AssetSyncFlags: :class:`Tencentcloud::Bh.v20230418.models.AssetSyncFlags`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AssetSyncFlags, :RequestId

        def initialize(assetsyncflags=nil, requestid=nil)
          @AssetSyncFlags = assetsyncflags
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AssetSyncFlags'].nil?
            @AssetSyncFlags = AssetSyncFlags.new
            @AssetSyncFlags.deserialize(params['AssetSyncFlags'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAssetSyncStatus请求参数结构体
      class DescribeAssetSyncStatusRequest < TencentCloud::Common::AbstractModel
        # @param Category: 查询的资产同步类型。1 -主机资产， 2 - 数据库资产
        # @type Category: Integer

        attr_accessor :Category

        def initialize(category=nil)
          @Category = category
        end

        def deserialize(params)
          @Category = params['Category']
        end
      end

      # DescribeAssetSyncStatus返回参数结构体
      class DescribeAssetSyncStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: 资产同步结果
        # @type Status: :class:`Tencentcloud::Bh.v20230418.models.AssetSyncStatus`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Status'].nil?
            @Status = AssetSyncStatus.new
            @Status.deserialize(params['Status'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeChangePwdTaskDetail请求参数结构体
      class DescribeChangePwdTaskDetailRequest < TencentCloud::Common::AbstractModel
        # @param OperationId: <p>改密任务Id</p>
        # @type OperationId: String
        # @param DepartmentId: <p>所属部门ID</p><p>若未开启部门管理，不用设置该字段。来源：API接口 DescribeDepartments 结果返回的部门ID</p>
        # @type DepartmentId: String
        # @param Filters: <p>过滤数组，支持：InstanceId 资产ID，DeviceName 资产名称，Ip 内外IP，Account 资产账号，LastChangeStatus 上次改密状态。</p>
        # @type Filters: Array
        # @param Offset: <p>分页偏移位置，默认0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页条目。默认20</p>
        # @type Limit: Integer

        attr_accessor :OperationId, :DepartmentId, :Filters, :Offset, :Limit

        def initialize(operationid=nil, departmentid=nil, filters=nil, offset=nil, limit=nil)
          @OperationId = operationid
          @DepartmentId = departmentid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @OperationId = params['OperationId']
          @DepartmentId = params['DepartmentId']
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

      # DescribeChangePwdTaskDetail返回参数结构体
      class DescribeChangePwdTaskDetailResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param Details: <p>任务详情</p>
        # @type Details: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Details, :RequestId

        def initialize(totalcount=nil, details=nil, requestid=nil)
          @TotalCount = totalcount
          @Details = details
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Details'].nil?
            @Details = []
            params['Details'].each do |i|
              changepwdtaskdetail_tmp = ChangePwdTaskDetail.new
              changepwdtaskdetail_tmp.deserialize(i)
              @Details << changepwdtaskdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeChangePwdTask请求参数结构体
      class DescribeChangePwdTaskRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <p>过滤数组。过滤数组。Name支持以下值: OperationId 任务ID TaskName 任务名</p>
        # @type Filters: Array
        # @param DepartmentId: <p>所属部门ID</p>
        # @type DepartmentId: String
        # @param Offset: <p>分页偏移量，默认0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页条目数量，默认20</p>
        # @type Limit: Integer
        # @param ClientPublicKey: <p>加密公钥</p><p>参数格式：SM2非压缩公钥</p><p>入参限制：130位HEX字符</p><p>传递此公钥时，会使用此公钥加密响应中的敏感信息，否则会使用默认加密策略加密。</p>
        # @type ClientPublicKey: String

        attr_accessor :Filters, :DepartmentId, :Offset, :Limit, :ClientPublicKey

        def initialize(filters=nil, departmentid=nil, offset=nil, limit=nil, clientpublickey=nil)
          @Filters = filters
          @DepartmentId = departmentid
          @Offset = offset
          @Limit = limit
          @ClientPublicKey = clientpublickey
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
          @DepartmentId = params['DepartmentId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @ClientPublicKey = params['ClientPublicKey']
        end
      end

      # DescribeChangePwdTask返回参数结构体
      class DescribeChangePwdTaskResponse < TencentCloud::Common::AbstractModel
        # @param Tasks: <p>任务详情</p>
        # @type Tasks: Array
        # @param TotalCount: <p>任务总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tasks, :TotalCount, :RequestId

        def initialize(tasks=nil, totalcount=nil, requestid=nil)
          @Tasks = tasks
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              changepwdtaskinfo_tmp = ChangePwdTaskInfo.new
              changepwdtaskinfo_tmp.deserialize(i)
              @Tasks << changepwdtaskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCmdTemplates请求参数结构体
      class DescribeCmdTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 命令模板ID集合，非必需
        # @type IdSet: Array
        # @param Name: 命令模板名，模糊查询，最大长度64字符
        # @type Name: String
        # @param Type: 命令模板类型 1-内置模板 2-自定义模板
        # @type Type: Integer
        # @param TypeSet: 命令模板类型 1-内置模板 2-自定义模板
        # @type TypeSet: Array
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 每页条目数量，默认20
        # @type Limit: Integer

        attr_accessor :IdSet, :Name, :Type, :TypeSet, :Offset, :Limit

        def initialize(idset=nil, name=nil, type=nil, typeset=nil, offset=nil, limit=nil)
          @IdSet = idset
          @Name = name
          @Type = type
          @TypeSet = typeset
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @IdSet = params['IdSet']
          @Name = params['Name']
          @Type = params['Type']
          @TypeSet = params['TypeSet']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeCmdTemplates返回参数结构体
      class DescribeCmdTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param CmdTemplateSet: 命令模板列表
        # @type CmdTemplateSet: Array
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CmdTemplateSet, :TotalCount, :RequestId

        def initialize(cmdtemplateset=nil, totalcount=nil, requestid=nil)
          @CmdTemplateSet = cmdtemplateset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CmdTemplateSet'].nil?
            @CmdTemplateSet = []
            params['CmdTemplateSet'].each do |i|
              cmdtemplate_tmp = CmdTemplate.new
              cmdtemplate_tmp.deserialize(i)
              @CmdTemplateSet << cmdtemplate_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDepartments请求参数结构体
      class DescribeDepartmentsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeDepartments返回参数结构体
      class DescribeDepartmentsResponse < TencentCloud::Common::AbstractModel
        # @param Departments: 部门列表
        # @type Departments: :class:`Tencentcloud::Bh.v20230418.models.Departments`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Departments, :RequestId

        def initialize(departments=nil, requestid=nil)
          @Departments = departments
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Departments'].nil?
            @Departments = Departments.new
            @Departments.deserialize(params['Departments'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceAccounts请求参数结构体
      class DescribeDeviceAccountsRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: <p>主机账号ID集合，非必需，如果使用IdSet则忽略其他过滤参数</p>
        # @type IdSet: Array
        # @param Account: <p>主机账号名</p><p>模糊查询，不能单独出现，必须与入参 DeviceId 一起提交</p>
        # @type Account: String
        # @param DeviceId: <p>主机ID，未使用IdSet时必须携带</p>
        # @type DeviceId: Integer
        # @param Offset: <p>分页偏移位置，默认值为0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页条目数量，默认20</p>
        # @type Limit: Integer

        attr_accessor :IdSet, :Account, :DeviceId, :Offset, :Limit

        def initialize(idset=nil, account=nil, deviceid=nil, offset=nil, limit=nil)
          @IdSet = idset
          @Account = account
          @DeviceId = deviceid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @IdSet = params['IdSet']
          @Account = params['Account']
          @DeviceId = params['DeviceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeDeviceAccounts返回参数结构体
      class DescribeDeviceAccountsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>记录总数</p>
        # @type TotalCount: Integer
        # @param DeviceAccountSet: <p>账号信息列表</p>
        # @type DeviceAccountSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DeviceAccountSet, :RequestId

        def initialize(totalcount=nil, deviceaccountset=nil, requestid=nil)
          @TotalCount = totalcount
          @DeviceAccountSet = deviceaccountset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DeviceAccountSet'].nil?
            @DeviceAccountSet = []
            params['DeviceAccountSet'].each do |i|
              deviceaccount_tmp = DeviceAccount.new
              deviceaccount_tmp.deserialize(i)
              @DeviceAccountSet << deviceaccount_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceCount请求参数结构体
      class DescribeDeviceCountRequest < TencentCloud::Common::AbstractModel
        # @param ApCode: 地域码
        # @type ApCode: String
        # @param VpcId: 用户VPC实例ID
        # @type VpcId: String
        # @param ResourceId: 堡垒机服务ID
        # @type ResourceId: String
        # @param Kind: 资产类型,1-Linux, 2-Windows,3-MySQL,4-SqlServer 不传-全部
        # @type Kind: Integer
        # @param BindResource: 是否绑定服务,1-已绑定, 2-未绑定， 不传-全部
        # @type BindResource: Integer

        attr_accessor :ApCode, :VpcId, :ResourceId, :Kind, :BindResource

        def initialize(apcode=nil, vpcid=nil, resourceid=nil, kind=nil, bindresource=nil)
          @ApCode = apcode
          @VpcId = vpcid
          @ResourceId = resourceid
          @Kind = kind
          @BindResource = bindresource
        end

        def deserialize(params)
          @ApCode = params['ApCode']
          @VpcId = params['VpcId']
          @ResourceId = params['ResourceId']
          @Kind = params['Kind']
          @BindResource = params['BindResource']
        end
      end

      # DescribeDeviceCount返回参数结构体
      class DescribeDeviceCountResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 主机总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RequestId

        def initialize(totalcount=nil, requestid=nil)
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceCountSummary请求参数结构体
      class DescribeDeviceCountSummaryRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeDeviceCountSummary返回参数结构体
      class DescribeDeviceCountSummaryResponse < TencentCloud::Common::AbstractModel
        # @param DeviceCountSet: 各种类型的资产总数
        # @type DeviceCountSet: Array
        # @param AppAssetCountSet: 各种类型应用资产总数
        # @type AppAssetCountSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeviceCountSet, :AppAssetCountSet, :RequestId

        def initialize(devicecountset=nil, appassetcountset=nil, requestid=nil)
          @DeviceCountSet = devicecountset
          @AppAssetCountSet = appassetcountset
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DeviceCountSet'].nil?
            @DeviceCountSet = []
            params['DeviceCountSet'].each do |i|
              devicecount_tmp = DeviceCount.new
              devicecount_tmp.deserialize(i)
              @DeviceCountSet << devicecount_tmp
            end
          end
          unless params['AppAssetCountSet'].nil?
            @AppAssetCountSet = []
            params['AppAssetCountSet'].each do |i|
              devicecount_tmp = DeviceCount.new
              devicecount_tmp.deserialize(i)
              @AppAssetCountSet << devicecount_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceGroupMembers请求参数结构体
      class DescribeDeviceGroupMembersRequest < TencentCloud::Common::AbstractModel
        # @param Bound: true - 查询已在该资产组的资产，false - 查询未在该资产组的资产
        # @type Bound: Boolean
        # @param Id: 资产组ID，Id和IdSet二选一
        # @type Id: Integer
        # @param IdSet: 资产组ID集合，传Id，IdSet不生效。
        # @type IdSet: Array
        # @param Name: 资产名或资产IP，模糊查询
        # @type Name: String
        # @param ResourceIdSet: 主机绑定的堡垒机服务ID集合  未绑定的通过Filters进行传递
        # @type ResourceIdSet: Array
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 每页条目数，默认20, 最大500
        # @type Limit: Integer
        # @param Kind: 资产类型，1 - Linux，2 - Windows，3 - MySQL，4 - SQLServer
        # @type Kind: Integer
        # @param KindSet: 资产类型集合，1 - Linux，2 - Windows，3 - MySQL，4 - SQLServer
        # @type KindSet: Array
        # @param DepartmentId: 所属部门ID
        # @type DepartmentId: String
        # @param Filters: 过滤条件,支持 BindingStatus｜VpcId ｜InstanceId ｜DeviceAccount ｜ManageDimension｜DomainId｜Ip｜Name
        # @type Filters: Array
        # @param TagFilters: 过滤条件，可按照标签键、标签进行过滤。如果同时指定标签键和标签过滤条件，它们之间为“AND”的关系
        # @type TagFilters: Array

        attr_accessor :Bound, :Id, :IdSet, :Name, :ResourceIdSet, :Offset, :Limit, :Kind, :KindSet, :DepartmentId, :Filters, :TagFilters

        def initialize(bound=nil, id=nil, idset=nil, name=nil, resourceidset=nil, offset=nil, limit=nil, kind=nil, kindset=nil, departmentid=nil, filters=nil, tagfilters=nil)
          @Bound = bound
          @Id = id
          @IdSet = idset
          @Name = name
          @ResourceIdSet = resourceidset
          @Offset = offset
          @Limit = limit
          @Kind = kind
          @KindSet = kindset
          @DepartmentId = departmentid
          @Filters = filters
          @TagFilters = tagfilters
        end

        def deserialize(params)
          @Bound = params['Bound']
          @Id = params['Id']
          @IdSet = params['IdSet']
          @Name = params['Name']
          @ResourceIdSet = params['ResourceIdSet']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Kind = params['Kind']
          @KindSet = params['KindSet']
          @DepartmentId = params['DepartmentId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
        end
      end

      # DescribeDeviceGroupMembers返回参数结构体
      class DescribeDeviceGroupMembersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 资产组成员总数
        # @type TotalCount: Integer
        # @param DeviceSet: 资产组成员列表
        # @type DeviceSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DeviceSet, :RequestId

        def initialize(totalcount=nil, deviceset=nil, requestid=nil)
          @TotalCount = totalcount
          @DeviceSet = deviceset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DeviceSet'].nil?
            @DeviceSet = []
            params['DeviceSet'].each do |i|
              device_tmp = Device.new
              device_tmp.deserialize(i)
              @DeviceSet << device_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDeviceGroups请求参数结构体
      class DescribeDeviceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 资产组ID集合
        # @type IdSet: Array
        # @param Name: 资产组名，最长64个字符，模糊查询
        # @type Name: String
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 每页条目数量，缺省20，最大500
        # @type Limit: Integer
        # @param DepartmentId: 部门ID，用于过滤属于某个部门的资产组
        # @type DepartmentId: String

        attr_accessor :IdSet, :Name, :Offset, :Limit, :DepartmentId

        def initialize(idset=nil, name=nil, offset=nil, limit=nil, departmentid=nil)
          @IdSet = idset
          @Name = name
          @Offset = offset
          @Limit = limit
          @DepartmentId = departmentid
        end

        def deserialize(params)
          @IdSet = params['IdSet']
          @Name = params['Name']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @DepartmentId = params['DepartmentId']
        end
      end

      # DescribeDeviceGroups返回参数结构体
      class DescribeDeviceGroupsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 资产组总数
        # @type TotalCount: Integer
        # @param GroupSet: 资产组列表
        # @type GroupSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :GroupSet, :RequestId

        def initialize(totalcount=nil, groupset=nil, requestid=nil)
          @TotalCount = totalcount
          @GroupSet = groupset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['GroupSet'].nil?
            @GroupSet = []
            params['GroupSet'].each do |i|
              group_tmp = Group.new
              group_tmp.deserialize(i)
              @GroupSet << group_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDevices请求参数结构体
      class DescribeDevicesRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: <p>资产ID集合</p>
        # @type IdSet: Array
        # @param Name: <p>资产名或资产IP，模糊查询</p>
        # @type Name: String
        # @param Ip: <p>暂未使用</p>
        # @type Ip: String
        # @param ApCodeSet: <p>地域码集合</p>
        # @type ApCodeSet: Array
        # @param Kind: <p>操作系统类型, 1 - Linux, 2 - Windows, 3 - MySQL, 4 - SQLServer</p>
        # @type Kind: Integer
        # @param Offset: <p>分页偏移位置，默认值为0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页条目数量</p><p>取值范围：[0, 500]</p><p>默认值：20</p>
        # @type Limit: Integer
        # @param AuthorizedUserIdSet: <p>有该资产访问权限的用户ID集合</p>
        # @type AuthorizedUserIdSet: Array
        # @param ResourceIdSet: <p>过滤条件，资产绑定的堡垒机服务ID集合</p>
        # @type ResourceIdSet: Array
        # @param KindSet: <p>可提供按照多种类型过滤, 1 - Linux, 2 - Windows, 3 - MySQL, 4 - SQLServer</p>
        # @type KindSet: Array
        # @param ManagedAccount: <p>资产是否包含托管账号。1，包含；0，不包含</p><p>已废弃</p>
        # @type ManagedAccount: String
        # @param DepartmentId: <p>过滤条件，可按照部门ID进行过滤</p>
        # @type DepartmentId: String
        # @param AccountIdSet: <p>资产所属云账号id</p>
        # @type AccountIdSet: Array
        # @param ProviderTypeSet: <p>云厂商类型，1-腾讯云，2-阿里云</p>
        # @type ProviderTypeSet: Array
        # @param CloudDeviceStatusSet: <p>同步的云资产状态，标记同步的资产的状态情况，0-已删除,1-正常,2-已隔离,3-已过期</p>
        # @type CloudDeviceStatusSet: Array
        # @param TagFilters: <p>过滤条件，可按照标签键、标签进行过滤。如果同时指定标签键和标签过滤条件，它们之间为“AND”的关系</p>
        # @type TagFilters: Array
        # @param Filters: <p>过滤数组。支持的Name：<br>BindingStatus 绑定状态</p>
        # @type Filters: Array
        # @param OwnerAppIds: <p>所属成员 AppId</p>
        # @type OwnerAppIds: Array

        attr_accessor :IdSet, :Name, :Ip, :ApCodeSet, :Kind, :Offset, :Limit, :AuthorizedUserIdSet, :ResourceIdSet, :KindSet, :ManagedAccount, :DepartmentId, :AccountIdSet, :ProviderTypeSet, :CloudDeviceStatusSet, :TagFilters, :Filters, :OwnerAppIds

        def initialize(idset=nil, name=nil, ip=nil, apcodeset=nil, kind=nil, offset=nil, limit=nil, authorizeduseridset=nil, resourceidset=nil, kindset=nil, managedaccount=nil, departmentid=nil, accountidset=nil, providertypeset=nil, clouddevicestatusset=nil, tagfilters=nil, filters=nil, ownerappids=nil)
          @IdSet = idset
          @Name = name
          @Ip = ip
          @ApCodeSet = apcodeset
          @Kind = kind
          @Offset = offset
          @Limit = limit
          @AuthorizedUserIdSet = authorizeduseridset
          @ResourceIdSet = resourceidset
          @KindSet = kindset
          @ManagedAccount = managedaccount
          @DepartmentId = departmentid
          @AccountIdSet = accountidset
          @ProviderTypeSet = providertypeset
          @CloudDeviceStatusSet = clouddevicestatusset
          @TagFilters = tagfilters
          @Filters = filters
          @OwnerAppIds = ownerappids
        end

        def deserialize(params)
          @IdSet = params['IdSet']
          @Name = params['Name']
          @Ip = params['Ip']
          @ApCodeSet = params['ApCodeSet']
          @Kind = params['Kind']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @AuthorizedUserIdSet = params['AuthorizedUserIdSet']
          @ResourceIdSet = params['ResourceIdSet']
          @KindSet = params['KindSet']
          @ManagedAccount = params['ManagedAccount']
          @DepartmentId = params['DepartmentId']
          @AccountIdSet = params['AccountIdSet']
          @ProviderTypeSet = params['ProviderTypeSet']
          @CloudDeviceStatusSet = params['CloudDeviceStatusSet']
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @OwnerAppIds = params['OwnerAppIds']
        end
      end

      # DescribeDevices返回参数结构体
      class DescribeDevicesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>资产总数</p>
        # @type TotalCount: Integer
        # @param DeviceSet: <p>资产信息列表</p>
        # @type DeviceSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DeviceSet, :RequestId

        def initialize(totalcount=nil, deviceset=nil, requestid=nil)
          @TotalCount = totalcount
          @DeviceSet = deviceset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DeviceSet'].nil?
            @DeviceSet = []
            params['DeviceSet'].each do |i|
              device_tmp = Device.new
              device_tmp.deserialize(i)
              @DeviceSet << device_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomains请求参数结构体
      class DescribeDomainsRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>每页条目数量，默认20，最大500</p>
        # @type Limit: Integer
        # @param Filters: <p>条件过滤</p>
        # @type Filters: Array
        # @param Offset: <p>分页偏移位置，默认值为0</p>
        # @type Offset: Integer

        attr_accessor :Limit, :Filters, :Offset

        def initialize(limit=nil, filters=nil, offset=nil)
          @Limit = limit
          @Filters = filters
          @Offset = offset
        end

        def deserialize(params)
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
        end
      end

      # DescribeDomains返回参数结构体
      class DescribeDomainsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>网络域总数</p>
        # @type TotalCount: Integer
        # @param DomainSet: <p>网络域列表</p>
        # @type DomainSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DomainSet, :RequestId

        def initialize(totalcount=nil, domainset=nil, requestid=nil)
          @TotalCount = totalcount
          @DomainSet = domainset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DomainSet'].nil?
            @DomainSet = []
            params['DomainSet'].each do |i|
              domain_tmp = Domain.new
              domain_tmp.deserialize(i)
              @DomainSet << domain_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLDAPUnitSet请求参数结构体
      class DescribeLDAPUnitSetRequest < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开启LDAP认证，true-开启</p>
        # @type Enable: Boolean
        # @param Ip: <p>服务器地址</p>
        # @type Ip: String
        # @param Port: <p>服务端口</p>
        # @type Port: Integer
        # @param EnableSSL: <p>是否开启SSL，false-不开启，true-开启</p>
        # @type EnableSSL: Boolean
        # @param BaseDN: <p>Base DN</p>
        # @type BaseDN: String
        # @param AdminAccount: <p>管理员账号</p>
        # @type AdminAccount: String
        # @param AdminPassword: <p>管理员密码</p>
        # @type AdminPassword: String
        # @param AttributeUserName: <p>用户名映射属性</p>
        # @type AttributeUserName: String
        # @param AttributeUnit: <p>部门过滤</p>
        # @type AttributeUnit: String
        # @param IpBackup: <p>备用服务器地址</p>
        # @type IpBackup: String
        # @param DomainId: <p>网络域Id</p>
        # @type DomainId: String
        # @param ResourceId: <p>堡垒机实例ID</p>
        # @type ResourceId: String

        attr_accessor :Enable, :Ip, :Port, :EnableSSL, :BaseDN, :AdminAccount, :AdminPassword, :AttributeUserName, :AttributeUnit, :IpBackup, :DomainId, :ResourceId

        def initialize(enable=nil, ip=nil, port=nil, enablessl=nil, basedn=nil, adminaccount=nil, adminpassword=nil, attributeusername=nil, attributeunit=nil, ipbackup=nil, domainid=nil, resourceid=nil)
          @Enable = enable
          @Ip = ip
          @Port = port
          @EnableSSL = enablessl
          @BaseDN = basedn
          @AdminAccount = adminaccount
          @AdminPassword = adminpassword
          @AttributeUserName = attributeusername
          @AttributeUnit = attributeunit
          @IpBackup = ipbackup
          @DomainId = domainid
          @ResourceId = resourceid
        end

        def deserialize(params)
          @Enable = params['Enable']
          @Ip = params['Ip']
          @Port = params['Port']
          @EnableSSL = params['EnableSSL']
          @BaseDN = params['BaseDN']
          @AdminAccount = params['AdminAccount']
          @AdminPassword = params['AdminPassword']
          @AttributeUserName = params['AttributeUserName']
          @AttributeUnit = params['AttributeUnit']
          @IpBackup = params['IpBackup']
          @DomainId = params['DomainId']
          @ResourceId = params['ResourceId']
        end
      end

      # DescribeLDAPUnitSet返回参数结构体
      class DescribeLDAPUnitSetResponse < TencentCloud::Common::AbstractModel
        # @param UnitSet: <p>ou 列表</p>
        # @type UnitSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UnitSet, :RequestId

        def initialize(unitset=nil, requestid=nil)
          @UnitSet = unitset
          @RequestId = requestid
        end

        def deserialize(params)
          @UnitSet = params['UnitSet']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLoginEvent请求参数结构体
      class DescribeLoginEventRequest < TencentCloud::Common::AbstractModel
        # @param UserName: 用户名，如果不包含其他条件时对user_name or real_name两个字段模糊查询
        # @type UserName: String
        # @param RealName: 姓名，模糊查询
        # @type RealName: String
        # @param StartTime: 查询时间范围，起始时间
        # @type StartTime: String
        # @param EndTime: 查询时间范围，结束时间
        # @type EndTime: String
        # @param SourceIp: 来源IP，模糊查询
        # @type SourceIp: String
        # @param Entry: 登录入口：1-字符界面,2-图形界面，3-web页面, 4-API
        # @type Entry: Integer
        # @param EntrySet: 登录入口：1-字符界面,2-图形界面，3-web页面, 4-API
        # @type EntrySet: Array
        # @param Result: 操作结果，1-成功，2-失败
        # @type Result: Integer
        # @param ResultSet: 操作结果，1-成功，2-失败
        # @type ResultSet: Array
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页每页记录数，默认20，最大200
        # @type Limit: Integer

        attr_accessor :UserName, :RealName, :StartTime, :EndTime, :SourceIp, :Entry, :EntrySet, :Result, :ResultSet, :Offset, :Limit

        def initialize(username=nil, realname=nil, starttime=nil, endtime=nil, sourceip=nil, entry=nil, entryset=nil, result=nil, resultset=nil, offset=nil, limit=nil)
          @UserName = username
          @RealName = realname
          @StartTime = starttime
          @EndTime = endtime
          @SourceIp = sourceip
          @Entry = entry
          @EntrySet = entryset
          @Result = result
          @ResultSet = resultset
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @UserName = params['UserName']
          @RealName = params['RealName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @SourceIp = params['SourceIp']
          @Entry = params['Entry']
          @EntrySet = params['EntrySet']
          @Result = params['Result']
          @ResultSet = params['ResultSet']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeLoginEvent返回参数结构体
      class DescribeLoginEventResponse < TencentCloud::Common::AbstractModel
        # @param LoginEventSet: 登录日志列表
        # @type LoginEventSet: Array
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LoginEventSet, :TotalCount, :RequestId

        def initialize(logineventset=nil, totalcount=nil, requestid=nil)
          @LoginEventSet = logineventset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LoginEventSet'].nil?
            @LoginEventSet = []
            params['LoginEventSet'].each do |i|
              loginevent_tmp = LoginEvent.new
              loginevent_tmp.deserialize(i)
              @LoginEventSet << loginevent_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeOperationEvent请求参数结构体
      class DescribeOperationEventRequest < TencentCloud::Common::AbstractModel
        # @param UserName: 用户名，如果不包含其他条件时对user_name or real_name两个字段模糊查询
        # @type UserName: String
        # @param RealName: 姓名，模糊查询
        # @type RealName: String
        # @param StartTime: 查询时间范围，起始时间
        # @type StartTime: String
        # @param EndTime: 查询时间范围，结束时间
        # @type EndTime: String
        # @param SourceIp: 来源IP，模糊查询
        # @type SourceIp: String
        # @param Kind: 操作类型，参考DescribeOperationType返回结果
        # @type Kind: Integer
        # @param KindSet: 操作类型，参考DescribeOperationType返回结果
        # @type KindSet: Array
        # @param Result: 操作结果，1-成功，2-失败
        # @type Result: Integer
        # @param ResultSet: 操作结果，1-成功，2-失败
        # @type ResultSet: Array
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页每页记录数，默认20，最大200
        # @type Limit: Integer

        attr_accessor :UserName, :RealName, :StartTime, :EndTime, :SourceIp, :Kind, :KindSet, :Result, :ResultSet, :Offset, :Limit

        def initialize(username=nil, realname=nil, starttime=nil, endtime=nil, sourceip=nil, kind=nil, kindset=nil, result=nil, resultset=nil, offset=nil, limit=nil)
          @UserName = username
          @RealName = realname
          @StartTime = starttime
          @EndTime = endtime
          @SourceIp = sourceip
          @Kind = kind
          @KindSet = kindset
          @Result = result
          @ResultSet = resultset
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @UserName = params['UserName']
          @RealName = params['RealName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @SourceIp = params['SourceIp']
          @Kind = params['Kind']
          @KindSet = params['KindSet']
          @Result = params['Result']
          @ResultSet = params['ResultSet']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeOperationEvent返回参数结构体
      class DescribeOperationEventResponse < TencentCloud::Common::AbstractModel
        # @param OperationEventSet: 操作日志列表
        # @type OperationEventSet: Array
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OperationEventSet, :TotalCount, :RequestId

        def initialize(operationeventset=nil, totalcount=nil, requestid=nil)
          @OperationEventSet = operationeventset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['OperationEventSet'].nil?
            @OperationEventSet = []
            params['OperationEventSet'].each do |i|
              operationevent_tmp = OperationEvent.new
              operationevent_tmp.deserialize(i)
              @OperationEventSet << operationevent_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeOperationTask请求参数结构体
      class DescribeOperationTaskRequest < TencentCloud::Common::AbstractModel
        # @param Name: 运维任务名称
        # @type Name: String
        # @param Type: 运维任务类型，1 - 手工执行任务， 2 - 周期性任务
        # @type Type: Integer
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 每页条目数，默认20
        # @type Limit: Integer

        attr_accessor :Name, :Type, :Offset, :Limit

        def initialize(name=nil, type=nil, offset=nil, limit=nil)
          @Name = name
          @Type = type
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeOperationTask返回参数结构体
      class DescribeOperationTaskResponse < TencentCloud::Common::AbstractModel
        # @param OperationTasks: 运维任务列表
        # @type OperationTasks: Array
        # @param TotalCount: 任务总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OperationTasks, :TotalCount, :RequestId

        def initialize(operationtasks=nil, totalcount=nil, requestid=nil)
          @OperationTasks = operationtasks
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['OperationTasks'].nil?
            @OperationTasks = []
            params['OperationTasks'].each do |i|
              operationtask_tmp = OperationTask.new
              operationtask_tmp.deserialize(i)
              @OperationTasks << operationtask_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResources请求参数结构体
      class DescribeResourcesRequest < TencentCloud::Common::AbstractModel
        # @param ApCode: <p>地域码, 如: ap-guangzhou</p>
        # @type ApCode: String
        # @param VpcId: <p>堡垒机开通时指定的VPC ID</p>
        # @type VpcId: String
        # @param ResourceIds: <p>资源ID集合，当传入ID集合时忽略 ApCode 和 VpcId</p>
        # @type ResourceIds: Array
        # @param Limit: <p>每页条目数量</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移位置</p>
        # @type Offset: Integer

        attr_accessor :ApCode, :VpcId, :ResourceIds, :Limit, :Offset

        def initialize(apcode=nil, vpcid=nil, resourceids=nil, limit=nil, offset=nil)
          @ApCode = apcode
          @VpcId = vpcid
          @ResourceIds = resourceids
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @ApCode = params['ApCode']
          @VpcId = params['VpcId']
          @ResourceIds = params['ResourceIds']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeResources返回参数结构体
      class DescribeResourcesResponse < TencentCloud::Common::AbstractModel
        # @param ResourceSet: <p>堡垒机资源列表</p>
        # @type ResourceSet: Array
        # @param TotalCount: <p>堡垒机资源数量</p>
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
              resource_tmp = Resource.new
              resource_tmp.deserialize(i)
              @ResourceSet << resource_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSecuritySetting请求参数结构体
      class DescribeSecuritySettingRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeSecuritySetting返回参数结构体
      class DescribeSecuritySettingResponse < TencentCloud::Common::AbstractModel
        # @param SecuritySetting: 无
        # @type SecuritySetting: :class:`Tencentcloud::Bh.v20230418.models.SecuritySetting`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SecuritySetting, :RequestId

        def initialize(securitysetting=nil, requestid=nil)
          @SecuritySetting = securitysetting
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SecuritySetting'].nil?
            @SecuritySetting = SecuritySetting.new
            @SecuritySetting.deserialize(params['SecuritySetting'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSourceTypes请求参数结构体
      class DescribeSourceTypesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeSourceTypes返回参数结构体
      class DescribeSourceTypesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>认证源总数</p>
        # @type TotalCount: Integer
        # @param SourceTypeSet: <p>认证源信息</p>
        # @type SourceTypeSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SourceTypeSet, :RequestId

        def initialize(totalcount=nil, sourcetypeset=nil, requestid=nil)
          @TotalCount = totalcount
          @SourceTypeSet = sourcetypeset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SourceTypeSet'].nil?
            @SourceTypeSet = []
            params['SourceTypeSet'].each do |i|
              sourcetype_tmp = SourceType.new
              sourcetype_tmp.deserialize(i)
              @SourceTypeSet << sourcetype_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTickets请求参数结构体
      class DescribeTicketsRequest < TencentCloud::Common::AbstractModel
        # @param StatusSet: 状态：0待提交(草稿)，1待审批，2批准，3已执行，4驳回
        # @type StatusSet: Array
        # @param TicketType: 工单类型：0-运维工单，1-权限工单
        # @type TicketType: String
        # @param Filters: 过滤数组
        # @type Filters: Array
        # @param DeviceFilters: 资产过滤数组
        # @type DeviceFilters: Array
        # @param DepartmentId: 部门id
        # @type DepartmentId: String
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 每页条目数量，默认20，最大500
        # @type Limit: Integer

        attr_accessor :StatusSet, :TicketType, :Filters, :DeviceFilters, :DepartmentId, :Offset, :Limit

        def initialize(statusset=nil, tickettype=nil, filters=nil, devicefilters=nil, departmentid=nil, offset=nil, limit=nil)
          @StatusSet = statusset
          @TicketType = tickettype
          @Filters = filters
          @DeviceFilters = devicefilters
          @DepartmentId = departmentid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @StatusSet = params['StatusSet']
          @TicketType = params['TicketType']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['DeviceFilters'].nil?
            @DeviceFilters = []
            params['DeviceFilters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @DeviceFilters << filter_tmp
            end
          end
          @DepartmentId = params['DepartmentId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeTickets返回参数结构体
      class DescribeTicketsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 运维工单总数
        # @type TotalCount: Integer
        # @param TicketSet: 运维工单列表
        # @type TicketSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TicketSet, :RequestId

        def initialize(totalcount=nil, ticketset=nil, requestid=nil)
          @TotalCount = totalcount
          @TicketSet = ticketset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['TicketSet'].nil?
            @TicketSet = []
            params['TicketSet'].each do |i|
              ticket_tmp = Ticket.new
              ticket_tmp.deserialize(i)
              @TicketSet << ticket_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserDirectory请求参数结构体
      class DescribeUserDirectoryRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>分页大小</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer

        attr_accessor :Limit, :Offset

        def initialize(limit=nil, offset=nil)
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeUserDirectory返回参数结构体
      class DescribeUserDirectoryResponse < TencentCloud::Common::AbstractModel
        # @param UserDirSet: <p>用户目录集</p>
        # @type UserDirSet: Array
        # @param TotalCount: <p>用户目录集总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UserDirSet, :TotalCount, :RequestId

        def initialize(userdirset=nil, totalcount=nil, requestid=nil)
          @UserDirSet = userdirset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['UserDirSet'].nil?
            @UserDirSet = []
            params['UserDirSet'].each do |i|
              userdirectory_tmp = UserDirectory.new
              userdirectory_tmp.deserialize(i)
              @UserDirSet << userdirectory_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserGroupMembers请求参数结构体
      class DescribeUserGroupMembersRequest < TencentCloud::Common::AbstractModel
        # @param Id: 用户组ID
        # @type Id: Integer
        # @param Bound: true - 查询已添加到该用户组的用户，false - 查询未添加到该用户组的用户
        # @type Bound: Boolean
        # @param Name: 用户名或用户姓名，最长64个字符，模糊查询
        # @type Name: String
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 每页条目数量，默认20, 最大500
        # @type Limit: Integer
        # @param DepartmentId: 所属部门ID
        # @type DepartmentId: String

        attr_accessor :Id, :Bound, :Name, :Offset, :Limit, :DepartmentId

        def initialize(id=nil, bound=nil, name=nil, offset=nil, limit=nil, departmentid=nil)
          @Id = id
          @Bound = bound
          @Name = name
          @Offset = offset
          @Limit = limit
          @DepartmentId = departmentid
        end

        def deserialize(params)
          @Id = params['Id']
          @Bound = params['Bound']
          @Name = params['Name']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @DepartmentId = params['DepartmentId']
        end
      end

      # DescribeUserGroupMembers返回参数结构体
      class DescribeUserGroupMembersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 用户组成员总数
        # @type TotalCount: Integer
        # @param UserSet: 用户组成员列表
        # @type UserSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :UserSet, :RequestId

        def initialize(totalcount=nil, userset=nil, requestid=nil)
          @TotalCount = totalcount
          @UserSet = userset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['UserSet'].nil?
            @UserSet = []
            params['UserSet'].each do |i|
              user_tmp = User.new
              user_tmp.deserialize(i)
              @UserSet << user_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserGroups请求参数结构体
      class DescribeUserGroupsRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 用户组ID集合
        # @type IdSet: Array
        # @param Name: 用户组名，模糊查询,长度：0-64字符
        # @type Name: String
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 每页条目数量，缺省20，最大500
        # @type Limit: Integer
        # @param DepartmentId: 部门ID，用于过滤属于某个部门的用户组
        # @type DepartmentId: String

        attr_accessor :IdSet, :Name, :Offset, :Limit, :DepartmentId

        def initialize(idset=nil, name=nil, offset=nil, limit=nil, departmentid=nil)
          @IdSet = idset
          @Name = name
          @Offset = offset
          @Limit = limit
          @DepartmentId = departmentid
        end

        def deserialize(params)
          @IdSet = params['IdSet']
          @Name = params['Name']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @DepartmentId = params['DepartmentId']
        end
      end

      # DescribeUserGroups返回参数结构体
      class DescribeUserGroupsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 用户组总数
        # @type TotalCount: Integer
        # @param GroupSet: 用户组列表
        # @type GroupSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :GroupSet, :RequestId

        def initialize(totalcount=nil, groupset=nil, requestid=nil)
          @TotalCount = totalcount
          @GroupSet = groupset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['GroupSet'].nil?
            @GroupSet = []
            params['GroupSet'].each do |i|
              group_tmp = Group.new
              group_tmp.deserialize(i)
              @GroupSet << group_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserSyncStatus请求参数结构体
      class DescribeUserSyncStatusRequest < TencentCloud::Common::AbstractModel
        # @param UserKind: 获取用户同步状态， 1-获取ioa用户同步状态
        # @type UserKind: Integer

        attr_accessor :UserKind

        def initialize(userkind=nil)
          @UserKind = userkind
        end

        def deserialize(params)
          @UserKind = params['UserKind']
        end
      end

      # DescribeUserSyncStatus返回参数结构体
      class DescribeUserSyncStatusResponse < TencentCloud::Common::AbstractModel
        # @param Status: 用户同步状态
        # @type Status: :class:`Tencentcloud::Bh.v20230418.models.AssetSyncStatus`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Status'].nil?
            @Status = AssetSyncStatus.new
            @Status.deserialize(params['Status'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUsers请求参数结构体
      class DescribeUsersRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 如果IdSet不为空，则忽略其他参数
        # @type IdSet: Array
        # @param Name: 模糊查询，IdSet、UserName、Phone为空时才生效，对用户名和姓名进行模糊查询
        # @type Name: String
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 每页条目数量，默认20, 最大500
        # @type Limit: Integer
        # @param UserName: 精确查询，IdSet为空时才生效
        # @type UserName: String
        # @param Phone: 精确查询，IdSet、UserName为空时才生效。
        # 大陆手机号直接填写，如果是其他国家、地区号码,按照"国家地区代码|手机号"的格式输入。如: "+852|xxxxxxxx"
        # @type Phone: String
        # @param Email: 邮箱，精确查询
        # @type Email: String
        # @param AuthorizedDeviceIdSet: 查询具有指定资产ID访问权限的用户
        # @type AuthorizedDeviceIdSet: Array
        # @param AuthorizedAppAssetIdSet: 查询具有指定应用资产ID访问权限的用户
        # @type AuthorizedAppAssetIdSet: Array
        # @param AuthTypeSet: 认证方式，0 - 本地, 1 - LDAP, 2 - OAuth, 3-ioa 不传为全部
        # @type AuthTypeSet: Array
        # @param DepartmentId: 部门ID，用于过滤属于某个部门的用户
        # @type DepartmentId: String
        # @param Filters: 参数过滤数组
        # @type Filters: Array
        # @param IsCamUser: 是否获取cam用户, 0-否，1-是
        # @type IsCamUser: Integer
        # @param UserFromSet: 用户来源，0-bh，1-ioa,不传为全部
        # @type UserFromSet: Array

        attr_accessor :IdSet, :Name, :Offset, :Limit, :UserName, :Phone, :Email, :AuthorizedDeviceIdSet, :AuthorizedAppAssetIdSet, :AuthTypeSet, :DepartmentId, :Filters, :IsCamUser, :UserFromSet

        def initialize(idset=nil, name=nil, offset=nil, limit=nil, username=nil, phone=nil, email=nil, authorizeddeviceidset=nil, authorizedappassetidset=nil, authtypeset=nil, departmentid=nil, filters=nil, iscamuser=nil, userfromset=nil)
          @IdSet = idset
          @Name = name
          @Offset = offset
          @Limit = limit
          @UserName = username
          @Phone = phone
          @Email = email
          @AuthorizedDeviceIdSet = authorizeddeviceidset
          @AuthorizedAppAssetIdSet = authorizedappassetidset
          @AuthTypeSet = authtypeset
          @DepartmentId = departmentid
          @Filters = filters
          @IsCamUser = iscamuser
          @UserFromSet = userfromset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
          @Name = params['Name']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @UserName = params['UserName']
          @Phone = params['Phone']
          @Email = params['Email']
          @AuthorizedDeviceIdSet = params['AuthorizedDeviceIdSet']
          @AuthorizedAppAssetIdSet = params['AuthorizedAppAssetIdSet']
          @AuthTypeSet = params['AuthTypeSet']
          @DepartmentId = params['DepartmentId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @IsCamUser = params['IsCamUser']
          @UserFromSet = params['UserFromSet']
        end
      end

      # DescribeUsers返回参数结构体
      class DescribeUsersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 用户总数
        # @type TotalCount: Integer
        # @param UserSet: 用户列表
        # @type UserSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :UserSet, :RequestId

        def initialize(totalcount=nil, userset=nil, requestid=nil)
          @TotalCount = totalcount
          @UserSet = userset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['UserSet'].nil?
            @UserSet = []
            params['UserSet'].each do |i|
              user_tmp = User.new
              user_tmp.deserialize(i)
              @UserSet << user_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 资产信息
      class Device < TencentCloud::Common::AbstractModel
        # @param Id: <p>资产ID</p>
        # @type Id: Integer
        # @param InstanceId: <p>实例ID，对应CVM、CDB等实例ID</p>
        # @type InstanceId: String
        # @param Name: <p>资产名</p>
        # @type Name: String
        # @param PublicIp: <p>公网IP</p>
        # @type PublicIp: String
        # @param PrivateIp: <p>内网IP</p>
        # @type PrivateIp: String
        # @param ApCode: <p>地域编码</p>
        # @type ApCode: String
        # @param ApName: <p>地域名称</p>
        # @type ApName: String
        # @param OsName: <p>操作系统名称</p>
        # @type OsName: String
        # @param Kind: <p>资产类型 1 - Linux, 2 - Windows, 3 - MySQL, 4 - SQLServer</p>
        # @type Kind: Integer
        # @param Port: <p>管理端口</p>
        # @type Port: Integer
        # @param GroupSet: <p>所属资产组列表</p>
        # @type GroupSet: Array
        # @param AccountCount: <p>资产绑定的账号数</p>
        # @type AccountCount: Integer
        # @param VpcId: <p>VPC ID</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # @type SubnetId: String
        # @param Resource: <p>堡垒机服务信息，注意没有绑定服务时为null</p>
        # @type Resource: :class:`Tencentcloud::Bh.v20230418.models.Resource`
        # @param Department: <p>资产所属部门</p>
        # @type Department: :class:`Tencentcloud::Bh.v20230418.models.Department`
        # @param IpPortSet: <p>数据库资产的多节点</p>
        # @type IpPortSet: Array
        # @param DomainId: <p>网络域Id</p>
        # @type DomainId: String
        # @param DomainName: <p>网络域名称</p>
        # @type DomainName: String
        # @param EnableSSL: <p>是否启用SSL，仅支持Redis资产。0：禁用 1：启用</p>
        # @type EnableSSL: Integer
        # @param SSLCertName: <p>已上传的SSL证书名称</p>
        # @type SSLCertName: String
        # @param IOAId: <p>IOA侧的资源ID</p>
        # @type IOAId: Integer
        # @param ManageDimension: <p>K8S集群托管维度。1-集群，2-命名空间，3-工作负载</p>
        # @type ManageDimension: Integer
        # @param ManageAccountId: <p>K8S集群托管账号id</p>
        # @type ManageAccountId: Integer
        # @param Namespace: <p>K8S集群命名空间</p>
        # @type Namespace: String
        # @param Workload: <p>K8S集群工作负载</p>
        # @type Workload: String
        # @param SyncPodCount: <p>K8S集群pod已同步数量</p>
        # @type SyncPodCount: Integer
        # @param TotalPodCount: <p>K8S集群pod总数量</p>
        # @type TotalPodCount: Integer
        # @param CloudAccountId: <p>云账号id</p>
        # @type CloudAccountId: Integer
        # @param CloudAccountName: <p>云账号名称</p>
        # @type CloudAccountName: String
        # @param ProviderType: <p>云厂商类型1-腾讯云，2-阿里云</p>
        # @type ProviderType: Integer
        # @param ProviderName: <p>云厂商名称</p>
        # @type ProviderName: String
        # @param SyncCloudDeviceStatus: <p>同步的云资产状态，标记同步的资产的状态情况，0-已删除,1-正常,2-已隔离,3-已过期</p>
        # @type SyncCloudDeviceStatus: Integer
        # @param OwnerAppId: <p>所属账号 AppId</p>
        # @type OwnerAppId: Integer
        # @param OwnerAccountUin: <p>所属账号 UIN</p>
        # @type OwnerAccountUin: String
        # @param OwnerAccountName: <p>所属账号展示名</p>
        # @type OwnerAccountName: String

        attr_accessor :Id, :InstanceId, :Name, :PublicIp, :PrivateIp, :ApCode, :ApName, :OsName, :Kind, :Port, :GroupSet, :AccountCount, :VpcId, :SubnetId, :Resource, :Department, :IpPortSet, :DomainId, :DomainName, :EnableSSL, :SSLCertName, :IOAId, :ManageDimension, :ManageAccountId, :Namespace, :Workload, :SyncPodCount, :TotalPodCount, :CloudAccountId, :CloudAccountName, :ProviderType, :ProviderName, :SyncCloudDeviceStatus, :OwnerAppId, :OwnerAccountUin, :OwnerAccountName

        def initialize(id=nil, instanceid=nil, name=nil, publicip=nil, privateip=nil, apcode=nil, apname=nil, osname=nil, kind=nil, port=nil, groupset=nil, accountcount=nil, vpcid=nil, subnetid=nil, resource=nil, department=nil, ipportset=nil, domainid=nil, domainname=nil, enablessl=nil, sslcertname=nil, ioaid=nil, managedimension=nil, manageaccountid=nil, namespace=nil, workload=nil, syncpodcount=nil, totalpodcount=nil, cloudaccountid=nil, cloudaccountname=nil, providertype=nil, providername=nil, syncclouddevicestatus=nil, ownerappid=nil, owneraccountuin=nil, owneraccountname=nil)
          @Id = id
          @InstanceId = instanceid
          @Name = name
          @PublicIp = publicip
          @PrivateIp = privateip
          @ApCode = apcode
          @ApName = apname
          @OsName = osname
          @Kind = kind
          @Port = port
          @GroupSet = groupset
          @AccountCount = accountcount
          @VpcId = vpcid
          @SubnetId = subnetid
          @Resource = resource
          @Department = department
          @IpPortSet = ipportset
          @DomainId = domainid
          @DomainName = domainname
          @EnableSSL = enablessl
          @SSLCertName = sslcertname
          @IOAId = ioaid
          @ManageDimension = managedimension
          @ManageAccountId = manageaccountid
          @Namespace = namespace
          @Workload = workload
          @SyncPodCount = syncpodcount
          @TotalPodCount = totalpodcount
          @CloudAccountId = cloudaccountid
          @CloudAccountName = cloudaccountname
          @ProviderType = providertype
          @ProviderName = providername
          @SyncCloudDeviceStatus = syncclouddevicestatus
          @OwnerAppId = ownerappid
          @OwnerAccountUin = owneraccountuin
          @OwnerAccountName = owneraccountname
        end

        def deserialize(params)
          @Id = params['Id']
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @PublicIp = params['PublicIp']
          @PrivateIp = params['PrivateIp']
          @ApCode = params['ApCode']
          @ApName = params['ApName']
          @OsName = params['OsName']
          @Kind = params['Kind']
          @Port = params['Port']
          unless params['GroupSet'].nil?
            @GroupSet = []
            params['GroupSet'].each do |i|
              group_tmp = Group.new
              group_tmp.deserialize(i)
              @GroupSet << group_tmp
            end
          end
          @AccountCount = params['AccountCount']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          unless params['Resource'].nil?
            @Resource = Resource.new
            @Resource.deserialize(params['Resource'])
          end
          unless params['Department'].nil?
            @Department = Department.new
            @Department.deserialize(params['Department'])
          end
          @IpPortSet = params['IpPortSet']
          @DomainId = params['DomainId']
          @DomainName = params['DomainName']
          @EnableSSL = params['EnableSSL']
          @SSLCertName = params['SSLCertName']
          @IOAId = params['IOAId']
          @ManageDimension = params['ManageDimension']
          @ManageAccountId = params['ManageAccountId']
          @Namespace = params['Namespace']
          @Workload = params['Workload']
          @SyncPodCount = params['SyncPodCount']
          @TotalPodCount = params['TotalPodCount']
          @CloudAccountId = params['CloudAccountId']
          @CloudAccountName = params['CloudAccountName']
          @ProviderType = params['ProviderType']
          @ProviderName = params['ProviderName']
          @SyncCloudDeviceStatus = params['SyncCloudDeviceStatus']
          @OwnerAppId = params['OwnerAppId']
          @OwnerAccountUin = params['OwnerAccountUin']
          @OwnerAccountName = params['OwnerAccountName']
        end
      end

      # 主机账号
      class DeviceAccount < TencentCloud::Common::AbstractModel
        # @param Id: 账号ID
        # @type Id: Integer
        # @param DeviceId: 主机ID
        # @type DeviceId: Integer
        # @param Account: 账号名
        # @type Account: String
        # @param BoundPassword: true-已托管密码，false-未托管密码
        # @type BoundPassword: Boolean
        # @param BoundPrivateKey: true-已托管私钥，false-未托管私钥
        # @type BoundPrivateKey: Boolean
        # @param BoundKubeconfig: 是否托管凭证, true-托管，false-未托管
        # @type BoundKubeconfig: Boolean
        # @param IsK8SManageAccount: 是否为k8s资产管理账号
        # @type IsK8SManageAccount: Boolean

        attr_accessor :Id, :DeviceId, :Account, :BoundPassword, :BoundPrivateKey, :BoundKubeconfig, :IsK8SManageAccount

        def initialize(id=nil, deviceid=nil, account=nil, boundpassword=nil, boundprivatekey=nil, boundkubeconfig=nil, isk8smanageaccount=nil)
          @Id = id
          @DeviceId = deviceid
          @Account = account
          @BoundPassword = boundpassword
          @BoundPrivateKey = boundprivatekey
          @BoundKubeconfig = boundkubeconfig
          @IsK8SManageAccount = isk8smanageaccount
        end

        def deserialize(params)
          @Id = params['Id']
          @DeviceId = params['DeviceId']
          @Account = params['Account']
          @BoundPassword = params['BoundPassword']
          @BoundPrivateKey = params['BoundPrivateKey']
          @BoundKubeconfig = params['BoundKubeconfig']
          @IsK8SManageAccount = params['IsK8SManageAccount']
        end
      end

      # 资产数目
      class DeviceCount < TencentCloud::Common::AbstractModel
        # @param Kind: 资产类型
        # @type Kind: Integer
        # @param Count: 资产数目
        # @type Count: Integer

        attr_accessor :Kind, :Count

        def initialize(kind=nil, count=nil)
          @Kind = kind
          @Count = count
        end

        def deserialize(params)
          @Kind = params['Kind']
          @Count = params['Count']
        end
      end

      # DisableClientTcpAccess请求参数结构体
      class DisableClientTcpAccessRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 堡垒机id
        # @type ResourceId: String

        attr_accessor :ResourceId

        def initialize(resourceid=nil)
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
        end
      end

      # DisableClientTcpAccess返回参数结构体
      class DisableClientTcpAccessResponse < TencentCloud::Common::AbstractModel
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

      # DisableExternalAccess请求参数结构体
      class DisableExternalAccessRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 堡垒机id
        # @type ResourceId: String

        attr_accessor :ResourceId

        def initialize(resourceid=nil)
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
        end
      end

      # DisableExternalAccess返回参数结构体
      class DisableExternalAccessResponse < TencentCloud::Common::AbstractModel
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

      # DisableIntranetAccess请求参数结构体
      class DisableIntranetAccessRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 堡垒机id
        # @type ResourceId: String

        attr_accessor :ResourceId

        def initialize(resourceid=nil)
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
        end
      end

      # DisableIntranetAccess返回参数结构体
      class DisableIntranetAccessResponse < TencentCloud::Common::AbstractModel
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

      # DisableWebAccess请求参数结构体
      class DisableWebAccessRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 堡垒机id
        # @type ResourceId: String

        attr_accessor :ResourceId

        def initialize(resourceid=nil)
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
        end
      end

      # DisableWebAccess返回参数结构体
      class DisableWebAccessResponse < TencentCloud::Common::AbstractModel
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

      # 网络域
      class Domain < TencentCloud::Common::AbstractModel
        # @param Id: <p>自增id</p>
        # @type Id: Integer
        # @param DomainId: <p>网络域id</p>
        # @type DomainId: String
        # @param DomainName: <p>网络域名称</p>
        # @type DomainName: String
        # @param ResourceId: <p>堡垒机id</p>
        # @type ResourceId: String
        # @param WhiteIpSet: <p>ip或网段</p><p>参数格式：ip：192.168.0.1；网段 192.168.0.0/24</p>
        # @type WhiteIpSet: Array
        # @param Enabled: <p>是否启用  默认 1启用 0禁用</p>
        # @type Enabled: Integer
        # @param Status: <p>状态 0-已断开  1-已连接</p>
        # @type Status: Integer
        # @param CreateTime: <p>网络域创建时间</p>
        # @type CreateTime: String
        # @param Default: <p>是否资源默认网络域 1-资源默认网络域 0-用户添加网络域</p>
        # @type Default: Integer

        attr_accessor :Id, :DomainId, :DomainName, :ResourceId, :WhiteIpSet, :Enabled, :Status, :CreateTime, :Default

        def initialize(id=nil, domainid=nil, domainname=nil, resourceid=nil, whiteipset=nil, enabled=nil, status=nil, createtime=nil, default=nil)
          @Id = id
          @DomainId = domainid
          @DomainName = domainname
          @ResourceId = resourceid
          @WhiteIpSet = whiteipset
          @Enabled = enabled
          @Status = status
          @CreateTime = createtime
          @Default = default
        end

        def deserialize(params)
          @Id = params['Id']
          @DomainId = params['DomainId']
          @DomainName = params['DomainName']
          @ResourceId = params['ResourceId']
          @WhiteIpSet = params['WhiteIpSet']
          @Enabled = params['Enabled']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @Default = params['Default']
        end
      end

      # EnableClientTcpAccess请求参数结构体
      class EnableClientTcpAccessRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 堡垒机id
        # @type ResourceId: String

        attr_accessor :ResourceId

        def initialize(resourceid=nil)
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
        end
      end

      # EnableClientTcpAccess返回参数结构体
      class EnableClientTcpAccessResponse < TencentCloud::Common::AbstractModel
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

      # EnableExternalAccess请求参数结构体
      class EnableExternalAccessRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 堡垒机id
        # @type ResourceId: String

        attr_accessor :ResourceId

        def initialize(resourceid=nil)
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
        end
      end

      # EnableExternalAccess返回参数结构体
      class EnableExternalAccessResponse < TencentCloud::Common::AbstractModel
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

      # EnableIntranetAccess请求参数结构体
      class EnableIntranetAccessRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>堡垒机实例id</p>
        # @type ResourceId: String
        # @param VpcId: <p>开通内网访问的vpc id</p><p>vpc id 通过 vpc 接口 DescribeVpcs 查询获取</p>
        # @type VpcId: String
        # @param VpcName: <p>vpc名称</p>
        # @type VpcName: String
        # @param VpcRegion: <p>vpc地域</p>
        # @type VpcRegion: String
        # @param VpcCidrBlock: <p>vpc的网段</p>
        # @type VpcCidrBlock: String
        # @param SubnetId: <p>开通内网访问的subnet id</p>
        # @type SubnetId: String
        # @param DomainName: <p>内网ip的自定义域名，可为空</p>
        # @type DomainName: String
        # @param IntranetSubnets: <p>开通内网的子网信息</p>
        # @type IntranetSubnets: Array

        attr_accessor :ResourceId, :VpcId, :VpcName, :VpcRegion, :VpcCidrBlock, :SubnetId, :DomainName, :IntranetSubnets
        extend Gem::Deprecate
        deprecate :SubnetId, :none, 2026, 12
        deprecate :SubnetId=, :none, 2026, 12

        def initialize(resourceid=nil, vpcid=nil, vpcname=nil, vpcregion=nil, vpccidrblock=nil, subnetid=nil, domainname=nil, intranetsubnets=nil)
          @ResourceId = resourceid
          @VpcId = vpcid
          @VpcName = vpcname
          @VpcRegion = vpcregion
          @VpcCidrBlock = vpccidrblock
          @SubnetId = subnetid
          @DomainName = domainname
          @IntranetSubnets = intranetsubnets
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @VpcId = params['VpcId']
          @VpcName = params['VpcName']
          @VpcRegion = params['VpcRegion']
          @VpcCidrBlock = params['VpcCidrBlock']
          @SubnetId = params['SubnetId']
          @DomainName = params['DomainName']
          unless params['IntranetSubnets'].nil?
            @IntranetSubnets = []
            params['IntranetSubnets'].each do |i|
              paraminitresourcesubnet_tmp = ParamInitResourceSubnet.new
              paraminitresourcesubnet_tmp.deserialize(i)
              @IntranetSubnets << paraminitresourcesubnet_tmp
            end
          end
        end
      end

      # EnableIntranetAccess返回参数结构体
      class EnableIntranetAccessResponse < TencentCloud::Common::AbstractModel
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

      # EnableWebAccess请求参数结构体
      class EnableWebAccessRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: 堡垒机id
        # @type ResourceId: String

        attr_accessor :ResourceId

        def initialize(resourceid=nil)
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
        end
      end

      # EnableWebAccess返回参数结构体
      class EnableWebAccessResponse < TencentCloud::Common::AbstractModel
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

      # 大区环境网络配置
      class EnvInternetAccessSetting < TencentCloud::Common::AbstractModel
        # @param DisableExternalAccess: true：不能访问公网
        # @type DisableExternalAccess: Boolean
        # @param DisableDownloadDataAcl: true：不能创建数据下载权限
        # @type DisableDownloadDataAcl: Boolean

        attr_accessor :DisableExternalAccess, :DisableDownloadDataAcl

        def initialize(disableexternalaccess=nil, disabledownloaddataacl=nil)
          @DisableExternalAccess = disableexternalaccess
          @DisableDownloadDataAcl = disabledownloaddataacl
        end

        def deserialize(params)
          @DisableExternalAccess = params['DisableExternalAccess']
          @DisableDownloadDataAcl = params['DisableDownloadDataAcl']
        end
      end

      # 主机参数，导入外部主机时使用
      class ExternalDevice < TencentCloud::Common::AbstractModel
        # @param OsName: 操作系统名称，只能是主机（Linux、Windows）、数据库（MySQL、SQL Server、MariaDB、PostgreSQL、MongoDBReplicaSet、MongoDBSharded、Redis）、容器（TKE、EKS）
        # @type OsName: String
        # @param Ip: IP地址
        # @type Ip: String
        # @param Port: 管理端口
        # @type Port: Integer
        # @param Name: 主机名，可为空
        # @type Name: String
        # @param DepartmentId: 资产所属的部门ID
        # @type DepartmentId: String
        # @param IpPortSet: 资产多节点：字段ip和端口
        # @type IpPortSet: Array
        # @param EnableSSL: 是否启用SSL,1:启用 0：禁用，仅支持Redis资产
        # @type EnableSSL: Integer
        # @param SSLCert: SSL证书，EnableSSL时必填
        # @type SSLCert: String
        # @param SSLCertName: SSL证书名称，EnableSSL时必填
        # @type SSLCertName: String
        # @param InstanceId: 资产实例id
        # @type InstanceId: String
        # @param ApCode: 资产所属地域
        # @type ApCode: String
        # @param ApName: 地域名称
        # @type ApName: String
        # @param VpcId: 资产所属VPC
        # @type VpcId: String
        # @param SubnetId: 资产所属子网
        # @type SubnetId: String
        # @param PublicIp: 公网IP
        # @type PublicIp: String

        attr_accessor :OsName, :Ip, :Port, :Name, :DepartmentId, :IpPortSet, :EnableSSL, :SSLCert, :SSLCertName, :InstanceId, :ApCode, :ApName, :VpcId, :SubnetId, :PublicIp

        def initialize(osname=nil, ip=nil, port=nil, name=nil, departmentid=nil, ipportset=nil, enablessl=nil, sslcert=nil, sslcertname=nil, instanceid=nil, apcode=nil, apname=nil, vpcid=nil, subnetid=nil, publicip=nil)
          @OsName = osname
          @Ip = ip
          @Port = port
          @Name = name
          @DepartmentId = departmentid
          @IpPortSet = ipportset
          @EnableSSL = enablessl
          @SSLCert = sslcert
          @SSLCertName = sslcertname
          @InstanceId = instanceid
          @ApCode = apcode
          @ApName = apname
          @VpcId = vpcid
          @SubnetId = subnetid
          @PublicIp = publicip
        end

        def deserialize(params)
          @OsName = params['OsName']
          @Ip = params['Ip']
          @Port = params['Port']
          @Name = params['Name']
          @DepartmentId = params['DepartmentId']
          @IpPortSet = params['IpPortSet']
          @EnableSSL = params['EnableSSL']
          @SSLCert = params['SSLCert']
          @SSLCertName = params['SSLCertName']
          @InstanceId = params['InstanceId']
          @ApCode = params['ApCode']
          @ApName = params['ApName']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @PublicIp = params['PublicIp']
        end
      end

      # 描述键值对过滤器，用于条件过滤查询
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 需要过滤的字段。
        # @type Name: String
        # @param Values: 字段的过滤值。
        # 若存在多个Filter时，Filter间的关系为逻辑与（AND）关系。
        # 若同一个Filter存在多个Values，同一Filter下Values间的关系为逻辑或（OR）关系。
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

      # 组信息，用于用户组、主机组
      class Group < TencentCloud::Common::AbstractModel
        # @param Id: <p>组ID</p>
        # @type Id: Integer
        # @param Name: <p>组名称</p>
        # @type Name: String
        # @param Department: <p>所属部门信息</p>
        # @type Department: :class:`Tencentcloud::Bh.v20230418.models.Department`
        # @param Count: <p>个数</p>
        # @type Count: Integer

        attr_accessor :Id, :Name, :Department, :Count

        def initialize(id=nil, name=nil, department=nil, count=nil)
          @Id = id
          @Name = name
          @Department = department
          @Count = count
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          unless params['Department'].nil?
            @Department = Department.new
            @Department.deserialize(params['Department'])
          end
          @Count = params['Count']
        end
      end

      # 同步过来的ioa用户分组信息
      class IOAUserGroup < TencentCloud::Common::AbstractModel
        # @param OrgId: <p>ioa用户组织id</p>
        # @type OrgId: Integer
        # @param OrgName: <p>ioa用户组织名称</p>
        # @type OrgName: String
        # @param OrgIdPath: <p>ioa用户组织id路径</p>
        # @type OrgIdPath: String
        # @param OrgNamePath: <p>ioa用户组织名称路径</p>
        # @type OrgNamePath: String
        # @param Source: <p>ioa关联用户源类型</p>
        # @type Source: Integer
        # @param UserDirName: <p>用户所属目录</p>
        # @type UserDirName: String

        attr_accessor :OrgId, :OrgName, :OrgIdPath, :OrgNamePath, :Source, :UserDirName

        def initialize(orgid=nil, orgname=nil, orgidpath=nil, orgnamepath=nil, source=nil, userdirname=nil)
          @OrgId = orgid
          @OrgName = orgname
          @OrgIdPath = orgidpath
          @OrgNamePath = orgnamepath
          @Source = source
          @UserDirName = userdirname
        end

        def deserialize(params)
          @OrgId = params['OrgId']
          @OrgName = params['OrgName']
          @OrgIdPath = params['OrgIdPath']
          @OrgNamePath = params['OrgNamePath']
          @Source = params['Source']
          @UserDirName = params['UserDirName']
        end
      end

      # ImportExternalDevice请求参数结构体
      class ImportExternalDeviceRequest < TencentCloud::Common::AbstractModel
        # @param DeviceSet: 资产参数列表
        # @type DeviceSet: Array
        # @param AccountId:  资产所属云账号id
        # @type AccountId: Integer

        attr_accessor :DeviceSet, :AccountId

        def initialize(deviceset=nil, accountid=nil)
          @DeviceSet = deviceset
          @AccountId = accountid
        end

        def deserialize(params)
          unless params['DeviceSet'].nil?
            @DeviceSet = []
            params['DeviceSet'].each do |i|
              externaldevice_tmp = ExternalDevice.new
              externaldevice_tmp.deserialize(i)
              @DeviceSet << externaldevice_tmp
            end
          end
          @AccountId = params['AccountId']
        end
      end

      # ImportExternalDevice返回参数结构体
      class ImportExternalDeviceResponse < TencentCloud::Common::AbstractModel
        # @param DeviceIdSet: 资产ID列表
        # @type DeviceIdSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeviceIdSet, :RequestId

        def initialize(deviceidset=nil, requestid=nil)
          @DeviceIdSet = deviceidset
          @RequestId = requestid
        end

        def deserialize(params)
          @DeviceIdSet = params['DeviceIdSet']
          @RequestId = params['RequestId']
        end
      end

      # LDAP配置信息
      class LDAPSetting < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开启LDAP认证，false-不开启，true-开启</p>
        # @type Enable: Boolean
        # @param Ip: <p>服务器地址</p>
        # @type Ip: String
        # @param IpBackup: <p>备用服务器地址</p>
        # @type IpBackup: String
        # @param Port: <p>服务端口</p>
        # @type Port: Integer
        # @param EnableSSL: <p>是否开启SSL，false-不开启，true-开启</p>
        # @type EnableSSL: Boolean
        # @param BaseDN: <p>Base DN</p>
        # @type BaseDN: String
        # @param AdminAccount: <p>管理员账号</p>
        # @type AdminAccount: String
        # @param AttributeUser: <p>用户属性</p>
        # @type AttributeUser: String
        # @param AttributeUserName: <p>用户名属性</p>
        # @type AttributeUserName: String
        # @param AutoSync: <p>自动同步，false-不开启，true-开启</p>
        # @type AutoSync: Boolean
        # @param Overwrite: <p>覆盖用户信息，false-不开启，true-开启</p>
        # @type Overwrite: Boolean
        # @param SyncPeriod: <p>同步周期，30～60000之间的整数</p>
        # @type SyncPeriod: Integer
        # @param SyncAll: <p>是否同步全部，false-不开启，true-开启</p>
        # @type SyncAll: Boolean
        # @param SyncUnitSet: <p>同步OU列表</p>
        # @type SyncUnitSet: Array
        # @param AttributeUnit: <p>组织单元属性</p>
        # @type AttributeUnit: String
        # @param AttributeRealName: <p>用户姓名属性</p>
        # @type AttributeRealName: String
        # @param AttributePhone: <p>手机号属性</p>
        # @type AttributePhone: String
        # @param AttributeEmail: <p>邮箱属性</p>
        # @type AttributeEmail: String
        # @param ResourceId: <p>请求LDAP服务的堡垒机实例</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceId: String
        # @param DomainId: <p>网络域Id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DomainId: String

        attr_accessor :Enable, :Ip, :IpBackup, :Port, :EnableSSL, :BaseDN, :AdminAccount, :AttributeUser, :AttributeUserName, :AutoSync, :Overwrite, :SyncPeriod, :SyncAll, :SyncUnitSet, :AttributeUnit, :AttributeRealName, :AttributePhone, :AttributeEmail, :ResourceId, :DomainId

        def initialize(enable=nil, ip=nil, ipbackup=nil, port=nil, enablessl=nil, basedn=nil, adminaccount=nil, attributeuser=nil, attributeusername=nil, autosync=nil, overwrite=nil, syncperiod=nil, syncall=nil, syncunitset=nil, attributeunit=nil, attributerealname=nil, attributephone=nil, attributeemail=nil, resourceid=nil, domainid=nil)
          @Enable = enable
          @Ip = ip
          @IpBackup = ipbackup
          @Port = port
          @EnableSSL = enablessl
          @BaseDN = basedn
          @AdminAccount = adminaccount
          @AttributeUser = attributeuser
          @AttributeUserName = attributeusername
          @AutoSync = autosync
          @Overwrite = overwrite
          @SyncPeriod = syncperiod
          @SyncAll = syncall
          @SyncUnitSet = syncunitset
          @AttributeUnit = attributeunit
          @AttributeRealName = attributerealname
          @AttributePhone = attributephone
          @AttributeEmail = attributeemail
          @ResourceId = resourceid
          @DomainId = domainid
        end

        def deserialize(params)
          @Enable = params['Enable']
          @Ip = params['Ip']
          @IpBackup = params['IpBackup']
          @Port = params['Port']
          @EnableSSL = params['EnableSSL']
          @BaseDN = params['BaseDN']
          @AdminAccount = params['AdminAccount']
          @AttributeUser = params['AttributeUser']
          @AttributeUserName = params['AttributeUserName']
          @AutoSync = params['AutoSync']
          @Overwrite = params['Overwrite']
          @SyncPeriod = params['SyncPeriod']
          @SyncAll = params['SyncAll']
          @SyncUnitSet = params['SyncUnitSet']
          @AttributeUnit = params['AttributeUnit']
          @AttributeRealName = params['AttributeRealName']
          @AttributePhone = params['AttributePhone']
          @AttributeEmail = params['AttributeEmail']
          @ResourceId = params['ResourceId']
          @DomainId = params['DomainId']
        end
      end

      # 登录日志
      class LoginEvent < TencentCloud::Common::AbstractModel
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param RealName: <p>姓名</p>
        # @type RealName: String
        # @param Time: <p>操作时间</p>
        # @type Time: String
        # @param SourceIp: <p>来源IP</p>
        # @type SourceIp: String
        # @param Entry: <p>登录入口：1-字符界面,2-图形界面，3-web页面, 4-API</p>
        # @type Entry: Integer
        # @param Result: <p>操作结果</p><p>枚举值：</p><ul><li>1： 成功</li><li>2： 失败</li><li>3： 失败（账号已锁定）</li></ul>
        # @type Result: Integer

        attr_accessor :UserName, :RealName, :Time, :SourceIp, :Entry, :Result

        def initialize(username=nil, realname=nil, time=nil, sourceip=nil, entry=nil, result=nil)
          @UserName = username
          @RealName = realname
          @Time = time
          @SourceIp = sourceip
          @Entry = entry
          @Result = result
        end

        def deserialize(params)
          @UserName = params['UserName']
          @RealName = params['RealName']
          @Time = params['Time']
          @SourceIp = params['SourceIp']
          @Entry = params['Entry']
          @Result = params['Result']
        end
      end

      # 登录安全设置
      class LoginSetting < TencentCloud::Common::AbstractModel
        # @param TimeOut: <p>登录会话超时时间</p><p>取值范围：[10, 1440]</p><p>单位：分</p><p>该字段准备废弃，推荐使用Timeout</p>
        # @type TimeOut: Integer
        # @param LockThreshold: <p>连续密码错误次数，超过锁定账号，3-5</p>
        # @type LockThreshold: Integer
        # @param LockTime: <p>账号锁定时长，10分钟，20分钟，30分钟</p>
        # @type LockTime: Integer
        # @param InactiveUserLock: <p>用户多少天不活跃，账号自动锁定</p>
        # @type InactiveUserLock: Integer
        # @param EnableSingleLogin: <p>运维账号单点登录开关：0-关闭，1-开启</p>
        # @type EnableSingleLogin: Integer
        # @param EnableDeviceFingerprintVerify: <p>主机指纹校验开关</p><p>枚举值：</p><ul><li>0： 关闭</li><li>1： 开启</li></ul>
        # @type EnableDeviceFingerprintVerify: Integer
        # @param Timeout: <p>登录会话超时时间</p><p>取值范围：[10, 1440]</p><p>单位：分</p>
        # @type Timeout: Integer

        attr_accessor :TimeOut, :LockThreshold, :LockTime, :InactiveUserLock, :EnableSingleLogin, :EnableDeviceFingerprintVerify, :Timeout

        def initialize(timeout=nil, lockthreshold=nil, locktime=nil, inactiveuserlock=nil, enablesinglelogin=nil, enabledevicefingerprintverify=nil, timeout=nil)
          @TimeOut = timeout
          @LockThreshold = lockthreshold
          @LockTime = locktime
          @InactiveUserLock = inactiveuserlock
          @EnableSingleLogin = enablesinglelogin
          @EnableDeviceFingerprintVerify = enabledevicefingerprintverify
          @Timeout = timeout
        end

        def deserialize(params)
          @TimeOut = params['TimeOut']
          @LockThreshold = params['LockThreshold']
          @LockTime = params['LockTime']
          @InactiveUserLock = params['InactiveUserLock']
          @EnableSingleLogin = params['EnableSingleLogin']
          @EnableDeviceFingerprintVerify = params['EnableDeviceFingerprintVerify']
          @Timeout = params['Timeout']
        end
      end

      # ModifyAccessWhiteListAutoStatus请求参数结构体
      class ModifyAccessWhiteListAutoStatusRequest < TencentCloud::Common::AbstractModel
        # @param AllowAuto: <p>是否放开自动添加IP</p><p>枚举值：</p><ul><li>true： 放开</li><li>false： 不放开</li></ul>
        # @type AllowAuto: Boolean

        attr_accessor :AllowAuto

        def initialize(allowauto=nil)
          @AllowAuto = allowauto
        end

        def deserialize(params)
          @AllowAuto = params['AllowAuto']
        end
      end

      # ModifyAccessWhiteListAutoStatus返回参数结构体
      class ModifyAccessWhiteListAutoStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAccessWhiteListRule请求参数结构体
      class ModifyAccessWhiteListRuleRequest < TencentCloud::Common::AbstractModel
        # @param Id: 白名单规则ID
        # @type Id: Integer
        # @param Source: ip或网段信息，如10.10.10.1或10.10.10.0/24，最大长度40字节
        # @type Source: String
        # @param Remark: 备注信息，最大长度64字符。
        # @type Remark: String

        attr_accessor :Id, :Source, :Remark

        def initialize(id=nil, source=nil, remark=nil)
          @Id = id
          @Source = source
          @Remark = remark
        end

        def deserialize(params)
          @Id = params['Id']
          @Source = params['Source']
          @Remark = params['Remark']
        end
      end

      # ModifyAccessWhiteListRule返回参数结构体
      class ModifyAccessWhiteListRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAccessWhiteListStatus请求参数结构体
      class ModifyAccessWhiteListStatusRequest < TencentCloud::Common::AbstractModel
        # @param AllowAny: true：放开全部来源IP；false：不放开全部来源IP
        # @type AllowAny: Boolean

        attr_accessor :AllowAny

        def initialize(allowany=nil)
          @AllowAny = allowany
        end

        def deserialize(params)
          @AllowAny = params['AllowAny']
        end
      end

      # ModifyAccessWhiteListStatus返回参数结构体
      class ModifyAccessWhiteListStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAcl请求参数结构体
      class ModifyAclRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>访问权限名称，最大32字符，不能包含空白字符</p>
        # @type Name: String
        # @param AllowDiskRedirect: <p>是否开启磁盘映射</p>
        # @type AllowDiskRedirect: Boolean
        # @param AllowAnyAccount: <p>是否允许任意账号登录</p>
        # @type AllowAnyAccount: Boolean
        # @param Id: <p>访问权限ID</p>
        # @type Id: Integer
        # @param AllowClipFileUp: <p>是否开启剪贴板文件上行，不传时默认为false</p>
        # @type AllowClipFileUp: Boolean
        # @param AllowClipFileDown: <p>是否开启剪贴板文件下行，不传时默认为false</p>
        # @type AllowClipFileDown: Boolean
        # @param AllowClipTextUp: <p>是否开启剪贴板文本（含图片）上行，不传时默认为false</p>
        # @type AllowClipTextUp: Boolean
        # @param AllowClipTextDown: <p>是否开启剪贴板文本（含图片）下行，不传时默认为false</p>
        # @type AllowClipTextDown: Boolean
        # @param AllowFileUp: <p>是否开启文件传输上传，不传时默认为false</p>
        # @type AllowFileUp: Boolean
        # @param MaxFileUpSize: <p>文件传输上传大小限制（预留参数，目前暂未使用），不传时默认为0</p><p>单位：Byte</p>
        # @type MaxFileUpSize: Integer
        # @param AllowFileDown: <p>是否开启文件传输下载，不传时默认为false</p>
        # @type AllowFileDown: Boolean
        # @param MaxFileDownSize: <p>文件传输下载大小限制（预留参数，目前暂未使用），不传时默认为0</p><p>单位：Byte</p>
        # @type MaxFileDownSize: Integer
        # @param UserIdSet: <p>关联的用户ID</p>
        # @type UserIdSet: Array
        # @param UserGroupIdSet: <p>关联的用户组ID</p>
        # @type UserGroupIdSet: Array
        # @param DeviceIdSet: <p>关联的资产ID</p>
        # @type DeviceIdSet: Array
        # @param AppAssetIdSet: <p>关联的应用资产ID集合，不传时表示不选择任何应用资产</p>
        # @type AppAssetIdSet: Array
        # @param DeviceGroupIdSet: <p>关联的资产组ID，不传时表示不选择任何资产组</p>
        # @type DeviceGroupIdSet: Array
        # @param AccountSet: <p>关联的资产账号，不传时表示不选择任何资产账号</p>
        # @type AccountSet: Array
        # @param CmdTemplateIdSet: <p>关联的高危命令模板ID，不传时表示不选择任何模板</p>
        # @type CmdTemplateIdSet: Array
        # @param ACTemplateIdSet: <p>关联高危DB模板ID，不传时表示不选择任何模板</p>
        # @type ACTemplateIdSet: Array
        # @param AllowDiskFileUp: <p>是否开启 RDP 磁盘映射文件上传，不传时默认为false</p>
        # @type AllowDiskFileUp: Boolean
        # @param AllowDiskFileDown: <p>是否开启 RDP 磁盘映射文件下载，不传时默认为false</p>
        # @type AllowDiskFileDown: Boolean
        # @param AllowShellFileUp: <p>是否开启rz sz文件上传，不传时默认为false</p>
        # @type AllowShellFileUp: Boolean
        # @param AllowShellFileDown: <p>是否开启rz sz文件下载，不传时默认为false</p>
        # @type AllowShellFileDown: Boolean
        # @param AllowFileDel: <p>是否开启 SFTP 文件删除，不传时默认为false</p>
        # @type AllowFileDel: Boolean
        # @param ValidateFrom: <p>访问权限生效时间，如:&quot;2021-09-22T00:00:00+00:00&quot;<br>生效、失效时间不填则访问权限长期有效</p>
        # @type ValidateFrom: String
        # @param ValidateTo: <p>访问权限失效时间，如:&quot;2021-09-23T00:00:00+00:00&quot;<br>生效、失效时间不填则访问权限长期有效</p>
        # @type ValidateTo: String
        # @param DepartmentId: <p>权限所属部门的ID，如：1.2.3</p>
        # @type DepartmentId: String
        # @param AllowAccessCredential: <p>是否允许使用访问串，不传时默认为true</p>
        # @type AllowAccessCredential: Boolean
        # @param AllowKeyboardLogger: <p>是否允许键盘记录，不传时默认为false</p>
        # @type AllowKeyboardLogger: Boolean
        # @param MaxAccessCredentialDuration: <p>访问串有效期最大时长，秒数，允许使用访问串时需大于0且必须为86400整数倍，不传时默认为9999天对应的秒数</p>
        # @type MaxAccessCredentialDuration: Integer

        attr_accessor :Name, :AllowDiskRedirect, :AllowAnyAccount, :Id, :AllowClipFileUp, :AllowClipFileDown, :AllowClipTextUp, :AllowClipTextDown, :AllowFileUp, :MaxFileUpSize, :AllowFileDown, :MaxFileDownSize, :UserIdSet, :UserGroupIdSet, :DeviceIdSet, :AppAssetIdSet, :DeviceGroupIdSet, :AccountSet, :CmdTemplateIdSet, :ACTemplateIdSet, :AllowDiskFileUp, :AllowDiskFileDown, :AllowShellFileUp, :AllowShellFileDown, :AllowFileDel, :ValidateFrom, :ValidateTo, :DepartmentId, :AllowAccessCredential, :AllowKeyboardLogger, :MaxAccessCredentialDuration

        def initialize(name=nil, allowdiskredirect=nil, allowanyaccount=nil, id=nil, allowclipfileup=nil, allowclipfiledown=nil, allowcliptextup=nil, allowcliptextdown=nil, allowfileup=nil, maxfileupsize=nil, allowfiledown=nil, maxfiledownsize=nil, useridset=nil, usergroupidset=nil, deviceidset=nil, appassetidset=nil, devicegroupidset=nil, accountset=nil, cmdtemplateidset=nil, actemplateidset=nil, allowdiskfileup=nil, allowdiskfiledown=nil, allowshellfileup=nil, allowshellfiledown=nil, allowfiledel=nil, validatefrom=nil, validateto=nil, departmentid=nil, allowaccesscredential=nil, allowkeyboardlogger=nil, maxaccesscredentialduration=nil)
          @Name = name
          @AllowDiskRedirect = allowdiskredirect
          @AllowAnyAccount = allowanyaccount
          @Id = id
          @AllowClipFileUp = allowclipfileup
          @AllowClipFileDown = allowclipfiledown
          @AllowClipTextUp = allowcliptextup
          @AllowClipTextDown = allowcliptextdown
          @AllowFileUp = allowfileup
          @MaxFileUpSize = maxfileupsize
          @AllowFileDown = allowfiledown
          @MaxFileDownSize = maxfiledownsize
          @UserIdSet = useridset
          @UserGroupIdSet = usergroupidset
          @DeviceIdSet = deviceidset
          @AppAssetIdSet = appassetidset
          @DeviceGroupIdSet = devicegroupidset
          @AccountSet = accountset
          @CmdTemplateIdSet = cmdtemplateidset
          @ACTemplateIdSet = actemplateidset
          @AllowDiskFileUp = allowdiskfileup
          @AllowDiskFileDown = allowdiskfiledown
          @AllowShellFileUp = allowshellfileup
          @AllowShellFileDown = allowshellfiledown
          @AllowFileDel = allowfiledel
          @ValidateFrom = validatefrom
          @ValidateTo = validateto
          @DepartmentId = departmentid
          @AllowAccessCredential = allowaccesscredential
          @AllowKeyboardLogger = allowkeyboardlogger
          @MaxAccessCredentialDuration = maxaccesscredentialduration
        end

        def deserialize(params)
          @Name = params['Name']
          @AllowDiskRedirect = params['AllowDiskRedirect']
          @AllowAnyAccount = params['AllowAnyAccount']
          @Id = params['Id']
          @AllowClipFileUp = params['AllowClipFileUp']
          @AllowClipFileDown = params['AllowClipFileDown']
          @AllowClipTextUp = params['AllowClipTextUp']
          @AllowClipTextDown = params['AllowClipTextDown']
          @AllowFileUp = params['AllowFileUp']
          @MaxFileUpSize = params['MaxFileUpSize']
          @AllowFileDown = params['AllowFileDown']
          @MaxFileDownSize = params['MaxFileDownSize']
          @UserIdSet = params['UserIdSet']
          @UserGroupIdSet = params['UserGroupIdSet']
          @DeviceIdSet = params['DeviceIdSet']
          @AppAssetIdSet = params['AppAssetIdSet']
          @DeviceGroupIdSet = params['DeviceGroupIdSet']
          @AccountSet = params['AccountSet']
          @CmdTemplateIdSet = params['CmdTemplateIdSet']
          @ACTemplateIdSet = params['ACTemplateIdSet']
          @AllowDiskFileUp = params['AllowDiskFileUp']
          @AllowDiskFileDown = params['AllowDiskFileDown']
          @AllowShellFileUp = params['AllowShellFileUp']
          @AllowShellFileDown = params['AllowShellFileDown']
          @AllowFileDel = params['AllowFileDel']
          @ValidateFrom = params['ValidateFrom']
          @ValidateTo = params['ValidateTo']
          @DepartmentId = params['DepartmentId']
          @AllowAccessCredential = params['AllowAccessCredential']
          @AllowKeyboardLogger = params['AllowKeyboardLogger']
          @MaxAccessCredentialDuration = params['MaxAccessCredentialDuration']
        end
      end

      # ModifyAcl返回参数结构体
      class ModifyAclResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAssetSyncFlag请求参数结构体
      class ModifyAssetSyncFlagRequest < TencentCloud::Common::AbstractModel
        # @param AutoSync: 是否开启资产自动同步，false-不开启，true-开启
        # @type AutoSync: Boolean

        attr_accessor :AutoSync

        def initialize(autosync=nil)
          @AutoSync = autosync
        end

        def deserialize(params)
          @AutoSync = params['AutoSync']
        end
      end

      # ModifyAssetSyncFlag返回参数结构体
      class ModifyAssetSyncFlagResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAuthModeSetting请求参数结构体
      class ModifyAuthModeSettingRequest < TencentCloud::Common::AbstractModel
        # @param AuthMode: 双因子认证，0-不开启（暂停使用），1-OTP，2-短信，3-USB Key（只有ResourceType=1且AuthModeGM不传时有效，其他情况不能为3）
        # 备注：AuthMode和AuthModeGM至少有一个有效传参
        # @type AuthMode: Integer
        # @param AuthModeGM: 国密双因子认证，0-不开启（暂停使用），1-OTP，2-短信，3-USB Key
        # 备注：AuthMode和AuthModeGM至少有一个有效传参，AuthModeGM优先级高于ResourceType
        # @type AuthModeGM: Integer
        # @param ResourceType: 资源类型，0：普通（暂停使用，由AuthMode和AuthModeGM传参决定） 1：国密
        # @type ResourceType: Integer

        attr_accessor :AuthMode, :AuthModeGM, :ResourceType

        def initialize(authmode=nil, authmodegm=nil, resourcetype=nil)
          @AuthMode = authmode
          @AuthModeGM = authmodegm
          @ResourceType = resourcetype
        end

        def deserialize(params)
          @AuthMode = params['AuthMode']
          @AuthModeGM = params['AuthModeGM']
          @ResourceType = params['ResourceType']
        end
      end

      # ModifyAuthModeSetting返回参数结构体
      class ModifyAuthModeSettingResponse < TencentCloud::Common::AbstractModel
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

      # ModifyChangePwdTask请求参数结构体
      class ModifyChangePwdTaskRequest < TencentCloud::Common::AbstractModel
        # @param OperationId: <p>改密任务id</p>
        # @type OperationId: String
        # @param DeviceIdSet: <p>改密资产id列表</p>
        # @type DeviceIdSet: Array
        # @param AccountSet: <p>改密资产的账号列表</p>
        # @type AccountSet: Array
        # @param ModifyType: <p>修改类型：1：修改任务信息  2：关联任务资产账号</p>
        # @type ModifyType: Integer
        # @param ChangeMethod: <p>改密方式。1：使用执行账号修改密码；2：修改自身密码</p>
        # @type ChangeMethod: Integer
        # @param AuthGenerationStrategy: <p>密码生成方式。 1:自动生成相同密码 2:自动生成不同密码 3:手动指定相同密码</p>
        # @type AuthGenerationStrategy: Integer
        # @param TaskName: <p>任务名称</p>
        # @type TaskName: String
        # @param DepartmentId: <p>所属部门ID，&quot;1,2,3&quot;</p>
        # @type DepartmentId: String
        # @param RunAccount: <p>任务的执行账号</p>
        # @type RunAccount: String
        # @param Password: <p>密码，手动指定密码时必传。</p>
        # @type Password: String
        # @param PasswordLength: <p>密码限制长度，自动生成密码必传。</p>
        # @type PasswordLength: Integer
        # @param SmallLetter: <p>密码包含小写字母，0：否，1：是。</p>
        # @type SmallLetter: Integer
        # @param BigLetter: <p>密码包含大写字母，0：否，1：是。</p>
        # @type BigLetter: Integer
        # @param Digit: <p>密码包含数字，0：否，1：是。</p>
        # @type Digit: Integer
        # @param Symbol: <p>密码包含的特殊字符（base64编码），包含：^[-_#();%~!+=]*$</p>
        # @type Symbol: String
        # @param CompleteNotify: <p>改密完成通知。0：不通知 1：通知</p>
        # @type CompleteNotify: Integer
        # @param NotifyEmails: <p>通知邮箱</p>
        # @type NotifyEmails: Array
        # @param FilePassword: <p>加密压缩文件密码</p>
        # @type FilePassword: String
        # @param Type: <p>任务类型， 4：手工执行  5：周期自动执行</p>
        # @type Type: Integer
        # @param Period: <p>周期任务周期，单位天（大于等于 1，小于等于 365）</p>
        # @type Period: Integer
        # @param FirstTime: <p>周期任务首次执行时间</p>
        # @type FirstTime: String
        # @param Category: <p>改密任务类别</p><p>枚举值：</p><ul><li>0： Linux 类型改密任务</li><li>1： Windows 类型改密任务</li></ul><p>默认值：0</p>
        # @type Category: Integer
        # @param Protocol: <p>改密任务协议类型</p><p>枚举值：</p><ul><li>0： 未定义，Linux 改密任务类型默认值</li><li>1： Windows OpenSSH 协议</li></ul><p>默认值：0</p>
        # @type Protocol: Integer
        # @param Port: <p>改密协议端口号，Linux 改密类型协议端口号需设置为0</p><p>取值范围：[0, 65535]</p><p>默认值：0</p>
        # @type Port: Integer

        attr_accessor :OperationId, :DeviceIdSet, :AccountSet, :ModifyType, :ChangeMethod, :AuthGenerationStrategy, :TaskName, :DepartmentId, :RunAccount, :Password, :PasswordLength, :SmallLetter, :BigLetter, :Digit, :Symbol, :CompleteNotify, :NotifyEmails, :FilePassword, :Type, :Period, :FirstTime, :Category, :Protocol, :Port

        def initialize(operationid=nil, deviceidset=nil, accountset=nil, modifytype=nil, changemethod=nil, authgenerationstrategy=nil, taskname=nil, departmentid=nil, runaccount=nil, password=nil, passwordlength=nil, smallletter=nil, bigletter=nil, digit=nil, symbol=nil, completenotify=nil, notifyemails=nil, filepassword=nil, type=nil, period=nil, firsttime=nil, category=nil, protocol=nil, port=nil)
          @OperationId = operationid
          @DeviceIdSet = deviceidset
          @AccountSet = accountset
          @ModifyType = modifytype
          @ChangeMethod = changemethod
          @AuthGenerationStrategy = authgenerationstrategy
          @TaskName = taskname
          @DepartmentId = departmentid
          @RunAccount = runaccount
          @Password = password
          @PasswordLength = passwordlength
          @SmallLetter = smallletter
          @BigLetter = bigletter
          @Digit = digit
          @Symbol = symbol
          @CompleteNotify = completenotify
          @NotifyEmails = notifyemails
          @FilePassword = filepassword
          @Type = type
          @Period = period
          @FirstTime = firsttime
          @Category = category
          @Protocol = protocol
          @Port = port
        end

        def deserialize(params)
          @OperationId = params['OperationId']
          @DeviceIdSet = params['DeviceIdSet']
          @AccountSet = params['AccountSet']
          @ModifyType = params['ModifyType']
          @ChangeMethod = params['ChangeMethod']
          @AuthGenerationStrategy = params['AuthGenerationStrategy']
          @TaskName = params['TaskName']
          @DepartmentId = params['DepartmentId']
          @RunAccount = params['RunAccount']
          @Password = params['Password']
          @PasswordLength = params['PasswordLength']
          @SmallLetter = params['SmallLetter']
          @BigLetter = params['BigLetter']
          @Digit = params['Digit']
          @Symbol = params['Symbol']
          @CompleteNotify = params['CompleteNotify']
          @NotifyEmails = params['NotifyEmails']
          @FilePassword = params['FilePassword']
          @Type = params['Type']
          @Period = params['Period']
          @FirstTime = params['FirstTime']
          @Category = params['Category']
          @Protocol = params['Protocol']
          @Port = params['Port']
        end
      end

      # ModifyChangePwdTask返回参数结构体
      class ModifyChangePwdTaskResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCmdTemplate请求参数结构体
      class ModifyCmdTemplateRequest < TencentCloud::Common::AbstractModel
        # @param Name: 模板名，最长32字符，不能包含空白字符
        # @type Name: String
        # @param CmdList: 命令列表，\n分隔，最长32768字节
        # @type CmdList: String
        # @param Id: 命令模板ID
        # @type Id: Integer
        # @param Encoding: CmdList字段前端是否base64传值。
        # 0：否，1：是
        # @type Encoding: Integer
        # @param Type: 命令模板类型 1-内置模板 2-自定义模板
        # @type Type: Integer

        attr_accessor :Name, :CmdList, :Id, :Encoding, :Type

        def initialize(name=nil, cmdlist=nil, id=nil, encoding=nil, type=nil)
          @Name = name
          @CmdList = cmdlist
          @Id = id
          @Encoding = encoding
          @Type = type
        end

        def deserialize(params)
          @Name = params['Name']
          @CmdList = params['CmdList']
          @Id = params['Id']
          @Encoding = params['Encoding']
          @Type = params['Type']
        end
      end

      # ModifyCmdTemplate返回参数结构体
      class ModifyCmdTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDeviceGroup请求参数结构体
      class ModifyDeviceGroupRequest < TencentCloud::Common::AbstractModel
        # @param Name: 资产组名，最大长度32字符，不能为空
        # @type Name: String
        # @param Id: 资产组ID
        # @type Id: Integer
        # @param DepartmentId: 资产组所属部门ID，如：1.2.3
        # @type DepartmentId: String

        attr_accessor :Name, :Id, :DepartmentId

        def initialize(name=nil, id=nil, departmentid=nil)
          @Name = name
          @Id = id
          @DepartmentId = departmentid
        end

        def deserialize(params)
          @Name = params['Name']
          @Id = params['Id']
          @DepartmentId = params['DepartmentId']
        end
      end

      # ModifyDeviceGroup返回参数结构体
      class ModifyDeviceGroupResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDevice请求参数结构体
      class ModifyDeviceRequest < TencentCloud::Common::AbstractModel
        # @param Id: 资产记录ID
        # @type Id: Integer
        # @param Port: 管理端口
        # @type Port: Integer
        # @param GroupIdSet: 资产所属组ID集合
        # @type GroupIdSet: Array
        # @param DepartmentId: 资产所属部门ID
        # @type DepartmentId: String
        # @param DomainId: 网络域Id
        # @type DomainId: String

        attr_accessor :Id, :Port, :GroupIdSet, :DepartmentId, :DomainId

        def initialize(id=nil, port=nil, groupidset=nil, departmentid=nil, domainid=nil)
          @Id = id
          @Port = port
          @GroupIdSet = groupidset
          @DepartmentId = departmentid
          @DomainId = domainid
        end

        def deserialize(params)
          @Id = params['Id']
          @Port = params['Port']
          @GroupIdSet = params['GroupIdSet']
          @DepartmentId = params['DepartmentId']
          @DomainId = params['DomainId']
        end
      end

      # ModifyDevice返回参数结构体
      class ModifyDeviceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLDAPSetting请求参数结构体
      class ModifyLDAPSettingRequest < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开启LDAP认证，false-不开启，true-开启</p>
        # @type Enable: Boolean
        # @param Ip: <p>服务器地址</p>
        # @type Ip: String
        # @param IpBackup: <p>备用服务器地址</p>
        # @type IpBackup: String
        # @param Port: <p>服务端口</p>
        # @type Port: Integer
        # @param EnableSSL: <p>是否开启SSL，false-不开启，true-开启</p>
        # @type EnableSSL: Boolean
        # @param BaseDN: <p>Base DN</p>
        # @type BaseDN: String
        # @param AdminAccount: <p>管理员账号</p>
        # @type AdminAccount: String
        # @param AdminPassword: <p>管理员密码</p>
        # @type AdminPassword: String
        # @param AttributeUser: <p>用户属性</p>
        # @type AttributeUser: String
        # @param AttributeUserName: <p>用户名属性</p>
        # @type AttributeUserName: String
        # @param AutoSync: <p>自动同步，false-不开启，true-开启</p>
        # @type AutoSync: Boolean
        # @param Overwrite: <p>覆盖用户信息，false-不开启，true-开启</p>
        # @type Overwrite: Boolean
        # @param SyncPeriod: <p>同步周期</p><p>取值范围：[30, 60000]</p><p>单位：分</p>
        # @type SyncPeriod: Integer
        # @param SyncAll: <p>是否同步全部，false-不开启，true-开启</p>
        # @type SyncAll: Boolean
        # @param SyncUnitSet: <p>同步OU列表，SyncAll为false时必传</p>
        # @type SyncUnitSet: Array
        # @param AttributeUnit: <p>组织单元属性</p>
        # @type AttributeUnit: String
        # @param AttributeRealName: <p>用户姓名属性</p>
        # @type AttributeRealName: String
        # @param AttributePhone: <p>手机号属性</p>
        # @type AttributePhone: String
        # @param AttributeEmail: <p>邮箱属性</p>
        # @type AttributeEmail: String
        # @param DomainId: <p>网络域Id</p>
        # @type DomainId: String
        # @param ResourceId: <p>堡垒机实例ID</p>
        # @type ResourceId: String

        attr_accessor :Enable, :Ip, :IpBackup, :Port, :EnableSSL, :BaseDN, :AdminAccount, :AdminPassword, :AttributeUser, :AttributeUserName, :AutoSync, :Overwrite, :SyncPeriod, :SyncAll, :SyncUnitSet, :AttributeUnit, :AttributeRealName, :AttributePhone, :AttributeEmail, :DomainId, :ResourceId

        def initialize(enable=nil, ip=nil, ipbackup=nil, port=nil, enablessl=nil, basedn=nil, adminaccount=nil, adminpassword=nil, attributeuser=nil, attributeusername=nil, autosync=nil, overwrite=nil, syncperiod=nil, syncall=nil, syncunitset=nil, attributeunit=nil, attributerealname=nil, attributephone=nil, attributeemail=nil, domainid=nil, resourceid=nil)
          @Enable = enable
          @Ip = ip
          @IpBackup = ipbackup
          @Port = port
          @EnableSSL = enablessl
          @BaseDN = basedn
          @AdminAccount = adminaccount
          @AdminPassword = adminpassword
          @AttributeUser = attributeuser
          @AttributeUserName = attributeusername
          @AutoSync = autosync
          @Overwrite = overwrite
          @SyncPeriod = syncperiod
          @SyncAll = syncall
          @SyncUnitSet = syncunitset
          @AttributeUnit = attributeunit
          @AttributeRealName = attributerealname
          @AttributePhone = attributephone
          @AttributeEmail = attributeemail
          @DomainId = domainid
          @ResourceId = resourceid
        end

        def deserialize(params)
          @Enable = params['Enable']
          @Ip = params['Ip']
          @IpBackup = params['IpBackup']
          @Port = params['Port']
          @EnableSSL = params['EnableSSL']
          @BaseDN = params['BaseDN']
          @AdminAccount = params['AdminAccount']
          @AdminPassword = params['AdminPassword']
          @AttributeUser = params['AttributeUser']
          @AttributeUserName = params['AttributeUserName']
          @AutoSync = params['AutoSync']
          @Overwrite = params['Overwrite']
          @SyncPeriod = params['SyncPeriod']
          @SyncAll = params['SyncAll']
          @SyncUnitSet = params['SyncUnitSet']
          @AttributeUnit = params['AttributeUnit']
          @AttributeRealName = params['AttributeRealName']
          @AttributePhone = params['AttributePhone']
          @AttributeEmail = params['AttributeEmail']
          @DomainId = params['DomainId']
          @ResourceId = params['ResourceId']
        end
      end

      # ModifyLDAPSetting返回参数结构体
      class ModifyLDAPSettingResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOAuthSetting请求参数结构体
      class ModifyOAuthSettingRequest < TencentCloud::Common::AbstractModel
        # @param Enable: 是否开启OAuth认证，false-不开启，true-开启。
        # @type Enable: Boolean
        # @param AuthMethod: OAuth认证方式。
        # @type AuthMethod: String
        # @param ClientId: OAuth认证客户端Id
        # @type ClientId: String
        # @param ClientSecret: OAuth认证客户端密钥
        # @type ClientSecret: String
        # @param CodeUrl: 获取OAuth认证授权码URL
        # @type CodeUrl: String
        # @param TokenUrl: 获取OAuth令牌URL
        # @type TokenUrl: String
        # @param UserInfoUrl: 获取OAuth用户信息URL
        # @type UserInfoUrl: String
        # @param Scopes: 使用Okta认证时指定范围。为空时默认使用 openid、profile、email。
        # @type Scopes: Array

        attr_accessor :Enable, :AuthMethod, :ClientId, :ClientSecret, :CodeUrl, :TokenUrl, :UserInfoUrl, :Scopes

        def initialize(enable=nil, authmethod=nil, clientid=nil, clientsecret=nil, codeurl=nil, tokenurl=nil, userinfourl=nil, scopes=nil)
          @Enable = enable
          @AuthMethod = authmethod
          @ClientId = clientid
          @ClientSecret = clientsecret
          @CodeUrl = codeurl
          @TokenUrl = tokenurl
          @UserInfoUrl = userinfourl
          @Scopes = scopes
        end

        def deserialize(params)
          @Enable = params['Enable']
          @AuthMethod = params['AuthMethod']
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
          @CodeUrl = params['CodeUrl']
          @TokenUrl = params['TokenUrl']
          @UserInfoUrl = params['UserInfoUrl']
          @Scopes = params['Scopes']
        end
      end

      # ModifyOAuthSetting返回参数结构体
      class ModifyOAuthSettingResponse < TencentCloud::Common::AbstractModel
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

      # ModifyOperationTask请求参数结构体
      class ModifyOperationTaskRequest < TencentCloud::Common::AbstractModel
        # @param Id: 任务Id
        # @type Id: Integer
        # @param Name: 任务名称
        # @type Name: String
        # @param Type: 任务类型, 1 - 手工执行, 2 - 周期性自动执行
        # @type Type: Integer
        # @param Account: 执行账号
        # @type Account: String
        # @param Timeout: 超时时间,单位秒
        # @type Timeout: Integer
        # @param Script: 执行脚本内容
        # @type Script: String
        # @param DeviceIdSet: 执行主机集合，满足条件以下三个条件：1. 资产绑定可用的专业版或国密版堡垒机服务；2、资产类型为linux资产；3、用户具有资产权限，且资产添加了指定执行账号
        # @type DeviceIdSet: Array
        # @param Period: 执行间隔，单位天. 手工执行时无需传入
        # @type Period: Integer
        # @param FirstTime: 首次执行日期，默认1970-01-01T08:00:01+08:00,手工执行时无需传入
        # @type FirstTime: String
        # @param Encoding: Script参数是否需要进行base64编码后传递，1-需要进行base64编码后传递，非1值-不需要进行base64编码后传递
        # @type Encoding: Integer

        attr_accessor :Id, :Name, :Type, :Account, :Timeout, :Script, :DeviceIdSet, :Period, :FirstTime, :Encoding

        def initialize(id=nil, name=nil, type=nil, account=nil, timeout=nil, script=nil, deviceidset=nil, period=nil, firsttime=nil, encoding=nil)
          @Id = id
          @Name = name
          @Type = type
          @Account = account
          @Timeout = timeout
          @Script = script
          @DeviceIdSet = deviceidset
          @Period = period
          @FirstTime = firsttime
          @Encoding = encoding
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Type = params['Type']
          @Account = params['Account']
          @Timeout = params['Timeout']
          @Script = params['Script']
          @DeviceIdSet = params['DeviceIdSet']
          @Period = params['Period']
          @FirstTime = params['FirstTime']
          @Encoding = params['Encoding']
        end
      end

      # ModifyOperationTask返回参数结构体
      class ModifyOperationTaskResponse < TencentCloud::Common::AbstractModel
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

      # ModifyReconnectionSetting请求参数结构体
      class ModifyReconnectionSettingRequest < TencentCloud::Common::AbstractModel
        # @param ReconnectionMaxCount: 重试次数,取值范围：0-20
        # @type ReconnectionMaxCount: Integer
        # @param Enable: true：限制重连次数，false：不限制重连次数
        # @type Enable: Boolean

        attr_accessor :ReconnectionMaxCount, :Enable

        def initialize(reconnectionmaxcount=nil, enable=nil)
          @ReconnectionMaxCount = reconnectionmaxcount
          @Enable = enable
        end

        def deserialize(params)
          @ReconnectionMaxCount = params['ReconnectionMaxCount']
          @Enable = params['Enable']
        end
      end

      # ModifyReconnectionSetting返回参数结构体
      class ModifyReconnectionSettingResponse < TencentCloud::Common::AbstractModel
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

      # ModifyResource请求参数结构体
      class ModifyResourceRequest < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>需要开通服务的资源ID</p>
        # @type ResourceId: String
        # @param Status: <p>状态</p>
        # @type Status: String
        # @param ResourceEdition: <p>实例版本</p>
        # @type ResourceEdition: String
        # @param ResourceNode: <p>资源节点数</p>
        # @type ResourceNode: Integer
        # @param AutoRenewFlag: <p>自动续费</p>
        # @type AutoRenewFlag: Integer
        # @param PackageBandwidth: <p>带宽扩展包个数(4M)</p>
        # @type PackageBandwidth: Integer
        # @param PackageNode: <p>授权点数扩展包个数(50点)</p>
        # @type PackageNode: Integer
        # @param LogDelivery: <p>日志投递</p>
        # @type LogDelivery: Integer
        # @param IOAResource: <p>零信任堡垒机功能包</p><p>枚举值：</p><ul><li>0： 不开通</li><li>1： 付费版（含 20 用户 / 10Mbps 带宽）</li></ul><p>默认值：0</p>
        # @type IOAResource: Integer
        # @param PackageIOAUserCount: <p>零信任用户扩展包，1 个 = 20 用户</p><p>取值范围：[0, 999]</p>
        # @type PackageIOAUserCount: Integer
        # @param PackageIOABandwidth: <p>零信任带宽扩展包，1 个 = 4Mbps</p><p>取值范围：[0, 509]</p>
        # @type PackageIOABandwidth: Integer

        attr_accessor :ResourceId, :Status, :ResourceEdition, :ResourceNode, :AutoRenewFlag, :PackageBandwidth, :PackageNode, :LogDelivery, :IOAResource, :PackageIOAUserCount, :PackageIOABandwidth
        extend Gem::Deprecate
        deprecate :Status, :none, 2026, 12
        deprecate :Status=, :none, 2026, 12

        def initialize(resourceid=nil, status=nil, resourceedition=nil, resourcenode=nil, autorenewflag=nil, packagebandwidth=nil, packagenode=nil, logdelivery=nil, ioaresource=nil, packageioausercount=nil, packageioabandwidth=nil)
          @ResourceId = resourceid
          @Status = status
          @ResourceEdition = resourceedition
          @ResourceNode = resourcenode
          @AutoRenewFlag = autorenewflag
          @PackageBandwidth = packagebandwidth
          @PackageNode = packagenode
          @LogDelivery = logdelivery
          @IOAResource = ioaresource
          @PackageIOAUserCount = packageioausercount
          @PackageIOABandwidth = packageioabandwidth
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Status = params['Status']
          @ResourceEdition = params['ResourceEdition']
          @ResourceNode = params['ResourceNode']
          @AutoRenewFlag = params['AutoRenewFlag']
          @PackageBandwidth = params['PackageBandwidth']
          @PackageNode = params['PackageNode']
          @LogDelivery = params['LogDelivery']
          @IOAResource = params['IOAResource']
          @PackageIOAUserCount = params['PackageIOAUserCount']
          @PackageIOABandwidth = params['PackageIOABandwidth']
        end
      end

      # ModifyResource返回参数结构体
      class ModifyResourceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyUserDirectory请求参数结构体
      class ModifyUserDirectoryRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>目录id</p>
        # @type Id: Integer
        # @param UserOrgSet: <p>ioa分组信息</p>
        # @type UserOrgSet: Array
        # @param AutoSync: <p>是否开启自动同步</p>
        # @type AutoSync: Boolean
        # @param SyncCron: <p>同步周期（5段式 crontab 表达式）</p>
        # @type SyncCron: String

        attr_accessor :Id, :UserOrgSet, :AutoSync, :SyncCron

        def initialize(id=nil, userorgset=nil, autosync=nil, synccron=nil)
          @Id = id
          @UserOrgSet = userorgset
          @AutoSync = autosync
          @SyncCron = synccron
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['UserOrgSet'].nil?
            @UserOrgSet = []
            params['UserOrgSet'].each do |i|
              userorg_tmp = UserOrg.new
              userorg_tmp.deserialize(i)
              @UserOrgSet << userorg_tmp
            end
          end
          @AutoSync = params['AutoSync']
          @SyncCron = params['SyncCron']
        end
      end

      # ModifyUserDirectory返回参数结构体
      class ModifyUserDirectoryResponse < TencentCloud::Common::AbstractModel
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

      # ModifyUserGroup请求参数结构体
      class ModifyUserGroupRequest < TencentCloud::Common::AbstractModel
        # @param Id: 用户组ID
        # @type Id: Integer
        # @param Name: 用户组名
        # @type Name: String
        # @param DepartmentId: 用户组所属的部门ID，如：1.2.3
        # @type DepartmentId: String

        attr_accessor :Id, :Name, :DepartmentId

        def initialize(id=nil, name=nil, departmentid=nil)
          @Id = id
          @Name = name
          @DepartmentId = departmentid
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @DepartmentId = params['DepartmentId']
        end
      end

      # ModifyUserGroup返回参数结构体
      class ModifyUserGroupResponse < TencentCloud::Common::AbstractModel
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

      # ModifyUser请求参数结构体
      class ModifyUserRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>用户ID</p>
        # @type Id: Integer
        # @param RealName: <p>用户姓名，最大长度20个字符，不能包含空格</p>
        # @type RealName: String
        # @param Phone: <p>按照&quot;国家地区代码|手机号&quot;的格式输入。如: &quot;+86|xxxxxxxx&quot;</p>
        # @type Phone: String
        # @param Email: <p>电子邮件</p>
        # @type Email: String
        # @param ValidateFrom: <p>用户生效时间，如:&quot;2021-09-22T00:00:00+00:00&quot;<br>生效、失效时间不填则用户长期有效</p>
        # @type ValidateFrom: String
        # @param ValidateTo: <p>用户失效时间，如:&quot;2021-09-23T00:00:00+00:00&quot;<br>生效、失效时间不填则用户长期有效</p>
        # @type ValidateTo: String
        # @param GroupIdSet: <p>所属用户组ID集合</p>
        # @type GroupIdSet: Array
        # @param AuthType: <p>认证方式，0 - 本地，1 - LDAP，2 - OAuth 不传则默认为0</p>
        # @type AuthType: Integer
        # @param ValidateTime: <p>访问时间段限制， 由0、1组成的字符串，长度168(7 × 24)，代表该用户在一周中允许访问的时间段。字符串中第N个字符代表在一周中的第N个小时， 0 - 代表不允许访问，1 - 代表允许访问</p>
        # @type ValidateTime: String
        # @param DepartmentId: <p>用户所属部门的ID，如1.2.3</p>
        # @type DepartmentId: String

        attr_accessor :Id, :RealName, :Phone, :Email, :ValidateFrom, :ValidateTo, :GroupIdSet, :AuthType, :ValidateTime, :DepartmentId

        def initialize(id=nil, realname=nil, phone=nil, email=nil, validatefrom=nil, validateto=nil, groupidset=nil, authtype=nil, validatetime=nil, departmentid=nil)
          @Id = id
          @RealName = realname
          @Phone = phone
          @Email = email
          @ValidateFrom = validatefrom
          @ValidateTo = validateto
          @GroupIdSet = groupidset
          @AuthType = authtype
          @ValidateTime = validatetime
          @DepartmentId = departmentid
        end

        def deserialize(params)
          @Id = params['Id']
          @RealName = params['RealName']
          @Phone = params['Phone']
          @Email = params['Email']
          @ValidateFrom = params['ValidateFrom']
          @ValidateTo = params['ValidateTo']
          @GroupIdSet = params['GroupIdSet']
          @AuthType = params['AuthType']
          @ValidateTime = params['ValidateTime']
          @DepartmentId = params['DepartmentId']
        end
      end

      # ModifyUser返回参数结构体
      class ModifyUserResponse < TencentCloud::Common::AbstractModel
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

      # OAuth认证配置
      class OAuthSetting < TencentCloud::Common::AbstractModel
        # @param Enable: 是否开启OAuth认证
        # @type Enable: Boolean
        # @param AuthMethod: OAuth认证方式。
        # @type AuthMethod: String
        # @param ClientId: OAuth认证客户端Id。
        # @type ClientId: String
        # @param CodeUrl: 获取OAuth认证授权码URL。
        # @type CodeUrl: String
        # @param TokenUrl: 获取OAuth令牌URL。
        # @type TokenUrl: String
        # @param UserInfoUrl: 获取OAuth用户信息URL。
        # @type UserInfoUrl: String
        # @param Scopes: 使用Okta认证时指定范围。
        # @type Scopes: Array

        attr_accessor :Enable, :AuthMethod, :ClientId, :CodeUrl, :TokenUrl, :UserInfoUrl, :Scopes

        def initialize(enable=nil, authmethod=nil, clientid=nil, codeurl=nil, tokenurl=nil, userinfourl=nil, scopes=nil)
          @Enable = enable
          @AuthMethod = authmethod
          @ClientId = clientid
          @CodeUrl = codeurl
          @TokenUrl = tokenurl
          @UserInfoUrl = userinfourl
          @Scopes = scopes
        end

        def deserialize(params)
          @Enable = params['Enable']
          @AuthMethod = params['AuthMethod']
          @ClientId = params['ClientId']
          @CodeUrl = params['CodeUrl']
          @TokenUrl = params['TokenUrl']
          @UserInfoUrl = params['UserInfoUrl']
          @Scopes = params['Scopes']
        end
      end

      # 操作日志
      class OperationEvent < TencentCloud::Common::AbstractModel
        # @param UserName: 用户名
        # @type UserName: String
        # @param RealName: 姓名
        # @type RealName: String
        # @param Time: 操作时间
        # @type Time: String
        # @param SourceIp: 来源IP
        # @type SourceIp: String
        # @param Kind: 操作类型
        # @type Kind: Integer
        # @param Operation: 具体操作内容
        # @type Operation: String
        # @param Result: 操作结果，1-成功，2-失败
        # @type Result: Integer
        # @param SignValue: 签名值
        # @type SignValue: String

        attr_accessor :UserName, :RealName, :Time, :SourceIp, :Kind, :Operation, :Result, :SignValue

        def initialize(username=nil, realname=nil, time=nil, sourceip=nil, kind=nil, operation=nil, result=nil, signvalue=nil)
          @UserName = username
          @RealName = realname
          @Time = time
          @SourceIp = sourceip
          @Kind = kind
          @Operation = operation
          @Result = result
          @SignValue = signvalue
        end

        def deserialize(params)
          @UserName = params['UserName']
          @RealName = params['RealName']
          @Time = params['Time']
          @SourceIp = params['SourceIp']
          @Kind = params['Kind']
          @Operation = params['Operation']
          @Result = params['Result']
          @SignValue = params['SignValue']
        end
      end

      # 运维任务信息
      class OperationTask < TencentCloud::Common::AbstractModel
        # @param Id: <p>运维任务主键ID</p>
        # @type Id: Integer
        # @param OperationId: <p>运维任务ID</p>
        # @type OperationId: String
        # @param Name: <p>运维任务名称</p>
        # @type Name: String
        # @param UserName: <p>创建用户</p>
        # @type UserName: String
        # @param RealName: <p>运维人员姓名</p>
        # @type RealName: String
        # @param Type: <p>任务类型，1 - 手工执行任务， 2 - 周期性任务</p>
        # @type Type: Integer
        # @param Period: <p>周期性任务执行间隔时间</p><p>单位：天</p>
        # @type Period: Integer
        # @param NextTime: <p>下次执行时间</p>
        # @type NextTime: String
        # @param FirstTime: <p>首次执行时间</p>
        # @type FirstTime: String

        attr_accessor :Id, :OperationId, :Name, :UserName, :RealName, :Type, :Period, :NextTime, :FirstTime

        def initialize(id=nil, operationid=nil, name=nil, username=nil, realname=nil, type=nil, period=nil, nexttime=nil, firsttime=nil)
          @Id = id
          @OperationId = operationid
          @Name = name
          @UserName = username
          @RealName = realname
          @Type = type
          @Period = period
          @NextTime = nexttime
          @FirstTime = firsttime
        end

        def deserialize(params)
          @Id = params['Id']
          @OperationId = params['OperationId']
          @Name = params['Name']
          @UserName = params['UserName']
          @RealName = params['RealName']
          @Type = params['Type']
          @Period = params['Period']
          @NextTime = params['NextTime']
          @FirstTime = params['FirstTime']
        end
      end

      # 开通堡垒机的子网
      class ParamInitResourceSubnet < TencentCloud::Common::AbstractModel
        # @param SubnetId: <p>xa0子网id</p>
        # @type SubnetId: String
        # @param SubnetName: <p>子网名称</p>
        # @type SubnetName: String
        # @param Zone: <p>子网可用区</p>
        # @type Zone: String
        # @param SubnetCidrBlock: <p>子网cidr</p>
        # @type SubnetCidrBlock: String

        attr_accessor :SubnetId, :SubnetName, :Zone, :SubnetCidrBlock

        def initialize(subnetid=nil, subnetname=nil, zone=nil, subnetcidrblock=nil)
          @SubnetId = subnetid
          @SubnetName = subnetname
          @Zone = zone
          @SubnetCidrBlock = subnetcidrblock
        end

        def deserialize(params)
          @SubnetId = params['SubnetId']
          @SubnetName = params['SubnetName']
          @Zone = params['Zone']
          @SubnetCidrBlock = params['SubnetCidrBlock']
        end
      end

      # 密码要求设置。
      class PasswordSetting < TencentCloud::Common::AbstractModel
        # @param MinLength: 密码最小长度，8-20，默认8。
        # @type MinLength: Integer
        # @param Complexity: 密码复杂度，0不限制，1包含字母和数字，2至少包括大写字母、小写字母、数字、特殊符号，默认2。
        # @type Complexity: Integer
        # @param ValidTerm: 密码有效期，0不限制，30天，90天，180天。
        # @type ValidTerm: Integer
        # @param CheckHistory: 检查最近n次密码设置是否存在相同密码，2-10，默认5。
        # @type CheckHistory: Integer

        attr_accessor :MinLength, :Complexity, :ValidTerm, :CheckHistory

        def initialize(minlength=nil, complexity=nil, validterm=nil, checkhistory=nil)
          @MinLength = minlength
          @Complexity = complexity
          @ValidTerm = validterm
          @CheckHistory = checkhistory
        end

        def deserialize(params)
          @MinLength = params['MinLength']
          @Complexity = params['Complexity']
          @ValidTerm = params['ValidTerm']
          @CheckHistory = params['CheckHistory']
        end
      end

      # 运维资产重连次数
      class ReconnectionSetting < TencentCloud::Common::AbstractModel
        # @param ReconnectionMaxCount: 重连次数
        # @type ReconnectionMaxCount: Integer
        # @param Enable: true：可以重连，false：不可以重连
        # @type Enable: Boolean

        attr_accessor :ReconnectionMaxCount, :Enable

        def initialize(reconnectionmaxcount=nil, enable=nil)
          @ReconnectionMaxCount = reconnectionmaxcount
          @Enable = enable
        end

        def deserialize(params)
          @ReconnectionMaxCount = params['ReconnectionMaxCount']
          @Enable = params['Enable']
        end
      end

      # 回放所需字段信息
      class ReplayInformation < TencentCloud::Common::AbstractModel
        # @param Token: 令牌
        # @type Token: String
        # @param StartTime: 会话开始时间
        # @type StartTime: String
        # @param Address: 回放链接
        # @type Address: String
        # @param ReplayType: 回放类型 ，默认0， 1-rfb 2-mp4 3-ssh
        # @type ReplayType: Integer

        attr_accessor :Token, :StartTime, :Address, :ReplayType

        def initialize(token=nil, starttime=nil, address=nil, replaytype=nil)
          @Token = token
          @StartTime = starttime
          @Address = address
          @ReplayType = replaytype
        end

        def deserialize(params)
          @Token = params['Token']
          @StartTime = params['StartTime']
          @Address = params['Address']
          @ReplayType = params['ReplayType']
        end
      end

      # ReplaySession请求参数结构体
      class ReplaySessionRequest < TencentCloud::Common::AbstractModel
        # @param Sid: 会话Sid
        # @type Sid: String

        attr_accessor :Sid

        def initialize(sid=nil)
          @Sid = sid
        end

        def deserialize(params)
          @Sid = params['Sid']
        end
      end

      # ReplaySession返回参数结构体
      class ReplaySessionResponse < TencentCloud::Common::AbstractModel
        # @param ReplayInfo: 回放所需信息
        # @type ReplayInfo: :class:`Tencentcloud::Bh.v20230418.models.ReplayInformation`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReplayInfo, :RequestId

        def initialize(replayinfo=nil, requestid=nil)
          @ReplayInfo = replayinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ReplayInfo'].nil?
            @ReplayInfo = ReplayInformation.new
            @ReplayInfo.deserialize(params['ReplayInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ResetDeviceAccountPassword请求参数结构体
      class ResetDeviceAccountPasswordRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # ResetDeviceAccountPassword返回参数结构体
      class ResetDeviceAccountPasswordResponse < TencentCloud::Common::AbstractModel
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

      # ResetDeviceAccountPrivateKey请求参数结构体
      class ResetDeviceAccountPrivateKeyRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: ID集合
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # ResetDeviceAccountPrivateKey返回参数结构体
      class ResetDeviceAccountPrivateKeyResponse < TencentCloud::Common::AbstractModel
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

      # ResetUser请求参数结构体
      class ResetUserRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: <p>用户ID集合</p>
        # @type IdSet: Array
        # @param ResetType: <p>重置类型</p><p>枚举值：</p><ul><li>0： 同时重置本地认证密码、OTP验证码</li><li>1： 仅重置本地认证密码</li><li>2： 仅重置OTP验证码</li></ul><p>默认值：0</p>
        # @type ResetType: Integer

        attr_accessor :IdSet, :ResetType

        def initialize(idset=nil, resettype=nil)
          @IdSet = idset
          @ResetType = resettype
        end

        def deserialize(params)
          @IdSet = params['IdSet']
          @ResetType = params['ResetType']
        end
      end

      # ResetUser返回参数结构体
      class ResetUserResponse < TencentCloud::Common::AbstractModel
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

      # 堡垒机服务信息
      class Resource < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>服务实例ID，如bh-saas-s3ed4r5e</p>
        # @type ResourceId: String
        # @param ApCode: <p>地域编码</p>
        # @type ApCode: String
        # @param SvArgs: <p>服务实例规格信息</p>
        # @type SvArgs: String
        # @param VpcId: <p>VPC ID</p>
        # @type VpcId: String
        # @param Nodes: <p>服务规格对应的资产数</p>
        # @type Nodes: Integer
        # @param RenewFlag: <p>自动续费标记，0 - 表示默认状态，1 - 表示自动续费，2 - 表示明确不自动续费</p>
        # @type RenewFlag: Integer
        # @param ExpireTime: <p>过期时间</p>
        # @type ExpireTime: String
        # @param Status: <p>资源状态，0 - 未初始化，1 - 正常，2 - 隔离，3 - 销毁，4 - 初始化失败，5 - 初始化中</p>
        # @type Status: Integer
        # @param ResourceName: <p>服务实例名，如T-Sec-堡垒机（SaaS型）</p>
        # @type ResourceName: String
        # @param Pid: <p>定价模型ID</p>
        # @type Pid: Integer
        # @param CreateTime: <p>资源创建时间</p>
        # @type CreateTime: String
        # @param ProductCode: <p>商品码, p_cds_dasb</p>
        # @type ProductCode: String
        # @param SubProductCode: <p>子商品码, sp_cds_dasb_bh_saas</p>
        # @type SubProductCode: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String
        # @param Expired: <p>是否过期，true-过期，false-未过期</p>
        # @type Expired: Boolean
        # @param Deployed: <p>是否开通，true-开通，false-未开通</p>
        # @type Deployed: Boolean
        # @param VpcName: <p>开通服务的 VPC 名称</p>
        # @type VpcName: String
        # @param VpcCidrBlock: <p>开通服务的 VPC 对应的网段</p>
        # @type VpcCidrBlock: String
        # @param SubnetId: <p>开通服务的子网ID</p>
        # @type SubnetId: String
        # @param SubnetName: <p>开通服务的子网名称</p>
        # @type SubnetName: String
        # @param CidrBlock: <p>开通服务的子网网段</p>
        # @type CidrBlock: String
        # @param PublicIpSet: <p>外部IP</p>
        # @type PublicIpSet: Array
        # @param PrivateIpSet: <p>内部IP</p>
        # @type PrivateIpSet: Array
        # @param ModuleSet: <p>服务开通的高级功能列表，如:[DB]</p>
        # @type ModuleSet: Array
        # @param UsedNodes: <p>已使用的授权点数</p>
        # @type UsedNodes: Integer
        # @param ExtendPoints: <p>扩展点数</p>
        # @type ExtendPoints: Integer
        # @param PackageBandwidth: <p>带宽扩展包个数(4M)</p>
        # @type PackageBandwidth: Integer
        # @param PackageNode: <p>授权点数扩展包个数(50点)</p>
        # @type PackageNode: Integer
        # @param LogDeliveryArgs: <p>日志投递规格信息</p>
        # @type LogDeliveryArgs: String
        # @param ClbSet: <p>堡垒机资源LB</p>
        # @type ClbSet: Array
        # @param DomainCount: <p>网络域个数</p>
        # @type DomainCount: Integer
        # @param UsedDomainCount: <p>已经使用的网络域个数</p>
        # @type UsedDomainCount: Integer
        # @param EnabledDomainCount: <p>开启的网络域个数（不包含默认网络域）</p>
        # @type EnabledDomainCount: Integer
        # @param Trial: <p>0 非试用版，1 试用版</p>
        # @type Trial: Integer
        # @param LogDelivery: <p>日志投递规格信息</p>
        # @type LogDelivery: String
        # @param CdcClusterId: <p>cdc集群id</p>
        # @type CdcClusterId: String
        # @param DeployModel: <p>部署模式 默认0 0-cvm 1-tke</p>
        # @type DeployModel: Integer
        # @param IntranetAccess: <p>0 默认值，非内网访问，1 内网访问，2 内网访问开通中，3 内网访问关闭中</p>
        # @type IntranetAccess: Integer
        # @param IntranetPrivateIpSet: <p>内网访问的ip</p>
        # @type IntranetPrivateIpSet: Array
        # @param IntranetVpcId: <p>开通内网访问的vpc</p>
        # @type IntranetVpcId: String
        # @param IntranetSubnetId: <p>开通内网访问的subnetId</p>
        # @type IntranetSubnetId: String
        # @param IntranetSubnetIdSet: <p>开通内网访问的子网集合</p>
        # @type IntranetSubnetIdSet: Array
        # @param IntranetVpcCidr: <p>开通内网访问vpc的网段</p>
        # @type IntranetVpcCidr: String
        # @param DomainName: <p>堡垒机内网ip自定义域名</p>
        # @type DomainName: String
        # @param ShareClb: <p>是否共享clb，true-共享clb，false-独享clb</p>
        # @type ShareClb: Boolean
        # @param OpenClbId: <p>共享clb id</p>
        # @type OpenClbId: String
        # @param LbVipIsp: <p>运营商信息</p>
        # @type LbVipIsp: String
        # @param TUICmdPort: <p>linux资产命令行运维端口</p>
        # @type TUICmdPort: Integer
        # @param TUIDirectPort: <p>linux资产直连端口</p>
        # @type TUIDirectPort: Integer
        # @param WebAccess: <p>1 默认值，web访问开启，0 web访问关闭，2 web访问开通中，3 web访问关闭中</p>
        # @type WebAccess: Integer
        # @param ClientAccess: <p>1 默认值，客户单访问开启，0 客户端访问关闭，2 客户端访问开通中，3 客户端访问关闭中</p>
        # @type ClientAccess: Integer
        # @param ExternalAccess: <p>1 默认值，外网访问开启，0 外网访问关闭，2 外网访问开通中，3 外网访问关闭中</p>
        # @type ExternalAccess: Integer
        # @param IOAResource: <p>0默认值。0-免费版（试用版）ioa，1-付费版ioa</p>
        # @type IOAResource: Integer
        # @param PackageIOAUserCount: <p>零信任堡垒机用户扩展包个数。1个扩展包对应20个用户数</p>
        # @type PackageIOAUserCount: Integer
        # @param PackageIOABandwidth: <p>零信任堡垒机带宽扩展包个数。一个扩展包表示4M带宽</p>
        # @type PackageIOABandwidth: Integer
        # @param IOAResourceId: <p>堡垒机实例对应的零信任实例id</p>
        # @type IOAResourceId: String
        # @param ResourceEdition: <p>资源类型 免费版/标准版/专业版 /国密版 free/standard/pro/gm</p>
        # @type ResourceEdition: String
        # @param TimeUnit: <p>计费周期 年：y，月：m，日：d，时：h，分：M，秒：s，一次性购买：p</p>
        # @type TimeUnit: String
        # @param TimeSpan: <p>计费时长</p>
        # @type TimeSpan: Integer
        # @param PayMode: <p>计费模式 0后付费，1预付费</p>
        # @type PayMode: Integer
        # @param BillingRegion: <p>计费侧地域</p>
        # @type BillingRegion: String
        # @param BillingZone: <p>计费侧可用区</p>
        # @type BillingZone: String
        # @param DeployCvmCount: <p>部署的cvm个数</p>
        # @type DeployCvmCount: Integer
        # @param ResourceZoneSet: <p>堡垒机实例的可用区信息</p>
        # @type ResourceZoneSet: Array
        # @param OrgAccountQuota: <p>多账号额度</p>
        # @type OrgAccountQuota: Integer

        attr_accessor :ResourceId, :ApCode, :SvArgs, :VpcId, :Nodes, :RenewFlag, :ExpireTime, :Status, :ResourceName, :Pid, :CreateTime, :ProductCode, :SubProductCode, :Zone, :Expired, :Deployed, :VpcName, :VpcCidrBlock, :SubnetId, :SubnetName, :CidrBlock, :PublicIpSet, :PrivateIpSet, :ModuleSet, :UsedNodes, :ExtendPoints, :PackageBandwidth, :PackageNode, :LogDeliveryArgs, :ClbSet, :DomainCount, :UsedDomainCount, :EnabledDomainCount, :Trial, :LogDelivery, :CdcClusterId, :DeployModel, :IntranetAccess, :IntranetPrivateIpSet, :IntranetVpcId, :IntranetSubnetId, :IntranetSubnetIdSet, :IntranetVpcCidr, :DomainName, :ShareClb, :OpenClbId, :LbVipIsp, :TUICmdPort, :TUIDirectPort, :WebAccess, :ClientAccess, :ExternalAccess, :IOAResource, :PackageIOAUserCount, :PackageIOABandwidth, :IOAResourceId, :ResourceEdition, :TimeUnit, :TimeSpan, :PayMode, :BillingRegion, :BillingZone, :DeployCvmCount, :ResourceZoneSet, :OrgAccountQuota
        extend Gem::Deprecate
        deprecate :IntranetSubnetId, :none, 2026, 12
        deprecate :IntranetSubnetId=, :none, 2026, 12

        def initialize(resourceid=nil, apcode=nil, svargs=nil, vpcid=nil, nodes=nil, renewflag=nil, expiretime=nil, status=nil, resourcename=nil, pid=nil, createtime=nil, productcode=nil, subproductcode=nil, zone=nil, expired=nil, deployed=nil, vpcname=nil, vpccidrblock=nil, subnetid=nil, subnetname=nil, cidrblock=nil, publicipset=nil, privateipset=nil, moduleset=nil, usednodes=nil, extendpoints=nil, packagebandwidth=nil, packagenode=nil, logdeliveryargs=nil, clbset=nil, domaincount=nil, useddomaincount=nil, enableddomaincount=nil, trial=nil, logdelivery=nil, cdcclusterid=nil, deploymodel=nil, intranetaccess=nil, intranetprivateipset=nil, intranetvpcid=nil, intranetsubnetid=nil, intranetsubnetidset=nil, intranetvpccidr=nil, domainname=nil, shareclb=nil, openclbid=nil, lbvipisp=nil, tuicmdport=nil, tuidirectport=nil, webaccess=nil, clientaccess=nil, externalaccess=nil, ioaresource=nil, packageioausercount=nil, packageioabandwidth=nil, ioaresourceid=nil, resourceedition=nil, timeunit=nil, timespan=nil, paymode=nil, billingregion=nil, billingzone=nil, deploycvmcount=nil, resourcezoneset=nil, orgaccountquota=nil)
          @ResourceId = resourceid
          @ApCode = apcode
          @SvArgs = svargs
          @VpcId = vpcid
          @Nodes = nodes
          @RenewFlag = renewflag
          @ExpireTime = expiretime
          @Status = status
          @ResourceName = resourcename
          @Pid = pid
          @CreateTime = createtime
          @ProductCode = productcode
          @SubProductCode = subproductcode
          @Zone = zone
          @Expired = expired
          @Deployed = deployed
          @VpcName = vpcname
          @VpcCidrBlock = vpccidrblock
          @SubnetId = subnetid
          @SubnetName = subnetname
          @CidrBlock = cidrblock
          @PublicIpSet = publicipset
          @PrivateIpSet = privateipset
          @ModuleSet = moduleset
          @UsedNodes = usednodes
          @ExtendPoints = extendpoints
          @PackageBandwidth = packagebandwidth
          @PackageNode = packagenode
          @LogDeliveryArgs = logdeliveryargs
          @ClbSet = clbset
          @DomainCount = domaincount
          @UsedDomainCount = useddomaincount
          @EnabledDomainCount = enableddomaincount
          @Trial = trial
          @LogDelivery = logdelivery
          @CdcClusterId = cdcclusterid
          @DeployModel = deploymodel
          @IntranetAccess = intranetaccess
          @IntranetPrivateIpSet = intranetprivateipset
          @IntranetVpcId = intranetvpcid
          @IntranetSubnetId = intranetsubnetid
          @IntranetSubnetIdSet = intranetsubnetidset
          @IntranetVpcCidr = intranetvpccidr
          @DomainName = domainname
          @ShareClb = shareclb
          @OpenClbId = openclbid
          @LbVipIsp = lbvipisp
          @TUICmdPort = tuicmdport
          @TUIDirectPort = tuidirectport
          @WebAccess = webaccess
          @ClientAccess = clientaccess
          @ExternalAccess = externalaccess
          @IOAResource = ioaresource
          @PackageIOAUserCount = packageioausercount
          @PackageIOABandwidth = packageioabandwidth
          @IOAResourceId = ioaresourceid
          @ResourceEdition = resourceedition
          @TimeUnit = timeunit
          @TimeSpan = timespan
          @PayMode = paymode
          @BillingRegion = billingregion
          @BillingZone = billingzone
          @DeployCvmCount = deploycvmcount
          @ResourceZoneSet = resourcezoneset
          @OrgAccountQuota = orgaccountquota
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @ApCode = params['ApCode']
          @SvArgs = params['SvArgs']
          @VpcId = params['VpcId']
          @Nodes = params['Nodes']
          @RenewFlag = params['RenewFlag']
          @ExpireTime = params['ExpireTime']
          @Status = params['Status']
          @ResourceName = params['ResourceName']
          @Pid = params['Pid']
          @CreateTime = params['CreateTime']
          @ProductCode = params['ProductCode']
          @SubProductCode = params['SubProductCode']
          @Zone = params['Zone']
          @Expired = params['Expired']
          @Deployed = params['Deployed']
          @VpcName = params['VpcName']
          @VpcCidrBlock = params['VpcCidrBlock']
          @SubnetId = params['SubnetId']
          @SubnetName = params['SubnetName']
          @CidrBlock = params['CidrBlock']
          @PublicIpSet = params['PublicIpSet']
          @PrivateIpSet = params['PrivateIpSet']
          @ModuleSet = params['ModuleSet']
          @UsedNodes = params['UsedNodes']
          @ExtendPoints = params['ExtendPoints']
          @PackageBandwidth = params['PackageBandwidth']
          @PackageNode = params['PackageNode']
          @LogDeliveryArgs = params['LogDeliveryArgs']
          unless params['ClbSet'].nil?
            @ClbSet = []
            params['ClbSet'].each do |i|
              clb_tmp = Clb.new
              clb_tmp.deserialize(i)
              @ClbSet << clb_tmp
            end
          end
          @DomainCount = params['DomainCount']
          @UsedDomainCount = params['UsedDomainCount']
          @EnabledDomainCount = params['EnabledDomainCount']
          @Trial = params['Trial']
          @LogDelivery = params['LogDelivery']
          @CdcClusterId = params['CdcClusterId']
          @DeployModel = params['DeployModel']
          @IntranetAccess = params['IntranetAccess']
          @IntranetPrivateIpSet = params['IntranetPrivateIpSet']
          @IntranetVpcId = params['IntranetVpcId']
          @IntranetSubnetId = params['IntranetSubnetId']
          @IntranetSubnetIdSet = params['IntranetSubnetIdSet']
          @IntranetVpcCidr = params['IntranetVpcCidr']
          @DomainName = params['DomainName']
          @ShareClb = params['ShareClb']
          @OpenClbId = params['OpenClbId']
          @LbVipIsp = params['LbVipIsp']
          @TUICmdPort = params['TUICmdPort']
          @TUIDirectPort = params['TUIDirectPort']
          @WebAccess = params['WebAccess']
          @ClientAccess = params['ClientAccess']
          @ExternalAccess = params['ExternalAccess']
          @IOAResource = params['IOAResource']
          @PackageIOAUserCount = params['PackageIOAUserCount']
          @PackageIOABandwidth = params['PackageIOABandwidth']
          @IOAResourceId = params['IOAResourceId']
          @ResourceEdition = params['ResourceEdition']
          @TimeUnit = params['TimeUnit']
          @TimeSpan = params['TimeSpan']
          @PayMode = params['PayMode']
          @BillingRegion = params['BillingRegion']
          @BillingZone = params['BillingZone']
          @DeployCvmCount = params['DeployCvmCount']
          unless params['ResourceZoneSet'].nil?
            @ResourceZoneSet = []
            params['ResourceZoneSet'].each do |i|
              resourcedeployzone_tmp = ResourceDeployZone.new
              resourcedeployzone_tmp.deserialize(i)
              @ResourceZoneSet << resourcedeployzone_tmp
            end
          end
          @OrgAccountQuota = params['OrgAccountQuota']
        end
      end

      # 堡垒机实例部署的可用区
      class ResourceDeployZone < TencentCloud::Common::AbstractModel
        # @param VpcId: <p>部署堡垒机的VpcId</p>
        # @type VpcId: String
        # @param VpcName: <p>部署堡垒机vpc的名称</p>
        # @type VpcName: String
        # @param VpcCidrBlock: <p>部署堡垒机vpc的cidr</p>
        # @type VpcCidrBlock: String
        # @param SubnetId: <p>部署堡垒机的子网Id</p>
        # @type SubnetId: String
        # @param SubnetName: <p>部署堡垒机的子网名称</p>
        # @type SubnetName: String
        # @param SubnetCidrBlock: <p>子网cidr</p>
        # @type SubnetCidrBlock: String
        # @param Region: <p>部署堡垒机的地域</p>
        # @type Region: String
        # @param Zone: <p>部署堡垒机的可用区</p>
        # @type Zone: String
        # @param SubnetUsageType: <p>子网的作用场景</p><p>枚举值：</p><ul><li>DEPLOY： 部署堡垒机的子网</li><li>INTERNAL： 开通内网访问的子网</li></ul>
        # @type SubnetUsageType: String

        attr_accessor :VpcId, :VpcName, :VpcCidrBlock, :SubnetId, :SubnetName, :SubnetCidrBlock, :Region, :Zone, :SubnetUsageType

        def initialize(vpcid=nil, vpcname=nil, vpccidrblock=nil, subnetid=nil, subnetname=nil, subnetcidrblock=nil, region=nil, zone=nil, subnetusagetype=nil)
          @VpcId = vpcid
          @VpcName = vpcname
          @VpcCidrBlock = vpccidrblock
          @SubnetId = subnetid
          @SubnetName = subnetname
          @SubnetCidrBlock = subnetcidrblock
          @Region = region
          @Zone = zone
          @SubnetUsageType = subnetusagetype
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @VpcName = params['VpcName']
          @VpcCidrBlock = params['VpcCidrBlock']
          @SubnetId = params['SubnetId']
          @SubnetName = params['SubnetName']
          @SubnetCidrBlock = params['SubnetCidrBlock']
          @Region = params['Region']
          @Zone = params['Zone']
          @SubnetUsageType = params['SubnetUsageType']
        end
      end

      # 立即执行改密任务的入参
      class RunChangePwdTaskDetail < TencentCloud::Common::AbstractModel
        # @param DeviceId: <p>资产id</p>
        # @type DeviceId: Integer
        # @param Account: <p>资产账号</p>
        # @type Account: String

        attr_accessor :DeviceId, :Account

        def initialize(deviceid=nil, account=nil)
          @DeviceId = deviceid
          @Account = account
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Account = params['Account']
        end
      end

      # RunChangePwdTask请求参数结构体
      class RunChangePwdTaskRequest < TencentCloud::Common::AbstractModel
        # @param OperationId: 任务Id
        # @type OperationId: String
        # @param DepartmentId: 部门id
        # @type DepartmentId: String
        # @param Details: 改密任务详情
        # @type Details: Array

        attr_accessor :OperationId, :DepartmentId, :Details

        def initialize(operationid=nil, departmentid=nil, details=nil)
          @OperationId = operationid
          @DepartmentId = departmentid
          @Details = details
        end

        def deserialize(params)
          @OperationId = params['OperationId']
          @DepartmentId = params['DepartmentId']
          unless params['Details'].nil?
            @Details = []
            params['Details'].each do |i|
              runchangepwdtaskdetail_tmp = RunChangePwdTaskDetail.new
              runchangepwdtaskdetail_tmp.deserialize(i)
              @Details << runchangepwdtaskdetail_tmp
            end
          end
        end
      end

      # RunChangePwdTask返回参数结构体
      class RunChangePwdTaskResponse < TencentCloud::Common::AbstractModel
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

      # RunOperationTask请求参数结构体
      class RunOperationTaskRequest < TencentCloud::Common::AbstractModel
        # @param Id: 运维任务ID
        # @type Id: Integer

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # RunOperationTask返回参数结构体
      class RunOperationTaskResponse < TencentCloud::Common::AbstractModel
        # @param SubTaskId: 子任务Id
        # @type SubTaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SubTaskId, :RequestId

        def initialize(subtaskid=nil, requestid=nil)
          @SubTaskId = subtaskid
          @RequestId = requestid
        end

        def deserialize(params)
          @SubTaskId = params['SubTaskId']
          @RequestId = params['RequestId']
        end
      end

      # SearchAuditLog请求参数结构体
      class SearchAuditLogRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: 开始时间，不得早于当前时间的180天前
        # @type StartTime: String
        # @param EndTime: 结束时间
        # @type EndTime: String
        # @param OperationSet: 操作类型
        # @type OperationSet: Array
        # @param ProtocolSet: 会话类型
        # @type ProtocolSet: Array
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 每页容量，默认为20，最大200
        # @type Limit: Integer

        attr_accessor :StartTime, :EndTime, :OperationSet, :ProtocolSet, :Offset, :Limit

        def initialize(starttime=nil, endtime=nil, operationset=nil, protocolset=nil, offset=nil, limit=nil)
          @StartTime = starttime
          @EndTime = endtime
          @OperationSet = operationset
          @ProtocolSet = protocolset
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @OperationSet = params['OperationSet']
          @ProtocolSet = params['ProtocolSet']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # SearchAuditLog返回参数结构体
      class SearchAuditLogResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 日志总数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RequestId

        def initialize(totalcount=nil, requestid=nil)
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # SearchCommandBySid请求参数结构体
      class SearchCommandBySidRequest < TencentCloud::Common::AbstractModel
        # @param Sid: <p>会话Id</p>
        # @type Sid: String
        # @param Cmd: <p>命令，可模糊搜索</p>
        # @type Cmd: String
        # @param Encoding: <p>Cmd字段是前端传值是否进行base64.<br>0:否，1：是</p>
        # @type Encoding: Integer
        # @param Offset: <p>偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>每页容量，默认20，最大200</p>
        # @type Limit: Integer
        # @param AuditAction: <p>根据拦截状态进行过滤，1-已放行，2-已阻断，3-复核</p>
        # @type AuditAction: Array

        attr_accessor :Sid, :Cmd, :Encoding, :Offset, :Limit, :AuditAction

        def initialize(sid=nil, cmd=nil, encoding=nil, offset=nil, limit=nil, auditaction=nil)
          @Sid = sid
          @Cmd = cmd
          @Encoding = encoding
          @Offset = offset
          @Limit = limit
          @AuditAction = auditaction
        end

        def deserialize(params)
          @Sid = params['Sid']
          @Cmd = params['Cmd']
          @Encoding = params['Encoding']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @AuditAction = params['AuditAction']
        end
      end

      # SearchCommandBySid返回参数结构体
      class SearchCommandBySidResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总记录数</p>
        # @type TotalCount: Integer
        # @param CommandSet: <p>命令列表</p>
        # @type CommandSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :CommandSet, :RequestId

        def initialize(totalcount=nil, commandset=nil, requestid=nil)
          @TotalCount = totalcount
          @CommandSet = commandset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['CommandSet'].nil?
            @CommandSet = []
            params['CommandSet'].each do |i|
              command_tmp = Command.new
              command_tmp.deserialize(i)
              @CommandSet << command_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # SearchCommand请求参数结构体
      class SearchCommandRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>搜索区间的开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>搜索区间的结束时间，不填默认为开始时间到现在为止</p>
        # @type EndTime: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param RealName: <p>姓名</p>
        # @type RealName: String
        # @param InstanceId: <p>资产实例ID</p>
        # @type InstanceId: String
        # @param DeviceName: <p>资产名称</p>
        # @type DeviceName: String
        # @param PublicIp: <p>资产的公网IP</p>
        # @type PublicIp: String
        # @param PrivateIp: <p>资产的内网IP</p>
        # @type PrivateIp: String
        # @param Cmd: <p>执行的命令</p>
        # @type Cmd: String
        # @param Encoding: <p>Cmd字段是前端传值是否进行base64.<br>0:否，1：是</p>
        # @type Encoding: Integer
        # @param AuditAction: <p>根据拦截状态进行过滤：1 - 已放行，2 - 已阻断</p>
        # @type AuditAction: Array
        # @param Limit: <p>每页容量，默认20，最大200</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移位置，默认值为0</p>
        # @type Offset: Integer

        attr_accessor :StartTime, :EndTime, :UserName, :RealName, :InstanceId, :DeviceName, :PublicIp, :PrivateIp, :Cmd, :Encoding, :AuditAction, :Limit, :Offset

        def initialize(starttime=nil, endtime=nil, username=nil, realname=nil, instanceid=nil, devicename=nil, publicip=nil, privateip=nil, cmd=nil, encoding=nil, auditaction=nil, limit=nil, offset=nil)
          @StartTime = starttime
          @EndTime = endtime
          @UserName = username
          @RealName = realname
          @InstanceId = instanceid
          @DeviceName = devicename
          @PublicIp = publicip
          @PrivateIp = privateip
          @Cmd = cmd
          @Encoding = encoding
          @AuditAction = auditaction
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @UserName = params['UserName']
          @RealName = params['RealName']
          @InstanceId = params['InstanceId']
          @DeviceName = params['DeviceName']
          @PublicIp = params['PublicIp']
          @PrivateIp = params['PrivateIp']
          @Cmd = params['Cmd']
          @Encoding = params['Encoding']
          @AuditAction = params['AuditAction']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # SearchCommand返回参数结构体
      class SearchCommandResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总记录数</p>
        # @type TotalCount: Integer
        # @param Commands: <p>命令列表</p>
        # @type Commands: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Commands, :RequestId

        def initialize(totalcount=nil, commands=nil, requestid=nil)
          @TotalCount = totalcount
          @Commands = commands
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Commands'].nil?
            @Commands = []
            params['Commands'].each do |i|
              searchcommandresult_tmp = SearchCommandResult.new
              searchcommandresult_tmp.deserialize(i)
              @Commands << searchcommandresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 命令执行检索结果
      class SearchCommandResult < TencentCloud::Common::AbstractModel
        # @param Time: <p>命令输入的时间</p>
        # @type Time: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param RealName: <p>姓名</p>
        # @type RealName: String
        # @param InstanceId: <p>资产ID</p>
        # @type InstanceId: String
        # @param DeviceName: <p>资产名称</p>
        # @type DeviceName: String
        # @param PublicIp: <p>资产公网IP</p>
        # @type PublicIp: String
        # @param PrivateIp: <p>资产内网IP</p>
        # @type PrivateIp: String
        # @param Cmd: <p>命令</p>
        # @type Cmd: String
        # @param Action: <p>命令执行情况，1--已放行，2--已阻断</p>
        # @type Action: Integer
        # @param Sid: <p>命令所属的会话ID</p>
        # @type Sid: String
        # @param TimeOffset: <p>命令执行时间相对于所属会话开始时间的偏移量，单位ms</p>
        # @type TimeOffset: Integer
        # @param Account: <p>账号</p>
        # @type Account: String
        # @param FromIp: <p>source ip</p>
        # @type FromIp: String
        # @param SessionTime: <p>该命令所属会话的会话开始时间</p>
        # @type SessionTime: String
        # @param SessTime: <p>该命令所属会话的会话开始时间（使用SessionTime）</p>
        # @type SessTime: String
        # @param ConfirmTime: <p>复核时间</p>
        # @type ConfirmTime: String
        # @param UserDepartmentId: <p>部门id</p>
        # @type UserDepartmentId: String
        # @param UserDepartmentName: <p>用户部门名称</p>
        # @type UserDepartmentName: String
        # @param DeviceDepartmentId: <p>设备部门id</p>
        # @type DeviceDepartmentId: String
        # @param DeviceDepartmentName: <p>设备部门名称</p>
        # @type DeviceDepartmentName: String
        # @param Size: <p>会话大小</p><p>单位：Byte</p>
        # @type Size: Integer
        # @param SignValue: <p>签名值</p>
        # @type SignValue: String
        # @param DeviceKind: <p>资产类型</p>
        # @type DeviceKind: String

        attr_accessor :Time, :UserName, :RealName, :InstanceId, :DeviceName, :PublicIp, :PrivateIp, :Cmd, :Action, :Sid, :TimeOffset, :Account, :FromIp, :SessionTime, :SessTime, :ConfirmTime, :UserDepartmentId, :UserDepartmentName, :DeviceDepartmentId, :DeviceDepartmentName, :Size, :SignValue, :DeviceKind

        def initialize(time=nil, username=nil, realname=nil, instanceid=nil, devicename=nil, publicip=nil, privateip=nil, cmd=nil, action=nil, sid=nil, timeoffset=nil, account=nil, fromip=nil, sessiontime=nil, sesstime=nil, confirmtime=nil, userdepartmentid=nil, userdepartmentname=nil, devicedepartmentid=nil, devicedepartmentname=nil, size=nil, signvalue=nil, devicekind=nil)
          @Time = time
          @UserName = username
          @RealName = realname
          @InstanceId = instanceid
          @DeviceName = devicename
          @PublicIp = publicip
          @PrivateIp = privateip
          @Cmd = cmd
          @Action = action
          @Sid = sid
          @TimeOffset = timeoffset
          @Account = account
          @FromIp = fromip
          @SessionTime = sessiontime
          @SessTime = sesstime
          @ConfirmTime = confirmtime
          @UserDepartmentId = userdepartmentid
          @UserDepartmentName = userdepartmentname
          @DeviceDepartmentId = devicedepartmentid
          @DeviceDepartmentName = devicedepartmentname
          @Size = size
          @SignValue = signvalue
          @DeviceKind = devicekind
        end

        def deserialize(params)
          @Time = params['Time']
          @UserName = params['UserName']
          @RealName = params['RealName']
          @InstanceId = params['InstanceId']
          @DeviceName = params['DeviceName']
          @PublicIp = params['PublicIp']
          @PrivateIp = params['PrivateIp']
          @Cmd = params['Cmd']
          @Action = params['Action']
          @Sid = params['Sid']
          @TimeOffset = params['TimeOffset']
          @Account = params['Account']
          @FromIp = params['FromIp']
          @SessionTime = params['SessionTime']
          @SessTime = params['SessTime']
          @ConfirmTime = params['ConfirmTime']
          @UserDepartmentId = params['UserDepartmentId']
          @UserDepartmentName = params['UserDepartmentName']
          @DeviceDepartmentId = params['DeviceDepartmentId']
          @DeviceDepartmentName = params['DeviceDepartmentName']
          @Size = params['Size']
          @SignValue = params['SignValue']
          @DeviceKind = params['DeviceKind']
        end
      end

      # SearchFileBySid请求参数结构体
      class SearchFileBySidRequest < TencentCloud::Common::AbstractModel
        # @param Sid: <p>会话Id</p><p>若该字段设置值，则其他入参字段不作为搜索依据，仅按照Id值作为唯一过滤条件搜索会话信息</p>
        # @type Sid: String
        # @param AuditLog: <p>是否创建审计日志,通过查看按钮调用时为true,其他为false</p>
        # @type AuditLog: Boolean
        # @param Limit: <p>分页的页内记录数，默认为20，最大200</p>
        # @type Limit: Integer
        # @param FileName: <p>可填写路径名或文件名</p>
        # @type FileName: String
        # @param Offset: <p>分页用偏移量</p>
        # @type Offset: Integer
        # @param AuditAction: <p>1-已放行，  2-已阻断</p>
        # @type AuditAction: Integer
        # @param AuditActionSet: <p>1-已放行，  2-已阻断</p>
        # @type AuditActionSet: Array
        # @param TypeFilters: <p>以Protocol和Method为条件查询</p>
        # @type TypeFilters: Array

        attr_accessor :Sid, :AuditLog, :Limit, :FileName, :Offset, :AuditAction, :AuditActionSet, :TypeFilters

        def initialize(sid=nil, auditlog=nil, limit=nil, filename=nil, offset=nil, auditaction=nil, auditactionset=nil, typefilters=nil)
          @Sid = sid
          @AuditLog = auditlog
          @Limit = limit
          @FileName = filename
          @Offset = offset
          @AuditAction = auditaction
          @AuditActionSet = auditactionset
          @TypeFilters = typefilters
        end

        def deserialize(params)
          @Sid = params['Sid']
          @AuditLog = params['AuditLog']
          @Limit = params['Limit']
          @FileName = params['FileName']
          @Offset = params['Offset']
          @AuditAction = params['AuditAction']
          @AuditActionSet = params['AuditActionSet']
          unless params['TypeFilters'].nil?
            @TypeFilters = []
            params['TypeFilters'].each do |i|
              searchfiletypefilter_tmp = SearchFileTypeFilter.new
              searchfiletypefilter_tmp.deserialize(i)
              @TypeFilters << searchfiletypefilter_tmp
            end
          end
        end
      end

      # SearchFileBySid返回参数结构体
      class SearchFileBySidResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>记录数</p>
        # @type TotalCount: Integer
        # @param SearchFileBySidResult: <p>某会话的文件操作列表</p>
        # @type SearchFileBySidResult: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SearchFileBySidResult, :RequestId

        def initialize(totalcount=nil, searchfilebysidresult=nil, requestid=nil)
          @TotalCount = totalcount
          @SearchFileBySidResult = searchfilebysidresult
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SearchFileBySidResult'].nil?
            @SearchFileBySidResult = []
            params['SearchFileBySidResult'].each do |i|
              searchfilebysidresult_tmp = SearchFileBySidResult.new
              searchfilebysidresult_tmp.deserialize(i)
              @SearchFileBySidResult << searchfilebysidresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 文件操作搜索结果
      class SearchFileBySidResult < TencentCloud::Common::AbstractModel
        # @param Sid: <p>会话Id</p>
        # @type Sid: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param InstanceId: <p>实例Id</p>
        # @type InstanceId: String
        # @param Account: <p>资产账号</p>
        # @type Account: String
        # @param FromIp: <p>来源Ip</p>
        # @type FromIp: String
        # @param Time: <p>文件操作时间</p>
        # @type Time: String
        # @param Method: <p>1-上传文件 2-下载文件 3-删除文件 4-移动文件 5-重命名文件 6-新建文件夹 7-移动文件夹 8-重命名文件夹 9-删除文件夹</p>
        # @type Method: Integer
        # @param Protocol: <p>文件传输协议</p>
        # @type Protocol: String
        # @param FileCurr: <p>method为上传、下载、删除时文件在服务器上的位置, 或重命名、移动文件前文件的位置</p>
        # @type FileCurr: String
        # @param FileNew: <p>method为重命名、移动文件时代表移动后的新位置.其他情况为null</p>
        # @type FileNew: String
        # @param Size: <p>文件大小</p><p>单位：Byte</p><p>仅method为上传文件、下载文件、删除文件时显示文件大小。其他情况为0</p>
        # @type Size: Integer
        # @param Action: <p>堡垒机拦截情况, 1-已放行，  2-已阻断</p>
        # @type Action: Integer
        # @param ConfirmTime: <p>复核时间，当Action是3时，需有复核时间</p>
        # @type ConfirmTime: String
        # @param UserDepartmentId: <p>用户部门Id</p>
        # @type UserDepartmentId: String
        # @param UserDepartmentName: <p>用户部门name</p>
        # @type UserDepartmentName: String
        # @param DeviceDepartmentId: <p>设备部门id</p>
        # @type DeviceDepartmentId: String
        # @param DeviceDepartmentName: <p>设备部门name</p>
        # @type DeviceDepartmentName: String
        # @param SignValue: <p>签名值</p>
        # @type SignValue: String

        attr_accessor :Sid, :UserName, :InstanceId, :Account, :FromIp, :Time, :Method, :Protocol, :FileCurr, :FileNew, :Size, :Action, :ConfirmTime, :UserDepartmentId, :UserDepartmentName, :DeviceDepartmentId, :DeviceDepartmentName, :SignValue

        def initialize(sid=nil, username=nil, instanceid=nil, account=nil, fromip=nil, time=nil, method=nil, protocol=nil, filecurr=nil, filenew=nil, size=nil, action=nil, confirmtime=nil, userdepartmentid=nil, userdepartmentname=nil, devicedepartmentid=nil, devicedepartmentname=nil, signvalue=nil)
          @Sid = sid
          @UserName = username
          @InstanceId = instanceid
          @Account = account
          @FromIp = fromip
          @Time = time
          @Method = method
          @Protocol = protocol
          @FileCurr = filecurr
          @FileNew = filenew
          @Size = size
          @Action = action
          @ConfirmTime = confirmtime
          @UserDepartmentId = userdepartmentid
          @UserDepartmentName = userdepartmentname
          @DeviceDepartmentId = devicedepartmentid
          @DeviceDepartmentName = devicedepartmentname
          @SignValue = signvalue
        end

        def deserialize(params)
          @Sid = params['Sid']
          @UserName = params['UserName']
          @InstanceId = params['InstanceId']
          @Account = params['Account']
          @FromIp = params['FromIp']
          @Time = params['Time']
          @Method = params['Method']
          @Protocol = params['Protocol']
          @FileCurr = params['FileCurr']
          @FileNew = params['FileNew']
          @Size = params['Size']
          @Action = params['Action']
          @ConfirmTime = params['ConfirmTime']
          @UserDepartmentId = params['UserDepartmentId']
          @UserDepartmentName = params['UserDepartmentName']
          @DeviceDepartmentId = params['DeviceDepartmentId']
          @DeviceDepartmentName = params['DeviceDepartmentName']
          @SignValue = params['SignValue']
        end
      end

      # SearchFile请求参数结构体
      class SearchFileRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>查询开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间</p>
        # @type EndTime: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param RealName: <p>姓名</p>
        # @type RealName: String
        # @param InstanceId: <p>资产ID</p>
        # @type InstanceId: String
        # @param DeviceName: <p>资产名称</p>
        # @type DeviceName: String
        # @param PublicIp: <p>资产公网IP</p>
        # @type PublicIp: String
        # @param PrivateIp: <p>资产内网IP</p>
        # @type PrivateIp: String
        # @param Method: <p>操作类型：1 - 文件上传，2 - 文件下载，3 - 文件删除，4 - 文件(夹)移动，5 - 文件(夹)重命名，6 - 新建文件夹，9 - 删除文件夹</p>
        # @type Method: Array
        # @param FileName: <p>可填写路径名或文件（夹）名</p>
        # @type FileName: String
        # @param AuditAction: <p>1-已放行，  2-已阻断</p>
        # @type AuditAction: Array
        # @param Limit: <p>分页的页内记录数，默认为20，最大200</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移位置，默认值为0</p>
        # @type Offset: Integer

        attr_accessor :StartTime, :EndTime, :UserName, :RealName, :InstanceId, :DeviceName, :PublicIp, :PrivateIp, :Method, :FileName, :AuditAction, :Limit, :Offset

        def initialize(starttime=nil, endtime=nil, username=nil, realname=nil, instanceid=nil, devicename=nil, publicip=nil, privateip=nil, method=nil, filename=nil, auditaction=nil, limit=nil, offset=nil)
          @StartTime = starttime
          @EndTime = endtime
          @UserName = username
          @RealName = realname
          @InstanceId = instanceid
          @DeviceName = devicename
          @PublicIp = publicip
          @PrivateIp = privateip
          @Method = method
          @FileName = filename
          @AuditAction = auditaction
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @UserName = params['UserName']
          @RealName = params['RealName']
          @InstanceId = params['InstanceId']
          @DeviceName = params['DeviceName']
          @PublicIp = params['PublicIp']
          @PrivateIp = params['PrivateIp']
          @Method = params['Method']
          @FileName = params['FileName']
          @AuditAction = params['AuditAction']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # SearchFile返回参数结构体
      class SearchFileResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>记录数</p>
        # @type TotalCount: Integer
        # @param Files: <p>文件操作列表</p>
        # @type Files: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Files, :RequestId

        def initialize(totalcount=nil, files=nil, requestid=nil)
          @TotalCount = totalcount
          @Files = files
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Files'].nil?
            @Files = []
            params['Files'].each do |i|
              searchfileresult_tmp = SearchFileResult.new
              searchfileresult_tmp.deserialize(i)
              @Files << searchfileresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 文件传输检索结果
      class SearchFileResult < TencentCloud::Common::AbstractModel
        # @param Time: <p>文件传输的时间</p>
        # @type Time: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param RealName: <p>姓名</p>
        # @type RealName: String
        # @param InstanceId: <p>资产ID</p>
        # @type InstanceId: String
        # @param DeviceName: <p>资产名称</p>
        # @type DeviceName: String
        # @param PublicIp: <p>资产公网IP</p>
        # @type PublicIp: String
        # @param PrivateIp: <p>资产内网IP</p>
        # @type PrivateIp: String
        # @param Action: <p>操作结果：1 - 已放行，2 - 已阻断</p>
        # @type Action: Integer
        # @param Method: <p>操作类型：1 - 文件上传，2 - 文件下载，3 - 文件删除，4 - 文件(夹)移动，5 - 文件(夹)重命名，6 - 新建文件夹，9 - 删除文件夹</p>
        # @type Method: Integer
        # @param FileCurr: <p>下载的文件（夹）路径及名称</p>
        # @type FileCurr: String
        # @param FileNew: <p>上传或新建文件（夹）路径及名称</p>
        # @type FileNew: String
        # @param Sid: <p>会话id</p>
        # @type Sid: String
        # @param Account: <p>账号</p>
        # @type Account: String
        # @param FromIp: <p>来源id</p>
        # @type FromIp: String
        # @param Protocol: <p>协议</p>
        # @type Protocol: String
        # @param Size: <p>文件大小</p><p>单位：Byte</p>
        # @type Size: Integer
        # @param ConfirmTime: <p>复核时间</p>
        # @type ConfirmTime: String
        # @param UserDepartmentId: <p>用户部门id</p>
        # @type UserDepartmentId: String
        # @param UserDepartmentName: <p>用户部门name</p>
        # @type UserDepartmentName: String
        # @param DeviceDepartmentId: <p>设备部门id</p>
        # @type DeviceDepartmentId: String
        # @param DeviceDepartmentName: <p>设备部门name</p>
        # @type DeviceDepartmentName: String
        # @param SignValue: <p>签名值</p>
        # @type SignValue: String

        attr_accessor :Time, :UserName, :RealName, :InstanceId, :DeviceName, :PublicIp, :PrivateIp, :Action, :Method, :FileCurr, :FileNew, :Sid, :Account, :FromIp, :Protocol, :Size, :ConfirmTime, :UserDepartmentId, :UserDepartmentName, :DeviceDepartmentId, :DeviceDepartmentName, :SignValue

        def initialize(time=nil, username=nil, realname=nil, instanceid=nil, devicename=nil, publicip=nil, privateip=nil, action=nil, method=nil, filecurr=nil, filenew=nil, sid=nil, account=nil, fromip=nil, protocol=nil, size=nil, confirmtime=nil, userdepartmentid=nil, userdepartmentname=nil, devicedepartmentid=nil, devicedepartmentname=nil, signvalue=nil)
          @Time = time
          @UserName = username
          @RealName = realname
          @InstanceId = instanceid
          @DeviceName = devicename
          @PublicIp = publicip
          @PrivateIp = privateip
          @Action = action
          @Method = method
          @FileCurr = filecurr
          @FileNew = filenew
          @Sid = sid
          @Account = account
          @FromIp = fromip
          @Protocol = protocol
          @Size = size
          @ConfirmTime = confirmtime
          @UserDepartmentId = userdepartmentid
          @UserDepartmentName = userdepartmentname
          @DeviceDepartmentId = devicedepartmentid
          @DeviceDepartmentName = devicedepartmentname
          @SignValue = signvalue
        end

        def deserialize(params)
          @Time = params['Time']
          @UserName = params['UserName']
          @RealName = params['RealName']
          @InstanceId = params['InstanceId']
          @DeviceName = params['DeviceName']
          @PublicIp = params['PublicIp']
          @PrivateIp = params['PrivateIp']
          @Action = params['Action']
          @Method = params['Method']
          @FileCurr = params['FileCurr']
          @FileNew = params['FileNew']
          @Sid = params['Sid']
          @Account = params['Account']
          @FromIp = params['FromIp']
          @Protocol = params['Protocol']
          @Size = params['Size']
          @ConfirmTime = params['ConfirmTime']
          @UserDepartmentId = params['UserDepartmentId']
          @UserDepartmentName = params['UserDepartmentName']
          @DeviceDepartmentId = params['DeviceDepartmentId']
          @DeviceDepartmentName = params['DeviceDepartmentName']
          @SignValue = params['SignValue']
        end
      end

      # 用于搜索文件传输记录等日志时按照protocol和method进行过滤
      class SearchFileTypeFilter < TencentCloud::Common::AbstractModel
        # @param Protocol: 需要查询的文件传输类型，如SFTP/CLIP/RDP/RZSZ
        # @type Protocol: String
        # @param Method: 在当前指定的protocol下进一步过滤具体操作类型,如剪贴板文件上传，剪贴板文件下载等
        # @type Method: Array

        attr_accessor :Protocol, :Method

        def initialize(protocol=nil, method=nil)
          @Protocol = protocol
          @Method = method
        end

        def deserialize(params)
          @Protocol = params['Protocol']
          @Method = params['Method']
        end
      end

      # SearchSessionCommand请求参数结构体
      class SearchSessionCommandRequest < TencentCloud::Common::AbstractModel
        # @param Cmd: 检索的目标命令，为模糊搜索
        # @type Cmd: String
        # @param StartTime: 开始时间，不得早于当前时间的180天前
        # @type StartTime: String
        # @param Offset: 分页偏移位置，默认值为0
        # @type Offset: Integer
        # @param Limit: 默认值为20，最大200
        # @type Limit: Integer
        # @param Encoding: Cmd字段前端是否做base64加密
        # 0：否，1：是
        # @type Encoding: Integer
        # @param EndTime: 结束时间
        # @type EndTime: String

        attr_accessor :Cmd, :StartTime, :Offset, :Limit, :Encoding, :EndTime

        def initialize(cmd=nil, starttime=nil, offset=nil, limit=nil, encoding=nil, endtime=nil)
          @Cmd = cmd
          @StartTime = starttime
          @Offset = offset
          @Limit = limit
          @Encoding = encoding
          @EndTime = endtime
        end

        def deserialize(params)
          @Cmd = params['Cmd']
          @StartTime = params['StartTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Encoding = params['Encoding']
          @EndTime = params['EndTime']
        end
      end

      # SearchSessionCommand返回参数结构体
      class SearchSessionCommandResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 记录总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :RequestId

        def initialize(totalcount=nil, requestid=nil)
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # SearchSession请求参数结构体
      class SearchSessionRequest < TencentCloud::Common::AbstractModel
        # @param PrivateIp: <p>内部Ip</p>
        # @type PrivateIp: String
        # @param PublicIp: <p>外部Ip</p>
        # @type PublicIp: String
        # @param UserName: <p>用户名，长度不超过20</p>
        # @type UserName: String
        # @param Account: <p>账号，长度不超过64</p>
        # @type Account: String
        # @param FromIp: <p>来源Ip</p>
        # @type FromIp: String
        # @param StartTime: <p>搜索区间的开始时间。若入参是Id，则非必传，否则为必传。</p>
        # @type StartTime: String
        # @param EndTime: <p>搜索区间的结束时间</p>
        # @type EndTime: String
        # @param Kind: <p>会话协议类型，只能是1、2、3或4 对应关系为1-tui 2-gui 3-file 4-数据库。若入参是Id，则非必传，否则为必传。</p>
        # @type Kind: Integer
        # @param Offset: <p>偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>分页的页内记录数，默认为20，最大200</p>
        # @type Limit: Integer
        # @param RealName: <p>姓名，长度不超过20</p>
        # @type RealName: String
        # @param DeviceName: <p>主机名，长度不超过64</p>
        # @type DeviceName: String
        # @param Status: <p>状态，1为活跃，2为结束，3为强制离线，4为其他错误，5暂停会话</p>
        # @type Status: Integer
        # @param StatusSet: <p>状态，1为活跃，2为结束，3为强制离线</p>
        # @type StatusSet: Array
        # @param Id: <p>会话Id</p><p>若该字段有设置值，则其他入参字段不作为搜索依据，仅按照入参Id作为过滤条件搜索会话</p>
        # @type Id: String
        # @param AppAssetKindSet: <p>应用资产类型, 1-web</p>
        # @type AppAssetKindSet: Array
        # @param AppAssetUrl: <p>应用资产Url</p>
        # @type AppAssetUrl: String
        # @param DeviceKind: <p>资产类型</p>
        # @type DeviceKind: String
        # @param DeviceKindSet: <p>资产类型 Linux, EKS,TKE</p>
        # @type DeviceKindSet: Array

        attr_accessor :PrivateIp, :PublicIp, :UserName, :Account, :FromIp, :StartTime, :EndTime, :Kind, :Offset, :Limit, :RealName, :DeviceName, :Status, :StatusSet, :Id, :AppAssetKindSet, :AppAssetUrl, :DeviceKind, :DeviceKindSet

        def initialize(privateip=nil, publicip=nil, username=nil, account=nil, fromip=nil, starttime=nil, endtime=nil, kind=nil, offset=nil, limit=nil, realname=nil, devicename=nil, status=nil, statusset=nil, id=nil, appassetkindset=nil, appasseturl=nil, devicekind=nil, devicekindset=nil)
          @PrivateIp = privateip
          @PublicIp = publicip
          @UserName = username
          @Account = account
          @FromIp = fromip
          @StartTime = starttime
          @EndTime = endtime
          @Kind = kind
          @Offset = offset
          @Limit = limit
          @RealName = realname
          @DeviceName = devicename
          @Status = status
          @StatusSet = statusset
          @Id = id
          @AppAssetKindSet = appassetkindset
          @AppAssetUrl = appasseturl
          @DeviceKind = devicekind
          @DeviceKindSet = devicekindset
        end

        def deserialize(params)
          @PrivateIp = params['PrivateIp']
          @PublicIp = params['PublicIp']
          @UserName = params['UserName']
          @Account = params['Account']
          @FromIp = params['FromIp']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Kind = params['Kind']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @RealName = params['RealName']
          @DeviceName = params['DeviceName']
          @Status = params['Status']
          @StatusSet = params['StatusSet']
          @Id = params['Id']
          @AppAssetKindSet = params['AppAssetKindSet']
          @AppAssetUrl = params['AppAssetUrl']
          @DeviceKind = params['DeviceKind']
          @DeviceKindSet = params['DeviceKindSet']
        end
      end

      # SearchSession返回参数结构体
      class SearchSessionResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>记录数</p>
        # @type TotalCount: Integer
        # @param SessionSet: <p>会话信息列表</p>
        # @type SessionSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SessionSet, :RequestId

        def initialize(totalcount=nil, sessionset=nil, requestid=nil)
          @TotalCount = totalcount
          @SessionSet = sessionset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SessionSet'].nil?
            @SessionSet = []
            params['SessionSet'].each do |i|
              sessionresult_tmp = SessionResult.new
              sessionresult_tmp.deserialize(i)
              @SessionSet << sessionresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # SearchSubtaskResultById请求参数结构体
      class SearchSubtaskResultByIdRequest < TencentCloud::Common::AbstractModel
        # @param Name: 运维任务名称
        # @type Name: String
        # @param Offset: 查询偏移
        # @type Offset: Integer
        # @param Limit: 分页的页内记录数，默认为20，最大200
        # @type Limit: Integer
        # @param Id: 运维父任务执行日志ID
        # @type Id: String
        # @param Status: 运维父任务执行状态。1 - 执行中，2 - 成功，3 - 失败，4 - 超时
        # @type Status: Array

        attr_accessor :Name, :Offset, :Limit, :Id, :Status

        def initialize(name=nil, offset=nil, limit=nil, id=nil, status=nil)
          @Name = name
          @Offset = offset
          @Limit = limit
          @Id = id
          @Status = status
        end

        def deserialize(params)
          @Name = params['Name']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Id = params['Id']
          @Status = params['Status']
        end
      end

      # SearchSubtaskResultById返回参数结构体
      class SearchSubtaskResultByIdResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 记录数
        # @type TotalCount: Integer
        # @param SubtaskResult: 运维子任务执行结果
        # @type SubtaskResult: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SubtaskResult, :RequestId

        def initialize(totalcount=nil, subtaskresult=nil, requestid=nil)
          @TotalCount = totalcount
          @SubtaskResult = subtaskresult
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SubtaskResult'].nil?
            @SubtaskResult = []
            params['SubtaskResult'].each do |i|
              subtaskresult_tmp = SubtaskResult.new
              subtaskresult_tmp.deserialize(i)
              @SubtaskResult << subtaskresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # SearchTaskResult请求参数结构体
      class SearchTaskResultRequest < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>搜索区间的开始时间，缺省时取结束时间前7天（含结束时间当日）</p>
        # @type StartTime: String
        # @param EndTime: <p>搜索区间的结束时间。未指定时，默认取当前时间</p>
        # @type EndTime: String
        # @param OperationId: <p>运维任务ID</p>
        # @type OperationId: String
        # @param Name: <p>运维任务名称</p>
        # @type Name: String
        # @param UserName: <p>用户名，长度不超过20</p>
        # @type UserName: String
        # @param RealName: <p>姓名，长度不超过20</p>
        # @type RealName: String
        # @param TaskType: <p>任务类型<br>1 手工运维任务<br>2 定时任务<br>3 账号推送任务</p>
        # @type TaskType: Array
        # @param Offset: <p>查询偏移</p>
        # @type Offset: Integer
        # @param Limit: <p>分页的页内记录数，默认为20，最大200</p>
        # @type Limit: Integer
        # @param Category: <p>任务类别</p><p>枚举值：</p><ul><li>0： Linux 类型任务</li><li>1： Windows 类型任务</li></ul>
        # @type Category: Array
        # @param Status: <p>任务状态</p><p>枚举值：</p><ul><li>1： 执行中</li><li>2： 成功</li><li>3： 失败</li><li>4： 部分成功</li></ul>
        # @type Status: Array

        attr_accessor :StartTime, :EndTime, :OperationId, :Name, :UserName, :RealName, :TaskType, :Offset, :Limit, :Category, :Status

        def initialize(starttime=nil, endtime=nil, operationid=nil, name=nil, username=nil, realname=nil, tasktype=nil, offset=nil, limit=nil, category=nil, status=nil)
          @StartTime = starttime
          @EndTime = endtime
          @OperationId = operationid
          @Name = name
          @UserName = username
          @RealName = realname
          @TaskType = tasktype
          @Offset = offset
          @Limit = limit
          @Category = category
          @Status = status
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @OperationId = params['OperationId']
          @Name = params['Name']
          @UserName = params['UserName']
          @RealName = params['RealName']
          @TaskType = params['TaskType']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Category = params['Category']
          @Status = params['Status']
        end
      end

      # SearchTaskResult返回参数结构体
      class SearchTaskResultResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>记录数</p>
        # @type TotalCount: Integer
        # @param TaskResult: <p>运维任务执行结果</p>
        # @type TaskResult: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TaskResult, :RequestId

        def initialize(totalcount=nil, taskresult=nil, requestid=nil)
          @TotalCount = totalcount
          @TaskResult = taskresult
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['TaskResult'].nil?
            @TaskResult = []
            params['TaskResult'].each do |i|
              taskresult_tmp = TaskResult.new
              taskresult_tmp.deserialize(i)
              @TaskResult << taskresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 系统安全设置
      class SecuritySetting < TencentCloud::Common::AbstractModel
        # @param AuthMode: 认证方式设置
        # @type AuthMode: :class:`Tencentcloud::Bh.v20230418.models.AuthModeSetting`
        # @param Password: 密码安全设置
        # @type Password: :class:`Tencentcloud::Bh.v20230418.models.PasswordSetting`
        # @param Login: 登录安全设置
        # @type Login: :class:`Tencentcloud::Bh.v20230418.models.LoginSetting`
        # @param LDAP: LDAP配置信息
        # @type LDAP: :class:`Tencentcloud::Bh.v20230418.models.LDAPSetting`
        # @param OAuth: OAuth配置信息
        # @type OAuth: :class:`Tencentcloud::Bh.v20230418.models.OAuthSetting`
        # @param AuthModeGM: 国密认证方式设置
        # @type AuthModeGM: :class:`Tencentcloud::Bh.v20230418.models.AuthModeSetting`
        # @param Reconnection: 资产重连次数
        # @type Reconnection: :class:`Tencentcloud::Bh.v20230418.models.ReconnectionSetting`
        # @param EnvInternetAccess: 大区环境网络设置
        # @type EnvInternetAccess: :class:`Tencentcloud::Bh.v20230418.models.EnvInternetAccessSetting`

        attr_accessor :AuthMode, :Password, :Login, :LDAP, :OAuth, :AuthModeGM, :Reconnection, :EnvInternetAccess

        def initialize(authmode=nil, password=nil, login=nil, ldap=nil, oauth=nil, authmodegm=nil, reconnection=nil, envinternetaccess=nil)
          @AuthMode = authmode
          @Password = password
          @Login = login
          @LDAP = ldap
          @OAuth = oauth
          @AuthModeGM = authmodegm
          @Reconnection = reconnection
          @EnvInternetAccess = envinternetaccess
        end

        def deserialize(params)
          unless params['AuthMode'].nil?
            @AuthMode = AuthModeSetting.new
            @AuthMode.deserialize(params['AuthMode'])
          end
          unless params['Password'].nil?
            @Password = PasswordSetting.new
            @Password.deserialize(params['Password'])
          end
          unless params['Login'].nil?
            @Login = LoginSetting.new
            @Login.deserialize(params['Login'])
          end
          unless params['LDAP'].nil?
            @LDAP = LDAPSetting.new
            @LDAP.deserialize(params['LDAP'])
          end
          unless params['OAuth'].nil?
            @OAuth = OAuthSetting.new
            @OAuth.deserialize(params['OAuth'])
          end
          unless params['AuthModeGM'].nil?
            @AuthModeGM = AuthModeSetting.new
            @AuthModeGM.deserialize(params['AuthModeGM'])
          end
          unless params['Reconnection'].nil?
            @Reconnection = ReconnectionSetting.new
            @Reconnection.deserialize(params['Reconnection'])
          end
          unless params['EnvInternetAccess'].nil?
            @EnvInternetAccess = EnvInternetAccessSetting.new
            @EnvInternetAccess.deserialize(params['EnvInternetAccess'])
          end
        end
      end

      # 搜索字符或图形会话时返回的SessionResul结构体
      class SessionResult < TencentCloud::Common::AbstractModel
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param RealName: <p>姓名</p>
        # @type RealName: String
        # @param Account: <p>主机账号</p>
        # @type Account: String
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: String
        # @param Size: <p>会话大小</p><p>单位：Byte</p>
        # @type Size: Integer
        # @param InstanceId: <p>设备ID</p>
        # @type InstanceId: String
        # @param DeviceName: <p>设备名</p>
        # @type DeviceName: String
        # @param PrivateIp: <p>内部Ip</p>
        # @type PrivateIp: String
        # @param PublicIp: <p>外部Ip</p>
        # @type PublicIp: String
        # @param FromIp: <p>来源Ip</p>
        # @type FromIp: String
        # @param Duration: <p>会话持续时长</p><p>单位：秒</p>
        # @type Duration: Float
        # @param Count: <p>该会话内命令数量 ，搜索图形会话时该字段无意义</p>
        # @type Count: Integer
        # @param DangerCount: <p>该会话内高危命令数，搜索图形时该字段无意义</p>
        # @type DangerCount: Integer
        # @param Status: <p>会话状态，如1会话活跃  2会话结束  3强制离线  4其他错误</p>
        # @type Status: Integer
        # @param Id: <p>会话Id</p>
        # @type Id: String
        # @param ApCode: <p>设备所属的地域</p>
        # @type ApCode: String
        # @param Protocol: <p>会话协议</p>
        # @type Protocol: String
        # @param AppAssetKind: <p>应用资产类型：1-web</p>
        # @type AppAssetKind: Integer
        # @param AppAssetUrl: <p>应用资产url</p>
        # @type AppAssetUrl: String
        # @param ReplayType: <p>回放类型 默认0, 1-rfb 2-mp4 3-ssh</p>
        # @type ReplayType: Integer
        # @param DeviceKind: <p>会话资产类型</p>
        # @type DeviceKind: String
        # @param Namespace: <p>K8S集群命名空间</p>
        # @type Namespace: String
        # @param Workload: <p>K8S集群工作负载</p>
        # @type Workload: String
        # @param PodName: <p>K8S集群容器名称</p>
        # @type PodName: String
        # @param Mode: <p>访问方式 1-直链 2-客户端 3-web 大部分情况下是2</p>
        # @type Mode: Integer
        # @param DisableMonitor: <p>是否禁用会话监控。0-不禁用；1-禁用会话，仅展示中断；2-禁用会话，不展示中断</p>
        # @type DisableMonitor: Integer
        # @param RealTimeBandwidthIn: <p>实时入带宽，单位Mbps</p>
        # @type RealTimeBandwidthIn: Float
        # @param RealTimeBandwidthOut: <p>实时出带宽，单位Mbps</p>
        # @type RealTimeBandwidthOut: Float

        attr_accessor :UserName, :RealName, :Account, :StartTime, :EndTime, :Size, :InstanceId, :DeviceName, :PrivateIp, :PublicIp, :FromIp, :Duration, :Count, :DangerCount, :Status, :Id, :ApCode, :Protocol, :AppAssetKind, :AppAssetUrl, :ReplayType, :DeviceKind, :Namespace, :Workload, :PodName, :Mode, :DisableMonitor, :RealTimeBandwidthIn, :RealTimeBandwidthOut

        def initialize(username=nil, realname=nil, account=nil, starttime=nil, endtime=nil, size=nil, instanceid=nil, devicename=nil, privateip=nil, publicip=nil, fromip=nil, duration=nil, count=nil, dangercount=nil, status=nil, id=nil, apcode=nil, protocol=nil, appassetkind=nil, appasseturl=nil, replaytype=nil, devicekind=nil, namespace=nil, workload=nil, podname=nil, mode=nil, disablemonitor=nil, realtimebandwidthin=nil, realtimebandwidthout=nil)
          @UserName = username
          @RealName = realname
          @Account = account
          @StartTime = starttime
          @EndTime = endtime
          @Size = size
          @InstanceId = instanceid
          @DeviceName = devicename
          @PrivateIp = privateip
          @PublicIp = publicip
          @FromIp = fromip
          @Duration = duration
          @Count = count
          @DangerCount = dangercount
          @Status = status
          @Id = id
          @ApCode = apcode
          @Protocol = protocol
          @AppAssetKind = appassetkind
          @AppAssetUrl = appasseturl
          @ReplayType = replaytype
          @DeviceKind = devicekind
          @Namespace = namespace
          @Workload = workload
          @PodName = podname
          @Mode = mode
          @DisableMonitor = disablemonitor
          @RealTimeBandwidthIn = realtimebandwidthin
          @RealTimeBandwidthOut = realtimebandwidthout
        end

        def deserialize(params)
          @UserName = params['UserName']
          @RealName = params['RealName']
          @Account = params['Account']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Size = params['Size']
          @InstanceId = params['InstanceId']
          @DeviceName = params['DeviceName']
          @PrivateIp = params['PrivateIp']
          @PublicIp = params['PublicIp']
          @FromIp = params['FromIp']
          @Duration = params['Duration']
          @Count = params['Count']
          @DangerCount = params['DangerCount']
          @Status = params['Status']
          @Id = params['Id']
          @ApCode = params['ApCode']
          @Protocol = params['Protocol']
          @AppAssetKind = params['AppAssetKind']
          @AppAssetUrl = params['AppAssetUrl']
          @ReplayType = params['ReplayType']
          @DeviceKind = params['DeviceKind']
          @Namespace = params['Namespace']
          @Workload = params['Workload']
          @PodName = params['PodName']
          @Mode = params['Mode']
          @DisableMonitor = params['DisableMonitor']
          @RealTimeBandwidthIn = params['RealTimeBandwidthIn']
          @RealTimeBandwidthOut = params['RealTimeBandwidthOut']
        end
      end

      # SetLDAPSyncFlag请求参数结构体
      class SetLDAPSyncFlagRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # SetLDAPSyncFlag返回参数结构体
      class SetLDAPSyncFlagResponse < TencentCloud::Common::AbstractModel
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

      # ioa用户源信息
      class SourceType < TencentCloud::Common::AbstractModel
        # @param Source: 账号组来源
        # @type Source: Integer
        # @param Type: 账号组来源类型
        # @type Type: String
        # @param Name: 账号组来源名称
        # @type Name: String
        # @param Target: 区分ioa原来和iam-mini
        # @type Target: String

        attr_accessor :Source, :Type, :Name, :Target

        def initialize(source=nil, type=nil, name=nil, target=nil)
          @Source = source
          @Type = type
          @Name = name
          @Target = target
        end

        def deserialize(params)
          @Source = params['Source']
          @Type = params['Type']
          @Name = params['Name']
          @Target = params['Target']
        end
      end

      # 运维子任务执行结果
      class SubtaskResult < TencentCloud::Common::AbstractModel
        # @param Id: 执行日志ID
        # @type Id: String
        # @param InstanceId: 执行主机实例ID
        # @type InstanceId: String
        # @param Name: 执行主机名称
        # @type Name: String
        # @param ApCode: 执行主机地域
        # @type ApCode: String
        # @param PublicIp: 执行主机外网IP
        # @type PublicIp: String
        # @param PrivateIp: 执行主机内网IP
        # @type PrivateIp: String
        # @param Status: 运维任务状态 1 - 执行中，2 - 成功， 3 - 失败，4 - 超时
        # @type Status: Integer
        # @param Reason: 运维任务失败原因
        # @type Reason: String
        # @param ExitCode: 运维任务命令退出码
        # @type ExitCode: Integer
        # @param StartTime: 运维任务开始时间
        # @type StartTime: String
        # @param EndTime: 运维任务结束时间
        # @type EndTime: String
        # @param StdOut: 运维任务执行结果输出。默认超出16384字节的内容会被自动截断
        # @type StdOut: String
        # @param StdErr: 运维任务执行结果错误
        # @type StdErr: String
        # @param DeviceName: 资产名
        # @type DeviceName: String
        # @param Account: 资产账号
        # @type Account: String

        attr_accessor :Id, :InstanceId, :Name, :ApCode, :PublicIp, :PrivateIp, :Status, :Reason, :ExitCode, :StartTime, :EndTime, :StdOut, :StdErr, :DeviceName, :Account
        extend Gem::Deprecate
        deprecate :Name, :none, 2026, 12
        deprecate :Name=, :none, 2026, 12

        def initialize(id=nil, instanceid=nil, name=nil, apcode=nil, publicip=nil, privateip=nil, status=nil, reason=nil, exitcode=nil, starttime=nil, endtime=nil, stdout=nil, stderr=nil, devicename=nil, account=nil)
          @Id = id
          @InstanceId = instanceid
          @Name = name
          @ApCode = apcode
          @PublicIp = publicip
          @PrivateIp = privateip
          @Status = status
          @Reason = reason
          @ExitCode = exitcode
          @StartTime = starttime
          @EndTime = endtime
          @StdOut = stdout
          @StdErr = stderr
          @DeviceName = devicename
          @Account = account
        end

        def deserialize(params)
          @Id = params['Id']
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @ApCode = params['ApCode']
          @PublicIp = params['PublicIp']
          @PrivateIp = params['PrivateIp']
          @Status = params['Status']
          @Reason = params['Reason']
          @ExitCode = params['ExitCode']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @StdOut = params['StdOut']
          @StdErr = params['StdErr']
          @DeviceName = params['DeviceName']
          @Account = params['Account']
        end
      end

      # SyncDevicesToIOA请求参数结构体
      class SyncDevicesToIOARequest < TencentCloud::Common::AbstractModel
        # @param DeviceIdSet: 资产ID集合。资产必须已绑定支持IOA功能的堡垒机实例。每次最多同步200个资产。
        # @type DeviceIdSet: Array

        attr_accessor :DeviceIdSet

        def initialize(deviceidset=nil)
          @DeviceIdSet = deviceidset
        end

        def deserialize(params)
          @DeviceIdSet = params['DeviceIdSet']
        end
      end

      # SyncDevicesToIOA返回参数结构体
      class SyncDevicesToIOAResponse < TencentCloud::Common::AbstractModel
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

      # SyncUserToIOA请求参数结构体
      class SyncUserToIOARequest < TencentCloud::Common::AbstractModel
        # @param UserIdSet: 需要同步到ioa的本地用户的id集合
        # @type UserIdSet: Array

        attr_accessor :UserIdSet

        def initialize(useridset=nil)
          @UserIdSet = useridset
        end

        def deserialize(params)
          @UserIdSet = params['UserIdSet']
        end
      end

      # SyncUserToIOA返回参数结构体
      class SyncUserToIOAResponse < TencentCloud::Common::AbstractModel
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

      # 资产标签
      class TagFilter < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签键
        # @type TagKey: String
        # @param TagValue: 标签值
        # @type TagValue: Array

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

      # 运维父任务执行结果
      class TaskResult < TencentCloud::Common::AbstractModel
        # @param Id: <p>运维任务结果日志ID</p>
        # @type Id: String
        # @param OperationId: <p>运维任务ID</p>
        # @type OperationId: String
        # @param Name: <p>运维任务名称</p>
        # @type Name: String
        # @param FromIp: <p>执行任务来源IP</p>
        # @type FromIp: String
        # @param UserName: <p>运维任务所属用户</p>
        # @type UserName: String
        # @param RealName: <p>运维任务所属用户的姓名</p>
        # @type RealName: String
        # @param Status: <p>运维任务执行状态 1 - 执行中，2 - 成功，3 - 失败，4 - 部分失败</p>
        # @type Status: Integer
        # @param StartTime: <p>运维任务开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>运维任务结束时间</p>
        # @type EndTime: String
        # @param Category: <p>任务类别</p><p>枚举值：</p><ul><li>0： Linux 类型任务（默认类型）</li><li>1： Windows 类型任务</li></ul><p>默认值：0</p>
        # @type Category: Integer

        attr_accessor :Id, :OperationId, :Name, :FromIp, :UserName, :RealName, :Status, :StartTime, :EndTime, :Category

        def initialize(id=nil, operationid=nil, name=nil, fromip=nil, username=nil, realname=nil, status=nil, starttime=nil, endtime=nil, category=nil)
          @Id = id
          @OperationId = operationid
          @Name = name
          @FromIp = fromip
          @UserName = username
          @RealName = realname
          @Status = status
          @StartTime = starttime
          @EndTime = endtime
          @Category = category
        end

        def deserialize(params)
          @Id = params['Id']
          @OperationId = params['OperationId']
          @Name = params['Name']
          @FromIp = params['FromIp']
          @UserName = params['UserName']
          @RealName = params['RealName']
          @Status = params['Status']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Category = params['Category']
        end
      end

      # 运维工单
      class Ticket < TencentCloud::Common::AbstractModel
        # @param Id: <p>数据库主键</p>
        # @type Id: Integer
        # @param TicketId: <p>工单ID,id-s3ed4r5e</p>
        # @type TicketId: String
        # @param TicketType: <p>工单类型，0-运维访问工单，1-权限工单, 2-数据库变更工单,3-自动执行命令/脚本工单</p>
        # @type TicketType: Integer
        # @param Acl: <p>acl权限</p>
        # @type Acl: :class:`Tencentcloud::Bh.v20230418.models.Acl`
        # @param StartTime: <p>运维开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>运维结束时间</p>
        # @type EndTime: String
        # @param Status: <p>工单状态，0待提交(草稿)，1待审批，2批准，3已执行，4驳回,5删除，6过期</p>
        # @type Status: Integer
        # @param ApplyTime: <p>申请时间</p>
        # @type ApplyTime: String
        # @param ApplyUser: <p>申请人用户Id</p>
        # @type ApplyUser: Integer
        # @param ApproveUser: <p>审批人uin</p>
        # @type ApproveUser: String
        # @param ApproveDesc: <p>工单审批备注</p>
        # @type ApproveDesc: String
        # @param AclId: <p>acl权限Id</p>
        # @type AclId: Integer
        # @param ApproveUserSet: <p>待审批状态下，可以审批的人</p>
        # @type ApproveUserSet: Array
        # @param ApproveUserInfoSet: <p>审批人信息</p>
        # @type ApproveUserInfoSet: Array
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Name: <p>申请权限</p>
        # @type Name: String
        # @param ApproveTime: <p>审批时间</p>
        # @type ApproveTime: String
        # @param DepartmentId: <p>部门ID</p>
        # @type DepartmentId: String
        # @param DepartmentName: <p>部门名称</p>
        # @type DepartmentName: String
        # @param DepartmentSequence: <p>部门Sequence</p>
        # @type DepartmentSequence: Integer
        # @param ApplyUserName: <p>申请人用户名</p>
        # @type ApplyUserName: String
        # @param ApplyRealName: <p>申请人真实姓名</p>
        # @type ApplyRealName: String
        # @param ApplyTimeVersion: <p>申请时间戳，微妙</p>
        # @type ApplyTimeVersion: Integer

        attr_accessor :Id, :TicketId, :TicketType, :Acl, :StartTime, :EndTime, :Status, :ApplyTime, :ApplyUser, :ApproveUser, :ApproveDesc, :AclId, :ApproveUserSet, :ApproveUserInfoSet, :UpdateTime, :Name, :ApproveTime, :DepartmentId, :DepartmentName, :DepartmentSequence, :ApplyUserName, :ApplyRealName, :ApplyTimeVersion

        def initialize(id=nil, ticketid=nil, tickettype=nil, acl=nil, starttime=nil, endtime=nil, status=nil, applytime=nil, applyuser=nil, approveuser=nil, approvedesc=nil, aclid=nil, approveuserset=nil, approveuserinfoset=nil, updatetime=nil, name=nil, approvetime=nil, departmentid=nil, departmentname=nil, departmentsequence=nil, applyusername=nil, applyrealname=nil, applytimeversion=nil)
          @Id = id
          @TicketId = ticketid
          @TicketType = tickettype
          @Acl = acl
          @StartTime = starttime
          @EndTime = endtime
          @Status = status
          @ApplyTime = applytime
          @ApplyUser = applyuser
          @ApproveUser = approveuser
          @ApproveDesc = approvedesc
          @AclId = aclid
          @ApproveUserSet = approveuserset
          @ApproveUserInfoSet = approveuserinfoset
          @UpdateTime = updatetime
          @Name = name
          @ApproveTime = approvetime
          @DepartmentId = departmentid
          @DepartmentName = departmentname
          @DepartmentSequence = departmentsequence
          @ApplyUserName = applyusername
          @ApplyRealName = applyrealname
          @ApplyTimeVersion = applytimeversion
        end

        def deserialize(params)
          @Id = params['Id']
          @TicketId = params['TicketId']
          @TicketType = params['TicketType']
          unless params['Acl'].nil?
            @Acl = Acl.new
            @Acl.deserialize(params['Acl'])
          end
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Status = params['Status']
          @ApplyTime = params['ApplyTime']
          @ApplyUser = params['ApplyUser']
          @ApproveUser = params['ApproveUser']
          @ApproveDesc = params['ApproveDesc']
          @AclId = params['AclId']
          @ApproveUserSet = params['ApproveUserSet']
          unless params['ApproveUserInfoSet'].nil?
            @ApproveUserInfoSet = []
            params['ApproveUserInfoSet'].each do |i|
              departmentmanageruser_tmp = DepartmentManagerUser.new
              departmentmanageruser_tmp.deserialize(i)
              @ApproveUserInfoSet << departmentmanageruser_tmp
            end
          end
          @UpdateTime = params['UpdateTime']
          @Name = params['Name']
          @ApproveTime = params['ApproveTime']
          @DepartmentId = params['DepartmentId']
          @DepartmentName = params['DepartmentName']
          @DepartmentSequence = params['DepartmentSequence']
          @ApplyUserName = params['ApplyUserName']
          @ApplyRealName = params['ApplyRealName']
          @ApplyTimeVersion = params['ApplyTimeVersion']
        end
      end

      # UnlockUser请求参数结构体
      class UnlockUserRequest < TencentCloud::Common::AbstractModel
        # @param IdSet: 用户id
        # @type IdSet: Array

        attr_accessor :IdSet

        def initialize(idset=nil)
          @IdSet = idset
        end

        def deserialize(params)
          @IdSet = params['IdSet']
        end
      end

      # UnlockUser返回参数结构体
      class UnlockUserResponse < TencentCloud::Common::AbstractModel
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

      # 用户信息
      class User < TencentCloud::Common::AbstractModel
        # @param UserName: 用户名,1 - 128个字符 必须以英文字母开头，只能由a-zA-Z0-9以及+=,.@_-组成，支持邮箱格式
        # @type UserName: String
        # @param RealName: 用户姓名， 最大20个字符，不能包含空白字符
        # @type RealName: String
        # @param Id: 用户ID
        # @type Id: Integer
        # @param Phone: 手机号码， 大陆手机号直接填写，如果是其他国家、地区号码,按照"国家地区代码|手机号"的格式输入。如: "+852|xxxxxxxx"
        # @type Phone: String
        # @param Email: 电子邮件
        # @type Email: String
        # @param ValidateFrom: 用户生效时间，如:"2021-09-22T00:00:00+00:00"
        # 生效、失效时间不填则用户长期有效
        # @type ValidateFrom: String
        # @param ValidateTo: 用户失效时间，如:"2021-09-22T00:00:00+00:00"
        # 生效、失效时间不填则用户长期有效
        # @type ValidateTo: String
        # @param GroupSet: 所属用户组列表
        # @type GroupSet: Array
        # @param AuthType: 认证方式，0 - 本地，1 - LDAP，2 - OAuth
        # @type AuthType: Integer
        # @param ValidateTime: 访问时间段限制， 由0、1组成的字符串，长度168(7 × 24)，代表该用户在一周中允许访问的时间段。字符串中第N个字符代表在一周中的第N个小时， 0 - 代表不允许访问，1 - 代表允许访问
        # @type ValidateTime: String
        # @param Department: 用户所属部门（用于出参）
        # @type Department: :class:`Tencentcloud::Bh.v20230418.models.Department`
        # @param DepartmentId: 用户所属部门（用于入参）
        # @type DepartmentId: String
        # @param ActiveStatus: 激活状态 0 - 未激活 1 - 激活
        # @type ActiveStatus: Integer
        # @param LockStatus: 锁定状态 0 - 未锁定 1 - 锁定
        # @type LockStatus: Integer
        # @param UKeyStatus: ukey绑定状态 0 - 未绑定 1 - 已绑定
        # @type UKeyStatus: Integer
        # @param Status: 状态 与Filter中一致
        # @type Status: String
        # @param AclVersion: 权限版本
        # @type AclVersion: Integer
        # @param UserFrom: 用户来源，0-bh,1-ioa
        # @type UserFrom: Integer
        # @param IOAUserGroup: ioa同步过来的用户相关信息
        # @type IOAUserGroup: :class:`Tencentcloud::Bh.v20230418.models.IOAUserGroup`
        # @param RoleArn: cam角色用户载体
        # @type RoleArn: String

        attr_accessor :UserName, :RealName, :Id, :Phone, :Email, :ValidateFrom, :ValidateTo, :GroupSet, :AuthType, :ValidateTime, :Department, :DepartmentId, :ActiveStatus, :LockStatus, :UKeyStatus, :Status, :AclVersion, :UserFrom, :IOAUserGroup, :RoleArn

        def initialize(username=nil, realname=nil, id=nil, phone=nil, email=nil, validatefrom=nil, validateto=nil, groupset=nil, authtype=nil, validatetime=nil, department=nil, departmentid=nil, activestatus=nil, lockstatus=nil, ukeystatus=nil, status=nil, aclversion=nil, userfrom=nil, ioausergroup=nil, rolearn=nil)
          @UserName = username
          @RealName = realname
          @Id = id
          @Phone = phone
          @Email = email
          @ValidateFrom = validatefrom
          @ValidateTo = validateto
          @GroupSet = groupset
          @AuthType = authtype
          @ValidateTime = validatetime
          @Department = department
          @DepartmentId = departmentid
          @ActiveStatus = activestatus
          @LockStatus = lockstatus
          @UKeyStatus = ukeystatus
          @Status = status
          @AclVersion = aclversion
          @UserFrom = userfrom
          @IOAUserGroup = ioausergroup
          @RoleArn = rolearn
        end

        def deserialize(params)
          @UserName = params['UserName']
          @RealName = params['RealName']
          @Id = params['Id']
          @Phone = params['Phone']
          @Email = params['Email']
          @ValidateFrom = params['ValidateFrom']
          @ValidateTo = params['ValidateTo']
          unless params['GroupSet'].nil?
            @GroupSet = []
            params['GroupSet'].each do |i|
              group_tmp = Group.new
              group_tmp.deserialize(i)
              @GroupSet << group_tmp
            end
          end
          @AuthType = params['AuthType']
          @ValidateTime = params['ValidateTime']
          unless params['Department'].nil?
            @Department = Department.new
            @Department.deserialize(params['Department'])
          end
          @DepartmentId = params['DepartmentId']
          @ActiveStatus = params['ActiveStatus']
          @LockStatus = params['LockStatus']
          @UKeyStatus = params['UKeyStatus']
          @Status = params['Status']
          @AclVersion = params['AclVersion']
          @UserFrom = params['UserFrom']
          unless params['IOAUserGroup'].nil?
            @IOAUserGroup = IOAUserGroup.new
            @IOAUserGroup.deserialize(params['IOAUserGroup'])
          end
          @RoleArn = params['RoleArn']
        end
      end

      # 用户目录信息
      class UserDirectory < TencentCloud::Common::AbstractModel
        # @param Id: <p>目录id</p>
        # @type Id: Integer
        # @param DirId: <p>ioa目录id</p>
        # @type DirId: Integer
        # @param DirName: <p>ioa目录名称</p>
        # @type DirName: String
        # @param Source: <p>ioa关联用户源类型</p>
        # @type Source: Integer
        # @param SourceName: <p>ioa关联用户源名称</p>
        # @type SourceName: String
        # @param UserTotal: <p>目录包含用户数</p>
        # @type UserTotal: Integer
        # @param CreateTime: <p>目录接入时间</p>
        # @type CreateTime: String
        # @param UserOrgSet: <p>目录下的组织细节信息</p>
        # @type UserOrgSet: Array
        # @param AutoSync: <p>是否开启自动同步</p>
        # @type AutoSync: Boolean
        # @param SyncCron: <p>同步周期（5段式 crontab 表达式）</p>
        # @type SyncCron: String
        # @param NextSyncTime: <p>下次同步时间</p><p>参数格式：2026-06-05T11:30:00+08:00</p>
        # @type NextSyncTime: String

        attr_accessor :Id, :DirId, :DirName, :Source, :SourceName, :UserTotal, :CreateTime, :UserOrgSet, :AutoSync, :SyncCron, :NextSyncTime

        def initialize(id=nil, dirid=nil, dirname=nil, source=nil, sourcename=nil, usertotal=nil, createtime=nil, userorgset=nil, autosync=nil, synccron=nil, nextsynctime=nil)
          @Id = id
          @DirId = dirid
          @DirName = dirname
          @Source = source
          @SourceName = sourcename
          @UserTotal = usertotal
          @CreateTime = createtime
          @UserOrgSet = userorgset
          @AutoSync = autosync
          @SyncCron = synccron
          @NextSyncTime = nextsynctime
        end

        def deserialize(params)
          @Id = params['Id']
          @DirId = params['DirId']
          @DirName = params['DirName']
          @Source = params['Source']
          @SourceName = params['SourceName']
          @UserTotal = params['UserTotal']
          @CreateTime = params['CreateTime']
          unless params['UserOrgSet'].nil?
            @UserOrgSet = []
            params['UserOrgSet'].each do |i|
              userorg_tmp = UserOrg.new
              userorg_tmp.deserialize(i)
              @UserOrgSet << userorg_tmp
            end
          end
          @AutoSync = params['AutoSync']
          @SyncCron = params['SyncCron']
          @NextSyncTime = params['NextSyncTime']
        end
      end

      # 同步的ioa用户组织信息
      class UserOrg < TencentCloud::Common::AbstractModel
        # @param OrgId: <p>ioa用户组织id</p>
        # @type OrgId: Integer
        # @param OrgName: <p>ioa用户组织名称</p>
        # @type OrgName: String
        # @param OrgIdPath: <p>ioa用户组织id路径</p>
        # @type OrgIdPath: String
        # @param OrgNamePath: <p>ioa用户组织名称路径</p>
        # @type OrgNamePath: String
        # @param UserTotal: <p>ioa用户组织id下的用户数</p>
        # @type UserTotal: Integer
        # @param BindGroupIds: <p>组织绑定的用户组 id 列表</p>
        # @type BindGroupIds: Array

        attr_accessor :OrgId, :OrgName, :OrgIdPath, :OrgNamePath, :UserTotal, :BindGroupIds

        def initialize(orgid=nil, orgname=nil, orgidpath=nil, orgnamepath=nil, usertotal=nil, bindgroupids=nil)
          @OrgId = orgid
          @OrgName = orgname
          @OrgIdPath = orgidpath
          @OrgNamePath = orgnamepath
          @UserTotal = usertotal
          @BindGroupIds = bindgroupids
        end

        def deserialize(params)
          @OrgId = params['OrgId']
          @OrgName = params['OrgName']
          @OrgIdPath = params['OrgIdPath']
          @OrgNamePath = params['OrgNamePath']
          @UserTotal = params['UserTotal']
          @BindGroupIds = params['BindGroupIds']
        end
      end

    end
  end
end

