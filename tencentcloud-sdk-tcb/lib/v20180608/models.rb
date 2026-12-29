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
  module Tcb
    module V20180608
      # AI 模型信息
      class AIModel < TencentCloud::Common::AbstractModel
        # @param Model: 模型名
        # @type Model: String
        # @param EnableMCP: 是否开启MCP
        # @type EnableMCP: Boolean
        # @param Tags: 标签
        # @type Tags: Array

        attr_accessor :Model, :EnableMCP, :Tags

        def initialize(model=nil, enablemcp=nil, tags=nil)
          @Model = model
          @EnableMCP = enablemcp
          @Tags = tags
        end

        def deserialize(params)
          @Model = params['Model']
          @EnableMCP = params['EnableMCP']
          @Tags = params['Tags']
        end
      end

      # AI 模型信息
      class AIModelGroup < TencentCloud::Common::AbstractModel
        # @param GroupName: <p>模型分组</p><p>枚举值：</p><ul><li>hunyuan-exp： 内置 hunyuan 分组，Models 中包含混元生文模型</li><li>hunyuan-image： 内置 hunyuan 分组，Models 中包含混元生图模型</li><li>deepseek： 内置 deepseek 分组，Models 中包含Deepseek生文模型</li><li>cloudbase： 内置 cloudbase 分组，Models 中包含云开发提供的模型，支持的所有模型可从 DescribeManagedAIModelList 获取</li><li>custom-xxxx： 自定义模型分组，Models 中包含用户自行配置的模型</li></ul>
        # @type GroupName: String
        # @param Models: <p>模型列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Models: Array
        # @param Type: <p>模型类型</p><p>枚举值：</p><ul><li>builtin： 内置模型分组类别</li><li>custom： 用户自定义模型分组类别</li></ul>
        # @type Type: String
        # @param OriginType: <p>原始模型类型</p><p>枚举值：</p><ul><li>builtin： 内置模型类型</li><li>custom： 用户自定义模型类型</li></ul>
        # @type OriginType: String
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param BaseUrl: <p>模型地址</p>
        # @type BaseUrl: String
        # @param Status: <p>模型状态, 1: 开启, 2: 关闭</p>
        # @type Status: Integer
        # @param Secret: <p>模型密钥</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Secret: :class:`Tencentcloud::Tcb.v20180608.models.AIModelSecret`
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String

        attr_accessor :GroupName, :Models, :Type, :OriginType, :Remark, :BaseUrl, :Status, :Secret, :CreateTime, :UpdateTime

        def initialize(groupname=nil, models=nil, type=nil, origintype=nil, remark=nil, baseurl=nil, status=nil, secret=nil, createtime=nil, updatetime=nil)
          @GroupName = groupname
          @Models = models
          @Type = type
          @OriginType = origintype
          @Remark = remark
          @BaseUrl = baseurl
          @Status = status
          @Secret = secret
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @GroupName = params['GroupName']
          unless params['Models'].nil?
            @Models = []
            params['Models'].each do |i|
              aimodel_tmp = AIModel.new
              aimodel_tmp.deserialize(i)
              @Models << aimodel_tmp
            end
          end
          @Type = params['Type']
          @OriginType = params['OriginType']
          @Remark = params['Remark']
          @BaseUrl = params['BaseUrl']
          @Status = params['Status']
          unless params['Secret'].nil?
            @Secret = AIModelSecret.new
            @Secret.deserialize(params['Secret'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # AI模型密钥信息
      class AIModelSecret < TencentCloud::Common::AbstractModel
        # @param SecretSource: 密钥来源
        # @type SecretSource: String
        # @param SecretId: 密钥ID, 和SecretKey一一对应
        # @type SecretId: String
        # @param SecretKey: 密钥Key, 和SecretId一一对应
        # @type SecretKey: String
        # @param ApiKey: ApiKey,SecretKey和ApiKey二选一
        # @type ApiKey: String

        attr_accessor :SecretSource, :SecretId, :SecretKey, :ApiKey

        def initialize(secretsource=nil, secretid=nil, secretkey=nil, apikey=nil)
          @SecretSource = secretsource
          @SecretId = secretid
          @SecretKey = secretkey
          @ApiKey = apikey
        end

        def deserialize(params)
          @SecretSource = params['SecretSource']
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
          @ApiKey = params['ApiKey']
        end
      end

      # 控制模型启用和停止
      class AIModelStatus < TencentCloud::Common::AbstractModel
        # @param Model: <p>模型名称</p>
        # @type Model: String
        # @param Status: <p>开关状态</p><p>枚举值：</p><ul><li>ENABLE： 打开模型</li><li>DISABLE： 关闭模型</li></ul>
        # @type Status: String

        attr_accessor :Model, :Status

        def initialize(model=nil, status=nil)
          @Model = model
          @Status = status
        end

        def deserialize(params)
          @Model = params['Model']
          @Status = params['Status']
        end
      end

      # 域名访问来源配置
      class AccessSourceSetting < TencentCloud::Common::AbstractModel
        # @param SourceType: <p>来源类型</p><p>枚举值：</p><ul><li>PUBLIC： 公网请求</li><li>VPC： VPC 请求</li></ul>
        # @type SourceType: String
        # @param SourceNetworkType: <p>来源网络类型</p><p>枚举值：</p><ul><li>PUBLIC： 公网请求</li><li>VPC： VPC请求</li></ul>
        # @type SourceNetworkType: String
        # @param Action: <p>来源请求状态</p><p>枚举值：</p><ul><li>OPEN： 放通</li><li>CLOSE： 拦截</li></ul>
        # @type Action: String
        # @param WOAAuth: <p>是否开启 WOA 鉴权</p><p>枚举值：</p><ul><li>FORCE_AUTH： 强制鉴权</li><li>NO_AUTH： 不鉴权</li></ul><p>默认值：NO_AUTH</p><p>仅 SourceType = WOA 且 Action= OPEN 时生效</p>
        # @type WOAAuth: String
        # @param AuthToken: <p>WOA 鉴权需要的 Token</p><p>仅 Source Type=WOA 且 WOAAuth = FORCE_AUTH 时必填</p>
        # @type AuthToken: String
        # @param VPCWhiteList: <p>VPC 白名单信息</p><p>仅 SourceType = VPC 时有效; 不传表示不修改</p>
        # @type VPCWhiteList: :class:`Tencentcloud::Tcb.v20180608.models.VPCWhiteListConfig`

        attr_accessor :SourceType, :SourceNetworkType, :Action, :WOAAuth, :AuthToken, :VPCWhiteList

        def initialize(sourcetype=nil, sourcenetworktype=nil, action=nil, woaauth=nil, authtoken=nil, vpcwhitelist=nil)
          @SourceType = sourcetype
          @SourceNetworkType = sourcenetworktype
          @Action = action
          @WOAAuth = woaauth
          @AuthToken = authtoken
          @VPCWhiteList = vpcwhitelist
        end

        def deserialize(params)
          @SourceType = params['SourceType']
          @SourceNetworkType = params['SourceNetworkType']
          @Action = params['Action']
          @WOAAuth = params['WOAAuth']
          @AuthToken = params['AuthToken']
          unless params['VPCWhiteList'].nil?
            @VPCWhiteList = VPCWhiteListConfig.new
            @VPCWhiteList.deserialize(params['VPCWhiteList'])
          end
        end
      end

      # AddProvider请求参数结构体
      class AddProviderRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境 ID，用于唯一标识当前操作所属的云开发环境。</p>
        # @type EnvId: String
        # @param Name: <p>身份源的显示名称，支持国际化多语言配置。用户在登录页面看到的身份源名称将使用该字段，建议根据实际业务场景填写易于识别的名称，例如：企业微信、GitHub 等。</p>
        # @type Name: :class:`Tencentcloud::Tcb.v20180608.models.LocalizedMessage`
        # @param ProviderType: <p>身份源协议类型，决定该身份源使用何种认证协议与第三方平台对接。可选值：<br>OAUTH：标准 OAuth 2.0 协议<br>OIDC：OpenID Connect 协议<br>SAML：SAML 2.0 协议<br>WX_MICRO_APP：微信小程序登录<br>WX_QRCODE_MICRO_APP：微信小程序扫码登录<br>WX_CLOUDBASE_MICRO_APP：云开发托管小程序登录<br>WX_MP：微信公众号网页授权登录<br>WX_OPEN：微信开放平台扫码登录<br>WX_WORK_INTERNAL：企业微信自建应用登录<br>WX_WORK_AGENT：企业微信代开发应用登录<br>WX_WORK_THIRD_PARTY：企业微信第三方应用登录<br>WX_WORK_THIRD_PARTY_ASSOCIATION：企业微信第三方应用关联登录<br>CUSTOM：自定义登录<br>EMAIL：邮箱登录</p>
        # @type ProviderType: String
        # @param Id: <p>身份源的唯一标识符，用于在系统内区分不同的身份源。格式要求：2~32 位，仅支持小写英文字母和数字，不可包含空格或特殊字符。若不填写，系统将自动生成。例如：github、google。</p>
        # @type Id: String
        # @param Picture: <p>身份源图标的访问地址，将展示在登录页的身份源按钮上。建议使用 64×64 像素的 SVG 格式图片以保证清晰度，支持 HTTP/HTTPS 公网可访问的图片链接。</p>
        # @type Picture: String
        # @param Homepage: <p>身份源对应的官方主页地址。该信息将在用户查看自己的第三方账号绑定列表时展示，帮助用户识别已绑定的身份源来源。例如 GitHub 身份源可填写：https://github.com。</p>
        # @type Homepage: String
        # @param Config: <p>身份认证源协议连接配置，包含与第三方平台对接所需的核心参数，如 ClientId、ClientSecret、授权端点、Token 端点、回调地址、Scope、SAML Metadata、请求和响应参数映射等。不同 ProviderType 对应不同的配置项要求。</p>
        # @type Config: :class:`Tencentcloud::Tcb.v20180608.models.ProviderConfig`
        # @param TransparentMode: <p>是否开启透传登录模式。可选值：TRUE（开启）、FALSE（关闭）、UNSPECIFIED（默认为 FALSE，企业微信代开发应用 WX_WORK_AGENT 类型默认为 TRUE）。开启后，平台不会持久化存储用户数据，仅将第三方身份源返回的用户信息透传给业务方，适用于不希望平台留存用户数据的场景。注意：开启透传模式时，ReuseUserId 将自动设为 TRUE，AutoSignUpWithProviderUser 将自动设为 FALSE。</p>
        # @type TransparentMode: String
        # @param Description: <p>身份源的详细描述信息，支持国际化多语言配置。可用于向用户说明该身份源的用途或使用场景，例如：谷歌授权登录。</p>
        # @type Description: :class:`Tencentcloud::Tcb.v20180608.models.LocalizedMessage`
        # @param ReuseUserId: <p>是否直接复用第三方身份源的用户 ID 作为平台的用户 ID。可选值：TRUE（直接复用，适用于已有用户体系迁移场景）、FALSE（不复用，由平台生成独立用户 ID）、UNSPECIFIED（默认为 FALSE，但当 TransparentMode 为 TRUE 时自动设为 TRUE）。注意：开启后需确保第三方用户 ID 的唯一性，避免 ID 冲突。</p>
        # @type ReuseUserId: String
        # @param On: <p>身份源的启用状态。可选值：TRUE（启用，用户可通过该身份源登录）、FALSE（禁用，登录入口将被隐藏，已有绑定关系不受影响）、UNSPECIFIED（默认为 TRUE）。</p>
        # @type On: String
        # @param AutoSignInWhenEmailMatch: <p>是否开启邮箱自动关联登录。可选值：TRUE（开启）、FALSE（关闭）、UNSPECIFIED（默认为 FALSE）。开启后，若第三方身份源返回的邮箱与系统中已有用户的邮箱一致，则自动将该第三方账号与已有用户关联并完成登录，无需用户手动绑定。</p>
        # @type AutoSignInWhenEmailMatch: String
        # @param AutoSignInWhenPhoneNumberMatch: <p>是否开启手机号自动关联登录。可选值：TRUE（开启）、FALSE（关闭）、UNSPECIFIED（默认行为等同 TRUE）。开启后，若第三方身份源返回的手机号与系统中已有用户的手机号一致，则自动将该第三方账号与已有用户关联并完成登录，无需用户手动绑定。注意：该字段默认行为（UNSPECIFIED）与 AutoSignInWhenEmailMatch 不同，手机号匹配在未显式关闭时默认生效。</p>
        # @type AutoSignInWhenPhoneNumberMatch: String

        attr_accessor :EnvId, :Name, :ProviderType, :Id, :Picture, :Homepage, :Config, :TransparentMode, :Description, :ReuseUserId, :On, :AutoSignInWhenEmailMatch, :AutoSignInWhenPhoneNumberMatch

        def initialize(envid=nil, name=nil, providertype=nil, id=nil, picture=nil, homepage=nil, config=nil, transparentmode=nil, description=nil, reuseuserid=nil, on=nil, autosigninwhenemailmatch=nil, autosigninwhenphonenumbermatch=nil)
          @EnvId = envid
          @Name = name
          @ProviderType = providertype
          @Id = id
          @Picture = picture
          @Homepage = homepage
          @Config = config
          @TransparentMode = transparentmode
          @Description = description
          @ReuseUserId = reuseuserid
          @On = on
          @AutoSignInWhenEmailMatch = autosigninwhenemailmatch
          @AutoSignInWhenPhoneNumberMatch = autosigninwhenphonenumbermatch
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['Name'].nil?
            @Name = LocalizedMessage.new
            @Name.deserialize(params['Name'])
          end
          @ProviderType = params['ProviderType']
          @Id = params['Id']
          @Picture = params['Picture']
          @Homepage = params['Homepage']
          unless params['Config'].nil?
            @Config = ProviderConfig.new
            @Config.deserialize(params['Config'])
          end
          @TransparentMode = params['TransparentMode']
          unless params['Description'].nil?
            @Description = LocalizedMessage.new
            @Description.deserialize(params['Description'])
          end
          @ReuseUserId = params['ReuseUserId']
          @On = params['On']
          @AutoSignInWhenEmailMatch = params['AutoSignInWhenEmailMatch']
          @AutoSignInWhenPhoneNumberMatch = params['AutoSignInWhenPhoneNumberMatch']
        end
      end

      # AddProvider返回参数结构体
      class AddProviderResponse < TencentCloud::Common::AbstractModel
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

      # Agent 创建云函数镜像配置
      class AgentRuntimeCodeImageConfig < TencentCloud::Common::AbstractModel
        # @param ImageType: 镜像仓库类型，个人版或者企业版：personal/enterprise
        # @type ImageType: String
        # @param ImageUri: {domain}/{namespace}/{imageName}:{tag}@{digest}
        # @type ImageUri: String
        # @param RegistryId: 用于企业版TCR获取镜像拉取临时凭证，ImageType为"enterprise"时必填
        # @type RegistryId: String
        # @param Command: 容器的启动命令。该参数为可选参数，如果不填写，则默认使用 Dockerfile 中的 Entrypoint。传入规范，填写可运行的指令，例如 python
        # @type Command: String
        # @param Args: 容器的启动参数。该参数为可选参数，如果不填写，则默认使用 Dockerfile 中的 CMD。传入规范，以“空格”作为参数的分割标识，例如 -u app.py
        # @type Args: String
        # @param ContainerImageAccelerate: 镜像加速开关，默认False
        # @type ContainerImageAccelerate: Boolean

        attr_accessor :ImageType, :ImageUri, :RegistryId, :Command, :Args, :ContainerImageAccelerate

        def initialize(imagetype=nil, imageuri=nil, registryid=nil, command=nil, args=nil, containerimageaccelerate=nil)
          @ImageType = imagetype
          @ImageUri = imageuri
          @RegistryId = registryid
          @Command = command
          @Args = args
          @ContainerImageAccelerate = containerimageaccelerate
        end

        def deserialize(params)
          @ImageType = params['ImageType']
          @ImageUri = params['ImageUri']
          @RegistryId = params['RegistryId']
          @Command = params['Command']
          @Args = params['Args']
          @ContainerImageAccelerate = params['ContainerImageAccelerate']
        end
      end

      # AllocateEnv请求参数结构体
      class AllocateEnvRequest < TencentCloud::Common::AbstractModel
        # @param AllocateId: <p>分配请求ID，会按这个值做幂等</p><p>入参限制：长度不超过64</p>
        # @type AllocateId: String
        # @param ExternalAppId: <p>客户平台的应用标识，如果没有则不传</p>
        # @type ExternalAppId: String
        # @param ExternalTag: <p>自定义标签</p><p>参数格式：逗号分隔的 key=value 对，key/value 仅允许字母、数字、下划线。k1=v1,k2=v2</p>
        # @type ExternalTag: String
        # @param RequireFunction: <p>是否需要云函数</p><p>默认值：false</p>
        # @type RequireFunction: Boolean

        attr_accessor :AllocateId, :ExternalAppId, :ExternalTag, :RequireFunction

        def initialize(allocateid=nil, externalappid=nil, externaltag=nil, requirefunction=nil)
          @AllocateId = allocateid
          @ExternalAppId = externalappid
          @ExternalTag = externaltag
          @RequireFunction = requirefunction
        end

        def deserialize(params)
          @AllocateId = params['AllocateId']
          @ExternalAppId = params['ExternalAppId']
          @ExternalTag = params['ExternalTag']
          @RequireFunction = params['RequireFunction']
        end
      end

      # AllocateEnv返回参数结构体
      class AllocateEnvResponse < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param ExternalAppId: <p>回显    客户平台的应用标识，如果没有则不传</p>
        # @type ExternalAppId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EnvId, :ExternalAppId, :RequestId

        def initialize(envid=nil, externalappid=nil, requestid=nil)
          @EnvId = envid
          @ExternalAppId = externalappid
          @RequestId = requestid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ExternalAppId = params['ExternalAppId']
          @RequestId = params['RequestId']
        end
      end

      # API Key 访问凭证信息。描述云开发环境下 API Key 的完整信息，包括标识符、名称、令牌值、创建时间和过期时间。支持两种类型：api_key（服务端管理员访问凭证，用于服务端接口调用的身份认证，可设置有效期，单个环境最多 5 个）和 publish_key（前端匿名访问凭证，固定有效期，每个环境仅保留一个）。注意：令牌值（ApiKey 字段）仅在创建时返回完整明文，列表查询时将进行脱敏处理。
      class ApiKeyToken < TencentCloud::Common::AbstractModel
        # @param KeyId: API Key 的唯一标识符，由系统基于 UUID 自动生成的 Base64 URL 编码字符串。后续对该 API Key 进行删除、修改名称或精确查询操作时，均需使用该值作为定位参数
        # @type KeyId: String
        # @param Name: API Key 的名称，即创建时传入的 KeyName 参数值。对于 publish_key 类型，该值固定为 publish_key
        # @type Name: String
        # @param ApiKey: API Key 的令牌值（JWT 格式），用于服务端接口调用时的身份认证。出于安全考虑，仅在创建时返回一次完整明文；后续通过列表查询接口获取时，api_key 类型将进行脱敏处理；publish_key 类型始终返回完整明文。请在创建后妥善保存
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApiKey: String
        # @param ExpireAt: API Key 的过期时间，格式遵循 ISO 8601 标准。对于 api_key 类型：若创建时未指定有效期（ExpireIn），则该字段不返回，表示永不过期；若指定了有效期，则返回具体的过期时间。对于 publish_key 类型：始终返回，固定为约 2099 年
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireAt: String
        # @param CreateAt: API Key 的创建时间，格式遵循 ISO 8601 标准。对于 api_key 类型：为该 Key 实际创建时的时间。对于 publish_key 类型：若环境下已存在 publish_key 记录，则返回首次创建的时间而非本次调用时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateAt: String

        attr_accessor :KeyId, :Name, :ApiKey, :ExpireAt, :CreateAt

        def initialize(keyid=nil, name=nil, apikey=nil, expireat=nil, createat=nil)
          @KeyId = keyid
          @Name = name
          @ApiKey = apikey
          @ExpireAt = expireat
          @CreateAt = createat
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Name = params['Name']
          @ApiKey = params['ApiKey']
          @ExpireAt = params['ExpireAt']
          @CreateAt = params['CreateAt']
        end
      end

      # AssumeRoleForAllocatedEnv请求参数结构体
      class AssumeRoleForAllocatedEnvRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # AssumeRoleForAllocatedEnv返回参数结构体
      class AssumeRoleForAllocatedEnvResponse < TencentCloud::Common::AbstractModel
        # @param SecretId: <p>SecretId</p>
        # @type SecretId: String
        # @param SecretKey: <p>SecretKey</p>
        # @type SecretKey: String
        # @param Token: <p>Token值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Token: String
        # @param ExpiredTime: <p>过期时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpiredTime: Integer
        # @param IsCache: <p>是否从缓存中加载。标明该值是否实时从sts服务获取，还是从缓存中获取。调用方可不关心</p>
        # @type IsCache: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SecretId, :SecretKey, :Token, :ExpiredTime, :IsCache, :RequestId

        def initialize(secretid=nil, secretkey=nil, token=nil, expiredtime=nil, iscache=nil, requestid=nil)
          @SecretId = secretid
          @SecretKey = secretkey
          @Token = token
          @ExpiredTime = expiredtime
          @IsCache = iscache
          @RequestId = requestid
        end

        def deserialize(params)
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
          @Token = params['Token']
          @ExpiredTime = params['ExpiredTime']
          @IsCache = params['IsCache']
          @RequestId = params['RequestId']
        end
      end

      # 认证配置对象
      class AuthConfig < TencentCloud::Common::AbstractModel
        # @param CustomOauthEnabled: <p>启用自定义OAuth Provider</p>
        # @type CustomOauthEnabled: Boolean
        # @param DisableSignup: <p>关闭注册</p>
        # @type DisableSignup: Boolean
        # @param ExternalAnonymousUsersEnabled: <p>允许匿名用户</p>
        # @type ExternalAnonymousUsersEnabled: Boolean
        # @param ExternalAppleAdditionalClientIds: <p>Apple 附加client id。<br>在主 Client ID 之外，追加该 provider 可接受的其他 Client ID，用于 id_token 的 aud 校验白名单。仅 grant_type=id_token 登录（原生 SDK 登录）；授权码流程只用主 Client ID。<br>使用场景：<br>Apple 的 Web 登录用 Services ID，iOS/macOS 原生「Sign in with Apple」用 App Bundle ID，两者 ID 不同，都需被接受。</p>
        # @type ExternalAppleAdditionalClientIds: String
        # @param ExternalAppleClientId: <p>apple OAuth client id</p>
        # @type ExternalAppleClientId: String
        # @param ExternalAppleEnabled: <p>apple 启用开关</p>
        # @type ExternalAppleEnabled: Boolean
        # @param ExternalAppleSecret: <p>apple OAuth client secret(敏感)</p>
        # @type ExternalAppleSecret: String
        # @param ExternalEmailEnabled: <p>启用邮箱登录</p>
        # @type ExternalEmailEnabled: Boolean
        # @param ExternalEmailMagicLinkEnabled: <p>启用邮箱MagicLink</p>
        # @type ExternalEmailMagicLinkEnabled: Boolean
        # @param ExternalGithubClientId: <p>github OAuth client id</p>
        # @type ExternalGithubClientId: String
        # @param ExternalGithubEnabled: <p>github 启用开关</p>
        # @type ExternalGithubEnabled: Boolean
        # @param ExternalGithubSecret: <p>github OAuth client secret(敏感)</p>
        # @type ExternalGithubSecret: String
        # @param ExternalPhoneEnabled: <p>启用手机号登录</p>
        # @type ExternalPhoneEnabled: Boolean
        # @param ExternalRedirectUrl: <p>OAuth默认回调URL</p>
        # @type ExternalRedirectUrl: String
        # @param JwtExp: <p>JWT过期时间(秒)</p>
        # @type JwtExp: Integer
        # @param MailerAllowUnverifiedEmailSignIns: <p>允许未验证邮箱登录</p>
        # @type MailerAllowUnverifiedEmailSignIns: Boolean
        # @param MailerAUTOCONFIRM: <p>免邮箱验证</p>
        # @type MailerAUTOCONFIRM: Boolean
        # @param MailerOtpExp: <p>邮件OTP过期(秒)</p>
        # @type MailerOtpExp: Integer
        # @param MailerOtpLength: <p>邮件OTP长度</p>
        # @type MailerOtpLength: Integer
        # @param MailerSecureEmailChangeEnabled: <p>安全邮箱变更</p>
        # @type MailerSecureEmailChangeEnabled: Boolean
        # @param MailerSubjectsConfirmation: <p>确认邮件主题</p>
        # @type MailerSubjectsConfirmation: String
        # @param MailerSubjectsEmailChange: <p>邮箱变更邮件主题</p>
        # @type MailerSubjectsEmailChange: String
        # @param MailerSubjectsInvite: <p>邀请邮件主题</p>
        # @type MailerSubjectsInvite: String
        # @param MailerSubjectsMagicLink: <p>魔法链接邮件主题</p>
        # @type MailerSubjectsMagicLink: String
        # @param MailerSubjectsREAUTHENTICATION: <p>重认证邮件主题</p>
        # @type MailerSubjectsREAUTHENTICATION: String
        # @param MailerSubjectsRecovery: <p>密码恢复邮件主题</p>
        # @type MailerSubjectsRecovery: String
        # @param MailerSubjectsPasswordChangedNotification: <p>密码已变更通知邮件主题</p>
        # @type MailerSubjectsPasswordChangedNotification: String
        # @param MailerSubjectsEmailChangedNotification: <p>邮箱已变更通知邮件主题</p>
        # @type MailerSubjectsEmailChangedNotification: String
        # @param MailerSubjectsPhoneChangedNotification: <p>手机号已变更通知邮件主题</p>
        # @type MailerSubjectsPhoneChangedNotification: String
        # @param MailerSubjectsIdentityLinkedNotification: <p>身份已绑定通知邮件主题</p>
        # @type MailerSubjectsIdentityLinkedNotification: String
        # @param MailerSubjectsIdentityUnLinkedNotification: <p>身份已解绑通知邮件主题</p>
        # @type MailerSubjectsIdentityUnLinkedNotification: String
        # @param MailerSubjectsMfaFactorEnrolledNotification: <p>MFA因子已绑定通知邮件主题</p>
        # @type MailerSubjectsMfaFactorEnrolledNotification: String
        # @param MailerSubjectsMfaFactorUnEnrolledNotification: <p>MFA因子已解绑通知邮件主题</p>
        # @type MailerSubjectsMfaFactorUnEnrolledNotification: String
        # @param MailerTemplatesConfirmationContent: <p>确认邮件模板正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_CONFIRMATION_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesConfirmationContent: String
        # @param MailerTemplatesEmailChangeContent: <p>邮箱变更邮件模板正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_EMAIL_CHANGE_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesEmailChangeContent: String
        # @param MailerTemplatesInviteContent: <p>邀请邮件模板正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_INVITE_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesInviteContent: String
        # @param MailerTemplatesMagicLinkContent: <p>魔法链接邮件模板正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_MAGIC_LINK_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesMagicLinkContent: String
        # @param MailerTemplatesREAUTHENTICATIONContent: <p>重认证邮件模板正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_REAUTHENTICATION_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesREAUTHENTICATIONContent: String
        # @param MailerTemplatesRecoveryContent: <p>密码恢复邮件模板正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_RECOVERY_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesRecoveryContent: String
        # @param MailerTemplatesPasswordChangedNotificationContent: <p>密码已变更通知邮件正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_PASSWORD_CHANGED_NOTIFICATION_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesPasswordChangedNotificationContent: String
        # @param MailerTemplatesEmailChangedNotificationContent: <p>邮箱已变更通知邮件正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_EMAIL_CHANGED_NOTIFICATION_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesEmailChangedNotificationContent: String
        # @param MailerTemplatesPhoneChangedNotificationContent: <p>手机号已变更通知邮件正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_PHONE_CHANGED_NOTIFICATION_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesPhoneChangedNotificationContent: String
        # @param MailerTemplatesIdentityLinkedNotificationContent: <p>身份已绑定通知邮件正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_IDENTITY_LINKED_NOTIFICATION_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesIdentityLinkedNotificationContent: String
        # @param MailerTemplatesIdentityUnLinkedNotificationContent: <p>身份已解绑通知邮件正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_IDENTITY_UNLINKED_NOTIFICATION_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesIdentityUnLinkedNotificationContent: String
        # @param MailerTemplatesMfaFactorEnrolledNotificationContent: <p>MFA因子已绑定通知邮件正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_MFA_FACTOR_ENROLLED_NOTIFICATION_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesMfaFactorEnrolledNotificationContent: String
        # @param MailerTemplatesMfaFactorUnEnrolledNotificationContent: <p>MFA因子已解绑通知邮件正文(内联HTML,对齐Supabase Management API的MAILER_TEMPLATES_MFA_FACTOR_UNENROLLED_NOTIFICATION_CONTENT;非空时直接作邮件正文)</p>
        # @type MailerTemplatesMfaFactorUnEnrolledNotificationContent: String
        # @param MailerNotificationsPasswordChangedEnabled: <p>启用密码已变更通知邮件(对齐Supabase MAILER_NOTIFICATIONS_PASSWORD_CHANGED_ENABLED)</p>
        # @type MailerNotificationsPasswordChangedEnabled: Boolean
        # @param MailerNotificationsEmailChangedEnabled: <p>启用邮箱已变更通知邮件(对齐Supabase MAILER_NOTIFICATIONS_EMAIL_CHANGED_ENABLED)</p>
        # @type MailerNotificationsEmailChangedEnabled: Boolean
        # @param MailerNotificationsPhoneChangedEnabled: <p>启用手机号已变更通知邮件(对齐Supabase MAILER_NOTIFICATIONS_PHONE_CHANGED_ENABLED)</p>
        # @type MailerNotificationsPhoneChangedEnabled: Boolean
        # @param MailerNotificationsIdentityLinkedEnabled: <p>启用身份已绑定通知邮件(对齐Supabase MAILER_NOTIFICATIONS_IDENTITY_LINKED_ENABLED)</p>
        # @type MailerNotificationsIdentityLinkedEnabled: Boolean
        # @param MailerNotificationsIdentityUnLinkedEnabled: <p>启用身份已解绑通知邮件(对齐Supabase MAILER_NOTIFICATIONS_IDENTITY_UNLINKED_ENABLED)</p>
        # @type MailerNotificationsIdentityUnLinkedEnabled: Boolean
        # @param MailerNotificationsMfaFactorEnrolledEnabled: <p>启用MFA因子已绑定通知邮件(对齐Supabase MAILER_NOTIFICATIONS_MFA_FACTOR_ENROLLED_ENABLED)</p>
        # @type MailerNotificationsMfaFactorEnrolledEnabled: Boolean
        # @param MailerNotificationsMfaFactorUnEnrolledEnabled: <p>启用MFA因子已解绑通知邮件(对齐Supabase MAILER_NOTIFICATIONS_MFA_FACTOR_UNENROLLED_ENABLED)</p>
        # @type MailerNotificationsMfaFactorUnEnrolledEnabled: Boolean
        # @param MailerUrlPathsConfirmation: <p>确认邮件回跳URL相对路径</p>
        # @type MailerUrlPathsConfirmation: String
        # @param MailerUrlPathsEmailChange: <p>邮箱变更邮件回跳URL相对路径</p>
        # @type MailerUrlPathsEmailChange: String
        # @param MailerUrlPathsInvite: <p>邀请邮件回跳URL相对路径</p>
        # @type MailerUrlPathsInvite: String
        # @param MailerUrlPathsRecovery: <p>密码恢复邮件回跳URL相对路径</p>
        # @type MailerUrlPathsRecovery: String
        # @param PasswordMinLength: <p>密码最短长度</p>
        # @type PasswordMinLength: Integer
        # @param PasswordRequiredCharacters: <p>密码必需字符类别</p>
        # @type PasswordRequiredCharacters: String
        # @param RateLimitAnonymousUsers: <p>匿名用户请求上限</p>
        # @type RateLimitAnonymousUsers: Integer
        # @param RateLimitEmailSent: <p>每小时发信上限</p>
        # @type RateLimitEmailSent: Integer
        # @param RateLimitOtp: <p>每小时OTP上限</p>
        # @type RateLimitOtp: Integer
        # @param RateLimitSmsSent: <p>每小时发短信上限</p>
        # @type RateLimitSmsSent: Integer
        # @param RateLimitTokenRefresh: <p>5分钟token refresh上限</p>
        # @type RateLimitTokenRefresh: Integer
        # @param RateLimitVerify: <p>5分钟verify上限</p>
        # @type RateLimitVerify: Integer
        # @param SamlAllowEncryptedAssertions: <p>允许加密断言</p>
        # @type SamlAllowEncryptedAssertions: Boolean
        # @param SamlEnabled: <p>启用SAML</p>
        # @type SamlEnabled: Boolean
        # @param SamlExternalUrl: <p>SAML对外URL</p>
        # @type SamlExternalUrl: String
        # @param SecurityCaptchaEnabled: <p>启用CAPTCHA</p>
        # @type SecurityCaptchaEnabled: Boolean
        # @param SecurityCaptchaProvider: <p>CAPTCHA提供商(hcaptcha/turnstile)</p>
        # @type SecurityCaptchaProvider: String
        # @param SecurityCaptchaSecret: <p>CAPTCHA密钥(敏感)</p>
        # @type SecurityCaptchaSecret: String
        # @param SecurityManualLinkingEnabled: <p>允许手动绑定identity</p>
        # @type SecurityManualLinkingEnabled: Boolean
        # @param SecurityRefreshTokenReuseInterval: <p>refresh token复用窗口(秒)</p>
        # @type SecurityRefreshTokenReuseInterval: Integer
        # @param SecurityUpdatePwdReAuth: <p>SecurityUpdatePwdReAuth</p>
        # @type SecurityUpdatePwdReAuth: Boolean
        # @param SiteUrl: <p>主站URL</p>
        # @type SiteUrl: String
        # @param SmsAUTOCONFIRM: <p>是否免短信验证直接确认手机号</p>
        # @type SmsAUTOCONFIRM: Boolean
        # @param SmsMaxFrequency: <p>同一手机号最短发信间隔(秒)</p>
        # @type SmsMaxFrequency: Integer
        # @param SmsOtpExp: <p>短信OTP过期时间(秒)</p>
        # @type SmsOtpExp: Integer
        # @param SmsOtpLength: <p>短信OTP长度</p>
        # @type SmsOtpLength: Integer
        # @param SmsProvider: <p>短信服务商(twilio/messagebird/textlocal/vonage等)</p>
        # @type SmsProvider: String
        # @param SmsTestOtp: <p>测试用固定OTP(手机号:验证码,多个逗号分隔)</p>
        # @type SmsTestOtp: String
        # @param SmtpAdminEmail: <p>SMTP管理员邮箱</p>
        # @type SmtpAdminEmail: String
        # @param SmtpHeaders: <p>自定义SMTP头(JSON)</p>
        # @type SmtpHeaders: String
        # @param SmtpHost: <p>SMTP主机</p>
        # @type SmtpHost: String
        # @param SmtpLoggingEnabled: <p>SMTP日志</p>
        # @type SmtpLoggingEnabled: Boolean
        # @param SmtpMaxFrequency: <p>最短发信间隔(秒)</p>
        # @type SmtpMaxFrequency: Integer
        # @param SmtpPass: <p>SMTP密码(敏感)</p>
        # @type SmtpPass: String
        # @param SmtpPort: <p>SMTP端口</p>
        # @type SmtpPort: Integer
        # @param SmtpSenderName: <p>发件人名称</p>
        # @type SmtpSenderName: String
        # @param SmtpUser: <p>SMTP用户</p>
        # @type SmtpUser: String
        # @param UriAllowList: <p>重定向白名单(CSV)</p>
        # @type UriAllowList: String
        # @param SecurityUpdatePwdCurrentPwd: <p>更新时需要输入当前密码</p>
        # @type SecurityUpdatePwdCurrentPwd: Boolean
        # @param ExternalAppleEmailOptional: <p>允许没有电子邮件地址的用户使用</p>
        # @type ExternalAppleEmailOptional: Boolean
        # @param SmsTestOtpValidUntil: <p>测试OTP有效期截止时间</p>
        # @type SmsTestOtpValidUntil: String
        # @param SmsBYOAuthType: <p>BYO短信授权方式(secret_key=自填密钥,默认;assume_role=CAM策略授权,仅腾讯云,发送时按envID取STS临时凭证,无需托管密钥)</p>
        # @type SmsBYOAuthType: String
        # @param SmsBYOSecretId: <p>BYO短信 SecretId(阿里云为AccessKey ID;auth_type=secret_key时必填,明文存储可回显)</p>
        # @type SmsBYOSecretId: String
        # @param SmsBYOSecretKey: <p>BYO短信 SecretKey(阿里云为AccessKey Secret;敏感,加密落库,回读掩码)</p>
        # @type SmsBYOSecretKey: String
        # @param SmsBYOCredentialKeyId: <p>BYO短信凭据keyID(凭据管理服务托管密钥的引用,与自填密钥二选一)</p>
        # @type SmsBYOCredentialKeyId: String
        # @param SmsBYOSdkAppId: <p>腾讯云短信 SDK AppId(仅腾讯云;阿里云无需填写)</p>
        # @type SmsBYOSdkAppId: String
        # @param SmsBYOSignName: <p>短信签名(腾讯云/阿里云通用)</p>
        # @type SmsBYOSignName: String
        # @param SmsBYOTemplateId: <p>短信模板ID(阿里云填模板CODE;模板变量固定为${code})</p>
        # @type SmsBYOTemplateId: String
        # @param SmsBYOSenderId: <p>短信SenderId(可选,仅腾讯云国际/港澳台短信,国内必须为空)</p>
        # @type SmsBYOSenderId: String
        # @param SmsBYOTemplateExtendParam: <p>当短信自定义模板含多个占位符时，平台只负责生成验证码值，其余占位符由调用方在此提供。  无需提供验证码对应的占位的值，验证码由云开发平台侧生成。 如果是命名占位的服务商的短信模板，这里的参数按照需要对应的占位的key和value，会按照对应的key和value在发送短信时，填充到模板中。 如果是序号占位的服务商的短信模板，这里的参数不需要key, 只需要填写对应的value, 会按照填写的顺序依次填充到模板中。</p><p>参数格式：必须是json类型的字符串</p>
        # @type SmsBYOTemplateExtendParam: String
        # @param SmsBYOType: <p>短信验证码发送通道类型。</p><p>枚举值：</p><ul><li>template： 自定义短信模板配置，需要配置对应的短信服务商使用<br>腾讯云 · 凭据管理服务托管（keyID(云开发平台-扩展功能-授权管理界面获取， 如果不填会默认创建一个key) + ak/sk）<br>&quot;Config&quot;: {<br>  &quot;SmsBYOType&quot;: &quot;template&quot;,<br>  &quot;SmsProvider&quot;: &quot;tencent&quot;,<br>  &quot;SmsBYOAuthType&quot;: &quot;secret_key&quot;,<br>  &quot;SmsBYOSdkAppId&quot;: &quot;1400000000&quot;,<br>  &quot;SmsBYOSignName&quot;: &quot;签名&quot;,<br>  &quot;SmsBYOTemplateId&quot;: &quot;123456&quot;,<br>  &quot;SmsBYOCredentialKeyId&quot;: &quot;smsLoginKey_tencent_cn&quot;,<br>  &quot;SmsBYOSecretId&quot;: &quot;AKID-xxx&quot;,<br>  &quot;SmsBYOSecretKey&quot;: &quot;sk-xxx&quot;<br>}<br>腾讯云 · CAM 策略授权（仅限同一个uin账号下）<br>&quot;Config&quot;: {<br>  &quot;SmsBYOType&quot;: &quot;template&quot;,<br>  &quot;SmsProvider&quot;: &quot;tencent&quot;,<br>  &quot;SmsBYOAuthType&quot;: &quot;assume_role&quot;,<br>  &quot;SmsBYOSdkAppId&quot;: &quot;1400000000&quot;,<br>  &quot;SmsBYOSignName&quot;: &quot;签名&quot;,<br>  &quot;SmsBYOTemplateId&quot;: &quot;123456&quot;<br>}</li><li>function： 使用云函数作为短信发送通道，需配合 CloudFunction 参数使用</li></ul>
        # @type SmsBYOType: String
        # @param SmsBYOFunctionName: <p>发送验证码的云函数名，当前仅支持 SendVerificationCode。</p><p>函数入参：</p><ul><li>Mobile：字符串（手机号，连续 E.164 格式，如 +8613800000000）</li><li>VerificationCode：字符串（验证码，如 123456）</li></ul><p>函数返回值：</p><ul><li>ErrorCode：int（0 表示成功，非 0 表示失败）</li><li>ErrorMessage：字符串（ErrorCode 非 0 时返回错误信息）</li></ul>
        # @type SmsBYOFunctionName: String
        # @param ExternalGoogleEnabled: <p>Google 登录总开关。默认 false。关闭后 /authorize?provider=google 与 signInWithIdToken（google issuer）均不可用</p>
        # @type ExternalGoogleEnabled: Boolean
        # @param ExternalGoogleClientId: <p>Google Cloud Console 创建的 OAuth Client ID（通常是 xxx.apps.googleusercontent.com）。</p>
        # @type ExternalGoogleClientId: String
        # @param ExternalGoogleSecret: <p>Google Client Id对应的Client Secret（GOCSPX- 前缀）。</p>
        # @type ExternalGoogleSecret: String
        # @param ExternalGoogleAdditionalClientIds: <p>Google附加的Client ID。<br>在主 Client ID 之外，追加该 provider 可接受的其他 Client ID，用于 id_token 的 aud 校验白名单。仅 grant_type=id_token 登录（原生 SDK 登录）；授权码流程只用主 Client ID。<br>使用场景：<br>Web / iOS / Android 在 Google Cloud Console 是三个独立 OAuth Client，client_id 各不相同。原生端用 Google SDK 登录拿到的 id_token，其 aud 是平台自己的 client_id，不是 Web 端的。不配则报 Unacceptable audience in id_token。</p>
        # @type ExternalGoogleAdditionalClientIds: String
        # @param ExternalGoogleSkipNonceCheck: <p>Google跳过 OIDC id_token 的 nonce 校验。默认 false。仅当第三方端自身不回传 nonce 时才开，开启会削弱重放防护，生产不建议</p>
        # @type ExternalGoogleSkipNonceCheck: Boolean

        attr_accessor :CustomOauthEnabled, :DisableSignup, :ExternalAnonymousUsersEnabled, :ExternalAppleAdditionalClientIds, :ExternalAppleClientId, :ExternalAppleEnabled, :ExternalAppleSecret, :ExternalEmailEnabled, :ExternalEmailMagicLinkEnabled, :ExternalGithubClientId, :ExternalGithubEnabled, :ExternalGithubSecret, :ExternalPhoneEnabled, :ExternalRedirectUrl, :JwtExp, :MailerAllowUnverifiedEmailSignIns, :MailerAUTOCONFIRM, :MailerOtpExp, :MailerOtpLength, :MailerSecureEmailChangeEnabled, :MailerSubjectsConfirmation, :MailerSubjectsEmailChange, :MailerSubjectsInvite, :MailerSubjectsMagicLink, :MailerSubjectsREAUTHENTICATION, :MailerSubjectsRecovery, :MailerSubjectsPasswordChangedNotification, :MailerSubjectsEmailChangedNotification, :MailerSubjectsPhoneChangedNotification, :MailerSubjectsIdentityLinkedNotification, :MailerSubjectsIdentityUnLinkedNotification, :MailerSubjectsMfaFactorEnrolledNotification, :MailerSubjectsMfaFactorUnEnrolledNotification, :MailerTemplatesConfirmationContent, :MailerTemplatesEmailChangeContent, :MailerTemplatesInviteContent, :MailerTemplatesMagicLinkContent, :MailerTemplatesREAUTHENTICATIONContent, :MailerTemplatesRecoveryContent, :MailerTemplatesPasswordChangedNotificationContent, :MailerTemplatesEmailChangedNotificationContent, :MailerTemplatesPhoneChangedNotificationContent, :MailerTemplatesIdentityLinkedNotificationContent, :MailerTemplatesIdentityUnLinkedNotificationContent, :MailerTemplatesMfaFactorEnrolledNotificationContent, :MailerTemplatesMfaFactorUnEnrolledNotificationContent, :MailerNotificationsPasswordChangedEnabled, :MailerNotificationsEmailChangedEnabled, :MailerNotificationsPhoneChangedEnabled, :MailerNotificationsIdentityLinkedEnabled, :MailerNotificationsIdentityUnLinkedEnabled, :MailerNotificationsMfaFactorEnrolledEnabled, :MailerNotificationsMfaFactorUnEnrolledEnabled, :MailerUrlPathsConfirmation, :MailerUrlPathsEmailChange, :MailerUrlPathsInvite, :MailerUrlPathsRecovery, :PasswordMinLength, :PasswordRequiredCharacters, :RateLimitAnonymousUsers, :RateLimitEmailSent, :RateLimitOtp, :RateLimitSmsSent, :RateLimitTokenRefresh, :RateLimitVerify, :SamlAllowEncryptedAssertions, :SamlEnabled, :SamlExternalUrl, :SecurityCaptchaEnabled, :SecurityCaptchaProvider, :SecurityCaptchaSecret, :SecurityManualLinkingEnabled, :SecurityRefreshTokenReuseInterval, :SecurityUpdatePwdReAuth, :SiteUrl, :SmsAUTOCONFIRM, :SmsMaxFrequency, :SmsOtpExp, :SmsOtpLength, :SmsProvider, :SmsTestOtp, :SmtpAdminEmail, :SmtpHeaders, :SmtpHost, :SmtpLoggingEnabled, :SmtpMaxFrequency, :SmtpPass, :SmtpPort, :SmtpSenderName, :SmtpUser, :UriAllowList, :SecurityUpdatePwdCurrentPwd, :ExternalAppleEmailOptional, :SmsTestOtpValidUntil, :SmsBYOAuthType, :SmsBYOSecretId, :SmsBYOSecretKey, :SmsBYOCredentialKeyId, :SmsBYOSdkAppId, :SmsBYOSignName, :SmsBYOTemplateId, :SmsBYOSenderId, :SmsBYOTemplateExtendParam, :SmsBYOType, :SmsBYOFunctionName, :ExternalGoogleEnabled, :ExternalGoogleClientId, :ExternalGoogleSecret, :ExternalGoogleAdditionalClientIds, :ExternalGoogleSkipNonceCheck

        def initialize(customoauthenabled=nil, disablesignup=nil, externalanonymoususersenabled=nil, externalappleadditionalclientids=nil, externalappleclientid=nil, externalappleenabled=nil, externalapplesecret=nil, externalemailenabled=nil, externalemailmagiclinkenabled=nil, externalgithubclientid=nil, externalgithubenabled=nil, externalgithubsecret=nil, externalphoneenabled=nil, externalredirecturl=nil, jwtexp=nil, mailerallowunverifiedemailsignins=nil, mailerautoconfirm=nil, mailerotpexp=nil, mailerotplength=nil, mailersecureemailchangeenabled=nil, mailersubjectsconfirmation=nil, mailersubjectsemailchange=nil, mailersubjectsinvite=nil, mailersubjectsmagiclink=nil, mailersubjectsreauthentication=nil, mailersubjectsrecovery=nil, mailersubjectspasswordchangednotification=nil, mailersubjectsemailchangednotification=nil, mailersubjectsphonechangednotification=nil, mailersubjectsidentitylinkednotification=nil, mailersubjectsidentityunlinkednotification=nil, mailersubjectsmfafactorenrollednotification=nil, mailersubjectsmfafactorunenrollednotification=nil, mailertemplatesconfirmationcontent=nil, mailertemplatesemailchangecontent=nil, mailertemplatesinvitecontent=nil, mailertemplatesmagiclinkcontent=nil, mailertemplatesreauthenticationcontent=nil, mailertemplatesrecoverycontent=nil, mailertemplatespasswordchangednotificationcontent=nil, mailertemplatesemailchangednotificationcontent=nil, mailertemplatesphonechangednotificationcontent=nil, mailertemplatesidentitylinkednotificationcontent=nil, mailertemplatesidentityunlinkednotificationcontent=nil, mailertemplatesmfafactorenrollednotificationcontent=nil, mailertemplatesmfafactorunenrollednotificationcontent=nil, mailernotificationspasswordchangedenabled=nil, mailernotificationsemailchangedenabled=nil, mailernotificationsphonechangedenabled=nil, mailernotificationsidentitylinkedenabled=nil, mailernotificationsidentityunlinkedenabled=nil, mailernotificationsmfafactorenrolledenabled=nil, mailernotificationsmfafactorunenrolledenabled=nil, mailerurlpathsconfirmation=nil, mailerurlpathsemailchange=nil, mailerurlpathsinvite=nil, mailerurlpathsrecovery=nil, passwordminlength=nil, passwordrequiredcharacters=nil, ratelimitanonymoususers=nil, ratelimitemailsent=nil, ratelimitotp=nil, ratelimitsmssent=nil, ratelimittokenrefresh=nil, ratelimitverify=nil, samlallowencryptedassertions=nil, samlenabled=nil, samlexternalurl=nil, securitycaptchaenabled=nil, securitycaptchaprovider=nil, securitycaptchasecret=nil, securitymanuallinkingenabled=nil, securityrefreshtokenreuseinterval=nil, securityupdatepwdreauth=nil, siteurl=nil, smsautoconfirm=nil, smsmaxfrequency=nil, smsotpexp=nil, smsotplength=nil, smsprovider=nil, smstestotp=nil, smtpadminemail=nil, smtpheaders=nil, smtphost=nil, smtploggingenabled=nil, smtpmaxfrequency=nil, smtppass=nil, smtpport=nil, smtpsendername=nil, smtpuser=nil, uriallowlist=nil, securityupdatepwdcurrentpwd=nil, externalappleemailoptional=nil, smstestotpvaliduntil=nil, smsbyoauthtype=nil, smsbyosecretid=nil, smsbyosecretkey=nil, smsbyocredentialkeyid=nil, smsbyosdkappid=nil, smsbyosignname=nil, smsbyotemplateid=nil, smsbyosenderid=nil, smsbyotemplateextendparam=nil, smsbyotype=nil, smsbyofunctionname=nil, externalgoogleenabled=nil, externalgoogleclientid=nil, externalgooglesecret=nil, externalgoogleadditionalclientids=nil, externalgoogleskipnoncecheck=nil)
          @CustomOauthEnabled = customoauthenabled
          @DisableSignup = disablesignup
          @ExternalAnonymousUsersEnabled = externalanonymoususersenabled
          @ExternalAppleAdditionalClientIds = externalappleadditionalclientids
          @ExternalAppleClientId = externalappleclientid
          @ExternalAppleEnabled = externalappleenabled
          @ExternalAppleSecret = externalapplesecret
          @ExternalEmailEnabled = externalemailenabled
          @ExternalEmailMagicLinkEnabled = externalemailmagiclinkenabled
          @ExternalGithubClientId = externalgithubclientid
          @ExternalGithubEnabled = externalgithubenabled
          @ExternalGithubSecret = externalgithubsecret
          @ExternalPhoneEnabled = externalphoneenabled
          @ExternalRedirectUrl = externalredirecturl
          @JwtExp = jwtexp
          @MailerAllowUnverifiedEmailSignIns = mailerallowunverifiedemailsignins
          @MailerAUTOCONFIRM = mailerautoconfirm
          @MailerOtpExp = mailerotpexp
          @MailerOtpLength = mailerotplength
          @MailerSecureEmailChangeEnabled = mailersecureemailchangeenabled
          @MailerSubjectsConfirmation = mailersubjectsconfirmation
          @MailerSubjectsEmailChange = mailersubjectsemailchange
          @MailerSubjectsInvite = mailersubjectsinvite
          @MailerSubjectsMagicLink = mailersubjectsmagiclink
          @MailerSubjectsREAUTHENTICATION = mailersubjectsreauthentication
          @MailerSubjectsRecovery = mailersubjectsrecovery
          @MailerSubjectsPasswordChangedNotification = mailersubjectspasswordchangednotification
          @MailerSubjectsEmailChangedNotification = mailersubjectsemailchangednotification
          @MailerSubjectsPhoneChangedNotification = mailersubjectsphonechangednotification
          @MailerSubjectsIdentityLinkedNotification = mailersubjectsidentitylinkednotification
          @MailerSubjectsIdentityUnLinkedNotification = mailersubjectsidentityunlinkednotification
          @MailerSubjectsMfaFactorEnrolledNotification = mailersubjectsmfafactorenrollednotification
          @MailerSubjectsMfaFactorUnEnrolledNotification = mailersubjectsmfafactorunenrollednotification
          @MailerTemplatesConfirmationContent = mailertemplatesconfirmationcontent
          @MailerTemplatesEmailChangeContent = mailertemplatesemailchangecontent
          @MailerTemplatesInviteContent = mailertemplatesinvitecontent
          @MailerTemplatesMagicLinkContent = mailertemplatesmagiclinkcontent
          @MailerTemplatesREAUTHENTICATIONContent = mailertemplatesreauthenticationcontent
          @MailerTemplatesRecoveryContent = mailertemplatesrecoverycontent
          @MailerTemplatesPasswordChangedNotificationContent = mailertemplatespasswordchangednotificationcontent
          @MailerTemplatesEmailChangedNotificationContent = mailertemplatesemailchangednotificationcontent
          @MailerTemplatesPhoneChangedNotificationContent = mailertemplatesphonechangednotificationcontent
          @MailerTemplatesIdentityLinkedNotificationContent = mailertemplatesidentitylinkednotificationcontent
          @MailerTemplatesIdentityUnLinkedNotificationContent = mailertemplatesidentityunlinkednotificationcontent
          @MailerTemplatesMfaFactorEnrolledNotificationContent = mailertemplatesmfafactorenrollednotificationcontent
          @MailerTemplatesMfaFactorUnEnrolledNotificationContent = mailertemplatesmfafactorunenrollednotificationcontent
          @MailerNotificationsPasswordChangedEnabled = mailernotificationspasswordchangedenabled
          @MailerNotificationsEmailChangedEnabled = mailernotificationsemailchangedenabled
          @MailerNotificationsPhoneChangedEnabled = mailernotificationsphonechangedenabled
          @MailerNotificationsIdentityLinkedEnabled = mailernotificationsidentitylinkedenabled
          @MailerNotificationsIdentityUnLinkedEnabled = mailernotificationsidentityunlinkedenabled
          @MailerNotificationsMfaFactorEnrolledEnabled = mailernotificationsmfafactorenrolledenabled
          @MailerNotificationsMfaFactorUnEnrolledEnabled = mailernotificationsmfafactorunenrolledenabled
          @MailerUrlPathsConfirmation = mailerurlpathsconfirmation
          @MailerUrlPathsEmailChange = mailerurlpathsemailchange
          @MailerUrlPathsInvite = mailerurlpathsinvite
          @MailerUrlPathsRecovery = mailerurlpathsrecovery
          @PasswordMinLength = passwordminlength
          @PasswordRequiredCharacters = passwordrequiredcharacters
          @RateLimitAnonymousUsers = ratelimitanonymoususers
          @RateLimitEmailSent = ratelimitemailsent
          @RateLimitOtp = ratelimitotp
          @RateLimitSmsSent = ratelimitsmssent
          @RateLimitTokenRefresh = ratelimittokenrefresh
          @RateLimitVerify = ratelimitverify
          @SamlAllowEncryptedAssertions = samlallowencryptedassertions
          @SamlEnabled = samlenabled
          @SamlExternalUrl = samlexternalurl
          @SecurityCaptchaEnabled = securitycaptchaenabled
          @SecurityCaptchaProvider = securitycaptchaprovider
          @SecurityCaptchaSecret = securitycaptchasecret
          @SecurityManualLinkingEnabled = securitymanuallinkingenabled
          @SecurityRefreshTokenReuseInterval = securityrefreshtokenreuseinterval
          @SecurityUpdatePwdReAuth = securityupdatepwdreauth
          @SiteUrl = siteurl
          @SmsAUTOCONFIRM = smsautoconfirm
          @SmsMaxFrequency = smsmaxfrequency
          @SmsOtpExp = smsotpexp
          @SmsOtpLength = smsotplength
          @SmsProvider = smsprovider
          @SmsTestOtp = smstestotp
          @SmtpAdminEmail = smtpadminemail
          @SmtpHeaders = smtpheaders
          @SmtpHost = smtphost
          @SmtpLoggingEnabled = smtploggingenabled
          @SmtpMaxFrequency = smtpmaxfrequency
          @SmtpPass = smtppass
          @SmtpPort = smtpport
          @SmtpSenderName = smtpsendername
          @SmtpUser = smtpuser
          @UriAllowList = uriallowlist
          @SecurityUpdatePwdCurrentPwd = securityupdatepwdcurrentpwd
          @ExternalAppleEmailOptional = externalappleemailoptional
          @SmsTestOtpValidUntil = smstestotpvaliduntil
          @SmsBYOAuthType = smsbyoauthtype
          @SmsBYOSecretId = smsbyosecretid
          @SmsBYOSecretKey = smsbyosecretkey
          @SmsBYOCredentialKeyId = smsbyocredentialkeyid
          @SmsBYOSdkAppId = smsbyosdkappid
          @SmsBYOSignName = smsbyosignname
          @SmsBYOTemplateId = smsbyotemplateid
          @SmsBYOSenderId = smsbyosenderid
          @SmsBYOTemplateExtendParam = smsbyotemplateextendparam
          @SmsBYOType = smsbyotype
          @SmsBYOFunctionName = smsbyofunctionname
          @ExternalGoogleEnabled = externalgoogleenabled
          @ExternalGoogleClientId = externalgoogleclientid
          @ExternalGoogleSecret = externalgooglesecret
          @ExternalGoogleAdditionalClientIds = externalgoogleadditionalclientids
          @ExternalGoogleSkipNonceCheck = externalgoogleskipnoncecheck
        end

        def deserialize(params)
          @CustomOauthEnabled = params['CustomOauthEnabled']
          @DisableSignup = params['DisableSignup']
          @ExternalAnonymousUsersEnabled = params['ExternalAnonymousUsersEnabled']
          @ExternalAppleAdditionalClientIds = params['ExternalAppleAdditionalClientIds']
          @ExternalAppleClientId = params['ExternalAppleClientId']
          @ExternalAppleEnabled = params['ExternalAppleEnabled']
          @ExternalAppleSecret = params['ExternalAppleSecret']
          @ExternalEmailEnabled = params['ExternalEmailEnabled']
          @ExternalEmailMagicLinkEnabled = params['ExternalEmailMagicLinkEnabled']
          @ExternalGithubClientId = params['ExternalGithubClientId']
          @ExternalGithubEnabled = params['ExternalGithubEnabled']
          @ExternalGithubSecret = params['ExternalGithubSecret']
          @ExternalPhoneEnabled = params['ExternalPhoneEnabled']
          @ExternalRedirectUrl = params['ExternalRedirectUrl']
          @JwtExp = params['JwtExp']
          @MailerAllowUnverifiedEmailSignIns = params['MailerAllowUnverifiedEmailSignIns']
          @MailerAUTOCONFIRM = params['MailerAUTOCONFIRM']
          @MailerOtpExp = params['MailerOtpExp']
          @MailerOtpLength = params['MailerOtpLength']
          @MailerSecureEmailChangeEnabled = params['MailerSecureEmailChangeEnabled']
          @MailerSubjectsConfirmation = params['MailerSubjectsConfirmation']
          @MailerSubjectsEmailChange = params['MailerSubjectsEmailChange']
          @MailerSubjectsInvite = params['MailerSubjectsInvite']
          @MailerSubjectsMagicLink = params['MailerSubjectsMagicLink']
          @MailerSubjectsREAUTHENTICATION = params['MailerSubjectsREAUTHENTICATION']
          @MailerSubjectsRecovery = params['MailerSubjectsRecovery']
          @MailerSubjectsPasswordChangedNotification = params['MailerSubjectsPasswordChangedNotification']
          @MailerSubjectsEmailChangedNotification = params['MailerSubjectsEmailChangedNotification']
          @MailerSubjectsPhoneChangedNotification = params['MailerSubjectsPhoneChangedNotification']
          @MailerSubjectsIdentityLinkedNotification = params['MailerSubjectsIdentityLinkedNotification']
          @MailerSubjectsIdentityUnLinkedNotification = params['MailerSubjectsIdentityUnLinkedNotification']
          @MailerSubjectsMfaFactorEnrolledNotification = params['MailerSubjectsMfaFactorEnrolledNotification']
          @MailerSubjectsMfaFactorUnEnrolledNotification = params['MailerSubjectsMfaFactorUnEnrolledNotification']
          @MailerTemplatesConfirmationContent = params['MailerTemplatesConfirmationContent']
          @MailerTemplatesEmailChangeContent = params['MailerTemplatesEmailChangeContent']
          @MailerTemplatesInviteContent = params['MailerTemplatesInviteContent']
          @MailerTemplatesMagicLinkContent = params['MailerTemplatesMagicLinkContent']
          @MailerTemplatesREAUTHENTICATIONContent = params['MailerTemplatesREAUTHENTICATIONContent']
          @MailerTemplatesRecoveryContent = params['MailerTemplatesRecoveryContent']
          @MailerTemplatesPasswordChangedNotificationContent = params['MailerTemplatesPasswordChangedNotificationContent']
          @MailerTemplatesEmailChangedNotificationContent = params['MailerTemplatesEmailChangedNotificationContent']
          @MailerTemplatesPhoneChangedNotificationContent = params['MailerTemplatesPhoneChangedNotificationContent']
          @MailerTemplatesIdentityLinkedNotificationContent = params['MailerTemplatesIdentityLinkedNotificationContent']
          @MailerTemplatesIdentityUnLinkedNotificationContent = params['MailerTemplatesIdentityUnLinkedNotificationContent']
          @MailerTemplatesMfaFactorEnrolledNotificationContent = params['MailerTemplatesMfaFactorEnrolledNotificationContent']
          @MailerTemplatesMfaFactorUnEnrolledNotificationContent = params['MailerTemplatesMfaFactorUnEnrolledNotificationContent']
          @MailerNotificationsPasswordChangedEnabled = params['MailerNotificationsPasswordChangedEnabled']
          @MailerNotificationsEmailChangedEnabled = params['MailerNotificationsEmailChangedEnabled']
          @MailerNotificationsPhoneChangedEnabled = params['MailerNotificationsPhoneChangedEnabled']
          @MailerNotificationsIdentityLinkedEnabled = params['MailerNotificationsIdentityLinkedEnabled']
          @MailerNotificationsIdentityUnLinkedEnabled = params['MailerNotificationsIdentityUnLinkedEnabled']
          @MailerNotificationsMfaFactorEnrolledEnabled = params['MailerNotificationsMfaFactorEnrolledEnabled']
          @MailerNotificationsMfaFactorUnEnrolledEnabled = params['MailerNotificationsMfaFactorUnEnrolledEnabled']
          @MailerUrlPathsConfirmation = params['MailerUrlPathsConfirmation']
          @MailerUrlPathsEmailChange = params['MailerUrlPathsEmailChange']
          @MailerUrlPathsInvite = params['MailerUrlPathsInvite']
          @MailerUrlPathsRecovery = params['MailerUrlPathsRecovery']
          @PasswordMinLength = params['PasswordMinLength']
          @PasswordRequiredCharacters = params['PasswordRequiredCharacters']
          @RateLimitAnonymousUsers = params['RateLimitAnonymousUsers']
          @RateLimitEmailSent = params['RateLimitEmailSent']
          @RateLimitOtp = params['RateLimitOtp']
          @RateLimitSmsSent = params['RateLimitSmsSent']
          @RateLimitTokenRefresh = params['RateLimitTokenRefresh']
          @RateLimitVerify = params['RateLimitVerify']
          @SamlAllowEncryptedAssertions = params['SamlAllowEncryptedAssertions']
          @SamlEnabled = params['SamlEnabled']
          @SamlExternalUrl = params['SamlExternalUrl']
          @SecurityCaptchaEnabled = params['SecurityCaptchaEnabled']
          @SecurityCaptchaProvider = params['SecurityCaptchaProvider']
          @SecurityCaptchaSecret = params['SecurityCaptchaSecret']
          @SecurityManualLinkingEnabled = params['SecurityManualLinkingEnabled']
          @SecurityRefreshTokenReuseInterval = params['SecurityRefreshTokenReuseInterval']
          @SecurityUpdatePwdReAuth = params['SecurityUpdatePwdReAuth']
          @SiteUrl = params['SiteUrl']
          @SmsAUTOCONFIRM = params['SmsAUTOCONFIRM']
          @SmsMaxFrequency = params['SmsMaxFrequency']
          @SmsOtpExp = params['SmsOtpExp']
          @SmsOtpLength = params['SmsOtpLength']
          @SmsProvider = params['SmsProvider']
          @SmsTestOtp = params['SmsTestOtp']
          @SmtpAdminEmail = params['SmtpAdminEmail']
          @SmtpHeaders = params['SmtpHeaders']
          @SmtpHost = params['SmtpHost']
          @SmtpLoggingEnabled = params['SmtpLoggingEnabled']
          @SmtpMaxFrequency = params['SmtpMaxFrequency']
          @SmtpPass = params['SmtpPass']
          @SmtpPort = params['SmtpPort']
          @SmtpSenderName = params['SmtpSenderName']
          @SmtpUser = params['SmtpUser']
          @UriAllowList = params['UriAllowList']
          @SecurityUpdatePwdCurrentPwd = params['SecurityUpdatePwdCurrentPwd']
          @ExternalAppleEmailOptional = params['ExternalAppleEmailOptional']
          @SmsTestOtpValidUntil = params['SmsTestOtpValidUntil']
          @SmsBYOAuthType = params['SmsBYOAuthType']
          @SmsBYOSecretId = params['SmsBYOSecretId']
          @SmsBYOSecretKey = params['SmsBYOSecretKey']
          @SmsBYOCredentialKeyId = params['SmsBYOCredentialKeyId']
          @SmsBYOSdkAppId = params['SmsBYOSdkAppId']
          @SmsBYOSignName = params['SmsBYOSignName']
          @SmsBYOTemplateId = params['SmsBYOTemplateId']
          @SmsBYOSenderId = params['SmsBYOSenderId']
          @SmsBYOTemplateExtendParam = params['SmsBYOTemplateExtendParam']
          @SmsBYOType = params['SmsBYOType']
          @SmsBYOFunctionName = params['SmsBYOFunctionName']
          @ExternalGoogleEnabled = params['ExternalGoogleEnabled']
          @ExternalGoogleClientId = params['ExternalGoogleClientId']
          @ExternalGoogleSecret = params['ExternalGoogleSecret']
          @ExternalGoogleAdditionalClientIds = params['ExternalGoogleAdditionalClientIds']
          @ExternalGoogleSkipNonceCheck = params['ExternalGoogleSkipNonceCheck']
        end
      end

      # 合法域名
      class AuthDomain < TencentCloud::Common::AbstractModel
        # @param Id: 域名ID
        # @type Id: String
        # @param Domain: 域名
        # @type Domain: String
        # @param Type: 域名类型。包含以下取值：
        # <li>SYSTEM</li>
        # <li>USER</li>
        # @type Type: String
        # @param Status: 状态。包含以下取值：
        # <li>ENABLE</li>
        # <li>DISABLE</li>
        # @type Status: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String

        attr_accessor :Id, :Domain, :Type, :Status, :CreateTime, :UpdateTime

        def initialize(id=nil, domain=nil, type=nil, status=nil, createtime=nil, updatetime=nil)
          @Id = id
          @Domain = domain
          @Type = type
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Id = params['Id']
          @Domain = params['Domain']
          @Type = params['Type']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 第三方Identity
      class AuthIdentity < TencentCloud::Common::AbstractModel
        # @param IdentityId: <p>identity 记录自身的唯一 Id</p>
        # @type IdentityId: String
        # @param Id: <p>Identity ID</p>
        # @type Id: String
        # @param UserId: <p>用户UUID</p>
        # @type UserId: String
        # @param Provider: <p>提供商</p>
        # @type Provider: String
        # @param IdentityData: <p>Identity数据。因云API不支持对象类型，返回为 JSON 字符串</p>
        # @type IdentityData: String
        # @param Email: <p>邮箱</p>
        # @type Email: String
        # @param LastSignInAt: <p>最近登录时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type LastSignInAt: String
        # @param CreatedAt: <p>创建时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type UpdatedAt: String

        attr_accessor :IdentityId, :Id, :UserId, :Provider, :IdentityData, :Email, :LastSignInAt, :CreatedAt, :UpdatedAt

        def initialize(identityid=nil, id=nil, userid=nil, provider=nil, identitydata=nil, email=nil, lastsigninat=nil, createdat=nil, updatedat=nil)
          @IdentityId = identityid
          @Id = id
          @UserId = userid
          @Provider = provider
          @IdentityData = identitydata
          @Email = email
          @LastSignInAt = lastsigninat
          @CreatedAt = createdat
          @UpdatedAt = updatedat
        end

        def deserialize(params)
          @IdentityId = params['IdentityId']
          @Id = params['Id']
          @UserId = params['UserId']
          @Provider = params['Provider']
          @IdentityData = params['IdentityData']
          @Email = params['Email']
          @LastSignInAt = params['LastSignInAt']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
        end
      end

      # 认证用户对象
      class AuthUser < TencentCloud::Common::AbstractModel
        # @param Id: <p>用户UUID</p>
        # @type Id: String
        # @param AUD: <p>AUD</p>
        # @type AUD: String
        # @param Role: <p>角色，默认authenticated</p>
        # @type Role: String
        # @param Email: <p>邮箱</p>
        # @type Email: String
        # @param EmailConfirmedAt: <p>邮箱确认时间(RFC3339)(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type EmailConfirmedAt: String
        # @param Phone: <p>手机号</p>
        # @type Phone: String
        # @param PhoneConfirmedAt: <p>手机确认时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type PhoneConfirmedAt: String
        # @param ConfirmedAt: <p>用户首次确认时间</p>
        # @type ConfirmedAt: String
        # @param ConfirmationSentAt: <p>上次确认邮件发送时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type ConfirmationSentAt: String
        # @param RecoverySentAt: <p>上次恢复邮件发送时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type RecoverySentAt: String
        # @param EmailChangeSentAt: <p>上次邮箱变更邮件发送时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type EmailChangeSentAt: String
        # @param AppMetadata: <p>管理员维度metadata(用户不可改)。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;role&quot;:&quot;admin&quot;}</p>
        # @type AppMetadata: String
        # @param UserMetadata: <p>用户自定义资料。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;username&quot;:&quot;alice&quot;}</p>
        # @type UserMetadata: String
        # @param BannedUntil: <p>封禁截止时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type BannedUntil: String
        # @param IsAnonymous: <p>是否匿名用户</p>
        # @type IsAnonymous: Boolean
        # @param IsSsoUser: <p>是否SSO用户</p>
        # @type IsSsoUser: Boolean
        # @param CreatedAt: <p>创建时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type UpdatedAt: String
        # @param LastSignInAt: <p>最近登录时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type LastSignInAt: String
        # @param DeletedAt: <p>软删除时间(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type DeletedAt: String
        # @param Identities: <p>用户的身份（登录方式）列表，一个用户可绑定多个 identity。</p>
        # @type Identities: Array

        attr_accessor :Id, :AUD, :Role, :Email, :EmailConfirmedAt, :Phone, :PhoneConfirmedAt, :ConfirmedAt, :ConfirmationSentAt, :RecoverySentAt, :EmailChangeSentAt, :AppMetadata, :UserMetadata, :BannedUntil, :IsAnonymous, :IsSsoUser, :CreatedAt, :UpdatedAt, :LastSignInAt, :DeletedAt, :Identities

        def initialize(id=nil, aud=nil, role=nil, email=nil, emailconfirmedat=nil, phone=nil, phoneconfirmedat=nil, confirmedat=nil, confirmationsentat=nil, recoverysentat=nil, emailchangesentat=nil, appmetadata=nil, usermetadata=nil, banneduntil=nil, isanonymous=nil, isssouser=nil, createdat=nil, updatedat=nil, lastsigninat=nil, deletedat=nil, identities=nil)
          @Id = id
          @AUD = aud
          @Role = role
          @Email = email
          @EmailConfirmedAt = emailconfirmedat
          @Phone = phone
          @PhoneConfirmedAt = phoneconfirmedat
          @ConfirmedAt = confirmedat
          @ConfirmationSentAt = confirmationsentat
          @RecoverySentAt = recoverysentat
          @EmailChangeSentAt = emailchangesentat
          @AppMetadata = appmetadata
          @UserMetadata = usermetadata
          @BannedUntil = banneduntil
          @IsAnonymous = isanonymous
          @IsSsoUser = isssouser
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @LastSignInAt = lastsigninat
          @DeletedAt = deletedat
          @Identities = identities
        end

        def deserialize(params)
          @Id = params['Id']
          @AUD = params['AUD']
          @Role = params['Role']
          @Email = params['Email']
          @EmailConfirmedAt = params['EmailConfirmedAt']
          @Phone = params['Phone']
          @PhoneConfirmedAt = params['PhoneConfirmedAt']
          @ConfirmedAt = params['ConfirmedAt']
          @ConfirmationSentAt = params['ConfirmationSentAt']
          @RecoverySentAt = params['RecoverySentAt']
          @EmailChangeSentAt = params['EmailChangeSentAt']
          @AppMetadata = params['AppMetadata']
          @UserMetadata = params['UserMetadata']
          @BannedUntil = params['BannedUntil']
          @IsAnonymous = params['IsAnonymous']
          @IsSsoUser = params['IsSsoUser']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          @LastSignInAt = params['LastSignInAt']
          @DeletedAt = params['DeletedAt']
          unless params['Identities'].nil?
            @Identities = []
            params['Identities'].each do |i|
              authidentity_tmp = AuthIdentity.new
              authidentity_tmp.deserialize(i)
              @Identities << authidentity_tmp
            end
          end
        end
      end

      # 云开发新套餐详情
      class BaasPackageInfo < TencentCloud::Common::AbstractModel
        # @param PackageName: DAU产品套餐ID
        # @type PackageName: String
        # @param PackageTitle: DAU套餐中文名称
        # @type PackageTitle: String
        # @param GroupName: 套餐分组
        # @type GroupName: String
        # @param GroupTitle: 套餐分组中文名
        # @type GroupTitle: String
        # @param BillTags: json格式化计费标签，例如：
        # {"pid":2, "cids":{"create": 2, "renew": 2, "modify": 2}, "productCode":"p_tcb_mp", "subProductCode":"sp_tcb_mp_cloudbase_dau"}
        # @type BillTags: String
        # @param ResourceLimit: json格式化用户资源限制，例如：
        # {"Qps":1000,"InvokeNum":{"TimeUnit":"m", "Unit":"万次", "MaxSize": 100},"Capacity":{"TimeUnit":"m", "Unit":"GB", "MaxSize": 100}, "Cdn":{"Flux":{"TimeUnit":"m", "Unit":"GB", "MaxSize": 100}, "BackFlux":{"TimeUnit":"m", "Unit":"GB", "MaxSize": 100}},"Scf":{"Concurrency":1000,"OutFlux":{"TimeUnit":"m", "Unit":"GB", "MaxSize": 100},"MemoryUse":{"TimeUnit":"m", "Unit":"WGBS", "MaxSize": 100000}}}
        # @type ResourceLimit: String
        # @param AdvanceLimit: json格式化高级限制，例如：
        # {"CMSEnable":false,"ProvisionedConcurrencyMem":512000, "PictureProcessing":false, "SecurityAudit":false, "RealTimePush":false, "TemplateMessageBatchPush":false, "Payment":false}
        # @type AdvanceLimit: String
        # @param PackageDescription: 套餐描述
        # @type PackageDescription: String
        # @param IsExternal: 是否对外展示
        # @type IsExternal: Boolean

        attr_accessor :PackageName, :PackageTitle, :GroupName, :GroupTitle, :BillTags, :ResourceLimit, :AdvanceLimit, :PackageDescription, :IsExternal

        def initialize(packagename=nil, packagetitle=nil, groupname=nil, grouptitle=nil, billtags=nil, resourcelimit=nil, advancelimit=nil, packagedescription=nil, isexternal=nil)
          @PackageName = packagename
          @PackageTitle = packagetitle
          @GroupName = groupname
          @GroupTitle = grouptitle
          @BillTags = billtags
          @ResourceLimit = resourcelimit
          @AdvanceLimit = advancelimit
          @PackageDescription = packagedescription
          @IsExternal = isexternal
        end

        def deserialize(params)
          @PackageName = params['PackageName']
          @PackageTitle = params['PackageTitle']
          @GroupName = params['GroupName']
          @GroupTitle = params['GroupTitle']
          @BillTags = params['BillTags']
          @ResourceLimit = params['ResourceLimit']
          @AdvanceLimit = params['AdvanceLimit']
          @PackageDescription = params['PackageDescription']
          @IsExternal = params['IsExternal']
        end
      end

      # 封禁配置
      class BanConfig < TencentCloud::Common::AbstractModel
        # @param IpWhiteList: ip白名单，支持ipv4、ipv6，支持CIDR
        # @type IpWhiteList: Array
        # @param IpBlackList: ip黑名单，支持ipv4、ipv6，支持CIDR
        # @type IpBlackList: Array
        # @param CountryWhiteList: 地域白名单（国家英文名）
        # @type CountryWhiteList: Array
        # @param CountryBlackList: 地域黑名单（国家英文名）
        # @type CountryBlackList: Array

        attr_accessor :IpWhiteList, :IpBlackList, :CountryWhiteList, :CountryBlackList

        def initialize(ipwhitelist=nil, ipblacklist=nil, countrywhitelist=nil, countryblacklist=nil)
          @IpWhiteList = ipwhitelist
          @IpBlackList = ipblacklist
          @CountryWhiteList = countrywhitelist
          @CountryBlackList = countryblacklist
        end

        def deserialize(params)
          @IpWhiteList = params['IpWhiteList']
          @IpBlackList = params['IpBlackList']
          @CountryWhiteList = params['CountryWhiteList']
          @CountryBlackList = params['CountryBlackList']
        end
      end

      # BindCls请求参数结构体
      class BindClsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param ClsRegion: CLS地域
        # @type ClsRegion: String
        # @param ClsLogsetId: CLS 日志集id
        # @type ClsLogsetId: String
        # @param ClsTopicId: CLS 日志主题ID
        # @type ClsTopicId: String

        attr_accessor :EnvId, :ClsRegion, :ClsLogsetId, :ClsTopicId

        def initialize(envid=nil, clsregion=nil, clslogsetid=nil, clstopicid=nil)
          @EnvId = envid
          @ClsRegion = clsregion
          @ClsLogsetId = clslogsetid
          @ClsTopicId = clstopicid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ClsRegion = params['ClsRegion']
          @ClsLogsetId = params['ClsLogsetId']
          @ClsTopicId = params['ClsTopicId']
        end
      end

      # BindCls返回参数结构体
      class BindClsResponse < TencentCloud::Common::AbstractModel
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

      # BindStorageSource请求参数结构体
      class BindStorageSourceRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param StorageConfig: 存储源
        # @type StorageConfig: :class:`Tencentcloud::Tcb.v20180608.models.ExternalStorage`

        attr_accessor :EnvId, :StorageConfig

        def initialize(envid=nil, storageconfig=nil)
          @EnvId = envid
          @StorageConfig = storageconfig
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['StorageConfig'].nil?
            @StorageConfig = ExternalStorage.new
            @StorageConfig.deserialize(params['StorageConfig'])
          end
        end
      end

      # BindStorageSource返回参数结构体
      class BindStorageSourceResponse < TencentCloud::Common::AbstractModel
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

      # 构建产物信息
      class BuildArtifactInfo < TencentCloud::Common::AbstractModel
        # @param Type: <p>产物类型</p>
        # @type Type: String
        # @param Name: <p>产物名称</p>
        # @type Name: String
        # @param Status: <p>产物状态</p>
        # @type Status: String
        # @param ContentJson: <p>扩展详情 Json</p>
        # @type ContentJson: String

        attr_accessor :Type, :Name, :Status, :ContentJson

        def initialize(type=nil, name=nil, status=nil, contentjson=nil)
          @Type = type
          @Name = name
          @Status = status
          @ContentJson = contentjson
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @Status = params['Status']
          @ContentJson = params['ContentJson']
        end
      end

      # 构建命令
      class BuildCommands < TencentCloud::Common::AbstractModel
        # @param InstallCmd: <p>平台生成默认 install step 时执行</p>
        # @type InstallCmd: String
        # @param BuildCmd: <p>平台生成默认build step 时执行</p>
        # @type BuildCmd: String
        # @param DeployCmd: <p>平台生成默认deploy step 时执行</p>
        # @type DeployCmd: String

        attr_accessor :InstallCmd, :BuildCmd, :DeployCmd

        def initialize(installcmd=nil, buildcmd=nil, deploycmd=nil)
          @InstallCmd = installcmd
          @BuildCmd = buildcmd
          @DeployCmd = deploycmd
        end

        def deserialize(params)
          @InstallCmd = params['InstallCmd']
          @BuildCmd = params['BuildCmd']
          @DeployCmd = params['DeployCmd']
        end
      end

      # 构建上下文
      class BuildContext < TencentCloud::Common::AbstractModel
        # @param Path: <p>构建路径</p>
        # @type Path: String
        # @param OutPut: <p>构建产物输出路径</p>
        # @type OutPut: String

        attr_accessor :Path, :OutPut

        def initialize(path=nil, output=nil)
          @Path = path
          @OutPut = output
        end

        def deserialize(params)
          @Path = params['Path']
          @OutPut = params['OutPut']
        end
      end

      # 构建运行配置
      class BuildRunner < TencentCloud::Common::AbstractModel
        # @param Cpus: <p>构建服务所需 CPU 规格</p>
        # @type Cpus: Integer

        attr_accessor :Cpus

        def initialize(cpus=nil)
          @Cpus = cpus
        end

        def deserialize(params)
          @Cpus = params['Cpus']
        end
      end

      # 构建密钥
      class BuildSecret < TencentCloud::Common::AbstractModel
        # @param Name: <p>标准化为 DNS Label 风格；构建时注入为 $SECRET_&lt;NAME&gt;（同时也提供原大写形式 $SECRET_&lt;NAME_UPPERCASE&gt;）</p>
        # @type Name: String
        # @param Value: <p>平台 AES 加密落库；DescribeVersion 永不回显明文</p>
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

      # 构建触发的源码来源: git,cos,inline
      class BuildSource < TencentCloud::Common::AbstractModel
        # @param Type: <p>源码来源类型，取值：&quot;git&quot; &quot;zip&quot;</p>
        # @type Type: String
        # @param Repo: <p>Git 仓库 HTTPS URL；或 COS 下载完整 URL；与 CodeUrlWithAuth / CosTimestamp 之一非空（zip 二阶段上传时可留空）</p>
        # @type Repo: String
        # @param Ref: <p>分支 tag commit；Git 默认 main，zip 模式下忽略</p>
        # @type Ref: String
        # @param Channel: <p>&quot;git&quot; &quot;github&quot; &quot;gitlab&quot; &quot;gitee&quot; &quot;coding&quot;；私有仓必填，平台据此走 OAuth 鉴权</p>
        # @type Channel: String
        # @param IsPrivate: <p>是否私有仓；true 时平台自动注入 CodeUrlWithAuth</p>
        # @type IsPrivate: Boolean
        # @param CodeUrlWithAuth: <p>调用方显式传入的带鉴权 clone URL 或带签名的 zip 下载直链（优先级最高，会覆盖平台 OAuth / 自动签名）</p>
        # @type CodeUrlWithAuth: String
        # @param CosTimestamp: <p>仅 Type=zip/cos 时使用。配合 zip 二阶段上传：填 DescribeCloudAppCosInfo 返回的 UnixTimestamp，平台据此自动签名出 ZIP_FILE_URL</p>
        # @type CosTimestamp: String
        # @param CosSuffix: <p>仅 Type=zip/cos 时使用。zip 文件后缀，默认 .zip；与 CosTimestamp 配合定位 COS 对象</p>
        # @type CosSuffix: String
        # @param PackageFileName: <p>zip 包名称</p>
        # @type PackageFileName: String

        attr_accessor :Type, :Repo, :Ref, :Channel, :IsPrivate, :CodeUrlWithAuth, :CosTimestamp, :CosSuffix, :PackageFileName

        def initialize(type=nil, repo=nil, ref=nil, channel=nil, isprivate=nil, codeurlwithauth=nil, costimestamp=nil, cossuffix=nil, packagefilename=nil)
          @Type = type
          @Repo = repo
          @Ref = ref
          @Channel = channel
          @IsPrivate = isprivate
          @CodeUrlWithAuth = codeurlwithauth
          @CosTimestamp = costimestamp
          @CosSuffix = cossuffix
          @PackageFileName = packagefilename
        end

        def deserialize(params)
          @Type = params['Type']
          @Repo = params['Repo']
          @Ref = params['Ref']
          @Channel = params['Channel']
          @IsPrivate = params['IsPrivate']
          @CodeUrlWithAuth = params['CodeUrlWithAuth']
          @CosTimestamp = params['CosTimestamp']
          @CosSuffix = params['CosSuffix']
          @PackageFileName = params['PackageFileName']
        end
      end

      # 构建步骤
      class BuildStep < TencentCloud::Common::AbstractModel
        # @param Name: <p>步骤名（建议 kebab-case，如 build-image），出现在 DescribeCloudAppVersion.Steps[].Name</p>
        # @type Name: String
        # @param Command: <p>shell 脚本，支持单行或多行</p>
        # @type Command: String

        attr_accessor :Name, :Command

        def initialize(name=nil, command=nil)
          @Name = name
          @Command = command
        end

        def deserialize(params)
          @Name = params['Name']
          @Command = params['Command']
        end
      end

      # 步骤构建执行状态
      class BuildStepStatus < TencentCloud::Common::AbstractModel
        # @param Name: <p>构建步骤名称</p>
        # @type Name: String
        # @param Status: <p>构建状态</p>
        # @type Status: String
        # @param Duration: <p>构建耗时</p>
        # @type Duration: String

        attr_accessor :Name, :Status, :Duration

        def initialize(name=nil, status=nil, duration=nil)
          @Name = name
          @Status = status
          @Duration = duration
        end

        def deserialize(params)
          @Name = params['Name']
          @Status = params['Status']
          @Duration = params['Duration']
        end
      end

      # 同[CfsConfig](https://document.capi.woa.com/document/product/583/17244#CfsConfig)
      class CfsConfig < TencentCloud::Common::AbstractModel
        # @param CfsInsList: <p>文件系统配置列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CfsInsList: Array

        attr_accessor :CfsInsList

        def initialize(cfsinslist=nil)
          @CfsInsList = cfsinslist
        end

        def deserialize(params)
          unless params['CfsInsList'].nil?
            @CfsInsList = []
            params['CfsInsList'].each do |i|
              cfsins_tmp = CfsIns.new
              cfsins_tmp.deserialize(i)
              @CfsInsList << cfsins_tmp
            end
          end
        end
      end

      # 同[CfsInsInfo](https://document.capi.woa.com/document/product/583/17244#CfsInsInfo)
      class CfsIns < TencentCloud::Common::AbstractModel
        # @param CfsId: <p>文件系统ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CfsId: String
        # @param MountInsId: <p>mount id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MountInsId: String
        # @param LocalMountDir: <p>本地mount路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LocalMountDir: String
        # @param RemoteMountDir: <p>远程mount地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RemoteMountDir: String
        # @param UserId: <p>用户id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserId: String
        # @param UserGroupId: <p>用户组id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserGroupId: String

        attr_accessor :CfsId, :MountInsId, :LocalMountDir, :RemoteMountDir, :UserId, :UserGroupId

        def initialize(cfsid=nil, mountinsid=nil, localmountdir=nil, remotemountdir=nil, userid=nil, usergroupid=nil)
          @CfsId = cfsid
          @MountInsId = mountinsid
          @LocalMountDir = localmountdir
          @RemoteMountDir = remotemountdir
          @UserId = userid
          @UserGroupId = usergroupid
        end

        def deserialize(params)
          @CfsId = params['CfsId']
          @MountInsId = params['MountInsId']
          @LocalMountDir = params['LocalMountDir']
          @RemoteMountDir = params['RemoteMountDir']
          @UserId = params['UserId']
          @UserGroupId = params['UserGroupId']
        end
      end

      # CheckTcbService请求参数结构体
      class CheckTcbServiceRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # CheckTcbService返回参数结构体
      class CheckTcbServiceResponse < TencentCloud::Common::AbstractModel
        # @param Initialized: true表示已开通
        # @type Initialized: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Initialized, :RequestId

        def initialize(initialized=nil, requestid=nil)
          @Initialized = initialized
          @RequestId = requestid
        end

        def deserialize(params)
          @Initialized = params['Initialized']
          @RequestId = params['RequestId']
        end
      end

      # 云应用过滤
      class CloudAppFilter < TencentCloud::Common::AbstractModel
        # @param ServiceNameList: <p>云应用过滤列表</p>
        # @type ServiceNameList: Array
        # @param DeployTypes: <p>同时过滤多种类型资源</p>
        # @type DeployTypes: Array

        attr_accessor :ServiceNameList, :DeployTypes

        def initialize(servicenamelist=nil, deploytypes=nil)
          @ServiceNameList = servicenamelist
          @DeployTypes = deploytypes
        end

        def deserialize(params)
          @ServiceNameList = params['ServiceNameList']
          @DeployTypes = params['DeployTypes']
        end
      end

      # 云应用关联服务
      class CloudAppLinkService < TencentCloud::Common::AbstractModel
        # @param ServiceType: <p>服务类型</p><p>枚举值：</p><ul><li>http-function： HTTP 云函数</li><li>function： 普通云函数</li><li>static-hosting： 静态托管</li></ul>
        # @type ServiceType: String
        # @param ServiceName: <p>服务名称</p>
        # @type ServiceName: String
        # @param Identifier: <p>服务身份</p>
        # @type Identifier: String
        # @param Action: <p>服务动作</p>
        # @type Action: String
        # @param Command: <p>服务构建命令</p>
        # @type Command: :class:`Tencentcloud::Tcb.v20180608.models.BuildCommands`
        # @param BuildContext: <p>服务构建部署上下文</p>
        # @type BuildContext: :class:`Tencentcloud::Tcb.v20180608.models.BuildContext`

        attr_accessor :ServiceType, :ServiceName, :Identifier, :Action, :Command, :BuildContext

        def initialize(servicetype=nil, servicename=nil, identifier=nil, action=nil, command=nil, buildcontext=nil)
          @ServiceType = servicetype
          @ServiceName = servicename
          @Identifier = identifier
          @Action = action
          @Command = command
          @BuildContext = buildcontext
        end

        def deserialize(params)
          @ServiceType = params['ServiceType']
          @ServiceName = params['ServiceName']
          @Identifier = params['Identifier']
          @Action = params['Action']
          unless params['Command'].nil?
            @Command = BuildCommands.new
            @Command.deserialize(params['Command'])
          end
          unless params['BuildContext'].nil?
            @BuildContext = BuildContext.new
            @BuildContext.deserialize(params['BuildContext'])
          end
        end
      end

      # 云应用资源信息
      class CloudAppResourceItem < TencentCloud::Common::AbstractModel
        # @param ServiceName: <p>服务名称</p>
        # @type ServiceName: String
        # @param ServiceType: <p>服务类型</p><p>枚举值：</p><ul><li>http-function： HTTP 云函数</li><li>function： 普通云函数</li><li>static-hosting： 静态托管</li></ul>
        # @type ServiceType: String
        # @param DeployedRef: <p>服务部署版本</p>
        # @type DeployedRef: String
        # @param DiffCategory: <p>服务动作</p>
        # @type DiffCategory: String
        # @param Status: <p>服务状态</p>
        # @type Status: String

        attr_accessor :ServiceName, :ServiceType, :DeployedRef, :DiffCategory, :Status

        def initialize(servicename=nil, servicetype=nil, deployedref=nil, diffcategory=nil, status=nil)
          @ServiceName = servicename
          @ServiceType = servicetype
          @DeployedRef = deployedref
          @DiffCategory = diffcategory
          @Status = status
        end

        def deserialize(params)
          @ServiceName = params['ServiceName']
          @ServiceType = params['ServiceType']
          @DeployedRef = params['DeployedRef']
          @DiffCategory = params['DiffCategory']
          @Status = params['Status']
        end
      end

      # 云应用路由
      class CloudAppRoute < TencentCloud::Common::AbstractModel
        # @param Source: <p>服务跟路由</p>
        # @type Source: String
        # @param ServiceType: <p>服务类型</p><p>枚举值：</p><ul><li>http-function： HTTP 云函数</li><li>function： 普通云函数</li><li>static-hosting： 静态托管</li></ul>
        # @type ServiceType: String
        # @param ServiceName: <p>服务名称</p>
        # @type ServiceName: String
        # @param TargetPath: <p>目标路径，暂不支持</p>
        # @type TargetPath: String

        attr_accessor :Source, :ServiceType, :ServiceName, :TargetPath

        def initialize(source=nil, servicetype=nil, servicename=nil, targetpath=nil)
          @Source = source
          @ServiceType = servicetype
          @ServiceName = servicename
          @TargetPath = targetpath
        end

        def deserialize(params)
          @Source = params['Source']
          @ServiceType = params['ServiceType']
          @ServiceName = params['ServiceName']
          @TargetPath = params['TargetPath']
        end
      end

      # 部署服务信息
      class CloudAppServiceItem < TencentCloud::Common::AbstractModel
        # @param ServiceName: <p>服务名</p>
        # @type ServiceName: String
        # @param Framework: <p>框架名</p>
        # @type Framework: String
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param AppPath: <p>应用路径</p>
        # @type AppPath: String
        # @param CreateTime: <p>服务创建时间</p>
        # @type CreateTime: String
        # @param LatestVersionName: <p>最新版本名</p>
        # @type LatestVersionName: String
        # @param LatestStatus: <p>最新版本状态</p>
        # @type LatestStatus: String
        # @param LatestBuildTime: <p>最新版本构建时间</p>
        # @type LatestBuildTime: String
        # @param DeployType: <p>部署类型</p>
        # @type DeployType: String
        # @param BuildConfig: <p>构建配置</p>
        # @type BuildConfig: String
        # @param CurrentVersion: <p>当前流量版本</p>
        # @type CurrentVersion: String

        attr_accessor :ServiceName, :Framework, :Domain, :AppPath, :CreateTime, :LatestVersionName, :LatestStatus, :LatestBuildTime, :DeployType, :BuildConfig, :CurrentVersion

        def initialize(servicename=nil, framework=nil, domain=nil, apppath=nil, createtime=nil, latestversionname=nil, lateststatus=nil, latestbuildtime=nil, deploytype=nil, buildconfig=nil, currentversion=nil)
          @ServiceName = servicename
          @Framework = framework
          @Domain = domain
          @AppPath = apppath
          @CreateTime = createtime
          @LatestVersionName = latestversionname
          @LatestStatus = lateststatus
          @LatestBuildTime = latestbuildtime
          @DeployType = deploytype
          @BuildConfig = buildconfig
          @CurrentVersion = currentversion
        end

        def deserialize(params)
          @ServiceName = params['ServiceName']
          @Framework = params['Framework']
          @Domain = params['Domain']
          @AppPath = params['AppPath']
          @CreateTime = params['CreateTime']
          @LatestVersionName = params['LatestVersionName']
          @LatestStatus = params['LatestStatus']
          @LatestBuildTime = params['LatestBuildTime']
          @DeployType = params['DeployType']
          @BuildConfig = params['BuildConfig']
          @CurrentVersion = params['CurrentVersion']
        end
      end

      # 云应用触发器
      class CloudAppTrigger < TencentCloud::Common::AbstractModel
        # @param Webhook: <p>webhook 配置</p>
        # @type Webhook: :class:`Tencentcloud::Tcb.v20180608.models.CloudAppWebHook`

        attr_accessor :Webhook

        def initialize(webhook=nil)
          @Webhook = webhook
        end

        def deserialize(params)
          unless params['Webhook'].nil?
            @Webhook = CloudAppWebHook.new
            @Webhook.deserialize(params['Webhook'])
          end
        end
      end

      # 服务版本信息
      class CloudAppVersionItem < TencentCloud::Common::AbstractModel
        # @param VersionName: <p>版本名</p>
        # @type VersionName: String
        # @param BuildType: <p>构建方式</p>
        # @type BuildType: String
        # @param BuildId: <p>构建Id</p>
        # @type BuildId: String
        # @param Status: <p>构建状态</p>
        # @type Status: String
        # @param Framework: <p>框架名</p>
        # @type Framework: String
        # @param StaticConfig: <p>构建配置</p>
        # @type StaticConfig: :class:`Tencentcloud::Tcb.v20180608.models.StaticConfig`
        # @param BuildTime: <p>构建时间</p>
        # @type BuildTime: String
        # @param Steps: <p>构建步骤</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Steps: Array
        # @param Snapshot: <p>服务版本部署快照</p>
        # @type Snapshot: String
        # @param VersionDomain: <p>服务版本域名</p>
        # @type VersionDomain: String
        # @param TrafficPercent: <p>服务版本流量</p>
        # @type TrafficPercent: Integer
        # @param Resources: <p>服务资源</p>
        # @type Resources: Array
        # @param Artifacts: <p>服务产物列表</p>
        # @type Artifacts: Array

        attr_accessor :VersionName, :BuildType, :BuildId, :Status, :Framework, :StaticConfig, :BuildTime, :Steps, :Snapshot, :VersionDomain, :TrafficPercent, :Resources, :Artifacts

        def initialize(versionname=nil, buildtype=nil, buildid=nil, status=nil, framework=nil, staticconfig=nil, buildtime=nil, steps=nil, snapshot=nil, versiondomain=nil, trafficpercent=nil, resources=nil, artifacts=nil)
          @VersionName = versionname
          @BuildType = buildtype
          @BuildId = buildid
          @Status = status
          @Framework = framework
          @StaticConfig = staticconfig
          @BuildTime = buildtime
          @Steps = steps
          @Snapshot = snapshot
          @VersionDomain = versiondomain
          @TrafficPercent = trafficpercent
          @Resources = resources
          @Artifacts = artifacts
        end

        def deserialize(params)
          @VersionName = params['VersionName']
          @BuildType = params['BuildType']
          @BuildId = params['BuildId']
          @Status = params['Status']
          @Framework = params['Framework']
          unless params['StaticConfig'].nil?
            @StaticConfig = StaticConfig.new
            @StaticConfig.deserialize(params['StaticConfig'])
          end
          @BuildTime = params['BuildTime']
          unless params['Steps'].nil?
            @Steps = []
            params['Steps'].each do |i|
              buildstepstatus_tmp = BuildStepStatus.new
              buildstepstatus_tmp.deserialize(i)
              @Steps << buildstepstatus_tmp
            end
          end
          @Snapshot = params['Snapshot']
          @VersionDomain = params['VersionDomain']
          @TrafficPercent = params['TrafficPercent']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              cloudappresourceitem_tmp = CloudAppResourceItem.new
              cloudappresourceitem_tmp.deserialize(i)
              @Resources << cloudappresourceitem_tmp
            end
          end
          unless params['Artifacts'].nil?
            @Artifacts = []
            params['Artifacts'].each do |i|
              buildartifactinfo_tmp = BuildArtifactInfo.new
              buildartifactinfo_tmp.deserialize(i)
              @Artifacts << buildartifactinfo_tmp
            end
          end
        end
      end

      # 云应用 WebHook 配置
      class CloudAppWebHook < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>开启 webhook 触发</p>
        # @type Enabled: Boolean
        # @param Branches: <p>触发分支</p>
        # @type Branches: Array
        # @param Events: <p>触发事件</p>
        # @type Events: Array

        attr_accessor :Enabled, :Branches, :Events

        def initialize(enabled=nil, branches=nil, events=nil)
          @Enabled = enabled
          @Branches = branches
          @Events = events
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @Branches = params['Branches']
          @Events = params['Events']
        end
      end

      # BuildLog
      class CloudBaseRunBuildLog < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param Delivered: 触达ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Delivered: Integer
        # @param Text: 文档
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Text: String
        # @param More: 是否更多
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type More: Boolean

        attr_accessor :Total, :Delivered, :Text, :More

        def initialize(total=nil, delivered=nil, text=nil, more=nil)
          @Total = total
          @Delivered = delivered
          @Text = text
          @More = more
        end

        def deserialize(params)
          @Total = params['Total']
          @Delivered = params['Delivered']
          @Text = params['Text']
          @More = params['More']
        end
      end

      # cls日志信息
      class ClsInfo < TencentCloud::Common::AbstractModel
        # @param ClsRegion: cls所属地域
        # @type ClsRegion: String
        # @param ClsLogsetId: cls日志集ID
        # @type ClsLogsetId: String
        # @param ClsTopicId: cls日志主题ID
        # @type ClsTopicId: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String

        attr_accessor :ClsRegion, :ClsLogsetId, :ClsTopicId, :CreateTime

        def initialize(clsregion=nil, clslogsetid=nil, clstopicid=nil, createtime=nil)
          @ClsRegion = clsregion
          @ClsLogsetId = clslogsetid
          @ClsTopicId = clstopicid
          @CreateTime = createtime
        end

        def deserialize(params)
          @ClsRegion = params['ClsRegion']
          @ClsLogsetId = params['ClsLogsetId']
          @ClsTopicId = params['ClsTopicId']
          @CreateTime = params['CreateTime']
        end
      end

      # TDSQL-C数据库详情
      class ClusterDetail < TencentCloud::Common::AbstractModel
        # @param IsOpenPubNetAccess: 是否开启公网访问
        # @type IsOpenPubNetAccess: Boolean
        # @param MaxCpu: 最大算力
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxCpu: Float
        # @param MinCpu: 最小算力
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MinCpu: Float
        # @param Status: TDSQL-C集群状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param UsedStorage: 存储用量（单位：MB）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsedStorage: Integer
        # @param StorageLimit: 最大存储量（单位：GB）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageLimit: Integer
        # @param DbType: 数据库类型
        # @type DbType: String
        # @param DbVersion: 数据库类型
        # @type DbVersion: String
        # @param WanStatus: 公网访问状态；open开启，opening开启中，closed关闭，closing关闭中
        # @type WanStatus: String
        # @param ClusterStatus: 数据库集群状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterStatus: String
        # @param ServerlessStatus: serverless状态
        # @type ServerlessStatus: String

        attr_accessor :IsOpenPubNetAccess, :MaxCpu, :MinCpu, :Status, :UsedStorage, :StorageLimit, :DbType, :DbVersion, :WanStatus, :ClusterStatus, :ServerlessStatus

        def initialize(isopenpubnetaccess=nil, maxcpu=nil, mincpu=nil, status=nil, usedstorage=nil, storagelimit=nil, dbtype=nil, dbversion=nil, wanstatus=nil, clusterstatus=nil, serverlessstatus=nil)
          @IsOpenPubNetAccess = isopenpubnetaccess
          @MaxCpu = maxcpu
          @MinCpu = mincpu
          @Status = status
          @UsedStorage = usedstorage
          @StorageLimit = storagelimit
          @DbType = dbtype
          @DbVersion = dbversion
          @WanStatus = wanstatus
          @ClusterStatus = clusterstatus
          @ServerlessStatus = serverlessstatus
        end

        def deserialize(params)
          @IsOpenPubNetAccess = params['IsOpenPubNetAccess']
          @MaxCpu = params['MaxCpu']
          @MinCpu = params['MinCpu']
          @Status = params['Status']
          @UsedStorage = params['UsedStorage']
          @StorageLimit = params['StorageLimit']
          @DbType = params['DbType']
          @DbVersion = params['DbVersion']
          @WanStatus = params['WanStatus']
          @ClusterStatus = params['ClusterStatus']
          @ServerlessStatus = params['ServerlessStatus']
        end
      end

      # base64编码后的代码块
      class CodeReq < TencentCloud::Common::AbstractModel
        # @param ZipFile: 包含函数代码的zip格式文件
        # @type ZipFile: String
        # @param CosBucketName: 对象存储桶名称（填写存储桶名称自定义部分，不包含-appid）
        # @type CosBucketName: String
        # @param CosObjectName: 对象存储中代码包文件路径，以/开头
        # @type CosObjectName: String
        # @param CosBucketRegion: 对象存储的地域，地域为北京时需要传入ap-beijing,北京一区时需要传递ap-beijing-1，其他的地域不需要传递。
        # @type CosBucketRegion: String
        # @param TempCosObjectName: 如果是从TempCos创建的话，需要传入TempCosObjectName
        # @type TempCosObjectName: String
        # @param DemoId: 如果是通过Demo创建的话，需要传入DemoId
        # @type DemoId: String
        # @param CosTimestamp: 上传云开发cos后返回的时间戳
        # @type CosTimestamp: String

        attr_accessor :ZipFile, :CosBucketName, :CosObjectName, :CosBucketRegion, :TempCosObjectName, :DemoId, :CosTimestamp

        def initialize(zipfile=nil, cosbucketname=nil, cosobjectname=nil, cosbucketregion=nil, tempcosobjectname=nil, demoid=nil, costimestamp=nil)
          @ZipFile = zipfile
          @CosBucketName = cosbucketname
          @CosObjectName = cosobjectname
          @CosBucketRegion = cosbucketregion
          @TempCosObjectName = tempcosobjectname
          @DemoId = demoid
          @CosTimestamp = costimestamp
        end

        def deserialize(params)
          @ZipFile = params['ZipFile']
          @CosBucketName = params['CosBucketName']
          @CosObjectName = params['CosObjectName']
          @CosBucketRegion = params['CosBucketRegion']
          @TempCosObjectName = params['TempCosObjectName']
          @DemoId = params['DemoId']
          @CosTimestamp = params['CosTimestamp']
        end
      end

      # CreateAIModel请求参数结构体
      class CreateAIModelRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param GroupName: <p>分组名</p><p>入参限制：不允许以 cloudbase 为前缀</p>
        # @type GroupName: String
        # @param BaseUrl: <p>模型服务地址</p>
        # @type BaseUrl: String
        # @param Models: <p>模型名列表</p>
        # @type Models: Array
        # @param Remark: <p>分组备注</p>
        # @type Remark: String
        # @param Status: <p>模型状态,  1: 开启, 2: 关闭</p>
        # @type Status: Integer
        # @param Secret: <p>模型密钥</p>
        # @type Secret: :class:`Tencentcloud::Tcb.v20180608.models.AIModelSecret`

        attr_accessor :EnvId, :GroupName, :BaseUrl, :Models, :Remark, :Status, :Secret

        def initialize(envid=nil, groupname=nil, baseurl=nil, models=nil, remark=nil, status=nil, secret=nil)
          @EnvId = envid
          @GroupName = groupname
          @BaseUrl = baseurl
          @Models = models
          @Remark = remark
          @Status = status
          @Secret = secret
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @GroupName = params['GroupName']
          @BaseUrl = params['BaseUrl']
          unless params['Models'].nil?
            @Models = []
            params['Models'].each do |i|
              aimodel_tmp = AIModel.new
              aimodel_tmp.deserialize(i)
              @Models << aimodel_tmp
            end
          end
          @Remark = params['Remark']
          @Status = params['Status']
          unless params['Secret'].nil?
            @Secret = AIModelSecret.new
            @Secret.deserialize(params['Secret'])
          end
        end
      end

      # CreateAIModel返回参数结构体
      class CreateAIModelResponse < TencentCloud::Common::AbstractModel
        # @param Count: <p>创建数量</p>
        # @type Count: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Count, :RequestId

        def initialize(count=nil, requestid=nil)
          @Count = count
          @RequestId = requestid
        end

        def deserialize(params)
          @Count = params['Count']
          @RequestId = params['RequestId']
        end
      end

      # CreateApiKey请求参数结构体
      class CreateApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境 ID，用于标识该密钥归属的云开发环境，不同环境之间的数据相互隔离
        # @type EnvId: String
        # @param KeyType: 密钥类型。可选值：api_key（服务端调用使用的 API 密钥，具有完整权限，请勿暴露在客户端）、publish_key（客户端使用的公开密钥，权限受限，可安全用于前端或移动端）。
        # @type KeyType: String
        # @param KeyName: 密钥的自定义名称，用于在管理列表中标识和区分不同的密钥，建议填写能体现用途或归属的描述性名称，例如：server-prod、mobile-test
        # @type KeyName: String
        # @param ExpireIn: 密钥的有效期，单位为秒，最短不得低于 7200 秒。超过有效期后密钥将自动失效。不设置或设置为 0 则表示永不过期，建议根据安全需求合理设置有效期
        # @type ExpireIn: Integer

        attr_accessor :EnvId, :KeyType, :KeyName, :ExpireIn

        def initialize(envid=nil, keytype=nil, keyname=nil, expirein=nil)
          @EnvId = envid
          @KeyType = keytype
          @KeyName = keyname
          @ExpireIn = expirein
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @KeyType = params['KeyType']
          @KeyName = params['KeyName']
          @ExpireIn = params['ExpireIn']
        end
      end

      # CreateApiKey返回参数结构体
      class CreateApiKeyResponse < TencentCloud::Common::AbstractModel
        # @param KeyId: API Key 的唯一标识符，由系统基于 JWT Access Token Hash 自动生成。后续对该 API Key 进行查询、修改名称或删除操作时，均需使用该值作为定位参数
        # @type KeyId: String
        # @param Name: API Key 的名称，即创建时传入的 KeyName 参数值。对于 publish_key 类型，该值固定为 publish_key
        # @type Name: String
        # @param ApiKey: API Key 的令牌值（JWT 格式），用于服务端接口调用时的身份认证。出于安全考虑，仅在创建时返回一次完整明文；后续通过列表查询接口获取时，api_key 类型将进行脱敏处理；publish_key 类型始终返回完整明文。请在创建后妥善保存
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApiKey: String
        # @param ExpireAt: API Key 的过期时间。对于 api_key 类型：若创建时未指定有效期，则该字段不返回，表示永不过期；若指定了有效期，则返回具体的过期时间。对于 publish_key 类型：始终返回，固定为 2099 年
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireAt: String
        # @param CreateAt: API Key 的创建时间。对于 api_key 类型：为实际创建该 Key 时的时间。对于 publish_key 类型：若环境下已存在 publish_key，则返回首次创建的时间而非本次调用时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateAt: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KeyId, :Name, :ApiKey, :ExpireAt, :CreateAt, :RequestId

        def initialize(keyid=nil, name=nil, apikey=nil, expireat=nil, createat=nil, requestid=nil)
          @KeyId = keyid
          @Name = name
          @ApiKey = apikey
          @ExpireAt = expireat
          @CreateAt = createat
          @RequestId = requestid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Name = params['Name']
          @ApiKey = params['ApiKey']
          @ExpireAt = params['ExpireAt']
          @CreateAt = params['CreateAt']
          @RequestId = params['RequestId']
        end
      end

      # CreateAuthDomain请求参数结构体
      class CreateAuthDomainRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Domains: 安全域名
        # @type Domains: Array

        attr_accessor :EnvId, :Domains

        def initialize(envid=nil, domains=nil)
          @EnvId = envid
          @Domains = domains
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Domains = params['Domains']
        end
      end

      # CreateAuthDomain返回参数结构体
      class CreateAuthDomainResponse < TencentCloud::Common::AbstractModel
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

      # CreateAuthUser请求参数结构体
      class CreateAuthUserRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Email: <p>邮箱。Email/Phone 至少填一个。最大 320 字符。</p>
        # @type Email: String
        # @param Phone: <p>手机号。Email/Phone 至少填一个。最大 32 字符。</p>
        # @type Phone: String
        # @param Password: <p>密码(不传即不设置；显式传空串=设置空密码)。最大 128 字符。</p>
        # @type Password: String
        # @param EmailConfirm: <p>免验证直接标记邮箱已确认</p>
        # @type EmailConfirm: Boolean
        # @param PhoneConfirm: <p>免验证直接标记手机已确认</p>
        # @type PhoneConfirm: Boolean
        # @param UserMetadata: <p>用户自定义资料。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;username&quot;:&quot;alice&quot;}</p>
        # @type UserMetadata: String
        # @param AppMetadata: <p>管理员维度metadata(用户不可改)。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;role&quot;:&quot;admin&quot;}</p>
        # @type AppMetadata: String

        attr_accessor :EnvId, :Email, :Phone, :Password, :EmailConfirm, :PhoneConfirm, :UserMetadata, :AppMetadata

        def initialize(envid=nil, email=nil, phone=nil, password=nil, emailconfirm=nil, phoneconfirm=nil, usermetadata=nil, appmetadata=nil)
          @EnvId = envid
          @Email = email
          @Phone = phone
          @Password = password
          @EmailConfirm = emailconfirm
          @PhoneConfirm = phoneconfirm
          @UserMetadata = usermetadata
          @AppMetadata = appmetadata
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Email = params['Email']
          @Phone = params['Phone']
          @Password = params['Password']
          @EmailConfirm = params['EmailConfirm']
          @PhoneConfirm = params['PhoneConfirm']
          @UserMetadata = params['UserMetadata']
          @AppMetadata = params['AppMetadata']
        end
      end

      # CreateAuthUser返回参数结构体
      class CreateAuthUserResponse < TencentCloud::Common::AbstractModel
        # @param User: <p>创建后的用户对象</p>
        # @type User: :class:`Tencentcloud::Tcb.v20180608.models.AuthUser`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :User, :RequestId

        def initialize(user=nil, requestid=nil)
          @User = user
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['User'].nil?
            @User = AuthUser.new
            @User.deserialize(params['User'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateBillDeal请求参数结构体
      class CreateBillDealRequest < TencentCloud::Common::AbstractModel
        # @param DealType: 当前下单的操作类型，可取[purchase,renew,modify]三种值，分别代表新购，续费，变配。
        # @type DealType: String
        # @param ProductType: 购买的产品类型，可取[tcb-baas,tcb-promotion,tcb-package], 分别代表baas套餐、大促包、资源包
        # @type ProductType: String
        # @param PackageId: 目标下单产品/套餐Id。
        # 对于云开发环境套餐，可通过 DescribeBaasPackageList 接口获取，对应其出参的PackageName
        # @type PackageId: String
        # @param CreateAndPay: 默认只下单不支付，为ture则下单并支付。
        # 如果需要下单并支付，请确保账户下有足够的余额，否则会导致下单失败。
        # @type CreateAndPay: Boolean
        # @param TimeSpan: 购买时长，与TimeUnit字段搭配使用。
        # @type TimeSpan: Integer
        # @param TimeUnit: 购买时长单位,按各产品规则可选d(天),m(月),y(年),p(一次性)。
        # 对于 云开发环境的 新购和续费，目前仅支持 按月购买（即 TimeUnit=m）。
        # @type TimeUnit: String
        # @param ResourceId: 资源唯一标识。
        # 在云开发环境 续费和变配 场景下必传，取值为环境ID。
        # @type ResourceId: String
        # @param Source: 来源可选[qcloud,miniapp]，默认qcloud。
        # miniapp表示微信云开发，主要适用于[小程序云开发](https://developers.weixin.qq.com/miniprogram/dev/wxcloudservice/wxcloud/billing/price.html)。
        # @type Source: String
        # @param Alias: 环境别名，用于新购云开发环境时，给云开发环境起别名。
        # 仅当 新购云开发环境（DealType=purchase 并且 ProductType=tcb-baas ）时有效。

        # ### 格式要求
        # - 可选字符： 小写字母(a~z)、数字、减号(-)
        # - 不能以 减号(-) 开头或结尾
        # - 不能有连个连续的 减号(-)
        # - 长度不超过20位
        # @type Alias: String
        # @param EnvId: 环境id，当购买资源包和大促包时（ProductType取值为tcb-promotion 或 tcb-package）必传，表示资源包在哪个环境下生效。
        # @type EnvId: String
        # @param EnableExcess: 开启超限按量。
        # 开启后，当 套餐内的资源点 和 资源包 都用尽后，会自动按量计费。
        # 详见 [计费说明](https://cloud.tencent.com/document/product/876/127357)。
        # @type EnableExcess: Boolean
        # @param ModifyPackageId: 变配目标套餐id，对于云开发环境变配场景下必传。
        # 对于云开发环境套餐，可通过 DescribeBaasPackageList 接口获取，对应其出参的PackageName
        # @type ModifyPackageId: String
        # @param Extension: jsonstr附加信息
        # @type Extension: String
        # @param AutoVoucher: 是否自动选择代金券支付。
        # @type AutoVoucher: Boolean
        # @param ResourceTypes: 资源类型。
        # 代表新购环境（DealType=purchase 并且 ProductType=tcb-baas ）时需要发货哪些资源。
        # 可取值：flexdb, cos, cdn, scf
        # @type ResourceTypes: Array
        # @param EnvTags: 环境标签。
        #  代表新购环境（DealType=purchase 并且 ProductType=tcb-baas ）时需要打的标签。
        # @type EnvTags: Array

        attr_accessor :DealType, :ProductType, :PackageId, :CreateAndPay, :TimeSpan, :TimeUnit, :ResourceId, :Source, :Alias, :EnvId, :EnableExcess, :ModifyPackageId, :Extension, :AutoVoucher, :ResourceTypes, :EnvTags

        def initialize(dealtype=nil, producttype=nil, packageid=nil, createandpay=nil, timespan=nil, timeunit=nil, resourceid=nil, source=nil, _alias=nil, envid=nil, enableexcess=nil, modifypackageid=nil, extension=nil, autovoucher=nil, resourcetypes=nil, envtags=nil)
          @DealType = dealtype
          @ProductType = producttype
          @PackageId = packageid
          @CreateAndPay = createandpay
          @TimeSpan = timespan
          @TimeUnit = timeunit
          @ResourceId = resourceid
          @Source = source
          @Alias = _alias
          @EnvId = envid
          @EnableExcess = enableexcess
          @ModifyPackageId = modifypackageid
          @Extension = extension
          @AutoVoucher = autovoucher
          @ResourceTypes = resourcetypes
          @EnvTags = envtags
        end

        def deserialize(params)
          @DealType = params['DealType']
          @ProductType = params['ProductType']
          @PackageId = params['PackageId']
          @CreateAndPay = params['CreateAndPay']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
          @ResourceId = params['ResourceId']
          @Source = params['Source']
          @Alias = params['Alias']
          @EnvId = params['EnvId']
          @EnableExcess = params['EnableExcess']
          @ModifyPackageId = params['ModifyPackageId']
          @Extension = params['Extension']
          @AutoVoucher = params['AutoVoucher']
          @ResourceTypes = params['ResourceTypes']
          unless params['EnvTags'].nil?
            @EnvTags = []
            params['EnvTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @EnvTags << tag_tmp
            end
          end
        end
      end

      # CreateBillDeal返回参数结构体
      class CreateBillDealResponse < TencentCloud::Common::AbstractModel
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

      # CreateCloudApp请求参数结构体
      class CreateCloudAppRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param ServiceName: <p>服务名</p>
        # @type ServiceName: String
        # @param DeployType: <p>部署类型</p><p>枚举值：</p><ul><li>statis-hosting： 静态托管应用</li><li>custom： 自定义流水线</li></ul>
        # @type DeployType: String
        # @param BuildType: <p>构建类型</p>
        # @type BuildType: String
        # @param StaticConfig: <p>静态应用创建配置信息</p>
        # @type StaticConfig: :class:`Tencentcloud::Tcb.v20180608.models.StaticConfig`
        # @param Source: <p>源码定义</p>
        # @type Source: :class:`Tencentcloud::Tcb.v20180608.models.BuildSource`
        # @param Commands: <p>Commands 与 CustomSteps 至少填一个</p>
        # @type Commands: :class:`Tencentcloud::Tcb.v20180608.models.BuildCommands`
        # @param Env: <p>Commands 与 CustomSteps 至少填一个，docker 镜像构建场景强烈建议用 CustomSteps</p>
        # @type Env: Array
        # @param CustomSteps: <p>非敏感环境变量，构建容器中以 $KEY 引用</p>
        # @type CustomSteps: Array
        # @param Secrets: <p>敏感凭证（AES 加密落库），构建容器中以 $SECRET_NAME 引用</p>
        # @type Secrets: Array
        # @param NodeJsVersion: <p>选择 NodeRuntime 版本: 16,18,20,22,24 等</p>
        # @type NodeJsVersion: String
        # @param Trigger: <p>暂不支持：Webhook 触发器功能尚未对外开放，客户端传入的 Trigger 字段会被平台静默忽略（仅日志告警，不拒绝请求）</p>
        # @type Trigger: :class:`Tencentcloud::Tcb.v20180608.models.CloudAppTrigger`
        # @param ServiceList: <p>服务列表</p>
        # @type ServiceList: Array
        # @param WorkingDir: <p>全局工作目录</p>
        # @type WorkingDir: String
        # @param Routes: <p>路由列表</p>
        # @type Routes: Array
        # @param PromoteType: <p>部署类型</p>
        # @type PromoteType: String
        # @param ClientToken: <p>发布 Token 校验</p>
        # @type ClientToken: String
        # @param PreDeployCommand: <p>前置执行命令</p>
        # @type PreDeployCommand: String
        # @param PostDeployCommand: <p>后置执行命令</p>
        # @type PostDeployCommand: String
        # @param Runner: <p>流水线运行配置</p>
        # @type Runner: :class:`Tencentcloud::Tcb.v20180608.models.BuildRunner`

        attr_accessor :EnvId, :ServiceName, :DeployType, :BuildType, :StaticConfig, :Source, :Commands, :Env, :CustomSteps, :Secrets, :NodeJsVersion, :Trigger, :ServiceList, :WorkingDir, :Routes, :PromoteType, :ClientToken, :PreDeployCommand, :PostDeployCommand, :Runner

        def initialize(envid=nil, servicename=nil, deploytype=nil, buildtype=nil, staticconfig=nil, source=nil, commands=nil, env=nil, customsteps=nil, secrets=nil, nodejsversion=nil, trigger=nil, servicelist=nil, workingdir=nil, routes=nil, promotetype=nil, clienttoken=nil, predeploycommand=nil, postdeploycommand=nil, runner=nil)
          @EnvId = envid
          @ServiceName = servicename
          @DeployType = deploytype
          @BuildType = buildtype
          @StaticConfig = staticconfig
          @Source = source
          @Commands = commands
          @Env = env
          @CustomSteps = customsteps
          @Secrets = secrets
          @NodeJsVersion = nodejsversion
          @Trigger = trigger
          @ServiceList = servicelist
          @WorkingDir = workingdir
          @Routes = routes
          @PromoteType = promotetype
          @ClientToken = clienttoken
          @PreDeployCommand = predeploycommand
          @PostDeployCommand = postdeploycommand
          @Runner = runner
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ServiceName = params['ServiceName']
          @DeployType = params['DeployType']
          @BuildType = params['BuildType']
          unless params['StaticConfig'].nil?
            @StaticConfig = StaticConfig.new
            @StaticConfig.deserialize(params['StaticConfig'])
          end
          unless params['Source'].nil?
            @Source = BuildSource.new
            @Source.deserialize(params['Source'])
          end
          unless params['Commands'].nil?
            @Commands = BuildCommands.new
            @Commands.deserialize(params['Commands'])
          end
          unless params['Env'].nil?
            @Env = []
            params['Env'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Env << variable_tmp
            end
          end
          unless params['CustomSteps'].nil?
            @CustomSteps = []
            params['CustomSteps'].each do |i|
              buildstep_tmp = BuildStep.new
              buildstep_tmp.deserialize(i)
              @CustomSteps << buildstep_tmp
            end
          end
          unless params['Secrets'].nil?
            @Secrets = []
            params['Secrets'].each do |i|
              buildsecret_tmp = BuildSecret.new
              buildsecret_tmp.deserialize(i)
              @Secrets << buildsecret_tmp
            end
          end
          @NodeJsVersion = params['NodeJsVersion']
          unless params['Trigger'].nil?
            @Trigger = CloudAppTrigger.new
            @Trigger.deserialize(params['Trigger'])
          end
          unless params['ServiceList'].nil?
            @ServiceList = []
            params['ServiceList'].each do |i|
              cloudapplinkservice_tmp = CloudAppLinkService.new
              cloudapplinkservice_tmp.deserialize(i)
              @ServiceList << cloudapplinkservice_tmp
            end
          end
          @WorkingDir = params['WorkingDir']
          unless params['Routes'].nil?
            @Routes = []
            params['Routes'].each do |i|
              cloudapproute_tmp = CloudAppRoute.new
              cloudapproute_tmp.deserialize(i)
              @Routes << cloudapproute_tmp
            end
          end
          @PromoteType = params['PromoteType']
          @ClientToken = params['ClientToken']
          @PreDeployCommand = params['PreDeployCommand']
          @PostDeployCommand = params['PostDeployCommand']
          unless params['Runner'].nil?
            @Runner = BuildRunner.new
            @Runner.deserialize(params['Runner'])
          end
        end
      end

      # CreateCloudApp返回参数结构体
      class CreateCloudAppResponse < TencentCloud::Common::AbstractModel
        # @param BuildId: <p>构建Id</p>
        # @type BuildId: String
        # @param VersionName: <p>版本名称</p>
        # @type VersionName: String
        # @param ServiceName: <p>服务名称</p>
        # @type ServiceName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BuildId, :VersionName, :ServiceName, :RequestId

        def initialize(buildid=nil, versionname=nil, servicename=nil, requestid=nil)
          @BuildId = buildid
          @VersionName = versionname
          @ServiceName = servicename
          @RequestId = requestid
        end

        def deserialize(params)
          @BuildId = params['BuildId']
          @VersionName = params['VersionName']
          @ServiceName = params['ServiceName']
          @RequestId = params['RequestId']
        end
      end

      # CreateCustomAuthProvider请求参数结构体
      class CreateCustomAuthProviderRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param ProviderType: <p>身份源类型，创建后不可改。最大 256 字符。</p><p>枚举值：</p><ul><li>oauth2： oauth2类型</li><li>oidc： oidc类型</li><li>saml： saml类型</li><li>cas： cas类型</li></ul>
        # @type ProviderType: String
        # @param Identifier: <p>Provider标识，oautha2或者oidc类型必须以custom:开头。最大 128 字符。<br>SAML 创建时建议始终传 Identifier，如果不传，删除SAML类型只能拿 Id（UUID）去删，如果SAMLIdentifier这样响应有、回传可删，形成闭环。</p>
        # @type Identifier: String
        # @param Name: <p>展示名。最大 128 字符。</p>
        # @type Name: String
        # @param ClientId: <p>OAuth client id</p>
        # @type ClientId: String
        # @param ClientSecret: <p>OAuth client secret(明文传入，服务端加密落库；响应中永不出现)。最大 512 字符。</p>
        # @type ClientSecret: String
        # @param AcceptableClientIds: <p>OIDC多audience。最多支持 100 个。</p>
        # @type AcceptableClientIds: Array
        # @param Scopes: <p>请求scope</p>
        # @type Scopes: Array
        # @param AttributeMapping: <p>用户属性映射规则。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;email&quot;:&quot;$.email&quot;}</p>
        # @type AttributeMapping: String
        # @param CustomClaimsAllowList: <p>把指定 claim 透传进 JWT 的 custom_claims，供 RLS 策略使用</p>
        # @type CustomClaimsAllowList: Array
        # @param AuthorizationParams: <p>额外授权查询参数。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;prompt&quot;:&quot;consent&quot;}</p>
        # @type AuthorizationParams: String
        # @param Enabled: <p>启停开关</p>
        # @type Enabled: Boolean
        # @param EmailOptional: <p>允许不返回email</p>
        # @type EmailOptional: Boolean
        # @param Issuer: <p>OIDC Issuer(仅oidc)。最大 512 字符。</p>
        # @type Issuer: String
        # @param DiscoveryUrl: <p>OIDC Discovery URL(仅oidc)。最大 1024 字符。</p>
        # @type DiscoveryUrl: String
        # @param SkipNonceCheck: <p>跳过nonce校验(仅oidc)</p>
        # @type SkipNonceCheck: Boolean
        # @param AuthorizationUrl: <p>授权端点(仅oauth2)。最大 1024 字符。</p>
        # @type AuthorizationUrl: String
        # @param TokenUrl: <p>Token端点(仅oauth2)</p>
        # @type TokenUrl: String
        # @param UserInfoUrl: <p>用户信息查询端点</p>
        # @type UserInfoUrl: String
        # @param JwksUri: <p>JWKS URI(仅oauth2)。最大 1024 字符。</p>
        # @type JwksUri: String
        # @param MetadataXml: <p>IdP 在内网/无发布地址，管理员从 IdP 控制台导出 XML 粘贴</p>
        # @type MetadataXml: String
        # @param MetadataUrl: <p>IdP 有公网可达的元数据发布地址（Okta、Entra ID、Keycloak 都有），证书轮换时无需人工更新</p>
        # @type MetadataUrl: String
        # @param NameIdFormat: <p>控制 SP 发起认证请求时 AuthnRequest.NameIDPolicy.Format 的值，即「要求 IdP 用什么形式标识用户」。影响登录后拿到的用户 ID 形态。</p><p>枚举值：</p><ul><li>不传： 用户ID以SP 元数据声明 persistent，大多数 IdP，可以获取到稳定不透明 ID（如 UUID）。</li><li>urn:oasis:names:tc:SAML:1.1:nameid-format:emailAddress： 用户 ID 即邮箱（会转小写，同时回填 email），IdP 用邮箱做主体，或你希望 SAML 用户与邮箱账户打通。</li><li>urn:oasis:names:tc:SAML:2.0:nameid-format:persistent： 显式要求持久 ID，某些 IdP 要求显式声明。</li><li>urn:oasis:names:tc:SAML:2.0:nameid-format:transient： 每次断言都变的临时 ID，基本别用：无法识别同一用户（代码注释明确说它不能用于标识用户）。</li><li>urn:oasis:names:tc:SAML:1.1:nameid-format:unspecified： SP不指定，由 IdP 决定，IdP 不接受任何 format 要求时的兜底。</li></ul>
        # @type NameIdFormat: String
        # @param NameAttribute: <p>可选，CAS 专属，ProviderType=cas 时生效。CAS IdP serviceValidate 响应中用户名属性的取值键，即从认证成功报文里提取用户唯一标识的字段名。未配置时数据面按 “user”取值。支持点路径下钻嵌套结构，如 attributes.uid</p><p>默认值：user</p>
        # @type NameAttribute: String

        attr_accessor :EnvId, :ProviderType, :Identifier, :Name, :ClientId, :ClientSecret, :AcceptableClientIds, :Scopes, :AttributeMapping, :CustomClaimsAllowList, :AuthorizationParams, :Enabled, :EmailOptional, :Issuer, :DiscoveryUrl, :SkipNonceCheck, :AuthorizationUrl, :TokenUrl, :UserInfoUrl, :JwksUri, :MetadataXml, :MetadataUrl, :NameIdFormat, :NameAttribute

        def initialize(envid=nil, providertype=nil, identifier=nil, name=nil, clientid=nil, clientsecret=nil, acceptableclientids=nil, scopes=nil, attributemapping=nil, customclaimsallowlist=nil, authorizationparams=nil, enabled=nil, emailoptional=nil, issuer=nil, discoveryurl=nil, skipnoncecheck=nil, authorizationurl=nil, tokenurl=nil, userinfourl=nil, jwksuri=nil, metadataxml=nil, metadataurl=nil, nameidformat=nil, nameattribute=nil)
          @EnvId = envid
          @ProviderType = providertype
          @Identifier = identifier
          @Name = name
          @ClientId = clientid
          @ClientSecret = clientsecret
          @AcceptableClientIds = acceptableclientids
          @Scopes = scopes
          @AttributeMapping = attributemapping
          @CustomClaimsAllowList = customclaimsallowlist
          @AuthorizationParams = authorizationparams
          @Enabled = enabled
          @EmailOptional = emailoptional
          @Issuer = issuer
          @DiscoveryUrl = discoveryurl
          @SkipNonceCheck = skipnoncecheck
          @AuthorizationUrl = authorizationurl
          @TokenUrl = tokenurl
          @UserInfoUrl = userinfourl
          @JwksUri = jwksuri
          @MetadataXml = metadataxml
          @MetadataUrl = metadataurl
          @NameIdFormat = nameidformat
          @NameAttribute = nameattribute
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ProviderType = params['ProviderType']
          @Identifier = params['Identifier']
          @Name = params['Name']
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
          @AcceptableClientIds = params['AcceptableClientIds']
          @Scopes = params['Scopes']
          @AttributeMapping = params['AttributeMapping']
          @CustomClaimsAllowList = params['CustomClaimsAllowList']
          @AuthorizationParams = params['AuthorizationParams']
          @Enabled = params['Enabled']
          @EmailOptional = params['EmailOptional']
          @Issuer = params['Issuer']
          @DiscoveryUrl = params['DiscoveryUrl']
          @SkipNonceCheck = params['SkipNonceCheck']
          @AuthorizationUrl = params['AuthorizationUrl']
          @TokenUrl = params['TokenUrl']
          @UserInfoUrl = params['UserInfoUrl']
          @JwksUri = params['JwksUri']
          @MetadataXml = params['MetadataXml']
          @MetadataUrl = params['MetadataUrl']
          @NameIdFormat = params['NameIdFormat']
          @NameAttribute = params['NameAttribute']
        end
      end

      # CreateCustomAuthProvider返回参数结构体
      class CreateCustomAuthProviderResponse < TencentCloud::Common::AbstractModel
        # @param Provider: <p>创建后的Provider</p>
        # @type Provider: :class:`Tencentcloud::Tcb.v20180608.models.CustomAuthProvider`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Provider, :RequestId

        def initialize(provider=nil, requestid=nil)
          @Provider = provider
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Provider'].nil?
            @Provider = CustomAuthProvider.new
            @Provider.deserialize(params['Provider'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCustomLoginKey请求参数结构体
      class CreateCustomLoginKeyRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境id
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # CreateCustomLoginKey返回参数结构体
      class CreateCustomLoginKeyResponse < TencentCloud::Common::AbstractModel
        # @param PrivateKey: 自定义登录的 RSA 私钥（1024 位），PEM 编码格式（PKCS#1）。调用方需使用该私钥对包含用户身份信息的 JSON 数据进行 JWS 签名，生成 JWT Token 后传入自定义登录接口完成身份认证。出于安全考虑，系统仅存储公钥，私钥仅在创建时返回一次且无法恢复，请妥善保存。创建新密钥后，该环境下原有未设置过期时间的旧密钥将被自动标记为 2 小时后过期
        # @type PrivateKey: String
        # @param KeyID: 密钥对的唯一标识符（UUID 格式），由系统自动生成。在自定义登录时，需将该 KeyID 拼接到 ProviderToken 参数中（格式：{KeyID}/{algorithm}/{signedJWT}），服务端通过 KeyID 查找对应的公钥以验证签名
        # @type KeyID: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PrivateKey, :KeyID, :RequestId

        def initialize(privatekey=nil, keyid=nil, requestid=nil)
          @PrivateKey = privatekey
          @KeyID = keyid
          @RequestId = requestid
        end

        def deserialize(params)
          @PrivateKey = params['PrivateKey']
          @KeyID = params['KeyID']
          @RequestId = params['RequestId']
        end
      end

      # CreateEnv请求参数结构体
      class CreateEnvRequest < TencentCloud::Common::AbstractModel
        # @param Alias: <p>环境别名。</p><h3 id=".E6.A0.BC.E5.BC.8F.E8.A6.81.E6.B1.82">格式要求</h3><ul><li>可选字符： 小写字母(a~z)、数字、减号(-)</li><li>不能以 减号(-) 开头或结尾</li><li>不能有连个连续的 减号(-)</li><li>长度不超过20位<br>示例值：cloud</li></ul>
        # @type Alias: String
        # @param PackageId: <p>云开发环境套餐Id。<br>对于云开发环境套餐，可通过 <a href="https://cloud.tencent.com/document/product/876/78167">DescribeBaasPackageList</a> 接口获取，对应其出参的PackageName。</p>
        # @type PackageId: String
        # @param Resources: <p>资源类型。代表新购环境时需要发货哪些资源。<br>可取值以及含义：</p><ul><li>flexdb : 表示文档型数据库</li><li>storage : 表示云存储</li><li>function : 表示云函数</li><li>postgresql：表示postgresql数据库</li></ul><p><strong>该字段不可为空</strong></p>
        # @type Resources: Array
        # @param Period: <p>购买实例的时长，单位：月。取值范围：1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 24。<br>默认值为1，即1个月。</p>
        # @type Period: Integer
        # @param AutoVoucher: <p>是否自动选择代金券支付。</p>
        # @type AutoVoucher: Boolean
        # @param Tags: <p>环境标签。<br>可取值通过接口 <a href="https://cloud.tencent.com/document/product/651/35316">tag:DescribeTags</a> 可获取到。<br>不传或为空则默认不打任何标签。</p>
        # @type Tags: Array
        # @param RenewFlag: <p>自动续费标识。取值范围：</p><ul><li>NOTIFY_AND_AUTO_RENEW：通知过期且自动续费</li><li>NOTIFY_AND_MANUAL_RENEW：通知过期不自动续费（需要手动续费，可通过接口 <a href="https://cloud.tencent.com/document/product/876/128590">RenewEnv</a> 来续费）</li></ul><p>默认取值：NOTIFY_AND_MANUAL_RENEW。<br>若该参数指定为NOTIFY_AND_AUTO_RENEW（即：自动续费），在账户余额充足的情况下，实例到期后将按月自动续费；但如果账户余额不足，将无法自动续费。请留意腾讯云短信和邮件通知。</p>
        # @type RenewFlag: String
        # @param ExternalStorage: <p>云存储外部存储源。<br>表示该环境下不再自动分配云存储cos桶，而是由指定的bucket作为该环境的云存储介质。</p><p>仅当 Resources 中包含storage时有效。</p>
        # @type ExternalStorage: :class:`Tencentcloud::Tcb.v20180608.models.ExternalStorage`
        # @param EnableOverrun: <p>开启或关闭 超限转按量。 可取值： TRUE/FALSE （字符串类型） 非法制、不传、为空 则不变更该字段。</p>
        # @type EnableOverrun: String

        attr_accessor :Alias, :PackageId, :Resources, :Period, :AutoVoucher, :Tags, :RenewFlag, :ExternalStorage, :EnableOverrun

        def initialize(_alias=nil, packageid=nil, resources=nil, period=nil, autovoucher=nil, tags=nil, renewflag=nil, externalstorage=nil, enableoverrun=nil)
          @Alias = _alias
          @PackageId = packageid
          @Resources = resources
          @Period = period
          @AutoVoucher = autovoucher
          @Tags = tags
          @RenewFlag = renewflag
          @ExternalStorage = externalstorage
          @EnableOverrun = enableoverrun
        end

        def deserialize(params)
          @Alias = params['Alias']
          @PackageId = params['PackageId']
          @Resources = params['Resources']
          @Period = params['Period']
          @AutoVoucher = params['AutoVoucher']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @RenewFlag = params['RenewFlag']
          unless params['ExternalStorage'].nil?
            @ExternalStorage = ExternalStorage.new
            @ExternalStorage.deserialize(params['ExternalStorage'])
          end
          @EnableOverrun = params['EnableOverrun']
        end
      end

      # CreateEnvResource请求参数结构体
      class CreateEnvResourceRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Resources: <p>资源类型。代表本次开通哪些资源。<br>可取值以及含义：</p><ul><li>log : 表示日志资源。</li><li>function： 表示云函数资源。</li></ul><p>该数组不能为空，且每个元素必须为合法的资源类型值</p>
        # @type Resources: Array

        attr_accessor :EnvId, :Resources

        def initialize(envid=nil, resources=nil)
          @EnvId = envid
          @Resources = resources
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Resources = params['Resources']
        end
      end

      # CreateEnvResource返回参数结构体
      class CreateEnvResourceResponse < TencentCloud::Common::AbstractModel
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

      # CreateEnv返回参数结构体
      class CreateEnvResponse < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>自动生成的环境ID</p>
        # @type EnvId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EnvId, :RequestId

        def initialize(envid=nil, requestid=nil)
          @EnvId = envid
          @RequestId = requestid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @RequestId = params['RequestId']
        end
      end

      # CreateFunction请求参数结构体
      class CreateFunctionRequest < TencentCloud::Common::AbstractModel
        # @param FunctionName: <p>创建的函数名称</p>
        # @type FunctionName: String
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Handler: <p>函数处理方法名称</p>
        # @type Handler: String
        # @param MemorySize: <p>函数运行时内存大小</p>
        # @type MemorySize: Integer
        # @param Timeout: <p>函数最长执行时间</p>
        # @type Timeout: Integer
        # @param UseGpu: <p>此参数公司内部展示。是否使用GPU进行计算</p>
        # @type UseGpu: String
        # @param InstallDependency: <p>在线依赖安装</p>
        # @type InstallDependency: String
        # @param Stamp: <p>此参数公司内部展示。用于小程序，GPU集群，不对外</p>
        # @type Stamp: String
        # @param Role: <p>函数绑定的角色</p>
        # @type Role: String
        # @param Description: <p>函数描述</p>
        # @type Description: String
        # @param Runtime: <p>函数运行环境</p>
        # @type Runtime: String
        # @param ClsTopicId: <p>函数日志投递到的CLS TopicID</p>
        # @type ClsTopicId: String
        # @param ClsLogsetId: <p>函数日志投递到的CLS LogsetID</p>
        # @type ClsLogsetId: String
        # @param Code: <p>包含函数代码文件的zip格式文件</p>
        # @type Code: :class:`Tencentcloud::Tcb.v20180608.models.CodeReq`
        # @param PrivateConfig: <p>云函数配置项</p>
        # @type PrivateConfig: :class:`Tencentcloud::Tcb.v20180608.models.PrivateConfig`
        # @param Type: <p>函数类型，默认值为Event，创建触发器函数请填写Event，创建HTTP函数级服务请填写HTTP</p>
        # @type Type: String
        # @param ProtocolType: <p>HTTP函数支持的访问协议。当前支持WebSockets协议，值为WS</p>
        # @type ProtocolType: String
        # @param Environment: <p>环境变量</p>
        # @type Environment: :class:`Tencentcloud::Tcb.v20180608.models.FunctionEnvironment`
        # @param InstanceConcurrencyConfig: <p>单实例多并发配置。只支持Web函数。</p>
        # @type InstanceConcurrencyConfig: :class:`Tencentcloud::Tcb.v20180608.models.InstanceConcurrencyConfig`
        # @param InitTimeout: <p>函数初始化超时时间，默认 65s，镜像部署函数默认 90s。</p>
        # @type InitTimeout: Integer
        # @param ProtocolParams: <p>HTTP函数配置ProtocolType访问协议，当前协议可配置的参数</p>
        # @type ProtocolParams: :class:`Tencentcloud::Tcb.v20180608.models.ProtocolParams`
        # @param CodeSource: <p>代码来源，支持ZipFile, Cos, Demo 其中之一</p>
        # @type CodeSource: String
        # @param VpcConfig: <p>函数的私有网络配置</p><p>云函数绑定 VPC 会消耗 HAVIP，每个私有网络、子网与安全组组合消耗 1 个 HAVIP，每个账号默认允许创建 10 个 HAVIP，即可绑定 10 个 VPC。详见 <a href="https://cloud.tencent.com/document/product/215/36691">HAVIP 概述</a> 与 <a href="https://cloud.tencent.com/document/product/215/36692">HAVIP 限制说明</a>。</p>
        # @type VpcConfig: :class:`Tencentcloud::Tcb.v20180608.models.FunctionVpcConfig`
        # @param Layers: <p>函数要关联的Layer版本列表，Layer会按照在列表中顺序依次覆盖。</p>
        # @type Layers: Array
        # @param DeadLetterConfig: <p>死信队列参数</p>
        # @type DeadLetterConfig: :class:`Tencentcloud::Tcb.v20180608.models.DeadLetterConfig`
        # @param PublicNetConfig: <p>公网访问配置</p>
        # @type PublicNetConfig: :class:`Tencentcloud::Tcb.v20180608.models.FunctionPublicNetConfig`
        # @param CfsConfig: <p>文件系统配置参数，用于云函数挂载文件系统</p>
        # @type CfsConfig: :class:`Tencentcloud::Tcb.v20180608.models.CfsConfig`
        # @param AsyncRunEnable: <p>是否开启异步属性，TRUE 为开启，FALSE为关闭</p>
        # @type AsyncRunEnable: String
        # @param TraceEnable: <p>是否开启事件追踪，TRUE 为开启，FALSE为关闭</p>
        # @type TraceEnable: String
        # @param AutoCreateClsTopic: <p>是否自动创建cls主题，TRUE 为开启，FALSE为关闭</p>
        # @type AutoCreateClsTopic: String
        # @param AutoDeployClsTopicIndex: <p>是否自动创建cls索引，TRUE 为开启，FALSE为关闭</p>
        # @type AutoDeployClsTopicIndex: String
        # @param DnsCache: <p>是否开启Dns缓存能力。只支持EVENT函数。默认为FALSE，TRUE 为开启，FALSE为关闭</p>
        # @type DnsCache: String
        # @param IntranetConfig: <p>内网访问配置</p>
        # @type IntranetConfig: :class:`Tencentcloud::Tcb.v20180608.models.IntranetConfigIn`
        # @param EipConfig: <p>EipConfig固定ip配置</p>
        # @type EipConfig: :class:`Tencentcloud::Tcb.v20180608.models.FunctionEipConfigFixed`

        attr_accessor :FunctionName, :EnvId, :Handler, :MemorySize, :Timeout, :UseGpu, :InstallDependency, :Stamp, :Role, :Description, :Runtime, :ClsTopicId, :ClsLogsetId, :Code, :PrivateConfig, :Type, :ProtocolType, :Environment, :InstanceConcurrencyConfig, :InitTimeout, :ProtocolParams, :CodeSource, :VpcConfig, :Layers, :DeadLetterConfig, :PublicNetConfig, :CfsConfig, :AsyncRunEnable, :TraceEnable, :AutoCreateClsTopic, :AutoDeployClsTopicIndex, :DnsCache, :IntranetConfig, :EipConfig

        def initialize(functionname=nil, envid=nil, handler=nil, memorysize=nil, timeout=nil, usegpu=nil, installdependency=nil, stamp=nil, role=nil, description=nil, runtime=nil, clstopicid=nil, clslogsetid=nil, code=nil, privateconfig=nil, type=nil, protocoltype=nil, environment=nil, instanceconcurrencyconfig=nil, inittimeout=nil, protocolparams=nil, codesource=nil, vpcconfig=nil, layers=nil, deadletterconfig=nil, publicnetconfig=nil, cfsconfig=nil, asyncrunenable=nil, traceenable=nil, autocreateclstopic=nil, autodeployclstopicindex=nil, dnscache=nil, intranetconfig=nil, eipconfig=nil)
          @FunctionName = functionname
          @EnvId = envid
          @Handler = handler
          @MemorySize = memorysize
          @Timeout = timeout
          @UseGpu = usegpu
          @InstallDependency = installdependency
          @Stamp = stamp
          @Role = role
          @Description = description
          @Runtime = runtime
          @ClsTopicId = clstopicid
          @ClsLogsetId = clslogsetid
          @Code = code
          @PrivateConfig = privateconfig
          @Type = type
          @ProtocolType = protocoltype
          @Environment = environment
          @InstanceConcurrencyConfig = instanceconcurrencyconfig
          @InitTimeout = inittimeout
          @ProtocolParams = protocolparams
          @CodeSource = codesource
          @VpcConfig = vpcconfig
          @Layers = layers
          @DeadLetterConfig = deadletterconfig
          @PublicNetConfig = publicnetconfig
          @CfsConfig = cfsconfig
          @AsyncRunEnable = asyncrunenable
          @TraceEnable = traceenable
          @AutoCreateClsTopic = autocreateclstopic
          @AutoDeployClsTopicIndex = autodeployclstopicindex
          @DnsCache = dnscache
          @IntranetConfig = intranetconfig
          @EipConfig = eipconfig
        end

        def deserialize(params)
          @FunctionName = params['FunctionName']
          @EnvId = params['EnvId']
          @Handler = params['Handler']
          @MemorySize = params['MemorySize']
          @Timeout = params['Timeout']
          @UseGpu = params['UseGpu']
          @InstallDependency = params['InstallDependency']
          @Stamp = params['Stamp']
          @Role = params['Role']
          @Description = params['Description']
          @Runtime = params['Runtime']
          @ClsTopicId = params['ClsTopicId']
          @ClsLogsetId = params['ClsLogsetId']
          unless params['Code'].nil?
            @Code = CodeReq.new
            @Code.deserialize(params['Code'])
          end
          unless params['PrivateConfig'].nil?
            @PrivateConfig = PrivateConfig.new
            @PrivateConfig.deserialize(params['PrivateConfig'])
          end
          @Type = params['Type']
          @ProtocolType = params['ProtocolType']
          unless params['Environment'].nil?
            @Environment = FunctionEnvironment.new
            @Environment.deserialize(params['Environment'])
          end
          unless params['InstanceConcurrencyConfig'].nil?
            @InstanceConcurrencyConfig = InstanceConcurrencyConfig.new
            @InstanceConcurrencyConfig.deserialize(params['InstanceConcurrencyConfig'])
          end
          @InitTimeout = params['InitTimeout']
          unless params['ProtocolParams'].nil?
            @ProtocolParams = ProtocolParams.new
            @ProtocolParams.deserialize(params['ProtocolParams'])
          end
          @CodeSource = params['CodeSource']
          unless params['VpcConfig'].nil?
            @VpcConfig = FunctionVpcConfig.new
            @VpcConfig.deserialize(params['VpcConfig'])
          end
          unless params['Layers'].nil?
            @Layers = []
            params['Layers'].each do |i|
              functionlayer_tmp = FunctionLayer.new
              functionlayer_tmp.deserialize(i)
              @Layers << functionlayer_tmp
            end
          end
          unless params['DeadLetterConfig'].nil?
            @DeadLetterConfig = DeadLetterConfig.new
            @DeadLetterConfig.deserialize(params['DeadLetterConfig'])
          end
          unless params['PublicNetConfig'].nil?
            @PublicNetConfig = FunctionPublicNetConfig.new
            @PublicNetConfig.deserialize(params['PublicNetConfig'])
          end
          unless params['CfsConfig'].nil?
            @CfsConfig = CfsConfig.new
            @CfsConfig.deserialize(params['CfsConfig'])
          end
          @AsyncRunEnable = params['AsyncRunEnable']
          @TraceEnable = params['TraceEnable']
          @AutoCreateClsTopic = params['AutoCreateClsTopic']
          @AutoDeployClsTopicIndex = params['AutoDeployClsTopicIndex']
          @DnsCache = params['DnsCache']
          unless params['IntranetConfig'].nil?
            @IntranetConfig = IntranetConfigIn.new
            @IntranetConfig.deserialize(params['IntranetConfig'])
          end
          unless params['EipConfig'].nil?
            @EipConfig = FunctionEipConfigFixed.new
            @EipConfig.deserialize(params['EipConfig'])
          end
        end
      end

      # CreateFunction返回参数结构体
      class CreateFunctionResponse < TencentCloud::Common::AbstractModel
        # @param SCFErrorCode: <p>调用scf返回的错误码</p>
        # @type SCFErrorCode: String
        # @param SCFErrorMsg: <p>错误码对应的描述信息</p>
        # @type SCFErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SCFErrorCode, :SCFErrorMsg, :RequestId

        def initialize(scferrorcode=nil, scferrormsg=nil, requestid=nil)
          @SCFErrorCode = scferrorcode
          @SCFErrorMsg = scferrormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @SCFErrorCode = params['SCFErrorCode']
          @SCFErrorMsg = params['SCFErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # CreateHTTPServiceRoute请求参数结构体
      class CreateHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Domain: <p>域名路由信息</p>
        # @type Domain: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceDomainParam`

        attr_accessor :EnvId, :Domain

        def initialize(envid=nil, domain=nil)
          @EnvId = envid
          @Domain = domain
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['Domain'].nil?
            @Domain = HTTPServiceDomainParam.new
            @Domain.deserialize(params['Domain'])
          end
        end
      end

      # CreateHTTPServiceRoute返回参数结构体
      class CreateHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
        # @param OwnershipVerification: <p>归属权校验不通过返回信息，根据校验信息配置dns或者文件验证，可通过VerifyHTTPServiceRoute接口验证归属权是否通过</p>
        # @type OwnershipVerification: :class:`Tencentcloud::Tcb.v20180608.models.OwnershipVerificationInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OwnershipVerification, :RequestId

        def initialize(ownershipverification=nil, requestid=nil)
          @OwnershipVerification = ownershipverification
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['OwnershipVerification'].nil?
            @OwnershipVerification = OwnershipVerificationInfo.new
            @OwnershipVerification.deserialize(params['OwnershipVerification'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateHostingDomain请求参数结构体
      class CreateHostingDomainRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Domain: 域名
        # @type Domain: String
        # @param CertId: 证书ID
        # @type CertId: String

        attr_accessor :EnvId, :Domain, :CertId

        def initialize(envid=nil, domain=nil, certid=nil)
          @EnvId = envid
          @Domain = domain
          @CertId = certid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Domain = params['Domain']
          @CertId = params['CertId']
        end
      end

      # CreateHostingDomain返回参数结构体
      class CreateHostingDomainResponse < TencentCloud::Common::AbstractModel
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

      # 本类型用于UpdateTable接口中描述待创建索引信息
      class CreateIndex < TencentCloud::Common::AbstractModel
        # @param IndexName: 索引名称
        # @type IndexName: String
        # @param MgoKeySchema: 索引结构
        # @type MgoKeySchema: :class:`Tencentcloud::Tcb.v20180608.models.MgoKeySchema`

        attr_accessor :IndexName, :MgoKeySchema

        def initialize(indexname=nil, mgokeyschema=nil)
          @IndexName = indexname
          @MgoKeySchema = mgokeyschema
        end

        def deserialize(params)
          @IndexName = params['IndexName']
          unless params['MgoKeySchema'].nil?
            @MgoKeySchema = MgoKeySchema.new
            @MgoKeySchema.deserialize(params['MgoKeySchema'])
          end
        end
      end

      # CreateMySQL请求参数结构体
      class CreateMySQLRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param DbInstanceType: Db类型: MYSQL
        # @type DbInstanceType: String
        # @param MysqlVersion: mysql版本
        # @type MysqlVersion: String
        # @param VpcId: vpc Id
        # @type VpcId: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param LowerCaseTableNames: 0 区分表名大小写；1 不区分表名大小写(默认)
        # @type LowerCaseTableNames: String

        attr_accessor :EnvId, :DbInstanceType, :MysqlVersion, :VpcId, :SubnetId, :LowerCaseTableNames

        def initialize(envid=nil, dbinstancetype=nil, mysqlversion=nil, vpcid=nil, subnetid=nil, lowercasetablenames=nil)
          @EnvId = envid
          @DbInstanceType = dbinstancetype
          @MysqlVersion = mysqlversion
          @VpcId = vpcid
          @SubnetId = subnetid
          @LowerCaseTableNames = lowercasetablenames
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @DbInstanceType = params['DbInstanceType']
          @MysqlVersion = params['MysqlVersion']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @LowerCaseTableNames = params['LowerCaseTableNames']
        end
      end

      # CreateMySQL返回参数结构体
      class CreateMySQLResponse < TencentCloud::Common::AbstractModel
        # @param Data: 开通结果
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.CreateMySQLResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateMySQLResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 开通Mysql 结果
      class CreateMySQLResult < TencentCloud::Common::AbstractModel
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

      # CreatePlatformEnv请求参数结构体
      class CreatePlatformEnvRequest < TencentCloud::Common::AbstractModel
        # @param Alias: <p>环境别名</p><p>入参限制：可选字符： 小写字母(a~z)、数字、减号(-) </p><ul><li>不能以 减号(-) 开头或结尾 </li><li>不能有连个连续的 减号(-) </li><li>长度不超过20位</li></ul>
        # @type Alias: String
        # @param PlatformId: <p>套餐池标识</p>
        # @type PlatformId: String
        # @param ReqKey: <p>幂等键</p>
        # @type ReqKey: String
        # @param PGConfig: <p>postgresql可选参数配置，不传默认发货1c2g标准pg</p>
        # @type PGConfig: :class:`Tencentcloud::Tcb.v20180608.models.PGConfig`

        attr_accessor :Alias, :PlatformId, :ReqKey, :PGConfig

        def initialize(_alias=nil, platformid=nil, reqkey=nil, pgconfig=nil)
          @Alias = _alias
          @PlatformId = platformid
          @ReqKey = reqkey
          @PGConfig = pgconfig
        end

        def deserialize(params)
          @Alias = params['Alias']
          @PlatformId = params['PlatformId']
          @ReqKey = params['ReqKey']
          unless params['PGConfig'].nil?
            @PGConfig = PGConfig.new
            @PGConfig.deserialize(params['PGConfig'])
          end
        end
      end

      # CreatePlatformEnv返回参数结构体
      class CreatePlatformEnvResponse < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EnvId, :RequestId

        def initialize(envid=nil, requestid=nil)
          @EnvId = envid
          @RequestId = requestid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @RequestId = params['RequestId']
        end
      end

      # CreatePlatformHTTPServiceRoute请求参数结构体
      class CreatePlatformHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param PlatformId: <p>平台id</p>
        # @type PlatformId: String
        # @param Domain: <p>域名路由信息</p>
        # @type Domain: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceDomainParam`

        attr_accessor :PlatformId, :Domain

        def initialize(platformid=nil, domain=nil)
          @PlatformId = platformid
          @Domain = domain
        end

        def deserialize(params)
          @PlatformId = params['PlatformId']
          unless params['Domain'].nil?
            @Domain = HTTPServiceDomainParam.new
            @Domain.deserialize(params['Domain'])
          end
        end
      end

      # CreatePlatformHTTPServiceRoute返回参数结构体
      class CreatePlatformHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
        # @param OwnershipVerification: <p>归属权校验不通过返回信息，根据校验信息配置dns或者文件验证，可通过VerifyHTTPServiceRoute接口验证归属权是否通过</p>
        # @type OwnershipVerification: :class:`Tencentcloud::Tcb.v20180608.models.OwnershipVerificationInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :OwnershipVerification, :RequestId

        def initialize(ownershipverification=nil, requestid=nil)
          @OwnershipVerification = ownershipverification
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['OwnershipVerification'].nil?
            @OwnershipVerification = OwnershipVerificationInfo.new
            @OwnershipVerification.deserialize(params['OwnershipVerification'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateStaticStore请求参数结构体
      class CreateStaticStoreRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param EnableUnion: 是否启用统一域名
        # @type EnableUnion: Boolean
        # @param ExternalStorage: 外部存储源。
        # @type ExternalStorage: :class:`Tencentcloud::Tcb.v20180608.models.ExternalStorage`

        attr_accessor :EnvId, :EnableUnion, :ExternalStorage

        def initialize(envid=nil, enableunion=nil, externalstorage=nil)
          @EnvId = envid
          @EnableUnion = enableunion
          @ExternalStorage = externalstorage
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @EnableUnion = params['EnableUnion']
          unless params['ExternalStorage'].nil?
            @ExternalStorage = ExternalStorage.new
            @ExternalStorage.deserialize(params['ExternalStorage'])
          end
        end
      end

      # CreateStaticStore返回参数结构体
      class CreateStaticStoreResponse < TencentCloud::Common::AbstractModel
        # @param Result: 创建静态资源结果(succ/fail)
        # @type Result: String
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

      # CreateTable请求参数结构体
      class CreateTableRequest < TencentCloud::Common::AbstractModel
        # @param TableName: 数据表名；长度不超过96个字符，可以为英文字母、数字、下划线(_)和短横线(-)的组合，且不能以下划线开头
        # @type TableName: String
        # @param Tag: FlexDB实例ID，如：tnt-nl7hjzasw
        # @type Tag: String
        # @param PermissionInfo: FlexDB数据库权限信息
        # @type PermissionInfo: :class:`Tencentcloud::Tcb.v20180608.models.PermissionInfo`
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param MongoConnector: MongoDB连接器配置
        # @type MongoConnector: :class:`Tencentcloud::Tcb.v20180608.models.MongoConnector`

        attr_accessor :TableName, :Tag, :PermissionInfo, :EnvId, :MongoConnector

        def initialize(tablename=nil, tag=nil, permissioninfo=nil, envid=nil, mongoconnector=nil)
          @TableName = tablename
          @Tag = tag
          @PermissionInfo = permissioninfo
          @EnvId = envid
          @MongoConnector = mongoconnector
        end

        def deserialize(params)
          @TableName = params['TableName']
          @Tag = params['Tag']
          unless params['PermissionInfo'].nil?
            @PermissionInfo = PermissionInfo.new
            @PermissionInfo.deserialize(params['PermissionInfo'])
          end
          @EnvId = params['EnvId']
          unless params['MongoConnector'].nil?
            @MongoConnector = MongoConnector.new
            @MongoConnector.deserialize(params['MongoConnector'])
          end
        end
      end

      # CreateTable返回参数结构体
      class CreateTableResponse < TencentCloud::Common::AbstractModel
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

      # CreateUser请求参数结构体
      class CreateUserRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境id
        # @type EnvId: String
        # @param Name: 用户名，用户名规则：1. 长度1-64字符 2. 只能包含大小写英文字母、数字和符号 . _ - 3. 只能以字母或数字开头 4. 不能重复
        # @type Name: String
        # @param Uid: 用户ID，最多64字符，如不传则系统自动生成
        # @type Uid: String
        # @param Type: 用户类型：internalUser-内部用户、externalUser-外部用户，默认internalUser（内部用户）
        # @type Type: String
        # @param Password: 密码，传入Uid时密码可不传。密码规则：1. 长度8-32字符（推荐12位以上） 2. 不能以特殊字符开头 3. 至少包含以下四项中的三项：小写字母a-z、大写字母A-Z、数字0-9、特殊字符()!@#$%^&*\|?><_-
        # @type Password: String
        # @param UserStatus: 用户状态：ACTIVE（激活）、BLOCKED（冻结），默认激活
        # @type UserStatus: String
        # @param NickName: 用户昵称，长度2-64字符
        # @type NickName: String
        # @param Phone: 手机号，不能重复
        # @type Phone: String
        # @param Email: 邮箱地址，不能重复
        # @type Email: String
        # @param AvatarUrl: 头像链接，可访问的公网URL
        # @type AvatarUrl: String
        # @param Description: 用户描述，最多200字符
        # @type Description: String

        attr_accessor :EnvId, :Name, :Uid, :Type, :Password, :UserStatus, :NickName, :Phone, :Email, :AvatarUrl, :Description

        def initialize(envid=nil, name=nil, uid=nil, type=nil, password=nil, userstatus=nil, nickname=nil, phone=nil, email=nil, avatarurl=nil, description=nil)
          @EnvId = envid
          @Name = name
          @Uid = uid
          @Type = type
          @Password = password
          @UserStatus = userstatus
          @NickName = nickname
          @Phone = phone
          @Email = email
          @AvatarUrl = avatarurl
          @Description = description
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Name = params['Name']
          @Uid = params['Uid']
          @Type = params['Type']
          @Password = params['Password']
          @UserStatus = params['UserStatus']
          @NickName = params['NickName']
          @Phone = params['Phone']
          @Email = params['Email']
          @AvatarUrl = params['AvatarUrl']
          @Description = params['Description']
        end
      end

      # 创建用户返回结果
      class CreateUserResp < TencentCloud::Common::AbstractModel
        # @param Uid: 用户ID
        # @type Uid: String

        attr_accessor :Uid

        def initialize(uid=nil)
          @Uid = uid
        end

        def deserialize(params)
          @Uid = params['Uid']
        end
      end

      # CreateUser返回参数结构体
      class CreateUserResponse < TencentCloud::Common::AbstractModel
        # @param Data: 结果返回
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.CreateUserResp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateUserResp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 资源监控曲线返回数据
      class CurveDataItem < TencentCloud::Common::AbstractModel
        # @param ResourceID: <p>资源id</p>
        # @type ResourceID: String
        # @param SubresourceID: <p>子资源id</p>
        # @type SubresourceID: String
        # @param Values: <p>监控曲线数值列表</p>
        # @type Values: Array
        # @param Time: <p>监控曲线对应的时间戳列表</p>
        # @type Time: Array

        attr_accessor :ResourceID, :SubresourceID, :Values, :Time

        def initialize(resourceid=nil, subresourceid=nil, values=nil, time=nil)
          @ResourceID = resourceid
          @SubresourceID = subresourceid
          @Values = values
          @Time = time
        end

        def deserialize(params)
          @ResourceID = params['ResourceID']
          @SubresourceID = params['SubresourceID']
          @Values = params['Values']
          @Time = params['Time']
        end
      end

      # 查询指定资源监控曲线的参数
      class CurveResource < TencentCloud::Common::AbstractModel
        # @param ResourceID: <p>资源id</p>
        # @type ResourceID: String
        # @param SubresourceID: <p>子资源id</p>
        # @type SubresourceID: String

        attr_accessor :ResourceID, :SubresourceID

        def initialize(resourceid=nil, subresourceid=nil)
          @ResourceID = resourceid
          @SubresourceID = subresourceid
        end

        def deserialize(params)
          @ResourceID = params['ResourceID']
          @SubresourceID = params['SubresourceID']
        end
      end

      # 自定义OAuth Provider
      class CustomAuthProvider < TencentCloud::Common::AbstractModel
        # @param Id: <p>Provider主键(UUID)</p>
        # @type Id: String
        # @param Identifier: <p>Provider标识(以custom:开头)</p>
        # @type Identifier: String
        # @param ProviderType: <p>身份源类型，创建后不可改。最大 256 字符。</p><p>枚举值：</p><ul><li>oauth2： oauth2类型</li><li>oidc： oidc类型</li><li>saml： saml类型</li><li>cas： cas类型</li></ul>
        # @type ProviderType: String
        # @param Name: <p>展示名</p>
        # @type Name: String
        # @param ClientId: <p>OAuth client id</p>
        # @type ClientId: String
        # @param AcceptableClientIds: <p>OIDC多audience。最多支持 100 个。</p>
        # @type AcceptableClientIds: Array
        # @param Scopes: <p>请求scope</p>
        # @type Scopes: Array
        # @param AttributeMapping: <p>用户属性映射规则。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;email&quot;:&quot;$.email&quot;}</p>
        # @type AttributeMapping: String
        # @param AuthorizationParams: <p>额外授权查询参数。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;prompt&quot;:&quot;consent&quot;}</p>
        # @type AuthorizationParams: String
        # @param Enabled: <p>启停开关</p>
        # @type Enabled: Boolean
        # @param EmailOptional: <p>允许不返回email</p>
        # @type EmailOptional: Boolean
        # @param Issuer: <p>OIDC Issuer(仅oidc)</p>
        # @type Issuer: String
        # @param DiscoveryUrl: <p>OIDC Discovery URL(仅oidc)</p>
        # @type DiscoveryUrl: String
        # @param SkipNonceCheck: <p>跳过nonce校验(仅oidc)</p>
        # @type SkipNonceCheck: Boolean
        # @param AuthorizationUrl: <p>授权端点(仅oauth2)</p>
        # @type AuthorizationUrl: String
        # @param TokenUrl: <p>Token端点(仅oauth2)</p>
        # @type TokenUrl: String
        # @param UserInfoUrl: <p>查询用户端点</p>
        # @type UserInfoUrl: String
        # @param JwksUri: <p>JWKS URI(仅oauth2)</p>
        # @type JwksUri: String
        # @param CreatedAt: <p>创建时间(RFC3339)(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间(RFC3339)(RFC3339, UTC+0, 格式 YYYY-MM-DDTHH:mm:ssZ)</p>
        # @type UpdatedAt: String
        # @param Saml: <p>SAML 协议的专属配置对象，即该身份源对接的 IdP 元数据与断言解析规则。仅当身份源类型为 SAML（ProviderType=saml）时返回；OAuth/OIDC、CAS 身份源的响应中不含该字段</p>
        # @type Saml: :class:`Tencentcloud::Tcb.v20180608.models.CustomSamlProvider`
        # @param NameAttribute: <p>可选，CAS 专属，ProviderType=cas 时生效。<br>CAS IdP serviceValidate 响应中用户名属性的取值键，即从认证成功报文里提取用户唯一标识的字段名。未配置时数据面按 “user”取值。支持点路径下钻嵌套结构，如 attributes.uid</p><p>默认值：user</p>
        # @type NameAttribute: String

        attr_accessor :Id, :Identifier, :ProviderType, :Name, :ClientId, :AcceptableClientIds, :Scopes, :AttributeMapping, :AuthorizationParams, :Enabled, :EmailOptional, :Issuer, :DiscoveryUrl, :SkipNonceCheck, :AuthorizationUrl, :TokenUrl, :UserInfoUrl, :JwksUri, :CreatedAt, :UpdatedAt, :Saml, :NameAttribute

        def initialize(id=nil, identifier=nil, providertype=nil, name=nil, clientid=nil, acceptableclientids=nil, scopes=nil, attributemapping=nil, authorizationparams=nil, enabled=nil, emailoptional=nil, issuer=nil, discoveryurl=nil, skipnoncecheck=nil, authorizationurl=nil, tokenurl=nil, userinfourl=nil, jwksuri=nil, createdat=nil, updatedat=nil, saml=nil, nameattribute=nil)
          @Id = id
          @Identifier = identifier
          @ProviderType = providertype
          @Name = name
          @ClientId = clientid
          @AcceptableClientIds = acceptableclientids
          @Scopes = scopes
          @AttributeMapping = attributemapping
          @AuthorizationParams = authorizationparams
          @Enabled = enabled
          @EmailOptional = emailoptional
          @Issuer = issuer
          @DiscoveryUrl = discoveryurl
          @SkipNonceCheck = skipnoncecheck
          @AuthorizationUrl = authorizationurl
          @TokenUrl = tokenurl
          @UserInfoUrl = userinfourl
          @JwksUri = jwksuri
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @Saml = saml
          @NameAttribute = nameattribute
        end

        def deserialize(params)
          @Id = params['Id']
          @Identifier = params['Identifier']
          @ProviderType = params['ProviderType']
          @Name = params['Name']
          @ClientId = params['ClientId']
          @AcceptableClientIds = params['AcceptableClientIds']
          @Scopes = params['Scopes']
          @AttributeMapping = params['AttributeMapping']
          @AuthorizationParams = params['AuthorizationParams']
          @Enabled = params['Enabled']
          @EmailOptional = params['EmailOptional']
          @Issuer = params['Issuer']
          @DiscoveryUrl = params['DiscoveryUrl']
          @SkipNonceCheck = params['SkipNonceCheck']
          @AuthorizationUrl = params['AuthorizationUrl']
          @TokenUrl = params['TokenUrl']
          @UserInfoUrl = params['UserInfoUrl']
          @JwksUri = params['JwksUri']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          unless params['Saml'].nil?
            @Saml = CustomSamlProvider.new
            @Saml.deserialize(params['Saml'])
          end
          @NameAttribute = params['NameAttribute']
        end
      end

      # 安全网关自定义日志配置
      class CustomLogConfig < TencentCloud::Common::AbstractModel
        # @param NeedReqBodyLog: 是否需要请求体
        # @type NeedReqBodyLog: Boolean
        # @param NeedReqHeaderLog: 是否需要请求头
        # @type NeedReqHeaderLog: Boolean
        # @param NeedRspBodyLog: 是否需要回包体
        # @type NeedRspBodyLog: Boolean
        # @param NeedRspHeaderLog: 是否需要回包头部信息
        # @type NeedRspHeaderLog: Boolean
        # @param LogSetId: cls set信息
        # @type LogSetId: String
        # @param LogTopicId: cls topicId
        # @type LogTopicId: String

        attr_accessor :NeedReqBodyLog, :NeedReqHeaderLog, :NeedRspBodyLog, :NeedRspHeaderLog, :LogSetId, :LogTopicId

        def initialize(needreqbodylog=nil, needreqheaderlog=nil, needrspbodylog=nil, needrspheaderlog=nil, logsetid=nil, logtopicid=nil)
          @NeedReqBodyLog = needreqbodylog
          @NeedReqHeaderLog = needreqheaderlog
          @NeedRspBodyLog = needrspbodylog
          @NeedRspHeaderLog = needrspheaderlog
          @LogSetId = logsetid
          @LogTopicId = logtopicid
        end

        def deserialize(params)
          @NeedReqBodyLog = params['NeedReqBodyLog']
          @NeedReqHeaderLog = params['NeedReqHeaderLog']
          @NeedRspBodyLog = params['NeedRspBodyLog']
          @NeedRspHeaderLog = params['NeedRspHeaderLog']
          @LogSetId = params['LogSetId']
          @LogTopicId = params['LogTopicId']
        end
      end

      # 自定义saml身份源配置
      class CustomSamlProvider < TencentCloud::Common::AbstractModel
        # @param AttributeMapping: <p>IdP 断言里的属性 → 本地用户元数据的映射规则。<br>注意：未配置时，返回里没有这个键——此时登录后用户拿不到任何属性，只有 NameID 作为标识（通常表现为没有邮箱/姓名）。</p>
        # @type AttributeMapping: String
        # @param EntityId: <p>从 IdP 元数据里解析出的 entityID，是 IdP 在全球唯一的身份标识，SP 用它校验收到的断言确实来自该 IdP（签发者校验），也用于标识元数据归属。<br>注意：修改 metadata 时 EntityID 必须和已注册的一致，否则会校验不通过报错。</p>
        # @type EntityId: String
        # @param MetadataXml: <p>IdP 的 SAML 元数据 XML 落库内容，里面包含 SSO 跳转地址（SingleSignOnService）、绑定方式（HTTP-POST/HTTP-Redirect）、签名证书（X509Certificate）等，是每次登录发断言验证的实际依据。</p><p>场景与注意：<br>用 MetadataUrl 创建时，服务端会拉取并存成 MetadataXml，所以返回里两个都有值；<br>只传 XML 不传 URL 的场景有过期风险：IdP 证书过期前必须人工重新上传 XML，否则登录会失败。</p>
        # @type MetadataXml: String
        # @param NameIdFormat: <p>SP 发 AuthnRequest 时要求的 NameIDPolicy.Format，决定 IdP 用什么形式返回用户主体标识。<br>示例值：<br>不传，运行时按 SP 默认的 persistent 处理；<br>urn:oasis:names:tc:SAML:1.1:nameid-format:emailAddress — 主体即邮箱（会被转小写并回填 email）；<br>urn:oasis:names:tc:SAML:2.0:nameid-format:persistent — 稳定不透明 ID（如 UUID）；<br>urn:oasis:names:tc:SAML:2.0:nameid-format:transient — 每次都变（不要用于生产，无法识别用户）；<br>urn:oasis:names:tc:SAML:1.1:nameid-format:unspecified — 由 IdP 决定；</p>
        # @type NameIdFormat: String
        # @param MetadataUrl: <p>IdP 元数据的 HTTPS 来源地址，是「自维护」选项。<br>场景与优势：登录时（ACS 阶段）若判定元数据已陈旧（IsSAMLMetadataStale），服务端会自动重新拉取并更新 MetadataXml——IdP 轮换证书时无需人工介入。</p>
        # @type MetadataUrl: String

        attr_accessor :AttributeMapping, :EntityId, :MetadataXml, :NameIdFormat, :MetadataUrl

        def initialize(attributemapping=nil, entityid=nil, metadataxml=nil, nameidformat=nil, metadataurl=nil)
          @AttributeMapping = attributemapping
          @EntityId = entityid
          @MetadataXml = metadataxml
          @NameIdFormat = nameidformat
          @MetadataUrl = metadataurl
        end

        def deserialize(params)
          @AttributeMapping = params['AttributeMapping']
          @EntityId = params['EntityId']
          @MetadataXml = params['MetadataXml']
          @NameIdFormat = params['NameIdFormat']
          @MetadataUrl = params['MetadataUrl']
        end
      end

      # 每日用量详情结构
      class DailyUsageList < TencentCloud::Common::AbstractModel
        # @param Credits: <p>资源点用量</p>
        # @type Credits: Integer
        # @param Date: <p>资源点用量日期</p><p>参数格式：YYYY-MM-DD</p>
        # @type Date: String
        # @param UsageValue: <p>原始资源用量</p>
        # @type UsageValue: Integer

        attr_accessor :Credits, :Date, :UsageValue

        def initialize(credits=nil, date=nil, usagevalue=nil)
          @Credits = credits
          @Date = date
          @UsageValue = usagevalue
        end

        def deserialize(params)
          @Credits = params['Credits']
          @Date = params['Date']
          @UsageValue = params['UsageValue']
        end
      end

      # 数据库资源信息
      class DatabasesInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>数据库唯一标识</p>
        # @type InstanceId: String
        # @param Status: <p>状态。包含以下取值：</p><li>INITIALIZING：资源初始化中</li><li>RUNNING：运行中，可正常使用的状态</li><li>UNUSABLE：禁用，不可用</li><li>OVERDUE：资源过期</li>
        # @type Status: String
        # @param Region: <p>所属地域。<br>当前支持ap-shanghai</p>
        # @type Region: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String

        attr_accessor :InstanceId, :Status, :Region, :UpdateTime

        def initialize(instanceid=nil, status=nil, region=nil, updatetime=nil)
          @InstanceId = instanceid
          @Status = status
          @Region = region
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Status = params['Status']
          @Region = params['Region']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 数据库连接器实例信息
      class DbInstance < TencentCloud::Common::AbstractModel
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param InstanceId: MySQL 连接器实例 ID；`"default"` 或为空表示使用 TCB 环境的默认连接器
        # @type InstanceId: String
        # @param Schema: 数据库名；为空时使用连接器配置的默认数据库名
        # @type Schema: String

        attr_accessor :EnvId, :InstanceId, :Schema

        def initialize(envid=nil, instanceid=nil, schema=nil)
          @EnvId = envid
          @InstanceId = instanceid
          @Schema = schema
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @InstanceId = params['InstanceId']
          @Schema = params['Schema']
        end
      end

      # 同[DeadLetterConfig](https://document.capi.woa.com/document/product/583/17244#DeadLetterConfig)
      class DeadLetterConfig < TencentCloud::Common::AbstractModel
        # @param Type: <p>类型（如 cos、cmq）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Name: <p>资源名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param FilterType: <p>过滤类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FilterType: String

        attr_accessor :Type, :Name, :FilterType

        def initialize(type=nil, name=nil, filtertype=nil)
          @Type = type
          @Name = name
          @FilterType = filtertype
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @FilterType = params['FilterType']
        end
      end

      # DeleteAIModel请求参数结构体
      class DeleteAIModelRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param GroupNames: <p>分组名列表</p>
        # @type GroupNames: Array

        attr_accessor :EnvId, :GroupNames

        def initialize(envid=nil, groupnames=nil)
          @EnvId = envid
          @GroupNames = groupnames
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @GroupNames = params['GroupNames']
        end
      end

      # DeleteAIModel返回参数结构体
      class DeleteAIModelResponse < TencentCloud::Common::AbstractModel
        # @param Count: <p>成功删除数量</p>
        # @type Count: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Count, :RequestId

        def initialize(count=nil, requestid=nil)
          @Count = count
          @RequestId = requestid
        end

        def deserialize(params)
          @Count = params['Count']
          @RequestId = params['RequestId']
        end
      end

      # DeleteApiKey请求参数结构体
      class DeleteApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境 ID，用于标识该密钥归属的云开发环境，不同环境之间的数据相互隔离
        # @type EnvId: String
        # @param KeyId: 密钥的唯一标识符，用于精确定位指定的 API 密钥。可通过查询密钥列表接口获取
        # @type KeyId: String

        attr_accessor :EnvId, :KeyId

        def initialize(envid=nil, keyid=nil)
          @EnvId = envid
          @KeyId = keyid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @KeyId = params['KeyId']
        end
      end

      # DeleteApiKey返回参数结构体
      class DeleteApiKeyResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAuthDomain请求参数结构体
      class DeleteAuthDomainRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 开发者的环境ID
        # @type EnvId: String
        # @param DomainIds: 域名ID列表，支持批量传递
        # @type DomainIds: Array

        attr_accessor :EnvId, :DomainIds

        def initialize(envid=nil, domainids=nil)
          @EnvId = envid
          @DomainIds = domainids
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @DomainIds = params['DomainIds']
        end
      end

      # DeleteAuthDomain返回参数结构体
      class DeleteAuthDomainResponse < TencentCloud::Common::AbstractModel
        # @param Deleted: 删除的域名个数
        # @type Deleted: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Deleted, :RequestId

        def initialize(deleted=nil, requestid=nil)
          @Deleted = deleted
          @RequestId = requestid
        end

        def deserialize(params)
          @Deleted = params['Deleted']
          @RequestId = params['RequestId']
        end
      end

      # DeleteAuthUser请求参数结构体
      class DeleteAuthUserRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Id: <p>单个用户UUID(与Ids二选一)</p>
        # @type Id: String
        # @param Ids: <p>批量用户UUID(与Id二选一)。最多支持 100 个。</p>
        # @type Ids: Array
        # @param ShouldSoftDelete: <p>是否软删除(保留用户行，清凭证)</p>
        # @type ShouldSoftDelete: Boolean

        attr_accessor :EnvId, :Id, :Ids, :ShouldSoftDelete

        def initialize(envid=nil, id=nil, ids=nil, shouldsoftdelete=nil)
          @EnvId = envid
          @Id = id
          @Ids = ids
          @ShouldSoftDelete = shouldsoftdelete
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Id = params['Id']
          @Ids = params['Ids']
          @ShouldSoftDelete = params['ShouldSoftDelete']
        end
      end

      # DeleteAuthUser返回参数结构体
      class DeleteAuthUserResponse < TencentCloud::Common::AbstractModel
        # @param SuccessCount: <p>成功删除数</p>
        # @type SuccessCount: Integer
        # @param FailedCount: <p>失败数</p>
        # @type FailedCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SuccessCount, :FailedCount, :RequestId

        def initialize(successcount=nil, failedcount=nil, requestid=nil)
          @SuccessCount = successcount
          @FailedCount = failedcount
          @RequestId = requestid
        end

        def deserialize(params)
          @SuccessCount = params['SuccessCount']
          @FailedCount = params['FailedCount']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCloudApp请求参数结构体
      class DeleteCloudAppRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param DeployType: 部署类型
        # @type DeployType: String
        # @param ServiceName: 服务名
        # @type ServiceName: String

        attr_accessor :EnvId, :DeployType, :ServiceName

        def initialize(envid=nil, deploytype=nil, servicename=nil)
          @EnvId = envid
          @DeployType = deploytype
          @ServiceName = servicename
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @DeployType = params['DeployType']
          @ServiceName = params['ServiceName']
        end
      end

      # DeleteCloudApp返回参数结构体
      class DeleteCloudAppResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否删除成功
        # @type Result: Boolean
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

      # DeleteCloudAppVersion请求参数结构体
      class DeleteCloudAppVersionRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param DeployType: 部署类型
        # @type DeployType: String
        # @param ServiceName: 服务名
        # @type ServiceName: String
        # @param VersionName: 版本名
        # @type VersionName: String

        attr_accessor :EnvId, :DeployType, :ServiceName, :VersionName

        def initialize(envid=nil, deploytype=nil, servicename=nil, versionname=nil)
          @EnvId = envid
          @DeployType = deploytype
          @ServiceName = servicename
          @VersionName = versionname
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @DeployType = params['DeployType']
          @ServiceName = params['ServiceName']
          @VersionName = params['VersionName']
        end
      end

      # DeleteCloudAppVersion返回参数结构体
      class DeleteCloudAppVersionResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否删除成功
        # @type Result: Boolean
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

      # DeleteCustomAuthProvider请求参数结构体
      class DeleteCustomAuthProviderRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Identifier: <p>Provider标识(custom:开头)。最大 128 字符。</p>
        # @type Identifier: String
        # @param Type: <p>身份源类型。SAML / CAS 删除时必须带 Type, 否则会按照其他类型删除，导致删除失败报错。</p><p>枚举值：</p><ul><li>oauth2： 删除oauth类型的身份源</li><li>oidc： 删除oidc类型的身份源</li><li>cas： 删除cas类型的身份源</li><li>saml： 删除saml类型的身份源</li></ul><p>默认值：oauth2</p>
        # @type Type: String

        attr_accessor :EnvId, :Identifier, :Type

        def initialize(envid=nil, identifier=nil, type=nil)
          @EnvId = envid
          @Identifier = identifier
          @Type = type
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Identifier = params['Identifier']
          @Type = params['Type']
        end
      end

      # DeleteCustomAuthProvider返回参数结构体
      class DeleteCustomAuthProviderResponse < TencentCloud::Common::AbstractModel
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

      # DeleteFunction请求参数结构体
      class DeleteFunctionRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境 ID。可通过 DescribeEnvs 接口获取。</p>
        # @type EnvId: String
        # @param FunctionName: <p>函数名称。最大 60 字符，以字母开头，支持字母、数字、下划线和连字符。可通过 ListFunctions 或 GetFunction 获取。</p>
        # @type FunctionName: String
        # @param Qualifier: <p>函数版本。取值：$LATEST（最新版本）。不填默认 $LATEST。当前仅支持 $LATEST。</p>
        # @type Qualifier: String

        attr_accessor :EnvId, :FunctionName, :Qualifier

        def initialize(envid=nil, functionname=nil, qualifier=nil)
          @EnvId = envid
          @FunctionName = functionname
          @Qualifier = qualifier
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @FunctionName = params['FunctionName']
          @Qualifier = params['Qualifier']
        end
      end

      # DeleteFunction返回参数结构体
      class DeleteFunctionResponse < TencentCloud::Common::AbstractModel
        # @param FunctionId: <p>函数 ID，仅 CBF 云函数返回</p>
        # @type FunctionId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FunctionId, :RequestId

        def initialize(functionid=nil, requestid=nil)
          @FunctionId = functionid
          @RequestId = requestid
        end

        def deserialize(params)
          @FunctionId = params['FunctionId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteHTTPServiceRoute请求参数结构体
      class DeleteHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Domain: 域名
        # @type Domain: String
        # @param Paths: 路径列表。为空则表示删除此域名和所有路由
        # @type Paths: Array

        attr_accessor :EnvId, :Domain, :Paths

        def initialize(envid=nil, domain=nil, paths=nil)
          @EnvId = envid
          @Domain = domain
          @Paths = paths
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Domain = params['Domain']
          @Paths = params['Paths']
        end
      end

      # DeleteHTTPServiceRoute返回参数结构体
      class DeleteHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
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

      # DeletePlatformHTTPServiceRoute请求参数结构体
      class DeletePlatformHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param PlatformId: <p>平台id</p>
        # @type PlatformId: String
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param Paths: <p>路径列表。为空则表示删除此域名和所有路由</p>
        # @type Paths: Array

        attr_accessor :PlatformId, :Domain, :Paths

        def initialize(platformid=nil, domain=nil, paths=nil)
          @PlatformId = platformid
          @Domain = domain
          @Paths = paths
        end

        def deserialize(params)
          @PlatformId = params['PlatformId']
          @Domain = params['Domain']
          @Paths = params['Paths']
        end
      end

      # DeletePlatformHTTPServiceRoute返回参数结构体
      class DeletePlatformHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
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

      # DeleteProvider请求参数结构体
      class DeleteProviderRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Id: 认证源ID，比如：github, 格式必须为：2-32位小写英文字符串或数字
        # @type Id: String

        attr_accessor :EnvId, :Id

        def initialize(envid=nil, id=nil)
          @EnvId = envid
          @Id = id
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Id = params['Id']
        end
      end

      # DeleteProvider返回参数结构体
      class DeleteProviderResponse < TencentCloud::Common::AbstractModel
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

      # DeleteTable请求参数结构体
      class DeleteTableRequest < TencentCloud::Common::AbstractModel
        # @param TableName: 待删除的表名
        # @type TableName: String
        # @param Tag: FlexDB实例ID
        # @type Tag: String
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param MongoConnector: MongoDB连接器配置
        # @type MongoConnector: :class:`Tencentcloud::Tcb.v20180608.models.MongoConnector`

        attr_accessor :TableName, :Tag, :EnvId, :MongoConnector

        def initialize(tablename=nil, tag=nil, envid=nil, mongoconnector=nil)
          @TableName = tablename
          @Tag = tag
          @EnvId = envid
          @MongoConnector = mongoconnector
        end

        def deserialize(params)
          @TableName = params['TableName']
          @Tag = params['Tag']
          @EnvId = params['EnvId']
          unless params['MongoConnector'].nil?
            @MongoConnector = MongoConnector.new
            @MongoConnector.deserialize(params['MongoConnector'])
          end
        end
      end

      # DeleteTable返回参数结构体
      class DeleteTableResponse < TencentCloud::Common::AbstractModel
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
        # @param EnvId: 环境id
        # @type EnvId: String
        # @param Uids: tcb用户id列表, 一次最多支持删除100个
        # @type Uids: Array

        attr_accessor :EnvId, :Uids

        def initialize(envid=nil, uids=nil)
          @EnvId = envid
          @Uids = uids
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Uids = params['Uids']
        end
      end

      # 删除tcb用户返回值
      class DeleteUsersResp < TencentCloud::Common::AbstractModel
        # @param SuccessCount: 成功个数
        # @type SuccessCount: Integer
        # @param FailedCount: 失败个数
        # @type FailedCount: Integer

        attr_accessor :SuccessCount, :FailedCount

        def initialize(successcount=nil, failedcount=nil)
          @SuccessCount = successcount
          @FailedCount = failedcount
        end

        def deserialize(params)
          @SuccessCount = params['SuccessCount']
          @FailedCount = params['FailedCount']
        end
      end

      # DeleteUsers返回参数结构体
      class DeleteUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: 删除用户结果
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.DeleteUsersResp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteUsersResp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAIModels请求参数结构体
      class DescribeAIModelsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境id
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeAIModels返回参数结构体
      class DescribeAIModelsResponse < TencentCloud::Common::AbstractModel
        # @param AIModels: 模型列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AIModels: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AIModels, :RequestId

        def initialize(aimodels=nil, requestid=nil)
          @AIModels = aimodels
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AIModels'].nil?
            @AIModels = []
            params['AIModels'].each do |i|
              aimodelgroup_tmp = AIModelGroup.new
              aimodelgroup_tmp.deserialize(i)
              @AIModels << aimodelgroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiKeyList请求参数结构体
      class DescribeApiKeyListRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境 ID，用于标识该密钥归属的云开发环境，不同环境之间的数据相互隔离
        # @type EnvId: String
        # @param PageNumber: 分页查询的页码，从 1 开始。与 PageSize 配合使用，不传则默认返回第 1 页
        # @type PageNumber: Integer
        # @param PageSize: 分页查询每页返回的记录条数。与 PageNumber 配合使用，不传则使用系统默认值
        # @type PageSize: Integer
        # @param KeyType: 密钥类型过滤条件。可选值：api_key（服务端调用使用的 API 密钥，具有完整权限）、publish_key（客户端使用的公开密钥，权限受限）密钥类型过滤条件。不传默认值为api_key
        # @type KeyType: String

        attr_accessor :EnvId, :PageNumber, :PageSize, :KeyType

        def initialize(envid=nil, pagenumber=nil, pagesize=nil, keytype=nil)
          @EnvId = envid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @KeyType = keytype
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @KeyType = params['KeyType']
        end
      end

      # DescribeApiKeyList返回参数结构体
      class DescribeApiKeyListResponse < TencentCloud::Common::AbstractModel
        # @param Data: API Key列表
        # @type Data: Array
        # @param Total: 总数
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
              apikeytoken_tmp = ApiKeyToken.new
              apikeytoken_tmp.deserialize(i)
              @Data << apikeytoken_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuthConfig请求参数结构体
      class DescribeAuthConfigRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeAuthConfig返回参数结构体
      class DescribeAuthConfigResponse < TencentCloud::Common::AbstractModel
        # @param Config: <p>认证配置对象;敏感字段回读为<strong>**</strong>。字段详见 AuthConfig 数据结构。</p>
        # @type Config: :class:`Tencentcloud::Tcb.v20180608.models.AuthConfig`
        # @param Version: <p>当前配置版本号(用于乐观锁)</p>
        # @type Version: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Config, :Version, :RequestId

        def initialize(config=nil, version=nil, requestid=nil)
          @Config = config
          @Version = version
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Config'].nil?
            @Config = AuthConfig.new
            @Config.deserialize(params['Config'])
          end
          @Version = params['Version']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuthDomains请求参数结构体
      class DescribeAuthDomainsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeAuthDomains返回参数结构体
      class DescribeAuthDomainsResponse < TencentCloud::Common::AbstractModel
        # @param Domains: 安全域名列表
        # @type Domains: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Domains, :RequestId

        def initialize(domains=nil, requestid=nil)
          @Domains = domains
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Domains'].nil?
            @Domains = []
            params['Domains'].each do |i|
              authdomain_tmp = AuthDomain.new
              authdomain_tmp.deserialize(i)
              @Domains << authdomain_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuthUser请求参数结构体
      class DescribeAuthUserRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Id: <p>用户UUID</p>
        # @type Id: String

        attr_accessor :EnvId, :Id

        def initialize(envid=nil, id=nil)
          @EnvId = envid
          @Id = id
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Id = params['Id']
        end
      end

      # DescribeAuthUser返回参数结构体
      class DescribeAuthUserResponse < TencentCloud::Common::AbstractModel
        # @param User: <p>用户对象</p>
        # @type User: :class:`Tencentcloud::Tcb.v20180608.models.AuthUser`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :User, :RequestId

        def initialize(user=nil, requestid=nil)
          @User = user
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['User'].nil?
            @User = AuthUser.new
            @User.deserialize(params['User'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuthUsers请求参数结构体
      class DescribeAuthUsersRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param PageNumber: <p>页码，从 1 开始。不传默认为 1，最小值为 1。</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页条数。不传默认为 50，取值范围 1~1000。</p>
        # @type PageSize: Integer
        # @param Filter: <p>模糊匹配串，命中邮箱(email LIKE '%Filter%')或用户资料中的全名(user_metadata.full_name ILIKE '%Filter%')。不传则不过滤。</p>
        # @type Filter: String

        attr_accessor :EnvId, :PageNumber, :PageSize, :Filter

        def initialize(envid=nil, pagenumber=nil, pagesize=nil, filter=nil)
          @EnvId = envid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Filter = filter
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Filter = params['Filter']
        end
      end

      # DescribeAuthUsers返回参数结构体
      class DescribeAuthUsersResponse < TencentCloud::Common::AbstractModel
        # @param UserSet: <p>用户列表</p>
        # @type UserSet: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UserSet, :TotalCount, :RequestId

        def initialize(userset=nil, totalcount=nil, requestid=nil)
          @UserSet = userset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['UserSet'].nil?
            @UserSet = []
            params['UserSet'].each do |i|
              authuser_tmp = AuthUser.new
              authuser_tmp.deserialize(i)
              @UserSet << authuser_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBaasPackageList请求参数结构体
      class DescribeBaasPackageListRequest < TencentCloud::Common::AbstractModel
        # @param PackageName: tcb产品套餐ID，不填拉取全量package信息。
        # @type PackageName: String
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Source: 套餐归属方，填写后只返回对应的套餐 包含miniapp与qcloud两种 默认为miniapp
        # @type Source: String
        # @param EnvChannel: 套餐归属环境渠道
        # @type EnvChannel: String
        # @param TargetAction: 拉取套餐用途：
        # 1）new 新购
        # 2）modify变配
        # 3）renew续费
        # @type TargetAction: String
        # @param GroupName: 预留字段，同一商品会对应多个类型套餐，对指标有不同侧重。
        # 计算型calculation
        # 流量型flux
        # 容量型capactiy
        # @type GroupName: String
        # @param PackageTypeList: 类型分组过滤。默认为["default"]
        # @type PackageTypeList: Array
        # @param PaymentChannel: 付费渠道，与回包billTags中的计费参数相关，不填返回默认值。
        # @type PaymentChannel: String

        attr_accessor :PackageName, :EnvId, :Source, :EnvChannel, :TargetAction, :GroupName, :PackageTypeList, :PaymentChannel

        def initialize(packagename=nil, envid=nil, source=nil, envchannel=nil, targetaction=nil, groupname=nil, packagetypelist=nil, paymentchannel=nil)
          @PackageName = packagename
          @EnvId = envid
          @Source = source
          @EnvChannel = envchannel
          @TargetAction = targetaction
          @GroupName = groupname
          @PackageTypeList = packagetypelist
          @PaymentChannel = paymentchannel
        end

        def deserialize(params)
          @PackageName = params['PackageName']
          @EnvId = params['EnvId']
          @Source = params['Source']
          @EnvChannel = params['EnvChannel']
          @TargetAction = params['TargetAction']
          @GroupName = params['GroupName']
          @PackageTypeList = params['PackageTypeList']
          @PaymentChannel = params['PaymentChannel']
        end
      end

      # DescribeBaasPackageList返回参数结构体
      class DescribeBaasPackageListResponse < TencentCloud::Common::AbstractModel
        # @param PackageList: 套餐列表
        # @type PackageList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PackageList, :RequestId

        def initialize(packagelist=nil, requestid=nil)
          @PackageList = packagelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PackageList'].nil?
            @PackageList = []
            params['PackageList'].each do |i|
              baaspackageinfo_tmp = BaasPackageInfo.new
              baaspackageinfo_tmp.deserialize(i)
              @PackageList << baaspackageinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBillingInfo请求参数结构体
      class DescribeBillingInfoRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param EnvIds: <p>环境列表，当环境列表不为空时，查询的环境以该参数为准</p>
        # @type EnvIds: Array
        # @param Limit: <p>每页条数（用于拉取列表时分页）</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移</p>
        # @type Offset: Integer

        attr_accessor :EnvId, :EnvIds, :Limit, :Offset

        def initialize(envid=nil, envids=nil, limit=nil, offset=nil)
          @EnvId = envid
          @EnvIds = envids
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @EnvIds = params['EnvIds']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeBillingInfo返回参数结构体
      class DescribeBillingInfoResponse < TencentCloud::Common::AbstractModel
        # @param EnvBillingInfoList: <p>环境计费信息列表</p>
        # @type EnvBillingInfoList: Array
        # @param Total: <p>总个数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EnvBillingInfoList, :Total, :RequestId

        def initialize(envbillinginfolist=nil, total=nil, requestid=nil)
          @EnvBillingInfoList = envbillinginfolist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EnvBillingInfoList'].nil?
            @EnvBillingInfoList = []
            params['EnvBillingInfoList'].each do |i|
              envbillinginfoitem_tmp = EnvBillingInfoItem.new
              envbillinginfoitem_tmp.deserialize(i)
              @EnvBillingInfoList << envbillinginfoitem_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClient请求参数结构体
      class DescribeClientRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Id: 客户端的唯一标识符（Client ID），在 OAuth/OIDC 授权流程中作为 client_id 参数使用，创建后不可修改，一般使用环境id
        # @type Id: String

        attr_accessor :EnvId, :Id

        def initialize(envid=nil, id=nil)
          @EnvId = envid
          @Id = id
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Id = params['Id']
        end
      end

      # DescribeClient返回参数结构体
      class DescribeClientResponse < TencentCloud::Common::AbstractModel
        # @param Id: 客户端的唯一标识符（Client ID），在 OAuth/OIDC 授权流程中作为 client_id 参数使用。创建时仅可传入环境 ID 或留空：传入环境 ID 时将直接使用该值作为客户端 ID（一个环境仅允许一个）；留空时由系统自动生成与环境 ID 关联的唯一 ID。创建后不可修改。
        # @type Id: String
        # @param CreatedAt: 客户端的创建时间，格式遵循 ISO 8601 标准（如：2024-01-01T00:00:00Z），由系统自动生成，不可手动修改。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedAt: String
        # @param UpdatedAt: 客户端信息的最后修改时间，格式遵循 ISO 8601 标准（如：2024-01-01T00:00:00Z），每次更新应用配置时由系统自动更新。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdatedAt: String
        # @param RefreshTokenExpiresIn: Refresh Token 的有效期，单位为秒。超过该时间后 Refresh Token 将失效，用户需重新登录。取值范围：最小 1800 秒（30 分钟），最大 2592000 秒（30 天），超出上限将自动截断为 30 天。若不设置则默认为 30 天。当该值小于等于 7200 秒时，系统会自动将 AccessTokenExpiresIn 调整为 RefreshTokenExpiresIn - 660 秒。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RefreshTokenExpiresIn: Integer
        # @param AccessTokenExpiresIn: Access Token 的有效期，单位为秒。超过该时间后 Access Token 将失效，需通过 Refresh Token 换取新的 Access Token。若不设置则默认为 7200 秒（2 小时）。设置值小于 1800 秒时将被忽略，使用系统默认值。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessTokenExpiresIn: Integer
        # @param MaxDevice: 单个用户在该客户端下允许同时登录的最大会话数量。取值范围：-1 至 50。-1 表示不限制设备数量；0 或不填默认按 User-Agent 区分设备（相同 User-Agent 共享一个会话，不同 User-Agent 各独立一个会话）；1 表示单设备登录，新登录将踢出旧会话；大于 1 时按真实设备 ID 限制，超出限制后最早登录的会话将被自动踢出。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxDevice: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :CreatedAt, :UpdatedAt, :RefreshTokenExpiresIn, :AccessTokenExpiresIn, :MaxDevice, :RequestId

        def initialize(id=nil, createdat=nil, updatedat=nil, refreshtokenexpiresin=nil, accesstokenexpiresin=nil, maxdevice=nil, requestid=nil)
          @Id = id
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @RefreshTokenExpiresIn = refreshtokenexpiresin
          @AccessTokenExpiresIn = accesstokenexpiresin
          @MaxDevice = maxdevice
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          @RefreshTokenExpiresIn = params['RefreshTokenExpiresIn']
          @AccessTokenExpiresIn = params['AccessTokenExpiresIn']
          @MaxDevice = params['MaxDevice']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudAppCosInfo请求参数结构体
      class DescribeCloudAppCosInfoRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境id
        # @type EnvId: String
        # @param ServiceName: 服务名
        # @type ServiceName: String
        # @param DeployType: 部署类型
        # @type DeployType: String
        # @param UnixTimestamp: 时间戳
        # @type UnixTimestamp: String
        # @param Suffix: 文件后缀
        # @type Suffix: String
        # @param NeedDownload: 是否需要下载
        # @type NeedDownload: Boolean

        attr_accessor :EnvId, :ServiceName, :DeployType, :UnixTimestamp, :Suffix, :NeedDownload

        def initialize(envid=nil, servicename=nil, deploytype=nil, unixtimestamp=nil, suffix=nil, needdownload=nil)
          @EnvId = envid
          @ServiceName = servicename
          @DeployType = deploytype
          @UnixTimestamp = unixtimestamp
          @Suffix = suffix
          @NeedDownload = needdownload
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ServiceName = params['ServiceName']
          @DeployType = params['DeployType']
          @UnixTimestamp = params['UnixTimestamp']
          @Suffix = params['Suffix']
          @NeedDownload = params['NeedDownload']
        end
      end

      # DescribeCloudAppCosInfo返回参数结构体
      class DescribeCloudAppCosInfoResponse < TencentCloud::Common::AbstractModel
        # @param UploadUrl: 上传url
        # @type UploadUrl: String
        # @param UploadHeaders: 上传header
        # @type UploadHeaders: Array
        # @param DownloadUrl: 下载链接
        # @type DownloadUrl: String
        # @param DownloadHeaders: 下载Httpheader
        # @type DownloadHeaders: Array
        # @param UnixTimestamp: 时间戳
        # @type UnixTimestamp: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UploadUrl, :UploadHeaders, :DownloadUrl, :DownloadHeaders, :UnixTimestamp, :RequestId

        def initialize(uploadurl=nil, uploadheaders=nil, downloadurl=nil, downloadheaders=nil, unixtimestamp=nil, requestid=nil)
          @UploadUrl = uploadurl
          @UploadHeaders = uploadheaders
          @DownloadUrl = downloadurl
          @DownloadHeaders = downloadheaders
          @UnixTimestamp = unixtimestamp
          @RequestId = requestid
        end

        def deserialize(params)
          @UploadUrl = params['UploadUrl']
          unless params['UploadHeaders'].nil?
            @UploadHeaders = []
            params['UploadHeaders'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @UploadHeaders << kvpair_tmp
            end
          end
          @DownloadUrl = params['DownloadUrl']
          unless params['DownloadHeaders'].nil?
            @DownloadHeaders = []
            params['DownloadHeaders'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @DownloadHeaders << kvpair_tmp
            end
          end
          @UnixTimestamp = params['UnixTimestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudAppInfo请求参数结构体
      class DescribeCloudAppInfoRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeCloudAppInfo返回参数结构体
      class DescribeCloudAppInfoResponse < TencentCloud::Common::AbstractModel
        # @param ServiceName: <p>服务名称</p>
        # @type ServiceName: String
        # @param Framework: <p>框架名称</p>
        # @type Framework: String
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param AppPath: <p>构建路径</p>
        # @type AppPath: String
        # @param CreateTime: <p>服务创建时间</p>
        # @type CreateTime: String
        # @param LatestVersionName: <p>最新版本名</p>
        # @type LatestVersionName: String
        # @param LatestStatus: <p>最新版本状态</p>
        # @type LatestStatus: String
        # @param LatestBuildTime: <p>最新版本构建时间</p>
        # @type LatestBuildTime: String
        # @param DeployType: <p>部署类型</p>
        # @type DeployType: String
        # @param BuildConfig: <p>构建配置</p>
        # @type BuildConfig: String
        # @param CurrentVersion: <p>当前服务流量版本</p>
        # @type CurrentVersion: String
        # @param PreviewDomain: <p>版本关联默认域名</p>
        # @type PreviewDomain: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ServiceName, :Framework, :Domain, :AppPath, :CreateTime, :LatestVersionName, :LatestStatus, :LatestBuildTime, :DeployType, :BuildConfig, :CurrentVersion, :PreviewDomain, :RequestId

        def initialize(servicename=nil, framework=nil, domain=nil, apppath=nil, createtime=nil, latestversionname=nil, lateststatus=nil, latestbuildtime=nil, deploytype=nil, buildconfig=nil, currentversion=nil, previewdomain=nil, requestid=nil)
          @ServiceName = servicename
          @Framework = framework
          @Domain = domain
          @AppPath = apppath
          @CreateTime = createtime
          @LatestVersionName = latestversionname
          @LatestStatus = lateststatus
          @LatestBuildTime = latestbuildtime
          @DeployType = deploytype
          @BuildConfig = buildconfig
          @CurrentVersion = currentversion
          @PreviewDomain = previewdomain
          @RequestId = requestid
        end

        def deserialize(params)
          @ServiceName = params['ServiceName']
          @Framework = params['Framework']
          @Domain = params['Domain']
          @AppPath = params['AppPath']
          @CreateTime = params['CreateTime']
          @LatestVersionName = params['LatestVersionName']
          @LatestStatus = params['LatestStatus']
          @LatestBuildTime = params['LatestBuildTime']
          @DeployType = params['DeployType']
          @BuildConfig = params['BuildConfig']
          @CurrentVersion = params['CurrentVersion']
          @PreviewDomain = params['PreviewDomain']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudAppList请求参数结构体
      class DescribeCloudAppListRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param DeployType: <p>部署类型</p>
        # @type DeployType: String
        # @param SearchKey: <p>搜索关键字</p>
        # @type SearchKey: String
        # @param PageSize: <p>页大小</p>
        # @type PageSize: Integer
        # @param PageNo: <p>页号</p>
        # @type PageNo: Integer
        # @param Filter: <p>服务过滤</p>
        # @type Filter: :class:`Tencentcloud::Tcb.v20180608.models.CloudAppFilter`

        attr_accessor :EnvId, :DeployType, :SearchKey, :PageSize, :PageNo, :Filter

        def initialize(envid=nil, deploytype=nil, searchkey=nil, pagesize=nil, pageno=nil, filter=nil)
          @EnvId = envid
          @DeployType = deploytype
          @SearchKey = searchkey
          @PageSize = pagesize
          @PageNo = pageno
          @Filter = filter
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @DeployType = params['DeployType']
          @SearchKey = params['SearchKey']
          @PageSize = params['PageSize']
          @PageNo = params['PageNo']
          unless params['Filter'].nil?
            @Filter = CloudAppFilter.new
            @Filter.deserialize(params['Filter'])
          end
        end
      end

      # DescribeCloudAppList返回参数结构体
      class DescribeCloudAppListResponse < TencentCloud::Common::AbstractModel
        # @param ServiceList: <p>服务列表</p>
        # @type ServiceList: Array
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ServiceList, :Total, :RequestId

        def initialize(servicelist=nil, total=nil, requestid=nil)
          @ServiceList = servicelist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ServiceList'].nil?
            @ServiceList = []
            params['ServiceList'].each do |i|
              cloudappserviceitem_tmp = CloudAppServiceItem.new
              cloudappserviceitem_tmp.deserialize(i)
              @ServiceList << cloudappserviceitem_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudAppVersionList请求参数结构体
      class DescribeCloudAppVersionListRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param DeployType: <p>部署类型</p>
        # @type DeployType: String
        # @param ServiceName: <p>服务名</p>
        # @type ServiceName: String
        # @param PageSize: <p>页大小</p>
        # @type PageSize: Integer
        # @param PageNo: <p>页号</p>
        # @type PageNo: Integer

        attr_accessor :EnvId, :DeployType, :ServiceName, :PageSize, :PageNo

        def initialize(envid=nil, deploytype=nil, servicename=nil, pagesize=nil, pageno=nil)
          @EnvId = envid
          @DeployType = deploytype
          @ServiceName = servicename
          @PageSize = pagesize
          @PageNo = pageno
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @DeployType = params['DeployType']
          @ServiceName = params['ServiceName']
          @PageSize = params['PageSize']
          @PageNo = params['PageNo']
        end
      end

      # DescribeCloudAppVersionList返回参数结构体
      class DescribeCloudAppVersionListResponse < TencentCloud::Common::AbstractModel
        # @param VersionList: <p>版本列表</p>
        # @type VersionList: Array
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VersionList, :Total, :RequestId

        def initialize(versionlist=nil, total=nil, requestid=nil)
          @VersionList = versionlist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['VersionList'].nil?
            @VersionList = []
            params['VersionList'].each do |i|
              cloudappversionitem_tmp = CloudAppVersionItem.new
              cloudappversionitem_tmp.deserialize(i)
              @VersionList << cloudappversionitem_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudAppVersion请求参数结构体
      class DescribeCloudAppVersionRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param ServiceName: <p>服务名</p>
        # @type ServiceName: String
        # @param DeployType: <p>部署类型</p>
        # @type DeployType: String
        # @param VersionName: <p>版本名</p>
        # @type VersionName: String
        # @param BuildId: <p>构建id</p>
        # @type BuildId: String

        attr_accessor :EnvId, :ServiceName, :DeployType, :VersionName, :BuildId

        def initialize(envid=nil, servicename=nil, deploytype=nil, versionname=nil, buildid=nil)
          @EnvId = envid
          @ServiceName = servicename
          @DeployType = deploytype
          @VersionName = versionname
          @BuildId = buildid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ServiceName = params['ServiceName']
          @DeployType = params['DeployType']
          @VersionName = params['VersionName']
          @BuildId = params['BuildId']
        end
      end

      # DescribeCloudAppVersion返回参数结构体
      class DescribeCloudAppVersionResponse < TencentCloud::Common::AbstractModel
        # @param BuildType: <p>构建类型</p>
        # @type BuildType: String
        # @param BuildId: <p>构建Id</p>
        # @type BuildId: String
        # @param Status: <p>构建状态</p>
        # @type Status: String
        # @param Framework: <p>框架</p>
        # @type Framework: String
        # @param StaticConfig: <p>静态托管配置信息</p>
        # @type StaticConfig: :class:`Tencentcloud::Tcb.v20180608.models.StaticConfig`
        # @param BuildTime: <p>构建时间</p>
        # @type BuildTime: String
        # @param Steps: <p>[]BuildStepStatus 的 JSON 序列化</p>
        # @type Steps: Array
        # @param Snapshot: <p>服务版本快照</p>
        # @type Snapshot: String
        # @param TrafficPercent: <p>服务版本流量比例</p>
        # @type TrafficPercent: Integer
        # @param VersionDomain: <p>服务版本域名</p>
        # @type VersionDomain: String
        # @param Resources: <p>服务管理资源列表</p>
        # @type Resources: Array
        # @param Artifacts: <p>[]ArtifactInfo 的 JSON 序列化</p>
        # @type Artifacts: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BuildType, :BuildId, :Status, :Framework, :StaticConfig, :BuildTime, :Steps, :Snapshot, :TrafficPercent, :VersionDomain, :Resources, :Artifacts, :RequestId

        def initialize(buildtype=nil, buildid=nil, status=nil, framework=nil, staticconfig=nil, buildtime=nil, steps=nil, snapshot=nil, trafficpercent=nil, versiondomain=nil, resources=nil, artifacts=nil, requestid=nil)
          @BuildType = buildtype
          @BuildId = buildid
          @Status = status
          @Framework = framework
          @StaticConfig = staticconfig
          @BuildTime = buildtime
          @Steps = steps
          @Snapshot = snapshot
          @TrafficPercent = trafficpercent
          @VersionDomain = versiondomain
          @Resources = resources
          @Artifacts = artifacts
          @RequestId = requestid
        end

        def deserialize(params)
          @BuildType = params['BuildType']
          @BuildId = params['BuildId']
          @Status = params['Status']
          @Framework = params['Framework']
          unless params['StaticConfig'].nil?
            @StaticConfig = StaticConfig.new
            @StaticConfig.deserialize(params['StaticConfig'])
          end
          @BuildTime = params['BuildTime']
          unless params['Steps'].nil?
            @Steps = []
            params['Steps'].each do |i|
              buildstepstatus_tmp = BuildStepStatus.new
              buildstepstatus_tmp.deserialize(i)
              @Steps << buildstepstatus_tmp
            end
          end
          @Snapshot = params['Snapshot']
          @TrafficPercent = params['TrafficPercent']
          @VersionDomain = params['VersionDomain']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              cloudappresourceitem_tmp = CloudAppResourceItem.new
              cloudappresourceitem_tmp.deserialize(i)
              @Resources << cloudappresourceitem_tmp
            end
          end
          unless params['Artifacts'].nil?
            @Artifacts = []
            params['Artifacts'].each do |i|
              buildartifactinfo_tmp = BuildArtifactInfo.new
              buildartifactinfo_tmp.deserialize(i)
              @Artifacts << buildartifactinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudBaseBuildService请求参数结构体
      class DescribeCloudBaseBuildServiceRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境id
        # @type EnvId: String
        # @param ServiceName: 服务名
        # @type ServiceName: String
        # @param CIBusiness: build类型,枚举值有: cloudbaserun, framework-ci
        # @type CIBusiness: String
        # @param ServiceVersion: 服务版本
        # @type ServiceVersion: String
        # @param Suffix: 文件后缀
        # @type Suffix: String

        attr_accessor :EnvId, :ServiceName, :CIBusiness, :ServiceVersion, :Suffix

        def initialize(envid=nil, servicename=nil, cibusiness=nil, serviceversion=nil, suffix=nil)
          @EnvId = envid
          @ServiceName = servicename
          @CIBusiness = cibusiness
          @ServiceVersion = serviceversion
          @Suffix = suffix
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ServiceName = params['ServiceName']
          @CIBusiness = params['CIBusiness']
          @ServiceVersion = params['ServiceVersion']
          @Suffix = params['Suffix']
        end
      end

      # DescribeCloudBaseBuildService返回参数结构体
      class DescribeCloudBaseBuildServiceResponse < TencentCloud::Common::AbstractModel
        # @param UploadUrl: 上传url
        # @type UploadUrl: String
        # @param UploadHeaders: 上传header
        # @type UploadHeaders: Array
        # @param PackageName: 包名
        # @type PackageName: String
        # @param PackageVersion: 包版本
        # @type PackageVersion: String
        # @param DownloadUrl: 下载链接
        # @type DownloadUrl: String
        # @param DownloadHeaders: 下载Httpheader
        # @type DownloadHeaders: Array
        # @param OutDate: 下载链接是否过期
        # @type OutDate: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :UploadUrl, :UploadHeaders, :PackageName, :PackageVersion, :DownloadUrl, :DownloadHeaders, :OutDate, :RequestId

        def initialize(uploadurl=nil, uploadheaders=nil, packagename=nil, packageversion=nil, downloadurl=nil, downloadheaders=nil, outdate=nil, requestid=nil)
          @UploadUrl = uploadurl
          @UploadHeaders = uploadheaders
          @PackageName = packagename
          @PackageVersion = packageversion
          @DownloadUrl = downloadurl
          @DownloadHeaders = downloadheaders
          @OutDate = outdate
          @RequestId = requestid
        end

        def deserialize(params)
          @UploadUrl = params['UploadUrl']
          unless params['UploadHeaders'].nil?
            @UploadHeaders = []
            params['UploadHeaders'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @UploadHeaders << kvpair_tmp
            end
          end
          @PackageName = params['PackageName']
          @PackageVersion = params['PackageVersion']
          @DownloadUrl = params['DownloadUrl']
          unless params['DownloadHeaders'].nil?
            @DownloadHeaders = []
            params['DownloadHeaders'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @DownloadHeaders << kvpair_tmp
            end
          end
          @OutDate = params['OutDate']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudBaseRunBuildLog请求参数结构体
      class DescribeCloudBaseRunBuildLogRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param ServiceName: 服务名称
        # @type ServiceName: String
        # @param ServiceVersion: 版本名称
        # @type ServiceVersion: String
        # @param BuildId: 构建ID
        # @type BuildId: Integer
        # @param Start: 偏移记录
        # @type Start: Integer

        attr_accessor :EnvId, :ServiceName, :ServiceVersion, :BuildId, :Start

        def initialize(envid=nil, servicename=nil, serviceversion=nil, buildid=nil, start=nil)
          @EnvId = envid
          @ServiceName = servicename
          @ServiceVersion = serviceversion
          @BuildId = buildid
          @Start = start
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ServiceName = params['ServiceName']
          @ServiceVersion = params['ServiceVersion']
          @BuildId = params['BuildId']
          @Start = params['Start']
        end
      end

      # DescribeCloudBaseRunBuildLog返回参数结构体
      class DescribeCloudBaseRunBuildLogResponse < TencentCloud::Common::AbstractModel
        # @param Log: 日志
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Log: :class:`Tencentcloud::Tcb.v20180608.models.CloudBaseRunBuildLog`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Log, :RequestId

        def initialize(log=nil, requestid=nil)
          @Log = log
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Log'].nil?
            @Log = CloudBaseRunBuildLog.new
            @Log.deserialize(params['Log'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudBaseRunServerVersion请求参数结构体
      class DescribeCloudBaseRunServerVersionRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param ServerName: 服务名称
        # @type ServerName: String
        # @param VersionName: 版本名称
        # @type VersionName: String

        attr_accessor :EnvId, :ServerName, :VersionName

        def initialize(envid=nil, servername=nil, versionname=nil)
          @EnvId = envid
          @ServerName = servername
          @VersionName = versionname
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ServerName = params['ServerName']
          @VersionName = params['VersionName']
        end
      end

      # DescribeCloudBaseRunServerVersion返回参数结构体
      class DescribeCloudBaseRunServerVersionResponse < TencentCloud::Common::AbstractModel
        # @param VersionName: 版本名称
        # @type VersionName: String
        # @param Remark: 备注
        # @type Remark: String
        # @param DockerfilePath: Dockerfile的路径
        # @type DockerfilePath: String
        # @param BuildDir: DockerBuild的目录
        # @type BuildDir: String
        # @param Cpu: 请使用CPUSize
        # @type Cpu: Float
        # @param Mem: 请使用MemSize
        # @type Mem: Float
        # @param MinNum: 副本最小值
        # @type MinNum: Integer
        # @param MaxNum: 副本最大值
        # @type MaxNum: Integer
        # @param PolicyType: 策略类型
        # @type PolicyType: String
        # @param PolicyThreshold: 策略阈值
        # @type PolicyThreshold: Float
        # @param EnvParams: 环境变量
        # @type EnvParams: String
        # @param CreatedTime: 创建时间
        # @type CreatedTime: String
        # @param UpdatedTime: 更新时间
        # @type UpdatedTime: String
        # @param VersionIP: 版本的IP
        # @type VersionIP: String
        # @param VersionPort: 版本的端口号
        # @type VersionPort: Integer
        # @param Status: 版本状态
        # @type Status: String
        # @param PackageName: 代码包的名字
        # @type PackageName: String
        # @param PackageVersion: 代码版本的名字
        # @type PackageVersion: String
        # @param UploadType: 枚举（package/repository/image)
        # @type UploadType: String
        # @param RepoType: Repo的类型(gitlab/github/coding)
        # @type RepoType: String
        # @param Repo: 地址
        # @type Repo: String
        # @param Branch: 分支
        # @type Branch: String
        # @param ServerName: 服务名字
        # @type ServerName: String
        # @param IsPublic: 是否对于外网开放
        # @type IsPublic: Boolean
        # @param VpcId: vpc id
        # @type VpcId: String
        # @param SubnetIds: 子网实例id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetIds: Array
        # @param CustomLogs: 日志采集路径
        # @type CustomLogs: String
        # @param ContainerPort: 监听端口
        # @type ContainerPort: Integer
        # @param InitialDelaySeconds: 延迟多长时间开始健康检查（单位s）
        # @type InitialDelaySeconds: Integer
        # @param ImageUrl: 镜像地址
        # @type ImageUrl: String
        # @param CpuSize: CPU 大小
        # @type CpuSize: Float
        # @param MemSize: MEM 大小
        # @type MemSize: Float
        # @param HasDockerfile: 是否有Dockerfile：0-default has, 1-has, 2-has not
        # @type HasDockerfile: Integer
        # @param BaseImage: 基础镜像
        # @type BaseImage: String
        # @param EntryPoint: 容器启动入口命令
        # @type EntryPoint: String
        # @param RepoLanguage: 仓库语言
        # @type RepoLanguage: String
        # @param PolicyDetail: 自动扩缩容策略组
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PolicyDetail: Array
        # @param TkeClusterInfo: Tke集群信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TkeClusterInfo: :class:`Tencentcloud::Tcb.v20180608.models.TkeClusterInfo`
        # @param TkeWorkloadType: 版本工作负载类型；deployment/deamonset
        # @type TkeWorkloadType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VersionName, :Remark, :DockerfilePath, :BuildDir, :Cpu, :Mem, :MinNum, :MaxNum, :PolicyType, :PolicyThreshold, :EnvParams, :CreatedTime, :UpdatedTime, :VersionIP, :VersionPort, :Status, :PackageName, :PackageVersion, :UploadType, :RepoType, :Repo, :Branch, :ServerName, :IsPublic, :VpcId, :SubnetIds, :CustomLogs, :ContainerPort, :InitialDelaySeconds, :ImageUrl, :CpuSize, :MemSize, :HasDockerfile, :BaseImage, :EntryPoint, :RepoLanguage, :PolicyDetail, :TkeClusterInfo, :TkeWorkloadType, :RequestId

        def initialize(versionname=nil, remark=nil, dockerfilepath=nil, builddir=nil, cpu=nil, mem=nil, minnum=nil, maxnum=nil, policytype=nil, policythreshold=nil, envparams=nil, createdtime=nil, updatedtime=nil, versionip=nil, versionport=nil, status=nil, packagename=nil, packageversion=nil, uploadtype=nil, repotype=nil, repo=nil, branch=nil, servername=nil, ispublic=nil, vpcid=nil, subnetids=nil, customlogs=nil, containerport=nil, initialdelayseconds=nil, imageurl=nil, cpusize=nil, memsize=nil, hasdockerfile=nil, baseimage=nil, entrypoint=nil, repolanguage=nil, policydetail=nil, tkeclusterinfo=nil, tkeworkloadtype=nil, requestid=nil)
          @VersionName = versionname
          @Remark = remark
          @DockerfilePath = dockerfilepath
          @BuildDir = builddir
          @Cpu = cpu
          @Mem = mem
          @MinNum = minnum
          @MaxNum = maxnum
          @PolicyType = policytype
          @PolicyThreshold = policythreshold
          @EnvParams = envparams
          @CreatedTime = createdtime
          @UpdatedTime = updatedtime
          @VersionIP = versionip
          @VersionPort = versionport
          @Status = status
          @PackageName = packagename
          @PackageVersion = packageversion
          @UploadType = uploadtype
          @RepoType = repotype
          @Repo = repo
          @Branch = branch
          @ServerName = servername
          @IsPublic = ispublic
          @VpcId = vpcid
          @SubnetIds = subnetids
          @CustomLogs = customlogs
          @ContainerPort = containerport
          @InitialDelaySeconds = initialdelayseconds
          @ImageUrl = imageurl
          @CpuSize = cpusize
          @MemSize = memsize
          @HasDockerfile = hasdockerfile
          @BaseImage = baseimage
          @EntryPoint = entrypoint
          @RepoLanguage = repolanguage
          @PolicyDetail = policydetail
          @TkeClusterInfo = tkeclusterinfo
          @TkeWorkloadType = tkeworkloadtype
          @RequestId = requestid
        end

        def deserialize(params)
          @VersionName = params['VersionName']
          @Remark = params['Remark']
          @DockerfilePath = params['DockerfilePath']
          @BuildDir = params['BuildDir']
          @Cpu = params['Cpu']
          @Mem = params['Mem']
          @MinNum = params['MinNum']
          @MaxNum = params['MaxNum']
          @PolicyType = params['PolicyType']
          @PolicyThreshold = params['PolicyThreshold']
          @EnvParams = params['EnvParams']
          @CreatedTime = params['CreatedTime']
          @UpdatedTime = params['UpdatedTime']
          @VersionIP = params['VersionIP']
          @VersionPort = params['VersionPort']
          @Status = params['Status']
          @PackageName = params['PackageName']
          @PackageVersion = params['PackageVersion']
          @UploadType = params['UploadType']
          @RepoType = params['RepoType']
          @Repo = params['Repo']
          @Branch = params['Branch']
          @ServerName = params['ServerName']
          @IsPublic = params['IsPublic']
          @VpcId = params['VpcId']
          @SubnetIds = params['SubnetIds']
          @CustomLogs = params['CustomLogs']
          @ContainerPort = params['ContainerPort']
          @InitialDelaySeconds = params['InitialDelaySeconds']
          @ImageUrl = params['ImageUrl']
          @CpuSize = params['CpuSize']
          @MemSize = params['MemSize']
          @HasDockerfile = params['HasDockerfile']
          @BaseImage = params['BaseImage']
          @EntryPoint = params['EntryPoint']
          @RepoLanguage = params['RepoLanguage']
          unless params['PolicyDetail'].nil?
            @PolicyDetail = []
            params['PolicyDetail'].each do |i|
              hpapolicy_tmp = HpaPolicy.new
              hpapolicy_tmp.deserialize(i)
              @PolicyDetail << hpapolicy_tmp
            end
          end
          unless params['TkeClusterInfo'].nil?
            @TkeClusterInfo = TkeClusterInfo.new
            @TkeClusterInfo.deserialize(params['TkeClusterInfo'])
          end
          @TkeWorkloadType = params['TkeWorkloadType']
          @RequestId = params['RequestId']
        end
      end

      # 查询开通Mysql结果
      class DescribeCreateMySQLResult < TencentCloud::Common::AbstractModel
        # @param Status: 状态 notexist | init | doing | success | fail
        # @type Status: String
        # @param FailReason: 失败原因
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailReason: String
        # @param FreezeStatus: 是否已被冻结（只在 Status=success时有效）
        # @type FreezeStatus: Boolean

        attr_accessor :Status, :FailReason, :FreezeStatus

        def initialize(status=nil, failreason=nil, freezestatus=nil)
          @Status = status
          @FailReason = failreason
          @FreezeStatus = freezestatus
        end

        def deserialize(params)
          @Status = params['Status']
          @FailReason = params['FailReason']
          @FreezeStatus = params['FreezeStatus']
        end
      end

      # DescribeCreateMySQLResult请求参数结构体
      class DescribeCreateMySQLResultRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param TaskId: OpenMysql 返回任务 Id
        # @type TaskId: String

        attr_accessor :EnvId, :TaskId

        def initialize(envid=nil, taskid=nil)
          @EnvId = envid
          @TaskId = taskid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @TaskId = params['TaskId']
        end
      end

      # DescribeCreateMySQLResult返回参数结构体
      class DescribeCreateMySQLResultResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询开通结果
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.DescribeCreateMySQLResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeCreateMySQLResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCreditsUsageDetail请求参数结构体
      class DescribeCreditsUsageDetailRequest < TencentCloud::Common::AbstractModel
        # @param StartDate: <p>开始日期</p>
        # @type StartDate: String
        # @param EndDate: <p>结束日期</p>
        # @type EndDate: String
        # @param NeedUsageDetails: <p>是否需要每日用量明细</p>
        # @type NeedUsageDetails: Boolean
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Modules: <p>模块列表</p><p>枚举值：</p><ul><li>FLEXDB： 文档数据库</li><li>TDSQL： MYSQL数据库</li><li>SCF： 云函数</li><li>AI： 大模型</li><li>EKS： 云托管</li><li>COS： 云存储</li><li>HOSTING： 静态托管</li><li>Auth： 用户权限</li><li>APIInvocation： API调用</li><li>HTTPInvocation： HTTP调用</li><li>VM： 主机</li><li>Workflow： 工作流</li><li>Other： 其他</li><li>PostgreSQL： PostgreSQL</li><li>Token： Token</li><li>TCB_CI： TCB构建</li><li>StableIP： 固定IP</li><li>CBF： 云函数2.0</li></ul><p>若不传递该参数，默认返回所有可能存在的模块</p>
        # @type Modules: Array

        attr_accessor :StartDate, :EndDate, :NeedUsageDetails, :EnvId, :Modules

        def initialize(startdate=nil, enddate=nil, needusagedetails=nil, envid=nil, modules=nil)
          @StartDate = startdate
          @EndDate = enddate
          @NeedUsageDetails = needusagedetails
          @EnvId = envid
          @Modules = modules
        end

        def deserialize(params)
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @NeedUsageDetails = params['NeedUsageDetails']
          @EnvId = params['EnvId']
          @Modules = params['Modules']
        end
      end

      # DescribeCreditsUsageDetail返回参数结构体
      class DescribeCreditsUsageDetailResponse < TencentCloud::Common::AbstractModel
        # @param Usages: <p>用量数据</p>
        # @type Usages: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Usages, :RequestId

        def initialize(usages=nil, requestid=nil)
          @Usages = usages
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Usages'].nil?
            @Usages = []
            params['Usages'].each do |i|
              envpkgcreditsusage_tmp = EnvPkgCreditsUsage.new
              envpkgcreditsusage_tmp.deserialize(i)
              @Usages << envpkgcreditsusage_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCreditsUsage请求参数结构体
      class DescribeCreditsUsageRequest < TencentCloud::Common::AbstractModel
        # @param StartDate: <p>开始日期</p>
        # @type StartDate: String
        # @param EndDate: <p>结束日期</p>
        # @type EndDate: String
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String

        attr_accessor :StartDate, :EndDate, :EnvId

        def initialize(startdate=nil, enddate=nil, envid=nil)
          @StartDate = startdate
          @EndDate = enddate
          @EnvId = envid
        end

        def deserialize(params)
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @EnvId = params['EnvId']
        end
      end

      # DescribeCreditsUsage返回参数结构体
      class DescribeCreditsUsageResponse < TencentCloud::Common::AbstractModel
        # @param DeductValue: <p>资源点套餐内用量</p>
        # @type DeductValue: Float
        # @param PackageDeductValue: <p>资源点资源包用量</p>
        # @type PackageDeductValue: Float
        # @param ReportValue: <p>资源点按量用量</p>
        # @type ReportValue: Float
        # @param HistoryDeducted: <p>历史周期资源点用量</p>
        # @type HistoryDeducted: Float
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeductValue, :PackageDeductValue, :ReportValue, :HistoryDeducted, :RequestId

        def initialize(deductvalue=nil, packagedeductvalue=nil, reportvalue=nil, historydeducted=nil, requestid=nil)
          @DeductValue = deductvalue
          @PackageDeductValue = packagedeductvalue
          @ReportValue = reportvalue
          @HistoryDeducted = historydeducted
          @RequestId = requestid
        end

        def deserialize(params)
          @DeductValue = params['DeductValue']
          @PackageDeductValue = params['PackageDeductValue']
          @ReportValue = params['ReportValue']
          @HistoryDeducted = params['HistoryDeducted']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCurveData请求参数结构体
      class DescribeCurveDataRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param MetricName: <h4>文档型数据库相关指标</h4><li> DbRead: 数据库读请求数 </li><li> DbWrite: 数据库写请求数 </li><li> DbCostTime10ms: 数据库耗时在10ms-50ms请求数 </li><li> DbCostTime50ms: 数据库耗时在50ms-100ms请求数 </li><li> DbCostTime100ms: 数据库耗时在100ms以上请求数 </li><li> DbSizepkg: 数据库容量，单位MB </li><h4>SQL型数据库相关指标</h4><li> MysqlStorageUsage: 关系型数据库容量，单位MB </li><li> MysqlCCU: CCU </li><li> MysqlCpuUsageRate:CPU利用率 </li><li> MysqlDbConnections:数据库连接数 </li><li> MysqlMemoryUse: 内存使用量，单位MB </li><li> MysqlSlowQueries:慢查询数 </li><li> MysqlTps: 提交数 </li><li> MysqlQps: QPS </li><h4>云函数相关指标</h4><li> FunctionCU: 资源用量</li><li> FunctionInvocation: 调用次数 </li><li> FunctionFlux: 外网出流量, 单位千字节(KB) </li><li> FunctionThrottle: 受限次数 </li><li> FunctionConcurrentExecutions: 并发执行个数</li><li> FunctionTimeout: 函数执行超时次数</li><li> FunctionGBs: 资源用量, 单位Mb*Ms </li><li> FunctionError: 云错误次数 </li><li> FunctionDuration: 运行时间, 单位毫秒 </li><li> FunctionConcurrencyMemoryMB: 并发执行内存量 </li><li>FunctionMemOverFlow：内存超限次数</li><li> FunctionIdleProvisioned: 预置并发闲置量 </li><li> FunctionProvisionedConcurrency: 预置并发个数 </li><h4>云托管相关指标</h4><li>TkeRspTimeService ： 响应时间，单位毫秒</li><li>TkeCpuUsedService ： CPU使用量</li><li>TkeMemUsedService ： 内存使用量</li><li>TkeQPSService ： QPS</li><li>TkePodNumService ： 实例个数</li><li>TkeHttpServiceNatPkg ： 外网出流量，单位byte</li><li>TkeCUUsedService ： 内存使用量(CU单位)</li><li>TkeInvokeNumService ： 调用量</li><li>TkeHttpErrorService ： 错误响应（404、500等）</li><h4>静态网站托管相关指标</h4><li>StaticFsFluxPkg：流量，单位byte</li><li>StaticFsSizePkg：存储容量，单位MB</li><h4>身份认证相关指标</h4><li>AuthInvocationNumPkg：调用次数</li><h4>API调用相关指标</h4><li>GwCloudDevelopmentSecureCallsInvocation：云开发API调用次数</li><li>GwWXInvocation：小程序API调用次数</li><h4>HTTP网关相关指标</h4><li>GwCloudDevelopmentStandardCallsInvocation：HTTP调用次数</li><h4>大模型相关指标</h4><li>AIPromptTokenNumPkg：输入Token</li><li>AICompletionTokenNumPkg：输出Token</li><li>AITotalTokenNumPkg：总Token</li><h4>知识库相关指标</h4><li>KnowledgeBaseCapacity：容量，单位bytes</li><h4>用户登录相关指标</h4><li>DayActiveLoginAnonymousUser：匿名用户登录日活</li><li>DayActiveLoginAllUser ： 全部用户登录日活</li><li>DayActiveLoginExternalUser ： 外部用户登录日活</li><li>DayActiveLoginInternalUser ： 内部用户登录日活</li><h4>环境QPS相关指标</h4><li>EnvQPSAll：环境总QPS</li><h4>数据库连接器相关指标</h4><li> MongoConnectorRead: 数据库连接器读请求数 </li><li> MongoConnectorWrite: 数据库连接器写请求数 </li><li> MongoConnectorCostTime10ms: 数据库连接器耗时在10ms-50ms请求数 </li><li> MongoConnectorCostTime50ms: 数据库连接器耗时在50ms-100ms请求数 </li><li> MongoConnectorCostTime100ms: 数据库连接器耗时在100ms以上请求数 </li><li> MongoConnectorInvokeNum: 数据库连接器调用次数</li><h4>PostgreSQL相关指标</h4><li>PostgreSQLCpu：CPU使用率，单位%</li><li>PostgreSQLMemory：内存使用量，独享单位MB，共享单位字节</li><li>PostgreSQLStorageCurve：存储使用量，独享单位GB，共享单位字节</li><li>PostgreSQLConnections：总连接数</li><li>PostgreSQLActiveConns：活跃连接数</li><li>PostgreSQLIdleConns：空闲连接数</li><li>PostgreSQLMemoryRate：内存使用率，单位%，仅独享</li><li>PostgreSQLStorageRate：存储使用率，单位%，仅独享</li><li>PostgreSQLQps：QPS，单位次/秒，仅独享</li><li>PostgreSQLTps：TPS，单位次/秒，仅独享</li><li>PostgreSQLReadWriteCalls：读写次数，仅独享</li><li>PostgreSQLReadCalls：读次数，仅独享</li><li>PostgreSQLWriteCalls：写次数，仅独享</li><li>PostgreSQLSqlRuntimeAvg：SQL平均执行耗时，单位毫秒，仅独享</li><li>PostgreSQLSqlRuntimeMax：SQL最大执行耗时，单位毫秒，仅独享</li><li>PostgreSQLSqlRuntimeMin：SQL最小执行耗时，单位毫秒，仅独享</li><li>PostgreSQLSlowQueryCnt：慢查询数，仅独享</li><li>PostgreSQLLongQuery：长查询数，仅独享</li><li>PostgreSQLLongXact：长事务数，仅独享</li><li>PostgreSQLLongWaiting：长等待数，仅独享</li><li>PostgreSQLDeadlocks：死锁数，仅独享</li><h4>实时推送相关指标</h4><li> RealtimeConnectionsCluster: 并发客户端数 </li><li> RealtimeChannelJoins: 频道加入次数 </li><li> RealtimeBroadcastEvents: 广播事件数 </li><li> RealtimePresenceEvents: Presence 事件数 </li><li> RealtimeDbEvents: 数据库变更（Postgres Changes）事件数 </li><li> RealtimePayloadSizeP50: 消息负载大小 P50，单位byte </li><li> RealtimeDbBroadcastLagP50: 数据库变更广播延迟 P50，单位ms </li><li> RealtimeReadRlsP50: 私有频道订阅 RLS 鉴权耗时 P50，单位ms </li><li> RealtimeWriteRlsP50: 私有频道发布 RLS 鉴权耗时 P50，单位ms</li><h4>构建 CPU 相关指标</h4><li>CiCpuCoreHoursEnv:流水线构建 CPU 用量，单位核·时</li><li>CiCpuCoreHoursCloudbaseRun: 云托管构建 CPU 用量，单位核·时</li><li>CiCpuCoreHoursStaticHosting: 静态托管构建 CPU 用量，单位核·时</li><li>CiCpuCoreHoursCustom: 多资源流水线构建 CPU 用量，单位核·时</li>
        # @type MetricName: String
        # @param StartTime: <p>开始时间，如2018-08-24 10:50:00, 开始时间需要早于结束时间至少五分钟(原因是因为目前统计粒度最小是5分钟)</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间，如2018-08-24 10:50:00, 结束时间需要晚于开始时间至少五分钟(原因是因为目前统计粒度最小是5分钟)</p>
        # @type EndTime: String
        # @param ResourceID: <p>资源ID, 目前仅对文档型数据库、云函数、云托管、数据库连接器相关的指标有意义。<br>如果想查询某个具体云函数/具体数据库集合的指标，则需传入对应的云函数名称/集合名称；如果只想查询整个namespace的指标, 则留空或不传。<br>云托管相关指标的查询，必须传入云托管服务名称。<br>数据库连接器相关指标的查询，必须传入数据库连接器实例id</p>
        # @type ResourceID: String
        # @param WxAppId: <p>微信AppId，微信必传</p>
        # @type WxAppId: String
        # @param SubresourceID: <p>子资源信息。<br>查询云托管相关指标的具体版本的监控数据，需传入。</p>
        # @type SubresourceID: String
        # @param ThirdResource: <p>网关路由</p>
        # @type ThirdResource: String
        # @param Period: <p>统计周期(单位秒)，非必传，传入时仅支持传入300，3600，86400。不传采用默认以下默认规则：当时间区间为1天内, 统计周期为300；当时间区间选择为1天以上, 15天以下, 统计周期为3600； 当时间区间选择为15天以上, 180天以下, 统计周期为86400。<br>如果传入period，需遵循以下规则。EndTime-StartTime的时间范围不超过1 天，Period可以取300或3600；EndTime-StartTime的时间范围满足超过1天且不超过3 天，Period可以取300或3600或86400；EndTime-StartTime的时间范围超过3天时，Period可以取3600或86400。</p>
        # @type Period: Integer
        # @param Resources: <p>批量查询监控数据的资源id列表，支持的指标如下：</p><h4>云函数相关指标</h4><li> FunctionCU: 资源用量</li><li> FunctionInvocation: 调用次数 </li><li> FunctionFlux: 外网出流量, 单位千字节(KB) </li><li> FunctionThrottle: 受限次数 </li><li> FunctionConcurrentExecutions: 并发执行个数</li><li> FunctionTimeout: 函数执行超时次数</li><li> FunctionGBs: 资源用量, 单位Mb*Ms </li><li> FunctionError: 云错误次数 </li><li> FunctionDuration: 运行时间, 单位毫秒 </li><li> FunctionConcurrencyMemoryMB: 并发执行内存量 </li><li>FunctionMemOverFlow：内存超限次数</li><li> FunctionIdleProvisioned: 预置并发闲置量 </li><li> FunctionProvisionedConcurrency: 预置并发个数 </li><h4>文档型数据库相关指标</h4><li> DbRead: 数据库读请求数 </li><li> DbWrite: 数据库写请求数 </li><li> DbCostTime10ms: 数据库耗时在10ms-50ms请求数 </li><li> DbCostTime50ms: 数据库耗时在50ms-100ms请求数 </li><li> DbCostTime100ms: 数据库耗时在100ms以上请求数 </li><li> DbSizepkg: 数据库容量，单位MB </li><h4>数据库连接器相关指标</h4><li> MongoConnectorRead: 数据库连接器读请求数 </li><li> MongoConnectorWrite: 数据库连接器写请求数 </li><li> MongoConnectorCostTime10ms: 数据库连接器耗时在10ms-50ms请求数 </li><li> MongoConnectorCostTime50ms: 数据库连接器耗时在50ms-100ms请求数 </li><li> MongoConnectorCostTime100ms: 数据库连接器耗时在100ms以上请求数 </li><li> MongoConnectorInvokeNum: 数据库连接器调用次数</li><h4>大模型相关指标</h4><li>AIPromptTokenNumPkg：输入Token</li><li>AICompletionTokenNumPkg：输出Token</li><li>AITotalTokenNumPkg：总Token</li><h4>知识库相关指标</h4><li>KnowledgeBaseCapacity：容量，单位bytes</li><h4>HTTP 网关展示相关指标</h4>  <li>GatewayShowHttpInvokeNum: HTTP 请求次数</li>  <li>GatewayShowHttpCostTotal: HTTP 请求累计耗时</li>  <li>GatewayShowHttpHTTP2XX: HTTP 2xx 响应次数</li>  <li>GatewayShowHttpHTTP4XX: HTTP 4xx 响应次数</li>  <li>GatewayShowHttpHTTP5XX: HTTP 5xx 响应次数</li>  <li>GatewayShowHttpHTTPError: HTTP 错误响应次数</li>  <li>GatewayShowHttpHTTP401: HTTP 401 响应次数</li>  <li>GatewayShowHttpHTTP403: HTTP 403 响应次数</li>  <li>GatewayShowHttpHTTP502: HTTP 502 响应次数</li><h4>网关资源 QPS 相关指标</h4>  <li>GatewayTraceResourceQPS: 资源在统计周期内的峰值每秒请求数</li>
        # @type Resources: Array

        attr_accessor :EnvId, :MetricName, :StartTime, :EndTime, :ResourceID, :WxAppId, :SubresourceID, :ThirdResource, :Period, :Resources

        def initialize(envid=nil, metricname=nil, starttime=nil, endtime=nil, resourceid=nil, wxappid=nil, subresourceid=nil, thirdresource=nil, period=nil, resources=nil)
          @EnvId = envid
          @MetricName = metricname
          @StartTime = starttime
          @EndTime = endtime
          @ResourceID = resourceid
          @WxAppId = wxappid
          @SubresourceID = subresourceid
          @ThirdResource = thirdresource
          @Period = period
          @Resources = resources
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @MetricName = params['MetricName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ResourceID = params['ResourceID']
          @WxAppId = params['WxAppId']
          @SubresourceID = params['SubresourceID']
          @ThirdResource = params['ThirdResource']
          @Period = params['Period']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              curveresource_tmp = CurveResource.new
              curveresource_tmp.deserialize(i)
              @Resources << curveresource_tmp
            end
          end
        end
      end

      # DescribeCurveData返回参数结构体
      class DescribeCurveDataResponse < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>开始时间, 会根据数据的统计周期进行取整</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间, 会根据数据的统计周期进行取整</p>
        # @type EndTime: String
        # @param MetricName: <p>指标名</p>
        # @type MetricName: String
        # @param Period: <p>统计周期(单位秒), 当时间区间为1天内, 统计周期为5分钟; 当时间区间选择为1天以上, 15天以下, 统计周期为1小时; 当时间区间选择为15天以上, 180天以下, 统计周期为1天</p>
        # @type Period: Integer
        # @param Values: <p>有效的监控数据, 每个有效监控数据的上报时间可以从时间数组中的对应位置上获取到</p>
        # @type Values: Array
        # @param Time: <p>各数据点的时间戳数组（Unix 时间戳，秒级），与  Values  一一对应</p>
        # @type Time: Array
        # @param NewValues: <p>有效的监控数据, 每个有效监控数据的上报时间可以从时间数组中的对应位置上获取到</p>
        # @type NewValues: Array
        # @param Statistics: <p>聚合方式， &quot;last&quot;  表示取时间段内最后一个值，“max”表示取时间段内最大值，“avg”表示取时间段内的平均值</p>
        # @type Statistics: String
        # @param CurveDataList: <p>批量返回的资源的监控曲线列表</p>
        # @type CurveDataList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StartTime, :EndTime, :MetricName, :Period, :Values, :Time, :NewValues, :Statistics, :CurveDataList, :RequestId

        def initialize(starttime=nil, endtime=nil, metricname=nil, period=nil, values=nil, time=nil, newvalues=nil, statistics=nil, curvedatalist=nil, requestid=nil)
          @StartTime = starttime
          @EndTime = endtime
          @MetricName = metricname
          @Period = period
          @Values = values
          @Time = time
          @NewValues = newvalues
          @Statistics = statistics
          @CurveDataList = curvedatalist
          @RequestId = requestid
        end

        def deserialize(params)
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @MetricName = params['MetricName']
          @Period = params['Period']
          @Values = params['Values']
          @Time = params['Time']
          @NewValues = params['NewValues']
          @Statistics = params['Statistics']
          unless params['CurveDataList'].nil?
            @CurveDataList = []
            params['CurveDataList'].each do |i|
              curvedataitem_tmp = CurveDataItem.new
              curvedataitem_tmp.deserialize(i)
              @CurveDataList << curvedataitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCustomAuthProvider请求参数结构体
      class DescribeCustomAuthProviderRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Identifier: <p>Provider标识(custom:开头)。最大 128 字符。</p>
        # @type Identifier: String
        # @param Type: <p>身份源类型。SAML / CAS 时必须带 Type。</p><p>枚举值：</p><ul><li>oauth2： 删除oauth类型的身份源</li><li>oidc： 删除oidc类型的身份源</li><li>cas： 删除cas类型的身份源</li><li>saml： 删除saml类型的身份源</li></ul>
        # @type Type: String

        attr_accessor :EnvId, :Identifier, :Type

        def initialize(envid=nil, identifier=nil, type=nil)
          @EnvId = envid
          @Identifier = identifier
          @Type = type
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Identifier = params['Identifier']
          @Type = params['Type']
        end
      end

      # DescribeCustomAuthProvider返回参数结构体
      class DescribeCustomAuthProviderResponse < TencentCloud::Common::AbstractModel
        # @param Provider: <p>Provider详情</p>
        # @type Provider: :class:`Tencentcloud::Tcb.v20180608.models.CustomAuthProvider`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Provider, :RequestId

        def initialize(provider=nil, requestid=nil)
          @Provider = provider
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Provider'].nil?
            @Provider = CustomAuthProvider.new
            @Provider.deserialize(params['Provider'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCustomAuthProviders请求参数结构体
      class DescribeCustomAuthProvidersRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Type: <p>身份源类型。SAML / CAS 时必须带 Type。最大 256 字符。</p><p>枚举值：</p><ul><li>oauth2： 删除oauth类型的身份源</li><li>oidc： 删除oidc类型的身份源</li><li>cas： 删除cas类型的身份源</li><li>saml： 删除saml类型的身份源</li></ul>
        # @type Type: String

        attr_accessor :EnvId, :Type

        def initialize(envid=nil, type=nil)
          @EnvId = envid
          @Type = type
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Type = params['Type']
        end
      end

      # DescribeCustomAuthProviders返回参数结构体
      class DescribeCustomAuthProvidersResponse < TencentCloud::Common::AbstractModel
        # @param Providers: <p>Provider列表</p>
        # @type Providers: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Providers, :RequestId

        def initialize(providers=nil, requestid=nil)
          @Providers = providers
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Providers'].nil?
            @Providers = []
            params['Providers'].each do |i|
              customauthprovider_tmp = CustomAuthProvider.new
              customauthprovider_tmp.deserialize(i)
              @Providers << customauthprovider_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatabaseACL请求参数结构体
      class DescribeDatabaseACLRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param CollectionName: 集合名称
        # @type CollectionName: String

        attr_accessor :EnvId, :CollectionName

        def initialize(envid=nil, collectionname=nil)
          @EnvId = envid
          @CollectionName = collectionname
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @CollectionName = params['CollectionName']
        end
      end

      # DescribeDatabaseACL返回参数结构体
      class DescribeDatabaseACLResponse < TencentCloud::Common::AbstractModel
        # @param AclTag: 权限标签。包含以下取值：
        # <li> READONLY：所有用户可读，仅创建者和管理员可写</li>
        # <li> PRIVATE：仅创建者及管理员可读写</li>
        # <li> ADMINWRITE：所有用户可读，仅管理员可写</li>
        # <li> ADMINONLY：仅管理员可读写</li>
        # @type AclTag: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AclTag, :RequestId

        def initialize(acltag=nil, requestid=nil)
          @AclTag = acltag
          @RequestId = requestid
        end

        def deserialize(params)
          @AclTag = params['AclTag']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnvAccessControl请求参数结构体
      class DescribeEnvAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeEnvAccessControl返回参数结构体
      class DescribeEnvAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param Current: <p>修改之后，当前的生效的配置</p>
        # @type Current: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Current, :RequestId

        def initialize(current=nil, requestid=nil)
          @Current = current
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Current'].nil?
            @Current = []
            params['Current'].each do |i|
              accesssourcesetting_tmp = AccessSourceSetting.new
              accesssourcesetting_tmp.deserialize(i)
              @Current << accesssourcesetting_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnvAccountCircle请求参数结构体
      class DescribeEnvAccountCircleRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeEnvAccountCircle返回参数结构体
      class DescribeEnvAccountCircleResponse < TencentCloud::Common::AbstractModel
        # @param StartTime: 环境计费周期开始时间
        # @type StartTime: String
        # @param EndTime: 环境计费周期结束时间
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

      # DescribeEnvInfo请求参数结构体
      class DescribeEnvInfoRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境Id</p>
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeEnvInfo返回参数结构体
      class DescribeEnvInfoResponse < TencentCloud::Common::AbstractModel
        # @param EnvInfo: <p>环境资源详情</p>
        # @type EnvInfo: :class:`Tencentcloud::Tcb.v20180608.models.EnvInfoInner`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EnvInfo, :RequestId

        def initialize(envinfo=nil, requestid=nil)
          @EnvInfo = envinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EnvInfo'].nil?
            @EnvInfo = EnvInfoInner.new
            @EnvInfo.deserialize(params['EnvInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnvLimit请求参数结构体
      class DescribeEnvLimitRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeEnvLimit返回参数结构体
      class DescribeEnvLimitResponse < TencentCloud::Common::AbstractModel
        # @param MaxEnvNum: 环境总数上限
        # @type MaxEnvNum: Integer
        # @param CurrentEnvNum: 目前环境总数
        # @type CurrentEnvNum: Integer
        # @param MaxFreeEnvNum: 免费环境数量上限
        # @type MaxFreeEnvNum: Integer
        # @param CurrentFreeEnvNum: 目前免费环境数量
        # @type CurrentFreeEnvNum: Integer
        # @param MaxDeleteTotal: 总计允许销毁环境次数上限
        # @type MaxDeleteTotal: Integer
        # @param CurrentDeleteTotal: 目前已销毁环境次数
        # @type CurrentDeleteTotal: Integer
        # @param MaxDeleteMonthly: 每月允许销毁环境次数上限
        # @type MaxDeleteMonthly: Integer
        # @param CurrentDeleteMonthly: 本月已销毁环境次数
        # @type CurrentDeleteMonthly: Integer
        # @param MaxFreeTrialNum: 微信网关体验版可购买月份数
        # @type MaxFreeTrialNum: Integer
        # @param CurrentFreeTrialNum: 微信网关体验版已购买月份数
        # @type CurrentFreeTrialNum: Integer
        # @param ChangePayTotal: 转支付限额总数
        # @type ChangePayTotal: Integer
        # @param CurrentChangePayTotal: 当前已用转支付次数
        # @type CurrentChangePayTotal: Integer
        # @param ChangePayMonthly: 转支付每月限额
        # @type ChangePayMonthly: Integer
        # @param CurrentChangePayMonthly: 本月已用转支付额度
        # @type CurrentChangePayMonthly: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MaxEnvNum, :CurrentEnvNum, :MaxFreeEnvNum, :CurrentFreeEnvNum, :MaxDeleteTotal, :CurrentDeleteTotal, :MaxDeleteMonthly, :CurrentDeleteMonthly, :MaxFreeTrialNum, :CurrentFreeTrialNum, :ChangePayTotal, :CurrentChangePayTotal, :ChangePayMonthly, :CurrentChangePayMonthly, :RequestId

        def initialize(maxenvnum=nil, currentenvnum=nil, maxfreeenvnum=nil, currentfreeenvnum=nil, maxdeletetotal=nil, currentdeletetotal=nil, maxdeletemonthly=nil, currentdeletemonthly=nil, maxfreetrialnum=nil, currentfreetrialnum=nil, changepaytotal=nil, currentchangepaytotal=nil, changepaymonthly=nil, currentchangepaymonthly=nil, requestid=nil)
          @MaxEnvNum = maxenvnum
          @CurrentEnvNum = currentenvnum
          @MaxFreeEnvNum = maxfreeenvnum
          @CurrentFreeEnvNum = currentfreeenvnum
          @MaxDeleteTotal = maxdeletetotal
          @CurrentDeleteTotal = currentdeletetotal
          @MaxDeleteMonthly = maxdeletemonthly
          @CurrentDeleteMonthly = currentdeletemonthly
          @MaxFreeTrialNum = maxfreetrialnum
          @CurrentFreeTrialNum = currentfreetrialnum
          @ChangePayTotal = changepaytotal
          @CurrentChangePayTotal = currentchangepaytotal
          @ChangePayMonthly = changepaymonthly
          @CurrentChangePayMonthly = currentchangepaymonthly
          @RequestId = requestid
        end

        def deserialize(params)
          @MaxEnvNum = params['MaxEnvNum']
          @CurrentEnvNum = params['CurrentEnvNum']
          @MaxFreeEnvNum = params['MaxFreeEnvNum']
          @CurrentFreeEnvNum = params['CurrentFreeEnvNum']
          @MaxDeleteTotal = params['MaxDeleteTotal']
          @CurrentDeleteTotal = params['CurrentDeleteTotal']
          @MaxDeleteMonthly = params['MaxDeleteMonthly']
          @CurrentDeleteMonthly = params['CurrentDeleteMonthly']
          @MaxFreeTrialNum = params['MaxFreeTrialNum']
          @CurrentFreeTrialNum = params['CurrentFreeTrialNum']
          @ChangePayTotal = params['ChangePayTotal']
          @CurrentChangePayTotal = params['CurrentChangePayTotal']
          @ChangePayMonthly = params['ChangePayMonthly']
          @CurrentChangePayMonthly = params['CurrentChangePayMonthly']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnvPlans请求参数结构体
      class DescribeEnvPlansRequest < TencentCloud::Common::AbstractModel
        # @param PackageId: <p>套餐英文标识，不指定则返回所有可售卖套餐</p><p>枚举值：</p><ul><li>baas_integration： 集成版</li><li>baas_personal： 个人版</li><li>baas_pf_standard： 标准版</li><li>baas_pf_enterprise： 企业版</li><li>baas_pf_enterprise_senior： 企业高级版</li></ul>
        # @type PackageId: String

        attr_accessor :PackageId

        def initialize(packageid=nil)
          @PackageId = packageid
        end

        def deserialize(params)
          @PackageId = params['PackageId']
        end
      end

      # DescribeEnvPlans返回参数结构体
      class DescribeEnvPlansResponse < TencentCloud::Common::AbstractModel
        # @param PlanList: <p>云开发新套餐详情</p>
        # @type PlanList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PlanList, :RequestId

        def initialize(planlist=nil, requestid=nil)
          @PlanList = planlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PlanList'].nil?
            @PlanList = []
            params['PlanList'].each do |i|
              planinfo_tmp = PlanInfo.new
              planinfo_tmp.deserialize(i)
              @PlanList << planinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeEnvs请求参数结构体
      class DescribeEnvsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID，如果传了这个参数则只返回该环境的相关信息</p>
        # @type EnvId: String
        # @param IsVisible: <p>指定Channels字段为可见渠道列表或不可见渠道列表<br>如只想获取渠道A的环境 就填写IsVisible= true,Channels = [&quot;A&quot;], 过滤渠道A拉取其他渠道环境时填写IsVisible= false,Channels = [&quot;A&quot;]</p>
        # @type IsVisible: Boolean
        # @param Channels: <p>渠道列表，代表可见或不可见渠道由IsVisible参数指定</p>
        # @type Channels: Array
        # @param Limit: <p>分页参数，单页限制个数</p>
        # @type Limit: Integer
        # @param Offset: <p>分页参数，偏移量</p>
        # @type Offset: Integer

        attr_accessor :EnvId, :IsVisible, :Channels, :Limit, :Offset

        def initialize(envid=nil, isvisible=nil, channels=nil, limit=nil, offset=nil)
          @EnvId = envid
          @IsVisible = isvisible
          @Channels = channels
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @IsVisible = params['IsVisible']
          @Channels = params['Channels']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeEnvs返回参数结构体
      class DescribeEnvsResponse < TencentCloud::Common::AbstractModel
        # @param EnvList: <p>环境信息列表</p>
        # @type EnvList: Array
        # @param Total: <p>环境个数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EnvList, :Total, :RequestId

        def initialize(envlist=nil, total=nil, requestid=nil)
          @EnvList = envlist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EnvList'].nil?
            @EnvList = []
            params['EnvList'].each do |i|
              envinfo_tmp = EnvInfo.new
              envinfo_tmp.deserialize(i)
              @EnvList << envinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeGatewayVersions请求参数结构体
      class DescribeGatewayVersionsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境id
        # @type EnvId: String
        # @param GatewayId: 网关id
        # @type GatewayId: String
        # @param VersionName: 版本名
        # @type VersionName: String

        attr_accessor :EnvId, :GatewayId, :VersionName

        def initialize(envid=nil, gatewayid=nil, versionname=nil)
          @EnvId = envid
          @GatewayId = gatewayid
          @VersionName = versionname
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @GatewayId = params['GatewayId']
          @VersionName = params['VersionName']
        end
      end

      # DescribeGatewayVersions返回参数结构体
      class DescribeGatewayVersionsResponse < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关id
        # @type GatewayId: String
        # @param TotalCount: 版本总数
        # @type TotalCount: Integer
        # @param GatewayVersionItems: 版本信息详情
        # @type GatewayVersionItems: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GatewayId, :TotalCount, :GatewayVersionItems, :RequestId

        def initialize(gatewayid=nil, totalcount=nil, gatewayversionitems=nil, requestid=nil)
          @GatewayId = gatewayid
          @TotalCount = totalcount
          @GatewayVersionItems = gatewayversionitems
          @RequestId = requestid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @TotalCount = params['TotalCount']
          unless params['GatewayVersionItems'].nil?
            @GatewayVersionItems = []
            params['GatewayVersionItems'].each do |i|
              gatewayversionitem_tmp = GatewayVersionItem.new
              gatewayversionitem_tmp.deserialize(i)
              @GatewayVersionItems << gatewayversionitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeHTTPServiceCachePurgeTask请求参数结构体
      class DescribeHTTPServiceCachePurgeTaskRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Domain: <p>HTTPService域名</p>
        # @type Domain: String
        # @param CacheType: <p>缓存类型</p><p>枚举值：</p><ul><li>EO： EO缓存</li><li>CDN： CDN缓存</li></ul><p>默认值：EO</p>
        # @type CacheType: String
        # @param TaskId: <p>任务id，PurgeHTTPServiceCache返回的TaskId，可选</p>
        # @type TaskId: String
        # @param PurgeType: <p>按刷新类型过滤</p><p>枚举值：</p><ul><li>PURGE_URL： URL 刷新</li><li>PURGE_PREFIX： 目录刷新</li><li>PURGE_HOST： Hostname 刷新</li></ul>
        # @type PurgeType: String
        # @param StartTime: <p>查询开始时间，TaskId为空时，默认开始时间是7天前</p><p>参数格式：格式 YYYY-MM-DDTHH:mm:ss±HH:mmZ，时区为 UTC+0</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间，TaskId为空时，默认结束时间是当前</p><p>参数格式：格式 YYYY-MM-DDTHH:mm:ss±HH:mmZ，时区为 UTC+0</p>
        # @type EndTime: String
        # @param Offset: <p>分页偏移量。默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页限制。默认20，最大值1000</p>
        # @type Limit: Integer

        attr_accessor :EnvId, :Domain, :CacheType, :TaskId, :PurgeType, :StartTime, :EndTime, :Offset, :Limit

        def initialize(envid=nil, domain=nil, cachetype=nil, taskid=nil, purgetype=nil, starttime=nil, endtime=nil, offset=nil, limit=nil)
          @EnvId = envid
          @Domain = domain
          @CacheType = cachetype
          @TaskId = taskid
          @PurgeType = purgetype
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Domain = params['Domain']
          @CacheType = params['CacheType']
          @TaskId = params['TaskId']
          @PurgeType = params['PurgeType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeHTTPServiceCachePurgeTask返回参数结构体
      class DescribeHTTPServiceCachePurgeTaskResponse < TencentCloud::Common::AbstractModel
        # @param Tasks: <p>任务列表</p>
        # @type Tasks: Array
        # @param TotalCount: <p>域名总数，分页查询使用总数判断是否已经拉取到所有数据</p>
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
              httpservicecachepurgetask_tmp = HTTPServiceCachePurgeTask.new
              httpservicecachepurgetask_tmp.deserialize(i)
              @Tasks << httpservicecachepurgetask_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeHTTPServiceRoute请求参数结构体
      class DescribeHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Filters: 过滤条件。Key的含义参考对应字段，Value精确匹配。可过滤: Domain、Path、DomainType、UpstreamResourceType。可过滤的Values单条不超过100
        # @type Filters: Array
        # @param Offset: 分页偏移量。默认 0
        # @type Offset: Integer
        # @param Limit: 分页限制。默认20，最大值1000
        # @type Limit: Integer

        attr_accessor :EnvId, :Filters, :Offset, :Limit

        def initialize(envid=nil, filters=nil, offset=nil, limit=nil)
          @EnvId = envid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @EnvId = params['EnvId']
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

      # DescribeHTTPServiceRoute返回参数结构体
      class DescribeHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
        # @param Domains: 域名路由信息列表
        # @type Domains: Array
        # @param OriginDomain: 自定义接入的源站域名（HTTPService接入层域名）
        # @type OriginDomain: String
        # @param TotalCount: 域名总数，分页查询使用总数判断是否已经拉取到所有数据
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Domains, :OriginDomain, :TotalCount, :RequestId

        def initialize(domains=nil, origindomain=nil, totalcount=nil, requestid=nil)
          @Domains = domains
          @OriginDomain = origindomain
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Domains'].nil?
            @Domains = []
            params['Domains'].each do |i|
              httpservicedomain_tmp = HTTPServiceDomain.new
              httpservicedomain_tmp.deserialize(i)
              @Domains << httpservicedomain_tmp
            end
          end
          @OriginDomain = params['OriginDomain']
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeHostingDomainTask请求参数结构体
      class DescribeHostingDomainTaskRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeHostingDomainTask返回参数结构体
      class DescribeHostingDomainTaskResponse < TencentCloud::Common::AbstractModel
        # @param Status: todo/doing/done/error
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

      # DescribeLoginConfig请求参数结构体
      class DescribeLoginConfigRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境id
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeLoginConfig返回参数结构体
      class DescribeLoginConfigResponse < TencentCloud::Common::AbstractModel
        # @param EmailLogin: 是否开启邮箱登录方式。true 表示已开启，允许用户使用邮箱和密码进行登录；false 表示已关闭。
        # @type EmailLogin: Boolean
        # @param AnonymousLogin: 是否开启匿名登录方式。true 表示已开启，允许用户无需注册即可以匿名身份登录；false 表示已关闭。
        # @type AnonymousLogin: Boolean
        # @param UserNameLogin: 是否开启用户名密码登录方式。true 表示已开启，允许用户使用用户名和密码进行登录；false 表示已关闭。
        # @type UserNameLogin: Boolean
        # @param SmsVerificationConfig: 短信验证码发送配置，包含短信发送通道类型、自定义 APIs 数据源、调用方法及每日发送限额等信息。
        # @type SmsVerificationConfig: :class:`Tencentcloud::Tcb.v20180608.models.VerificationConfig`
        # @param PhoneNumberLogin: 是否开启手机号短信登录方式。true 表示已开启，允许用户使用手机号和短信验证码进行登录和注册；false 表示已关闭。
        # @type PhoneNumberLogin: Boolean
        # @param MfaConfig: MFA 多因子认证登录配置，包含 MFA 开关及各验证方式（短信、邮箱、TOTP、强制绑定手机号）的启用状态。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MfaConfig: :class:`Tencentcloud::Tcb.v20180608.models.MFALoginConfig`
        # @param PwdUpdateStrategy: 密码修改策略配置，包含首次登录强制修改密码开关及定期修改密码策略（周期和时间单位）。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PwdUpdateStrategy: :class:`Tencentcloud::Tcb.v20180608.models.PasswordUpdateLoginConfig`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EmailLogin, :AnonymousLogin, :UserNameLogin, :SmsVerificationConfig, :PhoneNumberLogin, :MfaConfig, :PwdUpdateStrategy, :RequestId

        def initialize(emaillogin=nil, anonymouslogin=nil, usernamelogin=nil, smsverificationconfig=nil, phonenumberlogin=nil, mfaconfig=nil, pwdupdatestrategy=nil, requestid=nil)
          @EmailLogin = emaillogin
          @AnonymousLogin = anonymouslogin
          @UserNameLogin = usernamelogin
          @SmsVerificationConfig = smsverificationconfig
          @PhoneNumberLogin = phonenumberlogin
          @MfaConfig = mfaconfig
          @PwdUpdateStrategy = pwdupdatestrategy
          @RequestId = requestid
        end

        def deserialize(params)
          @EmailLogin = params['EmailLogin']
          @AnonymousLogin = params['AnonymousLogin']
          @UserNameLogin = params['UserNameLogin']
          unless params['SmsVerificationConfig'].nil?
            @SmsVerificationConfig = VerificationConfig.new
            @SmsVerificationConfig.deserialize(params['SmsVerificationConfig'])
          end
          @PhoneNumberLogin = params['PhoneNumberLogin']
          unless params['MfaConfig'].nil?
            @MfaConfig = MFALoginConfig.new
            @MfaConfig.deserialize(params['MfaConfig'])
          end
          unless params['PwdUpdateStrategy'].nil?
            @PwdUpdateStrategy = PasswordUpdateLoginConfig.new
            @PwdUpdateStrategy.deserialize(params['PwdUpdateStrategy'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeManagedAIModelList请求参数结构体
      class DescribeManagedAIModelListRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeManagedAIModelList返回参数结构体
      class DescribeManagedAIModelListResponse < TencentCloud::Common::AbstractModel
        # @param ManagedAIModelList: <p>托管模型列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ManagedAIModelList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ManagedAIModelList, :RequestId

        def initialize(managedaimodellist=nil, requestid=nil)
          @ManagedAIModelList = managedaimodellist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ManagedAIModelList'].nil?
            @ManagedAIModelList = []
            params['ManagedAIModelList'].each do |i|
              managedaimodelgroup_tmp = ManagedAIModelGroup.new
              managedaimodelgroup_tmp.deserialize(i)
              @ManagedAIModelList << managedaimodelgroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMySQLClusterDetail请求参数结构体
      class DescribeMySQLClusterDetailRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 云开发环境ID
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeMySQLClusterDetail返回参数结构体
      class DescribeMySQLClusterDetailResponse < TencentCloud::Common::AbstractModel
        # @param Data: 集群详情
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.MySQLClusterDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = MySQLClusterDetail.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMySQLTaskStatus请求参数结构体
      class DescribeMySQLTaskStatusRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param TaskId: 任务Id
        # @type TaskId: String
        # @param TaskName: 任务名
        # @type TaskName: String

        attr_accessor :EnvId, :TaskId, :TaskName

        def initialize(envid=nil, taskid=nil, taskname=nil)
          @EnvId = envid
          @TaskId = taskid
          @TaskName = taskname
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
        end
      end

      # DescribeMySQLTaskStatus返回参数结构体
      class DescribeMySQLTaskStatusResponse < TencentCloud::Common::AbstractModel
        # @param Data: 任务状态
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.MySQLTaskStatus`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = MySQLTaskStatus.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePGRealtimeSettings请求参数结构体
      class DescribePGRealtimeSettingsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境id</p>
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribePGRealtimeSettings返回参数结构体
      class DescribePGRealtimeSettingsResponse < TencentCloud::Common::AbstractModel
        # @param Suspend: <p>是否挂起。<b>全局生效</b>(所有节点):设为 true 时立即断开该全部在线 WebSocket 连接,拒绝新连接(HTTP 403 <code>Realtime was disabled for this tenant</code>),并禁用服务端广播 API。设为 false 恢复。任何 suspend 值的变化都会触发一次断连(客户端需重连)。</p><p>默认值：false</p>
        # @type Suspend: Boolean
        # @param PrivateOnly: <p>仅允许 private 频道。设为 true 后,客户端无法 join 带 <code>public:</code> 前缀的频道(全部走 <code>private:</code> 前缀 + RLS 鉴权)。</p><p>默认值：false</p>
        # @type PrivateOnly: Boolean
        # @param PresenceEnabled: <p>presence 总开关。设为 false 时客户端对频道的 presence join 请求被拒绝。</p><p>默认值：false</p>
        # @type PresenceEnabled: Boolean
        # @param MaxConcurrentUsers: <p>最大并发用户数(按用户统计,同一用户多连接合并计数)。超限时新连接被拒。压测/生产口径可调(如 50000)。</p><p>默认值：200</p>
        # @type MaxConcurrentUsers: Integer
        # @param MaxEventsPerSecond: <p>每秒最大事件数(所有客户端 broadcast 事件计数总和)。超限返回 <code>RealtimeSubscribeConflictError</code> / 429 限流。</p><p>默认值：100</p>
        # @type MaxEventsPerSecond: Integer
        # @param MaxJoinsPerSecond: <p>每秒最大 join 数。超限新 join 被限流。容量口径:按重连风暴规模预留(如 40000 在线 / 30s 重连 ≈ 1300/s,配 3000 = 2 倍余量)。</p><p>默认值：100</p>
        # @type MaxJoinsPerSecond: Integer
        # @param MaxBytesPerSecond: <p>每秒最大消息字节数(所有广播负载流量)。超限消息被拒。</p><p>默认值：100000</p>
        # @type MaxBytesPerSecond: Integer
        # @param MaxChannelsPerClient: <p>单客户端最大频道数。超限时该客户端无法 join 更多频道。</p><p>默认值：100</p>
        # @type MaxChannelsPerClient: Integer
        # @param MaxPresenceEventsPerSecond: <p>每秒最大 presence 事件数(所有客户端 track/untrack 计数总和)。超限 presence 变更被拒。</p><p>默认值：1000</p>
        # @type MaxPresenceEventsPerSecond: Integer
        # @param MaxPayloadSizeInKB: <p>单条消息最大负载(KB)。超限消息被拒。</p><p>默认值：3000</p>
        # @type MaxPayloadSizeInKB: Integer
        # @param ConnectionPool: <p>数据库连接池大小(供 RLS 鉴权查询使用)。每个客户端 join 需从池中借用一个连接执行鉴权查询,池满时 join 排队(表现为 join 延迟上升)。</p><p>默认值：1</p>
        # @type ConnectionPool: Integer
        # @param PostgresChangesPool: <p>CDC(postgres_changes)专用数据库连接池大小,与广播/鉴权池隔离。影响 postgres_changes 订阅的读写与轮询吞吐。</p><p>默认值：1</p>
        # @type PostgresChangesPool: Integer
        # @param UpdatedTime: <p>编辑更新时间</p><p>参数格式：ISO8601 格式，格式 格式  YYYY-MM-DDTHH:mm:ssZ</p>
        # @type UpdatedTime: String
        # @param CreatedTime: <p>创建时间</p><p>参数格式：ISO8601 格式，格式 格式  YYYY-MM-DDTHH:mm:ssZ</p>
        # @type CreatedTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Suspend, :PrivateOnly, :PresenceEnabled, :MaxConcurrentUsers, :MaxEventsPerSecond, :MaxJoinsPerSecond, :MaxBytesPerSecond, :MaxChannelsPerClient, :MaxPresenceEventsPerSecond, :MaxPayloadSizeInKB, :ConnectionPool, :PostgresChangesPool, :UpdatedTime, :CreatedTime, :RequestId

        def initialize(suspend=nil, privateonly=nil, presenceenabled=nil, maxconcurrentusers=nil, maxeventspersecond=nil, maxjoinspersecond=nil, maxbytespersecond=nil, maxchannelsperclient=nil, maxpresenceeventspersecond=nil, maxpayloadsizeinkb=nil, connectionpool=nil, postgreschangespool=nil, updatedtime=nil, createdtime=nil, requestid=nil)
          @Suspend = suspend
          @PrivateOnly = privateonly
          @PresenceEnabled = presenceenabled
          @MaxConcurrentUsers = maxconcurrentusers
          @MaxEventsPerSecond = maxeventspersecond
          @MaxJoinsPerSecond = maxjoinspersecond
          @MaxBytesPerSecond = maxbytespersecond
          @MaxChannelsPerClient = maxchannelsperclient
          @MaxPresenceEventsPerSecond = maxpresenceeventspersecond
          @MaxPayloadSizeInKB = maxpayloadsizeinkb
          @ConnectionPool = connectionpool
          @PostgresChangesPool = postgreschangespool
          @UpdatedTime = updatedtime
          @CreatedTime = createdtime
          @RequestId = requestid
        end

        def deserialize(params)
          @Suspend = params['Suspend']
          @PrivateOnly = params['PrivateOnly']
          @PresenceEnabled = params['PresenceEnabled']
          @MaxConcurrentUsers = params['MaxConcurrentUsers']
          @MaxEventsPerSecond = params['MaxEventsPerSecond']
          @MaxJoinsPerSecond = params['MaxJoinsPerSecond']
          @MaxBytesPerSecond = params['MaxBytesPerSecond']
          @MaxChannelsPerClient = params['MaxChannelsPerClient']
          @MaxPresenceEventsPerSecond = params['MaxPresenceEventsPerSecond']
          @MaxPayloadSizeInKB = params['MaxPayloadSizeInKB']
          @ConnectionPool = params['ConnectionPool']
          @PostgresChangesPool = params['PostgresChangesPool']
          @UpdatedTime = params['UpdatedTime']
          @CreatedTime = params['CreatedTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribePGUserMigration请求参数结构体
      class DescribePGUserMigrationRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境ID</p>
        # @type EnvId: String
        # @param MigrationVersion: <p>版本号</p><p>参数格式：14位时间格式</p><p>入参限制：纯数字</p>
        # @type MigrationVersion: String

        attr_accessor :EnvId, :MigrationVersion

        def initialize(envid=nil, migrationversion=nil)
          @EnvId = envid
          @MigrationVersion = migrationversion
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @MigrationVersion = params['MigrationVersion']
        end
      end

      # DescribePGUserMigration返回参数结构体
      class DescribePGUserMigrationResponse < TencentCloud::Common::AbstractModel
        # @param Version: <p>版本号</p><p>参数格式：纯数字，14位时间格式</p>
        # @type Version: String
        # @param Name: <p>版本名</p><p>参数格式：只允许小写字母和下划线</p>
        # @type Name: String
        # @param Query: <p>要执行的migration sql 语句</p>
        # @type Query: String
        # @param Rollback: <p>回滚的sql 语句</p><p>deprecated</p>
        # @type Rollback: String
        # @param Checksum: <p>migration query 语句的checksum值,由服务端自动生成，同版本 checksum 不一致会拒绝执行</p><p>deprecated</p>
        # @type Checksum: String
        # @param Source: <p>用于标记调用来源</p><p>deprecated</p>
        # @type Source: String
        # @param CreatedBy: <p>用于标记该条migration由谁创建，目前默认调用的用户uin</p><p>deprecated</p>
        # @type CreatedBy: String
        # @param CreatedAt: <p>该migration创建时间</p><p>deprecated</p>
        # @type CreatedAt: String
        # @param AppliedAt: <p>该migration应用时间</p><p>deprecated</p>
        # @type AppliedAt: String
        # @param DurationMs: <p>该migration执行耗时</p><p>单位：毫秒</p><p>deprecated</p>
        # @type DurationMs: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Version, :Name, :Query, :Rollback, :Checksum, :Source, :CreatedBy, :CreatedAt, :AppliedAt, :DurationMs, :RequestId

        def initialize(version=nil, name=nil, query=nil, rollback=nil, checksum=nil, source=nil, createdby=nil, createdat=nil, appliedat=nil, durationms=nil, requestid=nil)
          @Version = version
          @Name = name
          @Query = query
          @Rollback = rollback
          @Checksum = checksum
          @Source = source
          @CreatedBy = createdby
          @CreatedAt = createdat
          @AppliedAt = appliedat
          @DurationMs = durationms
          @RequestId = requestid
        end

        def deserialize(params)
          @Version = params['Version']
          @Name = params['Name']
          @Query = params['Query']
          @Rollback = params['Rollback']
          @Checksum = params['Checksum']
          @Source = params['Source']
          @CreatedBy = params['CreatedBy']
          @CreatedAt = params['CreatedAt']
          @AppliedAt = params['AppliedAt']
          @DurationMs = params['DurationMs']
          @RequestId = params['RequestId']
        end
      end

      # DescribePlatformAccountCircle请求参数结构体
      class DescribePlatformAccountCircleRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribePlatformAccountCircle返回参数结构体
      class DescribePlatformAccountCircleResponse < TencentCloud::Common::AbstractModel
        # @param StartTime: <p>套餐计费周期开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>套餐计费周期结束时间</p>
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

      # DescribePlatformCreditsUsageDetail请求参数结构体
      class DescribePlatformCreditsUsageDetailRequest < TencentCloud::Common::AbstractModel
        # @param StartDate: <p>开始日期</p><p>参数格式：YYYY-MM-DD</p>
        # @type StartDate: String
        # @param EndDate: <p>结束日期</p><p>参数格式：YYYY-MM-DD</p>
        # @type EndDate: String
        # @param NeedUsageDetails: <p>是否需要每日用量明细</p>
        # @type NeedUsageDetails: Boolean
        # @param PlatformId: <p>平台版套餐id</p>
        # @type PlatformId: String
        # @param Modules: <p>模块列表</p><p>枚举值：</p><ul><li>FLEXDB： 文档数据库</li><li>TDSQL： MYSQL数据库</li><li>SCF： 云函数</li><li>AI： 大模型</li><li>EKS： 云托管</li><li>COS： 云存储</li><li>HOSTING： 静态托管</li><li>Auth： 用户权限</li><li>APIInvocation： API调用</li><li>HTTPInvocation： HTTP调用</li><li>VM： 主机</li><li>Workflow： 工作流</li><li>Other： 其他</li><li>PostgreSQL： PostgreSQL</li><li>Token： Token</li><li>CBF： 云函数2.0</li></ul><p>若不传递该参数，默认返回所有可能存在的模块</p>
        # @type Modules: Array
        # @param QueryLevel: <p>查询返回数据时间界别</p><p>枚举值：</p><ul><li>Daily： 按照天级别返回数据</li><li>Hourly： 按照小时级别返回数据</li></ul><p>默认值：Daily</p><p>部分数据按照天级别统计，无法按照小时级别返回</p>
        # @type QueryLevel: String

        attr_accessor :StartDate, :EndDate, :NeedUsageDetails, :PlatformId, :Modules, :QueryLevel

        def initialize(startdate=nil, enddate=nil, needusagedetails=nil, platformid=nil, modules=nil, querylevel=nil)
          @StartDate = startdate
          @EndDate = enddate
          @NeedUsageDetails = needusagedetails
          @PlatformId = platformid
          @Modules = modules
          @QueryLevel = querylevel
        end

        def deserialize(params)
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @NeedUsageDetails = params['NeedUsageDetails']
          @PlatformId = params['PlatformId']
          @Modules = params['Modules']
          @QueryLevel = params['QueryLevel']
        end
      end

      # DescribePlatformCreditsUsageDetail返回参数结构体
      class DescribePlatformCreditsUsageDetailResponse < TencentCloud::Common::AbstractModel
        # @param Usages: <p>用量数据</p>
        # @type Usages: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Usages, :RequestId

        def initialize(usages=nil, requestid=nil)
          @Usages = usages
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Usages'].nil?
            @Usages = []
            params['Usages'].each do |i|
              platformpkgcreditsusage_tmp = PlatformPkgCreditsUsage.new
              platformpkgcreditsusage_tmp.deserialize(i)
              @Usages << platformpkgcreditsusage_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePlatformCreditsUsage请求参数结构体
      class DescribePlatformCreditsUsageRequest < TencentCloud::Common::AbstractModel
        # @param StartDate: <p>开始日期</p><p>参数格式：2025-09-22</p>
        # @type StartDate: String
        # @param EndDate: <p>结束日期</p><p>参数格式：2025-09-22</p>
        # @type EndDate: String
        # @param PlatformId: <p>平台版套餐id</p>
        # @type PlatformId: String

        attr_accessor :StartDate, :EndDate, :PlatformId

        def initialize(startdate=nil, enddate=nil, platformid=nil)
          @StartDate = startdate
          @EndDate = enddate
          @PlatformId = platformid
        end

        def deserialize(params)
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @PlatformId = params['PlatformId']
        end
      end

      # DescribePlatformCreditsUsage返回参数结构体
      class DescribePlatformCreditsUsageResponse < TencentCloud::Common::AbstractModel
        # @param DeductValueCount: <p>资源点套餐内用量总和</p>
        # @type DeductValueCount: Float
        # @param PackageDeductValueCount: <p>资源点资源包用量总和</p>
        # @type PackageDeductValueCount: Float
        # @param ReportValueCount: <p>资源点按量用量总和</p>
        # @type ReportValueCount: Float
        # @param DailyList: <p>每日消耗具体数据</p>
        # @type DailyList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeductValueCount, :PackageDeductValueCount, :ReportValueCount, :DailyList, :RequestId

        def initialize(deductvaluecount=nil, packagedeductvaluecount=nil, reportvaluecount=nil, dailylist=nil, requestid=nil)
          @DeductValueCount = deductvaluecount
          @PackageDeductValueCount = packagedeductvaluecount
          @ReportValueCount = reportvaluecount
          @DailyList = dailylist
          @RequestId = requestid
        end

        def deserialize(params)
          @DeductValueCount = params['DeductValueCount']
          @PackageDeductValueCount = params['PackageDeductValueCount']
          @ReportValueCount = params['ReportValueCount']
          unless params['DailyList'].nil?
            @DailyList = []
            params['DailyList'].each do |i|
              platformcreditsusagedaily_tmp = PlatformCreditsUsageDaily.new
              platformcreditsusagedaily_tmp.deserialize(i)
              @DailyList << platformcreditsusagedaily_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePlatformEnvUsage请求参数结构体
      class DescribePlatformEnvUsageRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境Id</p>
        # @type EnvId: String
        # @param StartDate: <p>查询用量起始时间</p><p>参数格式：YYYY-MM-DD</p>
        # @type StartDate: String
        # @param EndDate: <p>查询用量结束时间</p><p>参数格式：YYYY-MM-DD</p>
        # @type EndDate: String
        # @param ResourceTypes: <p>资源类型</p><p>枚举值：</p><ul><li>Storage： 云存储</li><li>Function： 云函数</li><li>Database： 数据库</li></ul>
        # @type ResourceTypes: Array
        # @param NeedUsageDetails: <p>是否展示用量明细</p>
        # @type NeedUsageDetails: Boolean

        attr_accessor :EnvId, :StartDate, :EndDate, :ResourceTypes, :NeedUsageDetails

        def initialize(envid=nil, startdate=nil, enddate=nil, resourcetypes=nil, needusagedetails=nil)
          @EnvId = envid
          @StartDate = startdate
          @EndDate = enddate
          @ResourceTypes = resourcetypes
          @NeedUsageDetails = needusagedetails
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @StartDate = params['StartDate']
          @EndDate = params['EndDate']
          @ResourceTypes = params['ResourceTypes']
          @NeedUsageDetails = params['NeedUsageDetails']
        end
      end

      # DescribePlatformEnvUsage返回参数结构体
      class DescribePlatformEnvUsageResponse < TencentCloud::Common::AbstractModel
        # @param Resources: <p>资源用量信息</p>
        # @type Resources: Array
        # @param TotalCredits: <p>资源点</p>
        # @type TotalCredits: Integer
        # @param CreditsScale: <p>资源点取整倍数</p>
        # @type CreditsScale: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Resources, :TotalCredits, :CreditsScale, :RequestId

        def initialize(resources=nil, totalcredits=nil, creditsscale=nil, requestid=nil)
          @Resources = resources
          @TotalCredits = totalcredits
          @CreditsScale = creditsscale
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              platformresusageitem_tmp = PlatformResUsageItem.new
              platformresusageitem_tmp.deserialize(i)
              @Resources << platformresusageitem_tmp
            end
          end
          @TotalCredits = params['TotalCredits']
          @CreditsScale = params['CreditsScale']
          @RequestId = params['RequestId']
        end
      end

      # DescribePlatformHTTPServiceCachePurgeTask请求参数结构体
      class DescribePlatformHTTPServiceCachePurgeTaskRequest < TencentCloud::Common::AbstractModel
        # @param PlatformId: <p>平台id</p>
        # @type PlatformId: String
        # @param Domain: <p>HTTPService域名</p>
        # @type Domain: String
        # @param CacheType: <p>缓存类型</p><p>枚举值：</p><ul><li>EO： EO缓存</li><li>CDN： CDN缓存</li></ul><p>默认值：EO</p>
        # @type CacheType: String
        # @param TaskId: <p>任务id，PurgeHTTPServiceCache返回的TaskId，可选</p>
        # @type TaskId: String
        # @param PurgeType: <p>按刷新类型过滤</p><p>枚举值：</p><ul><li>PURGE_URL： URL 刷新</li><li>PURGE_PREFIX： 目录刷新</li><li>PURGE_HOST： Hostname 刷新</li></ul>
        # @type PurgeType: String
        # @param StartTime: <p>查询开始时间，TaskId为空时，默认开始时间是7天前</p><p>参数格式：格式 YYYY-MM-DDTHH:mm:ss±HH:mmZ，时区为 UTC+0</p>
        # @type StartTime: String
        # @param EndTime: <p>查询结束时间，TaskId为空时，默认结束时间是当前</p><p>参数格式：格式 YYYY-MM-DDTHH:mm:ss±HH:mmZ，时区为 UTC+0</p>
        # @type EndTime: String
        # @param Offset: <p>分页偏移量。默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页限制。默认20，最大值1000</p>
        # @type Limit: Integer

        attr_accessor :PlatformId, :Domain, :CacheType, :TaskId, :PurgeType, :StartTime, :EndTime, :Offset, :Limit

        def initialize(platformid=nil, domain=nil, cachetype=nil, taskid=nil, purgetype=nil, starttime=nil, endtime=nil, offset=nil, limit=nil)
          @PlatformId = platformid
          @Domain = domain
          @CacheType = cachetype
          @TaskId = taskid
          @PurgeType = purgetype
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @PlatformId = params['PlatformId']
          @Domain = params['Domain']
          @CacheType = params['CacheType']
          @TaskId = params['TaskId']
          @PurgeType = params['PurgeType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribePlatformHTTPServiceCachePurgeTask返回参数结构体
      class DescribePlatformHTTPServiceCachePurgeTaskResponse < TencentCloud::Common::AbstractModel
        # @param Tasks: <p>任务列表</p>
        # @type Tasks: Array
        # @param TotalCount: <p>域名总数，分页查询使用总数判断是否已经拉取到所有数据</p>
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
              httpservicecachepurgetask_tmp = HTTPServiceCachePurgeTask.new
              httpservicecachepurgetask_tmp.deserialize(i)
              @Tasks << httpservicecachepurgetask_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribePlatformHTTPServiceRoute请求参数结构体
      class DescribePlatformHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param PlatformId: <p>平台id</p>
        # @type PlatformId: String
        # @param Filters: <p>过滤条件。Key的含义参考对应字段，Value精确匹配。可过滤: Domain、Path、DomainType、UpstreamResourceType。可过滤的Values单条不超过100</p>
        # @type Filters: Array
        # @param Offset: <p>分页偏移量。默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页限制。默认20，最大值1000</p>
        # @type Limit: Integer

        attr_accessor :PlatformId, :Filters, :Offset, :Limit

        def initialize(platformid=nil, filters=nil, offset=nil, limit=nil)
          @PlatformId = platformid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @PlatformId = params['PlatformId']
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

      # DescribePlatformHTTPServiceRoute返回参数结构体
      class DescribePlatformHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
        # @param Domains: <p>域名路由信息列表</p>
        # @type Domains: Array
        # @param OriginDomain: <p>自定义接入的源站域名（HTTPService接入层域名）</p>
        # @type OriginDomain: String
        # @param TotalCount: <p>域名总数，分页查询使用总数判断是否已经拉取到所有数据</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Domains, :OriginDomain, :TotalCount, :RequestId

        def initialize(domains=nil, origindomain=nil, totalcount=nil, requestid=nil)
          @Domains = domains
          @OriginDomain = origindomain
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Domains'].nil?
            @Domains = []
            params['Domains'].each do |i|
              httpservicedomain_tmp = HTTPServiceDomain.new
              httpservicedomain_tmp.deserialize(i)
              @Domains << httpservicedomain_tmp
            end
          end
          @OriginDomain = params['OriginDomain']
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribePlatforms请求参数结构体
      class DescribePlatformsRequest < TencentCloud::Common::AbstractModel
        # @param PlatformIds: <p>平台版套餐id列表</p><p>默认值：若不指定，则分页返回当前账号下所有平台版资源</p>
        # @type PlatformIds: Array
        # @param Limit: <p>分页限制</p><p>取值范围：[10, 100]</p><p>默认值：10</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移量</p><p>默认值：0</p>
        # @type Offset: Integer

        attr_accessor :PlatformIds, :Limit, :Offset

        def initialize(platformids=nil, limit=nil, offset=nil)
          @PlatformIds = platformids
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @PlatformIds = params['PlatformIds']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribePlatforms返回参数结构体
      class DescribePlatformsResponse < TencentCloud::Common::AbstractModel
        # @param PlatformList: <p>平台版资源列表</p>
        # @type PlatformList: Array
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PlatformList, :Total, :RequestId

        def initialize(platformlist=nil, total=nil, requestid=nil)
          @PlatformList = platformlist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PlatformList'].nil?
            @PlatformList = []
            params['PlatformList'].each do |i|
              platforminfo_tmp = PlatformInfo.new
              platforminfo_tmp.deserialize(i)
              @PlatformList << platforminfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeQuotaData请求参数结构体
      class DescribeQuotaDataRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param MetricName: <li> 指标名: </li>
        # <li> StorageSizepkg: 当月存储空间容量, 单位MB </li>
        # <li> StorageReadpkg: 当月存储读请求次数 </li>
        # <li> StorageWritepkg: 当月存储写请求次数 </li>
        # <li> StorageCdnOriginFluxpkg: 当月CDN回源流量, 单位字节 </li>
        # <li> StorageCdnOriginFluxpkgDay: 当日CDN回源流量, 单位字节 </li>
        # <li> StorageReadpkgDay: 当日存储读请求次数 </li>
        # <li> StorageWritepkgDay: 当日写请求次数 </li>
        # <li> CDNFluxpkg: 当月CDN流量, 单位为字节 </li>
        # <li> CDNFluxpkgDay: 当日CDN流量, 单位为字节 </li>
        # <li> FunctionInvocationpkg: 当月云函数调用次数 </li>
        # <li> FunctionGBspkg: 当月云函数资源使用量, 单位Mb*Ms </li>
        # <li> FunctionFluxpkg: 当月云函数流量, 单位千字节(KB) </li>
        # <li> FunctionInvocationpkgDay: 当日云函数调用次数 </li>
        # <li> FunctionGBspkgDay: 当日云函数资源使用量, 单位Mb*Ms </li>
        # <li> FunctionFluxpkgDay: 当日云函数流量, 单位千字节(KB) </li>
        # <li> DbSizepkg: 当月数据库容量大小, 单位MB </li>
        # <li> DbReadpkg: 当日数据库读请求数 </li>
        # <li> DbWritepkg: 当日数据库写请求数 </li>
        # <li> StaticFsFluxPkgDay: 当日静态托管流量 </li>
        # <li> StaticFsFluxPkg: 当月静态托管流量</li>
        # <li> StaticFsSizePkg: 当月静态托管容量 </li>
        # <li> TkeCpuUsedPkg: 当月容器托管CPU使用量，单位核*秒 </li>
        # <li> TkeCpuUsedPkgDay: 当天容器托管CPU使用量，单位核*秒 </li>
        # <li> TkeMemUsedPkg: 当月容器托管内存使用量，单位MB*秒 </li>
        # <li> TkeMemUsedPkgDay: 当天容器托管内存使用量，单位MB*秒 </li>
        # <li> CodingBuildTimePkgDay: 当天容器托管构建时间使用量，单位毫秒 </li>
        # <li> TkeHttpServiceNatPkgDay: 当天容器托管流量使用量，单位B </li>
        # <li> CynosdbCcupkg: 当月微信云托管MySQL CCU使用量，单位个  （需要除以1000）</li>
        # <li> CynosdbStoragepkg: 当月微信云托管MySQL 存储使用量，单位MB  （需要除以1000）</li>
        # <li> CynosdbCcupkgDay: 当天微信云托管MySQL 存储使用量，单位个 （需要除以1000） </li>
        # <li> CynosdbStoragepkgDay: 当天微信云托管MySQL 存储使用量，单位MB （需要除以1000） </li>
        # @type MetricName: String
        # @param ResourceID: 资源ID, 目前仅对云函数、容器托管相关的指标有意义。云函数(FunctionInvocationpkg, FunctionGBspkg, FunctionFluxpkg)、容器托管（服务名称）。如果想查询某个云函数的指标则在ResourceId中传入函数名; 如果只想查询整个namespace的指标, 则留空或不传。
        # @type ResourceID: String

        attr_accessor :EnvId, :MetricName, :ResourceID

        def initialize(envid=nil, metricname=nil, resourceid=nil)
          @EnvId = envid
          @MetricName = metricname
          @ResourceID = resourceid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @MetricName = params['MetricName']
          @ResourceID = params['ResourceID']
        end
      end

      # DescribeQuotaData返回参数结构体
      class DescribeQuotaDataResponse < TencentCloud::Common::AbstractModel
        # @param MetricName: 指标名
        # @type MetricName: String
        # @param Value: 指标的值
        # @type Value: Integer
        # @param SubValue: 指标的附加值信息
        # @type SubValue: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MetricName, :Value, :SubValue, :RequestId

        def initialize(metricname=nil, value=nil, subvalue=nil, requestid=nil)
          @MetricName = metricname
          @Value = value
          @SubValue = subvalue
          @RequestId = requestid
        end

        def deserialize(params)
          @MetricName = params['MetricName']
          @Value = params['Value']
          @SubValue = params['SubValue']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourcePermission请求参数结构体
      class DescribeResourcePermissionRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境 ID
        # @type EnvId: String
        # @param ResourceType: 资源类型：`function`-云函数、`storage`-云存储、`table`-SQL型数据库表、`collection`-文档型数据库表 `<br>`示例值：`table`。
        # @type ResourceType: String
        # @param Resources: 资源标识列表。云函数不传或传空数组、云存储传存储桶名、数据库表传表名，不能超过100条。
        # @type Resources: Array

        attr_accessor :EnvId, :ResourceType, :Resources

        def initialize(envid=nil, resourcetype=nil, resources=nil)
          @EnvId = envid
          @ResourceType = resourcetype
          @Resources = resources
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ResourceType = params['ResourceType']
          @Resources = params['Resources']
        end
      end

      # DescribeResourcePermission返回参数结构体
      class DescribeResourcePermissionResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询资源权限返回结果
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.DescribeResourcePermissionResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeResourcePermissionResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询资源权限返回结果
      class DescribeResourcePermissionResult < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询到的资源总数
        # @type TotalCount: Integer
        # @param PermissionList: 资源权限列表
        # @type PermissionList: Array

        attr_accessor :TotalCount, :PermissionList

        def initialize(totalcount=nil, permissionlist=nil)
          @TotalCount = totalcount
          @PermissionList = permissionlist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['PermissionList'].nil?
            @PermissionList = []
            params['PermissionList'].each do |i|
              resourcepermission_tmp = ResourcePermission.new
              resourcepermission_tmp.deserialize(i)
              @PermissionList << resourcepermission_tmp
            end
          end
        end
      end

      # DescribeSafeRule请求参数结构体
      class DescribeSafeRuleRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param CollectionName: 集合名称
        # @type CollectionName: String
        # @param WxAppId: 微信AppId，微信必传
        # @type WxAppId: String

        attr_accessor :EnvId, :CollectionName, :WxAppId

        def initialize(envid=nil, collectionname=nil, wxappid=nil)
          @EnvId = envid
          @CollectionName = collectionname
          @WxAppId = wxappid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @CollectionName = params['CollectionName']
          @WxAppId = params['WxAppId']
        end
      end

      # DescribeSafeRule返回参数结构体
      class DescribeSafeRuleResponse < TencentCloud::Common::AbstractModel
        # @param Rule: 规则内容
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rule: String
        # @param AclTag: 权限标签。包含以下取值：
        # <li> READONLY：所有用户可读，仅创建者和管理员可写</li>
        # <li> PRIVATE：仅创建者及管理员可读写</li>
        # <li> ADMINWRITE：所有用户可读，仅管理员可写</li>
        # <li> ADMINONLY：仅管理员可读写</li>
        # <li> CUSTOM：自定义安全规则</li>
        # @type AclTag: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Rule, :AclTag, :RequestId

        def initialize(rule=nil, acltag=nil, requestid=nil)
          @Rule = rule
          @AclTag = acltag
          @RequestId = requestid
        end

        def deserialize(params)
          @Rule = params['Rule']
          @AclTag = params['AclTag']
          @RequestId = params['RequestId']
        end
      end

      # DescribeStaticStore请求参数结构体
      class DescribeStaticStoreRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DescribeStaticStore返回参数结构体
      class DescribeStaticStoreResponse < TencentCloud::Common::AbstractModel
        # @param Data: 静态托管资源信息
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
              staticstoreinfo_tmp = StaticStoreInfo.new
              staticstoreinfo_tmp.deserialize(i)
              @Data << staticstoreinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTable请求参数结构体
      class DescribeTableRequest < TencentCloud::Common::AbstractModel
        # @param TableName: 表名
        # @type TableName: String
        # @param Tag: FlecDB实例ID
        # @type Tag: String
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param MongoConnector: MongoDB连接器配置
        # @type MongoConnector: :class:`Tencentcloud::Tcb.v20180608.models.MongoConnector`

        attr_accessor :TableName, :Tag, :EnvId, :MongoConnector

        def initialize(tablename=nil, tag=nil, envid=nil, mongoconnector=nil)
          @TableName = tablename
          @Tag = tag
          @EnvId = envid
          @MongoConnector = mongoconnector
        end

        def deserialize(params)
          @TableName = params['TableName']
          @Tag = params['Tag']
          @EnvId = params['EnvId']
          unless params['MongoConnector'].nil?
            @MongoConnector = MongoConnector.new
            @MongoConnector.deserialize(params['MongoConnector'])
          end
        end
      end

      # DescribeTable返回参数结构体
      class DescribeTableResponse < TencentCloud::Common::AbstractModel
        # @param Indexes: 索引相关信息
        # @type Indexes: Array
        # @param IndexNum: 索引个数
        # @type IndexNum: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Indexes, :IndexNum, :RequestId

        def initialize(indexes=nil, indexnum=nil, requestid=nil)
          @Indexes = indexes
          @IndexNum = indexnum
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Indexes'].nil?
            @Indexes = []
            params['Indexes'].each do |i|
              indexinfo_tmp = IndexInfo.new
              indexinfo_tmp.deserialize(i)
              @Indexes << indexinfo_tmp
            end
          end
          @IndexNum = params['IndexNum']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTables请求参数结构体
      class DescribeTablesRequest < TencentCloud::Common::AbstractModel
        # @param MgoLimit: 分页条件
        # @type MgoLimit: Integer
        # @param Tag: 实例ID
        # @type Tag: String
        # @param MgoOffset: 分页条件
        # @type MgoOffset: Integer
        # @param EnvId: 环境id
        # @type EnvId: String
        # @param MongoConnector: MongoConnector
        # @type MongoConnector: :class:`Tencentcloud::Tcb.v20180608.models.MongoConnector`
        # @param TableNames: 指定表名过滤，为空时返回所有表
        # @type TableNames: Array

        attr_accessor :MgoLimit, :Tag, :MgoOffset, :EnvId, :MongoConnector, :TableNames

        def initialize(mgolimit=nil, tag=nil, mgooffset=nil, envid=nil, mongoconnector=nil, tablenames=nil)
          @MgoLimit = mgolimit
          @Tag = tag
          @MgoOffset = mgooffset
          @EnvId = envid
          @MongoConnector = mongoconnector
          @TableNames = tablenames
        end

        def deserialize(params)
          @MgoLimit = params['MgoLimit']
          @Tag = params['Tag']
          @MgoOffset = params['MgoOffset']
          @EnvId = params['EnvId']
          unless params['MongoConnector'].nil?
            @MongoConnector = MongoConnector.new
            @MongoConnector.deserialize(params['MongoConnector'])
          end
          @TableNames = params['TableNames']
        end
      end

      # DescribeTables返回参数结构体
      class DescribeTablesResponse < TencentCloud::Common::AbstractModel
        # @param Tables: 表信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tables: Array
        # @param Pager: 分页信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Pager: :class:`Tencentcloud::Tcb.v20180608.models.Pager`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tables, :Pager, :RequestId

        def initialize(tables=nil, pager=nil, requestid=nil)
          @Tables = tables
          @Pager = pager
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tables'].nil?
            @Tables = []
            params['Tables'].each do |i|
              tableinfo_tmp = TableInfo.new
              tableinfo_tmp.deserialize(i)
              @Tables << tableinfo_tmp
            end
          end
          unless params['Pager'].nil?
            @Pager = Pager.new
            @Pager.deserialize(params['Pager'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTaskResult请求参数结构体
      class DescribeTaskResultRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境 ID。查询 PGDump 任务时，所有状态均须提供且与任务环境一致，用于验证调用方环境归属。环境隔离或销毁后，仍可在归档保留期内查询历史任务及下载文件。</p>
        # @type EnvId: String
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String

        attr_accessor :EnvId, :TaskId

        def initialize(envid=nil, taskid=nil)
          @EnvId = envid
          @TaskId = taskid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @TaskId = params['TaskId']
        end
      end

      # DescribeTaskResult返回参数结构体
      class DescribeTaskResultResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String
        # @param TaskType: <p>任务类型</p><p>枚举值：</p><ul><li>PGUserMigration： PG Migrate 任务</li><li>PGDump： PG 数据库整库导出任务</li></ul>
        # @type TaskType: String
        # @param Status: <p>任务状态</p><p>枚举值：</p><ul><li>Failed： 失败</li><li>Succeed： 成功</li><li>Accepted： 已接收</li><li>Running： 运行中</li><li>Pending： 已受理，等待工作流启动</li></ul>
        # @type Status: String
        # @param Phase: <p>任务当前执行步骤。PGDump 任务可能为 Queued（排队）、Preparing（准备）、Dumping（导出）、Validating（校验）、Uploading（上传）、Finalizing（收尾）、Completed（完成）；其他任务的步骤由任务类型决定。</p>
        # @type Phase: String
        # @param Reason: <p>失败原因。PGDump 任务返回稳定业务码：PGDumpPermissionDenied、PGDumpToolVersionMismatch、PGDumpSizeExceeded、PGDumpTimeout、PGDumpProcessFailed、PGDumpUploadFailed、PGDumpSourceChanged；成功时为空。其他任务按原有失败原因返回。</p>
        # @type Reason: String
        # @param CreatedAt: <p>创建时间</p><p>参数格式：2026-05-26T11:26:14+08:00</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>最后更新时间</p><p>参数格式：2026-05-26T11:26:14+08:00</p>
        # @type UpdatedAt: String
        # @param Params: <p>任务参数键值对列表，Value 均为字符串。PGDump 成功任务包含 file_name（文件名）、file_size_bytes（字节数）、checksum_sha256（SHA256）、source_db_version（源库版本）、dump_tool_version（工具版本）、file_expires_at（RFC3339 过期时间）。文件未过期且对象存在时返回 download_url；URL 过期后可重新查询，勿记录或持久化签名 URL。仅对象确认缺失时返回 file_missing=true；文件过期不返回下载 URL。归档查询或签名临时故障返回系统错误，任务终态不变。</p>
        # @type Params: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :TaskType, :Status, :Phase, :Reason, :CreatedAt, :UpdatedAt, :Params, :RequestId

        def initialize(taskid=nil, tasktype=nil, status=nil, phase=nil, reason=nil, createdat=nil, updatedat=nil, params=nil, requestid=nil)
          @TaskId = taskid
          @TaskType = tasktype
          @Status = status
          @Phase = phase
          @Reason = reason
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @Params = params
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskType = params['TaskType']
          @Status = params['Status']
          @Phase = params['Phase']
          @Reason = params['Reason']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          unless params['Params'].nil?
            @Params = []
            params['Params'].each do |i|
              objectkv_tmp = ObjectKV.new
              objectkv_tmp.deserialize(i)
              @Params << objectkv_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserList请求参数结构体
      class DescribeUserListRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param PageNo: <p>页码，从1开始，默认1</p>
        # @type PageNo: Integer
        # @param PageSize: <p>每页数量，默认20，最大100</p>
        # @type PageSize: Integer
        # @param Name: <p>用户名，模糊查询</p>
        # @type Name: String
        # @param NickName: <p>用户昵称，模糊查询</p>
        # @type NickName: String
        # @param Phone: <p>手机号，模糊查询</p>
        # @type Phone: String
        # @param Email: <p>邮箱，模糊查询</p>
        # @type Email: String
        # @param UidList: <p>用户id列表，根据id过滤用户</p>
        # @type UidList: Array

        attr_accessor :EnvId, :PageNo, :PageSize, :Name, :NickName, :Phone, :Email, :UidList

        def initialize(envid=nil, pageno=nil, pagesize=nil, name=nil, nickname=nil, phone=nil, email=nil, uidlist=nil)
          @EnvId = envid
          @PageNo = pageno
          @PageSize = pagesize
          @Name = name
          @NickName = nickname
          @Phone = phone
          @Email = email
          @UidList = uidlist
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @PageNo = params['PageNo']
          @PageSize = params['PageSize']
          @Name = params['Name']
          @NickName = params['NickName']
          @Phone = params['Phone']
          @Email = params['Email']
          @UidList = params['UidList']
        end
      end

      # 查询用户返回结果
      class DescribeUserListResp < TencentCloud::Common::AbstractModel
        # @param Total: 用户总数
        # @type Total: Integer
        # @param UserList: 用户列表
        # @type UserList: Array

        attr_accessor :Total, :UserList

        def initialize(total=nil, userlist=nil)
          @Total = total
          @UserList = userlist
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['UserList'].nil?
            @UserList = []
            params['UserList'].each do |i|
              user_tmp = User.new
              user_tmp.deserialize(i)
              @UserList << user_tmp
            end
          end
        end
      end

      # DescribeUserList返回参数结构体
      class DescribeUserListResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>结果返回</p>
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.DescribeUserListResp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeUserListResp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DestroyEnv请求参数结构体
      class DestroyEnvRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境Id
        # @type EnvId: String
        # @param IsForce: 针对预付费 删除隔离中的环境时要传true 正常环境直接跳过隔离期删除
        # @type IsForce: Boolean
        # @param BypassCheck: 是否绕过资源检查，资源包等额外资源，默认为false，如果为true，则不检查资源是否有数据，直接删除。
        # @type BypassCheck: Boolean

        attr_accessor :EnvId, :IsForce, :BypassCheck

        def initialize(envid=nil, isforce=nil, bypasscheck=nil)
          @EnvId = envid
          @IsForce = isforce
          @BypassCheck = bypasscheck
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @IsForce = params['IsForce']
          @BypassCheck = params['BypassCheck']
        end
      end

      # DestroyEnv返回参数结构体
      class DestroyEnvResponse < TencentCloud::Common::AbstractModel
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

      # DestroyMySQL请求参数结构体
      class DestroyMySQLRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 云开发环境ID
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DestroyMySQL返回参数结构体
      class DestroyMySQLResponse < TencentCloud::Common::AbstractModel
        # @param Data: 销毁结果
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.DestroyMySQLResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DestroyMySQLResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 销毁 Mysql 结果
      class DestroyMySQLResult < TencentCloud::Common::AbstractModel
        # @param IsSuccess: 是否成功
        # @type IsSuccess: Boolean
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param TaskName: 任务名
        # @type TaskName: String

        attr_accessor :IsSuccess, :TaskId, :TaskName

        def initialize(issuccess=nil, taskid=nil, taskname=nil)
          @IsSuccess = issuccess
          @TaskId = taskid
          @TaskName = taskname
        end

        def deserialize(params)
          @IsSuccess = params['IsSuccess']
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
        end
      end

      # DestroyPlatformEnv请求参数结构体
      class DestroyPlatformEnvRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # DestroyPlatformEnv返回参数结构体
      class DestroyPlatformEnvResponse < TencentCloud::Common::AbstractModel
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

      # DestroyStaticStore请求参数结构体
      class DestroyStaticStoreRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param CdnDomain: cdn域名
        # @type CdnDomain: String

        attr_accessor :EnvId, :CdnDomain

        def initialize(envid=nil, cdndomain=nil)
          @EnvId = envid
          @CdnDomain = cdndomain
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @CdnDomain = params['CdnDomain']
        end
      end

      # DestroyStaticStore返回参数结构体
      class DestroyStaticStoreResponse < TencentCloud::Common::AbstractModel
        # @param Result: 条件任务结果(succ/fail)
        # @type Result: String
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

      # DownloadFunction请求参数结构体
      class DownloadFunctionRequest < TencentCloud::Common::AbstractModel
        # @param FunctionName: <p>函数的名称</p>
        # @type FunctionName: String
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Qualifier: <p>函数的版本</p>
        # @type Qualifier: String

        attr_accessor :FunctionName, :EnvId, :Qualifier

        def initialize(functionname=nil, envid=nil, qualifier=nil)
          @FunctionName = functionname
          @EnvId = envid
          @Qualifier = qualifier
        end

        def deserialize(params)
          @FunctionName = params['FunctionName']
          @EnvId = params['EnvId']
          @Qualifier = params['Qualifier']
        end
      end

      # DownloadFunction返回参数结构体
      class DownloadFunctionResponse < TencentCloud::Common::AbstractModel
        # @param SCFErrorCode: <p>调用SCF报错的错误码</p>
        # @type SCFErrorCode: String
        # @param SCFErrorMsg: <p>调用SCF报错的错误信息</p>
        # @type SCFErrorMsg: String
        # @param Url: <p>返回的不跨域url</p>
        # @type Url: String
        # @param CodeSha256: <p>函数的SHA256编码</p>
        # @type CodeSha256: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SCFErrorCode, :SCFErrorMsg, :Url, :CodeSha256, :RequestId

        def initialize(scferrorcode=nil, scferrormsg=nil, url=nil, codesha256=nil, requestid=nil)
          @SCFErrorCode = scferrorcode
          @SCFErrorMsg = scferrormsg
          @Url = url
          @CodeSha256 = codesha256
          @RequestId = requestid
        end

        def deserialize(params)
          @SCFErrorCode = params['SCFErrorCode']
          @SCFErrorMsg = params['SCFErrorMsg']
          @Url = params['Url']
          @CodeSha256 = params['CodeSha256']
          @RequestId = params['RequestId']
        end
      end

      # 本类型用于UpdateTable接口中描述待删除索引信息
      class DropIndex < TencentCloud::Common::AbstractModel
        # @param IndexName: 索引名称
        # @type IndexName: String

        attr_accessor :IndexName

        def initialize(indexname=nil)
          @IndexName = indexname
        end

        def deserialize(params)
          @IndexName = params['IndexName']
        end
      end

      # 同[EipConfigOut](https://document.capi.woa.com/document/product/583/17244#EipConfigOut)
      class EipConfig < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # 同[EipOutConfig](https://document.capi.woa.com/document/product/583/17244#EipOutConfig)
      class EipOutConfig < TencentCloud::Common::AbstractModel
        # @param EipFixed: <p>是否固定 EIP</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EipFixed: String
        # @param Eips: <p>EIP 列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Eips: Array

        attr_accessor :EipFixed, :Eips

        def initialize(eipfixed=nil, eips=nil)
          @EipFixed = eipfixed
          @Eips = eips
        end

        def deserialize(params)
          @EipFixed = params['EipFixed']
          @Eips = params['Eips']
        end
      end

      # 邮箱登录配置
      class EmailProviderConfig < TencentCloud::Common::AbstractModel
        # @param SmtpConfig: <p>smtp配置</p>
        # @type SmtpConfig: :class:`Tencentcloud::Tcb.v20180608.models.EmailSmtpConfig`
        # @param On: <p>可选：TRUE，FALSE，如果On为TRUE，则表示采用默认代发。</p>
        # @type On: String
        # @param TemplateConfig: <p>邮件模板配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TemplateConfig: :class:`Tencentcloud::Tcb.v20180608.models.EmailTemplateConfig`

        attr_accessor :SmtpConfig, :On, :TemplateConfig

        def initialize(smtpconfig=nil, on=nil, templateconfig=nil)
          @SmtpConfig = smtpconfig
          @On = on
          @TemplateConfig = templateconfig
        end

        def deserialize(params)
          unless params['SmtpConfig'].nil?
            @SmtpConfig = EmailSmtpConfig.new
            @SmtpConfig.deserialize(params['SmtpConfig'])
          end
          @On = params['On']
          unless params['TemplateConfig'].nil?
            @TemplateConfig = EmailTemplateConfig.new
            @TemplateConfig.deserialize(params['TemplateConfig'])
          end
        end
      end

      # 邮箱smtp配置
      class EmailSmtpConfig < TencentCloud::Common::AbstractModel
        # @param SenderAddress: 邮件发送者的邮箱地址，即收件人看到的发件人地址。需为有效的邮箱格式，且须与 SMTP 服务器的授权账号一致，否则可能被邮件服务商拒绝发送。例如：abc@example.com
        # @type SenderAddress: String
        # @param ServerHost: SMTP 邮件服务器的域名或 IP 地址，用于建立邮件发送连接。不同邮件服务商的 SMTP 地址不同，例如 QQ 邮箱为 smtp.qq.com，Gmail 为 smtp.gmail.com，请以实际服务商提供的地址为准。
        # @type ServerHost: String
        # @param ServerPort: SMTP 邮件服务器的端口号，需与所选安全模式（SecurityMode）匹配。常用端口：465（SSL 加密）、587（STARTTLS 加密）、25（无加密，不推荐）。建议优先使用 465 或 587 以保障传输安全。
        # @type ServerPort: Integer
        # @param AccountUsername: SMTP 服务器的登录账号，通常为发件人的完整邮箱地址。部分邮件服务商支持使用独立的 SMTP 授权账号，请以实际服务商的要求为准。
        # @type AccountUsername: String
        # @param AccountPassword: SMTP 服务器的登录密码。注意：部分邮件服务商（如 QQ 邮箱、163 邮箱）不支持直接使用账号登录密码，需在邮箱设置中开启 SMTP 服务并生成专用的授权码，请以实际服务商的要求为准。
        # @type AccountPassword: String
        # @param SecurityMode: SMTP 连接的加密模式，用于保障邮件传输安全。可选值：AUTO（自动选择，优先使用安全连接）、SSL（全程 SSL/TLS 加密，通常配合端口 465 使用）、STARTSSL（通过 STARTTLS 命令升级为加密连接，通常配合端口 587 使用）、NO_SSL（不使用加密，仅建议在内网或测试环境中使用）。推荐使用 AUTO 或 SSL 以确保传输安全。
        # @type SecurityMode: String

        attr_accessor :SenderAddress, :ServerHost, :ServerPort, :AccountUsername, :AccountPassword, :SecurityMode

        def initialize(senderaddress=nil, serverhost=nil, serverport=nil, accountusername=nil, accountpassword=nil, securitymode=nil)
          @SenderAddress = senderaddress
          @ServerHost = serverhost
          @ServerPort = serverport
          @AccountUsername = accountusername
          @AccountPassword = accountpassword
          @SecurityMode = securitymode
        end

        def deserialize(params)
          @SenderAddress = params['SenderAddress']
          @ServerHost = params['ServerHost']
          @ServerPort = params['ServerPort']
          @AccountUsername = params['AccountUsername']
          @AccountPassword = params['AccountPassword']
          @SecurityMode = params['SecurityMode']
        end
      end

      # 邮件模板配置
      class EmailTemplateConfig < TencentCloud::Common::AbstractModel
        # @param RegisterSignIn: <p>注册登录模板</p><p>入参限制：模板中必须包含{{.VerificationCode}}变量，用于邮件中验证码的展示，可选变量有{{.Usage}}、{{.ExpireMinutes}}、{{.Email}}。邮件模板中禁止包含 script、javascript、onclick、onload、iframe、link 标签及 CSS expression、CSS url() 等</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegisterSignIn: :class:`Tencentcloud::Tcb.v20180608.models.LocalizedTemplate`
        # @param DefaultTpl: <p>默认模板</p><p>入参限制：模板中必须包含{{.VerificationCode}}变量，用于邮件中验证码的展示，可选变量有{{.Usage}}、{{.ExpireMinutes}}、{{.Email}}。邮件模板中禁止包含 script、javascript、onclick、onload、iframe、link 标签及 CSS expression、CSS url() 等</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultTpl: :class:`Tencentcloud::Tcb.v20180608.models.LocalizedTemplate`

        attr_accessor :RegisterSignIn, :DefaultTpl

        def initialize(registersignin=nil, defaulttpl=nil)
          @RegisterSignIn = registersignin
          @DefaultTpl = defaulttpl
        end

        def deserialize(params)
          unless params['RegisterSignIn'].nil?
            @RegisterSignIn = LocalizedTemplate.new
            @RegisterSignIn.deserialize(params['RegisterSignIn'])
          end
          unless params['DefaultTpl'].nil?
            @DefaultTpl = LocalizedTemplate.new
            @DefaultTpl.deserialize(params['DefaultTpl'])
          end
        end
      end

      # EnablePGDocumentExt请求参数结构体
      class EnablePGDocumentExtRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境 id，租户级标识信息，开通环境时产生，全局唯一</p><p>参数格式：用户自定义小写英文命名 + 随机雪花字符</p>
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # EnablePGDocumentExt返回参数结构体
      class EnablePGDocumentExtResponse < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否开启成功标记</p><p>枚举值：</p><ul><li>true： 开启成功</li><li>false： 开启失败</li></ul>
        # @type Enabled: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Enabled, :RequestId

        def initialize(enabled=nil, requestid=nil)
          @Enabled = enabled
          @RequestId = requestid
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @RequestId = params['RequestId']
        end
      end

      # 环境计费信息
      class EnvBillingInfoItem < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param PackageId: <p>tcb产品套餐ID，参考DescribePackages接口的返回值。</p>
        # @type PackageId: String
        # @param IsAutoRenew: <p>自动续费标记</p>
        # @type IsAutoRenew: Boolean
        # @param Status: <p>状态。包含以下取值：</p><li> 空字符串：初始化中</li><li> NORMAL：正常</li><li> ISOLATE：隔离</li>
        # @type Status: String
        # @param PayMode: <p>支付方式。包含以下取值：</p><li> PREPAYMENT：预付费</li><li> POSTPAID：后付费</li>
        # @type PayMode: String
        # @param IsolatedTime: <p>隔离时间，最近一次隔离的时间</p>
        # @type IsolatedTime: String
        # @param ExpireTime: <p>过期时间，套餐即将到期的时间</p>
        # @type ExpireTime: String
        # @param CreateTime: <p>创建时间，第一次接入计费方案的时间。</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间，计费信息最近一次更新的时间。</p>
        # @type UpdateTime: String
        # @param IsAlwaysFree: <p>true表示从未升级过付费版。</p>
        # @type IsAlwaysFree: Boolean
        # @param PaymentChannel: <p>付费渠道。</p><li> miniapp：小程序</li><li> qcloud：腾讯云</li>
        # @type PaymentChannel: String
        # @param OrderInfo: <p>最新的订单信息</p>
        # @type OrderInfo: :class:`Tencentcloud::Tcb.v20180608.models.OrderInfo`
        # @param FreeQuota: <p>免费配额信息。</p>
        # @type FreeQuota: String
        # @param EnableOverrun: <p>是否开启 <code>超过套餐额度部分转按量付费</code></p>
        # @type EnableOverrun: Boolean
        # @param ExtPackageType: <p>环境套餐类型</p>
        # @type ExtPackageType: String
        # @param EnvCharged: <p>是否付费期环境，可取值：yes/no。</p>
        # @type EnvCharged: String
        # @param EnvActivated: <p>是否已激活，可取值：yes/no。</p>
        # @type EnvActivated: String
        # @param EnvQps: <p>环境QPS配置信息</p>
        # @type EnvQps: :class:`Tencentcloud::Tcb.v20180608.models.QpsConfig`

        attr_accessor :EnvId, :PackageId, :IsAutoRenew, :Status, :PayMode, :IsolatedTime, :ExpireTime, :CreateTime, :UpdateTime, :IsAlwaysFree, :PaymentChannel, :OrderInfo, :FreeQuota, :EnableOverrun, :ExtPackageType, :EnvCharged, :EnvActivated, :EnvQps

        def initialize(envid=nil, packageid=nil, isautorenew=nil, status=nil, paymode=nil, isolatedtime=nil, expiretime=nil, createtime=nil, updatetime=nil, isalwaysfree=nil, paymentchannel=nil, orderinfo=nil, freequota=nil, enableoverrun=nil, extpackagetype=nil, envcharged=nil, envactivated=nil, envqps=nil)
          @EnvId = envid
          @PackageId = packageid
          @IsAutoRenew = isautorenew
          @Status = status
          @PayMode = paymode
          @IsolatedTime = isolatedtime
          @ExpireTime = expiretime
          @CreateTime = createtime
          @UpdateTime = updatetime
          @IsAlwaysFree = isalwaysfree
          @PaymentChannel = paymentchannel
          @OrderInfo = orderinfo
          @FreeQuota = freequota
          @EnableOverrun = enableoverrun
          @ExtPackageType = extpackagetype
          @EnvCharged = envcharged
          @EnvActivated = envactivated
          @EnvQps = envqps
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @PackageId = params['PackageId']
          @IsAutoRenew = params['IsAutoRenew']
          @Status = params['Status']
          @PayMode = params['PayMode']
          @IsolatedTime = params['IsolatedTime']
          @ExpireTime = params['ExpireTime']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @IsAlwaysFree = params['IsAlwaysFree']
          @PaymentChannel = params['PaymentChannel']
          unless params['OrderInfo'].nil?
            @OrderInfo = OrderInfo.new
            @OrderInfo.deserialize(params['OrderInfo'])
          end
          @FreeQuota = params['FreeQuota']
          @EnableOverrun = params['EnableOverrun']
          @ExtPackageType = params['ExtPackageType']
          @EnvCharged = params['EnvCharged']
          @EnvActivated = params['EnvActivated']
          unless params['EnvQps'].nil?
            @EnvQps = QpsConfig.new
            @EnvQps.deserialize(params['EnvQps'])
          end
        end
      end

      # 环境信息
      class EnvInfo < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>账户下该环境唯一标识</p>
        # @type EnvId: String
        # @param Source: <p>环境来源。包含以下取值：</p><li>miniapp：微信小程序</li><li>qcloud ：腾讯云</li>
        # @type Source: String
        # @param Alias: <p>环境别名，要以a-z开头，不能包含 a-zA-z0-9- 以外的字符</p>
        # @type Alias: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>最后修改时间</p>
        # @type UpdateTime: String
        # @param Status: <p>环境状态。包含以下取值：</p><li>NORMAL：正常可用</li><li>UNAVAILABLE：服务不可用，可能是尚未初始化或者初始化过程中</li>
        # @type Status: String
        # @param Databases: <p>数据库列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Databases: Array
        # @param Storages: <p>存储列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Storages: Array
        # @param Functions: <p>函数列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Functions: Array
        # @param PackageId: <p>tcb产品套餐ID，参考DescribePackages接口的返回值。</p>
        # @type PackageId: String
        # @param PackageName: <p>套餐中文名称，参考DescribePackages接口的返回值。</p>
        # @type PackageName: String
        # @param LogServices: <p>云日志服务列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogServices: Array
        # @param StaticStorages: <p>静态资源信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StaticStorages: Array
        # @param IsAutoDegrade: <p>是否到期自动降为免费版</p>
        # @type IsAutoDegrade: Boolean
        # @param EnvChannel: <p>环境渠道</p>
        # @type EnvChannel: String
        # @param PayMode: <p>支付方式。包含以下取值：</p><li> prepayment：预付费</li><li> postpaid：后付费</li>
        # @type PayMode: String
        # @param IsDefault: <p>是否为默认环境</p>
        # @type IsDefault: Boolean
        # @param Region: <p>环境所属地域</p>
        # @type Region: String
        # @param Tags: <p>环境标签列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param CustomLogServices: <p>自定义日志服务</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomLogServices: Array
        # @param EnvType: <p>环境类型：baas, run, hoting, weda</p>
        # @type EnvType: String
        # @param IsDauPackage: <p>是否是dau新套餐</p>
        # @type IsDauPackage: Boolean
        # @param PackageType: <p>套餐类型:空\baas\tcbr</p>
        # @type PackageType: String
        # @param ArchitectureType: <p>架构类型</p>
        # @type ArchitectureType: String
        # @param Recycle: <p>回收标志，默认为空</p>
        # @type Recycle: String
        # @param Meta: <p>环境meta信息列表</p>
        # @type Meta: Array
        # @param PostgreSQL: <p>pg信息</p>
        # @type PostgreSQL: Array
        # @param PlatformId: <p>平台版套餐id</p>
        # @type PlatformId: String

        attr_accessor :EnvId, :Source, :Alias, :CreateTime, :UpdateTime, :Status, :Databases, :Storages, :Functions, :PackageId, :PackageName, :LogServices, :StaticStorages, :IsAutoDegrade, :EnvChannel, :PayMode, :IsDefault, :Region, :Tags, :CustomLogServices, :EnvType, :IsDauPackage, :PackageType, :ArchitectureType, :Recycle, :Meta, :PostgreSQL, :PlatformId

        def initialize(envid=nil, source=nil, _alias=nil, createtime=nil, updatetime=nil, status=nil, databases=nil, storages=nil, functions=nil, packageid=nil, packagename=nil, logservices=nil, staticstorages=nil, isautodegrade=nil, envchannel=nil, paymode=nil, isdefault=nil, region=nil, tags=nil, customlogservices=nil, envtype=nil, isdaupackage=nil, packagetype=nil, architecturetype=nil, recycle=nil, meta=nil, postgresql=nil, platformid=nil)
          @EnvId = envid
          @Source = source
          @Alias = _alias
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @Databases = databases
          @Storages = storages
          @Functions = functions
          @PackageId = packageid
          @PackageName = packagename
          @LogServices = logservices
          @StaticStorages = staticstorages
          @IsAutoDegrade = isautodegrade
          @EnvChannel = envchannel
          @PayMode = paymode
          @IsDefault = isdefault
          @Region = region
          @Tags = tags
          @CustomLogServices = customlogservices
          @EnvType = envtype
          @IsDauPackage = isdaupackage
          @PackageType = packagetype
          @ArchitectureType = architecturetype
          @Recycle = recycle
          @Meta = meta
          @PostgreSQL = postgresql
          @PlatformId = platformid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Source = params['Source']
          @Alias = params['Alias']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          unless params['Databases'].nil?
            @Databases = []
            params['Databases'].each do |i|
              databasesinfo_tmp = DatabasesInfo.new
              databasesinfo_tmp.deserialize(i)
              @Databases << databasesinfo_tmp
            end
          end
          unless params['Storages'].nil?
            @Storages = []
            params['Storages'].each do |i|
              storageinfo_tmp = StorageInfo.new
              storageinfo_tmp.deserialize(i)
              @Storages << storageinfo_tmp
            end
          end
          unless params['Functions'].nil?
            @Functions = []
            params['Functions'].each do |i|
              functioninfo_tmp = FunctionInfo.new
              functioninfo_tmp.deserialize(i)
              @Functions << functioninfo_tmp
            end
          end
          @PackageId = params['PackageId']
          @PackageName = params['PackageName']
          unless params['LogServices'].nil?
            @LogServices = []
            params['LogServices'].each do |i|
              logserviceinfo_tmp = LogServiceInfo.new
              logserviceinfo_tmp.deserialize(i)
              @LogServices << logserviceinfo_tmp
            end
          end
          unless params['StaticStorages'].nil?
            @StaticStorages = []
            params['StaticStorages'].each do |i|
              staticstorageinfo_tmp = StaticStorageInfo.new
              staticstorageinfo_tmp.deserialize(i)
              @StaticStorages << staticstorageinfo_tmp
            end
          end
          @IsAutoDegrade = params['IsAutoDegrade']
          @EnvChannel = params['EnvChannel']
          @PayMode = params['PayMode']
          @IsDefault = params['IsDefault']
          @Region = params['Region']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['CustomLogServices'].nil?
            @CustomLogServices = []
            params['CustomLogServices'].each do |i|
              clsinfo_tmp = ClsInfo.new
              clsinfo_tmp.deserialize(i)
              @CustomLogServices << clsinfo_tmp
            end
          end
          @EnvType = params['EnvType']
          @IsDauPackage = params['IsDauPackage']
          @PackageType = params['PackageType']
          @ArchitectureType = params['ArchitectureType']
          @Recycle = params['Recycle']
          unless params['Meta'].nil?
            @Meta = []
            params['Meta'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Meta << kvpair_tmp
            end
          end
          unless params['PostgreSQL'].nil?
            @PostgreSQL = []
            params['PostgreSQL'].each do |i|
              postgresqlinfo_tmp = PostgreSQLInfo.new
              postgresqlinfo_tmp.deserialize(i)
              @PostgreSQL << postgresqlinfo_tmp
            end
          end
          @PlatformId = params['PlatformId']
        end
      end

      # EnvInfo，环境详细信息（公司内部版）
      class EnvInfoInner < TencentCloud::Common::AbstractModel
        # @param CircleEndTime: <p>当前周期结束时间</p>
        # @type CircleEndTime: String

        attr_accessor :CircleEndTime

        def initialize(circleendtime=nil)
          @CircleEndTime = circleendtime
        end

        def deserialize(params)
          @CircleEndTime = params['CircleEndTime']
        end
      end

      # 模块内资源点用量及原始用量数据结构
      class EnvPkgCreditsUsage < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Module: <p>模块</p>
        # @type Module: String
        # @param CreditsValue: <p>module总资源点用量</p>
        # @type CreditsValue: Float
        # @param MetricUsageDetail: <p>指标用量明细</p>
        # @type MetricUsageDetail: Array
        # @param DeductValue: <p>资源点套餐内用量</p>
        # @type DeductValue: Float
        # @param PackageDeductValue: <p>资源点资源包用量</p>
        # @type PackageDeductValue: Float
        # @param ReportValue: <p>资源点按量用量</p>
        # @type ReportValue: Float

        attr_accessor :EnvId, :Module, :CreditsValue, :MetricUsageDetail, :DeductValue, :PackageDeductValue, :ReportValue

        def initialize(envid=nil, _module=nil, creditsvalue=nil, metricusagedetail=nil, deductvalue=nil, packagedeductvalue=nil, reportvalue=nil)
          @EnvId = envid
          @Module = _module
          @CreditsValue = creditsvalue
          @MetricUsageDetail = metricusagedetail
          @DeductValue = deductvalue
          @PackageDeductValue = packagedeductvalue
          @ReportValue = reportvalue
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Module = params['Module']
          @CreditsValue = params['CreditsValue']
          unless params['MetricUsageDetail'].nil?
            @MetricUsageDetail = []
            params['MetricUsageDetail'].each do |i|
              metricusage_tmp = MetricUsage.new
              metricusage_tmp.deserialize(i)
              @MetricUsageDetail << metricusage_tmp
            end
          end
          @DeductValue = params['DeductValue']
          @PackageDeductValue = params['PackageDeductValue']
          @ReportValue = params['ReportValue']
        end
      end

      # 同[Environment](https://document.capi.woa.com/document/product/583/17244#Environment)
      class EnvironmentOut < TencentCloud::Common::AbstractModel
        # @param Variables: <p>环境变量数组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Variables: Array

        attr_accessor :Variables

        def initialize(variables=nil)
          @Variables = variables
        end

        def deserialize(params)
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
        end
      end

      # ExecutePGSql请求参数结构体
      class ExecutePGSqlRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境ID</p>
        # @type EnvId: String
        # @param Sql: <p>要执行的SQL语句</p>
        # @type Sql: String
        # @param Role: <p>指定 role 执行 SQL</p>
        # @type Role: String

        attr_accessor :EnvId, :Sql, :Role

        def initialize(envid=nil, sql=nil, role=nil)
          @EnvId = envid
          @Sql = sql
          @Role = role
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Sql = params['Sql']
          @Role = params['Role']
        end
      end

      # ExecutePGSql返回参数结构体
      class ExecutePGSqlResponse < TencentCloud::Common::AbstractModel
        # @param AffectedRows: <p>影响行数</p>
        # @type AffectedRows: Integer
        # @param Columns: <p>字段名列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Columns: Array
        # @param ColumnTypes: <p>字段类型名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColumnTypes: Array
        # @param Rows: <p>数据行。每一行数据都是一个JSON串，将JSON进行反序列化将得到了每列的值。值可能是 null 或者 字符串，如果是 null 说明该列的值为 &lt;null&gt;，如果是字符串则为该列的值的字符串表示形式。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rows: Array
        # @param ExecutionTimeMs: <p>SQL执行耗时</p><p>单位：毫秒</p>
        # @type ExecutionTimeMs: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AffectedRows, :Columns, :ColumnTypes, :Rows, :ExecutionTimeMs, :RequestId

        def initialize(affectedrows=nil, columns=nil, columntypes=nil, rows=nil, executiontimems=nil, requestid=nil)
          @AffectedRows = affectedrows
          @Columns = columns
          @ColumnTypes = columntypes
          @Rows = rows
          @ExecutionTimeMs = executiontimems
          @RequestId = requestid
        end

        def deserialize(params)
          @AffectedRows = params['AffectedRows']
          @Columns = params['Columns']
          @ColumnTypes = params['ColumnTypes']
          @Rows = params['Rows']
          @ExecutionTimeMs = params['ExecutionTimeMs']
          @RequestId = params['RequestId']
        end
      end

      # 外部存储。
      # 标识该存储介质，并非由云开发CloudBase创建，而是绑定的其他存储介质。
      # 目前仅支持 [腾讯云-对象存储](https://cloud.tencent.com/document/product/436)。
      class ExternalStorage < TencentCloud::Common::AbstractModel
        # @param BucketName: 桶名。
        # 当 Provider=cos 时，表示腾讯云对象存储桶。
        # @type BucketName: String
        # @param Region: Bucket所属地域。
        # 当 Provider=cos 时，表示腾讯云对象存储桶的所属地域。
        # @type Region: String
        # @param BasePath: 基础路径。
        # 绑定之后，用户访问云存储内的文件，后台会自动以BasePath作为前缀，拼接到所访问的文件中。
        # 例如：
        #   BasePath=my-cloudbase-path ， 当用户访问云存储内的 /tencentcloud.png 时，实际访问的完整路径是：/my-cloudbase-path/tencentcloud.png
        # @type BasePath: String
        # @param Enabled: 是否启用外部存储
        # @type Enabled: Boolean

        attr_accessor :BucketName, :Region, :BasePath, :Enabled

        def initialize(bucketname=nil, region=nil, basepath=nil, enabled=nil)
          @BucketName = bucketname
          @Region = region
          @BasePath = basepath
          @Enabled = enabled
        end

        def deserialize(params)
          @BucketName = params['BucketName']
          @Region = params['Region']
          @BasePath = params['BasePath']
          @Enabled = params['Enabled']
        end
      end

      # 描述键值对过滤器，用于条件过滤查询。例如过滤ID、名称、状态等
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: <p>需要过滤的字段。过滤条件数量限制为10。</p>
        # @type Name: String
        # @param Values: <p>字段的过滤值。</p>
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

      # 云函数
      class Function < TencentCloud::Common::AbstractModel
        # @param ModTime: <p>修改时间</p>
        # @type ModTime: String
        # @param AddTime: <p>创建时间</p>
        # @type AddTime: String
        # @param Runtime: <p>运行时</p>
        # @type Runtime: String
        # @param FunctionName: <p>函数名称</p>
        # @type FunctionName: String
        # @param FunctionId: <p>函数ID</p>
        # @type FunctionId: String
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param Status: <p>函数状态，状态值</p>
        # @type Status: String
        # @param StatusDesc: <p>函数状态详情</p>
        # @type StatusDesc: String
        # @param Description: <p>函数描述</p>
        # @type Description: String
        # @param Tags: <p>函数标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param Type: <p>函数类型，取值为 HTTP 或者 Event</p>
        # @type Type: String
        # @param StatusReasons: <p>函数状态失败原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StatusReasons: Array
        # @param TotalProvisionedConcurrencyMem: <p>函数所有版本预置并发内存总和</p>
        # @type TotalProvisionedConcurrencyMem: Integer
        # @param ReservedConcurrencyMem: <p>函数并发保留内存</p>
        # @type ReservedConcurrencyMem: Integer
        # @param AsyncRunEnable: <p>函数异步属性，取值 TRUE 或者 FALSE</p>
        # @type AsyncRunEnable: String
        # @param TraceEnable: <p>异步函数是否开启调用追踪，取值 TRUE 或者 FALSE</p>
        # @type TraceEnable: String

        attr_accessor :ModTime, :AddTime, :Runtime, :FunctionName, :FunctionId, :Namespace, :Status, :StatusDesc, :Description, :Tags, :Type, :StatusReasons, :TotalProvisionedConcurrencyMem, :ReservedConcurrencyMem, :AsyncRunEnable, :TraceEnable

        def initialize(modtime=nil, addtime=nil, runtime=nil, functionname=nil, functionid=nil, namespace=nil, status=nil, statusdesc=nil, description=nil, tags=nil, type=nil, statusreasons=nil, totalprovisionedconcurrencymem=nil, reservedconcurrencymem=nil, asyncrunenable=nil, traceenable=nil)
          @ModTime = modtime
          @AddTime = addtime
          @Runtime = runtime
          @FunctionName = functionname
          @FunctionId = functionid
          @Namespace = namespace
          @Status = status
          @StatusDesc = statusdesc
          @Description = description
          @Tags = tags
          @Type = type
          @StatusReasons = statusreasons
          @TotalProvisionedConcurrencyMem = totalprovisionedconcurrencymem
          @ReservedConcurrencyMem = reservedconcurrencymem
          @AsyncRunEnable = asyncrunenable
          @TraceEnable = traceenable
        end

        def deserialize(params)
          @ModTime = params['ModTime']
          @AddTime = params['AddTime']
          @Runtime = params['Runtime']
          @FunctionName = params['FunctionName']
          @FunctionId = params['FunctionId']
          @Namespace = params['Namespace']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @Description = params['Description']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @Type = params['Type']
          unless params['StatusReasons'].nil?
            @StatusReasons = []
            params['StatusReasons'].each do |i|
              statusreason_tmp = StatusReason.new
              statusreason_tmp.deserialize(i)
              @StatusReasons << statusreason_tmp
            end
          end
          @TotalProvisionedConcurrencyMem = params['TotalProvisionedConcurrencyMem']
          @ReservedConcurrencyMem = params['ReservedConcurrencyMem']
          @AsyncRunEnable = params['AsyncRunEnable']
          @TraceEnable = params['TraceEnable']
        end
      end

      # 云函数公网访问固定ip配置
      class FunctionEipConfig < TencentCloud::Common::AbstractModel
        # @param EipStatus: Eip开启状态，取值['ENABLE','DISABLE']
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EipStatus: String

        attr_accessor :EipStatus

        def initialize(eipstatus=nil)
          @EipStatus = eipstatus
        end

        def deserialize(params)
          @EipStatus = params['EipStatus']
        end
      end

      # 固定 IP 配置
      class FunctionEipConfigFixed < TencentCloud::Common::AbstractModel
        # @param EipFixed: <p>是否固定 IP，TRUE / FALSE</p>
        # @type EipFixed: String

        attr_accessor :EipFixed

        def initialize(eipfixed=nil)
          @EipFixed = eipfixed
        end

        def deserialize(params)
          @EipFixed = params['EipFixed']
        end
      end

      # 函数的环境变量参数
      class FunctionEnvironment < TencentCloud::Common::AbstractModel
        # @param Variables: 环境变量数组
        # @type Variables: Array

        attr_accessor :Variables

        def initialize(variables=nil)
          @Variables = variables
        end

        def deserialize(params)
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
        end
      end

      # 函数的信息
      class FunctionInfo < TencentCloud::Common::AbstractModel
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param Region: <p>所属地域。<br>当前支持ap-shanghai</p>
        # @type Region: String
        # @param Backend: <p>backend</p>
        # @type Backend: String

        attr_accessor :Namespace, :Region, :Backend

        def initialize(namespace=nil, region=nil, backend=nil)
          @Namespace = namespace
          @Region = region
          @Backend = backend
        end

        def deserialize(params)
          @Namespace = params['Namespace']
          @Region = params['Region']
          @Backend = params['Backend']
        end
      end

      # 云函数Layer版本
      class FunctionLayer < TencentCloud::Common::AbstractModel
        # @param LayerName: <p>层名称</p>
        # @type LayerName: String
        # @param LayerVersion: <p>层版本号</p>
        # @type LayerVersion: Integer

        attr_accessor :LayerName, :LayerVersion

        def initialize(layername=nil, layerversion=nil)
          @LayerName = layername
          @LayerVersion = layerversion
        end

        def deserialize(params)
          @LayerName = params['LayerName']
          @LayerVersion = params['LayerVersion']
        end
      end

      # 云函数公网访问配置
      class FunctionPublicNetConfig < TencentCloud::Common::AbstractModel
        # @param PublicNetStatus: 是否开启公网访问能力取值['DISABLE','ENABLE']
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicNetStatus: String
        # @param EipConfig: Eip配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EipConfig: :class:`Tencentcloud::Tcb.v20180608.models.FunctionEipConfig`

        attr_accessor :PublicNetStatus, :EipConfig

        def initialize(publicnetstatus=nil, eipconfig=nil)
          @PublicNetStatus = publicnetstatus
          @EipConfig = eipconfig
        end

        def deserialize(params)
          @PublicNetStatus = params['PublicNetStatus']
          unless params['EipConfig'].nil?
            @EipConfig = FunctionEipConfig.new
            @EipConfig.deserialize(params['EipConfig'])
          end
        end
      end

      # 触发器类型
      class FunctionTrigger < TencentCloud::Common::AbstractModel
        # @param ModTime: <p>触发器最后修改时间</p>
        # @type ModTime: String
        # @param Type: <p>触发器类型</p>
        # @type Type: String
        # @param TriggerDesc: <p>触发器详细配置</p>
        # @type TriggerDesc: String
        # @param TriggerName: <p>触发器名称</p>
        # @type TriggerName: String
        # @param AddTime: <p>触发器创建时间</p>
        # @type AddTime: String

        attr_accessor :ModTime, :Type, :TriggerDesc, :TriggerName, :AddTime

        def initialize(modtime=nil, type=nil, triggerdesc=nil, triggername=nil, addtime=nil)
          @ModTime = modtime
          @Type = type
          @TriggerDesc = triggerdesc
          @TriggerName = triggername
          @AddTime = addtime
        end

        def deserialize(params)
          @ModTime = params['ModTime']
          @Type = params['Type']
          @TriggerDesc = params['TriggerDesc']
          @TriggerName = params['TriggerName']
          @AddTime = params['AddTime']
        end
      end

      # 私有网络参数配置
      class FunctionVpcConfig < TencentCloud::Common::AbstractModel
        # @param VpcId: <p>私有网络 的 id</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网的 id</p>
        # @type SubnetId: String
        # @param SecurityGroupId: <p>安全组的 id</p>
        # @type SecurityGroupId: String

        attr_accessor :VpcId, :SubnetId, :SecurityGroupId

        def initialize(vpcid=nil, subnetid=nil, securitygroupid=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @SecurityGroupId = securitygroupid
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @SecurityGroupId = params['SecurityGroupId']
        end
      end

      # 网关版本详情
      class GatewayVersionItem < TencentCloud::Common::AbstractModel
        # @param VersionName: 版本名
        # @type VersionName: String
        # @param Weight: 版本流量权重
        # @type Weight: Integer
        # @param Status: 创建状态
        # @type Status: String
        # @param CreatedTime: 创建时间
        # @type CreatedTime: String
        # @param UpdatedTime: 更新时间
        # @type UpdatedTime: String
        # @param BuildId: 构建ID
        # @type BuildId: Integer
        # @param Remark: 备注
        # @type Remark: String
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param IsDefault: 是否默认版本
        # @type IsDefault: Boolean
        # @param CustomConfig: 网关版本自定义配置
        # @type CustomConfig: :class:`Tencentcloud::Tcb.v20180608.models.WxGatewayCustomConfig`

        attr_accessor :VersionName, :Weight, :Status, :CreatedTime, :UpdatedTime, :BuildId, :Remark, :Priority, :IsDefault, :CustomConfig

        def initialize(versionname=nil, weight=nil, status=nil, createdtime=nil, updatedtime=nil, buildid=nil, remark=nil, priority=nil, isdefault=nil, customconfig=nil)
          @VersionName = versionname
          @Weight = weight
          @Status = status
          @CreatedTime = createdtime
          @UpdatedTime = updatedtime
          @BuildId = buildid
          @Remark = remark
          @Priority = priority
          @IsDefault = isdefault
          @CustomConfig = customconfig
        end

        def deserialize(params)
          @VersionName = params['VersionName']
          @Weight = params['Weight']
          @Status = params['Status']
          @CreatedTime = params['CreatedTime']
          @UpdatedTime = params['UpdatedTime']
          @BuildId = params['BuildId']
          @Remark = params['Remark']
          @Priority = params['Priority']
          @IsDefault = params['IsDefault']
          unless params['CustomConfig'].nil?
            @CustomConfig = WxGatewayCustomConfig.new
            @CustomConfig.deserialize(params['CustomConfig'])
          end
        end
      end

      # GetFunction请求参数结构体
      class GetFunctionRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境Id</p>
        # @type EnvId: String
        # @param FunctionName: <p>函数名</p>
        # @type FunctionName: String
        # @param Qualifier: <p>函数的版本</p>
        # @type Qualifier: String
        # @param Namespace: <p>环境</p>
        # @type Namespace: String
        # @param ShowCode: <p>是否返回代码</p>
        # @type ShowCode: String

        attr_accessor :EnvId, :FunctionName, :Qualifier, :Namespace, :ShowCode

        def initialize(envid=nil, functionname=nil, qualifier=nil, namespace=nil, showcode=nil)
          @EnvId = envid
          @FunctionName = functionname
          @Qualifier = qualifier
          @Namespace = namespace
          @ShowCode = showcode
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @FunctionName = params['FunctionName']
          @Qualifier = params['Qualifier']
          @Namespace = params['Namespace']
          @ShowCode = params['ShowCode']
        end
      end

      # GetFunction返回参数结构体
      class GetFunctionResponse < TencentCloud::Common::AbstractModel
        # @param ModTime: <p>函数最后修改时间</p>
        # @type ModTime: String
        # @param CodeInfo: <p>函数代码（&gt;1M 不返回）</p>
        # @type CodeInfo: String
        # @param Description: <p>函数描述</p>
        # @type Description: String
        # @param Triggers: <p>触发器列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Triggers: Array
        # @param Handler: <p>入口函数</p>
        # @type Handler: String
        # @param CodeSize: <p>代码大小（字节）</p>
        # @type CodeSize: Integer
        # @param Timeout: <p>超时时间（秒）</p>
        # @type Timeout: Integer
        # @param FunctionVersion: <p>函数版本</p>
        # @type FunctionVersion: String
        # @param MemorySize: <p>内存大小（MB）</p>
        # @type MemorySize: Integer
        # @param Runtime: <p>运行环境</p>
        # @type Runtime: String
        # @param FunctionName: <p>函数名称</p>
        # @type FunctionName: String
        # @param VpcConfig: <p>VPC 配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcConfig: :class:`Tencentcloud::Tcb.v20180608.models.FunctionVpcConfig`
        # @param UseGpu: <p>是否使用 GPU (&quot;TRUE&quot;/&quot;FALSE&quot;)</p>
        # @type UseGpu: String
        # @param Environment: <p>环境变量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Environment: :class:`Tencentcloud::Tcb.v20180608.models.EnvironmentOut`
        # @param CodeResult: <p>代码校验结果 (&quot;success&quot;/&quot;failed&quot;)</p>
        # @type CodeResult: String
        # @param ErrNo: <p>代码错误码</p>
        # @type ErrNo: Integer
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param Role: <p>角色</p>
        # @type Role: String
        # @param InstallDependency: <p>是否自动安装依赖 (&quot;TRUE&quot;/&quot;FALSE&quot;)</p>
        # @type InstallDependency: String
        # @param Status: <p>函数状态 (&quot;Active&quot;, &quot;Inactive&quot; 等)</p>
        # @type Status: String
        # @param ClsLogsetId: <p>CLS 日志集 ID</p>
        # @type ClsLogsetId: String
        # @param ClsTopicId: <p>CLS Topic ID</p>
        # @type ClsTopicId: String
        # @param FunctionId: <p>函数 ID</p>
        # @type FunctionId: String
        # @param Tags: <p>标签列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param EipConfig: <p>EIP 配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EipConfig: :class:`Tencentcloud::Tcb.v20180608.models.EipOutConfig`
        # @param Type: <p>函数类型 (&quot;HTTP&quot; 或 &quot;Event&quot;)</p>
        # @type Type: String
        # @param L5Enable: <p>是否启用 L5 (&quot;TRUE&quot;/&quot;FALSE&quot;)</p>
        # @type L5Enable: String
        # @param Layers: <p>关联的 Layer（注意：文档字段名为 Layers）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Layers: Array
        # @param DeadLetterConfig: <p>死信队列</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeadLetterConfig: :class:`Tencentcloud::Tcb.v20180608.models.DeadLetterConfig`
        # @param AddTime: <p>函数创建时间</p>
        # @type AddTime: String
        # @param PublicNetConfig: <p>公网访问配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicNetConfig: :class:`Tencentcloud::Tcb.v20180608.models.PublicNetConfig`
        # @param OnsEnable: <p>对应scf.GetFunction接口的OnsEnable，是否启用 Ons (&quot;TRUE&quot;/&quot;FALSE&quot;)</p>
        # @type OnsEnable: String
        # @param CfsConfig: <p>对应scf.GetFunction接口的CfsConfig，文件系统配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CfsConfig: :class:`Tencentcloud::Tcb.v20180608.models.CfsConfig`
        # @param AvailableStatus: <p>计费状态 (&quot;Available&quot; 等)</p>
        # @type AvailableStatus: String
        # @param Qualifier: <p>函数版本（查询时传入的）</p>
        # @type Qualifier: String
        # @param InitTimeout: <p>初始化超时时间（秒）</p>
        # @type InitTimeout: Integer
        # @param AsyncRunEnable: <p>是否开启异步 (&quot;TRUE&quot;/&quot;FALSE&quot;)</p>
        # @type AsyncRunEnable: String
        # @param TraceEnable: <p>是否开启事件追踪 (&quot;TRUE&quot;/&quot;FALSE&quot;)</p>
        # @type TraceEnable: String
        # @param ImageConfig: <p>镜像配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageConfig: :class:`Tencentcloud::Tcb.v20180608.models.AgentRuntimeCodeImageConfig`
        # @param ProtocolType: <p>HTTP 协议类型（如 &quot;WebSockets&quot;）</p>
        # @type ProtocolType: String
        # @param ProtocolParams: <p>协议参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProtocolParams: :class:`Tencentcloud::Tcb.v20180608.models.ProtocolParams`
        # @param InstanceConcurrencyConfig: <p>单实例并发</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceConcurrencyConfig: :class:`Tencentcloud::Tcb.v20180608.models.InstanceConcurrencyConfig`
        # @param DnsCache: <p>是否开启 DNS 缓存 (&quot;TRUE&quot;/&quot;FALSE&quot;)</p>
        # @type DnsCache: String
        # @param IntranetConfig: <p>内网访问配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntranetConfig: :class:`Tencentcloud::Tcb.v20180608.models.IntranetConfigOut`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModTime, :CodeInfo, :Description, :Triggers, :Handler, :CodeSize, :Timeout, :FunctionVersion, :MemorySize, :Runtime, :FunctionName, :VpcConfig, :UseGpu, :Environment, :CodeResult, :ErrNo, :Namespace, :Role, :InstallDependency, :Status, :ClsLogsetId, :ClsTopicId, :FunctionId, :Tags, :EipConfig, :Type, :L5Enable, :Layers, :DeadLetterConfig, :AddTime, :PublicNetConfig, :OnsEnable, :CfsConfig, :AvailableStatus, :Qualifier, :InitTimeout, :AsyncRunEnable, :TraceEnable, :ImageConfig, :ProtocolType, :ProtocolParams, :InstanceConcurrencyConfig, :DnsCache, :IntranetConfig, :RequestId

        def initialize(modtime=nil, codeinfo=nil, description=nil, triggers=nil, handler=nil, codesize=nil, timeout=nil, functionversion=nil, memorysize=nil, runtime=nil, functionname=nil, vpcconfig=nil, usegpu=nil, environment=nil, coderesult=nil, errno=nil, namespace=nil, role=nil, installdependency=nil, status=nil, clslogsetid=nil, clstopicid=nil, functionid=nil, tags=nil, eipconfig=nil, type=nil, l5enable=nil, layers=nil, deadletterconfig=nil, addtime=nil, publicnetconfig=nil, onsenable=nil, cfsconfig=nil, availablestatus=nil, qualifier=nil, inittimeout=nil, asyncrunenable=nil, traceenable=nil, imageconfig=nil, protocoltype=nil, protocolparams=nil, instanceconcurrencyconfig=nil, dnscache=nil, intranetconfig=nil, requestid=nil)
          @ModTime = modtime
          @CodeInfo = codeinfo
          @Description = description
          @Triggers = triggers
          @Handler = handler
          @CodeSize = codesize
          @Timeout = timeout
          @FunctionVersion = functionversion
          @MemorySize = memorysize
          @Runtime = runtime
          @FunctionName = functionname
          @VpcConfig = vpcconfig
          @UseGpu = usegpu
          @Environment = environment
          @CodeResult = coderesult
          @ErrNo = errno
          @Namespace = namespace
          @Role = role
          @InstallDependency = installdependency
          @Status = status
          @ClsLogsetId = clslogsetid
          @ClsTopicId = clstopicid
          @FunctionId = functionid
          @Tags = tags
          @EipConfig = eipconfig
          @Type = type
          @L5Enable = l5enable
          @Layers = layers
          @DeadLetterConfig = deadletterconfig
          @AddTime = addtime
          @PublicNetConfig = publicnetconfig
          @OnsEnable = onsenable
          @CfsConfig = cfsconfig
          @AvailableStatus = availablestatus
          @Qualifier = qualifier
          @InitTimeout = inittimeout
          @AsyncRunEnable = asyncrunenable
          @TraceEnable = traceenable
          @ImageConfig = imageconfig
          @ProtocolType = protocoltype
          @ProtocolParams = protocolparams
          @InstanceConcurrencyConfig = instanceconcurrencyconfig
          @DnsCache = dnscache
          @IntranetConfig = intranetconfig
          @RequestId = requestid
        end

        def deserialize(params)
          @ModTime = params['ModTime']
          @CodeInfo = params['CodeInfo']
          @Description = params['Description']
          unless params['Triggers'].nil?
            @Triggers = []
            params['Triggers'].each do |i|
              functiontrigger_tmp = FunctionTrigger.new
              functiontrigger_tmp.deserialize(i)
              @Triggers << functiontrigger_tmp
            end
          end
          @Handler = params['Handler']
          @CodeSize = params['CodeSize']
          @Timeout = params['Timeout']
          @FunctionVersion = params['FunctionVersion']
          @MemorySize = params['MemorySize']
          @Runtime = params['Runtime']
          @FunctionName = params['FunctionName']
          unless params['VpcConfig'].nil?
            @VpcConfig = FunctionVpcConfig.new
            @VpcConfig.deserialize(params['VpcConfig'])
          end
          @UseGpu = params['UseGpu']
          unless params['Environment'].nil?
            @Environment = EnvironmentOut.new
            @Environment.deserialize(params['Environment'])
          end
          @CodeResult = params['CodeResult']
          @ErrNo = params['ErrNo']
          @Namespace = params['Namespace']
          @Role = params['Role']
          @InstallDependency = params['InstallDependency']
          @Status = params['Status']
          @ClsLogsetId = params['ClsLogsetId']
          @ClsTopicId = params['ClsTopicId']
          @FunctionId = params['FunctionId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['EipConfig'].nil?
            @EipConfig = EipOutConfig.new
            @EipConfig.deserialize(params['EipConfig'])
          end
          @Type = params['Type']
          @L5Enable = params['L5Enable']
          unless params['Layers'].nil?
            @Layers = []
            params['Layers'].each do |i|
              layerversioninfo_tmp = LayerVersionInfo.new
              layerversioninfo_tmp.deserialize(i)
              @Layers << layerversioninfo_tmp
            end
          end
          unless params['DeadLetterConfig'].nil?
            @DeadLetterConfig = DeadLetterConfig.new
            @DeadLetterConfig.deserialize(params['DeadLetterConfig'])
          end
          @AddTime = params['AddTime']
          unless params['PublicNetConfig'].nil?
            @PublicNetConfig = PublicNetConfig.new
            @PublicNetConfig.deserialize(params['PublicNetConfig'])
          end
          @OnsEnable = params['OnsEnable']
          unless params['CfsConfig'].nil?
            @CfsConfig = CfsConfig.new
            @CfsConfig.deserialize(params['CfsConfig'])
          end
          @AvailableStatus = params['AvailableStatus']
          @Qualifier = params['Qualifier']
          @InitTimeout = params['InitTimeout']
          @AsyncRunEnable = params['AsyncRunEnable']
          @TraceEnable = params['TraceEnable']
          unless params['ImageConfig'].nil?
            @ImageConfig = AgentRuntimeCodeImageConfig.new
            @ImageConfig.deserialize(params['ImageConfig'])
          end
          @ProtocolType = params['ProtocolType']
          unless params['ProtocolParams'].nil?
            @ProtocolParams = ProtocolParams.new
            @ProtocolParams.deserialize(params['ProtocolParams'])
          end
          unless params['InstanceConcurrencyConfig'].nil?
            @InstanceConcurrencyConfig = InstanceConcurrencyConfig.new
            @InstanceConcurrencyConfig.deserialize(params['InstanceConcurrencyConfig'])
          end
          @DnsCache = params['DnsCache']
          unless params['IntranetConfig'].nil?
            @IntranetConfig = IntranetConfigOut.new
            @IntranetConfig.deserialize(params['IntranetConfig'])
          end
          @RequestId = params['RequestId']
        end
      end

      # GetProviders请求参数结构体
      class GetProvidersRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境 ID，用于指定需要查询配置第三方身份源的云开发环境。
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # GetProviders返回参数结构体
      class GetProvidersResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param Data: 三方认证源列表
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              provider_tmp = Provider.new
              provider_tmp.deserialize(i)
              @Data << provider_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # HTTPService缓存动作（Type + 具体子字段的标签联合，Type 与被设置的子字段必须一一对应）
      class HTTPServiceCacheAction < TencentCloud::Common::AbstractModel
        # @param Type: <p>HTTPService 缓存动作类型</p><p>枚举值：</p><ul><li>Cache： 节点缓存 + 浏览器缓存统一动作（节点秒数 CacheTime、浏览器秒数 MaxAgeTime）</li><li>CacheKey： 仅开启EO边缘加速通道下发</li></ul>
        # @type Type: String
        # @param Cache: <p>节点缓存配置。Type=Cache 时必填</p>
        # @type Cache: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceCacheParams`
        # @param CacheKey: <p>自定义缓存键。Type=CacheKey 时必填</p>
        # @type CacheKey: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceCacheKeyParams`

        attr_accessor :Type, :Cache, :CacheKey

        def initialize(type=nil, cache=nil, cachekey=nil)
          @Type = type
          @Cache = cache
          @CacheKey = cachekey
        end

        def deserialize(params)
          @Type = params['Type']
          unless params['Cache'].nil?
            @Cache = HTTPServiceCacheParams.new
            @Cache.deserialize(params['Cache'])
          end
          unless params['CacheKey'].nil?
            @CacheKey = HTTPServiceCacheKeyParams.new
            @CacheKey.deserialize(params['CacheKey'])
          end
        end
      end

      # 自定义缓存键参数。约束：FullURLCache=on 与 QueryStringSwitch=on 互斥
      # 使用示例：
      # - 整 URL 参与缓存键：{FullURLCache: "on", QueryStringSwitch: "off"}
      # - 整 URL 不参与缓存键：{FullURLCache: "off", QueryStringSwitch: "off"}
      # - URL 路径 + 仅保留 x/y：{FullURLCache: "off", QueryStringSwitch: "on", QueryStringAction: "includeCustom", QueryStringValues: ["x", "y"]}
      # - URL 路径 + 忽略 debug：{FullURLCache: "off", QueryStringSwitch: "on", QueryStringAction: "excludeCustom", QueryStringValues: ["debug"]}
      class HTTPServiceCacheKeyParams < TencentCloud::Common::AbstractModel
        # @param FullURLCache: <p>全 URL 缓存开关</p><p>枚举值：</p><ul><li>on： 开启</li><li>off： 关闭</li></ul>
        # @type FullURLCache: String
        # @param QueryStringSwitch: <p>查询参数是否参与缓存键</p><p>枚举值：</p><ul><li>on： 开启</li><li>off： 关闭</li></ul>
        # @type QueryStringSwitch: String
        # @param QueryStringAction: <p>QueryStringSwitch=on 时必填</p><p>枚举值：</p><ul><li>includeCustom： 白名单</li><li>excludeCustom： 黑名单</li></ul>
        # @type QueryStringAction: String
        # @param QueryStringValues: <p>参数名列表</p><p>入参限制：最多 100 项，单项 1～128 字节，仅支持大小写字母、数字、下划线（_）和连字符（-）</p>
        # @type QueryStringValues: Array

        attr_accessor :FullURLCache, :QueryStringSwitch, :QueryStringAction, :QueryStringValues

        def initialize(fullurlcache=nil, querystringswitch=nil, querystringaction=nil, querystringvalues=nil)
          @FullURLCache = fullurlcache
          @QueryStringSwitch = querystringswitch
          @QueryStringAction = querystringaction
          @QueryStringValues = querystringvalues
        end

        def deserialize(params)
          @FullURLCache = params['FullURLCache']
          @QueryStringSwitch = params['QueryStringSwitch']
          @QueryStringAction = params['QueryStringAction']
          @QueryStringValues = params['QueryStringValues']
        end
      end

      # HTTPService 缓存参数（节点缓存 + 浏览器缓存共用行为模式）。
      # FollowOrigin / NoCache / (CacheTime||MaxAgeTime) 三者互斥，必须开启其一：
      # - FollowOrigin=true：节点与浏览器缓存均遵循源站；
      # - NoCache=true：节点与浏览器缓存均不缓存（Cache-Control: no-cache）；
      # - CacheTime>0 或 MaxAgeTime>0：至少设置其一，分别控制节点、浏览器缓存秒数，可独立设置。
      class HTTPServiceCacheParams < TencentCloud::Common::AbstractModel
        # @param FollowOrigin: <p>遵循源站</p>
        # @type FollowOrigin: Boolean
        # @param NoCache: <p>不缓存</p>
        # @type NoCache: Boolean
        # @param CacheTime: <p>自定义缓存时间（秒）</p><p>取值范围：[0, 31536000]</p><p>单位：秒</p>
        # @type CacheTime: Integer
        # @param MaxAgeTime: <p>浏览器缓存秒数（对应 max-age）</p><p>取值范围：[0, 31536000]</p><p>单位：秒</p>
        # @type MaxAgeTime: Integer

        attr_accessor :FollowOrigin, :NoCache, :CacheTime, :MaxAgeTime

        def initialize(followorigin=nil, nocache=nil, cachetime=nil, maxagetime=nil)
          @FollowOrigin = followorigin
          @NoCache = nocache
          @CacheTime = cachetime
          @MaxAgeTime = maxagetime
        end

        def deserialize(params)
          @FollowOrigin = params['FollowOrigin']
          @NoCache = params['NoCache']
          @CacheTime = params['CacheTime']
          @MaxAgeTime = params['MaxAgeTime']
        end
      end

      # 清除任务详情
      class HTTPServiceCachePurgeTask < TencentCloud::Common::AbstractModel
        # @param CacheType: <p>缓存类型</p><p>枚举值：</p><ul><li>EO： EO</li><li>TCBCDN： 云开发cdn</li></ul><p>默认值：EO</p>
        # @type CacheType: String
        # @param TaskId: <p>任务id</p>
        # @type TaskId: String
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>PROCESSING： 处理中</li><li>SUCCESS： 成功</li><li>FAILED： 失败</li><li>TIMEOUT： 超时</li><li>CANCELED： 取消</li></ul>
        # @type Status: String
        # @param PurgeType: <p>刷新类型</p><p>枚举值：</p><ul><li>PURGE_URL： URL 刷新</li><li>PURGE_PREFIX： 目录刷新</li><li>PURGE_HOST： Hostname 刷新</li></ul>
        # @type PurgeType: String
        # @param Method: <p>清除缓存分为直接删除和标记过期两种方式。URL 类型默认为“直接删除”，其它清除类型默认为“标记过期”</p><p>枚举值：</p><ul><li>INVALIDATE： 标记过期：节点缓存标记为过期，用户请求时回源校验，源站 304 则复用，200 则更新</li><li>DELETE： 直接删除：从节点直接删除缓存，用户下次请求强制回源拉新</li></ul>
        # @type Method: String
        # @param Targets: <p>刷新目标列表（URL / 前缀 / host）</p>
        # @type Targets: Array
        # @param FailReason: <p>失败原因</p>
        # @type FailReason: String
        # @param CreateTime: <p>任务创建时间</p><p>参数格式：格式 YYYY-MM-DDTHH:mm:ss±HH:mmZ，时区为 UTC+0</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>任务更新时间</p><p>参数格式：格式 YYYY-MM-DDTHH:mm:ss±HH:mmZ，时区为 UTC+0</p>
        # @type UpdateTime: String

        attr_accessor :CacheType, :TaskId, :Status, :PurgeType, :Method, :Targets, :FailReason, :CreateTime, :UpdateTime

        def initialize(cachetype=nil, taskid=nil, status=nil, purgetype=nil, method=nil, targets=nil, failreason=nil, createtime=nil, updatetime=nil)
          @CacheType = cachetype
          @TaskId = taskid
          @Status = status
          @PurgeType = purgetype
          @Method = method
          @Targets = targets
          @FailReason = failreason
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @CacheType = params['CacheType']
          @TaskId = params['TaskId']
          @Status = params['Status']
          @PurgeType = params['PurgeType']
          @Method = params['Method']
          @Targets = params['Targets']
          @FailReason = params['FailReason']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # HTTPService 缓存规则条目
      class HTTPServiceCacheRule < TencentCloud::Common::AbstractModel
        # @param Description: <p>自定义描述，最多 128 字节</p>
        # @type Description: String
        # @param Enable: <p>规则开关：nil/true 启用，false 禁用</p>
        # @type Enable: Boolean
        # @param Condition: <p>HTTPService 规则匹配条件（必填）</p>
        # @type Condition: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceRuleCondition`
        # @param Actions: <p>HTTPService 缓存动作列表，同一规则内相同 Type 至多一个</p>
        # @type Actions: Array

        attr_accessor :Description, :Enable, :Condition, :Actions

        def initialize(description=nil, enable=nil, condition=nil, actions=nil)
          @Description = description
          @Enable = enable
          @Condition = condition
          @Actions = actions
        end

        def deserialize(params)
          @Description = params['Description']
          @Enable = params['Enable']
          unless params['Condition'].nil?
            @Condition = HTTPServiceRuleCondition.new
            @Condition.deserialize(params['Condition'])
          end
          unless params['Actions'].nil?
            @Actions = []
            params['Actions'].each do |i|
              httpservicecacheaction_tmp = HTTPServiceCacheAction.new
              httpservicecacheaction_tmp.deserialize(i)
              @Actions << httpservicecacheaction_tmp
            end
          end
        end
      end

      # HTTPService 缓存配置（域名维度）
      class HTTPServiceCacheSet < TencentCloud::Common::AbstractModel
        # @param Rules: <p>HTTPService 缓存配置列表。Rules 按数组顺序为优先级顺序，Rules[n-1] 优先级最高</p>
        # @type Rules: Array

        attr_accessor :Rules

        def initialize(rules=nil)
          @Rules = rules
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              httpservicecacherule_tmp = HTTPServiceCacheRule.new
              httpservicecacherule_tmp.deserialize(i)
              @Rules << httpservicecacherule_tmp
            end
          end
        end
      end

      # 查询HTTP访问服务输出的域名信息，每个域名内包含所有路由信息
      class HTTPServiceDomain < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名</p>
        # @type Domain: String
        # @param DomainType: <p>域名类型。 HTTPSERVICE: HTTP访问服务，CBR: 云托管服务，ANYSERVICE: 任意服务，AI_AGENT: AI agent，VM: 主机，INTEGRATION_CALLBACK: 集成回调</p>
        # @type DomainType: String
        # @param AccessType: <p>绑定类型。默认DIRECT。DIRECT: 直连到HTTP访问服务， CDN: 接入云开发CDN，CUSTOM: 自定义接入类型（其他CDN或者WAF）</p><p>枚举值：</p><ul><li>DIRECT： 直连到HTTP访问服务</li><li>CDN： 接入云开发CDN（即将下线）</li><li>EO： 接入云开发EdgeOne</li><li>CUSTOM： 自定义接入类型（其他CDN或者WAF）</li><li>NONE： 不接入，当使用泛域名接入时，可通过NONE来接入子域名，子域名证书及协议继承泛域名</li></ul><p>默认值：DIRECT</p>
        # @type AccessType: String
        # @param CertId: <p>证书ID。当前账户下SSL平台的证书ID</p>
        # @type CertId: String
        # @param Protocol: <p>协议类型。默认HTTP_AND_HTTPS。HTTP_AND_HTTPS: 同时开启http和https，HTTP_TO_HTTPS: http重定向成https，HTTPS_TO_HTTP: https重定向成http。如果未配置证书无法访问https或者进行重定向</p>
        # @type Protocol: String
        # @param Cname: <p>配置DNS解析的CNAME。根据AccessType返回不同的CNAME值。</p>
        # @type Cname: String
        # @param IsDefault: <p>是否是默认域名</p>
        # @type IsDefault: Boolean
        # @param Enable: <p>域名开启状态</p>
        # @type Enable: Boolean
        # @param Status: <p>状态。</p><p>枚举值：</p><ul><li>PROCESSING： 处理中</li><li>FAIL： 失败</li><li>EO_PENDING_VERIFICATION： 待验证edgeone归属权</li><li>SUCCESS： 成功</li></ul>
        # @type Status: String
        # @param DNSStatus: <p>DNS解析状态</p><p>枚举值：</p><ul><li>OK： 正常，命中目标 cname</li><li>EMPTY： 解析为空，域名尚未配置 CNAME 或未生效</li><li>INVALID： 异常，解析到其他非目标地址</li></ul>
        # @type DNSStatus: String
        # @param PlatformCnameDNSStatus: <p>是否CNAME到平台任一网关入口，默认接入/CDN/EO，不含CustomCname</p><p>枚举值：</p><ul><li>EMPTY： 解析为空</li><li>OK： 命中</li><li>INVALID：  解析到其他非目标地址</li></ul>
        # @type PlatformCnameDNSStatus: String
        # @param Routes: <p>HTTP访问服务路由信息</p>
        # @type Routes: Array
        # @param Extension: <p>扩展字段，内部包含headers处理等</p>
        # @type Extension: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceExtension`
        # @param CreateTime: <p>域名创建时间，格式  YYYY-MM-DDTHH:mm:ss±HH:mm，时区为 UTC+8</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>域名更新时间，格式  YYYY-MM-DDTHH:mm:ss±HH:mm，时区为 UTC+8</p>
        # @type UpdateTime: String

        attr_accessor :Domain, :DomainType, :AccessType, :CertId, :Protocol, :Cname, :IsDefault, :Enable, :Status, :DNSStatus, :PlatformCnameDNSStatus, :Routes, :Extension, :CreateTime, :UpdateTime

        def initialize(domain=nil, domaintype=nil, accesstype=nil, certid=nil, protocol=nil, cname=nil, isdefault=nil, enable=nil, status=nil, dnsstatus=nil, platformcnamednsstatus=nil, routes=nil, extension=nil, createtime=nil, updatetime=nil)
          @Domain = domain
          @DomainType = domaintype
          @AccessType = accesstype
          @CertId = certid
          @Protocol = protocol
          @Cname = cname
          @IsDefault = isdefault
          @Enable = enable
          @Status = status
          @DNSStatus = dnsstatus
          @PlatformCnameDNSStatus = platformcnamednsstatus
          @Routes = routes
          @Extension = extension
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Domain = params['Domain']
          @DomainType = params['DomainType']
          @AccessType = params['AccessType']
          @CertId = params['CertId']
          @Protocol = params['Protocol']
          @Cname = params['Cname']
          @IsDefault = params['IsDefault']
          @Enable = params['Enable']
          @Status = params['Status']
          @DNSStatus = params['DNSStatus']
          @PlatformCnameDNSStatus = params['PlatformCnameDNSStatus']
          unless params['Routes'].nil?
            @Routes = []
            params['Routes'].each do |i|
              httpserviceroute_tmp = HTTPServiceRoute.new
              httpserviceroute_tmp.deserialize(i)
              @Routes << httpserviceroute_tmp
            end
          end
          unless params['Extension'].nil?
            @Extension = HTTPServiceExtension.new
            @Extension.deserialize(params['Extension'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 创建或修改HTTP访问服务输入的域名信息，修改HTTP访问服务域名时对应字段不传参数表示不需要修改。
      class HTTPServiceDomainParam < TencentCloud::Common::AbstractModel
        # @param Domain: <p>域名。全局唯一。如果域名在其他环境下占用或者腾讯云CDN占用，可能会导致创建失败</p>
        # @type Domain: String
        # @param AccessType: <p>绑定类型</p><p>枚举值：</p><ul><li>DIRECT： 直连到HTTP访问服务</li><li>CDN： 接入云开发CDN（即将下线）</li><li>EO： 接入云开发EdgeOne</li><li>NONE： 不接入，当使用泛域名接入时，可通过NONE来接入子域名，子域名证书及协议继承泛域名</li></ul><p>默认值：DIRECT</p>
        # @type AccessType: String
        # @param CertId: <p>证书ID。当前账户下SSL平台的证书ID，无证书无法使用https访问</p>
        # @type CertId: String
        # @param Protocol: <p>协议类型</p><p>枚举值：</p><ul><li>HTTP： 仅开启http</li><li>HTTPS： 仅开启https</li><li>HTTP_AND_HTTPS： 同时开启http和https，默认</li><li>HTTP_TO_HTTPS： http重定向成https，需配置证书</li><li>HTTPS_TO_HTTP： https重定向成http，需配置证书</li></ul><p>默认值：HTTP_AND_HTTPS</p>
        # @type Protocol: String
        # @param CustomCname: <p>自定义CNAME。对应AccessType: Custom</p>
        # @type CustomCname: String
        # @param Enable: <p>域名开启状态，不传默认开启</p>
        # @type Enable: Boolean
        # @param Routes: <p>创建/修改的HTTP访问服务路由列表。如果不传，仅创建或修改域名信息。列表最大支持传入20个</p>
        # @type Routes: Array
        # @param Extension: <p>扩展字段，内部包含headers处理等</p>
        # @type Extension: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceExtension`

        attr_accessor :Domain, :AccessType, :CertId, :Protocol, :CustomCname, :Enable, :Routes, :Extension

        def initialize(domain=nil, accesstype=nil, certid=nil, protocol=nil, customcname=nil, enable=nil, routes=nil, extension=nil)
          @Domain = domain
          @AccessType = accesstype
          @CertId = certid
          @Protocol = protocol
          @CustomCname = customcname
          @Enable = enable
          @Routes = routes
          @Extension = extension
        end

        def deserialize(params)
          @Domain = params['Domain']
          @AccessType = params['AccessType']
          @CertId = params['CertId']
          @Protocol = params['Protocol']
          @CustomCname = params['CustomCname']
          @Enable = params['Enable']
          unless params['Routes'].nil?
            @Routes = []
            params['Routes'].each do |i|
              httpservicerouteparam_tmp = HTTPServiceRouteParam.new
              httpservicerouteparam_tmp.deserialize(i)
              @Routes << httpservicerouteparam_tmp
            end
          end
          unless params['Extension'].nil?
            @Extension = HTTPServiceExtension.new
            @Extension.deserialize(params['Extension'])
          end
        end
      end

      # HTTPService 路由扩展字段，支持自定义headers、缓存配置、安全防护配置
      class HTTPServiceExtension < TencentCloud::Common::AbstractModel
        # @param HeadersHandler: <p>添加请求头列表</p>
        # @type HeadersHandler: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceHeadersHandler`
        # @param Cache: <p>HTTPService 缓存配置，仅限自定义域名配置。包含Cache 节点缓存 / MaxAge 浏览器缓存 / CacheKey 自定义缓存键</p>
        # @type Cache: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceCacheSet`
        # @param Security: <p>安全防护配置。BASIC 支持 Referer、客户端 IP、UA 防护；PRECISE 支持 URL 路径、完整 URI、请求方法、Host、客户端 IP、Referer、UA 及自定义请求头条件</p>
        # @type Security: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceSecuritySet`

        attr_accessor :HeadersHandler, :Cache, :Security

        def initialize(headershandler=nil, cache=nil, security=nil)
          @HeadersHandler = headershandler
          @Cache = cache
          @Security = security
        end

        def deserialize(params)
          unless params['HeadersHandler'].nil?
            @HeadersHandler = HTTPServiceHeadersHandler.new
            @HeadersHandler.deserialize(params['HeadersHandler'])
          end
          unless params['Cache'].nil?
            @Cache = HTTPServiceCacheSet.new
            @Cache.deserialize(params['Cache'])
          end
          unless params['Security'].nil?
            @Security = HTTPServiceSecuritySet.new
            @Security.deserialize(params['Security'])
          end
        end
      end

      # HTTP访问服务路由添加header
      class HTTPServiceHeaderToAdd < TencentCloud::Common::AbstractModel
        # @param Key: 添加头部的key
        # @type Key: String
        # @param Value: 添加头部的值
        # @type Value: String
        # @param Action: 添加头部的处理行为。默认：OVERWRITE_IF_EXISTS_OR_ADD。APPEND_IF_EXISTS_OR_ADD: 已存在时追加值，不存在时添加，ADD_IF_ABSENT:  仅在 header 不存在时添加，已存在时不做任何操作，OVERWRITE_IF_EXISTS_OR_ADD: 已存在时覆盖值，不存在时添加（默认值），OVERWRITE_IF_EXISTS: 仅在 header 已存在时覆盖值，不存在时不做任何操作
        # @type Action: String

        attr_accessor :Key, :Value, :Action

        def initialize(key=nil, value=nil, action=nil)
          @Key = key
          @Value = value
          @Action = action
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @Action = params['Action']
        end
      end

      # HTTP访问服务路由headers处理
      class HTTPServiceHeadersHandler < TencentCloud::Common::AbstractModel
        # @param RequestHeadersToAdd: 添加请求头列表
        # @type RequestHeadersToAdd: Array
        # @param RequestHeadersToRemove: 删除请求头列表
        # @type RequestHeadersToRemove: Array
        # @param ResponseHeadersToAdd: 添加返回头列表
        # @type ResponseHeadersToAdd: Array
        # @param ResponseHeadersToRemove: 删除返回头列表
        # @type ResponseHeadersToRemove: Array

        attr_accessor :RequestHeadersToAdd, :RequestHeadersToRemove, :ResponseHeadersToAdd, :ResponseHeadersToRemove

        def initialize(requestheaderstoadd=nil, requestheaderstoremove=nil, responseheaderstoadd=nil, responseheaderstoremove=nil)
          @RequestHeadersToAdd = requestheaderstoadd
          @RequestHeadersToRemove = requestheaderstoremove
          @ResponseHeadersToAdd = responseheaderstoadd
          @ResponseHeadersToRemove = responseheaderstoremove
        end

        def deserialize(params)
          unless params['RequestHeadersToAdd'].nil?
            @RequestHeadersToAdd = []
            params['RequestHeadersToAdd'].each do |i|
              httpserviceheadertoadd_tmp = HTTPServiceHeaderToAdd.new
              httpserviceheadertoadd_tmp.deserialize(i)
              @RequestHeadersToAdd << httpserviceheadertoadd_tmp
            end
          end
          @RequestHeadersToRemove = params['RequestHeadersToRemove']
          unless params['ResponseHeadersToAdd'].nil?
            @ResponseHeadersToAdd = []
            params['ResponseHeadersToAdd'].each do |i|
              httpserviceheadertoadd_tmp = HTTPServiceHeaderToAdd.new
              httpserviceheadertoadd_tmp.deserialize(i)
              @ResponseHeadersToAdd << httpserviceheadertoadd_tmp
            end
          end
          @ResponseHeadersToRemove = params['ResponseHeadersToRemove']
        end
      end

      # HTTP访问服务路径重写配置
      class HTTPServicePathRewrite < TencentCloud::Common::AbstractModel
        # @param Prefix: 路径前缀重写。StaticStorePrefix、Prefix只能填一个
        # @type Prefix: String

        attr_accessor :Prefix

        def initialize(prefix=nil)
          @Prefix = prefix
        end

        def deserialize(params)
          @Prefix = params['Prefix']
        end
      end

      # http访问服务客户端限频
      class HTTPServiceQPSPerClient < TencentCloud::Common::AbstractModel
        # @param LimitBy: <p>客户端维度限频标识。限制当前资源被单个客户端调用的频率，客户端标识支持 用户ID（UserID） 或 客户端 IP（ClientIP）。UserID 包括 云开发用户 ID 或 微信 openid，如果请求无 UserID 信息，则不会限制。</p><p>枚举值：</p><ul><li>UserID： 云开发用户 ID 或 微信 openid</li><li>ClientIP： 客户端ip</li></ul>
        # @type LimitBy: String
        # @param LimitValue: <p>客户端限频值，0或者-1不限制</p><p>取值范围：[0, 30]</p>
        # @type LimitValue: Integer

        attr_accessor :LimitBy, :LimitValue

        def initialize(limitby=nil, limitvalue=nil)
          @LimitBy = limitby
          @LimitValue = limitvalue
        end

        def deserialize(params)
          @LimitBy = params['LimitBy']
          @LimitValue = params['LimitValue']
        end
      end

      # 查询HTTP访问服务输出路由信息
      class HTTPServiceRoute < TencentCloud::Common::AbstractModel
        # @param Path: <p>路径</p>
        # @type Path: String
        # @param PathRewrite: <p>路径重写规则</p>
        # @type PathRewrite: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServicePathRewrite`
        # @param UpstreamResourceType: <p>上游资源类型</p><p>枚举值：</p><ul><li>SCF： 云函数</li><li>CBR： 云托管</li><li>STATIC_STORE： 静态托管</li><li>WEB_SCF： WEB云函数</li><li>STORAGE： 云存储</li></ul>
        # @type UpstreamResourceType: String
        # @param UpstreamResourceName: <p>上游资源名</p>
        # @type UpstreamResourceName: String
        # @param UpstreamResourceVersion: <p>上游资源版本。仅支持云函数，可填具体的版本，$DEFAULT:请求转发到资源，流量比例由资源控制；$LATEST: 请求转发到最新版本；为空默认是$DEFAULT</p>
        # @type UpstreamResourceVersion: String
        # @param EnableSafeDomain: <p>是否开启安全域名</p>
        # @type EnableSafeDomain: Boolean
        # @param EnableAuth: <p>是否开启身份认证</p>
        # @type EnableAuth: Boolean
        # @param EnablePathTransmission: <p>是否开启路径透传</p>
        # @type EnablePathTransmission: Boolean
        # @param QPSPolicy: <p>QPS限频策略</p>
        # @type QPSPolicy: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceRouteQPSPolicy`
        # @param Enable: <p>是否开启路由</p>
        # @type Enable: Boolean
        # @param Extension: <p>扩展字段，内部包含headers处理等</p>
        # @type Extension: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceExtension`
        # @param CreateTime: <p>路由创建时间，格式  YYYY-MM-DDTHH:mm:ss±HH:mm，时区为 UTC+8</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>路由更新时间，格式  YYYY-MM-DDTHH:mm:ss±HH:mm，时区为 UTC+8</p>
        # @type UpdateTime: String

        attr_accessor :Path, :PathRewrite, :UpstreamResourceType, :UpstreamResourceName, :UpstreamResourceVersion, :EnableSafeDomain, :EnableAuth, :EnablePathTransmission, :QPSPolicy, :Enable, :Extension, :CreateTime, :UpdateTime

        def initialize(path=nil, pathrewrite=nil, upstreamresourcetype=nil, upstreamresourcename=nil, upstreamresourceversion=nil, enablesafedomain=nil, enableauth=nil, enablepathtransmission=nil, qpspolicy=nil, enable=nil, extension=nil, createtime=nil, updatetime=nil)
          @Path = path
          @PathRewrite = pathrewrite
          @UpstreamResourceType = upstreamresourcetype
          @UpstreamResourceName = upstreamresourcename
          @UpstreamResourceVersion = upstreamresourceversion
          @EnableSafeDomain = enablesafedomain
          @EnableAuth = enableauth
          @EnablePathTransmission = enablepathtransmission
          @QPSPolicy = qpspolicy
          @Enable = enable
          @Extension = extension
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Path = params['Path']
          unless params['PathRewrite'].nil?
            @PathRewrite = HTTPServicePathRewrite.new
            @PathRewrite.deserialize(params['PathRewrite'])
          end
          @UpstreamResourceType = params['UpstreamResourceType']
          @UpstreamResourceName = params['UpstreamResourceName']
          @UpstreamResourceVersion = params['UpstreamResourceVersion']
          @EnableSafeDomain = params['EnableSafeDomain']
          @EnableAuth = params['EnableAuth']
          @EnablePathTransmission = params['EnablePathTransmission']
          unless params['QPSPolicy'].nil?
            @QPSPolicy = HTTPServiceRouteQPSPolicy.new
            @QPSPolicy.deserialize(params['QPSPolicy'])
          end
          @Enable = params['Enable']
          unless params['Extension'].nil?
            @Extension = HTTPServiceExtension.new
            @Extension.deserialize(params['Extension'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 创建或修改HTTP访问服务输入的路由信息，修改HTTP访问服务路由信息时对应字段不传参数表示不用修改。
      class HTTPServiceRouteParam < TencentCloud::Common::AbstractModel
        # @param Path: <p>路径</p>
        # @type Path: String
        # @param UpstreamResourceType: <p>上游资源类型。创建时必填，修改时可选填</p><p>枚举值：</p><ul><li>SCF： 云函数</li><li>CBR： 云托管</li><li>STATIC_STORE： 静态托管</li><li>WEB_SCF： web云函数</li><li>STORAGE： 云存储</li></ul>
        # @type UpstreamResourceType: String
        # @param UpstreamResourceName: <p>上游资源名。创建时必填，修改时可选填。HTTPServiceRouteServiceType类型为STATIC_STORE时，可不填，默认staticstore；HTTPServiceRouteServiceType类型为STORAGE时，可不填，默认storage。其他上游类型必须填写准确的服务名</p>
        # @type UpstreamResourceName: String
        # @param UpstreamResourceVersion: <p>上游资源版本。仅支持云函数，可填具体的版本，$DEFAULT:请求转发到资源，流量比例由资源控制；$LATEST: 请求转发到最新版本；为空默认是$DEFAULT</p>
        # @type UpstreamResourceVersion: String
        # @param PathRewrite: <p>路径重写</p>
        # @type PathRewrite: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServicePathRewrite`
        # @param EnableSafeDomain: <p>是否开启安全域名。默认开启</p>
        # @type EnableSafeDomain: Boolean
        # @param EnableAuth: <p>是否开启身份认证。默认关闭</p>
        # @type EnableAuth: Boolean
        # @param EnablePathTransmission: <p>是否开启路径透传。默认关闭</p>
        # @type EnablePathTransmission: Boolean
        # @param QPSPolicy: <p>QPS限频策略</p>
        # @type QPSPolicy: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceRouteQPSPolicy`
        # @param Enable: <p>是否开启路由</p>
        # @type Enable: Boolean
        # @param Extension: <p>扩展字段，内部包含headers处理等</p>
        # @type Extension: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceExtension`

        attr_accessor :Path, :UpstreamResourceType, :UpstreamResourceName, :UpstreamResourceVersion, :PathRewrite, :EnableSafeDomain, :EnableAuth, :EnablePathTransmission, :QPSPolicy, :Enable, :Extension

        def initialize(path=nil, upstreamresourcetype=nil, upstreamresourcename=nil, upstreamresourceversion=nil, pathrewrite=nil, enablesafedomain=nil, enableauth=nil, enablepathtransmission=nil, qpspolicy=nil, enable=nil, extension=nil)
          @Path = path
          @UpstreamResourceType = upstreamresourcetype
          @UpstreamResourceName = upstreamresourcename
          @UpstreamResourceVersion = upstreamresourceversion
          @PathRewrite = pathrewrite
          @EnableSafeDomain = enablesafedomain
          @EnableAuth = enableauth
          @EnablePathTransmission = enablepathtransmission
          @QPSPolicy = qpspolicy
          @Enable = enable
          @Extension = extension
        end

        def deserialize(params)
          @Path = params['Path']
          @UpstreamResourceType = params['UpstreamResourceType']
          @UpstreamResourceName = params['UpstreamResourceName']
          @UpstreamResourceVersion = params['UpstreamResourceVersion']
          unless params['PathRewrite'].nil?
            @PathRewrite = HTTPServicePathRewrite.new
            @PathRewrite.deserialize(params['PathRewrite'])
          end
          @EnableSafeDomain = params['EnableSafeDomain']
          @EnableAuth = params['EnableAuth']
          @EnablePathTransmission = params['EnablePathTransmission']
          unless params['QPSPolicy'].nil?
            @QPSPolicy = HTTPServiceRouteQPSPolicy.new
            @QPSPolicy.deserialize(params['QPSPolicy'])
          end
          @Enable = params['Enable']
          unless params['Extension'].nil?
            @Extension = HTTPServiceExtension.new
            @Extension.deserialize(params['Extension'])
          end
        end
      end

      # 云开发路由限频策略
      class HTTPServiceRouteQPSPolicy < TencentCloud::Common::AbstractModel
        # @param QPSTotal: <p>总QPS限制，0 或者-1 表示不限制</p><p>取值范围：[100, 100000]</p><p>默认值：0</p>
        # @type QPSTotal: Integer
        # @param QPSPerClient: <p>客户端限频配置</p>
        # @type QPSPerClient: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceQPSPerClient`

        attr_accessor :QPSTotal, :QPSPerClient

        def initialize(qpstotal=nil, qpsperclient=nil)
          @QPSTotal = qpstotal
          @QPSPerClient = qpsperclient
        end

        def deserialize(params)
          @QPSTotal = params['QPSTotal']
          unless params['QPSPerClient'].nil?
            @QPSPerClient = HTTPServiceQPSPerClient.new
            @QPSPerClient.deserialize(params['QPSPerClient'])
          end
        end
      end

      # HTTPService缓存规则匹配条件（必填）
      class HTTPServiceRuleCondition < TencentCloud::Common::AbstractModel
        # @param Target: <p>Target 匹配对象</p><p>枚举值：</p><ul><li>URL_PATH： 请求 URI 路径（不含查询串），例：/static/logo.jpg</li><li>FILE_EXTENSION： 请求文件扩展名（EO 从 path 中解析），例：jpg</li><li>FULL_URI： 完整 URI（路径 + 查询串），例：/download?type=hd</li></ul>
        # @type Target: String
        # @param MatchType: <p>MatchType 字符串匹配类型</p><p>枚举值：</p><ul><li>PREFIX：  前缀匹配</li><li>SUFFIX： 后缀匹配</li><li>CONTAINS： 包含匹配</li><li>EXACT： 精确匹配</li></ul>
        # @type MatchType: String
        # @param Values: <p>Values 匹配值集合，Values 内任一命中即认为条件成立（OR 语义）</p><p>入参限制：单项 1~1024 字节，最多 100 条</p>
        # @type Values: Array

        attr_accessor :Target, :MatchType, :Values

        def initialize(target=nil, matchtype=nil, values=nil)
          @Target = target
          @MatchType = matchtype
          @Values = values
        end

        def deserialize(params)
          @Target = params['Target']
          @MatchType = params['MatchType']
          @Values = params['Values']
        end
      end

      # HTTPServiceSecurityRule 安全规则条目
      class HTTPServiceSecurityRule < TencentCloud::Common::AbstractModel
        # @param Description: <p>前端自定义描述，最多 128 字节</p>
        # @type Description: String
        # @param Enable: <p>规则开关：nil/true 启用，false 禁用</p>
        # @type Enable: Boolean
        # @param RuleType: <p>规则类型</p><p>枚举值：</p><ul><li>BASIC： 基础防护</li><li>PRECISE： 精确匹配防护</li></ul><p>默认值：BASIC</p>
        # @type RuleType: String
        # @param Action: <p>处置动作</p><p>枚举值：</p><ul><li>DENY： 拦截</li><li>OBSERVE： 观察</li><li>ALLOW： 放行</li></ul><p>默认值：DENY</p>
        # @type Action: String
        # @param Priority: <p>规则优先级，仅 PRECISE 支持 Priority，数值越小优先级越高；同优先级按动作顺序 OBSERVE&gt;ALLOW&gt;DENY</p><p>取值范围：[0, 100]</p><p>默认值：0</p>
        # @type Priority: Integer
        # @param Conditions: <p>基础防护与精确匹配统一条件结构；BASIC 仅允许 1 条，PRECISE 最多 20 条</p>
        # @type Conditions: Array

        attr_accessor :Description, :Enable, :RuleType, :Action, :Priority, :Conditions

        def initialize(description=nil, enable=nil, ruletype=nil, action=nil, priority=nil, conditions=nil)
          @Description = description
          @Enable = enable
          @RuleType = ruletype
          @Action = action
          @Priority = priority
          @Conditions = conditions
        end

        def deserialize(params)
          @Description = params['Description']
          @Enable = params['Enable']
          @RuleType = params['RuleType']
          @Action = params['Action']
          @Priority = params['Priority']
          unless params['Conditions'].nil?
            @Conditions = []
            params['Conditions'].each do |i|
              httpservicesecurityrulecondition_tmp = HTTPServiceSecurityRuleCondition.new
              httpservicesecurityrulecondition_tmp.deserialize(i)
              @Conditions << httpservicesecurityrulecondition_tmp
            end
          end
        end
      end

      # HTTPService安全规则匹配条件（必填）
      class HTTPServiceSecurityRuleCondition < TencentCloud::Common::AbstractModel
        # @param Target: <p>Target 匹配对象，BASIC Target：仅支持 CLIENT_IP、REFERER、UA，其他 Target 仅用于 PRECISE</p><p>枚举值：</p><ul><li>URL_PATH： 请求 URI 路径（不含查询串），例：/static/logo.jpg</li><li>FULL_URI： 完整 URI（路径 + 查询串），例：/download?type=hd</li><li>METHOD： 请求方法，仅支持 EQ、NE</li><li>HOST： 请求 Host</li><li>CLIENT_IP： 客户端 IP。仅支持 EQ、NE；Values仅支持 IPv4 单 IP 或 IPv4 CIDR，不支持 IPv6</li><li>REFERER： Referer 请求头原始值，协议参与匹配；EQ/NE 按完整字符串匹配，HTTP/HTTPS 需分别配置</li><li>UA： User-Agent 请求头</li><li>HEADER： 自定义请求头</li></ul>
        # @type Target: String
        # @param Key: <p>Key 自定义请求头名称，仅 Target=HEADER 时必填，其他 Target 不得填写。长度为 1～64 字节，仅支持大小写英文字母、数字及以下字符：!、#、%、*、+、-、.、^、_、~</p>
        # @type Key: String
        # @param MatchType: <p>MatchType 字符串匹配类型</p><p>枚举值：</p><ul><li>EQ： 等于</li><li>NE： 不等于</li><li>WILDCARD_MATCH： 通配符匹配</li><li>WILDCARD_NOT_MATCH： 通配符不匹配</li><li>EMPTY： 为空</li><li>NOT_EMPTY： 不为空</li><li>EXISTS： 存在</li><li>NOT_EXISTS： 不存在</li></ul>
        # @type MatchType: String
        # @param Values: <p>Values 匹配值集合，Values 内任一命中即认为条件成立（OR 语义）</p><p>入参限制：Values 内任一命中即认为条件成立（OR 语义）。单项 1～1024 字节，最多 100 条。EQ、NE、WILDCARD_MATCH、WILDCARD_NOT_MATCH 至少传 1 项；EMPTY、NOT_EMPTY、EXISTS、NOT_EXISTS 不得传 Values。</p>
        # @type Values: Array

        attr_accessor :Target, :Key, :MatchType, :Values

        def initialize(target=nil, key=nil, matchtype=nil, values=nil)
          @Target = target
          @Key = key
          @MatchType = matchtype
          @Values = values
        end

        def deserialize(params)
          @Target = params['Target']
          @Key = params['Key']
          @MatchType = params['MatchType']
          @Values = params['Values']
        end
      end

      # HTTPServiceSecuritySet 安全防控配置（域名维度）。仅支持自定义域名。
      # BASIC 支持 Referer、客户端 IP、UA 防护；PRECISE 支持 URL 路径、完整 URI、请求方法、Host、客户端 IP、Referer、UA 及自定义请求头条件。
      # 规则优先级说明：仅 PRECISE 支持 Priority，数值越小优先级越高，未设置按 0 处理；同优先级按 OBSERVE → ALLOW → DENY 顺序评估。OBSERVE 命中后继续评估，ALLOW/DENY 命中后终止。
      class HTTPServiceSecuritySet < TencentCloud::Common::AbstractModel
        # @param Rules: <p>安全规则列表</p><p>入参限制：基础防护默认最多 100 条，精确匹配最多 5 条；精确匹配实际可用数量受环境套餐限制</p>
        # @type Rules: Array

        attr_accessor :Rules

        def initialize(rules=nil)
          @Rules = rules
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              httpservicesecurityrule_tmp = HTTPServiceSecurityRule.new
              httpservicesecurityrule_tmp.deserialize(i)
              @Rules << httpservicesecurityrule_tmp
            end
          end
        end
      end

      # 扩缩容策略
      class HpaPolicy < TencentCloud::Common::AbstractModel
        # @param PolicyType: 策略类型
        # @type PolicyType: String
        # @param PolicyThreshold: 策略阈值
        # @type PolicyThreshold: Integer

        attr_accessor :PolicyType, :PolicyThreshold

        def initialize(policytype=nil, policythreshold=nil)
          @PolicyType = policytype
          @PolicyThreshold = policythreshold
        end

        def deserialize(params)
          @PolicyType = params['PolicyType']
          @PolicyThreshold = params['PolicyThreshold']
        end
      end

      # 索引命中信息
      class IndexAccesses < TencentCloud::Common::AbstractModel
        # @param Ops: 索引命中次数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ops: Integer
        # @param Since: 命中次数从何时开始计数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Since: String

        attr_accessor :Ops, :Since

        def initialize(ops=nil, since=nil)
          @Ops = ops
          @Since = since
        end

        def deserialize(params)
          @Ops = params['Ops']
          @Since = params['Since']
        end
      end

      # 索引信息
      class IndexInfo < TencentCloud::Common::AbstractModel
        # @param Name: 索引名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Size: 索引大小，单位: 字节
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Size: Integer
        # @param Keys: 索引键值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Keys: Array
        # @param Accesses: 索引使用信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Accesses: :class:`Tencentcloud::Tcb.v20180608.models.IndexAccesses`
        # @param Unique: 是否为唯一索引
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Unique: Boolean

        attr_accessor :Name, :Size, :Keys, :Accesses, :Unique

        def initialize(name=nil, size=nil, keys=nil, accesses=nil, unique=nil)
          @Name = name
          @Size = size
          @Keys = keys
          @Accesses = accesses
          @Unique = unique
        end

        def deserialize(params)
          @Name = params['Name']
          @Size = params['Size']
          unless params['Keys'].nil?
            @Keys = []
            params['Keys'].each do |i|
              indexkey_tmp = Indexkey.new
              indexkey_tmp.deserialize(i)
              @Keys << indexkey_tmp
            end
          end
          unless params['Accesses'].nil?
            @Accesses = IndexAccesses.new
            @Accesses.deserialize(params['Accesses'])
          end
          @Unique = params['Unique']
        end
      end

      # 索引的key值
      class Indexkey < TencentCloud::Common::AbstractModel
        # @param Name: 键名
        # @type Name: String
        # @param Direction: 方向：specify 1 for ascending or -1 for descending
        # @type Direction: String

        attr_accessor :Name, :Direction

        def initialize(name=nil, direction=nil)
          @Name = name
          @Direction = direction
        end

        def deserialize(params)
          @Name = params['Name']
          @Direction = params['Direction']
        end
      end

      # 同[InstanceConcurrencyConfig](https://document.capi.woa.com/document/product/583/17244#InstanceConcurrencyConfig)
      class InstanceConcurrencyConfig < TencentCloud::Common::AbstractModel
        # @param DynamicEnabled: <p>是否开启智能动态并发</p>
        # @type DynamicEnabled: String
        # @param MaxConcurrency: <p>单实例并发数最大值</p>
        # @type MaxConcurrency: Integer
        # @param InstanceIsolationEnabled: <p>安全隔离开关</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceIsolationEnabled: String
        # @param Type: <p>基于会话：Session-Based ， 或者基于请求：Request-Based，二选一</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param MixNodeConfig: <p>动态并发参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MixNodeConfig: Array
        # @param SessionConfig: <p>会话配置参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionConfig: :class:`Tencentcloud::Tcb.v20180608.models.SessionConfig`

        attr_accessor :DynamicEnabled, :MaxConcurrency, :InstanceIsolationEnabled, :Type, :MixNodeConfig, :SessionConfig

        def initialize(dynamicenabled=nil, maxconcurrency=nil, instanceisolationenabled=nil, type=nil, mixnodeconfig=nil, sessionconfig=nil)
          @DynamicEnabled = dynamicenabled
          @MaxConcurrency = maxconcurrency
          @InstanceIsolationEnabled = instanceisolationenabled
          @Type = type
          @MixNodeConfig = mixnodeconfig
          @SessionConfig = sessionconfig
        end

        def deserialize(params)
          @DynamicEnabled = params['DynamicEnabled']
          @MaxConcurrency = params['MaxConcurrency']
          @InstanceIsolationEnabled = params['InstanceIsolationEnabled']
          @Type = params['Type']
          unless params['MixNodeConfig'].nil?
            @MixNodeConfig = []
            params['MixNodeConfig'].each do |i|
              mixnodeconfig_tmp = MixNodeConfig.new
              mixnodeconfig_tmp.deserialize(i)
              @MixNodeConfig << mixnodeconfig_tmp
            end
          end
          unless params['SessionConfig'].nil?
            @SessionConfig = SessionConfig.new
            @SessionConfig.deserialize(params['SessionConfig'])
          end
        end
      end

      # 云函数内网访问配置
      class IntranetConfigIn < TencentCloud::Common::AbstractModel
        # @param IpFixed: <p>ENABLE 开启固定内网 IP，DISABLE 关闭</p>
        # @type IpFixed: String

        attr_accessor :IpFixed

        def initialize(ipfixed=nil)
          @IpFixed = ipfixed
        end

        def deserialize(params)
          @IpFixed = params['IpFixed']
        end
      end

      # 内网配置
      class IntranetConfigOut < TencentCloud::Common::AbstractModel
        # @param IpFixed: <p>是否固定内网 IP</p>
        # @type IpFixed: String
        # @param IpAddress: <p>若已启用固定内网IP，则该字段返回使用的IP列表</p>
        # @type IpAddress: Array

        attr_accessor :IpFixed, :IpAddress

        def initialize(ipfixed=nil, ipaddress=nil)
          @IpFixed = ipfixed
          @IpAddress = ipaddress
        end

        def deserialize(params)
          @IpFixed = params['IpFixed']
          @IpAddress = params['IpAddress']
        end
      end

      # 键值对
      class KVPair < TencentCloud::Common::AbstractModel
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

      # 同[LayerVersionInfo](https://document.capi.woa.com/document/product/583/17244#LayerVersionInfo)
      class LayerVersionInfo < TencentCloud::Common::AbstractModel
        # @param CompatibleRuntimes: <p>适用的运行时列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CompatibleRuntimes: Array
        # @param AddTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AddTime: String
        # @param Description: <p>版本描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param LicenseInfo: <p>许可证信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LicenseInfo: String
        # @param LayerVersion: <p>版本号（整数）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LayerVersion: Integer
        # @param LayerName: <p>层名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LayerName: String
        # @param Status: <p>状态（如 &quot;Active&quot;）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param Stamp: <p>Stamp 字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Stamp: String
        # @param Tags: <p>标签列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array

        attr_accessor :CompatibleRuntimes, :AddTime, :Description, :LicenseInfo, :LayerVersion, :LayerName, :Status, :Stamp, :Tags

        def initialize(compatibleruntimes=nil, addtime=nil, description=nil, licenseinfo=nil, layerversion=nil, layername=nil, status=nil, stamp=nil, tags=nil)
          @CompatibleRuntimes = compatibleruntimes
          @AddTime = addtime
          @Description = description
          @LicenseInfo = licenseinfo
          @LayerVersion = layerversion
          @LayerName = layername
          @Status = status
          @Stamp = stamp
          @Tags = tags
        end

        def deserialize(params)
          @CompatibleRuntimes = params['CompatibleRuntimes']
          @AddTime = params['AddTime']
          @Description = params['Description']
          @LicenseInfo = params['LicenseInfo']
          @LayerVersion = params['LayerVersion']
          @LayerName = params['LayerName']
          @Status = params['Status']
          @Stamp = params['Stamp']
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

      # ListFunctions请求参数结构体
      class ListFunctionsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>命名空间</p>
        # @type EnvId: String
        # @param Order: <p>以升序还是降序的方式返回结果，可选值 ASC 和 DESC</p>
        # @type Order: String
        # @param Orderby: <p>根据哪个字段进行返回结果排序,支持以下字段：AddTime, ModTime, FunctionName</p>
        # @type Orderby: String
        # @param Offset: <p>数据偏移量，默认值为 0</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数据长度，默认值为 20</p>
        # @type Limit: Integer
        # @param SearchKey: <p>支持FunctionName模糊匹配</p>
        # @type SearchKey: String
        # @param Description: <p>函数描述，支持模糊搜索</p>
        # @type Description: String
        # @param Filters: <p>过滤特定属性或者有特定标签的函数。- 传值方式key-value 进行传值 例如：&quot;Filters&quot;: [{ &quot;Name&quot;: &quot;Status&quot;, &quot;Values&quot;: [&quot;CreateFailed&quot;,&quot;Creating&quot;]}, {&quot;Name&quot;: &quot;Type&quot;,&quot;Values&quot;: [&quot;HTTP&quot;]}]上述条件的函数是，函数状态为创建失败或者创建中，且函数类型为 HTTP 函数如果通过标签进行过滤：- tag:tag-key - String - 是否必填：否 - （过滤条件）按照标签键值对进行过滤。 tag-key使用具体的标签键进行替换。示例值：&quot;Filters&quot;: [{&quot;Name&quot;:&quot;tag-dmtest&quot;,&quot;Values&quot;:[&quot;dmtest&quot;]}]入参限制：1.每次请求的Filters的上限为10，Filter.Values的上限为5。2.[VpcId&#39;, &#39;SubnetId&#39;, &#39;ClsTopicId&#39;, &#39;ClsLogsetId&#39;, &#39;Role&#39;, &#39;CfsId&#39;, &#39;CfsMountInsId&#39;, &#39;Eip&#39;] 过滤的Name 为这些属性时， values 只能传一个值3.[&#39;Status&#39;, &#39;Runtime&#39;, &#39;Type&#39;, &#39;PublicNetStatus&#39;, &#39;AsyncRunEnable&#39;, &#39;TraceEnable&#39;, &#39;Stamp&#39;] 过滤的Name 为这些属性时 ，values 可以传多个值</p>
        # @type Filters: Array

        attr_accessor :EnvId, :Order, :Orderby, :Offset, :Limit, :SearchKey, :Description, :Filters

        def initialize(envid=nil, order=nil, orderby=nil, offset=nil, limit=nil, searchkey=nil, description=nil, filters=nil)
          @EnvId = envid
          @Order = order
          @Orderby = orderby
          @Offset = offset
          @Limit = limit
          @SearchKey = searchkey
          @Description = description
          @Filters = filters
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Order = params['Order']
          @Orderby = params['Orderby']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @SearchKey = params['SearchKey']
          @Description = params['Description']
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

      # ListFunctions返回参数结构体
      class ListFunctionsResponse < TencentCloud::Common::AbstractModel
        # @param Functions: <p>函数列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Functions: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Functions, :TotalCount, :RequestId

        def initialize(functions=nil, totalcount=nil, requestid=nil)
          @Functions = functions
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Functions'].nil?
            @Functions = []
            params['Functions'].each do |i|
              function_tmp = Function.new
              function_tmp.deserialize(i)
              @Functions << function_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # ListPGUserMigrations请求参数结构体
      class ListPGUserMigrationsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境ID</p>
        # @type EnvId: String
        # @param Limit: <p>查询条数</p><p>取值范围：[1, 500]</p><p>默认值：100</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移</p><p>默认值：0</p>
        # @type Offset: Integer

        attr_accessor :EnvId, :Limit, :Offset

        def initialize(envid=nil, limit=nil, offset=nil)
          @EnvId = envid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # ListPGUserMigrations返回参数结构体
      class ListPGUserMigrationsResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总数量</p>
        # @type Total: Integer
        # @param LatestVersion: <p>已应用最新版本号</p><p>参数格式：纯数字，14位时间格式</p>
        # @type LatestVersion: String
        # @param Migrations: <p>已应用migration列表</p>
        # @type Migrations: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :LatestVersion, :Migrations, :RequestId

        def initialize(total=nil, latestversion=nil, migrations=nil, requestid=nil)
          @Total = total
          @LatestVersion = latestversion
          @Migrations = migrations
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          @LatestVersion = params['LatestVersion']
          unless params['Migrations'].nil?
            @Migrations = []
            params['Migrations'].each do |i|
              migrationsummary_tmp = MigrationSummary.new
              migrationsummary_tmp.deserialize(i)
              @Migrations << migrationsummary_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ListTables请求参数结构体
      class ListTablesRequest < TencentCloud::Common::AbstractModel
        # @param MgoLimit: 每页返回数量（0-1000)
        # @type MgoLimit: Integer
        # @param Tag: FlexDB实例ID
        # @type Tag: String
        # @param MgoOffset: 分页偏移量
        # @type MgoOffset: Integer
        # @param Filters: 过滤标签数组，用于过滤表名，可选值如：HIDDEN、WEDA、WEDA_SYSTEM
        # @type Filters: Array
        # @param SearchValue: 模糊搜索查询值
        # @type SearchValue: String
        # @param ShowHidden: 是否展示隐藏表
        # @type ShowHidden: Boolean
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param MongoConnector: mongo连接器信息
        # @type MongoConnector: :class:`Tencentcloud::Tcb.v20180608.models.MongoConnector`

        attr_accessor :MgoLimit, :Tag, :MgoOffset, :Filters, :SearchValue, :ShowHidden, :EnvId, :MongoConnector

        def initialize(mgolimit=nil, tag=nil, mgooffset=nil, filters=nil, searchvalue=nil, showhidden=nil, envid=nil, mongoconnector=nil)
          @MgoLimit = mgolimit
          @Tag = tag
          @MgoOffset = mgooffset
          @Filters = filters
          @SearchValue = searchvalue
          @ShowHidden = showhidden
          @EnvId = envid
          @MongoConnector = mongoconnector
        end

        def deserialize(params)
          @MgoLimit = params['MgoLimit']
          @Tag = params['Tag']
          @MgoOffset = params['MgoOffset']
          @Filters = params['Filters']
          @SearchValue = params['SearchValue']
          @ShowHidden = params['ShowHidden']
          @EnvId = params['EnvId']
          unless params['MongoConnector'].nil?
            @MongoConnector = MongoConnector.new
            @MongoConnector.deserialize(params['MongoConnector'])
          end
        end
      end

      # ListTables返回参数结构体
      class ListTablesResponse < TencentCloud::Common::AbstractModel
        # @param Tables: 表信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tables: Array
        # @param Pager: 分页信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Pager: :class:`Tencentcloud::Tcb.v20180608.models.Pager`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tables, :Pager, :RequestId

        def initialize(tables=nil, pager=nil, requestid=nil)
          @Tables = tables
          @Pager = pager
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tables'].nil?
            @Tables = []
            params['Tables'].each do |i|
              tableinfo_tmp = TableInfo.new
              tableinfo_tmp.deserialize(i)
              @Tables << tableinfo_tmp
            end
          end
          unless params['Pager'].nil?
            @Pager = Pager.new
            @Pager.deserialize(params['Pager'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 可以为每种语言配置一个字符串。比如：name，中文展示为：名字，英文展示为 name，韩文展示为：이름
      class LocalizedMessage < TencentCloud::Common::AbstractModel
        # @param Message: 默认展示的文本
        # @type Message: String
        # @param Localized: 针对每种语言展示的文字
        # @type Localized: Array

        attr_accessor :Message, :Localized

        def initialize(message=nil, localized=nil)
          @Message = message
          @Localized = localized
        end

        def deserialize(params)
          @Message = params['Message']
          unless params['Localized'].nil?
            @Localized = []
            params['Localized'].each do |i|
              messagelocalized_tmp = MessageLocalized.new
              messagelocalized_tmp.deserialize(i)
              @Localized << messagelocalized_tmp
            end
          end
        end
      end

      # 多语言模板
      class LocalizedTemplate < TencentCloud::Common::AbstractModel
        # @param ZhCN: <p>中文</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZhCN: String
        # @param EnUS: <p>英文</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnUS: String
        # @param SubjectZhCN: <p>中文主题</p><p>入参限制：长度限制100字符以内，仅允许：{{.VerificationCode}}、{{.Usage}}、{{.Email}}、{{.ExpireMinutes}}、{{.ConfirmationURL}}，未知变量拒绝</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubjectZhCN: String
        # @param SubjectEnUS: <p>英文主题</p><p>入参限制：长度限制100字符以内，仅允许：{{.VerificationCode}}、{{.Usage}}、{{.Email}}、{{.ExpireMinutes}}、{{.ConfirmationURL}}，未知变量拒绝</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubjectEnUS: String
        # @param SenderNameZhCN: <p>中文发件人</p><p>入参限制：长度限制50字符以内，静态纯文本，不支持变量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SenderNameZhCN: String
        # @param SenderNameEnUS: <p>英文发件人</p><p>默认值：长度限制50字符以内，静态纯文本，不支持变量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SenderNameEnUS: String

        attr_accessor :ZhCN, :EnUS, :SubjectZhCN, :SubjectEnUS, :SenderNameZhCN, :SenderNameEnUS

        def initialize(zhcn=nil, enus=nil, subjectzhcn=nil, subjectenus=nil, sendernamezhcn=nil, sendernameenus=nil)
          @ZhCN = zhcn
          @EnUS = enus
          @SubjectZhCN = subjectzhcn
          @SubjectEnUS = subjectenus
          @SenderNameZhCN = sendernamezhcn
          @SenderNameEnUS = sendernameenus
        end

        def deserialize(params)
          @ZhCN = params['ZhCN']
          @EnUS = params['EnUS']
          @SubjectZhCN = params['SubjectZhCN']
          @SubjectEnUS = params['SubjectEnUS']
          @SenderNameZhCN = params['SenderNameZhCN']
          @SenderNameEnUS = params['SenderNameEnUS']
        end
      end

      # CLS日志单条信息
      class LogObject < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志属于的 topic ID
        # @type TopicId: String
        # @param TopicName: 日志主题的名字
        # @type TopicName: String
        # @param Timestamp: 日志时间
        # @type Timestamp: String
        # @param Content: 日志内容
        # @type Content: String
        # @param FileName: 采集路径
        # @type FileName: String
        # @param Source: 日志来源设备
        # @type Source: String

        attr_accessor :TopicId, :TopicName, :Timestamp, :Content, :FileName, :Source

        def initialize(topicid=nil, topicname=nil, timestamp=nil, content=nil, filename=nil, source=nil)
          @TopicId = topicid
          @TopicName = topicname
          @Timestamp = timestamp
          @Content = content
          @FileName = filename
          @Source = source
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @Timestamp = params['Timestamp']
          @Content = params['Content']
          @FileName = params['FileName']
          @Source = params['Source']
        end
      end

      # CLS日志结果
      class LogResObject < TencentCloud::Common::AbstractModel
        # @param Context: 获取更多检索结果的游标
        # @type Context: String
        # @param ListOver: 搜索结果是否已经全部返回
        # @type ListOver: Boolean
        # @param Results: 日志内容信息
        # @type Results: Array
        # @param AnalysisRecords: 日志聚合结果
        # @type AnalysisRecords: Array

        attr_accessor :Context, :ListOver, :Results, :AnalysisRecords

        def initialize(context=nil, listover=nil, results=nil, analysisrecords=nil)
          @Context = context
          @ListOver = listover
          @Results = results
          @AnalysisRecords = analysisrecords
        end

        def deserialize(params)
          @Context = params['Context']
          @ListOver = params['ListOver']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              logobject_tmp = LogObject.new
              logobject_tmp.deserialize(i)
              @Results << logobject_tmp
            end
          end
          @AnalysisRecords = params['AnalysisRecords']
        end
      end

      # 云日志服务相关信息
      class LogServiceInfo < TencentCloud::Common::AbstractModel
        # @param LogsetName: <p>log名</p>
        # @type LogsetName: String
        # @param LogsetId: <p>log-id</p>
        # @type LogsetId: String
        # @param TopicName: <p>topic名</p>
        # @type TopicName: String
        # @param TopicId: <p>topic-id</p>
        # @type TopicId: String
        # @param Region: <p>cls日志所属地域</p>
        # @type Region: String
        # @param Period: <p>topic保存时长 默认7天</p>
        # @type Period: Integer

        attr_accessor :LogsetName, :LogsetId, :TopicName, :TopicId, :Region, :Period

        def initialize(logsetname=nil, logsetid=nil, topicname=nil, topicid=nil, region=nil, period=nil)
          @LogsetName = logsetname
          @LogsetId = logsetid
          @TopicName = topicname
          @TopicId = topicid
          @Region = region
          @Period = period
        end

        def deserialize(params)
          @LogsetName = params['LogsetName']
          @LogsetId = params['LogsetId']
          @TopicName = params['TopicName']
          @TopicId = params['TopicId']
          @Region = params['Region']
          @Period = params['Period']
        end
      end

      # 多因子认证登录配置，用于管理 MFA（Multi-Factor Authentication）相关设置。包括 MFA 总开关、短信验证、邮箱验证、强制绑定手机号、TOTP 动态验证码等认证方式的独立开关配置。当 MFA 总开关（On）开启时，用户在登录后需完成额外的身份验证步骤。各子开关可独立控制具体的验证方式。不传则不修改当前配置。
      class MFALoginConfig < TencentCloud::Common::AbstractModel
        # @param On: MFA 多因子认证开关。取值范围：
        # TRUE：开启 MFA 多因子认证
        # FALSE：关闭 MFA 多因子认证
        # 不传则不修改当前配置。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type On: String
        # @param Sms: 短信验证开关，控制是否在 MFA 流程中启用短信验证码校验。取值范围：
        # TRUE：开启短信验证
        # FALSE：关闭短信验证
        # 不传则不修改当前配置。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sms: String
        # @param Email: 邮箱验证开关，控制是否在 MFA 流程中启用邮箱验证码校验。取值范围：
        # TRUE：开启邮箱验证
        # FALSE：关闭邮箱验证
        # 不传则不修改当前配置。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Email: String
        # @param RequiredBindPhone: 强制绑定手机号开关，控制用户在完成 MFA 认证前是否必须绑定手机号。取值范围：
        # TRUE：要求绑定手机号
        # FALSE：不要求绑定手机号
        # 不传则不修改当前配置。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequiredBindPhone: String

        attr_accessor :On, :Sms, :Email, :RequiredBindPhone

        def initialize(on=nil, sms=nil, email=nil, requiredbindphone=nil)
          @On = on
          @Sms = sms
          @Email = email
          @RequiredBindPhone = requiredbindphone
        end

        def deserialize(params)
          @On = params['On']
          @Sms = params['Sms']
          @Email = params['Email']
          @RequiredBindPhone = params['RequiredBindPhone']
        end
      end

      # 托管型AI 模型信息
      class ManagedAIModel < TencentCloud::Common::AbstractModel
        # @param Model: <p>模型名</p>
        # @type Model: String
        # @param EnableMCP: <p>是否开启MCP</p>
        # @type EnableMCP: Boolean
        # @param ModelSpec: <p>模型规格</p>
        # @type ModelSpec: :class:`Tencentcloud::Tcb.v20180608.models.ManagedAIModelSpec`
        # @param ModelChargingInfo: <p>模型计费信息</p>
        # @type ModelChargingInfo: Array

        attr_accessor :Model, :EnableMCP, :ModelSpec, :ModelChargingInfo

        def initialize(model=nil, enablemcp=nil, modelspec=nil, modelcharginginfo=nil)
          @Model = model
          @EnableMCP = enablemcp
          @ModelSpec = modelspec
          @ModelChargingInfo = modelcharginginfo
        end

        def deserialize(params)
          @Model = params['Model']
          @EnableMCP = params['EnableMCP']
          unless params['ModelSpec'].nil?
            @ModelSpec = ManagedAIModelSpec.new
            @ModelSpec.deserialize(params['ModelSpec'])
          end
          unless params['ModelChargingInfo'].nil?
            @ModelChargingInfo = []
            params['ModelChargingInfo'].each do |i|
              managedaimodelcharginginfo_tmp = ManagedAIModelChargingInfo.new
              managedaimodelcharginginfo_tmp.deserialize(i)
              @ModelChargingInfo << managedaimodelcharginginfo_tmp
            end
          end
        end
      end

      # 托管 AI 模型计费信息
      class ManagedAIModelChargingInfo < TencentCloud::Common::AbstractModel
        # @param Type: <p>计费类型</p><p>枚举值：</p><ul><li>Uniform： 固定计费</li><li>Tiered： 分段计费</li></ul>
        # @type Type: String
        # @param Name: <p>分组名称</p>
        # @type Name: String
        # @param InputPrice: <p>输入 Token 价格</p>
        # @type InputPrice: String
        # @param OutputPrice: <p>输出 Token 价格</p>
        # @type OutputPrice: String
        # @param CachePrice: <p>命中缓存价格</p>
        # @type CachePrice: String
        # @param InputOutputUnit: <p>计费单位</p>
        # @type InputOutputUnit: String

        attr_accessor :Type, :Name, :InputPrice, :OutputPrice, :CachePrice, :InputOutputUnit

        def initialize(type=nil, name=nil, inputprice=nil, outputprice=nil, cacheprice=nil, inputoutputunit=nil)
          @Type = type
          @Name = name
          @InputPrice = inputprice
          @OutputPrice = outputprice
          @CachePrice = cacheprice
          @InputOutputUnit = inputoutputunit
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @InputPrice = params['InputPrice']
          @OutputPrice = params['OutputPrice']
          @CachePrice = params['CachePrice']
          @InputOutputUnit = params['InputOutputUnit']
        end
      end

      # 云开发内置 AI 模型信息
      class ManagedAIModelGroup < TencentCloud::Common::AbstractModel
        # @param GroupName: <p>模型分组</p>
        # @type GroupName: String
        # @param Models: <p>模型列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Models: Array
        # @param Remark: <p>备注</p>
        # @type Remark: String

        attr_accessor :GroupName, :Models, :Remark

        def initialize(groupname=nil, models=nil, remark=nil)
          @GroupName = groupname
          @Models = models
          @Remark = remark
        end

        def deserialize(params)
          @GroupName = params['GroupName']
          unless params['Models'].nil?
            @Models = []
            params['Models'].each do |i|
              managedaimodel_tmp = ManagedAIModel.new
              managedaimodel_tmp.deserialize(i)
              @Models << managedaimodel_tmp
            end
          end
          @Remark = params['Remark']
        end
      end

      # 托管 AI 模型参数规格
      class ManagedAIModelSpec < TencentCloud::Common::AbstractModel
        # @param MaxInputToken: <p>最大输入 Token</p>
        # @type MaxInputToken: String
        # @param MaxOutputToken: <p>最大输出 Token</p>
        # @type MaxOutputToken: String
        # @param ContextLength: <p>上下文长度</p>
        # @type ContextLength: String

        attr_accessor :MaxInputToken, :MaxOutputToken, :ContextLength

        def initialize(maxinputtoken=nil, maxoutputtoken=nil, contextlength=nil)
          @MaxInputToken = maxinputtoken
          @MaxOutputToken = maxoutputtoken
          @ContextLength = contextlength
        end

        def deserialize(params)
          @MaxInputToken = params['MaxInputToken']
          @MaxOutputToken = params['MaxOutputToken']
          @ContextLength = params['ContextLength']
        end
      end

      # 多语言文字，在 Locale 中 展示的 Message
      class MessageLocalized < TencentCloud::Common::AbstractModel
        # @param Message: 字符串
        # @type Message: String
        # @param Locale: 在该语言中
        # @type Locale: String

        attr_accessor :Message, :Locale

        def initialize(message=nil, locale=nil)
          @Message = message
          @Locale = locale
        end

        def deserialize(params)
          @Message = params['Message']
          @Locale = params['Locale']
        end
      end

      # 指标用量明细
      class MetricUsage < TencentCloud::Common::AbstractModel
        # @param MetricName: <p>指标名称</p>
        # @type MetricName: String
        # @param ResourceType: <p>资源类型</p>
        # @type ResourceType: String
        # @param Value: <p>原始资源用量</p>
        # @type Value: Integer
        # @param CreditsValue: <p>资源点用量</p>
        # @type CreditsValue: Float
        # @param BillingCycleType: <p>计费周期类型，取值为hourly/daily</p>
        # @type BillingCycleType: String
        # @param Unit: <p>原始资源用量单位</p>
        # @type Unit: String
        # @param ValueDetailList: <p>原始资源用量明细</p>
        # @type ValueDetailList: Array
        # @param DeductValue: <p>资源点套餐内用量</p>
        # @type DeductValue: Float
        # @param PackageDeductValue: <p>资源点资源包用量</p>
        # @type PackageDeductValue: Float
        # @param ReportValue: <p>资源点按量用量</p>
        # @type ReportValue: Float

        attr_accessor :MetricName, :ResourceType, :Value, :CreditsValue, :BillingCycleType, :Unit, :ValueDetailList, :DeductValue, :PackageDeductValue, :ReportValue

        def initialize(metricname=nil, resourcetype=nil, value=nil, creditsvalue=nil, billingcycletype=nil, unit=nil, valuedetaillist=nil, deductvalue=nil, packagedeductvalue=nil, reportvalue=nil)
          @MetricName = metricname
          @ResourceType = resourcetype
          @Value = value
          @CreditsValue = creditsvalue
          @BillingCycleType = billingcycletype
          @Unit = unit
          @ValueDetailList = valuedetaillist
          @DeductValue = deductvalue
          @PackageDeductValue = packagedeductvalue
          @ReportValue = reportvalue
        end

        def deserialize(params)
          @MetricName = params['MetricName']
          @ResourceType = params['ResourceType']
          @Value = params['Value']
          @CreditsValue = params['CreditsValue']
          @BillingCycleType = params['BillingCycleType']
          @Unit = params['Unit']
          unless params['ValueDetailList'].nil?
            @ValueDetailList = []
            params['ValueDetailList'].each do |i|
              valuedetail_tmp = ValueDetail.new
              valuedetail_tmp.deserialize(i)
              @ValueDetailList << valuedetail_tmp
            end
          end
          @DeductValue = params['DeductValue']
          @PackageDeductValue = params['PackageDeductValue']
          @ReportValue = params['ReportValue']
        end
      end

      # 待执行命令
      class MgoCommandParam < TencentCloud::Common::AbstractModel
        # @param TableName: 表名
        # @type TableName: String
        # @param CommandType: 操作类型，可选类型为：UPDATE/QUERY/INSERT/DELETE/COMMAND，本操作必须按实际填写，监控会依赖该字段统计本次操作的类型，并实时减少用户配额，如果填写错误会误扣用户请求配额
        # @type CommandType: String
        # @param Command: 待执行命令
        # @type Command: String

        attr_accessor :TableName, :CommandType, :Command

        def initialize(tablename=nil, commandtype=nil, command=nil)
          @TableName = tablename
          @CommandType = commandtype
          @Command = command
        end

        def deserialize(params)
          @TableName = params['TableName']
          @CommandType = params['CommandType']
          @Command = params['Command']
        end
      end

      # 本类型用于UpdateTable接口中描述待创建索引信息
      class MgoIndexKeys < TencentCloud::Common::AbstractModel
        # @param Name: 无
        # @type Name: String
        # @param Direction: 无
        # @type Direction: String

        attr_accessor :Name, :Direction

        def initialize(name=nil, direction=nil)
          @Name = name
          @Direction = direction
        end

        def deserialize(params)
          @Name = params['Name']
          @Direction = params['Direction']
        end
      end

      # 本类型用于接口中描述待创建索引结构
      class MgoKeySchema < TencentCloud::Common::AbstractModel
        # @param MgoIndexKeys: <p>索引字段</p>
        # @type MgoIndexKeys: Array
        # @param MgoIsUnique: <p>是否唯一索引</p>
        # @type MgoIsUnique: Boolean
        # @param MgoIsSparse: <p>是否稀疏索引</p>
        # @type MgoIsSparse: Boolean
        # @param PartialFilterExpression: <p>稀疏索引表达式</p>
        # @type PartialFilterExpression: String

        attr_accessor :MgoIndexKeys, :MgoIsUnique, :MgoIsSparse, :PartialFilterExpression

        def initialize(mgoindexkeys=nil, mgoisunique=nil, mgoissparse=nil, partialfilterexpression=nil)
          @MgoIndexKeys = mgoindexkeys
          @MgoIsUnique = mgoisunique
          @MgoIsSparse = mgoissparse
          @PartialFilterExpression = partialfilterexpression
        end

        def deserialize(params)
          unless params['MgoIndexKeys'].nil?
            @MgoIndexKeys = []
            params['MgoIndexKeys'].each do |i|
              mgoindexkeys_tmp = MgoIndexKeys.new
              mgoindexkeys_tmp.deserialize(i)
              @MgoIndexKeys << mgoindexkeys_tmp
            end
          end
          @MgoIsUnique = params['MgoIsUnique']
          @MgoIsSparse = params['MgoIsSparse']
          @PartialFilterExpression = params['PartialFilterExpression']
        end
      end

      # migration 执行计划冲突项
      class MigrationConflict < TencentCloud::Common::AbstractModel
        # @param Version: <p>migration 版本号</p><p>参数格式：纯数字，14位时间格式</p>
        # @type Version: String
        # @param Name: <p>migration 版本名</p><p>参数格式：仅允许小写字母和下划线</p>
        # @type Name: String
        # @param RemoteName: <p>数据库已应用migration的版本名</p><p>参数格式：仅允许小写字母和下划线</p>
        # @type RemoteName: String
        # @param LocalChecksum: <p>本次sql计算出来的checksum</p>
        # @type LocalChecksum: String
        # @param RemoteChecksum: <p>已应用的migration，数据库存储的checksum</p>
        # @type RemoteChecksum: String
        # @param Reason: <p>归入该分组的原因</p>
        # @type Reason: String
        # @param Message: <p>冲突信息</p>
        # @type Message: String

        attr_accessor :Version, :Name, :RemoteName, :LocalChecksum, :RemoteChecksum, :Reason, :Message

        def initialize(version=nil, name=nil, remotename=nil, localchecksum=nil, remotechecksum=nil, reason=nil, message=nil)
          @Version = version
          @Name = name
          @RemoteName = remotename
          @LocalChecksum = localchecksum
          @RemoteChecksum = remotechecksum
          @Reason = reason
          @Message = message
        end

        def deserialize(params)
          @Version = params['Version']
          @Name = params['Name']
          @RemoteName = params['RemoteName']
          @LocalChecksum = params['LocalChecksum']
          @RemoteChecksum = params['RemoteChecksum']
          @Reason = params['Reason']
          @Message = params['Message']
        end
      end

      # 结构化 SQL migration 信息
      class MigrationInput < TencentCloud::Common::AbstractModel
        # @param Version: <p>migration 版本号</p><p>参数格式：纯数字，14位时间格式</p>
        # @type Version: String
        # @param Name: <p>migration 版本名</p><p>入参限制：仅允许小写字母和下划线</p>
        # @type Name: String
        # @param Query: <p>migration 应用 sql 语句</p>
        # @type Query: String
        # @param Rollback: <p>migration 回滚 sql 语句</p>
        # @type Rollback: String

        attr_accessor :Version, :Name, :Query, :Rollback

        def initialize(version=nil, name=nil, query=nil, rollback=nil)
          @Version = version
          @Name = name
          @Query = query
          @Rollback = rollback
        end

        def deserialize(params)
          @Version = params['Version']
          @Name = params['Name']
          @Query = params['Query']
          @Rollback = params['Rollback']
        end
      end

      # migration 执行计划
      class MigrationPlanItem < TencentCloud::Common::AbstractModel
        # @param Version: <p>migration 版本号</p><p>参数格式：纯数字，14位时间格式</p>
        # @type Version: String
        # @param Name: <p>migration 版本名</p><p>参数格式：仅允许小写字母和下划线</p>
        # @type Name: String
        # @param Checksum: <p>migration query sql checksum</p><p>服务端自动生成，同版本不同checksum会拒绝执行</p>
        # @type Checksum: String
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>applied： 已应用</li><li>pending： 待执行</li></ul>
        # @type Status: String
        # @param Source: <p>标记请求来源</p>
        # @type Source: String
        # @param Reason: <p>被归入该分组的原因，比如not_applied、checksum_matched</p>
        # @type Reason: String

        attr_accessor :Version, :Name, :Checksum, :Status, :Source, :Reason

        def initialize(version=nil, name=nil, checksum=nil, status=nil, source=nil, reason=nil)
          @Version = version
          @Name = name
          @Checksum = checksum
          @Status = status
          @Source = source
          @Reason = reason
        end

        def deserialize(params)
          @Version = params['Version']
          @Name = params['Name']
          @Checksum = params['Checksum']
          @Status = params['Status']
          @Source = params['Source']
          @Reason = params['Reason']
        end
      end

      # migration 列表
      class MigrationSummary < TencentCloud::Common::AbstractModel
        # @param Version: <p>migration 版本号</p><p>参数格式：纯数字，14位时间格式</p>
        # @type Version: String
        # @param Name: <p>migration 版本名</p><p>参数格式：仅允许小写字母和下划线</p>
        # @type Name: String
        # @param Checksum: <p>migration query sql 语句checksum，服务端自动生成，同版本不同checksum会拒绝执行</p><p>deprecated</p>
        # @type Checksum: String
        # @param AppliedAt: <p>应用时间</p><p>deprecated</p>
        # @type AppliedAt: String
        # @param Source: <p>请求来源</p><p>deprecated</p>
        # @type Source: String
        # @param CreatedBy: <p>migration 创建时间</p><p>deprecated</p>
        # @type CreatedBy: String

        attr_accessor :Version, :Name, :Checksum, :AppliedAt, :Source, :CreatedBy

        def initialize(version=nil, name=nil, checksum=nil, appliedat=nil, source=nil, createdby=nil)
          @Version = version
          @Name = name
          @Checksum = checksum
          @AppliedAt = appliedat
          @Source = source
          @CreatedBy = createdby
        end

        def deserialize(params)
          @Version = params['Version']
          @Name = params['Name']
          @Checksum = params['Checksum']
          @AppliedAt = params['AppliedAt']
          @Source = params['Source']
          @CreatedBy = params['CreatedBy']
        end
      end

      # 动态并发配置

      # 同[MixNodeConfig](https://document.capi.woa.com/document/product/583/17244#MixNodeConfig)
      class MixNodeConfig < TencentCloud::Common::AbstractModel
        # @param NodeSpec: <p>GPU机型名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeSpec: String
        # @param Num: <p>并发个数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Num: Integer

        attr_accessor :NodeSpec, :Num

        def initialize(nodespec=nil, num=nil)
          @NodeSpec = nodespec
          @Num = num
        end

        def deserialize(params)
          @NodeSpec = params['NodeSpec']
          @Num = params['Num']
        end
      end

      # ModifyAIModelStatus请求参数结构体
      class ModifyAIModelStatusRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param GroupName: <p>分组名</p><p>枚举值：</p><ul><li>cloudbase： 生文系列内置模型</li><li>hunyuan-image： 生图系列内置模型</li></ul><p>系统内置分组固定标识</p>
        # @type GroupName: String
        # @param Models: <p>模型设置</p><p>空数组表示无操作</p>
        # @type Models: Array

        attr_accessor :EnvId, :GroupName, :Models

        def initialize(envid=nil, groupname=nil, models=nil)
          @EnvId = envid
          @GroupName = groupname
          @Models = models
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @GroupName = params['GroupName']
          unless params['Models'].nil?
            @Models = []
            params['Models'].each do |i|
              aimodelstatus_tmp = AIModelStatus.new
              aimodelstatus_tmp.deserialize(i)
              @Models << aimodelstatus_tmp
            end
          end
        end
      end

      # ModifyAIModelStatus返回参数结构体
      class ModifyAIModelStatusResponse < TencentCloud::Common::AbstractModel
        # @param Count: <p>影响的分组数</p>
        # @type Count: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Count, :RequestId

        def initialize(count=nil, requestid=nil)
          @Count = count
          @RequestId = requestid
        end

        def deserialize(params)
          @Count = params['Count']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAuthConfig请求参数结构体
      class ModifyAuthConfigRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Config: <p>认证配置对象(扁平PascalCase键,PATCH语义)。字段详见 AuthConfig 数据结构。</p>
        # @type Config: :class:`Tencentcloud::Tcb.v20180608.models.AuthConfig`

        attr_accessor :EnvId, :Config

        def initialize(envid=nil, config=nil)
          @EnvId = envid
          @Config = config
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['Config'].nil?
            @Config = AuthConfig.new
            @Config.deserialize(params['Config'])
          end
        end
      end

      # ModifyAuthConfig返回参数结构体
      class ModifyAuthConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAuthEmailTemplate请求参数结构体
      class ModifyAuthEmailTemplateRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Template: <p>模板枚举：invite/confirmation/recovery/email_change/magic_link/reauthentication。最大 256 字符。</p>
        # @type Template: String

        attr_accessor :EnvId, :Template

        def initialize(envid=nil, template=nil)
          @EnvId = envid
          @Template = template
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Template = params['Template']
        end
      end

      # ModifyAuthEmailTemplate返回参数结构体
      class ModifyAuthEmailTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAuthUser请求参数结构体
      class ModifyAuthUserRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Id: <p>用户UUID</p>
        # @type Id: String
        # @param Email: <p>邮箱(可选)</p>
        # @type Email: String
        # @param Phone: <p>手机号(可选)</p>
        # @type Phone: String
        # @param Password: <p>密码(可选)</p>
        # @type Password: String
        # @param EmailConfirm: <p>直接标记邮箱已确认</p>
        # @type EmailConfirm: Boolean
        # @param PhoneConfirm: <p>直接标记手机已确认</p>
        # @type PhoneConfirm: Boolean
        # @param UserMetadata: <p>用户自定义资料。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;username&quot;:&quot;alice&quot;}</p>
        # @type UserMetadata: String
        # @param AppMetadata: <p>管理员维度metadata(用户不可改)。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;role&quot;:&quot;admin&quot;}</p>
        # @type AppMetadata: String
        # @param BanDuration: <p>封禁时长：&quot;876000h&quot;=永久封禁；&quot;none&quot;=解封。最大 32 字符。</p>
        # @type BanDuration: String

        attr_accessor :EnvId, :Id, :Email, :Phone, :Password, :EmailConfirm, :PhoneConfirm, :UserMetadata, :AppMetadata, :BanDuration

        def initialize(envid=nil, id=nil, email=nil, phone=nil, password=nil, emailconfirm=nil, phoneconfirm=nil, usermetadata=nil, appmetadata=nil, banduration=nil)
          @EnvId = envid
          @Id = id
          @Email = email
          @Phone = phone
          @Password = password
          @EmailConfirm = emailconfirm
          @PhoneConfirm = phoneconfirm
          @UserMetadata = usermetadata
          @AppMetadata = appmetadata
          @BanDuration = banduration
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Id = params['Id']
          @Email = params['Email']
          @Phone = params['Phone']
          @Password = params['Password']
          @EmailConfirm = params['EmailConfirm']
          @PhoneConfirm = params['PhoneConfirm']
          @UserMetadata = params['UserMetadata']
          @AppMetadata = params['AppMetadata']
          @BanDuration = params['BanDuration']
        end
      end

      # ModifyAuthUser返回参数结构体
      class ModifyAuthUserResponse < TencentCloud::Common::AbstractModel
        # @param User: <p>更新后的用户对象</p>
        # @type User: :class:`Tencentcloud::Tcb.v20180608.models.AuthUser`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :User, :RequestId

        def initialize(user=nil, requestid=nil)
          @User = user
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['User'].nil?
            @User = AuthUser.new
            @User.deserialize(params['User'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyClient请求参数结构体
      class ModifyClientRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 客户端所属的云开发环境 ID，用于标识该应用归属的云开发环境。不同环境之间的应用数据相互隔离。
        # @type EnvId: String
        # @param Id: 需要修改的客户端唯一标识符（Client ID），在 OAuth/OIDC 授权流程中作为 client_id 参数使用。该字段为定位参数，仅用于指定目标客户端，不可修改。
        # @type Id: String
        # @param RefreshTokenExpiresIn: Refresh Token 的有效期，单位为秒。超过该时间后 Refresh Token 将失效，用户需重新登录。取值范围：1800~2592000（即 30 分钟至 30 天），超出上限将被截断为 2592000。默认值为 2592000（即 30 天）。注意：当该值 ≤ 7200 时，AccessTokenExpiresIn 将被自动设为该值减去 660 秒。
        # @type RefreshTokenExpiresIn: Integer
        # @param MaxDevice: 单个用户在该应用下允许同时登录的最大会话数量。取值范围：-1~50。特殊值说明：-1 表示不限制设备数；0 表示按客户端 User-Agent 区分设备（相同 User-Agent 视为同一设备）；1~50 为精确的最大会话数限制，超出限制后最早登录的会话将被自动踢出。不传则保持原有配置不变。
        # @type MaxDevice: Integer
        # @param AccessTokenExpiresIn: Access Token 的有效期，单位为秒。超过该时间后 Access Token 将失效，需使用 Refresh Token 重新换取。最小有效值为 1800 秒（小于 1800 将被忽略，使用默认值），默认值为 7200（即 2 小时）。该值应小于 RefreshTokenExpiresIn。
        # @type AccessTokenExpiresIn: Integer

        attr_accessor :EnvId, :Id, :RefreshTokenExpiresIn, :MaxDevice, :AccessTokenExpiresIn

        def initialize(envid=nil, id=nil, refreshtokenexpiresin=nil, maxdevice=nil, accesstokenexpiresin=nil)
          @EnvId = envid
          @Id = id
          @RefreshTokenExpiresIn = refreshtokenexpiresin
          @MaxDevice = maxdevice
          @AccessTokenExpiresIn = accesstokenexpiresin
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Id = params['Id']
          @RefreshTokenExpiresIn = params['RefreshTokenExpiresIn']
          @MaxDevice = params['MaxDevice']
          @AccessTokenExpiresIn = params['AccessTokenExpiresIn']
        end
      end

      # ModifyClient返回参数结构体
      class ModifyClientResponse < TencentCloud::Common::AbstractModel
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

      # ModifyClsTopic请求参数结构体
      class ModifyClsTopicRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Period: 日志生命周期，单位天，可取值范围1~3600，取值为3640时代表永久保存
        # @type Period: Integer

        attr_accessor :EnvId, :Period

        def initialize(envid=nil, period=nil)
          @EnvId = envid
          @Period = period
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Period = params['Period']
        end
      end

      # ModifyClsTopic返回参数结构体
      class ModifyClsTopicResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCustomAuthProvider请求参数结构体
      class ModifyCustomAuthProviderRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Identifier: <p>Provider标识，oautha2或者oidc类型必须以custom:开头。最大 128 字符。SAML 创建时建议始终传 Identifier，如果不传，删除SAML类型只能拿 Id（UUID）去删，如果SAMLIdentifier这样响应有、回传可删，形成闭环。</p>
        # @type Identifier: String
        # @param Name: <p>展示名。最大 128 字符。</p>
        # @type Name: String
        # @param ClientId: <p>OAuth client id</p>
        # @type ClientId: String
        # @param ClientSecret: <p>OAuth client secret(明文；响应中永不出现)。最大 512 字符。</p>
        # @type ClientSecret: String
        # @param AcceptableClientIds: <p>OIDC多audience。最多支持 100 个。</p>
        # @type AcceptableClientIds: Array
        # @param Scopes: <p>请求scope</p>
        # @type Scopes: Array
        # @param PKCEEnabled: <p>PKCEEnabled</p>
        # @type PKCEEnabled: Boolean
        # @param AttributeMapping: <p>用户属性映射规则。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;email&quot;:&quot;$.email&quot;}</p>
        # @type AttributeMapping: String
        # @param CustomClaimsAllowList: <p>把指定 claim 透传进 JWT 的 custom_claims，供 RLS 策略使用</p>
        # @type CustomClaimsAllowList: Array
        # @param AuthorizationParams: <p>额外授权查询参数。因云API不支持对象类型，此处传 JSON 字符串，如 {&quot;prompt&quot;:&quot;consent&quot;}</p>
        # @type AuthorizationParams: String
        # @param Enabled: <p>启停开关</p>
        # @type Enabled: Boolean
        # @param EmailOptional: <p>允许不返回email</p>
        # @type EmailOptional: Boolean
        # @param Issuer: <p>OIDC Issuer(仅oidc)。最大 512 字符。</p>
        # @type Issuer: String
        # @param DiscoveryUrl: <p>OIDC Discovery URL(仅oidc)。最大 1024 字符。</p>
        # @type DiscoveryUrl: String
        # @param SkipNonceCheck: <p>跳过nonce校验(仅oidc)</p>
        # @type SkipNonceCheck: Boolean
        # @param AuthorizationUrl: <p>授权端点(仅oauth2)。最大 1024 字符。</p>
        # @type AuthorizationUrl: String
        # @param TokenUrl: <p>Token端点(仅oauth2)</p>
        # @type TokenUrl: String
        # @param UserInfoUrl: <p>查询用户信息端点</p>
        # @type UserInfoUrl: String
        # @param JwksUri: <p>JWKS URI(仅oauth2)。最大 1024 字符。</p>
        # @type JwksUri: String
        # @param MetadataXml: <p>IdP 在内网/无发布地址，管理员从 IdP 控制台导出 XML 粘贴</p>
        # @type MetadataXml: String
        # @param MetadataUrl: <p>IdP 有公网可达的元数据发布地址（Okta、Entra ID、Keycloak 都有），证书轮换时无需人工更新</p>
        # @type MetadataUrl: String
        # @param NameIdFormat: <p>控制 SP 发起认证请求时 AuthnRequest.NameIDPolicy.Format 的值，即「要求 IdP 用什么形式标识用户」。影响登录后拿到的用户 ID 形态。</p><p>枚举值：</p><ul><li>不传： 用户ID以SP 元数据声明 persistent，大多数 IdP，可以获取到稳定不透明 ID（如 UUID）。</li><li>urn:oasis:names:tc:SAML:1.1:nameid-format:emailAddress： 用户 ID 即邮箱（会转小写，同时回填 email），IdP 用邮箱做主体，或你希望 SAML 用户与邮箱账户打通。</li><li>urn:oasis:names:tc:SAML:2.0:nameid-format:persistent： 显式要求持久 ID，某些 IdP 要求显式声明。</li><li>urn:oasis:names:tc:SAML:2.0:nameid-format:transient： 每次断言都变的临时 ID，基本别用：无法识别同一用户（代码注释明确说它不能用于标识用户）。</li><li>urn:oasis:names:tc:SAML:1.1:nameid-format:unspecified： SP不指定，由 IdP 决定，IdP 不接受任何 format 要求时的兜底。</li></ul>
        # @type NameIdFormat: String
        # @param ProviderType: <p>身份源类型，创建后不可改。最大 256 字符。</p><p>枚举值：</p><ul><li>oauth2： oauth2类型</li><li>oidc： oidc类型</li><li>saml： saml类型</li><li>cas： cas类型</li></ul>
        # @type ProviderType: String
        # @param NameAttribute: <p>可选，CAS 专属，ProviderType=cas 时生效。CAS IdP serviceValidate 响应中用户名属性的取值键，即从认证成功报文里提取用户唯一标识的字段名。未配置时数据面按 “user”取值。支持点路径下钻嵌套结构，如 attributes.uid</p><p>默认值：user</p>
        # @type NameAttribute: String

        attr_accessor :EnvId, :Identifier, :Name, :ClientId, :ClientSecret, :AcceptableClientIds, :Scopes, :PKCEEnabled, :AttributeMapping, :CustomClaimsAllowList, :AuthorizationParams, :Enabled, :EmailOptional, :Issuer, :DiscoveryUrl, :SkipNonceCheck, :AuthorizationUrl, :TokenUrl, :UserInfoUrl, :JwksUri, :MetadataXml, :MetadataUrl, :NameIdFormat, :ProviderType, :NameAttribute

        def initialize(envid=nil, identifier=nil, name=nil, clientid=nil, clientsecret=nil, acceptableclientids=nil, scopes=nil, pkceenabled=nil, attributemapping=nil, customclaimsallowlist=nil, authorizationparams=nil, enabled=nil, emailoptional=nil, issuer=nil, discoveryurl=nil, skipnoncecheck=nil, authorizationurl=nil, tokenurl=nil, userinfourl=nil, jwksuri=nil, metadataxml=nil, metadataurl=nil, nameidformat=nil, providertype=nil, nameattribute=nil)
          @EnvId = envid
          @Identifier = identifier
          @Name = name
          @ClientId = clientid
          @ClientSecret = clientsecret
          @AcceptableClientIds = acceptableclientids
          @Scopes = scopes
          @PKCEEnabled = pkceenabled
          @AttributeMapping = attributemapping
          @CustomClaimsAllowList = customclaimsallowlist
          @AuthorizationParams = authorizationparams
          @Enabled = enabled
          @EmailOptional = emailoptional
          @Issuer = issuer
          @DiscoveryUrl = discoveryurl
          @SkipNonceCheck = skipnoncecheck
          @AuthorizationUrl = authorizationurl
          @TokenUrl = tokenurl
          @UserInfoUrl = userinfourl
          @JwksUri = jwksuri
          @MetadataXml = metadataxml
          @MetadataUrl = metadataurl
          @NameIdFormat = nameidformat
          @ProviderType = providertype
          @NameAttribute = nameattribute
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Identifier = params['Identifier']
          @Name = params['Name']
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
          @AcceptableClientIds = params['AcceptableClientIds']
          @Scopes = params['Scopes']
          @PKCEEnabled = params['PKCEEnabled']
          @AttributeMapping = params['AttributeMapping']
          @CustomClaimsAllowList = params['CustomClaimsAllowList']
          @AuthorizationParams = params['AuthorizationParams']
          @Enabled = params['Enabled']
          @EmailOptional = params['EmailOptional']
          @Issuer = params['Issuer']
          @DiscoveryUrl = params['DiscoveryUrl']
          @SkipNonceCheck = params['SkipNonceCheck']
          @AuthorizationUrl = params['AuthorizationUrl']
          @TokenUrl = params['TokenUrl']
          @UserInfoUrl = params['UserInfoUrl']
          @JwksUri = params['JwksUri']
          @MetadataXml = params['MetadataXml']
          @MetadataUrl = params['MetadataUrl']
          @NameIdFormat = params['NameIdFormat']
          @ProviderType = params['ProviderType']
          @NameAttribute = params['NameAttribute']
        end
      end

      # ModifyCustomAuthProvider返回参数结构体
      class ModifyCustomAuthProviderResponse < TencentCloud::Common::AbstractModel
        # @param Provider: <p>修改后Provider</p>
        # @type Provider: :class:`Tencentcloud::Tcb.v20180608.models.CustomAuthProvider`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Provider, :RequestId

        def initialize(provider=nil, requestid=nil)
          @Provider = provider
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Provider'].nil?
            @Provider = CustomAuthProvider.new
            @Provider.deserialize(params['Provider'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyDatabaseACL请求参数结构体
      class ModifyDatabaseACLRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param CollectionName: 集合名称
        # @type CollectionName: String
        # @param AclTag: 权限标签。包含以下取值：
        # <li> READONLY：所有用户可读，仅创建者和管理员可写</li>
        # <li> PRIVATE：仅创建者及管理员可读写</li>
        # <li> ADMINWRITE：所有用户可读，仅管理员可写</li>
        # <li> ADMINONLY：仅管理员可读写</li>
        # @type AclTag: String

        attr_accessor :EnvId, :CollectionName, :AclTag

        def initialize(envid=nil, collectionname=nil, acltag=nil)
          @EnvId = envid
          @CollectionName = collectionname
          @AclTag = acltag
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @CollectionName = params['CollectionName']
          @AclTag = params['AclTag']
        end
      end

      # ModifyDatabaseACL返回参数结构体
      class ModifyDatabaseACLResponse < TencentCloud::Common::AbstractModel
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

      # ModifyEnvAccessControl请求参数结构体
      class ModifyEnvAccessControlRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param Sources: <p>本次要设置的来源集合</p><p>入参限制：SourceType = PUBLIC 时，开启/关闭公网访问；SourceType = VPC 时，通过配置 VPCWhiteList，开启/关闭 VPC 白名单</p>
        # @type Sources: Array
        # @param SourceNetworks: <p>本次要设置的来源网络集合</p><p>入参限制：SourceNetworkType = PUBLIC 时，开启/关闭公网访问；SourceNetworkType = VPC 时，通过配置 VPCWhiteList，开启/关闭 VPC 白名单</p>
        # @type SourceNetworks: Array

        attr_accessor :EnvId, :Sources, :SourceNetworks

        def initialize(envid=nil, sources=nil, sourcenetworks=nil)
          @EnvId = envid
          @Sources = sources
          @SourceNetworks = sourcenetworks
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['Sources'].nil?
            @Sources = []
            params['Sources'].each do |i|
              accesssourcesetting_tmp = AccessSourceSetting.new
              accesssourcesetting_tmp.deserialize(i)
              @Sources << accesssourcesetting_tmp
            end
          end
          unless params['SourceNetworks'].nil?
            @SourceNetworks = []
            params['SourceNetworks'].each do |i|
              accesssourcesetting_tmp = AccessSourceSetting.new
              accesssourcesetting_tmp.deserialize(i)
              @SourceNetworks << accesssourcesetting_tmp
            end
          end
        end
      end

      # ModifyEnvAccessControl返回参数结构体
      class ModifyEnvAccessControlResponse < TencentCloud::Common::AbstractModel
        # @param AffectedRows: <p>本次请求影响的权限数量</p>
        # @type AffectedRows: Integer
        # @param Current: <p>修改之后，当前的生效的配置</p><p>SourceType = PUBLIC 表示公网链路访问配置 SourceType = VPC 表示 VPC 链路访问配置</p>
        # @type Current: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AffectedRows, :Current, :RequestId

        def initialize(affectedrows=nil, current=nil, requestid=nil)
          @AffectedRows = affectedrows
          @Current = current
          @RequestId = requestid
        end

        def deserialize(params)
          @AffectedRows = params['AffectedRows']
          unless params['Current'].nil?
            @Current = []
            params['Current'].each do |i|
              accesssourcesetting_tmp = AccessSourceSetting.new
              accesssourcesetting_tmp.deserialize(i)
              @Current << accesssourcesetting_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyEnvExtra请求参数结构体
      class ModifyEnvExtraRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param EnableOverrun: <p>开启或关闭 <code>超限转按量</code>。<br>可取值： TRUE/FALSE （字符串类型）<br>非法制、不传、为空 则不变更该字段。</p>
        # @type EnableOverrun: String

        attr_accessor :EnvId, :EnableOverrun

        def initialize(envid=nil, enableoverrun=nil)
          @EnvId = envid
          @EnableOverrun = enableoverrun
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @EnableOverrun = params['EnableOverrun']
        end
      end

      # ModifyEnvExtra返回参数结构体
      class ModifyEnvExtraResponse < TencentCloud::Common::AbstractModel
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

      # ModifyEnvPlan请求参数结构体
      class ModifyEnvPlanRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 所需变更套餐的环境ID
        # @type EnvId: String
        # @param PackageId: 目标套餐Id。
        # 对于云开发环境套餐，可通过 [DescribeBaasPackageList](https://cloud.tencent.com/document/product/876/78167) 接口获取，对应其出参的PackageName
        # @type PackageId: String
        # @param AutoVoucher: 是否自动选择代金券支付。
        # @type AutoVoucher: Boolean

        attr_accessor :EnvId, :PackageId, :AutoVoucher

        def initialize(envid=nil, packageid=nil, autovoucher=nil)
          @EnvId = envid
          @PackageId = packageid
          @AutoVoucher = autovoucher
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @PackageId = params['PackageId']
          @AutoVoucher = params['AutoVoucher']
        end
      end

      # ModifyEnvPlan返回参数结构体
      class ModifyEnvPlanResponse < TencentCloud::Common::AbstractModel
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

      # ModifyEnv请求参数结构体
      class ModifyEnvRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Alias: <p>环境备注名</p><p>入参限制：最大长度为32</p>
        # @type Alias: String
        # @param CustomQps: <p>按量计费QPS上限，大于套餐配额时生效。-1表示关闭QPS按量计费。</p>
        # @type CustomQps: Integer

        attr_accessor :EnvId, :Alias, :CustomQps

        def initialize(envid=nil, _alias=nil, customqps=nil)
          @EnvId = envid
          @Alias = _alias
          @CustomQps = customqps
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Alias = params['Alias']
          @CustomQps = params['CustomQps']
        end
      end

      # ModifyEnv返回参数结构体
      class ModifyEnvResponse < TencentCloud::Common::AbstractModel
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

      # ModifyHTTPServiceRoute请求参数结构体
      class ModifyHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Domain: 域名路由信息
        # @type Domain: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceDomainParam`

        attr_accessor :EnvId, :Domain

        def initialize(envid=nil, domain=nil)
          @EnvId = envid
          @Domain = domain
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['Domain'].nil?
            @Domain = HTTPServiceDomainParam.new
            @Domain.deserialize(params['Domain'])
          end
        end
      end

      # ModifyHTTPServiceRoute返回参数结构体
      class ModifyHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLoginConfig请求参数结构体
      class ModifyLoginConfigRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境 ID，用于指定需要修改登录策略的云开发环境。</p>
        # @type EnvId: String
        # @param PhoneNumberLogin: <p>手机号短信登录开关。设置为 true 开启手机号短信登录，允许用户使用手机号和短信验证码进行登录和注册；设置为 false 关闭手机号短信登录。</p>
        # @type PhoneNumberLogin: Boolean
        # @param EmailLogin: <p>邮箱登录开关。设置为 true 开启邮箱登录，允许用户使用邮箱和密码进行登录和注册；设置为 false 关闭邮箱登录。</p>
        # @type EmailLogin: Boolean
        # @param UserNameLogin: <p>用户名密码登录开关。设置为 true 开启用户名密码登录，允许用户使用用户名和密码进行登录和注册；设置为 false 关闭用户名密码登录。</p>
        # @type UserNameLogin: Boolean
        # @param AnonymousLogin: <p>匿名登录开关。设置为 true 开启匿名登录，允许用户无需注册即可以匿名身份访问应用；设置为 false 关闭匿名登录。</p>
        # @type AnonymousLogin: Boolean
        # @param SmsVerificationConfig: <p>短信验证码发送配置，用于设置短信验证码的发送通道类型和日发送限额。不传则不修改当前配置。</p>
        # @type SmsVerificationConfig: :class:`Tencentcloud::Tcb.v20180608.models.VerificationConfig`
        # @param MfaConfig: <p>MFA 多因子认证登录配置，用于设置多因子认证开关及验证方式（短信、邮箱、TOTP、强制绑定手机号）。不传则不修改当前配置。</p>
        # @type MfaConfig: :class:`Tencentcloud::Tcb.v20180608.models.MFALoginConfig`
        # @param PwdUpdateStrategy: <p>密码更新策略配置，用于设置首次登录强制修改密码和定期强制修改密码策略。不传则不修改当前配置。</p>
        # @type PwdUpdateStrategy: :class:`Tencentcloud::Tcb.v20180608.models.PasswordUpdateLoginConfig`

        attr_accessor :EnvId, :PhoneNumberLogin, :EmailLogin, :UserNameLogin, :AnonymousLogin, :SmsVerificationConfig, :MfaConfig, :PwdUpdateStrategy

        def initialize(envid=nil, phonenumberlogin=nil, emaillogin=nil, usernamelogin=nil, anonymouslogin=nil, smsverificationconfig=nil, mfaconfig=nil, pwdupdatestrategy=nil)
          @EnvId = envid
          @PhoneNumberLogin = phonenumberlogin
          @EmailLogin = emaillogin
          @UserNameLogin = usernamelogin
          @AnonymousLogin = anonymouslogin
          @SmsVerificationConfig = smsverificationconfig
          @MfaConfig = mfaconfig
          @PwdUpdateStrategy = pwdupdatestrategy
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @PhoneNumberLogin = params['PhoneNumberLogin']
          @EmailLogin = params['EmailLogin']
          @UserNameLogin = params['UserNameLogin']
          @AnonymousLogin = params['AnonymousLogin']
          unless params['SmsVerificationConfig'].nil?
            @SmsVerificationConfig = VerificationConfig.new
            @SmsVerificationConfig.deserialize(params['SmsVerificationConfig'])
          end
          unless params['MfaConfig'].nil?
            @MfaConfig = MFALoginConfig.new
            @MfaConfig.deserialize(params['MfaConfig'])
          end
          unless params['PwdUpdateStrategy'].nil?
            @PwdUpdateStrategy = PasswordUpdateLoginConfig.new
            @PwdUpdateStrategy.deserialize(params['PwdUpdateStrategy'])
          end
        end
      end

      # ModifyLoginConfig返回参数结构体
      class ModifyLoginConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyPGInstanceSpec请求参数结构体
      class ModifyPGInstanceSpecRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境 id</p>
        # @type EnvId: String
        # @param Cpu: <p>cpu 核数</p><p>单位：核数</p>
        # @type Cpu: Integer
        # @param Memory: <p>内存容量</p><p>单位：GB</p>
        # @type Memory: Integer
        # @param Storage: <p>磁盘容量</p><p>单位：GB</p>
        # @type Storage: Integer
        # @param SwitchTag: <p>类型</p><p>枚举值：</p><ul><li>0： 立即执行</li><li>1： 指定时间执行</li><li>2： 维护时间执行</li></ul>
        # @type SwitchTag: Integer
        # @param SwitchStartTime: <p>SwitchTag=1 时，启动时间</p><p>参数格式：YYYY-MM-dd HH:mm:ss</p>
        # @type SwitchStartTime: String
        # @param SwitchEndTime: <p>SwitchTag=1 时结束时间</p><p>参数格式：YYYY-MM-dd HH:mm:ss</p>
        # @type SwitchEndTime: String
        # @param DryRun: <p>预检</p>
        # @type DryRun: Boolean
        # @param CpuCores: <p>实例Cpu 核数</p><p>取值范围：[0.1, 1024]</p><p>单位：核数</p><p>当 CpuCores 和 Cpu 共存时，优先 CpuCores 生效</p>
        # @type CpuCores: Float

        attr_accessor :EnvId, :Cpu, :Memory, :Storage, :SwitchTag, :SwitchStartTime, :SwitchEndTime, :DryRun, :CpuCores

        def initialize(envid=nil, cpu=nil, memory=nil, storage=nil, switchtag=nil, switchstarttime=nil, switchendtime=nil, dryrun=nil, cpucores=nil)
          @EnvId = envid
          @Cpu = cpu
          @Memory = memory
          @Storage = storage
          @SwitchTag = switchtag
          @SwitchStartTime = switchstarttime
          @SwitchEndTime = switchendtime
          @DryRun = dryrun
          @CpuCores = cpucores
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Storage = params['Storage']
          @SwitchTag = params['SwitchTag']
          @SwitchStartTime = params['SwitchStartTime']
          @SwitchEndTime = params['SwitchEndTime']
          @DryRun = params['DryRun']
          @CpuCores = params['CpuCores']
        end
      end

      # ModifyPGInstanceSpec返回参数结构体
      class ModifyPGInstanceSpecResponse < TencentCloud::Common::AbstractModel
        # @param DealName: <p>账单名</p>
        # @type DealName: String
        # @param BillId: <p>账单标识</p>
        # @type BillId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DealName, :BillId, :RequestId

        def initialize(dealname=nil, billid=nil, requestid=nil)
          @DealName = dealname
          @BillId = billid
          @RequestId = requestid
        end

        def deserialize(params)
          @DealName = params['DealName']
          @BillId = params['BillId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyPGRealtimeSettings请求参数结构体
      class ModifyPGRealtimeSettingsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境ID</p>
        # @type EnvId: String
        # @param Suspend: <p>挂起租户。<b>全局生效</b>(所有节点):设为 true 时立即断开该租户全部在线 WebSocket 连接,拒绝新连接(HTTP 403 <code>Realtime was disabled for this tenant</code>),并禁用服务端广播 API。设为 false 恢复。任何 suspend 值的变化都会触发一次断连(客户端需重连)。</p>
        # @type Suspend: Boolean
        # @param PrivateOnly: <p>仅允许 private 频道。设为 true 后,客户端无法 join 带 <code>public:</code> 前缀的频道(全部走 <code>private:</code> 前缀 + RLS 鉴权)。</p><p>默认值：false</p>
        # @type PrivateOnly: Boolean
        # @param PresenceEnabled: <p>presence 总开关。设为 false 时客户端对频道的 presence join 请求被拒绝。</p>
        # @type PresenceEnabled: Boolean
        # @param MaxConcurrentUsers: <p>租户最大并发用户数(按用户统计,同一用户多连接合并计数)。超限时新连接被拒。</p>
        # @type MaxConcurrentUsers: Integer
        # @param MaxEventsPerSecond: <p>每秒最大事件数(所有客户端 broadcast 事件计数总和)。超限返回 <code>RealtimeSubscribeConflictError</code> / 429 限流。</p>
        # @type MaxEventsPerSecond: Integer
        # @param MaxJoinsPerSecond: <p>每秒最大 join 数。超限新 join 被限流</p>
        # @type MaxJoinsPerSecond: Integer
        # @param MaxBytesPerSecond: <p>每秒最大消息字节数(所有广播负载流量)。超限消息被拒。</p>
        # @type MaxBytesPerSecond: Integer
        # @param MaxChannelsPerClient: <p>单客户端最大频道数。超限时该客户端无法 join 更多频道。</p>
        # @type MaxChannelsPerClient: Integer
        # @param MaxPresenceEventsPerSecond: <p>每秒最大 presence 事件数(所有客户端 track/untrack 计数总和)。超限 presence 变更被拒。</p>
        # @type MaxPresenceEventsPerSecond: Integer
        # @param MaxPayloadSizeInKB: <p>单条消息最大负载(KB)。超限消息被拒。</p>
        # @type MaxPayloadSizeInKB: Integer
        # @param ConnectionPool: <p>户数据库连接池大小(供 RLS 鉴权查询使用)。每个客户端 join 需从池中借用一个连接执行鉴权查询,池满时 join 排队(表现为 join 延迟上升)。高并发 join(重连风暴)场景为瓶颈点,可按 join 峰值速率与鉴权耗时的乘积估算调大。</p>
        # @type ConnectionPool: Integer
        # @param PostgresChangesPool: <p>CDC(postgres_changes)专用数据库连接池大小,与广播/鉴权池隔离。影响 postgres_changes 订阅的读写与轮询吞吐。</p>
        # @type PostgresChangesPool: Integer

        attr_accessor :EnvId, :Suspend, :PrivateOnly, :PresenceEnabled, :MaxConcurrentUsers, :MaxEventsPerSecond, :MaxJoinsPerSecond, :MaxBytesPerSecond, :MaxChannelsPerClient, :MaxPresenceEventsPerSecond, :MaxPayloadSizeInKB, :ConnectionPool, :PostgresChangesPool

        def initialize(envid=nil, suspend=nil, privateonly=nil, presenceenabled=nil, maxconcurrentusers=nil, maxeventspersecond=nil, maxjoinspersecond=nil, maxbytespersecond=nil, maxchannelsperclient=nil, maxpresenceeventspersecond=nil, maxpayloadsizeinkb=nil, connectionpool=nil, postgreschangespool=nil)
          @EnvId = envid
          @Suspend = suspend
          @PrivateOnly = privateonly
          @PresenceEnabled = presenceenabled
          @MaxConcurrentUsers = maxconcurrentusers
          @MaxEventsPerSecond = maxeventspersecond
          @MaxJoinsPerSecond = maxjoinspersecond
          @MaxBytesPerSecond = maxbytespersecond
          @MaxChannelsPerClient = maxchannelsperclient
          @MaxPresenceEventsPerSecond = maxpresenceeventspersecond
          @MaxPayloadSizeInKB = maxpayloadsizeinkb
          @ConnectionPool = connectionpool
          @PostgresChangesPool = postgreschangespool
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Suspend = params['Suspend']
          @PrivateOnly = params['PrivateOnly']
          @PresenceEnabled = params['PresenceEnabled']
          @MaxConcurrentUsers = params['MaxConcurrentUsers']
          @MaxEventsPerSecond = params['MaxEventsPerSecond']
          @MaxJoinsPerSecond = params['MaxJoinsPerSecond']
          @MaxBytesPerSecond = params['MaxBytesPerSecond']
          @MaxChannelsPerClient = params['MaxChannelsPerClient']
          @MaxPresenceEventsPerSecond = params['MaxPresenceEventsPerSecond']
          @MaxPayloadSizeInKB = params['MaxPayloadSizeInKB']
          @ConnectionPool = params['ConnectionPool']
          @PostgresChangesPool = params['PostgresChangesPool']
        end
      end

      # ModifyPGRealtimeSettings返回参数结构体
      class ModifyPGRealtimeSettingsResponse < TencentCloud::Common::AbstractModel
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

      # ModifyPlatformEnv请求参数结构体
      class ModifyPlatformEnvRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Status: <p>环境状态</p><p>枚举值：</p><ul><li>ENABLE： 启用环境</li><li>DISABLE： 禁用环境</li></ul>
        # @type Status: String

        attr_accessor :EnvId, :Status

        def initialize(envid=nil, status=nil)
          @EnvId = envid
          @Status = status
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Status = params['Status']
        end
      end

      # ModifyPlatformEnv返回参数结构体
      class ModifyPlatformEnvResponse < TencentCloud::Common::AbstractModel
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

      # ModifyPlatformHTTPServiceRoute请求参数结构体
      class ModifyPlatformHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param PlatformId: <p>平台id</p>
        # @type PlatformId: String
        # @param Domain: <p>域名路由信息</p>
        # @type Domain: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceDomainParam`

        attr_accessor :PlatformId, :Domain

        def initialize(platformid=nil, domain=nil)
          @PlatformId = platformid
          @Domain = domain
        end

        def deserialize(params)
          @PlatformId = params['PlatformId']
          unless params['Domain'].nil?
            @Domain = HTTPServiceDomainParam.new
            @Domain.deserialize(params['Domain'])
          end
        end
      end

      # ModifyPlatformHTTPServiceRoute返回参数结构体
      class ModifyPlatformHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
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

      # ModifyProvider请求参数结构体
      class ModifyProviderRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境 ID，用于唯一标识当前操作所属的云开发环境。</p>
        # @type EnvId: String
        # @param Id: <p>身份源的唯一标识符，用于指定需要修改的目标身份源。格式要求：2~32 位，仅支持小写英文字母和数字，不可包含空格或特殊字符。例如：github、google。</p>
        # @type Id: String
        # @param Name: <p>身份源的显示名称，支持国际化多语言配置。用户在登录页面看到的身份源名称将使用该字段，建议根据实际业务场景填写易于识别的名称，例如：GitHub、Google 等。</p>
        # @type Name: :class:`Tencentcloud::Tcb.v20180608.models.LocalizedMessage`
        # @param Picture: <p>身份源图标的访问地址，将展示在登录页的身份源按钮上。建议使用 64×64 像素的 SVG 格式图片以保证清晰度，支持 HTTP/HTTPS 公网可访问的图片链接。</p>
        # @type Picture: String
        # @param Homepage: <p>身份源对应的官方主页地址。该信息将在用户查看自己的第三方账号绑定列表时展示，帮助用户识别已绑定的身份源来源。例如 GitHub 身份源可填写：https://github.com。</p>
        # @type Homepage: String
        # @param ProviderType: <p>身份源协议类型，决定该身份源使用何种认证协议与第三方平台对接。可选值：<br>OAUTH：标准 OAuth 2.0 协议<br>OIDC：OpenID Connect 协议<br>SAML：SAML 2.0 协议<br>WX_MICRO_APP：微信小程序登录<br>WX_QRCODE_MICRO_APP：微信小程序扫码登录<br>WX_CLOUDBASE_MICRO_APP：云开发托管小程序登录<br>WX_MP：微信公众号网页授权登录<br>WX_OPEN：微信开放平台扫码登录<br>WX_WORK_INTERNAL：企业微信自建应用登录<br>WX_WORK_AGENT：企业微信代开发应用登录<br>WX_WORK_THIRD_PARTY：企业微信第三方应用登录<br>WX_WORK_THIRD_PARTY_ASSOCIATION：企业微信第三方应用关联登录<br>CUSTOM：自定义登录<br>EMAIL：邮箱登录</p>
        # @type ProviderType: String
        # @param Config: <p>身份认证源协议连接配置，包含与第三方平台对接所需的核心参数，如 ClientId、ClientSecret、授权端点、Token 端点、回调地址、Scope、SAML Metadata、请求和响应参数映射等。不同 ProviderType 对应不同的配置项要求。注意：CUSTOM 和 EMAIL 类型的身份源，其存储后端类型（StorageDb）不可修改。</p>
        # @type Config: :class:`Tencentcloud::Tcb.v20180608.models.ProviderConfig`
        # @param TransparentMode: <p>是否开启透传登录模式。可选值：TRUE（开启）、FALSE（关闭，默认值）。开启后，平台不会持久化存储用户数据，仅将第三方身份源返回的用户信息透传给业务方，适用于不希望平台留存用户数据的场景。注意：开启透传模式时，ReuseUserId 将被强制设为 TRUE，AutoSignUpWithProviderUser 将被强制设为 FALSE。</p>
        # @type TransparentMode: String
        # @param On: <p>身份源的启用状态。可选值：TRUE（启用，用户可通过该身份源登录）、FALSE（禁用，登录入口将被隐藏，已有绑定关系不受影响）、UNSPECIFIED（默认为 TRUE）。</p>
        # @type On: String
        # @param Description: <p>身份源的详细描述信息，支持国际化多语言配置。可用于向用户说明该身份源的用途或使用场景，例如：谷歌授权登录。</p>
        # @type Description: :class:`Tencentcloud::Tcb.v20180608.models.LocalizedMessage`
        # @param ReuseUserId: <p>是否直接复用第三方身份源的用户 ID 作为平台用户 ID。可选值：TRUE（开启，返回的用户 ID 将直接使用第三方身份源的用户 ID，适用于已有用户体系迁移场景）、FALSE（关闭，由平台生成独立用户 ID）、UNSPECIFIED（默认为 FALSE，但当 TransparentMode 为 TRUE 时将被强制设为 TRUE）。注意：开启后需确保第三方用户 ID 的全局唯一性，避免 ID 冲突。</p>
        # @type ReuseUserId: String
        # @param EmailConfig: <p>邮箱身份源的专项配置，包含邮件服务商、发件人地址、SMTP 配置等参数，用于支持通过邮箱验证码或邮箱密码方式进行身份认证。仅当身份源 ID 为 email 时有效。若该身份源不存在，系统将自动创建一个默认关闭的邮箱身份源。</p>
        # @type EmailConfig: :class:`Tencentcloud::Tcb.v20180608.models.EmailProviderConfig`
        # @param AutoSignInWhenEmailMatch: <p>是否开启邮箱自动关联登录。可选值：TRUE（开启）、FALSE（关闭）、UNSPECIFIED（默认为 FALSE）。开启后，若第三方身份源返回的邮箱与系统中已有用户的邮箱一致，则自动将该第三方账号与已有用户关联并完成登录，无需用户手动绑定。</p>
        # @type AutoSignInWhenEmailMatch: String
        # @param AutoSignInWhenPhoneNumberMatch: <p>是否开启手机号自动关联登录。可选值：TRUE（开启）、FALSE（关闭）、UNSPECIFIED（默认行为等同 TRUE）。开启后，若第三方身份源返回的手机号与系统中已有用户的手机号一致，则自动将该第三方账号与已有用户关联并完成登录，无需用户手动绑定。注意：该字段默认行为（UNSPECIFIED）与 AutoSignInWhenEmailMatch 不同，手机号匹配在未显式关闭时默认生效。</p>
        # @type AutoSignInWhenPhoneNumberMatch: String

        attr_accessor :EnvId, :Id, :Name, :Picture, :Homepage, :ProviderType, :Config, :TransparentMode, :On, :Description, :ReuseUserId, :EmailConfig, :AutoSignInWhenEmailMatch, :AutoSignInWhenPhoneNumberMatch

        def initialize(envid=nil, id=nil, name=nil, picture=nil, homepage=nil, providertype=nil, config=nil, transparentmode=nil, on=nil, description=nil, reuseuserid=nil, emailconfig=nil, autosigninwhenemailmatch=nil, autosigninwhenphonenumbermatch=nil)
          @EnvId = envid
          @Id = id
          @Name = name
          @Picture = picture
          @Homepage = homepage
          @ProviderType = providertype
          @Config = config
          @TransparentMode = transparentmode
          @On = on
          @Description = description
          @ReuseUserId = reuseuserid
          @EmailConfig = emailconfig
          @AutoSignInWhenEmailMatch = autosigninwhenemailmatch
          @AutoSignInWhenPhoneNumberMatch = autosigninwhenphonenumbermatch
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Id = params['Id']
          unless params['Name'].nil?
            @Name = LocalizedMessage.new
            @Name.deserialize(params['Name'])
          end
          @Picture = params['Picture']
          @Homepage = params['Homepage']
          @ProviderType = params['ProviderType']
          unless params['Config'].nil?
            @Config = ProviderConfig.new
            @Config.deserialize(params['Config'])
          end
          @TransparentMode = params['TransparentMode']
          @On = params['On']
          unless params['Description'].nil?
            @Description = LocalizedMessage.new
            @Description.deserialize(params['Description'])
          end
          @ReuseUserId = params['ReuseUserId']
          unless params['EmailConfig'].nil?
            @EmailConfig = EmailProviderConfig.new
            @EmailConfig.deserialize(params['EmailConfig'])
          end
          @AutoSignInWhenEmailMatch = params['AutoSignInWhenEmailMatch']
          @AutoSignInWhenPhoneNumberMatch = params['AutoSignInWhenPhoneNumberMatch']
        end
      end

      # ModifyProvider返回参数结构体
      class ModifyProviderResponse < TencentCloud::Common::AbstractModel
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

      # ModifyResourcePermission请求参数结构体
      class ModifyResourcePermissionRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境 ID
        # @type EnvId: String
        # @param ResourceType: 资源类型：`function`-云函数、`storage`-云存储、`table`-SQL型数据库表、`collection`-文档型数据库表。
        # @type ResourceType: String
        # @param Permission: 权限级别。可选值：- SQL型数据库表：`READONLY`-读取全部数据，修改本人数据；`PRIVATE`-读取和修改本人数据；`ADMINWRITE`-读取全部数据，不可修改数据；`ADMINONLY`-无权限 。- 文档型数据库表：`READONLY`-读取全部数据，修改本人数据；`PRIVATE`-读取和修改本人数据；`ADMINWRITE`-读取全部数据，不可修改数据；`ADMINONLY`-无权限；`CUSTOM`-自定义安全规则 。- 云函数：`CUSTOM`-自定义安全规则 。- 云存储（权限标签）：`READONLY`-所有用户可读，仅创建者和管理员可写；`PRIVATE`-仅创建者及管理员可读写；`ADMINWRITE`-所有用户可读，仅管理员可写；`ADMINONLY`-仅管理员可读写；`CUSTOM`-自定义安全规则。
        # @type Permission: String
        # @param Resource: 资源标识。云函数可不传、云存储传存储桶名、数据库表传表名。
        # @type Resource: String
        # @param SecurityRule: 自定义安全规则配置，当Permission为 `CUSTOM`时必传。JSON字符串格式的规则表达式。配置参考：[云函数安全规则](https://docs.cloudbase.net/cloud-function/security-rules)、[云存储安全规则](https://docs.cloudbase.net/storage/security-rules)、[文档型数据库安全规则](https://docs.cloudbase.net/database/security-rules)。
        # @type SecurityRule: String

        attr_accessor :EnvId, :ResourceType, :Permission, :Resource, :SecurityRule

        def initialize(envid=nil, resourcetype=nil, permission=nil, resource=nil, securityrule=nil)
          @EnvId = envid
          @ResourceType = resourcetype
          @Permission = permission
          @Resource = resource
          @SecurityRule = securityrule
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @ResourceType = params['ResourceType']
          @Permission = params['Permission']
          @Resource = params['Resource']
          @SecurityRule = params['SecurityRule']
        end
      end

      # ModifyResourcePermission返回参数结构体
      class ModifyResourcePermissionResponse < TencentCloud::Common::AbstractModel
        # @param Data: 修改结果
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.ModifyResourcePermissionResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ModifyResourcePermissionResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改资源基础权限结果
      class ModifyResourcePermissionResult < TencentCloud::Common::AbstractModel
        # @param Success: 是否成功
        # @type Success: Boolean

        attr_accessor :Success

        def initialize(success=nil)
          @Success = success
        end

        def deserialize(params)
          @Success = params['Success']
        end
      end

      # ModifySafeRule请求参数结构体
      class ModifySafeRuleRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param CollectionName: 集合名称
        # @type CollectionName: String
        # @param AclTag: 权限标签。包含以下取值：
        # <li> READONLY：所有用户可读，仅创建者和管理员可写</li>
        # <li> PRIVATE：仅创建者及管理员可读写</li>
        # <li> ADMINWRITE：所有用户可读，仅管理员可写</li>
        # <li> ADMINONLY：仅管理员可读写</li>
        # <li> CUSTOM：自定义安全规则</li>
        # @type AclTag: String
        # @param Rule: 安全规则内容。
        # 当 AclTag=CUSTOM 时，此参数必填。
        # 详情参考：[文档型数据库安全规则](https://docs.cloudbase.net/database/security-rules)
        # @type Rule: String

        attr_accessor :EnvId, :CollectionName, :AclTag, :Rule

        def initialize(envid=nil, collectionname=nil, acltag=nil, rule=nil)
          @EnvId = envid
          @CollectionName = collectionname
          @AclTag = acltag
          @Rule = rule
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @CollectionName = params['CollectionName']
          @AclTag = params['AclTag']
          @Rule = params['Rule']
        end
      end

      # ModifySafeRule返回参数结构体
      class ModifySafeRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyStorageSource请求参数结构体
      class ModifyStorageSourceRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param StorageConfig: 存储源
        # @type StorageConfig: :class:`Tencentcloud::Tcb.v20180608.models.ExternalStorage`

        attr_accessor :EnvId, :StorageConfig

        def initialize(envid=nil, storageconfig=nil)
          @EnvId = envid
          @StorageConfig = storageconfig
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['StorageConfig'].nil?
            @StorageConfig = ExternalStorage.new
            @StorageConfig.deserialize(params['StorageConfig'])
          end
        end
      end

      # ModifyStorageSource返回参数结构体
      class ModifyStorageSourceResponse < TencentCloud::Common::AbstractModel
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
        # @param EnvId: 环境id
        # @type EnvId: String
        # @param Uid: 用户Id, 不做修改
        # @type Uid: String
        # @param Name: 用户名，用户名规则：1. 长度1-64字符 2. 只能包含大小写英文字母、数字和符号 . _ - 3. 只能以字母或数字开头 4. 不能重复，不传该字段或传空字符不修改
        # @type Name: String
        # @param Type: 用户类型：internalUser-内部用户、externalUser-外部用户，不传该字段或传空字符串不修改。
        # @type Type: String
        # @param Password: 密码，传入Uid时密码可不传。密码规则：1. 长度8-32字符（推荐12位以上） 2. 不能以特殊字符开头 3. 至少包含以下四项中的三项：小写字母a-z、大写字母A-Z、数字0-9、特殊字符()!@#$%^&*\|?><_-，不传该字段或传空字符串不修改
        # @type Password: String
        # @param UserStatus: 用户状态：ACTIVE（激活）、BLOCKED（冻结），默认冻结，不传该字段或传空字符串不修改
        # @type UserStatus: String
        # @param NickName: 用户昵称，长度2-64字符，不传该字段不修改，传空字符修改为空
        # @type NickName: String
        # @param Phone: 手机号，11位数字，不传该字段不修改，传空字符串修改为空
        # @type Phone: String
        # @param Email: 邮箱地址，不传该字段不修改，传空字符修改为空
        # @type Email: String
        # @param AvatarUrl: 头像链接，可访问的公网URL，不传该字段不修改，传空字符串修改为空
        # @type AvatarUrl: String
        # @param Description: 用户描述，最多200字符，不传该字段不修改，传空字符修改为空
        # @type Description: String

        attr_accessor :EnvId, :Uid, :Name, :Type, :Password, :UserStatus, :NickName, :Phone, :Email, :AvatarUrl, :Description

        def initialize(envid=nil, uid=nil, name=nil, type=nil, password=nil, userstatus=nil, nickname=nil, phone=nil, email=nil, avatarurl=nil, description=nil)
          @EnvId = envid
          @Uid = uid
          @Name = name
          @Type = type
          @Password = password
          @UserStatus = userstatus
          @NickName = nickname
          @Phone = phone
          @Email = email
          @AvatarUrl = avatarurl
          @Description = description
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Uid = params['Uid']
          @Name = params['Name']
          @Type = params['Type']
          @Password = params['Password']
          @UserStatus = params['UserStatus']
          @NickName = params['NickName']
          @Phone = params['Phone']
          @Email = params['Email']
          @AvatarUrl = params['AvatarUrl']
          @Description = params['Description']
        end
      end

      # 修改用户返回值
      class ModifyUserResp < TencentCloud::Common::AbstractModel
        # @param Success: 是否成功
        # @type Success: Boolean

        attr_accessor :Success

        def initialize(success=nil)
          @Success = success
        end

        def deserialize(params)
          @Success = params['Success']
        end
      end

      # ModifyUser返回参数结构体
      class ModifyUserResponse < TencentCloud::Common::AbstractModel
        # @param Data: 修改用户返回值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Tcb.v20180608.models.ModifyUserResp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ModifyUserResp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # MongoDB连接器配置
      class MongoConnector < TencentCloud::Common::AbstractModel
        # @param InstanceId: 连接器实例ID
        # @type InstanceId: String
        # @param DatabaseName: MongoDB数据库名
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

      # MySql 集群详情
      class MySQLClusterDetail < TencentCloud::Common::AbstractModel
        # @param DbClusterId: 集群ID
        # @type DbClusterId: String
        # @param NetInfo: 网络详情
        # @type NetInfo: :class:`Tencentcloud::Tcb.v20180608.models.MySQLNetDetail`
        # @param DbInfo: 数据库详情
        # @type DbInfo: :class:`Tencentcloud::Tcb.v20180608.models.ClusterDetail`

        attr_accessor :DbClusterId, :NetInfo, :DbInfo

        def initialize(dbclusterid=nil, netinfo=nil, dbinfo=nil)
          @DbClusterId = dbclusterid
          @NetInfo = netinfo
          @DbInfo = dbinfo
        end

        def deserialize(params)
          @DbClusterId = params['DbClusterId']
          unless params['NetInfo'].nil?
            @NetInfo = MySQLNetDetail.new
            @NetInfo.deserialize(params['NetInfo'])
          end
          unless params['DbInfo'].nil?
            @DbInfo = ClusterDetail.new
            @DbInfo.deserialize(params['DbInfo'])
          end
        end
      end

      # TDSQL-C网络信息类型
      class MySQLNetDetail < TencentCloud::Common::AbstractModel
        # @param PrivateNetAddress: 内网地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrivateNetAddress: String
        # @param PubNetAddress: 外网地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PubNetAddress: String
        # @param Net: 网络信息（VPCID/SubnetID）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Net: String
        # @param PubNetAccessEnabled: 是否开通公网
        # @type PubNetAccessEnabled: Boolean
        # @param VpcId: vpc id
        # @type VpcId: String
        # @param VpcName: vpc name
        # @type VpcName: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param SubnetName: 子网名
        # @type SubnetName: String

        attr_accessor :PrivateNetAddress, :PubNetAddress, :Net, :PubNetAccessEnabled, :VpcId, :VpcName, :SubnetId, :SubnetName

        def initialize(privatenetaddress=nil, pubnetaddress=nil, net=nil, pubnetaccessenabled=nil, vpcid=nil, vpcname=nil, subnetid=nil, subnetname=nil)
          @PrivateNetAddress = privatenetaddress
          @PubNetAddress = pubnetaddress
          @Net = net
          @PubNetAccessEnabled = pubnetaccessenabled
          @VpcId = vpcid
          @VpcName = vpcname
          @SubnetId = subnetid
          @SubnetName = subnetname
        end

        def deserialize(params)
          @PrivateNetAddress = params['PrivateNetAddress']
          @PubNetAddress = params['PubNetAddress']
          @Net = params['Net']
          @PubNetAccessEnabled = params['PubNetAccessEnabled']
          @VpcId = params['VpcId']
          @VpcName = params['VpcName']
          @SubnetId = params['SubnetId']
          @SubnetName = params['SubnetName']
        end
      end

      # MySql 任务状态
      class MySQLTaskStatus < TencentCloud::Common::AbstractModel
        # @param Status: SUCCESS | FAILED | PENDING
        # @type Status: String
        # @param StatusDesc: 状态描述
        # @type StatusDesc: String

        attr_accessor :Status, :StatusDesc

        def initialize(status=nil, statusdesc=nil)
          @Status = status
          @StatusDesc = statusdesc
        end

        def deserialize(params)
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
        end
      end

      # Key-Value类型，模拟的 object 类型
      class ObjectKV < TencentCloud::Common::AbstractModel
        # @param Key: object 的 key
        # @type Key: String
        # @param Value: object key 对应的 value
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

      # 订单信息
      class OrderInfo < TencentCloud::Common::AbstractModel
        # @param TranId: 订单号
        # @type TranId: String
        # @param PackageId: 订单要切换的套餐ID
        # @type PackageId: String
        # @param TranType: 订单类型
        # <li>1 购买</li>
        # <li>2 续费</li>
        # <li>3 变配</li>
        # @type TranType: String
        # @param TranStatus: 订单状态。
        # <li>1未支付</li>
        # <li>2 支付中</li>
        # <li>3 发货中</li>
        # <li>4 发货成功</li>
        # <li>5 发货失败</li>
        # <li>6 已退款</li>
        # <li>7 已取消</li>
        # <li>100 已删除</li>
        # @type TranStatus: String
        # @param UpdateTime: 订单更新时间
        # @type UpdateTime: String
        # @param CreateTime: 订单创建时间
        # @type CreateTime: String
        # @param PayMode: 付费模式.
        # <li>prepayment 预付费</li>
        # <li>postpaid 后付费</li>
        # @type PayMode: String
        # @param ExtensionId: 订单绑定的扩展ID
        # @type ExtensionId: String
        # @param ResourceReady: 资源初始化结果(仅当ExtensionId不为空时有效): successful(初始化成功), failed(初始化失败), doing(初始化进行中), init(准备初始化)
        # @type ResourceReady: String
        # @param Flag: 安装标记。建议使用方统一转大小写之后再判断。
        # <li>QuickStart：快速启动来源</li>
        # <li>Activity：活动来源</li>
        # @type Flag: String
        # @param ReqBody: 下单时的参数
        # @type ReqBody: String

        attr_accessor :TranId, :PackageId, :TranType, :TranStatus, :UpdateTime, :CreateTime, :PayMode, :ExtensionId, :ResourceReady, :Flag, :ReqBody

        def initialize(tranid=nil, packageid=nil, trantype=nil, transtatus=nil, updatetime=nil, createtime=nil, paymode=nil, extensionid=nil, resourceready=nil, flag=nil, reqbody=nil)
          @TranId = tranid
          @PackageId = packageid
          @TranType = trantype
          @TranStatus = transtatus
          @UpdateTime = updatetime
          @CreateTime = createtime
          @PayMode = paymode
          @ExtensionId = extensionid
          @ResourceReady = resourceready
          @Flag = flag
          @ReqBody = reqbody
        end

        def deserialize(params)
          @TranId = params['TranId']
          @PackageId = params['PackageId']
          @TranType = params['TranType']
          @TranStatus = params['TranStatus']
          @UpdateTime = params['UpdateTime']
          @CreateTime = params['CreateTime']
          @PayMode = params['PayMode']
          @ExtensionId = params['ExtensionId']
          @ResourceReady = params['ResourceReady']
          @Flag = params['Flag']
          @ReqBody = params['ReqBody']
        end
      end

      # 域名归属权验证指引DNS验证信息
      class OwnershipVerificationDnsInfo < TencentCloud::Common::AbstractModel
        # @param Subdomain: <p>归属权校验dns子域名</p>
        # @type Subdomain: String
        # @param RecordType: <p>归属权校验dns记录类型</p>
        # @type RecordType: String
        # @param RecordValue: <p>归属权校验dns记录值</p>
        # @type RecordValue: String

        attr_accessor :Subdomain, :RecordType, :RecordValue

        def initialize(subdomain=nil, recordtype=nil, recordvalue=nil)
          @Subdomain = subdomain
          @RecordType = recordtype
          @RecordValue = recordvalue
        end

        def deserialize(params)
          @Subdomain = params['Subdomain']
          @RecordType = params['RecordType']
          @RecordValue = params['RecordValue']
        end
      end

      # 域名归属权验证指引文件验证信息
      class OwnershipVerificationFileInfo < TencentCloud::Common::AbstractModel
        # @param Path: <p>归属权校验文件路径</p>
        # @type Path: String
        # @param Content: <p>归属权校验文件内容</p>
        # @type Content: String

        attr_accessor :Path, :Content

        def initialize(path=nil, content=nil)
          @Path = path
          @Content = content
        end

        def deserialize(params)
          @Path = params['Path']
          @Content = params['Content']
        end
      end

      # 域名归属权验证指引信息
      class OwnershipVerificationInfo < TencentCloud::Common::AbstractModel
        # @param Domain: <p>归属权校验的域名</p>
        # @type Domain: String
        # @param DnsVerification: <p>归属权校验dns校验信息</p>
        # @type DnsVerification: Array
        # @param FileVerification: <p>归属权校验文件校验信息</p>
        # @type FileVerification: Array

        attr_accessor :Domain, :DnsVerification, :FileVerification

        def initialize(domain=nil, dnsverification=nil, fileverification=nil)
          @Domain = domain
          @DnsVerification = dnsverification
          @FileVerification = fileverification
        end

        def deserialize(params)
          @Domain = params['Domain']
          unless params['DnsVerification'].nil?
            @DnsVerification = []
            params['DnsVerification'].each do |i|
              ownershipverificationdnsinfo_tmp = OwnershipVerificationDnsInfo.new
              ownershipverificationdnsinfo_tmp.deserialize(i)
              @DnsVerification << ownershipverificationdnsinfo_tmp
            end
          end
          unless params['FileVerification'].nil?
            @FileVerification = []
            params['FileVerification'].each do |i|
              ownershipverificationfileinfo_tmp = OwnershipVerificationFileInfo.new
              ownershipverificationfileinfo_tmp.deserialize(i)
              @FileVerification << ownershipverificationfileinfo_tmp
            end
          end
        end
      end

      # postgresql可选参数
      class PGConfig < TencentCloud::Common::AbstractModel
        # @param PGSpec: <p>规格</p><ul><li>pg.it.micro1：0.5核 1 GiB，磁盘 20～16000 GB </li><li>pg.it.small2：1 核 2 GiB，磁盘 20～32000 GB </li><li>pg.it.medium4：2 核 4 GiB，磁盘 20～32000 GB </li><li>pg.it.medium6：2 核 6 GiB，磁盘 20～32000 GB </li><li>pg.it.large8：4 核 8 GiB，磁盘 20～32000 GB </li><li>pg.it.2xlarge16：8 核 16 GiB，磁盘 20～32000 GB </li><li>pg.it.4xlarge32：16 核 32 GiB，磁盘 20～32000 GB </li><li>pg.it.8xlarge64：32 核 64 GiB，磁盘 20～32000 GB</li></ul>
        # @type PGSpec: String
        # @param PGStorage: <p>磁盘大小；取值必须大于或等于20且为10的倍数。</p><p>单位：GB</p>
        # @type PGStorage: Integer
        # @param TenantType: <p>实例类型（微型/标准）</p><ul><li>SHARED：微型</li><li>DEDICATED：标准</li><li>仅满足要求的套餐支持标准pg；仅有标准pg支持指定pg参数（如规格、磁盘）</li></ul>
        # @type TenantType: String

        attr_accessor :PGSpec, :PGStorage, :TenantType

        def initialize(pgspec=nil, pgstorage=nil, tenanttype=nil)
          @PGSpec = pgspec
          @PGStorage = pgstorage
          @TenantType = tenanttype
        end

        def deserialize(params)
          @PGSpec = params['PGSpec']
          @PGStorage = params['PGStorage']
          @TenantType = params['TenantType']
        end
      end

      # 分页信息
      class Pager < TencentCloud::Common::AbstractModel
        # @param Offset: 分页偏移量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Offset: Integer
        # @param Limit: 每页返回记录数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Limit: Integer
        # @param Total: 文档集合总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer

        attr_accessor :Offset, :Limit, :Total

        def initialize(offset=nil, limit=nil, total=nil)
          @Offset = offset
          @Limit = limit
          @Total = total
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Total = params['Total']
        end
      end

      # 登录配置中密码更新配置策略，用于管理使用用户名密码登录方式时，密码的过期策略和更新策略。例如，首次登录需要更新密码、定期过期密码等策略。
      class PasswordUpdateLoginConfig < TencentCloud::Common::AbstractModel
        # @param FirstLoginUpdate: 首次登录强制修改密码开关。开启后，用户首次登录时将强制要求修改密码。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FirstLoginUpdate: Boolean
        # @param PeriodUpdate: 定期强制修改密码开关。开启后，用户需按照 PeriodValue 和 PeriodType 指定的周期定期修改密码，超过周期未修改将在登录时强制要求修改。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PeriodUpdate: Boolean
        # @param PeriodValue: 定期修改密码的周期数值，与 PeriodType 配合使用。例如 PeriodValue 为 6，PeriodType 为 MONTH，表示每 6 个月需修改一次密码。当 PeriodUpdate 为 true 时必填。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PeriodValue: Integer
        # @param PeriodType: 定期修改密码的周期时间单位，与 PeriodValue 配合使用。取值范围：
        # WEEK：周
        # MONTH：月
        # YEAR：年
        # 当 PeriodUpdate 为 true 时必填。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PeriodType: String

        attr_accessor :FirstLoginUpdate, :PeriodUpdate, :PeriodValue, :PeriodType

        def initialize(firstloginupdate=nil, periodupdate=nil, periodvalue=nil, periodtype=nil)
          @FirstLoginUpdate = firstloginupdate
          @PeriodUpdate = periodupdate
          @PeriodValue = periodvalue
          @PeriodType = periodtype
        end

        def deserialize(params)
          @FirstLoginUpdate = params['FirstLoginUpdate']
          @PeriodUpdate = params['PeriodUpdate']
          @PeriodValue = params['PeriodValue']
          @PeriodType = params['PeriodType']
        end
      end

      # FlexDB数据库权限信息
      class PermissionInfo < TencentCloud::Common::AbstractModel
        # @param AclTag: "READONLY",   //公有读，私有写。所有用户可读，仅创建者及管理员可写
        # "PRIVATE",    //私有读写，仅创建者及管理员可读写
        # "ADMINWRITE", //所有用户可读，仅管理员可写
        # "ADMINONLY",  //仅管理员可操作
        # "CUSTOM",     // 安全规则
        # @type AclTag: String
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param Rule: 自定义规则
        # @type Rule: String

        attr_accessor :AclTag, :EnvId, :Rule

        def initialize(acltag=nil, envid=nil, rule=nil)
          @AclTag = acltag
          @EnvId = envid
          @Rule = rule
        end

        def deserialize(params)
          @AclTag = params['AclTag']
          @EnvId = params['EnvId']
          @Rule = params['Rule']
        end
      end

      # 套餐信息
      class PlanInfo < TencentCloud::Common::AbstractModel
        # @param PackageId: <p>套餐标识</p>
        # @type PackageId: String
        # @param PackageTitle: <p>套餐中文名称</p>
        # @type PackageTitle: String
        # @param PackageDescription: <p>套餐描述</p>
        # @type PackageDescription: String
        # @param UnitPrice: <p>单位原价</p>
        # @type UnitPrice: String
        # @param PackageType: <p>套餐类型</p>
        # @type PackageType: String
        # @param ResourceLimit: <p>json格式化用户资源限制</p>
        # @type ResourceLimit: String

        attr_accessor :PackageId, :PackageTitle, :PackageDescription, :UnitPrice, :PackageType, :ResourceLimit

        def initialize(packageid=nil, packagetitle=nil, packagedescription=nil, unitprice=nil, packagetype=nil, resourcelimit=nil)
          @PackageId = packageid
          @PackageTitle = packagetitle
          @PackageDescription = packagedescription
          @UnitPrice = unitprice
          @PackageType = packagetype
          @ResourceLimit = resourcelimit
        end

        def deserialize(params)
          @PackageId = params['PackageId']
          @PackageTitle = params['PackageTitle']
          @PackageDescription = params['PackageDescription']
          @UnitPrice = params['UnitPrice']
          @PackageType = params['PackageType']
          @ResourceLimit = params['ResourceLimit']
        end
      end

      # 平台版资源信息
      class PlatFormResourceInfo < TencentCloud::Common::AbstractModel
        # @param ResType: <p>资源类系</p><p>枚举值：</p><ul><li>log： 日志</li><li>storage： 云存储</li><li>hosting： 静态托管</li></ul>
        # @type ResType: String
        # @param ResName: <p>资源唯一标识</p>
        # @type ResName: String
        # @param Detail: <p>资源详细信息</p>
        # @type Detail: String
        # @param Status: <p>资源状态</p><p>枚举值：</p><ul><li>0： 正常</li><li>5： 初始化中</li></ul>
        # @type Status: Integer
        # @param PlatformId: <p>资源id</p>
        # @type PlatformId: Integer
        # @param Id: <p>对用平台资源id</p>
        # @type Id: Integer

        attr_accessor :ResType, :ResName, :Detail, :Status, :PlatformId, :Id

        def initialize(restype=nil, resname=nil, detail=nil, status=nil, platformid=nil, id=nil)
          @ResType = restype
          @ResName = resname
          @Detail = detail
          @Status = status
          @PlatformId = platformid
          @Id = id
        end

        def deserialize(params)
          @ResType = params['ResType']
          @ResName = params['ResName']
          @Detail = params['Detail']
          @Status = params['Status']
          @PlatformId = params['PlatformId']
          @Id = params['Id']
        end
      end

      # 平台版本消耗数据
      class PlatformCreditsUsageDaily < TencentCloud::Common::AbstractModel
        # @param Date: <p>数据日期</p><p>参数格式：YYYY-MM-DD</p>
        # @type Date: String
        # @param DeductValue: <p>资源点套餐内用量</p>
        # @type DeductValue: Float
        # @param PackageDeductValue: <p>资源点资源包用量</p>
        # @type PackageDeductValue: Float
        # @param ReportValue: <p>资源点按量用量</p>
        # @type ReportValue: Float
        # @param OriginCredits: <p>资源点原价消耗</p>
        # @type OriginCredits: Float

        attr_accessor :Date, :DeductValue, :PackageDeductValue, :ReportValue, :OriginCredits

        def initialize(date=nil, deductvalue=nil, packagedeductvalue=nil, reportvalue=nil, origincredits=nil)
          @Date = date
          @DeductValue = deductvalue
          @PackageDeductValue = packagedeductvalue
          @ReportValue = reportvalue
          @OriginCredits = origincredits
        end

        def deserialize(params)
          @Date = params['Date']
          @DeductValue = params['DeductValue']
          @PackageDeductValue = params['PackageDeductValue']
          @ReportValue = params['ReportValue']
          @OriginCredits = params['OriginCredits']
        end
      end

      # 平台版资源信息
      class PlatformInfo < TencentCloud::Common::AbstractModel
        # @param PlatformId: <p>平台版套餐id</p>
        # @type PlatformId: String
        # @param Alias: <p>套餐别名</p>
        # @type Alias: String
        # @param PackageId: <p>套餐id</p>
        # @type PackageId: String
        # @param BillStatus: <p>计费状态</p><p>枚举值：</p><ul><li>normal： 正常</li><li>isolated： 已隔离</li><li>destroyed： 已销毁</li></ul>
        # @type BillStatus: String
        # @param Status: <p>套餐资源状态</p><p>枚举值：</p><ul><li>0： 可用</li><li>5： 发货中</li></ul>
        # @type Status: Integer
        # @param Spec: <p>资源配置</p>
        # @type Spec: String
        # @param BillTime: <p>购买时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type BillTime: String
        # @param ExpireTime: <p>套餐过期时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type ExpireTime: String
        # @param IsAutoRenew: <p>是否自动续费</p><p>枚举值：</p><ul><li>0： 未设置</li><li>1： 自动续费</li><li>2： 设置为到期不续费</li></ul>
        # @type IsAutoRenew: Integer
        # @param Resources: <p>资源信息列表</p>
        # @type Resources: Array
        # @param Region: <p>所属地域</p><p>枚举值：</p><ul><li>ap-shanghai： 上海</li><li>ap-singapore： 新加坡</li></ul>
        # @type Region: String

        attr_accessor :PlatformId, :Alias, :PackageId, :BillStatus, :Status, :Spec, :BillTime, :ExpireTime, :IsAutoRenew, :Resources, :Region

        def initialize(platformid=nil, _alias=nil, packageid=nil, billstatus=nil, status=nil, spec=nil, billtime=nil, expiretime=nil, isautorenew=nil, resources=nil, region=nil)
          @PlatformId = platformid
          @Alias = _alias
          @PackageId = packageid
          @BillStatus = billstatus
          @Status = status
          @Spec = spec
          @BillTime = billtime
          @ExpireTime = expiretime
          @IsAutoRenew = isautorenew
          @Resources = resources
          @Region = region
        end

        def deserialize(params)
          @PlatformId = params['PlatformId']
          @Alias = params['Alias']
          @PackageId = params['PackageId']
          @BillStatus = params['BillStatus']
          @Status = params['Status']
          @Spec = params['Spec']
          @BillTime = params['BillTime']
          @ExpireTime = params['ExpireTime']
          @IsAutoRenew = params['IsAutoRenew']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              platformresourceinfo_tmp = PlatFormResourceInfo.new
              platformresourceinfo_tmp.deserialize(i)
              @Resources << platformresourceinfo_tmp
            end
          end
          @Region = params['Region']
        end
      end

      # 平台版指标用量信息
      class PlatformMetricUsageItem < TencentCloud::Common::AbstractModel
        # @param MetricName: <p>指标名称</p>
        # @type MetricName: String
        # @param OriginalResourceType: <p>原始资源类型</p><p>枚举值：</p><ul><li>COS： 对象存储</li></ul>
        # @type OriginalResourceType: String
        # @param OriginalMetricName: <p>原始指标</p>
        # @type OriginalMetricName: String
        # @param UsageValue: <p>资源用量</p>
        # @type UsageValue: Integer
        # @param UsageUnit: <p>资源用量单位</p>
        # @type UsageUnit: String
        # @param Credits: <p>资源点</p>
        # @type Credits: Integer
        # @param DailyUsageList: <p>用量按日明细列表</p>
        # @type DailyUsageList: Array

        attr_accessor :MetricName, :OriginalResourceType, :OriginalMetricName, :UsageValue, :UsageUnit, :Credits, :DailyUsageList

        def initialize(metricname=nil, originalresourcetype=nil, originalmetricname=nil, usagevalue=nil, usageunit=nil, credits=nil, dailyusagelist=nil)
          @MetricName = metricname
          @OriginalResourceType = originalresourcetype
          @OriginalMetricName = originalmetricname
          @UsageValue = usagevalue
          @UsageUnit = usageunit
          @Credits = credits
          @DailyUsageList = dailyusagelist
        end

        def deserialize(params)
          @MetricName = params['MetricName']
          @OriginalResourceType = params['OriginalResourceType']
          @OriginalMetricName = params['OriginalMetricName']
          @UsageValue = params['UsageValue']
          @UsageUnit = params['UsageUnit']
          @Credits = params['Credits']
          unless params['DailyUsageList'].nil?
            @DailyUsageList = []
            params['DailyUsageList'].each do |i|
              dailyusagelist_tmp = DailyUsageList.new
              dailyusagelist_tmp.deserialize(i)
              @DailyUsageList << dailyusagelist_tmp
            end
          end
        end
      end

      # 模块内平台版资源点用量及原始用量数据结构
      class PlatformPkgCreditsUsage < TencentCloud::Common::AbstractModel
        # @param PlatformId: <p>平台版套餐id</p>
        # @type PlatformId: String
        # @param Module: <p>模块</p>
        # @type Module: String
        # @param CreditsValue: <p>module总资源点用量</p>
        # @type CreditsValue: Float
        # @param MetricUsageDetail: <p>指标用量明细</p>
        # @type MetricUsageDetail: Array
        # @param DeductValue: <p>资源点套餐内用量</p>
        # @type DeductValue: Float
        # @param PackageDeductValue: <p>资源点资源包用量</p>
        # @type PackageDeductValue: Float
        # @param ReportValue: <p>资源点按量用量</p>
        # @type ReportValue: Float

        attr_accessor :PlatformId, :Module, :CreditsValue, :MetricUsageDetail, :DeductValue, :PackageDeductValue, :ReportValue

        def initialize(platformid=nil, _module=nil, creditsvalue=nil, metricusagedetail=nil, deductvalue=nil, packagedeductvalue=nil, reportvalue=nil)
          @PlatformId = platformid
          @Module = _module
          @CreditsValue = creditsvalue
          @MetricUsageDetail = metricusagedetail
          @DeductValue = deductvalue
          @PackageDeductValue = packagedeductvalue
          @ReportValue = reportvalue
        end

        def deserialize(params)
          @PlatformId = params['PlatformId']
          @Module = params['Module']
          @CreditsValue = params['CreditsValue']
          unless params['MetricUsageDetail'].nil?
            @MetricUsageDetail = []
            params['MetricUsageDetail'].each do |i|
              metricusage_tmp = MetricUsage.new
              metricusage_tmp.deserialize(i)
              @MetricUsageDetail << metricusage_tmp
            end
          end
          @DeductValue = params['DeductValue']
          @PackageDeductValue = params['PackageDeductValue']
          @ReportValue = params['ReportValue']
        end
      end

      # 平台版资源用量信息
      class PlatformResUsageItem < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>Storage： 云存储</li><li>Function： 云函数</li></ul>
        # @type ResourceType: String
        # @param TotalCredits: <p>资源点</p>
        # @type TotalCredits: Integer
        # @param Metrics: <p>指标用量信息</p>
        # @type Metrics: Array

        attr_accessor :ResourceType, :TotalCredits, :Metrics

        def initialize(resourcetype=nil, totalcredits=nil, metrics=nil)
          @ResourceType = resourcetype
          @TotalCredits = totalcredits
          @Metrics = metrics
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @TotalCredits = params['TotalCredits']
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              platformmetricusageitem_tmp = PlatformMetricUsageItem.new
              platformmetricusageitem_tmp.deserialize(i)
              @Metrics << platformmetricusageitem_tmp
            end
          end
        end
      end

      # PostgreSQL资源信息结构体
      class PostgreSQLInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>数据库名称</p>
        # @type Name: String
        # @param InstanceName: <p>实例id</p>
        # @type InstanceName: String
        # @param Status: <p>实例状态</p>
        # @type Status: Integer
        # @param Region: <p>地域</p>
        # @type Region: String

        attr_accessor :Name, :InstanceName, :Status, :Region

        def initialize(name=nil, instancename=nil, status=nil, region=nil)
          @Name = name
          @InstanceName = instancename
          @Status = status
          @Region = region
        end

        def deserialize(params)
          @Name = params['Name']
          @InstanceName = params['InstanceName']
          @Status = params['Status']
          @Region = params['Region']
        end
      end

      # PreviewPGUserMigrations请求参数结构体
      class PreviewPGUserMigrationsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境ID</p>
        # @type EnvId: String
        # @param Migrations: <p>预览要执行的migration 列表</p>
        # @type Migrations: Array
        # @param Source: <p>标记请求来源</p><p>deprecated</p>
        # @type Source: String
        # @param IncludeAll: <p>是否允许 out-of-order local migrations</p><p>默认值：false</p>
        # @type IncludeAll: Boolean

        attr_accessor :EnvId, :Migrations, :Source, :IncludeAll

        def initialize(envid=nil, migrations=nil, source=nil, includeall=nil)
          @EnvId = envid
          @Migrations = migrations
          @Source = source
          @IncludeAll = includeall
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['Migrations'].nil?
            @Migrations = []
            params['Migrations'].each do |i|
              migrationinput_tmp = MigrationInput.new
              migrationinput_tmp.deserialize(i)
              @Migrations << migrationinput_tmp
            end
          end
          @Source = params['Source']
          @IncludeAll = params['IncludeAll']
        end
      end

      # PreviewPGUserMigrations返回参数结构体
      class PreviewPGUserMigrationsResponse < TencentCloud::Common::AbstractModel
        # @param Pending: <p>将要执行的migration列表</p>
        # @type Pending: Array
        # @param Applied: <p>已经应用的migration列表</p>
        # @type Applied: Array
        # @param Conflicts: <p>版本相同但 checksum 不一致冲突的migration列表</p>
        # @type Conflicts: Array
        # @param Executable: <p>是否可直接执行；当前仅表示没有 checksum 冲突</p>
        # @type Executable: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Pending, :Applied, :Conflicts, :Executable, :RequestId

        def initialize(pending=nil, applied=nil, conflicts=nil, executable=nil, requestid=nil)
          @Pending = pending
          @Applied = applied
          @Conflicts = conflicts
          @Executable = executable
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Pending'].nil?
            @Pending = []
            params['Pending'].each do |i|
              migrationplanitem_tmp = MigrationPlanItem.new
              migrationplanitem_tmp.deserialize(i)
              @Pending << migrationplanitem_tmp
            end
          end
          unless params['Applied'].nil?
            @Applied = []
            params['Applied'].each do |i|
              migrationplanitem_tmp = MigrationPlanItem.new
              migrationplanitem_tmp.deserialize(i)
              @Applied << migrationplanitem_tmp
            end
          end
          unless params['Conflicts'].nil?
            @Conflicts = []
            params['Conflicts'].each do |i|
              migrationconflict_tmp = MigrationConflict.new
              migrationconflict_tmp.deserialize(i)
              @Conflicts << migrationconflict_tmp
            end
          end
          @Executable = params['Executable']
          @RequestId = params['RequestId']
        end
      end

      # 云函数配置
      class PrivateConfig < TencentCloud::Common::AbstractModel
        # @param Language: 云函数的语言
        # @type Language: String

        attr_accessor :Language

        def initialize(language=nil)
          @Language = language
        end

        def deserialize(params)
          @Language = params['Language']
        end
      end

      # 同(ProtocolParams)[https://document.capi.woa.com/document/product/583/17244#ProtocolParams]
      class ProtocolParams < TencentCloud::Common::AbstractModel
        # @param WSParams: <p>协议参数（HTTP 函数）</p>
        # @type WSParams: :class:`Tencentcloud::Tcb.v20180608.models.WSParams`

        attr_accessor :WSParams

        def initialize(wsparams=nil)
          @WSParams = wsparams
        end

        def deserialize(params)
          unless params['WSParams'].nil?
            @WSParams = WSParams.new
            @WSParams.deserialize(params['WSParams'])
          end
        end
      end

      # 身份源配置信息。描述云开发环境下用户登录身份源的完整配置，定义了用户通过何种方式进入系统并完成身份认证。支持多种类型：包括标准协议身份源（OAuth 2.0、OIDC、SAML 2.0）、内置身份源（邮箱登录、自定义登录）以及通过插件机制扩展的身份源（如 CAS）。每个身份源包含认证配置、启用状态、用户自动注册策略、信息透传模式等核心属性，是登录认证流程的核心数据结构。
      class Provider < TencentCloud::Common::AbstractModel
        # @param Id: 身份源的唯一标识符，用于在系统内区分不同的身份源。格式要求：2~32 位，仅支持小写英文字母和数字，不可包含空格或特殊字符。创建后不可修改
        # @type Id: String
        # @param Config: 身份源的安全认证配置，包含与第三方平台对接所需的核心参数，如 ClientId、ClientSecret、授权端点、Token 端点、回调地址、Scope 等。不同 ProviderType 对应不同的配置项。CUSTOM 类型无需手动配置（系统自动填充），OIDC 类型会根据 Issuer 自动补全端点信息，SAML 类型需提供 SamlMetadata（最大 10KB）
        # @type Config: :class:`Tencentcloud::Tcb.v20180608.models.ProviderConfig`
        # @param Name: 身份源的显示名称，支持国际化多语言配置。用户在登录页面看到的身份源名称将使用该字段，建议根据实际业务场景填写易于识别的名称。未传入时默认使用 Id 值作为显示名称
        # @type Name: :class:`Tencentcloud::Tcb.v20180608.models.LocalizedMessage`
        # @param Picture: 身份源图标的访问地址，将展示在登录页的身份源按钮上。建议使用 64×64 像素的 SVG 格式图片以保证清晰度，支持 HTTP/HTTPS 公网可访问的图片链接
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Picture: String
        # @param Homepage: 身份源对应的官方主页地址。该信息将在用户查看自己的第三方账号绑定列表时展示，帮助用户识别已绑定的身份源来源。例如 GitHub 身份源可填写：https://github.com
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Homepage: String
        # @param ProviderType: 身份源协议类型，决定该身份源使用何种认证协议与第三方平台对接。可选值：OAUTH（标准 OAuth 2.0 协议）、OIDC（OpenID Connect 协议）、SAML（SAML 2.0 协议）、CUSTOM（自定义登录，使用 RSA 密钥对签名验证）、EMAIL（邮箱登录，需配合 EmailConfig 使用）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProviderType: String
        # @param AutoSignUpWithProviderUser: 控制第三方身份源登录时是否自动注册系统用户。可选值：TRUE（始终自动注册，无论第三方返回的用户信息是否包含手机号或邮箱）、FALSE（不自动注册，需用户手动绑定）、UNSPECIFIED（默认行为：仅当第三方身份源返回的用户信息中包含手机号或邮箱时才自动注册，否则登录完成后要求用户绑定手机号方可继续使用）。注意：企业微信类型（WX_WORK_AGENT/WX_WORK_INTERNAL/WX_WORK_THIRD_PARTY/WX_WORK_THIRD_PARTY_ASSOCIATION）和微信小程序类型（WX_MICRO_APP/WX_QRCODE_MICRO_APP/WX_OPEN）在 UNSPECIFIED 时会自动设为 TRUE。当 TransparentMode 为 TRUE 时，该字段将被强制设为 FALSE
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoSignUpWithProviderUser: String
        # @param On: 身份源的启用状态。可选值：TRUE（启用，用户可通过该身份源登录）、FALSE（禁用，已有绑定关系不受影响）。未传入时默认为 TRUE（启用）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type On: String
        # @param Description: 身份源的详细描述信息，支持国际化多语言配置。可用于向用户说明该身份源的用途或使用场景。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: :class:`Tencentcloud::Tcb.v20180608.models.LocalizedMessage`
        # @param TransparentMode: 是否开启信息透传模式。可选值：TRUE（仅登录模式：平台不持久化存储用户数据，仅将第三方身份源返回的用户信息透传给业务方，适用于不希望平台留存用户数据的场景）、FALSE（登录且注册模式：平台正常注册并存储用户信息，默认值）。注意：开启透传模式时，AutoSignUpWithProviderUser 将被强制设为 FALSE；若 ReuseUserId 为 UNSPECIFIED，将被自动设为 TRUE。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TransparentMode: String
        # @param ReuseUserId: 是否直接复用第三方身份源返回的用户标识（如 OpenID、UnionID 等）作为平台用户 ID。可选值：TRUE（开启，平台用户 ID 将直接使用第三方身份源返回的用户标识，适用于已有用户体系迁移场景）、FALSE（关闭，由平台生成独立用户 ID）。注意：开启后需确保第三方用户标识的全局唯一性，避免 ID 冲突。当 TransparentMode 为 TRUE 且该字段为 UNSPECIFIED 时，将被自动设为 TRUE
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReuseUserId: String
        # @param EmailConfig: 邮箱身份源的专项配置，仅当 ProviderType 为 EMAIL 时有效且必填。包含邮件服务商、发件人地址、SMTP 配置等参数，用于支持通过邮箱验证码方式进行身份认证。支持两种模式：自有 SMTP 服务器（需填写完整的 SMTP 配置）和平台代发（EmailConfig.On 设为 TRUE 时由平台随机分配 SMTP 服务器）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EmailConfig: :class:`Tencentcloud::Tcb.v20180608.models.EmailProviderConfig`
        # @param AutoSignInWhenEmailMatch: 是否开启邮箱自动关联登录。可选值：TRUE（开启）、FALSE（关闭）、UNSPECIFIED（默认为 FALSE）。开启后，若第三方身份源返回的邮箱与系统中已有用户的邮箱一致，则自动将该第三方账号与已有用户关联绑定并完成登录，无需用户手动绑定
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoSignInWhenEmailMatch: String
        # @param AutoSignInWhenPhoneNumberMatch: 是否开启手机号自动关联登录。可选值：TRUE（开启）、FALSE（关闭）、UNSPECIFIED（默认行为等同于 TRUE，即默认开启）。开启后，若第三方身份源返回的手机号与系统中已有用户的手机号一致，则自动将该第三方账号与已有用户关联绑定并完成登录，无需用户手动绑定
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoSignInWhenPhoneNumberMatch: String

        attr_accessor :Id, :Config, :Name, :Picture, :Homepage, :ProviderType, :AutoSignUpWithProviderUser, :On, :Description, :TransparentMode, :ReuseUserId, :EmailConfig, :AutoSignInWhenEmailMatch, :AutoSignInWhenPhoneNumberMatch

        def initialize(id=nil, config=nil, name=nil, picture=nil, homepage=nil, providertype=nil, autosignupwithprovideruser=nil, on=nil, description=nil, transparentmode=nil, reuseuserid=nil, emailconfig=nil, autosigninwhenemailmatch=nil, autosigninwhenphonenumbermatch=nil)
          @Id = id
          @Config = config
          @Name = name
          @Picture = picture
          @Homepage = homepage
          @ProviderType = providertype
          @AutoSignUpWithProviderUser = autosignupwithprovideruser
          @On = on
          @Description = description
          @TransparentMode = transparentmode
          @ReuseUserId = reuseuserid
          @EmailConfig = emailconfig
          @AutoSignInWhenEmailMatch = autosigninwhenemailmatch
          @AutoSignInWhenPhoneNumberMatch = autosigninwhenphonenumbermatch
        end

        def deserialize(params)
          @Id = params['Id']
          unless params['Config'].nil?
            @Config = ProviderConfig.new
            @Config.deserialize(params['Config'])
          end
          unless params['Name'].nil?
            @Name = LocalizedMessage.new
            @Name.deserialize(params['Name'])
          end
          @Picture = params['Picture']
          @Homepage = params['Homepage']
          @ProviderType = params['ProviderType']
          @AutoSignUpWithProviderUser = params['AutoSignUpWithProviderUser']
          @On = params['On']
          unless params['Description'].nil?
            @Description = LocalizedMessage.new
            @Description.deserialize(params['Description'])
          end
          @TransparentMode = params['TransparentMode']
          @ReuseUserId = params['ReuseUserId']
          unless params['EmailConfig'].nil?
            @EmailConfig = EmailProviderConfig.new
            @EmailConfig.deserialize(params['EmailConfig'])
          end
          @AutoSignInWhenEmailMatch = params['AutoSignInWhenEmailMatch']
          @AutoSignInWhenPhoneNumberMatch = params['AutoSignInWhenPhoneNumberMatch']
        end
      end

      # 身份认证源协议连接配置。包含 OAuth 2.0 / OIDC 协议端点（授权端点、令牌端点、用户信息端点、JWKS 端点等）、客户端凭证（ClientId、ClientSecret）、SAML 元数据、请求与响应参数的字段映射等配置信息。OIDC 类型的认证源字段定义参考 https://openid.net/specs/openid-connect-discovery-1_0.html 规范。
      class ProviderConfig < TencentCloud::Common::AbstractModel
        # @param Issuer: 身份提供方的唯一标识符（Issuer URL），用于验证 ID Token 中的 iss 字段。仅当 ProviderType 为 OIDC 时需要填写，值通常为第三方 OIDC 服务的根地址，例如：https://accounts.google.com。填写后平台将自动通过 /.well-known/openid-configuration 发现并填充 AuthorizationEndpoint、TokenEndpoint、UserinfoEndpoint、JwksUri 等端点地址。详情参考 OpenID Connect Discovery 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Issuer: String
        # @param JwksUri: 第三方身份提供方的 JSON Web Key Set 地址，用于获取公钥以验证 ID Token 签名。仅当 ProviderType 为 OIDC 时需要填写。若已填写 Issuer，该字段将通过 OpenID Connect Discovery 自动获取，无需手动填写。详情参考 OpenID Connect Discovery 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JwksUri: String
        # @param ClientId: 在第三方身份提供方注册的应用客户端 ID，用于标识当前接入应用。当 ProviderType 为 OIDC 或 OAUTH 时必须填写，可在对应平台的开发者控制台中获取。详情参考 OAuth 2.0 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClientId: String
        # @param ClientSecret: 在第三方身份提供方注册的应用客户端密钥，与 ClientId 配合使用，用于在 Token 端点进行身份验证。当 ProviderType 为 OIDC 或 OAUTH 时必须填写，请妥善保管，避免泄露。详情参考 OAuth 2.0 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClientSecret: String
        # @param RedirectUri: OAuth 授权完成后第三方平台回调的地址，需与在第三方平台注册的回调地址完全一致，否则授权将失败。当 ProviderType 为 OIDC 或 OAUTH 时必须填写，并需在对应平台的开发者控制台中配置该地址为合法回调地址。详情参考 OAuth 2.0 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RedirectUri: String
        # @param Scope: 向第三方身份提供方申请的权限范围，多个 scope 之间用空格分隔。当 ProviderType 为 OIDC 或 OAUTH 时必须填写，OIDC 场景下通常至少包含 openid，如需获取用户邮箱或手机号可追加 email、phone 等。若已填写 Issuer 且未指定 Scope，将自动使用 OpenID Connect Discovery 返回的 scopes_supported。详情参考 OAuth 2.0 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Scope: String
        # @param AuthorizationEndpoint: 第三方身份提供方的授权端点地址，用于发起 OAuth/OIDC 授权请求，引导用户跳转至第三方登录页面。当 ProviderType 为 OIDC 或 OAUTH 时必须填写。若已填写 Issuer，该字段将通过 OpenID Connect Discovery 自动获取，无需手动填写。详情参考 OAuth 2.0 / OIDC 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthorizationEndpoint: String
        # @param TokenEndpoint: 第三方身份提供方的 Token 端点地址，用于通过授权码（code）换取 Access Token 和 ID Token。当 ProviderType 为 OIDC 或 OAUTH 时必须填写。若已填写 Issuer，该字段将通过 OpenID Connect Discovery 自动获取，无需手动填写。详情参考 OAuth 2.0 / OIDC 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TokenEndpoint: String
        # @param UserinfoEndpoint: 第三方身份提供方的用户信息端点地址，用于通过 Access Token 获取用户的基本信息（如昵称、头像、邮箱等）。当 ProviderType 为 OIDC 或 OAUTH 且需要获取用户详细信息时填写。若已填写 Issuer，该字段将通过 OpenID Connect Discovery 自动获取，无需手动填写。详情参考 OIDC 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserinfoEndpoint: String
        # @param ResponseType: OAuth/OIDC 授权请求的响应类型，决定授权端点返回的内容。可选值：code（授权码模式，推荐）、token（隐式模式，直接返回 Access Token）、id_token（直接返回 ID Token）。当 ProviderType 为 OIDC 时默认使用 id_token，其他类型默认使用 code。当 ProviderType 为 OIDC 或 OAUTH 时可选填写。详情参考 OAuth 2.0 / OIDC 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResponseType: String
        # @param SignoutEndpoint: 第三方身份提供方的单点退出端点地址。配置后，用户退出当前应用时将被跳转至该地址，使第三方 IDP 的登录态也一并失效，实现单点退出（SLO）。适用于 OIDC、OAUTH、SAML 等所有支持单点退出的身份源类型。不填则退出时仅清除本平台登录态。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SignoutEndpoint: String
        # @param TokenEndpointAuthMethod: Token 端点的客户端身份验证方式，决定请求 Token 时如何传递 ClientId 和 ClientSecret。可选值：CLIENT_SECRET_POST（将凭证放在请求 Body 中传递）、CLIENT_SECRET_BASIC（将凭证通过 HTTP Basic Auth Header 传递）。当 ProviderType 为 OIDC 或 OAUTH 时可选填写，默认使用 CLIENT_SECRET_POST。详情参考 OIDC 标准。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TokenEndpointAuthMethod: String
        # @param SamlMetadata: SAML 身份提供方的 Metadata XML 内容，包含 IDP 的实体 ID、SSO 端点地址、签名证书等关键信息，平台将据此完成 SAML 协议的对接配置。仅当 ProviderType 为 SAML 时可填写，通常可从第三方 IDP 的管理控制台中下载获取。详情参考 SAML 2.0 标准。
        # @type SamlMetadata: String
        # @param RequestParametersMap: 请求参数映射配置，用于处理非标准 OAuth 协议的参数转换。默认情况下平台严格遵循 OAuth 2.0 标准进行参数传递，若对接的第三方平台（如微信、企业微信等）使用了非标准的参数名称或传参方式，可通过该字段配置自定义的参数映射规则，以确保请求参数与第三方平台的要求一致。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestParametersMap: :class:`Tencentcloud::Tcb.v20180608.models.ProviderRequestParametersMap`
        # @param ResponseParametersMap: 响应参数映射配置，用于处理非标准 OAuth 协议的响应参数转换。默认情况下平台严格遵循 OAuth 2.0 标准解析响应参数，若对接的第三方平台（如微信、企业微信等）返回了非标准的字段名称或数据结构，可通过该字段配置自定义的响应参数映射规则，将第三方返回的字段映射为平台标准字段。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResponseParametersMap: :class:`Tencentcloud::Tcb.v20180608.models.ProviderResponseParametersMap`

        attr_accessor :Issuer, :JwksUri, :ClientId, :ClientSecret, :RedirectUri, :Scope, :AuthorizationEndpoint, :TokenEndpoint, :UserinfoEndpoint, :ResponseType, :SignoutEndpoint, :TokenEndpointAuthMethod, :SamlMetadata, :RequestParametersMap, :ResponseParametersMap

        def initialize(issuer=nil, jwksuri=nil, clientid=nil, clientsecret=nil, redirecturi=nil, scope=nil, authorizationendpoint=nil, tokenendpoint=nil, userinfoendpoint=nil, responsetype=nil, signoutendpoint=nil, tokenendpointauthmethod=nil, samlmetadata=nil, requestparametersmap=nil, responseparametersmap=nil)
          @Issuer = issuer
          @JwksUri = jwksuri
          @ClientId = clientid
          @ClientSecret = clientsecret
          @RedirectUri = redirecturi
          @Scope = scope
          @AuthorizationEndpoint = authorizationendpoint
          @TokenEndpoint = tokenendpoint
          @UserinfoEndpoint = userinfoendpoint
          @ResponseType = responsetype
          @SignoutEndpoint = signoutendpoint
          @TokenEndpointAuthMethod = tokenendpointauthmethod
          @SamlMetadata = samlmetadata
          @RequestParametersMap = requestparametersmap
          @ResponseParametersMap = responseparametersmap
        end

        def deserialize(params)
          @Issuer = params['Issuer']
          @JwksUri = params['JwksUri']
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
          @RedirectUri = params['RedirectUri']
          @Scope = params['Scope']
          @AuthorizationEndpoint = params['AuthorizationEndpoint']
          @TokenEndpoint = params['TokenEndpoint']
          @UserinfoEndpoint = params['UserinfoEndpoint']
          @ResponseType = params['ResponseType']
          @SignoutEndpoint = params['SignoutEndpoint']
          @TokenEndpointAuthMethod = params['TokenEndpointAuthMethod']
          @SamlMetadata = params['SamlMetadata']
          unless params['RequestParametersMap'].nil?
            @RequestParametersMap = ProviderRequestParametersMap.new
            @RequestParametersMap.deserialize(params['RequestParametersMap'])
          end
          unless params['ResponseParametersMap'].nil?
            @ResponseParametersMap = ProviderResponseParametersMap.new
            @ResponseParametersMap.deserialize(params['ResponseParametersMap'])
          end
        end
      end

      # 三方认证入参映射。如果您的对接方不标准，则可以使用这个参数。默认情况下，该参数可以为空。比如：github,google,apple 接入，这些参数为空，但是国内的腾讯，新浪等则需要配置该参数。原因主要是：腾讯等公司在实现oauth时，未能完全遵循oauth标准。
      class ProviderRequestParametersMap < TencentCloud::Common::AbstractModel
        # @param ClientId: OAuth 标准协议中的 client_id。不同第三方平台的字段名称可能不同，例如微信平台对应 appid、新浪微博对应 app_id。
        # @type ClientId: String
        # @param ClientSecret: OAuth 标准协议中的 client_secret，用于身份认证源的密钥鉴权。请妥善保管，避免泄露。
        # @type ClientSecret: String
        # @param RedirectUri: OAuth 标准协议中的 redirect_uri，即授权回调地址。用户完成第三方认证后将重定向至该地址。
        # @type RedirectUri: String
        # @param RegisterUserRoleId: 身份源注册用户时自动绑定的角色 ID。配置后，通过该身份源注册的新用户将自动关联指定角色。
        # @type RegisterUserRoleId: String
        # @param RegisterUserAutoLicense: 身份源注册用户时是否自动授予许可证。取值范围：
        # TRUE：自动授权许可证
        # FALSE：不自动授权（默认值）
        # @type RegisterUserAutoLicense: String
        # @param AuthPosition: OAuth 获取 Token 时认证信息的请求位置。取值范围：
        # URL：将认证信息放在请求 URL 参数中
        # Headers：将认证信息放在请求 Header 中
        # Body：将认证信息放在请求 Body 中
        # @type AuthPosition: String
        # @param GrantType: OAuth 授权模式匹配的参数字段名。用于指定获取 Token 请求中 grant_type 参数对应的字段名称。
        # @type GrantType: String
        # @param ClientCredentials: OAuth 授权模式类型。用于指定 grant_type 的值，例如 client_credentials 表示客户端凭证模式。
        # @type ClientCredentials: String
        # @param AccessToken: OAuth 返回中 access_token 的映射字段名。若第三方平台返回的 Token 字段名不是标准的 access_token，可通过此字段指定实际字段名。
        # @type AccessToken: String
        # @param ExpiresIn: OAuth 返回中 Token 有效期的映射字段名。若第三方平台返回的有效期字段名不是标准的 expires_in，可通过此字段指定实际字段名。
        # @type ExpiresIn: String
        # @param RegisterUserType: 身份源注册用户时的用户类型。取值范围：
        # externalUser：外部用户
        # internalUser：内部用户
        # 默认值为 externalUser。
        # @type RegisterUserType: String

        attr_accessor :ClientId, :ClientSecret, :RedirectUri, :RegisterUserRoleId, :RegisterUserAutoLicense, :AuthPosition, :GrantType, :ClientCredentials, :AccessToken, :ExpiresIn, :RegisterUserType

        def initialize(clientid=nil, clientsecret=nil, redirecturi=nil, registeruserroleid=nil, registeruserautolicense=nil, authposition=nil, granttype=nil, clientcredentials=nil, accesstoken=nil, expiresin=nil, registerusertype=nil)
          @ClientId = clientid
          @ClientSecret = clientsecret
          @RedirectUri = redirecturi
          @RegisterUserRoleId = registeruserroleid
          @RegisterUserAutoLicense = registeruserautolicense
          @AuthPosition = authposition
          @GrantType = granttype
          @ClientCredentials = clientcredentials
          @AccessToken = accesstoken
          @ExpiresIn = expiresin
          @RegisterUserType = registerusertype
        end

        def deserialize(params)
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
          @RedirectUri = params['RedirectUri']
          @RegisterUserRoleId = params['RegisterUserRoleId']
          @RegisterUserAutoLicense = params['RegisterUserAutoLicense']
          @AuthPosition = params['AuthPosition']
          @GrantType = params['GrantType']
          @ClientCredentials = params['ClientCredentials']
          @AccessToken = params['AccessToken']
          @ExpiresIn = params['ExpiresIn']
          @RegisterUserType = params['RegisterUserType']
        end
      end

      # 三方认证出参映射。如果您的对接方不标准，则可以使用这个参数。默认情况下，该参数可以为空。比如：microsoft, github,google,apple 接入，这些参数为空，但是国内的腾讯，新浪等则需要配置该参数。原因主要是：腾讯等公司在实现oauth时，未能完全遵循oauth标准。
      class ProviderResponseParametersMap < TencentCloud::Common::AbstractModel
        # @param Sub: 用户唯一标识（sub）的映射字段名。对应 OIDC 标准中的 sub 字段，值为第三方平台返回的用户信息 JSON 中表示用户 ID 的字段路径。例如github平台填sub。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sub: String
        # @param Name: 用户名称（name）的映射字段名。对应 OIDC 标准中的 name 字段，值为第三方平台返回的用户信息 JSON 中表示用户昵称或姓名的字段路径。例如github平台填 name。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Picture: 用户头像（picture）的映射字段名。对应 OIDC 标准中的 picture 字段，值为第三方平台返回的用户信息 JSON 中表示用户头像 URL 的字段路径。需要公网可访问的url。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Picture: String
        # @param Username: 用户登录名（username）的映射字段名。对应 OIDC 标准中的 preferred_username 字段，值为第三方平台返回的用户信息 JSON 中表示用户唯一登录名的字段, 例如可使用sub或email等唯一值的字段。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Username: String
        # @param Email: 用户邮箱（email）的映射字段名。对应 OIDC 标准中的 email 字段，值为第三方平台返回的用户信息 JSON 中表示用户邮箱地址的字段。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Email: String
        # @param PhoneNumber: 用户手机号（phone_number）的映射字段名。对应 OIDC 标准中的 phone_number 字段，值为第三方平台返回的用户信息 JSON 中表示用户手机号的字段。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PhoneNumber: String
        # @param Groups: 用户角色/分组（groups）的映射字段名。对应 OIDC 标准中的 groups 字段，值为第三方平台返回的用户信息 JSON 中表示用户所属角色或分组的字段路径。支持字符串数组类型的返回值。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Groups: String

        attr_accessor :Sub, :Name, :Picture, :Username, :Email, :PhoneNumber, :Groups

        def initialize(sub=nil, name=nil, picture=nil, username=nil, email=nil, phonenumber=nil, groups=nil)
          @Sub = sub
          @Name = name
          @Picture = picture
          @Username = username
          @Email = email
          @PhoneNumber = phonenumber
          @Groups = groups
        end

        def deserialize(params)
          @Sub = params['Sub']
          @Name = params['Name']
          @Picture = params['Picture']
          @Username = params['Username']
          @Email = params['Email']
          @PhoneNumber = params['PhoneNumber']
          @Groups = params['Groups']
        end
      end

      # 云函数公网访问配置
      class PublicNetConfig < TencentCloud::Common::AbstractModel
        # @param PublicNetStatus: 是否开启公网访问能力取值['DISABLE','ENABLE']
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicNetStatus: String
        # @param EipConfig: Eip配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EipConfig: :class:`Tencentcloud::Tcb.v20180608.models.EipConfig`

        attr_accessor :PublicNetStatus, :EipConfig

        def initialize(publicnetstatus=nil, eipconfig=nil)
          @PublicNetStatus = publicnetstatus
          @EipConfig = eipconfig
        end

        def deserialize(params)
          @PublicNetStatus = params['PublicNetStatus']
          unless params['EipConfig'].nil?
            @EipConfig = EipConfig.new
            @EipConfig.deserialize(params['EipConfig'])
          end
        end
      end

      # PurgeHTTPServiceCache请求参数结构体
      class PurgeHTTPServiceCacheRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Domain: <p>HTTPService域名</p>
        # @type Domain: String
        # @param Targets: <p>Targets</p><p>参数格式：Targets 刷新目标列表，语义随 PurgeType 变化</p><p>入参限制：单次请求最多传 20 个 Target，单条 URL/prefix/host 最长 2048</p>
        # @type Targets: Array
        # @param CacheType: <p>需要刷新的缓存类型：CDN 或 EO</p><p>枚举值：</p><ul><li>EO： EO缓存</li><li>CDN： CDN缓存</li></ul><p>默认值：EO</p>
        # @type CacheType: String
        # @param PurgeType: <p>PurgeType 刷新方式（purge 粒度），TCBCDN仅支持purge_url</p><p>枚举值：</p><ul><li>PURGE_URL： URL 列表（需含协议，如 https://a.com/b.jpg）</li><li>PURGE_PREFIX： URL 前缀列表（需含协议，如 https://a.com/dir/），仅EO支持</li><li>PURGE_HOST： Hostname 列表（可为 host 或 http(s)://host），仅EO支持</li></ul><p>默认值：PURGE_URL</p>
        # @type PurgeType: String

        attr_accessor :EnvId, :Domain, :Targets, :CacheType, :PurgeType

        def initialize(envid=nil, domain=nil, targets=nil, cachetype=nil, purgetype=nil)
          @EnvId = envid
          @Domain = domain
          @Targets = targets
          @CacheType = cachetype
          @PurgeType = purgetype
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Domain = params['Domain']
          @Targets = params['Targets']
          @CacheType = params['CacheType']
          @PurgeType = params['PurgeType']
        end
      end

      # PurgeHTTPServiceCache返回参数结构体
      class PurgeHTTPServiceCacheResponse < TencentCloud::Common::AbstractModel
        # @param CacheType: <p>需要刷新的缓存类型：TCBCDN 或 EO</p><p>枚举值：</p><ul><li>EO： EO缓存</li><li>CDN： CDN缓存</li></ul>
        # @type CacheType: String
        # @param TaskId: <p>刷新任务ID</p>
        # @type TaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CacheType, :TaskId, :RequestId

        def initialize(cachetype=nil, taskid=nil, requestid=nil)
          @CacheType = cachetype
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @CacheType = params['CacheType']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # PurgePlatformHTTPServiceCache请求参数结构体
      class PurgePlatformHTTPServiceCacheRequest < TencentCloud::Common::AbstractModel
        # @param PlatformId: <p>平台id</p>
        # @type PlatformId: String
        # @param Domain: <p>HTTPService域名</p>
        # @type Domain: String
        # @param Targets: <p>Targets</p><p>参数格式：Targets 刷新目标列表，语义随 PurgeType 变化</p><p>入参限制：单次请求最多传 20 个 Target，单条 URL/prefix/host 最长 2048</p>
        # @type Targets: Array
        # @param CacheType: <p>需要刷新的缓存类型：CDN 或 EO</p><p>枚举值：</p><ul><li>EO： EO缓存</li><li>CDN： CDN缓存</li></ul><p>默认值：EO</p>
        # @type CacheType: String
        # @param PurgeType: <p>PurgeType 刷新方式（purge 粒度），TCBCDN仅支持purge_url</p><p>枚举值：</p><ul><li>PURGE_URL： URL 列表（需含协议，如 https://a.com/b.jpg）</li><li>PURGE_PREFIX： URL 前缀列表（需含协议，如 https://a.com/dir/），仅EO支持</li><li>PURGE_HOST： Hostname 列表（可为 host 或 http(s)://host），仅EO支持</li></ul><p>默认值：PURGE_URL</p>
        # @type PurgeType: String

        attr_accessor :PlatformId, :Domain, :Targets, :CacheType, :PurgeType

        def initialize(platformid=nil, domain=nil, targets=nil, cachetype=nil, purgetype=nil)
          @PlatformId = platformid
          @Domain = domain
          @Targets = targets
          @CacheType = cachetype
          @PurgeType = purgetype
        end

        def deserialize(params)
          @PlatformId = params['PlatformId']
          @Domain = params['Domain']
          @Targets = params['Targets']
          @CacheType = params['CacheType']
          @PurgeType = params['PurgeType']
        end
      end

      # PurgePlatformHTTPServiceCache返回参数结构体
      class PurgePlatformHTTPServiceCacheResponse < TencentCloud::Common::AbstractModel
        # @param CacheType: <p>需要刷新的缓存类型：TCBCDN 或 EO</p><p>枚举值：</p><ul><li>EO： EO缓存</li><li>CDN： CDN缓存</li></ul>
        # @type CacheType: String
        # @param TaskId: <p>刷新任务ID</p>
        # @type TaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CacheType, :TaskId, :RequestId

        def initialize(cachetype=nil, taskid=nil, requestid=nil)
          @CacheType = cachetype
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @CacheType = params['CacheType']
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # PushPGUserMigrations请求参数结构体
      class PushPGUserMigrationsRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境ID</p>
        # @type EnvId: String
        # @param Migrations: <p>结构化 SQL migration 列表；每项包含 Query SQL 内容</p>
        # @type Migrations: Array
        # @param LockTimeoutMs: <p>等待获取数据库锁的最长时间</p><p>单位：毫秒</p><p>默认值：5000</p>
        # @type LockTimeoutMs: Integer
        # @param StatementTimeoutMs: <p>单条 SQL 执行最长时间，超过后由 PostgreSQL 取消该语句</p><p>单位：毫秒</p><p>默认值：300000</p>
        # @type StatementTimeoutMs: Integer
        # @param Source: <p>标记请求来源</p><p>deprecated</p>
        # @type Source: String
        # @param IncludeAll: <p>为true时允许 out-of-order local migrations</p><p>默认值：false</p>
        # @type IncludeAll: Boolean

        attr_accessor :EnvId, :Migrations, :LockTimeoutMs, :StatementTimeoutMs, :Source, :IncludeAll

        def initialize(envid=nil, migrations=nil, locktimeoutms=nil, statementtimeoutms=nil, source=nil, includeall=nil)
          @EnvId = envid
          @Migrations = migrations
          @LockTimeoutMs = locktimeoutms
          @StatementTimeoutMs = statementtimeoutms
          @Source = source
          @IncludeAll = includeall
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['Migrations'].nil?
            @Migrations = []
            params['Migrations'].each do |i|
              migrationinput_tmp = MigrationInput.new
              migrationinput_tmp.deserialize(i)
              @Migrations << migrationinput_tmp
            end
          end
          @LockTimeoutMs = params['LockTimeoutMs']
          @StatementTimeoutMs = params['StatementTimeoutMs']
          @Source = params['Source']
          @IncludeAll = params['IncludeAll']
        end
      end

      # PushPGUserMigrations返回参数结构体
      class PushPGUserMigrationsResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p><p>可通过DescribeTaskResult 接口查询进度</p>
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

      # 环境qps配置
      class QpsConfig < TencentCloud::Common::AbstractModel
        # @param QpsQuota: 
        # @type QpsQuota: Integer
        # @param QpsCustomLimit: 
        # @type QpsCustomLimit: Integer

        attr_accessor :QpsQuota, :QpsCustomLimit

        def initialize(qpsquota=nil, qpscustomlimit=nil)
          @QpsQuota = qpsquota
          @QpsCustomLimit = qpscustomlimit
        end

        def deserialize(params)
          @QpsQuota = params['QpsQuota']
          @QpsCustomLimit = params['QpsCustomLimit']
        end
      end

      # ReleaseEnv请求参数结构体
      class ReleaseEnvRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param AllocateId: <p>分配请求ID</p>
        # @type AllocateId: String

        attr_accessor :EnvId, :AllocateId

        def initialize(envid=nil, allocateid=nil)
          @EnvId = envid
          @AllocateId = allocateid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @AllocateId = params['AllocateId']
        end
      end

      # ReleaseEnv返回参数结构体
      class ReleaseEnvResponse < TencentCloud::Common::AbstractModel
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

      # RenewEnv请求参数结构体
      class RenewEnvRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String
        # @param Period: 续费周期，单位：月。
        # 默认值为 1，即续费1个月。
        # @type Period: Integer
        # @param AutoVoucher: 是否自动选择代金券支付。
        # @type AutoVoucher: Boolean

        attr_accessor :EnvId, :Period, :AutoVoucher

        def initialize(envid=nil, period=nil, autovoucher=nil)
          @EnvId = envid
          @Period = period
          @AutoVoucher = autovoucher
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Period = params['Period']
          @AutoVoucher = params['AutoVoucher']
        end
      end

      # RenewEnv返回参数结构体
      class RenewEnvResponse < TencentCloud::Common::AbstractModel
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

      # RepairPGUserMigrationHistory请求参数结构体
      class RepairPGUserMigrationHistoryRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境ID</p>
        # @type EnvId: String
        # @param MigrationVersion: <p>migration版本</p><p>参数格式：14位时间格式</p><p>入参限制：纯数字</p>
        # @type MigrationVersion: String
        # @param Name: <p>migration 版本名</p><p>入参限制：限制小写字母和下划线</p>
        # @type Name: String
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>applied： 已应用</li><li>reverted： 表示删除 history 记录</li></ul>
        # @type Status: String
        # @param Reason: <p>修复原因</p>
        # @type Reason: String
        # @param Query: <p>applied的时候填写，记录应用的sql语句</p>
        # @type Query: String

        attr_accessor :EnvId, :MigrationVersion, :Name, :Status, :Reason, :Query

        def initialize(envid=nil, migrationversion=nil, name=nil, status=nil, reason=nil, query=nil)
          @EnvId = envid
          @MigrationVersion = migrationversion
          @Name = name
          @Status = status
          @Reason = reason
          @Query = query
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @MigrationVersion = params['MigrationVersion']
          @Name = params['Name']
          @Status = params['Status']
          @Reason = params['Reason']
          @Query = params['Query']
        end
      end

      # RepairPGUserMigrationHistory返回参数结构体
      class RepairPGUserMigrationHistoryResponse < TencentCloud::Common::AbstractModel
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

      # ResetPGAccountPassword请求参数结构体
      class ResetPGAccountPasswordRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Password: <p>要设置的密码</p><p>入参限制：长度8 ~ 32位，不能以&quot; / &quot;开头; 必须包含以下四项，字符种类:  小写字母： [a ~ z] 大写字母：[A ～ Z] 数字：0 - 9 特殊字符：()~!@#$%^&amp;*-+=_|{}[]:&lt;&gt;,.?/` 示例值：A8b!C2d#E4f&amp;</p>
        # @type Password: String

        attr_accessor :EnvId, :Password

        def initialize(envid=nil, password=nil)
          @EnvId = envid
          @Password = password
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @Password = params['Password']
        end
      end

      # ResetPGAccountPassword返回参数结构体
      class ResetPGAccountPasswordResponse < TencentCloud::Common::AbstractModel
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

      # 资源权限
      class ResourcePermission < TencentCloud::Common::AbstractModel
        # @param ResourceType: 资源类型。
        # @type ResourceType: String
        # @param Resource: 资源标识
        # @type Resource: String
        # @param Permission: 权限级别。取值：READONLY、PRIVATE、ADMINWRITE、ADMINONLY、CUSTOM。
        # @type Permission: String
        # @param SecurityRule: 自定义安全规则配置，当 Permission 为 CUSTOM 时返回。
        # @type SecurityRule: String

        attr_accessor :ResourceType, :Resource, :Permission, :SecurityRule

        def initialize(resourcetype=nil, resource=nil, permission=nil, securityrule=nil)
          @ResourceType = resourcetype
          @Resource = resource
          @Permission = permission
          @SecurityRule = securityrule
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @Resource = params['Resource']
          @Permission = params['Permission']
          @SecurityRule = params['SecurityRule']
        end
      end

      # RunCommands请求参数结构体
      class RunCommandsRequest < TencentCloud::Common::AbstractModel
        # @param MgoCommands: 待执行命令
        # @type MgoCommands: Array
        # @param Tag: 实例ID
        # @type Tag: String
        # @param EnvId: 环境id
        # @type EnvId: String
        # @param MongoConnector: Mongo连接器实例信息
        # @type MongoConnector: :class:`Tencentcloud::Tcb.v20180608.models.MongoConnector`

        attr_accessor :MgoCommands, :Tag, :EnvId, :MongoConnector

        def initialize(mgocommands=nil, tag=nil, envid=nil, mongoconnector=nil)
          @MgoCommands = mgocommands
          @Tag = tag
          @EnvId = envid
          @MongoConnector = mongoconnector
        end

        def deserialize(params)
          unless params['MgoCommands'].nil?
            @MgoCommands = []
            params['MgoCommands'].each do |i|
              mgocommandparam_tmp = MgoCommandParam.new
              mgocommandparam_tmp.deserialize(i)
              @MgoCommands << mgocommandparam_tmp
            end
          end
          @Tag = params['Tag']
          @EnvId = params['EnvId']
          unless params['MongoConnector'].nil?
            @MongoConnector = MongoConnector.new
            @MongoConnector.deserialize(params['MongoConnector'])
          end
        end
      end

      # RunCommands返回参数结构体
      class RunCommandsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果，返回结果为一个json字符串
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
          @Data = params['Data']
          @RequestId = params['RequestId']
        end
      end

      # RunSql请求参数结构体
      class RunSqlRequest < TencentCloud::Common::AbstractModel
        # @param Sql: 要执行的SQL语句
        # @type Sql: String
        # @param EnvId: 云开发环境ID
        # @type EnvId: String
        # @param DbInstance: 数据库连接器实例信息
        # @type DbInstance: :class:`Tencentcloud::Tcb.v20180608.models.DbInstance`
        # @param ReadOnly: 是否只读；当 `true` 时仅允许以 `SELECT/WITH/SHOW/DESCRIBE/DESC/EXPLAIN` 开头的 SQL
        # @type ReadOnly: Boolean

        attr_accessor :Sql, :EnvId, :DbInstance, :ReadOnly

        def initialize(sql=nil, envid=nil, dbinstance=nil, readonly=nil)
          @Sql = sql
          @EnvId = envid
          @DbInstance = dbinstance
          @ReadOnly = readonly
        end

        def deserialize(params)
          @Sql = params['Sql']
          @EnvId = params['EnvId']
          unless params['DbInstance'].nil?
            @DbInstance = DbInstance.new
            @DbInstance.deserialize(params['DbInstance'])
          end
          @ReadOnly = params['ReadOnly']
        end
      end

      # RunSql返回参数结构体
      class RunSqlResponse < TencentCloud::Common::AbstractModel
        # @param Items: 查询结果行，每个元素为 JSON 字符串
        # @type Items: Array
        # @param Infos: 列元数据信息，每个元素为 JSON 字符串，字段包含 `name/databaseType/nullable/length/precision/scale`
        # @type Infos: Array
        # @param RowsAffected: 受影响的行数（INSERT/UPDATE/DELETE 等语句）
        # @type RowsAffected: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Items, :Infos, :RowsAffected, :RequestId

        def initialize(items=nil, infos=nil, rowsaffected=nil, requestid=nil)
          @Items = items
          @Infos = infos
          @RowsAffected = rowsaffected
          @RequestId = requestid
        end

        def deserialize(params)
          @Items = params['Items']
          @Infos = params['Infos']
          @RowsAffected = params['RowsAffected']
          @RequestId = params['RequestId']
        end
      end

      # 云函数短信通道配置。适用于第三方短信服务商场景：用户在环境下部署名为 SendVerificationCode 的云函数，平台在发送验证码时调用该函数，函数体内由用户自行调用任意短信服务商 SDK 完成下发。
      class SMSCloudFunctionConfig < TencentCloud::Common::AbstractModel
        # @param FunctionName: <p>发送验证码的云函数名，当前仅支持 SendVerificationCode。</p><p>函数入参：</p><ul><li>Mobile：字符串（手机号，连续 E.164 格式，如 +8613800000000）</li><li>VerificationCode：字符串（验证码，如 123456）</li></ul><p>函数返回值：</p><ul><li>ErrorCode：int（0 表示成功，非 0 表示失败）</li><li>ErrorMessage：字符串（ErrorCode 非 0 时返回错误信息）</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FunctionName: String

        attr_accessor :FunctionName

        def initialize(functionname=nil)
          @FunctionName = functionname
        end

        def deserialize(params)
          @FunctionName = params['FunctionName']
        end
      end

      # 自定义短信服务商模板配置
      class SMSProviderTemplateConfig < TencentCloud::Common::AbstractModel
        # @param Vendor: <p>短信服务商类型</p><p>枚举值：</p><ul><li>TENCENT_CN： 腾讯云国内短信</li><li>TENCENT_INTL： 腾讯云国际短信</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Vendor: String
        # @param TemplateId: <p>短信服务商侧申请并审核通过的模板ID。</p><ul><li>腾讯云短信模板ID可前往 <a href="https://console.cloud.tencent.com/smsv2/csms-template">腾讯云国内短信</a> 或 <a href="https://console.cloud.tencent.com/smsv2/isms-template">国际/港澳台短信</a> 的正文模板管理查看，若向境外手机号发送短信，仅支持使用国际/港澳台短信模板。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TemplateId: String
        # @param SdkAppId: <p>短信服务商侧为应用分配的ID，按照服务商文档和要求需要此参数的，填写该参数。</p><ul><li>腾讯云国内短信和国际短信此参数必填，可以在<a href="https://console.cloud.tencent.com/smsv2/app-manage">短信控制台</a>的应用列表中查看对应的应用id。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SdkAppId: String
        # @param SignName: <p>短信服务商侧申请并审核通过的签名，按照服务商的文档和要求填写。</p><ul><li>腾讯云短信服务商，签名信息可前往 <a href="https://console.cloud.tencent.com/smsv2/csms-sign">国内短信</a> 或 <a href="https://console.cloud.tencent.com/smsv2/isms-sign">国际/港澳台短信</a> 的签名管理查看。<br> 注意：<ol><li>发送国内短信该参数必填，且需填写签名内容而非签名ID。</li><li>发送国际/港澳台短信该参数非必填。</li></ol></li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SignName: String
        # @param AuthType: <p>凭证获取方式，不传默认为 SMS_AUTH_SECRET_KEY。</p><p>枚举值：</p><ul><li>SMS_AUTH_SECRET_KEY： 密钥授权，适用于跨账号腾讯云短信 / 其它厂商短信，AK/SK 加密托管至云开发平台控制台—扩展功能—授权管理</li><li>SMS_AUTH_ASSUME_ROLE： 策略授权（角色扮演），适用于同账号腾讯云短信，需预先将短信预设策略 QcloudSMSFullAccess 授权给云开发服务角色，平台以临时凭证代发，不保存任何长期密钥。选择该方式时 SecretId / SecretKey / CredentialAuthKeyId 必须为空</li></ul><p>枚举值：</p><ul><li>SMS_AUTH_SECRET_KEY： 密钥授权，适用于跨账号腾讯云短信 / 其它厂商短信，AK/SK 加密托管至云开发平台控制台—扩展功能—授权管理</li><li>SMS_AUTH_ASSUME_ROLE： 策略授权（角色扮演），适用于同账号腾讯云短信，需预先将短信预设策略 QcloudSMSFullAccess 授权给云开发服务角色，平台以临时凭证代发，不保存任何长期密钥。选择该方式时 SecretId / SecretKey / CredentialAuthKeyId 必须为空</li></ul><p>默认值：SMS_AUTH_SECRET_KEY</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthType: String
        # @param SecretId: <p>调用短信服务商发送短信接口的调用秘钥对应的ID。</p><ul><li>调用api秘钥会保存在云开发平台控制台—扩展功能—授权管理中，如果对于短信调用的api秘钥有删除需求，可在此处进行删除，删除后，短信将无法正常发送。</li><li>腾讯云的调用api秘钥在腾讯云控制台获取，建议使用子账号的秘钥ID，并且按照最小权限配置。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretId: String
        # @param SecretKey: <p>调用短信服务商发送短信接口的调用api秘钥对应的秘钥Key。</p><ul><li>腾讯云的调用api秘钥在腾讯云控制台获取，建议使用子账号的秘钥ID, 并且按照最小权限配置。平台对于调用api秘钥key是加密存储的，不会明文存储。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretKey: String
        # @param SenderId: <p>短信服务商侧自定义短信发送的senderID，按照服务商文档和要求传参。</p><ul><li>仅国际化场景使用。部分国家/运营商支持自定义 Sender ID替代默认主叫号码。国内站点忽略此字段。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SenderId: String
        # @param TemplateExtendParam: <p>当短信自定义模板含多个占位符时，平台只负责生成验证码值，其余占位符由调用方在此提供。</p><ul><li>无需提供验证码对应的占位的值，验证码由云开发平台侧生成。</li><li>如果是命名占位的服务商的短信模板，这里的参数按照需要对应的占位的key和value，会按照对应的key和value在发送短信时，填充到模板中。</li><li>如果是序号占位的服务商的短信模板，这里的参数不需要key, 只需要填写对应的value, 会按照填写的顺序依次填充到模板中。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TemplateExtendParam: Array
        # @param CredentialAuthKeyId: <p>授权管理中密钥的自定义标识（创建 / 引用二合一），与 SecretId / SecretKey 组合决定行为：</p><ul><li>非空 + 带 SecretId/SecretKey → 以该标识创建新密钥；标识已存在时报错（keyID already exists）</li><li>非空 + 不带 SecretId/SecretKey → 引用授权管理中已存在的密钥（需归属当前环境）</li><li>空 + 带 SecretId/SecretKey → 使用平台按服务商生成的固定标识，覆盖更新（存量兼容）</li><li>空 + 不带 SecretId/SecretKey → 不修改密钥，沿用既有配置</li></ul><p>AuthType 为 SMS_AUTH_ASSUME_ROLE 时此参数必须为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CredentialAuthKeyId: String

        attr_accessor :Vendor, :TemplateId, :SdkAppId, :SignName, :AuthType, :SecretId, :SecretKey, :SenderId, :TemplateExtendParam, :CredentialAuthKeyId

        def initialize(vendor=nil, templateid=nil, sdkappid=nil, signname=nil, authtype=nil, secretid=nil, secretkey=nil, senderid=nil, templateextendparam=nil, credentialauthkeyid=nil)
          @Vendor = vendor
          @TemplateId = templateid
          @SdkAppId = sdkappid
          @SignName = signname
          @AuthType = authtype
          @SecretId = secretid
          @SecretKey = secretkey
          @SenderId = senderid
          @TemplateExtendParam = templateextendparam
          @CredentialAuthKeyId = credentialauthkeyid
        end

        def deserialize(params)
          @Vendor = params['Vendor']
          @TemplateId = params['TemplateId']
          @SdkAppId = params['SdkAppId']
          @SignName = params['SignName']
          @AuthType = params['AuthType']
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
          @SenderId = params['SenderId']
          unless params['TemplateExtendParam'].nil?
            @TemplateExtendParam = []
            params['TemplateExtendParam'].each do |i|
              smstemplateparams_tmp = SMSTemplateParams.new
              smstemplateparams_tmp.deserialize(i)
              @TemplateExtendParam << smstemplateparams_tmp
            end
          end
          @CredentialAuthKeyId = params['CredentialAuthKeyId']
        end
      end

      # 自定义短信模板中的自定义参数
      class SMSTemplateParams < TencentCloud::Common::AbstractModel
        # @param Key: <p>短信模板的自定义参数的key。如果短信厂商的自定义参数按照命名占位的，才需要此参数；如果按照序号占位的， 不需要此参数。</p><p>腾讯云短信是按照序号占位的，不需要此参数。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: <p>短信模板的自定义参数对应的value</p>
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

      # SearchClsLog请求参数结构体
      class SearchClsLogRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境唯一ID
        # @type EnvId: String
        # @param StartTime: 查询起始时间条件
        # @type StartTime: String
        # @param EndTime: 查询结束时间条件
        # @type EndTime: String
        # @param QueryString: 查询语句， 例如查询云函数：(src:app OR src:system) AND log:\"START RequestId*\"，  聚合云函数请求状态：* | select request_id, max(status_code) as status  where ((request_id='44738f94-16dd-11f1-****' AND retry_num=0) AND retry_num=0)) AND status_code!=202 group by request_id, retry_num 查询云数据库[文档型]：module:database， 查询云数据库[文档型]事件：module:database AND eventType:(MongoSlowQuery)，MongoSlowQuery为文档型数据库慢查询事件 查询云数据库[SQL型]：module:rdb， 查询云数据库[SQL型]事件：module:rdb AND eventType:(MysqlFreeze OR MysqlRecover OR MysqlSlowQuery)，MysqlFreeze为mysql数据库冻结事件、MysqlRecover为mysql数据库恢复事件、MysqlSlowQuery为mysql数据库慢查询事件 查询审批流：module:workflow， 查询模型：module:model， 查询用户权限：module:auth， 查询大模型：module:llm AND logType:llm-tracelog 查询网关服务调用：logType:accesslog 查询应用发布/删除事件：module:app AND eventType:(AppProdPub OR AppProdDel)，AppProdPub为应用发布事件，AppProdDel为应用删除事件 以上仅为示例语句，实际使用时请根据具体日志内容进行调整，查询语句需严格遵循CLS（Cloud Log Service）语法规范 详细的语法规则请参考官方档：https://cloud.tencent.com/document/product/614/47044
        # @type QueryString: String
        # @param Limit: 单次要返回的日志条数，单次返回的最大条数为100
        # @type Limit: Integer
        # @param Context: 加载更多使用，透传上次返回的 context 值，获取后续的日志内容，通过游标最多可获取10000条，请尽可能缩小时间范围
        # @type Context: String
        # @param Sort: 按时间排序 asc（升序）或者 desc（降序），默认为 desc
        # @type Sort: String
        # @param UseLucene: 是否使用Lucene语法，默认为false
        # @type UseLucene: Boolean

        attr_accessor :EnvId, :StartTime, :EndTime, :QueryString, :Limit, :Context, :Sort, :UseLucene

        def initialize(envid=nil, starttime=nil, endtime=nil, querystring=nil, limit=nil, context=nil, sort=nil, uselucene=nil)
          @EnvId = envid
          @StartTime = starttime
          @EndTime = endtime
          @QueryString = querystring
          @Limit = limit
          @Context = context
          @Sort = sort
          @UseLucene = uselucene
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @QueryString = params['QueryString']
          @Limit = params['Limit']
          @Context = params['Context']
          @Sort = params['Sort']
          @UseLucene = params['UseLucene']
        end
      end

      # SearchClsLog返回参数结构体
      class SearchClsLogResponse < TencentCloud::Common::AbstractModel
        # @param LogResults: 日志内容结果
        # @type LogResults: :class:`Tencentcloud::Tcb.v20180608.models.LogResObject`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogResults, :RequestId

        def initialize(logresults=nil, requestid=nil)
          @LogResults = logresults
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LogResults'].nil?
            @LogResults = LogResObject.new
            @LogResults.deserialize(params['LogResults'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 会话参数

      # 同[SessionConfig](https://document.capi.woa.com/document/product/583/17244#SessionConfig)
      class SessionConfig < TencentCloud::Common::AbstractModel
        # @param SessionSource: <p>session 来源，三选一：&#39;HEADER&#39;, &#39;COOKIE&#39;, &#39;QUERY_STRING&#39;</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionSource: String
        # @param SessionName: <p>session 名称，以字母开头，非首字母可包含数字、字母、下划线、中划线，长度5-40个字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionName: String
        # @param MaximumConcurrencySessionPerInstance: <p>最大并发会话数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaximumConcurrencySessionPerInstance: Integer
        # @param MaximumTTLInSeconds: <p>生命周期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaximumTTLInSeconds: Integer
        # @param MaximumIdleTimeInSeconds: <p>空闲时长</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaximumIdleTimeInSeconds: Integer
        # @param SessionPath: <p>session 对应的路径信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionPath: String
        # @param IdleTimeoutStrategy: <p>自动销毁 FATAL、自动暂停PAUSE， 只有启动安全隔离的时候才会有</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IdleTimeoutStrategy: String

        attr_accessor :SessionSource, :SessionName, :MaximumConcurrencySessionPerInstance, :MaximumTTLInSeconds, :MaximumIdleTimeInSeconds, :SessionPath, :IdleTimeoutStrategy

        def initialize(sessionsource=nil, sessionname=nil, maximumconcurrencysessionperinstance=nil, maximumttlinseconds=nil, maximumidletimeinseconds=nil, sessionpath=nil, idletimeoutstrategy=nil)
          @SessionSource = sessionsource
          @SessionName = sessionname
          @MaximumConcurrencySessionPerInstance = maximumconcurrencysessionperinstance
          @MaximumTTLInSeconds = maximumttlinseconds
          @MaximumIdleTimeInSeconds = maximumidletimeinseconds
          @SessionPath = sessionpath
          @IdleTimeoutStrategy = idletimeoutstrategy
        end

        def deserialize(params)
          @SessionSource = params['SessionSource']
          @SessionName = params['SessionName']
          @MaximumConcurrencySessionPerInstance = params['MaximumConcurrencySessionPerInstance']
          @MaximumTTLInSeconds = params['MaximumTTLInSeconds']
          @MaximumIdleTimeInSeconds = params['MaximumIdleTimeInSeconds']
          @SessionPath = params['SessionPath']
          @IdleTimeoutStrategy = params['IdleTimeoutStrategy']
        end
      end

      # session 源配置
      class SessionSourceInfo < TencentCloud::Common::AbstractModel
        # @param SessionSource: <p>session 来源</p><p>枚举值：</p><ul><li>HEADER： 请求头</li><li>COOKIE： 请求cookie</li><li>QUERY_STRING： 请求query</li></ul>
        # @type SessionSource: String
        # @param SessionName: <p>session 名称，以字母开头，非首字母可包含数字、字母、下划线、中划线，长度5-40个字符</p>
        # @type SessionName: String
        # @param SessionPath: <p>session 对应的路径信息</p>
        # @type SessionPath: String

        attr_accessor :SessionSource, :SessionName, :SessionPath

        def initialize(sessionsource=nil, sessionname=nil, sessionpath=nil)
          @SessionSource = sessionsource
          @SessionName = sessionname
          @SessionPath = sessionpath
        end

        def deserialize(params)
          @SessionSource = params['SessionSource']
          @SessionName = params['SessionName']
          @SessionPath = params['SessionPath']
        end
      end

      # 静态托管的执行命令
      class StaticCmd < TencentCloud::Common::AbstractModel
        # @param BuildCmd: 构建命令
        # @type BuildCmd: String
        # @param InstallCmd: 安装命令
        # @type InstallCmd: String
        # @param DeployCmd: 部署命令
        # @type DeployCmd: String

        attr_accessor :BuildCmd, :InstallCmd, :DeployCmd

        def initialize(buildcmd=nil, installcmd=nil, deploycmd=nil)
          @BuildCmd = buildcmd
          @InstallCmd = installcmd
          @DeployCmd = deploycmd
        end

        def deserialize(params)
          @BuildCmd = params['BuildCmd']
          @InstallCmd = params['InstallCmd']
          @DeployCmd = params['DeployCmd']
        end
      end

      # 云应用静态托管配置
      class StaticConfig < TencentCloud::Common::AbstractModel
        # @param Framework: 框架类型：vue、react、nextjs 等
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Framework: String
        # @param NodeJsVersion: Node.js 版本，默认 20
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeJsVersion: String
        # @param AppPath: 访问路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppPath: String
        # @param BuildPath: 构建目录
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BuildPath: String
        # @param ZipFileUrl: ZIP 文件地址（BuildType=ZIP/TEMPLATE 时使用）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZipFileUrl: String
        # @param CosTimestamp: COS 时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosTimestamp: String
        # @param CosSuffix: COS 文件后缀
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosSuffix: String
        # @param CodeSource: 代码源平台：github、gitlab、gitee
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CodeSource: String
        # @param CodeRepo: 代码仓库
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CodeRepo: String
        # @param CodeBranch: 代码分支
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CodeBranch: String
        # @param StaticCmd: 构建参数 JSON 字符串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StaticCmd: :class:`Tencentcloud::Tcb.v20180608.models.StaticCmd`
        # @param StaticEnv: 构建环境变量 JSON 字符串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StaticEnv: :class:`Tencentcloud::Tcb.v20180608.models.StaticEnvironment`

        attr_accessor :Framework, :NodeJsVersion, :AppPath, :BuildPath, :ZipFileUrl, :CosTimestamp, :CosSuffix, :CodeSource, :CodeRepo, :CodeBranch, :StaticCmd, :StaticEnv

        def initialize(framework=nil, nodejsversion=nil, apppath=nil, buildpath=nil, zipfileurl=nil, costimestamp=nil, cossuffix=nil, codesource=nil, coderepo=nil, codebranch=nil, staticcmd=nil, staticenv=nil)
          @Framework = framework
          @NodeJsVersion = nodejsversion
          @AppPath = apppath
          @BuildPath = buildpath
          @ZipFileUrl = zipfileurl
          @CosTimestamp = costimestamp
          @CosSuffix = cossuffix
          @CodeSource = codesource
          @CodeRepo = coderepo
          @CodeBranch = codebranch
          @StaticCmd = staticcmd
          @StaticEnv = staticenv
        end

        def deserialize(params)
          @Framework = params['Framework']
          @NodeJsVersion = params['NodeJsVersion']
          @AppPath = params['AppPath']
          @BuildPath = params['BuildPath']
          @ZipFileUrl = params['ZipFileUrl']
          @CosTimestamp = params['CosTimestamp']
          @CosSuffix = params['CosSuffix']
          @CodeSource = params['CodeSource']
          @CodeRepo = params['CodeRepo']
          @CodeBranch = params['CodeBranch']
          unless params['StaticCmd'].nil?
            @StaticCmd = StaticCmd.new
            @StaticCmd.deserialize(params['StaticCmd'])
          end
          unless params['StaticEnv'].nil?
            @StaticEnv = StaticEnvironment.new
            @StaticEnv.deserialize(params['StaticEnv'])
          end
        end
      end

      # 静态托管的环境变量参数
      class StaticEnvironment < TencentCloud::Common::AbstractModel
        # @param Variables: 环境变量数组
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Variables: Array

        attr_accessor :Variables

        def initialize(variables=nil)
          @Variables = variables
        end

        def deserialize(params)
          unless params['Variables'].nil?
            @Variables = []
            params['Variables'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @Variables << variable_tmp
            end
          end
        end
      end

      # 静态CDN资源信息
      class StaticStorageInfo < TencentCloud::Common::AbstractModel
        # @param StaticDomain: <p>静态CDN域名</p>
        # @type StaticDomain: String
        # @param DefaultDirName: <p>静态CDN默认文件夹，当前为根目录</p>
        # @type DefaultDirName: String
        # @param Status: <p>资源状态(process/online/offline/init)</p>
        # @type Status: String
        # @param Region: <p>cos所属区域</p>
        # @type Region: String
        # @param Bucket: <p>bucket信息</p>
        # @type Bucket: String
        # @param AccessExpire: <p>到期时间（秒级时间戳）</p>
        # @type AccessExpire: Integer
        # @param ExternalStorage: <p>外部存储。</p>
        # @type ExternalStorage: :class:`Tencentcloud::Tcb.v20180608.models.ExternalStorage`

        attr_accessor :StaticDomain, :DefaultDirName, :Status, :Region, :Bucket, :AccessExpire, :ExternalStorage

        def initialize(staticdomain=nil, defaultdirname=nil, status=nil, region=nil, bucket=nil, accessexpire=nil, externalstorage=nil)
          @StaticDomain = staticdomain
          @DefaultDirName = defaultdirname
          @Status = status
          @Region = region
          @Bucket = bucket
          @AccessExpire = accessexpire
          @ExternalStorage = externalstorage
        end

        def deserialize(params)
          @StaticDomain = params['StaticDomain']
          @DefaultDirName = params['DefaultDirName']
          @Status = params['Status']
          @Region = params['Region']
          @Bucket = params['Bucket']
          @AccessExpire = params['AccessExpire']
          unless params['ExternalStorage'].nil?
            @ExternalStorage = ExternalStorage.new
            @ExternalStorage.deserialize(params['ExternalStorage'])
          end
        end
      end

      # 静态托管资源信息
      class StaticStoreInfo < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnvId: String
        # @param CdnDomain: 静态域名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CdnDomain: String
        # @param Bucket: COS桶
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Bucket: String
        # @param Regoin: cos区域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Regoin: String
        # @param Status: 资源状态:init(初始化)/process(处理中)/online(上线)/destroying(销毁中)/offline(下线))
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param Region: 地域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String

        attr_accessor :EnvId, :CdnDomain, :Bucket, :Regoin, :Status, :Region
        extend Gem::Deprecate
        deprecate :Regoin, :none, 2026, 12
        deprecate :Regoin=, :none, 2026, 12

        def initialize(envid=nil, cdndomain=nil, bucket=nil, regoin=nil, status=nil, region=nil)
          @EnvId = envid
          @CdnDomain = cdndomain
          @Bucket = bucket
          @Regoin = regoin
          @Status = status
          @Region = region
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @CdnDomain = params['CdnDomain']
          @Bucket = params['Bucket']
          @Regoin = params['Regoin']
          @Status = params['Status']
          @Region = params['Region']
        end
      end

      # 状态原因描述
      class StatusReason < TencentCloud::Common::AbstractModel
        # @param ErrorCode: <p>错误码</p>
        # @type ErrorCode: String
        # @param ErrorMessage: <p>错误描述</p>
        # @type ErrorMessage: String

        attr_accessor :ErrorCode, :ErrorMessage

        def initialize(errorcode=nil, errormessage=nil)
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
        end

        def deserialize(params)
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
        end
      end

      # StorageInfo 资源信息
      class StorageInfo < TencentCloud::Common::AbstractModel
        # @param Region: <p>资源所属地域。<br>当前支持ap-shanghai</p>
        # @type Region: String
        # @param Bucket: <p>桶名，存储资源的唯一标识</p>
        # @type Bucket: String
        # @param CdnDomain: <p>cdn 域名</p>
        # @type CdnDomain: String
        # @param AppId: <p>资源所属用户的腾讯云appId</p>
        # @type AppId: String
        # @param ExternalStorage: <p>外部存储介质相关信息。</p>
        # @type ExternalStorage: :class:`Tencentcloud::Tcb.v20180608.models.ExternalStorage`

        attr_accessor :Region, :Bucket, :CdnDomain, :AppId, :ExternalStorage

        def initialize(region=nil, bucket=nil, cdndomain=nil, appid=nil, externalstorage=nil)
          @Region = region
          @Bucket = bucket
          @CdnDomain = cdndomain
          @AppId = appid
          @ExternalStorage = externalstorage
        end

        def deserialize(params)
          @Region = params['Region']
          @Bucket = params['Bucket']
          @CdnDomain = params['CdnDomain']
          @AppId = params['AppId']
          unless params['ExternalStorage'].nil?
            @ExternalStorage = ExternalStorage.new
            @ExternalStorage.deserialize(params['ExternalStorage'])
          end
        end
      end

      # 表信息
      class TableInfo < TencentCloud::Common::AbstractModel
        # @param TableName: 表名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableName: String
        # @param Count: 表中文档数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer
        # @param Size: 表的大小（即表中文档总大小），单位：字节
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Size: Integer
        # @param IndexCount: 索引数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexCount: Integer
        # @param IndexSize: 索引占用空间，单位：字节
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexSize: Integer

        attr_accessor :TableName, :Count, :Size, :IndexCount, :IndexSize

        def initialize(tablename=nil, count=nil, size=nil, indexcount=nil, indexsize=nil)
          @TableName = tablename
          @Count = count
          @Size = size
          @IndexCount = indexcount
          @IndexSize = indexsize
        end

        def deserialize(params)
          @TableName = params['TableName']
          @Count = params['Count']
          @Size = params['Size']
          @IndexCount = params['IndexCount']
          @IndexSize = params['IndexSize']
        end
      end

      # 标签键值对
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

      # tke集群信息
      class TkeClusterInfo < TencentCloud::Common::AbstractModel
        # @param ClusterId: 集群ID
        # @type ClusterId: String
        # @param VpcId: 集群的vpcId
        # @type VpcId: String
        # @param VersionClbSubnetId: 版本内网CLB所在子网Id
        # @type VersionClbSubnetId: String

        attr_accessor :ClusterId, :VpcId, :VersionClbSubnetId

        def initialize(clusterid=nil, vpcid=nil, versionclbsubnetid=nil)
          @ClusterId = clusterid
          @VpcId = vpcid
          @VersionClbSubnetId = versionclbsubnetid
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @VpcId = params['VpcId']
          @VersionClbSubnetId = params['VersionClbSubnetId']
        end
      end

      # UnbindStorageSource请求参数结构体
      class UnbindStorageSourceRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: 环境ID
        # @type EnvId: String

        attr_accessor :EnvId

        def initialize(envid=nil)
          @EnvId = envid
        end

        def deserialize(params)
          @EnvId = params['EnvId']
        end
      end

      # UnbindStorageSource返回参数结构体
      class UnbindStorageSourceResponse < TencentCloud::Common::AbstractModel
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

      # UpdateAIModel请求参数结构体
      class UpdateAIModelRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境id</p>
        # @type EnvId: String
        # @param GroupName: <p>分组名</p>
        # @type GroupName: String
        # @param BaseUrl: <p>模型地址</p><p>枚举值：</p><ul><li>http://default.tcb： 默认模型地址，custom模型切换为builtin模型时使用</li></ul>
        # @type BaseUrl: String
        # @param Models: <p>模型名列表</p><p>Models 列表更新采用全量替换</p>
        # @type Models: Array
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param Status: <p>模型状态, 1: 开启, 2: 关闭</p>
        # @type Status: Integer
        # @param Secret: <p>模型密钥</p>
        # @type Secret: :class:`Tencentcloud::Tcb.v20180608.models.AIModelSecret`

        attr_accessor :EnvId, :GroupName, :BaseUrl, :Models, :Remark, :Status, :Secret

        def initialize(envid=nil, groupname=nil, baseurl=nil, models=nil, remark=nil, status=nil, secret=nil)
          @EnvId = envid
          @GroupName = groupname
          @BaseUrl = baseurl
          @Models = models
          @Remark = remark
          @Status = status
          @Secret = secret
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @GroupName = params['GroupName']
          @BaseUrl = params['BaseUrl']
          unless params['Models'].nil?
            @Models = []
            params['Models'].each do |i|
              aimodel_tmp = AIModel.new
              aimodel_tmp.deserialize(i)
              @Models << aimodel_tmp
            end
          end
          @Remark = params['Remark']
          @Status = params['Status']
          unless params['Secret'].nil?
            @Secret = AIModelSecret.new
            @Secret.deserialize(params['Secret'])
          end
        end
      end

      # UpdateAIModel返回参数结构体
      class UpdateAIModelResponse < TencentCloud::Common::AbstractModel
        # @param Count: <p>更新数量</p>
        # @type Count: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Count, :RequestId

        def initialize(count=nil, requestid=nil)
          @Count = count
          @RequestId = requestid
        end

        def deserialize(params)
          @Count = params['Count']
          @RequestId = params['RequestId']
        end
      end

      # UpdateFunctionCode请求参数结构体
      class UpdateFunctionCodeRequest < TencentCloud::Common::AbstractModel
        # @param FunctionName: <p>创建的函数名称</p>
        # @type FunctionName: String
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Handler: <p>函数处理方法名称</p>
        # @type Handler: String
        # @param Namespace: <p>函数所属命名空间</p>
        # @type Namespace: String
        # @param InstallDependency: <p>在线依赖安装</p>
        # @type InstallDependency: String
        # @param Publish: <p>在更新时是否同步发布新版本，默认为：FALSE，不发布 示例值：FALSE</p>
        # @type Publish: String
        # @param Code: <p>包含函数代码文件的zip格式文件</p>
        # @type Code: :class:`Tencentcloud::Tcb.v20180608.models.CodeReq`
        # @param CodeSource: <p>代码来源方式，支持 ZipFile, Cos, Inline 之一 示例值：Cos</p>
        # @type CodeSource: String

        attr_accessor :FunctionName, :EnvId, :Handler, :Namespace, :InstallDependency, :Publish, :Code, :CodeSource

        def initialize(functionname=nil, envid=nil, handler=nil, namespace=nil, installdependency=nil, publish=nil, code=nil, codesource=nil)
          @FunctionName = functionname
          @EnvId = envid
          @Handler = handler
          @Namespace = namespace
          @InstallDependency = installdependency
          @Publish = publish
          @Code = code
          @CodeSource = codesource
        end

        def deserialize(params)
          @FunctionName = params['FunctionName']
          @EnvId = params['EnvId']
          @Handler = params['Handler']
          @Namespace = params['Namespace']
          @InstallDependency = params['InstallDependency']
          @Publish = params['Publish']
          unless params['Code'].nil?
            @Code = CodeReq.new
            @Code.deserialize(params['Code'])
          end
          @CodeSource = params['CodeSource']
        end
      end

      # UpdateFunctionCode返回参数结构体
      class UpdateFunctionCodeResponse < TencentCloud::Common::AbstractModel
        # @param SCFErrorCode: <p>调用scf返回的错误码</p>
        # @type SCFErrorCode: String
        # @param SCFErrorMsg: <p>错误码对应的描述信息</p>
        # @type SCFErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SCFErrorCode, :SCFErrorMsg, :RequestId

        def initialize(scferrorcode=nil, scferrormsg=nil, requestid=nil)
          @SCFErrorCode = scferrorcode
          @SCFErrorMsg = scferrormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @SCFErrorCode = params['SCFErrorCode']
          @SCFErrorMsg = params['SCFErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # UpdateFunctionConfiguration请求参数结构体
      class UpdateFunctionConfigurationRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param FunctionName: <p>要修改的函数名称</p>
        # @type FunctionName: String
        # @param Description: <p>函数描述。最大支持 1000 个英文字母、数字、空格、逗号和英文句号，支持中文</p>
        # @type Description: String
        # @param MemorySize: <p>函数运行时内存大小，默认为 128 M，可选范围64M、128 M-3072 M，以 128MB 为阶梯。</p>
        # @type MemorySize: Integer
        # @param Timeout: <p>函数最长执行时间，单位为秒，可选值范围 1-900 秒，默认为 3 秒</p>
        # @type Timeout: Integer
        # @param Environment: <p>函数的环境变量</p>
        # @type Environment: :class:`Tencentcloud::Tcb.v20180608.models.FunctionEnvironment`
        # @param VpcConfig: <p>函数的私有网络配置</p><p>云函数绑定 VPC 会消耗 HAVIP，每个私有网络、子网与安全组组合消耗 1 个 HAVIP，每个账号默认允许创建 10 个 HAVIP，即可绑定 10 个 VPC。详见 <a href="https://cloud.tencent.com/document/product/215/36691">HAVIP 概述</a> 与 <a href="https://cloud.tencent.com/document/product/215/36692">HAVIP 限制说明</a>。</p>
        # @type VpcConfig: :class:`Tencentcloud::Tcb.v20180608.models.FunctionVpcConfig`
        # @param PublicNetConfig: <p>公网访问配置</p>
        # @type PublicNetConfig: :class:`Tencentcloud::Tcb.v20180608.models.FunctionPublicNetConfig`
        # @param InstanceConcurrencyConfig: <p>单实例多并发配置。只支持Web函数。</p>
        # @type InstanceConcurrencyConfig: :class:`Tencentcloud::Tcb.v20180608.models.InstanceConcurrencyConfig`
        # @param Runtime: <p>函数运行环境，创建时指定，目前不支持修改。</p>
        # @type Runtime: String
        # @param Role: <p>函数绑定的角色</p>
        # @type Role: String
        # @param InstallDependency: <p>在线依赖安装，TRUE 表示安装，仅支持 Node.js 函数。 </p><p>默认值：FALSE</p>
        # @type InstallDependency: String
        # @param ClsTopicId: <p>日志投递到的cls Topic ID</p>
        # @type ClsTopicId: String
        # @param ClsLogsetId: <p>日志投递到的cls日志集ID</p>
        # @type ClsLogsetId: String
        # @param Publish: <p>在更新时是否同步发布新版本</p><p>默认值：FALSE</p>
        # @type Publish: String
        # @param L5Enable: <p>是否开启L5访问能力，TRUE 为开启，FALSE为关闭</p>
        # @type L5Enable: String
        # @param Layers: <p>函数要关联的层版本列表，层的版本会按照在列表中顺序依次覆盖。</p>
        # @type Layers: Array
        # @param DeadLetterConfig: <p>函数关联的死信队列信息</p>
        # @type DeadLetterConfig: :class:`Tencentcloud::Tcb.v20180608.models.DeadLetterConfig`
        # @param CfsConfig: <p>文件系统配置入参，用于云函数绑定CFS文件系统</p>
        # @type CfsConfig: :class:`Tencentcloud::Tcb.v20180608.models.CfsConfig`
        # @param InitTimeout: <p>函数初始化执行超时时间</p>
        # @type InitTimeout: Integer
        # @param ProtocolParams: <p>HTTP函数配置ProtocolType访问协议，当前协议可配置的参数</p>
        # @type ProtocolParams: :class:`Tencentcloud::Tcb.v20180608.models.ProtocolParams`
        # @param DnsCache: <p>是否开启Dns缓存能力。只支持EVENT函数。</p><p>默认值：FALSE</p>
        # @type DnsCache: String
        # @param IntranetConfig: <p>内网访问配置</p>
        # @type IntranetConfig: :class:`Tencentcloud::Tcb.v20180608.models.IntranetConfigIn`
        # @param IgnoreSysLog: <p>忽略系统日志上报</p>
        # @type IgnoreSysLog: String
        # @param SessionSourceConfig: <p>session源配置</p>
        # @type SessionSourceConfig: Array
        # @param RequestType: <p>请求类型</p><p>枚举值：</p><ul><li>Session-Based： 基于会话</li><li>Request-Based： 基于请求</li></ul>
        # @type RequestType: String

        attr_accessor :EnvId, :FunctionName, :Description, :MemorySize, :Timeout, :Environment, :VpcConfig, :PublicNetConfig, :InstanceConcurrencyConfig, :Runtime, :Role, :InstallDependency, :ClsTopicId, :ClsLogsetId, :Publish, :L5Enable, :Layers, :DeadLetterConfig, :CfsConfig, :InitTimeout, :ProtocolParams, :DnsCache, :IntranetConfig, :IgnoreSysLog, :SessionSourceConfig, :RequestType

        def initialize(envid=nil, functionname=nil, description=nil, memorysize=nil, timeout=nil, environment=nil, vpcconfig=nil, publicnetconfig=nil, instanceconcurrencyconfig=nil, runtime=nil, role=nil, installdependency=nil, clstopicid=nil, clslogsetid=nil, publish=nil, l5enable=nil, layers=nil, deadletterconfig=nil, cfsconfig=nil, inittimeout=nil, protocolparams=nil, dnscache=nil, intranetconfig=nil, ignoresyslog=nil, sessionsourceconfig=nil, requesttype=nil)
          @EnvId = envid
          @FunctionName = functionname
          @Description = description
          @MemorySize = memorysize
          @Timeout = timeout
          @Environment = environment
          @VpcConfig = vpcconfig
          @PublicNetConfig = publicnetconfig
          @InstanceConcurrencyConfig = instanceconcurrencyconfig
          @Runtime = runtime
          @Role = role
          @InstallDependency = installdependency
          @ClsTopicId = clstopicid
          @ClsLogsetId = clslogsetid
          @Publish = publish
          @L5Enable = l5enable
          @Layers = layers
          @DeadLetterConfig = deadletterconfig
          @CfsConfig = cfsconfig
          @InitTimeout = inittimeout
          @ProtocolParams = protocolparams
          @DnsCache = dnscache
          @IntranetConfig = intranetconfig
          @IgnoreSysLog = ignoresyslog
          @SessionSourceConfig = sessionsourceconfig
          @RequestType = requesttype
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @FunctionName = params['FunctionName']
          @Description = params['Description']
          @MemorySize = params['MemorySize']
          @Timeout = params['Timeout']
          unless params['Environment'].nil?
            @Environment = FunctionEnvironment.new
            @Environment.deserialize(params['Environment'])
          end
          unless params['VpcConfig'].nil?
            @VpcConfig = FunctionVpcConfig.new
            @VpcConfig.deserialize(params['VpcConfig'])
          end
          unless params['PublicNetConfig'].nil?
            @PublicNetConfig = FunctionPublicNetConfig.new
            @PublicNetConfig.deserialize(params['PublicNetConfig'])
          end
          unless params['InstanceConcurrencyConfig'].nil?
            @InstanceConcurrencyConfig = InstanceConcurrencyConfig.new
            @InstanceConcurrencyConfig.deserialize(params['InstanceConcurrencyConfig'])
          end
          @Runtime = params['Runtime']
          @Role = params['Role']
          @InstallDependency = params['InstallDependency']
          @ClsTopicId = params['ClsTopicId']
          @ClsLogsetId = params['ClsLogsetId']
          @Publish = params['Publish']
          @L5Enable = params['L5Enable']
          unless params['Layers'].nil?
            @Layers = []
            params['Layers'].each do |i|
              functionlayer_tmp = FunctionLayer.new
              functionlayer_tmp.deserialize(i)
              @Layers << functionlayer_tmp
            end
          end
          unless params['DeadLetterConfig'].nil?
            @DeadLetterConfig = DeadLetterConfig.new
            @DeadLetterConfig.deserialize(params['DeadLetterConfig'])
          end
          unless params['CfsConfig'].nil?
            @CfsConfig = CfsConfig.new
            @CfsConfig.deserialize(params['CfsConfig'])
          end
          @InitTimeout = params['InitTimeout']
          unless params['ProtocolParams'].nil?
            @ProtocolParams = ProtocolParams.new
            @ProtocolParams.deserialize(params['ProtocolParams'])
          end
          @DnsCache = params['DnsCache']
          unless params['IntranetConfig'].nil?
            @IntranetConfig = IntranetConfigIn.new
            @IntranetConfig.deserialize(params['IntranetConfig'])
          end
          @IgnoreSysLog = params['IgnoreSysLog']
          unless params['SessionSourceConfig'].nil?
            @SessionSourceConfig = []
            params['SessionSourceConfig'].each do |i|
              sessionsourceinfo_tmp = SessionSourceInfo.new
              sessionsourceinfo_tmp.deserialize(i)
              @SessionSourceConfig << sessionsourceinfo_tmp
            end
          end
          @RequestType = params['RequestType']
        end
      end

      # UpdateFunctionConfiguration返回参数结构体
      class UpdateFunctionConfigurationResponse < TencentCloud::Common::AbstractModel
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

      # UpdateTable请求参数结构体
      class UpdateTableRequest < TencentCloud::Common::AbstractModel
        # @param TableName: <p>表名</p>
        # @type TableName: String
        # @param Tag: <p>FlexDB实例ID</p>
        # @type Tag: String
        # @param DropIndexes: <p>待删除索引信息</p>
        # @type DropIndexes: Array
        # @param CreateIndexes: <p>待创建索引信息</p>
        # @type CreateIndexes: Array
        # @param EnvId: <p>云开发环境ID</p>
        # @type EnvId: String
        # @param MongoConnector: <p>MongoDB连接器配置</p>
        # @type MongoConnector: :class:`Tencentcloud::Tcb.v20180608.models.MongoConnector`

        attr_accessor :TableName, :Tag, :DropIndexes, :CreateIndexes, :EnvId, :MongoConnector

        def initialize(tablename=nil, tag=nil, dropindexes=nil, createindexes=nil, envid=nil, mongoconnector=nil)
          @TableName = tablename
          @Tag = tag
          @DropIndexes = dropindexes
          @CreateIndexes = createindexes
          @EnvId = envid
          @MongoConnector = mongoconnector
        end

        def deserialize(params)
          @TableName = params['TableName']
          @Tag = params['Tag']
          unless params['DropIndexes'].nil?
            @DropIndexes = []
            params['DropIndexes'].each do |i|
              dropindex_tmp = DropIndex.new
              dropindex_tmp.deserialize(i)
              @DropIndexes << dropindex_tmp
            end
          end
          unless params['CreateIndexes'].nil?
            @CreateIndexes = []
            params['CreateIndexes'].each do |i|
              createindex_tmp = CreateIndex.new
              createindex_tmp.deserialize(i)
              @CreateIndexes << createindex_tmp
            end
          end
          @EnvId = params['EnvId']
          unless params['MongoConnector'].nil?
            @MongoConnector = MongoConnector.new
            @MongoConnector.deserialize(params['MongoConnector'])
          end
        end
      end

      # UpdateTable返回参数结构体
      class UpdateTableResponse < TencentCloud::Common::AbstractModel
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

      # UpgradePGInstanceToDedicated请求参数结构体
      class UpgradePGInstanceToDedicatedRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>云开发环境ID</p>
        # @type EnvId: String
        # @param SwitchTag: <p>切换时机</p><p>枚举值：</p><ul><li>0： 立即切换</li><li>1： 指定时间切换</li></ul>
        # @type SwitchTag: Integer
        # @param SwitchStartTime: <p>切换开始时间</p><p>参数格式：15:04:05</p>
        # @type SwitchStartTime: String
        # @param SwitchEndTime: <p>切换结束时间</p><p>参数格式：15:04:05</p>
        # @type SwitchEndTime: String
        # @param SpecCode: <p>PG 规格</p>
        # @type SpecCode: String
        # @param Storage: <p>存储空间大小</p>
        # @type Storage: Integer

        attr_accessor :EnvId, :SwitchTag, :SwitchStartTime, :SwitchEndTime, :SpecCode, :Storage

        def initialize(envid=nil, switchtag=nil, switchstarttime=nil, switchendtime=nil, speccode=nil, storage=nil)
          @EnvId = envid
          @SwitchTag = switchtag
          @SwitchStartTime = switchstarttime
          @SwitchEndTime = switchendtime
          @SpecCode = speccode
          @Storage = storage
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          @SwitchTag = params['SwitchTag']
          @SwitchStartTime = params['SwitchStartTime']
          @SwitchEndTime = params['SwitchEndTime']
          @SpecCode = params['SpecCode']
          @Storage = params['Storage']
        end
      end

      # UpgradePGInstanceToDedicated返回参数结构体
      class UpgradePGInstanceToDedicatedResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p><p>可通过DescribeTaskResult 接口查询进度</p>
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

      # 用户信息
      class User < TencentCloud::Common::AbstractModel
        # @param Uid: 用户ID
        # @type Uid: String
        # @param Name: 用户名
        # @type Name: String
        # @param Type: 用户类型：internalUser-内部用户、externalUser-外部用户
        # @type Type: String
        # @param UserStatus: 用户状态：ACTIVE（激活）、BLOCKED（冻结）
        # @type UserStatus: String
        # @param NickName: 用户昵称
        # @type NickName: String
        # @param Phone: 手机号
        # @type Phone: String
        # @param Email: 邮箱
        # @type Email: String
        # @param AvatarUrl: 头像链接
        # @type AvatarUrl: String
        # @param Description: 用户描述
        # @type Description: String

        attr_accessor :Uid, :Name, :Type, :UserStatus, :NickName, :Phone, :Email, :AvatarUrl, :Description

        def initialize(uid=nil, name=nil, type=nil, userstatus=nil, nickname=nil, phone=nil, email=nil, avatarurl=nil, description=nil)
          @Uid = uid
          @Name = name
          @Type = type
          @UserStatus = userstatus
          @NickName = nickname
          @Phone = phone
          @Email = email
          @AvatarUrl = avatarurl
          @Description = description
        end

        def deserialize(params)
          @Uid = params['Uid']
          @Name = params['Name']
          @Type = params['Type']
          @UserStatus = params['UserStatus']
          @NickName = params['NickName']
          @Phone = params['Phone']
          @Email = params['Email']
          @AvatarUrl = params['AvatarUrl']
          @Description = params['Description']
        end
      end

      # VPC信息
      class VPCInfo < TencentCloud::Common::AbstractModel
        # @param UniqVpcId: <p>VPC 唯一 ID</p><p>参数格式：vpc-xxxxx</p>
        # @type UniqVpcId: String
        # @param Region: <p>VPC 所在地域</p><p>参数格式：ap-xxxx</p>
        # @type Region: String

        attr_accessor :UniqVpcId, :Region

        def initialize(uniqvpcid=nil, region=nil)
          @UniqVpcId = uniqvpcid
          @Region = region
        end

        def deserialize(params)
          @UniqVpcId = params['UniqVpcId']
          @Region = params['Region']
        end
      end

      # VPC 白名单列表配置
      class VPCWhiteListConfig < TencentCloud::Common::AbstractModel
        # @param Action: <p>VPC 白名单配置状态</p><p>枚举值：</p><ul><li>OPEN： 开启白名单，VPCs 必填，覆盖写入</li><li>CLOSE： 关闭白名单，VPCs 填入时，覆盖写入</li></ul>
        # @type Action: String
        # @param VPCs: <p>VPC 信息</p>
        # @type VPCs: Array

        attr_accessor :Action, :VPCs

        def initialize(action=nil, vpcs=nil)
          @Action = action
          @VPCs = vpcs
        end

        def deserialize(params)
          @Action = params['Action']
          unless params['VPCs'].nil?
            @VPCs = []
            params['VPCs'].each do |i|
              vpcinfo_tmp = VPCInfo.new
              vpcinfo_tmp.deserialize(i)
              @VPCs << vpcinfo_tmp
            end
          end
        end
      end

      # 资源用量明细结构
      class ValueDetail < TencentCloud::Common::AbstractModel
        # @param CalcTime: <p>时间</p>
        # @type CalcTime: String
        # @param RawValue: <p>原始资源用量</p>
        # @type RawValue: Integer
        # @param CreditsValue: <p>资源点用量</p>
        # @type CreditsValue: Float
        # @param DeductValue: <p>资源点套餐内用量</p>
        # @type DeductValue: Float
        # @param PackageDeductValue: <p>资源点资源包用量</p>
        # @type PackageDeductValue: Float
        # @param ReportValue: <p>资源点按量用量</p>
        # @type ReportValue: Float

        attr_accessor :CalcTime, :RawValue, :CreditsValue, :DeductValue, :PackageDeductValue, :ReportValue

        def initialize(calctime=nil, rawvalue=nil, creditsvalue=nil, deductvalue=nil, packagedeductvalue=nil, reportvalue=nil)
          @CalcTime = calctime
          @RawValue = rawvalue
          @CreditsValue = creditsvalue
          @DeductValue = deductvalue
          @PackageDeductValue = packagedeductvalue
          @ReportValue = reportvalue
        end

        def deserialize(params)
          @CalcTime = params['CalcTime']
          @RawValue = params['RawValue']
          @CreditsValue = params['CreditsValue']
          @DeductValue = params['DeductValue']
          @PackageDeductValue = params['PackageDeductValue']
          @ReportValue = params['ReportValue']
        end
      end

      # 对象变量
      class Variable < TencentCloud::Common::AbstractModel
        # @param Key: <p>变量的名称</p>
        # @type Key: String
        # @param Value: <p>变量的值</p>
        # @type Value: String
        # @param ValueFrom: <p>环境变量引用来源，用于通过 FieldRef 引用环境级 Secret。仅 CBF 云函数环境支持。</p><p>入参限制：与 Value 字段互斥，指定非空 ValueFrom.FieldRef.FieldPath 时 Value 必须为空；单函数最多支持 100 条 Secret 引用，且全部环境变量（字面量与引用声明）规范化 JSON 总大小不超过 32 KiB。</p><p>查询函数（GetFunction）返回结果中，可通过 ValueFrom.FieldRef.FieldPath 是否非空判断该变量是否为引用变量。</p>
        # @type ValueFrom: :class:`Tencentcloud::Tcb.v20180608.models.VariableValueFrom`

        attr_accessor :Key, :Value, :ValueFrom

        def initialize(key=nil, value=nil, valuefrom=nil)
          @Key = key
          @Value = value
          @ValueFrom = valuefrom
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          unless params['ValueFrom'].nil?
            @ValueFrom = VariableValueFrom.new
            @ValueFrom.deserialize(params['ValueFrom'])
          end
        end
      end

      # 环境变量字段引用配置，用于通过字段路径引用环境级 Secret。
      class VariableFieldRef < TencentCloud::Common::AbstractModel
        # @param FieldPath: <p>引用的环境级 Secret 字段路径。</p><p>参数格式：cloudbase.env.secrets.&lt;NAME&gt;，例如 cloudbase.env.secrets.DB_PASSWORD。</p><p>入参限制：Secret 名称 &lt;NAME&gt; 长度为 2~64 字节，须以大写字母开头，仅支持大写字母、数字与下划线（正则 ^[A-Z][A-Z0-9_]{1,63}$），不支持多级子路径或通配符。</p>
        # @type FieldPath: String
        # @param Optional: <p>是否为可选引用。false 表示必需引用，创建或更新函数时校验目标 Secret 必须存在；true 表示可选引用，写入时不校验存在性，运行期目标 Secret 不存在时跳过注入。</p><p>默认值：false</p><p>未指定 FieldPath 时不允许将 Optional 设为 true。</p>
        # @type Optional: Boolean

        attr_accessor :FieldPath, :Optional

        def initialize(fieldpath=nil, optional=nil)
          @FieldPath = fieldpath
          @Optional = optional
        end

        def deserialize(params)
          @FieldPath = params['FieldPath']
          @Optional = params['Optional']
        end
      end

      # 环境变量引用来源配置，支持通过 FieldRef 引用环境级 Secret。
      class VariableValueFrom < TencentCloud::Common::AbstractModel
        # @param FieldRef: <p>引用的字段路径配置对象，用于指定引用的环境级 Secret 路径与是否可选。</p>
        # @type FieldRef: :class:`Tencentcloud::Tcb.v20180608.models.VariableFieldRef`

        attr_accessor :FieldRef

        def initialize(fieldref=nil)
          @FieldRef = fieldref
        end

        def deserialize(params)
          unless params['FieldRef'].nil?
            @FieldRef = VariableFieldRef.new
            @FieldRef.deserialize(params['FieldRef'])
          end
        end
      end

      # 登录短信验证码发送配置。用于管理登录时使用的短信验证码发送的通道相关设置，目前提供云开发默认短信包和客户自定义短信包，自定义短信包可以通过自定义apis或者自定义短信模板的方式接入，推荐使用云开发默认短信包，方便快捷。
      # - 如果使用自定义APIs发送短信，方法命名规则
      # 方法名称：发送验证码
      # 方法标识：SendVerificationCode
      # 入参
      # Mobile：字符串（手机号，如：“+86 + 手机号”）
      # VerificationCode：字符串（验证码，如：“123456”）
      # 返回值
      # ErrorCode：int（0 表示成功，非 0 表示失败）
      # ErrorMessage：字符串（ErrorCode 非 0 时，返回错误信息）
      # - 如果使用自定义短信模板发送短信时，需要按照对应的短信服务商的要求，申请并审核通过对应的短信模板后，在云开发平台配置自定义短信模板，云开发平台对于短信模板不会做其他操作和限制，只做短信发送的逻辑，其他的操作限制都由短信服务商自身提供。
      class VerificationConfig < TencentCloud::Common::AbstractModel
        # @param Type: <p>短信验证码发送通道类型。</p><p>枚举值：</p><ul><li>default： 使用默认云开发短信包发送短信</li><li>apis： 使用云开发自定义 APIs 作为短信发送通道，需配合 Name 和 Method 参数使用。不传则不修改当前配置。</li><li>template： 自定义短信模板配置，需要配置TemplateProvider</li><li>function： 使用云函数作为短信发送通道，需配合 CloudFunction 参数使用</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Name: <p>自定义 APIs 数据源唯一标识，当 Type 为 apis 时必填。用于定位微搭 APIs 中对应的数据源。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Method: <p>自定义 APIs 方法名，当 Type 为 apis 时必填。指定微搭 APIs 中用于发送验证码的方法。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Method: String
        # @param SmsDayLimit: <p>单个手机号每日短信发送上限。默认值为 30，传 -1 表示不限制，如果设置为不限制，需要注意恶意攻击，导致短信套餐用量计费问题。仅支持正整数或 -1。不传则不修改当前配置。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SmsDayLimit: Integer
        # @param TemplateProvider: <p>自定义短信服务商模板配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TemplateProvider: :class:`Tencentcloud::Tcb.v20180608.models.SMSProviderTemplateConfig`
        # @param CloudFunction: <p>云函数短信通道配置，当 Type 为 function 时必填</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CloudFunction: :class:`Tencentcloud::Tcb.v20180608.models.SMSCloudFunctionConfig`

        attr_accessor :Type, :Name, :Method, :SmsDayLimit, :TemplateProvider, :CloudFunction

        def initialize(type=nil, name=nil, method=nil, smsdaylimit=nil, templateprovider=nil, cloudfunction=nil)
          @Type = type
          @Name = name
          @Method = method
          @SmsDayLimit = smsdaylimit
          @TemplateProvider = templateprovider
          @CloudFunction = cloudfunction
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @Method = params['Method']
          @SmsDayLimit = params['SmsDayLimit']
          unless params['TemplateProvider'].nil?
            @TemplateProvider = SMSProviderTemplateConfig.new
            @TemplateProvider.deserialize(params['TemplateProvider'])
          end
          unless params['CloudFunction'].nil?
            @CloudFunction = SMSCloudFunctionConfig.new
            @CloudFunction.deserialize(params['CloudFunction'])
          end
        end
      end

      # VerifyHTTPServiceRoute单项前置校验结果
      class VerifyHTTPServiceRouteCheckItem < TencentCloud::Common::AbstractModel
        # @param Status: <p>检查状态</p><p>枚举值：</p><ul><li>PASS： 通过</li><li>SKIPPED： 跳过（无需校验，视为通过）</li><li>FAIL： 失败</li></ul><p>默认值：SKIPPED</p>
        # @type Status: String
        # @param Code: <p>前置校验子项失败原因枚举，仅在 Status=FAIL 时有值，供前端根据 Code 精确渲染提示与操作指引</p><p>枚举值：</p><ul><li>INTERNAL_CHECK_ERROR： 预检过程中依赖服务/内部资源异常</li><li>OWNERSHIP_DNS_LOOKUP_FAILED： DNS解析失败</li><li>OWNERSHIP_VERIFY_FAILED： DNS记录内容与预期dns记录值不匹配</li><li>CERT_VERIFY_FAILED： 证书校验失败：不匹配当前域名 / 已过期 / 不属于当前 uin 等</li><li>QUOTA_EXCEEDED： 域名或路径数量超出配额限制</li><li>ROUTE_CONFLICT： 存在同域名下已被占用的路径，前端应提示用户修改路径</li><li>DOMAIN_IN_USE： 域名已被其他环境占用，无法在当前环境接入</li><li>NON_INTERNAL_ACCOUNT： 使用了内部域名但当前账号不是内部账号</li><li>DOMAIN_IN_BLACKLIST： 域名被列入黑名单，禁止接入</li><li>CDN_RESOURCE_PROCESSING： CDN 资源正处于变更中，需稍后重试</li><li>CDN_RESOURCE_OFFLINE： CDN 资源已下线，需重新上线后才能绑定</li><li>EO_OWNERSHIP_VERIFY_FAILED： EdgeOne 侧归属权未通过，响应体中 OwnershipVerification 会给出，EdgeOne要求配置的 DNS/文件 verification 指引</li><li>EO_DOMAIN_NOT_ICP： EdgeOne 检测到域名未备案</li><li>EO_DOMAIN_IN_USE： EdgeOne 检测到域名已被其他账号接入 EdgeOne</li></ul>
        # @type Code: String
        # @param Message: <p>详细描述；Skipped 时给出跳过原因；Pass 时可为空</p>
        # @type Message: String
        # @param OwnershipVerification: <p>域名归属权验证指引信息，仅在所有权校验未通过时有值</p>
        # @type OwnershipVerification: :class:`Tencentcloud::Tcb.v20180608.models.OwnershipVerificationInfo`

        attr_accessor :Status, :Code, :Message, :OwnershipVerification

        def initialize(status=nil, code=nil, message=nil, ownershipverification=nil)
          @Status = status
          @Code = code
          @Message = message
          @OwnershipVerification = ownershipverification
        end

        def deserialize(params)
          @Status = params['Status']
          @Code = params['Code']
          @Message = params['Message']
          unless params['OwnershipVerification'].nil?
            @OwnershipVerification = OwnershipVerificationInfo.new
            @OwnershipVerification.deserialize(params['OwnershipVerification'])
          end
        end
      end

      # VerifyHTTPServiceRoute请求参数结构体
      class VerifyHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param EnvId: <p>环境ID</p>
        # @type EnvId: String
        # @param Domain: <p>域名路由信息</p>
        # @type Domain: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceDomainParam`

        attr_accessor :EnvId, :Domain

        def initialize(envid=nil, domain=nil)
          @EnvId = envid
          @Domain = domain
        end

        def deserialize(params)
          @EnvId = params['EnvId']
          unless params['Domain'].nil?
            @Domain = HTTPServiceDomainParam.new
            @Domain.deserialize(params['Domain'])
          end
        end
      end

      # VerifyHTTPServiceRoute返回参数结构体
      class VerifyHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
        # @param Passed: <p>前置校验总开关。所有启用的检查项均为 PASS 或 SKIPPED 时为 true，任一检查项为 FAIL 时为 false。当为 false 时，前端应根据各 CheckItem 的 Code 精确渲染错误提示和操作指引；当为 true 时可继续调用 CreateHTTPServiceRoute 完成创建。 示例值：false</p>
        # @type Passed: Boolean
        # @param Ownership: <p>域名归属权校验结果</p>
        # @type Ownership: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param Cert: <p>证书校验结果；CertId 为空时 Status=SKIPPED</p>
        # @type Cert: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param Quota: <p>域名/路径数量配额校验结果</p>
        # @type Quota: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param RouteConflict: <p>同域名下路由路径冲突校验结果</p>
        # @type RouteConflict: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param DomainConflict: <p>域名被其他环境占用校验结果</p>
        # @type DomainConflict: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param InternalAccount: <p>内部域名且非内部账号校验结果</p>
        # @type InternalAccount: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param Blacklist: <p>域名黑名单校验结果</p>
        # @type Blacklist: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param CDNResource: <p>AccessType=CDN 时 CDN 资源存在性 / 状态校验结果（含 ICP 未备案的提示）</p>
        # @type CDNResource: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param EO: <p>AccessType=EO 时的 EdgeOne 预检结果（域名冲突/备案/归属权）</p>
        # @type EO: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Passed, :Ownership, :Cert, :Quota, :RouteConflict, :DomainConflict, :InternalAccount, :Blacklist, :CDNResource, :EO, :RequestId

        def initialize(passed=nil, ownership=nil, cert=nil, quota=nil, routeconflict=nil, domainconflict=nil, internalaccount=nil, blacklist=nil, cdnresource=nil, eo=nil, requestid=nil)
          @Passed = passed
          @Ownership = ownership
          @Cert = cert
          @Quota = quota
          @RouteConflict = routeconflict
          @DomainConflict = domainconflict
          @InternalAccount = internalaccount
          @Blacklist = blacklist
          @CDNResource = cdnresource
          @EO = eo
          @RequestId = requestid
        end

        def deserialize(params)
          @Passed = params['Passed']
          unless params['Ownership'].nil?
            @Ownership = VerifyHTTPServiceRouteCheckItem.new
            @Ownership.deserialize(params['Ownership'])
          end
          unless params['Cert'].nil?
            @Cert = VerifyHTTPServiceRouteCheckItem.new
            @Cert.deserialize(params['Cert'])
          end
          unless params['Quota'].nil?
            @Quota = VerifyHTTPServiceRouteCheckItem.new
            @Quota.deserialize(params['Quota'])
          end
          unless params['RouteConflict'].nil?
            @RouteConflict = VerifyHTTPServiceRouteCheckItem.new
            @RouteConflict.deserialize(params['RouteConflict'])
          end
          unless params['DomainConflict'].nil?
            @DomainConflict = VerifyHTTPServiceRouteCheckItem.new
            @DomainConflict.deserialize(params['DomainConflict'])
          end
          unless params['InternalAccount'].nil?
            @InternalAccount = VerifyHTTPServiceRouteCheckItem.new
            @InternalAccount.deserialize(params['InternalAccount'])
          end
          unless params['Blacklist'].nil?
            @Blacklist = VerifyHTTPServiceRouteCheckItem.new
            @Blacklist.deserialize(params['Blacklist'])
          end
          unless params['CDNResource'].nil?
            @CDNResource = VerifyHTTPServiceRouteCheckItem.new
            @CDNResource.deserialize(params['CDNResource'])
          end
          unless params['EO'].nil?
            @EO = VerifyHTTPServiceRouteCheckItem.new
            @EO.deserialize(params['EO'])
          end
          @RequestId = params['RequestId']
        end
      end

      # VerifyPlatformHTTPServiceRoute请求参数结构体
      class VerifyPlatformHTTPServiceRouteRequest < TencentCloud::Common::AbstractModel
        # @param PlatformId: <p>平台id</p>
        # @type PlatformId: String
        # @param Domain: <p>域名路由信息</p>
        # @type Domain: :class:`Tencentcloud::Tcb.v20180608.models.HTTPServiceDomainParam`

        attr_accessor :PlatformId, :Domain

        def initialize(platformid=nil, domain=nil)
          @PlatformId = platformid
          @Domain = domain
        end

        def deserialize(params)
          @PlatformId = params['PlatformId']
          unless params['Domain'].nil?
            @Domain = HTTPServiceDomainParam.new
            @Domain.deserialize(params['Domain'])
          end
        end
      end

      # VerifyPlatformHTTPServiceRoute返回参数结构体
      class VerifyPlatformHTTPServiceRouteResponse < TencentCloud::Common::AbstractModel
        # @param Passed: <p>前置校验总开关。所有启用的检查项均为 PASS 或 SKIPPED 时为 true，任一检查项为 FAIL 时为 false。当为 false 时，前端应根据各 CheckItem 的 Code 精确渲染错误提示和操作指引；当为 true 时可继续调用 CreateHTTPServiceRoute 完成创建。 示例值：false</p>
        # @type Passed: Boolean
        # @param Ownership: <p>域名归属权校验结果</p>
        # @type Ownership: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param Cert: <p>证书校验结果；CertId 为空时 Status=SKIPPED</p>
        # @type Cert: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param Quota: <p>域名/路径数量配额校验结果</p>
        # @type Quota: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param RouteConflict: <p>同域名下路由路径冲突校验结果</p>
        # @type RouteConflict: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param DomainConflict: <p>域名被其他环境占用校验结果</p>
        # @type DomainConflict: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param InternalAccount: <p>内部域名且非内部账号校验结果</p>
        # @type InternalAccount: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param Blacklist: <p>域名黑名单校验结果</p>
        # @type Blacklist: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param CDNResource: <p>AccessType=CDN 时 CDN 资源存在性 / 状态校验结果（含 ICP 未备案的提示）</p>
        # @type CDNResource: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param EO: <p>AccessType=EO 时的 EdgeOne 预检结果（域名冲突/备案/归属权）</p>
        # @type EO: :class:`Tencentcloud::Tcb.v20180608.models.VerifyHTTPServiceRouteCheckItem`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Passed, :Ownership, :Cert, :Quota, :RouteConflict, :DomainConflict, :InternalAccount, :Blacklist, :CDNResource, :EO, :RequestId

        def initialize(passed=nil, ownership=nil, cert=nil, quota=nil, routeconflict=nil, domainconflict=nil, internalaccount=nil, blacklist=nil, cdnresource=nil, eo=nil, requestid=nil)
          @Passed = passed
          @Ownership = ownership
          @Cert = cert
          @Quota = quota
          @RouteConflict = routeconflict
          @DomainConflict = domainconflict
          @InternalAccount = internalaccount
          @Blacklist = blacklist
          @CDNResource = cdnresource
          @EO = eo
          @RequestId = requestid
        end

        def deserialize(params)
          @Passed = params['Passed']
          unless params['Ownership'].nil?
            @Ownership = VerifyHTTPServiceRouteCheckItem.new
            @Ownership.deserialize(params['Ownership'])
          end
          unless params['Cert'].nil?
            @Cert = VerifyHTTPServiceRouteCheckItem.new
            @Cert.deserialize(params['Cert'])
          end
          unless params['Quota'].nil?
            @Quota = VerifyHTTPServiceRouteCheckItem.new
            @Quota.deserialize(params['Quota'])
          end
          unless params['RouteConflict'].nil?
            @RouteConflict = VerifyHTTPServiceRouteCheckItem.new
            @RouteConflict.deserialize(params['RouteConflict'])
          end
          unless params['DomainConflict'].nil?
            @DomainConflict = VerifyHTTPServiceRouteCheckItem.new
            @DomainConflict.deserialize(params['DomainConflict'])
          end
          unless params['InternalAccount'].nil?
            @InternalAccount = VerifyHTTPServiceRouteCheckItem.new
            @InternalAccount.deserialize(params['InternalAccount'])
          end
          unless params['Blacklist'].nil?
            @Blacklist = VerifyHTTPServiceRouteCheckItem.new
            @Blacklist.deserialize(params['Blacklist'])
          end
          unless params['CDNResource'].nil?
            @CDNResource = VerifyHTTPServiceRouteCheckItem.new
            @CDNResource.deserialize(params['CDNResource'])
          end
          unless params['EO'].nil?
            @EO = VerifyHTTPServiceRouteCheckItem.new
            @EO.deserialize(params['EO'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 同[WSParams](https://document.capi.woa.com/document/product/583/17244#WSParams)
      class WSParams < TencentCloud::Common::AbstractModel
        # @param IdleTimeOut: <p>空闲超时时间, 单位秒，默认15s。可配置范围1~1800s。</p>
        # @type IdleTimeOut: Integer

        attr_accessor :IdleTimeOut

        def initialize(idletimeout=nil)
          @IdleTimeOut = idletimeout
        end

        def deserialize(params)
          @IdleTimeOut = params['IdleTimeOut']
        end
      end

      # 安全网关自定义配置
      class WxGatewayCustomConfig < TencentCloud::Common::AbstractModel
        # @param IsOpenXRealIp: 是否开启x-real-ip
        # @type IsOpenXRealIp: Boolean
        # @param BanConfig: 封禁配置
        # @type BanConfig: :class:`Tencentcloud::Tcb.v20180608.models.BanConfig`
        # @param SourceIpType: 获取源ip方式，PPV1(Proxy Protocol V1)、PPV2(Proxy Protocol V2)、TOA(tcp option address)
        # @type SourceIpType: String
        # @param LogConfig: 日志信息
        # @type LogConfig: :class:`Tencentcloud::Tcb.v20180608.models.CustomLogConfig`
        # @param IsAcceptHttpOne: 是否开启http1.0
        # @type IsAcceptHttpOne: Boolean

        attr_accessor :IsOpenXRealIp, :BanConfig, :SourceIpType, :LogConfig, :IsAcceptHttpOne

        def initialize(isopenxrealip=nil, banconfig=nil, sourceiptype=nil, logconfig=nil, isaccepthttpone=nil)
          @IsOpenXRealIp = isopenxrealip
          @BanConfig = banconfig
          @SourceIpType = sourceiptype
          @LogConfig = logconfig
          @IsAcceptHttpOne = isaccepthttpone
        end

        def deserialize(params)
          @IsOpenXRealIp = params['IsOpenXRealIp']
          unless params['BanConfig'].nil?
            @BanConfig = BanConfig.new
            @BanConfig.deserialize(params['BanConfig'])
          end
          @SourceIpType = params['SourceIpType']
          unless params['LogConfig'].nil?
            @LogConfig = CustomLogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          @IsAcceptHttpOne = params['IsAcceptHttpOne']
        end
      end

    end
  end
end

