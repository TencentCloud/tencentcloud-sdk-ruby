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

require 'json'

module TencentCloud
  module Tcb
    module V20180608
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2018-06-08'
            api_endpoint = 'tcb.tencentcloudapi.com'
            sdk_version = 'TCB_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 添加身份认证源。在指定云开发环境下创建一个新的身份认证源，支持 OAuth 2.0、OIDC、SAML 2.0 等标准协议，以及自定义登录和邮箱登录等多种认证方式。
        # 创建时需指定身份源协议类型（ProviderType）并配置对应的协议连接参数（Config）。若身份源 ID 已存在将返回错误。
        # 限制：一个环境最大可允许加入20个认证源。

        # @param request: Request instance for AddProvider.
        # @type request: :class:`Tencentcloud::tcb::V20180608::AddProviderRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::AddProviderResponse`
        def AddProvider(request)
          body = send_request('AddProvider', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddProviderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 从环境池里立即取出1个环境

        # @param request: Request instance for AllocateEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::AllocateEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::AllocateEnvResponse`
        def AllocateEnv(request)
          body = send_request('AllocateEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AllocateEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 白名单接口，申请Tcb角色临时凭证

        # @param request: Request instance for AssumeRoleForAllocatedEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::AssumeRoleForAllocatedEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::AssumeRoleForAllocatedEnvResponse`
        def AssumeRoleForAllocatedEnv(request)
          body = send_request('AssumeRoleForAllocatedEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AssumeRoleForAllocatedEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 绑定自定义CLS日志主题

        # **绑定自定义 CLS 日志主题需调用腾讯云 CLS「[DescribeTopics](https://cloud.tencent.com/document/api/614/56454)」接口，按传入的 `Region` 拉取用户日志主题列表，仅筛选 `AssumerName` 为空的自有主题，并将其 `LogsetId`、`TopicId` 分别回填为绑定参数 `ClsLogsetId`、`ClsTopicId`（地域取请求参数 `Region` 作为 `ClsRegion`）。**

        # @param request: Request instance for BindCls.
        # @type request: :class:`Tencentcloud::tcb::V20180608::BindClsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::BindClsResponse`
        def BindCls(request)
          body = send_request('BindCls', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BindClsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 为云存储绑定外部云存储源。
        # 将一个用户自有的 COS桶 作为外部存储源绑定到指定云开发环境的云存储。绑定后，该环境的云存储文件操作将指向此桶，通过 BasePath 路径前缀实现与其他环境的数据隔离。
        # 每个环境仅允许绑定 1 个外部云存储源。

        # @param request: Request instance for BindStorageSource.
        # @type request: :class:`Tencentcloud::tcb::V20180608::BindStorageSourceRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::BindStorageSourceResponse`
        def BindStorageSource(request)
          body = send_request('BindStorageSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BindStorageSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 检查是否开通Tcb服务

        # @param request: Request instance for CheckTcbService.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CheckTcbServiceRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CheckTcbServiceResponse`
        def CheckTcbService(request)
          body = send_request('CheckTcbService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CheckTcbServiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建 AI 模型配置分组。云开发标准版及以上套餐才可使用

        # 支持自定义类型（custom）：用户自行提供模型服务地址（baseUrl）和访问密钥，分组名可自由命名，适用于接入第三方或自建模型服务。

        # 注意：内置类型（builtin）分组由云开发平台统一创建和管理，不支持通过此接口创建。如需修改内置分组的模型列表或启用状态，请使用 [UpdateAIModel](https://cloud.tencent.com/document/product/876/131316) 接口。

        # 创建成功后，可通过 [DescribeAIModels](https://cloud.tencent.com/document/product/876/131318) 接口查询分组信息，并在云开发 AI+ 功能中使用所配置的模型。

        # @param request: Request instance for CreateAIModel.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateAIModelRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateAIModelResponse`
        def CreateAIModel(request)
          body = send_request('CreateAIModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAIModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建云开发平台的API Key。在指定云开发环境下创建一个 API Key 访问凭证。支持两种类型：api_key（服务端管理员访问凭证，以管理员身份签发，可设置有效期，不设置有效期则永不过期，单个环境最多创建 5 个）和 publish_key（前端匿名访问凭证，固定有效期，每个环境仅保留一个）。创建成功后将返回 API Key 明文 Token，该值仅在创建时返回一次，请妥善保存。需要管理员权限。
        # 权限范围与注意事项：
        #  - api_key 是以"管理员身份"签发的访问凭证，持有该 Token 即拥有腾讯云云开发数据流（含数据库、云函数、云存储、托管等）资源的完整访问与操作权限。该凭证不区分子资源粒度，一旦泄露等同于环境管理员权限被泄露，请按"高敏感凭证"管理： 仅用于服务端调用、严禁下发到前端/客户端、严禁写入代码仓库或日志、定期轮换并回收闲置凭证。
        #  - 在为子账号 / 协作者 / RAM 子用户授权该接口权限时，须先评估该子账号是否有资格获得该环境的管理员级数据流权限，能创建 api_key ≈ 能拥有环境管理员权限。

        # @param request: Request instance for CreateApiKey.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateApiKeyRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateApiKeyResponse`
        def CreateApiKey(request)
          body = send_request('CreateApiKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateApiKeyResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 增加安全域名。
        # 云开发会校验网页应用请求的来源域名，您需要将来源域名加入到WEB安全域名列表中。
        # 可以通过接口 [DescribeAuthDomains](https://cloud.tencent.com/document/product/876/42151) 获取当前已绑定生效的安全域名。

        # 注意⚠️
        #   安全域名绑定成功之后，需要几分钟时间逐步生效。

        # @param request: Request instance for CreateAuthDomain.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateAuthDomainRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateAuthDomainResponse`
        def CreateAuthDomain(request)
          body = send_request('CreateAuthDomain', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAuthDomainResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-创建认证用户

        # @param request: Request instance for CreateAuthUser.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateAuthUserRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateAuthUserResponse`
        def CreateAuthUser(request)
          body = send_request('CreateAuthUser', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAuthUserResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建云开发产品计费订单，用于以下几种场景：
        # 1. 购买云开发环境
        # 2. 续费云开发环境
        # 3. 变更云开发环境套餐
        # 4. 购买云开发资源包
        # 5. 购买云开发大促包

        # 该接口支持下单并支付(CreateAndPay=true时)，此时会自动在腾讯云账户中扣除余额（余额不足会下单失败）。
        # 该接口支持自动扣除代金券（AutoVoucher=true时），符合条件的代金券会被自动扣除。

        # @param request: Request instance for CreateBillDeal.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateBillDealRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateBillDealResponse`
        def CreateBillDeal(request)
          body = send_request('CreateBillDeal', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateBillDealResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建云应用

        # @param request: Request instance for CreateCloudApp.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateCloudAppRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateCloudAppResponse`
        def CreateCloudApp(request)
          body = send_request('CreateCloudApp', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudAppResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-创建自定义OAuth2/OIDC Provider(需先打开CustomOauthEnabled)。
        # 注：微信小程序、微信公众号、微信开放平台、钉钉和飞书的身份源使用AuthV3版本的[添加第三方身份源](https://cloud.tencent.com/document/api/876/129357)接口来创建。

        # @param request: Request instance for CreateCustomAuthProvider.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateCustomAuthProviderRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateCustomAuthProviderResponse`
        def CreateCustomAuthProvider(request)
          body = send_request('CreateCustomAuthProvider', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCustomAuthProviderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建自定义登录密钥。在指定云开发环境下生成一对 RSA 1024 位非对称密钥对，系统仅存储公钥，私钥仅在创建时返回一次且不可恢复，请妥善保存。创建新密钥后，该环境下原有未设置过期时间的旧密钥将被自动标记为 2 小时后过期，请确保客户端及时更新密钥配置。
        # 返回的 KeyID 和 PrivateKey 需与环境 ID 一起组装为 JSON 配置文件，供客户端 Admin SDK 初始化时使用，文件格式如下：
        # {
        #   "private_key_id": "<返回的 KeyID>",
        #   "private_key": "<返回的 PrivateKey>",
        #   "env_id": "<请求时传入的 EnvId>"
        # }

        # @param request: Request instance for CreateCustomLoginKey.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateCustomLoginKeyRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateCustomLoginKeyResponse`
        def CreateCustomLoginKey(request)
          body = send_request('CreateCustomLoginKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCustomLoginKeyResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于购买云开发环境。
        # 该接口会自动下单并支付，会在腾讯云账户中扣除余额（余额不足会下单失败）。
        # 该接口支持自动扣除代金券（AutoVoucher=true时），符合条件的代金券会被自动扣除。
        # 环境下单成功之后会返回EnvId。EnvId是全局唯一表示。
        # 环境发货是异步行为，后续可以通过接口 [DescribeEnvs ](https://cloud.tencent.com/document/product/876/34820) 查询环境状态和各项资源信息；通过 [DescribeBillingInfo](https://cloud.tencent.com/document/product/876/94390) 查询环境套餐信息，包括 到期时间、当前套餐等。

        # @param request: Request instance for CreateEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateEnvResponse`
        def CreateEnv(request)
          body = send_request('CreateEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # **创建环境日志资源**

        # 环境开通后，若用户需要开启检索日志功能，需调用此接口进行日志资源的开通。

        # > **注意**：日志资源的开通为**异步操作**，接口调用成功后并不代表日志资源已立即可用。

        # **如何确认日志开通状态：**

        # 可通过 [DescribeEnvs](https://cloud.tencent.com/document/product/876/34820) 接口轮询查询日志开通结果，建议每 5 秒轮询一次，最长等待 5 分钟。在返回的数据结构 [EnvInfo](https://cloud.tencent.com/document/api/876/34822#EnvInfo) 中，检查 `LogServices` 字段下 `LogServiceInfo` 是否包含有效的日志主题（Topic）等相关信息，以此判断日志资源是否已成功开通：

        # - **已开通**：`LogServiceInfo` 中存在日志主题 ID 等有效信息
        # - **未开通 / 开通中**：`LogServiceInfo` 为空或相关字段缺失

        # @param request: Request instance for CreateEnvResource.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateEnvResourceRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateEnvResourceResponse`
        def CreateEnvResource(request)
          body = send_request('CreateEnvResource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEnvResourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建云函数

        # @param request: Request instance for CreateFunction.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateFunctionRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateFunctionResponse`
        def CreateFunction(request)
          body = send_request('CreateFunction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateFunctionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口CreateHTTPServiceRoute用于创建HTTP访问服务路由。如果不传Domain.Routes，仅创建域名信息。首次创建域名后需要调用DescribeHTTPServiceRoute查询域名状态，如果状态是PROCESSING，需要轮询查询域名状态直到SUCCESS或者FAIL。如果状态是FAIL，可以删除后重新创建。创建成功后域名可能无法访问，原因是异步下发的路由，可通过http或者https探测路由是否下发，如果http访问返回404或者https访问握手失败，可等待一会再试，直到访问正常。此外HTTP访问服务提供了默认域名，通过DescribeHTTPServiceRoute接口可直接获取默认域名。

        # @param request: Request instance for CreateHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateHTTPServiceRouteResponse`
        def CreateHTTPServiceRoute(request)
          body = send_request('CreateHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建托管域名

        # @param request: Request instance for CreateHostingDomain.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateHostingDomainRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateHostingDomainResponse`
        def CreateHostingDomain(request)
          body = send_request('CreateHostingDomain', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateHostingDomainResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（CreateMySQL）用于开通Mysql型数据库。

        # 开通后，可通过 [DescribeCreateMySQLResult ](https://cloud.tencent.com/document/api/876/128185) 查询开通结果，Mysql开通成功后，可通过接口设置数据库账号相关功能包括但不限于【创建账号、删除账号、查询可授权权限列表、查询账号已有权限、修改主机、修改配置、修改账号库表权限】、集群操作相关【查询集群参数、修改集群参数】，连接设置相关【关闭外网、开通外网、查询集群信息】，备份回档相关【创建手动回档、删除手动回档、修改自动备份配置信息、查询备份文件列表、集群回档、查询任务列表、获取table列表、获取集群数据库列表、查询备份下载地址】，相关功能接口文档：[TDSQL-C MySQL API文档](https://cloud.tencent.com/document/product/1003/48106)，可以通过 [RunSql](https://cloud.tencent.com/document/api/876/127880) 接口来执行 sql 命令，比如创建表格、插入数据、删除表格等 sql 命令。

        # @param request: Request instance for CreateMySQL.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateMySQLRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateMySQLResponse`
        def CreateMySQL(request)
          body = send_request('CreateMySQL', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateMySQLResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 用户在购买平台版套餐后，可调用此接口创建平台版套餐环境，将产生一个平台版套餐环境。

        # @param request: Request instance for CreatePlatformEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreatePlatformEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreatePlatformEnvResponse`
        def CreatePlatformEnv(request)
          body = send_request('CreatePlatformEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePlatformEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口CreateHTTPServiceRoute用于创建平台版HTTP访问服务路由。如果不传Domain.Routes，仅创建域名信息。首次创建域名后需要调用DescribeHTTPServiceRoute查询域名状态，如果状态是PROCESSING，需要轮询查询域名状态直到SUCCESS或者FAIL。如果状态是FAIL，可以删除后重新创建。创建成功后域名可能无法访问，原因是异步下发的路由，可通过http或者https探测路由是否下发，如果http访问返回404或者https访问握手失败，可等待一会再试，直到访问正常。此外HTTP访问服务提供了默认域名，通过DescribeHTTPServiceRoute接口可直接获取默认域名。

        # @param request: Request instance for CreatePlatformHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreatePlatformHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreatePlatformHTTPServiceRouteResponse`
        def CreatePlatformHTTPServiceRoute(request)
          body = send_request('CreatePlatformHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePlatformHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建静态托管资源，包括COS和CDN，异步任务创建，查看创建结果需要根据DescribeStaticStore接口来查看

        # @param request: Request instance for CreateStaticStore.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateStaticStoreRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateStaticStoreResponse`
        def CreateStaticStore(request)
          body = send_request('CreateStaticStore', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStaticStoreResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口(CreateTable)用于创建文档型数据库表，支持创建capped类型集合，暂时不支持分片表。

        # @param request: Request instance for CreateTable.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateTableRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateTableResponse`
        def CreateTable(request)
          body = send_request('CreateTable', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateTableResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建tcb用户

        # @param request: Request instance for CreateUser.
        # @type request: :class:`Tencentcloud::tcb::V20180608::CreateUserRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::CreateUserResponse`
        def CreateUser(request)
          body = send_request('CreateUser', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateUserResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除 AI 模型配置分组，支持批量删除。内置分组无法删除。分组删除后，该分组下的所有模型配置将同步移除，针对该分组模型的请求将会失败，请在删除前确认业务侧已停止对该分组的调用。

        # 注意：
        # 此操作不可逆，删除后数据无法恢复，请谨慎操作。

        # 删除前建议通过 [DescribeAIModelList]() 接口确认分组当前状态。

        # @param request: Request instance for DeleteAIModel.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteAIModelRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteAIModelResponse`
        def DeleteAIModel(request)
          body = send_request('DeleteAIModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAIModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除指定云开发环境下的某个 API Key 服务端访问凭证。删除后，该 API Key 对应的 Token 将被吊销，已使用该 Key 发起的请求将失败。该操作具有幂等性，若指定的 API Key 不存在则直接返回成功。需要管理员权限。

        # @param request: Request instance for DeleteApiKey.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteApiKeyRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteApiKeyResponse`
        def DeleteApiKey(request)
          body = send_request('DeleteApiKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteApiKeyResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除合法域名。
        # 云开发会校验网页应用请求的来源域名，您需要将来源域名加入到WEB安全域名列表中。
        # 可以通过接口 [DescribeAuthDomains](https://cloud.tencent.com/document/product/876/42151) 获取当前已绑定生效的安全域名，将对应安全域名的id填入Domainlds中

        # 注意⚠️
        # 安全域名被删除之后，可能会引起跨域问题，请谨慎操作。

        # @param request: Request instance for DeleteAuthDomain.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteAuthDomainRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteAuthDomainResponse`
        def DeleteAuthDomain(request)
          body = send_request('DeleteAuthDomain', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAuthDomainResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-删除认证用户，支持批量Id及软删除

        # @param request: Request instance for DeleteAuthUser.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteAuthUserRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteAuthUserResponse`
        def DeleteAuthUser(request)
          body = send_request('DeleteAuthUser', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAuthUserResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除云应用服务

        # @param request: Request instance for DeleteCloudApp.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteCloudAppRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteCloudAppResponse`
        def DeleteCloudApp(request)
          body = send_request('DeleteCloudApp', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudAppResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除云应用服务版本

        # @param request: Request instance for DeleteCloudAppVersion.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteCloudAppVersionRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteCloudAppVersionResponse`
        def DeleteCloudAppVersion(request)
          body = send_request('DeleteCloudAppVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudAppVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-删除指定自定义OAuth Provider。
        # 注：微信小程序、微信公众号、微信开放平台、钉钉和飞书的身份源使用AuthV3版本的[删除第三方身份源](https://cloud.tencent.com/document/api/876/129356)接口来删除。

        # @param request: Request instance for DeleteCustomAuthProvider.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteCustomAuthProviderRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteCustomAuthProviderResponse`
        def DeleteCustomAuthProvider(request)
          body = send_request('DeleteCustomAuthProvider', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCustomAuthProviderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除云函数。

        # 删除指定环境下的云函数。调用接口后，若通过 GetFunction 接口查询不到该函数，则表示删除成功。

        # @param request: Request instance for DeleteFunction.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteFunctionRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteFunctionResponse`
        def DeleteFunction(request)
          body = send_request('DeleteFunction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteFunctionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口DeleteHTTPServiceRoute用于删除HTTP访问服务域名或者路由。可批量删除多条path路由、删除域名及所有path路由，如果Paths字段为空则删除域名及所有path路由，如果Paths不为空则仅删除path路由。

        # @param request: Request instance for DeleteHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteHTTPServiceRouteResponse`
        def DeleteHTTPServiceRoute(request)
          body = send_request('DeleteHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口DeleteHTTPServiceRoute用于删除平台版HTTP访问服务域名或者路由。可批量删除多条path路由、删除域名及所有path路由，如果Paths字段为空则删除域名及所有path路由，如果Paths不为空则仅删除path路由。

        # @param request: Request instance for DeletePlatformHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeletePlatformHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeletePlatformHTTPServiceRouteResponse`
        def DeletePlatformHTTPServiceRoute(request)
          body = send_request('DeletePlatformHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeletePlatformHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除认证源

        # @param request: Request instance for DeleteProvider.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteProviderRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteProviderResponse`
        def DeleteProvider(request)
          body = send_request('DeleteProvider', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteProviderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口(DeleteTable)用于删除文档型数据库表，删除表后表中数据将会被删除且无法恢复，请谨慎操作。

        # 接口入参中的 Tag 为文档型数据库的实例 Id，可以通过 [DescribeEnvs](https://cloud.tencent.com/document/api/876/34820) 接口返回的 EnvList[0].Databases[0].InstanceId 获取。

        # @param request: Request instance for DeleteTable.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteTableRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteTableResponse`
        def DeleteTable(request)
          body = send_request('DeleteTable', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteTableResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除tcb用户

        # @param request: Request instance for DeleteUsers.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DeleteUsersRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DeleteUsersResponse`
        def DeleteUsers(request)
          body = send_request('DeleteUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询指定云开发环境下已配置的 AI 模型分组列表。返回结果包含该环境下所有类型的模型分组（自定义类型 custom、内置类型 builtin），以及各分组下的模型列表、服务地址、启用状态等配置信息。

        # 通常在以下场景中使用：

        # 控制台展示：在云开发控制台 AI+ 功能 → 模型管理页面，展示当前环境已配置的模型分组列表。

        # 模型管理：在调用 [UpdateAIModel]() 或 [DeleteAIModel]() 接口前，通过本接口查询当前分组配置。

        # 业务集成：开发者查询可用模型列表，用于选择合适的模型接入 AI+ 功能。

        # @param request: Request instance for DescribeAIModels.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeAIModelsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeAIModelsResponse`
        def DescribeAIModels(request)
          body = send_request('DescribeAIModels', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIModelsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询 API Key 列表。分页查询指定云开发环境下的 API Key 访问凭证列表。支持按类型过滤（api_key 或 publish_key）。未指定类型时，默认仅返回 api_key 类型的记录。列表查询中 api_key 类型的令牌值将进行脱敏处理（仅保留前后各 6 位字符）；publish_key 类型始终返回完整明文。接口需要管理员权限。

        # @param request: Request instance for DescribeApiKeyList.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeApiKeyListRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeApiKeyListResponse`
        def DescribeApiKeyList(request)
          body = send_request('DescribeApiKeyList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeApiKeyListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-查询当前环境Auth服务配置(敏感字段掩码)

        # @param request: Request instance for DescribeAuthConfig.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeAuthConfigRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeAuthConfigResponse`
        def DescribeAuthConfig(request)
          body = send_request('DescribeAuthConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAuthConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于获取当前环境的安全域名列表。
        # 云开发会校验网页应用请求的来源域名，您需要将来源域名加入到WEB安全域名列表中。
        # 可以通过接口 [CreateAuthDomain](https://cloud.tencent.com/document/product/876/42764) 增加安全域名。

        # @param request: Request instance for DescribeAuthDomains.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeAuthDomainsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeAuthDomainsResponse`
        def DescribeAuthDomains(request)
          body = send_request('DescribeAuthDomains', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAuthDomainsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-查询认证用户详情，返回包含Factors/Identities的完整用户对象

        # @param request: Request instance for DescribeAuthUser.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeAuthUserRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeAuthUserResponse`
        def DescribeAuthUser(request)
          body = send_request('DescribeAuthUser', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAuthUserResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-用于查询某环境下的认证用户，常出现在用户管理列表场景

        # @param request: Request instance for DescribeAuthUsers.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeAuthUsersRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeAuthUsersResponse`
        def DescribeAuthUsers(request)
          body = send_request('DescribeAuthUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAuthUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取新套餐列表，含详情，如果传了PackageId，则只获取指定套餐详情

        # @param request: Request instance for DescribeBaasPackageList.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeBaasPackageListRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeBaasPackageListResponse`
        def DescribeBaasPackageList(request)
          body = send_request('DescribeBaasPackageList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBaasPackageListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取云开发环境的计费相关信息。
        # 包括环境的 状态、当前套餐、购买时间、到期时间 等。

        # @param request: Request instance for DescribeBillingInfo.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeBillingInfoRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeBillingInfoResponse`
        def DescribeBillingInfo(request)
          body = send_request('DescribeBillingInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询客户端详情。获取指定云开发环境下某个客户端的配置信息，包括客户端基本信息（名称、图标、描述）、OAuth 凭证（ClientId、ClientSecret）、安全域名、允许的 Scope 列表、Token 有效期、会话控制策略等。当客户端 ID 等于环境 ID 时，返回该环境的默认客户端配置。

        # @param request: Request instance for DescribeClient.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeClientRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeClientResponse`
        def DescribeClient(request)
          body = send_request('DescribeClient', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeClientResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取云应用cos信息

        # @param request: Request instance for DescribeCloudAppCosInfo.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppCosInfoRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppCosInfoResponse`
        def DescribeCloudAppCosInfo(request)
          body = send_request('DescribeCloudAppCosInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudAppCosInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询应用服务信息

        # @param request: Request instance for DescribeCloudAppInfo.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppInfoRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppInfoResponse`
        def DescribeCloudAppInfo(request)
          body = send_request('DescribeCloudAppInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudAppInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询云应用服务列表信息

        # @param request: Request instance for DescribeCloudAppList.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppListRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppListResponse`
        def DescribeCloudAppList(request)
          body = send_request('DescribeCloudAppList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudAppListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询云应用服务版本信息

        # @param request: Request instance for DescribeCloudAppVersion.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppVersionRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppVersionResponse`
        def DescribeCloudAppVersion(request)
          body = send_request('DescribeCloudAppVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudAppVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询云应用服务版本列表信息

        # @param request: Request instance for DescribeCloudAppVersionList.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppVersionListRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCloudAppVersionListResponse`
        def DescribeCloudAppVersionList(request)
          body = send_request('DescribeCloudAppVersionList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudAppVersionListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取云托管代码上传url

        # @param request: Request instance for DescribeCloudBaseBuildService.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCloudBaseBuildServiceRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCloudBaseBuildServiceResponse`
        def DescribeCloudBaseBuildService(request)
          body = send_request('DescribeCloudBaseBuildService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudBaseBuildServiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询构建日志

        # @param request: Request instance for DescribeCloudBaseRunBuildLog.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCloudBaseRunBuildLogRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCloudBaseRunBuildLogResponse`
        def DescribeCloudBaseRunBuildLog(request)
          body = send_request('DescribeCloudBaseRunBuildLog', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudBaseRunBuildLogResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询服务版本的详情，CPU和MEM  请使用CPUSize和MemSize

        # @param request: Request instance for DescribeCloudBaseRunServerVersion.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCloudBaseRunServerVersionRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCloudBaseRunServerVersionResponse`
        def DescribeCloudBaseRunServerVersion(request)
          body = send_request('DescribeCloudBaseRunServerVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudBaseRunServerVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（DescribeCreateMySQLResult）用于查询开通Mysql结果。

        # `Response.Data.Status = "notexist"` 表示未开通，如果未开通，可以调用 [CreateMySQL](https://cloud.tencent.com/document/api/876/128186) 来开通
        #  `Response.Data. Status = "success"` 表示开通成功，Mysql开通成功后，可通过接口设置数据库账号相关功能包括但不限于【创建账号、删除账号、查询可授权权限列表、查询账号已有权限、修改主机、修改配置、修改账号库表权限】、集群操作相关【查询集群参数、修改集群参数】，连接设置相关【关闭外网、开通外网、查询集群信息】，备份回档相关【创建手动回档、删除手动回档、修改自动备份配置信息、查询备份文件列表、集群回档、查询任务列表、获取table列表、获取集群数据库列表、查询备份下载地址】，相关功能接口文档：[TDSQL-C MySQL API文档](https://cloud.tencent.com/document/product/1003/48106)，可以通过 [RunSql](https://cloud.tencent.com/document/api/876/127880) 接口来执行 sql 命令，比如创建表格、插入数据、删除表格等 MySql 命令。

        # @param request: Request instance for DescribeCreateMySQLResult.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCreateMySQLResultRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCreateMySQLResultResponse`
        def DescribeCreateMySQLResult(request)
          body = send_request('DescribeCreateMySQLResult', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCreateMySQLResultResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源点模式下的资源点用量

        # @param request: Request instance for DescribeCreditsUsage.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCreditsUsageRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCreditsUsageResponse`
        def DescribeCreditsUsage(request)
          body = send_request('DescribeCreditsUsage', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCreditsUsageResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源点模式下的资源点用量及原始用量明细

        # @param request: Request instance for DescribeCreditsUsageDetail.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCreditsUsageDetailRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCreditsUsageDetailResponse`
        def DescribeCreditsUsageDetail(request)
          body = send_request('DescribeCreditsUsageDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCreditsUsageDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据指定指标名称，查询某环境在指定时间范围内的监控数据，返回按统计粒度聚合后的时序数据。
        # 指标时效性说明：
        # 本接口返回的指标均为基于采集上报的准实时监控数据，最小统计粒度 5 分钟，单点上报延迟一般为分钟级，并非按天或按小时结算的用量账单，二者口径不可混用。
        # 请求数、调用次数、流量、QPS、响应时间、错误数、并发与资源用量等运行类指标（如数据库读写、云函数调用、云托管服务、身份认证与网关调用、大模型 Token 消耗、环境总 QPS 等），均为运行时实时计数或采样，按 5 分钟粒度聚合上报，延迟通常为分钟级。
        # 容量类指标（如数据库容量、关系型数据库容量、内存使用量、存储容量、知识库容量等）为当前占用的准实时快照，反映的是周期内的资源占用情况。
        # 用户登录日活（DayActive* 系列）为按天聚合指标，当天数值随登录行为持续累积，跨天后趋于稳定，不以 5 分钟粒度细分为瞬时值。

        # @param request: Request instance for DescribeCurveData.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCurveDataRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCurveDataResponse`
        def DescribeCurveData(request)
          body = send_request('DescribeCurveData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCurveDataResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-查询指定自定义OAuth Provider详情

        # @param request: Request instance for DescribeCustomAuthProvider.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCustomAuthProviderRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCustomAuthProviderResponse`
        def DescribeCustomAuthProvider(request)
          body = send_request('DescribeCustomAuthProvider', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCustomAuthProviderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-查询当前环境已配置的自定义OAuth Provider，可按Type过滤。
        # 注：微信小程序、微信公众号、微信开放平台、钉钉和飞书的身份源使用AuthV3版本的[获取第三方身份源列表](https://cloud.tencent.com/document/api/876/129353)接口查询。

        # @param request: Request instance for DescribeCustomAuthProviders.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeCustomAuthProvidersRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeCustomAuthProvidersResponse`
        def DescribeCustomAuthProviders(request)
          body = send_request('DescribeCustomAuthProviders', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCustomAuthProvidersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（DescribeDatabaseACL）获取文档型数据库权限。

        # @param request: Request instance for DescribeDatabaseACL.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeDatabaseACLRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeDatabaseACLResponse`
        def DescribeDatabaseACL(request)
          body = send_request('DescribeDatabaseACL', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDatabaseACLResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询云开发域名访问限制配置，返回指定环境下公网、VPC 两种来源的当前访问策略
        # （1）可以通过控制台调用查询域名访问控制。响应  Current 返回各来源（PUBLIC/VPC）当前生效的配置
        # （2）不产生写副作用

        # @param request: Request instance for DescribeEnvAccessControl.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeEnvAccessControlRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeEnvAccessControlResponse`
        def DescribeEnvAccessControl(request)
          body = send_request('DescribeEnvAccessControl', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEnvAccessControlResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询环境计费周期。
        # 云开发环境的资源点都是按月结算的，每个月都有一定的抵扣额度。

        # 例如：
        #   某个环境在 2026-01-05 购买了3个月个人版(到期时间: 2026-04-05)，则他可以在以下3个周期内，分别享有40000资源点的额度：
        #   1. 2026-01-05 ~ 2026-02-05 23:59:59
        #   2. 2026-02-06 ~ 2026-03-05 23:59:59
        #   3. 2026-03-06 ~ 2026-04-05 23:59:59

        # 本接口，用于获取环境当前属于哪个计费周期内。

        # @param request: Request instance for DescribeEnvAccountCircle.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeEnvAccountCircleRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeEnvAccountCircleResponse`
        def DescribeEnvAccountCircle(request)
          body = send_request('DescribeEnvAccountCircle', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEnvAccountCircleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询环境详细信息

        # @param request: Request instance for DescribeEnvInfo.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeEnvInfoRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeEnvInfoResponse`
        def DescribeEnvInfo(request)
          body = send_request('DescribeEnvInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEnvInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询环境个数上限

        # @param request: Request instance for DescribeEnvLimit.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeEnvLimitRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeEnvLimitResponse`
        def DescribeEnvLimit(request)
          body = send_request('DescribeEnvLimit', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEnvLimitResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取可售卖的新套餐列表，含详情，如果传了PackageId，则只获取指定套餐详情

        # @param request: Request instance for DescribeEnvPlans.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeEnvPlansRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeEnvPlansResponse`
        def DescribeEnvPlans(request)
          body = send_request('DescribeEnvPlans', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEnvPlansResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取环境列表，含环境下的各个资源信息。尤其是各资源的唯一标识，是请求各资源的关键参数

        # @param request: Request instance for DescribeEnvs.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeEnvsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeEnvsResponse`
        def DescribeEnvs(request)
          body = send_request('DescribeEnvs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEnvsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询网关版本信息
        # 暂不鉴权

        # @param request: Request instance for DescribeGatewayVersions.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeGatewayVersionsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeGatewayVersionsResponse`
        def DescribeGatewayVersions(request)
          body = send_request('DescribeGatewayVersions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeGatewayVersionsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口DescribeHTTPServiceCachePurgeTask为只读查询，不修改任何缓存或环境资源，仅返回指定环境下域名缓存刷新任务的状态与时间等信息。通过PurgeHTTPServiceCache清除域名缓存后，可通过此接口传入任务id可查询清除任务状态、时间、缓存类型等信息。也可通过此接口查询历史任务记录。

        # @param request: Request instance for DescribeHTTPServiceCachePurgeTask.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeHTTPServiceCachePurgeTaskRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeHTTPServiceCachePurgeTaskResponse`
        def DescribeHTTPServiceCachePurgeTask(request)
          body = send_request('DescribeHTTPServiceCachePurgeTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeHTTPServiceCachePurgeTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口DescribeHTTPServiceRoute用于查询环境下HTTP访问服务路由信息。可通过Filters过滤。如果不存在不会返回错误。HTTP访问服务提供了默认域名，通过本接口可直接获取默认域名。前置需已开通 HTTP 访问服务；调用CreateHTTPServiceRoute或者ModifyHTTPServiceRoute后可使用本接口查询创建或者修改结果

        # @param request: Request instance for DescribeHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeHTTPServiceRouteResponse`
        def DescribeHTTPServiceRoute(request)
          body = send_request('DescribeHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询静态托管域名任务状态

        # @param request: Request instance for DescribeHostingDomainTask.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeHostingDomainTaskRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeHostingDomainTaskResponse`
        def DescribeHostingDomainTask(request)
          body = send_request('DescribeHostingDomainTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeHostingDomainTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询指定云开发环境的登录策略配置。包括手机号短信登录、邮箱登录、用户名密码登录和匿名登录方式的开启状态，同时包含短信验证码发送通道、MFA 多因子认证和密码的更新策略。

        # @param request: Request instance for DescribeLoginConfig.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeLoginConfigRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeLoginConfigResponse`
        def DescribeLoginConfig(request)
          body = send_request('DescribeLoginConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLoginConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询云开发平台支持的托管类型 AI 模型列表。

        # 托管类型模型由云开发平台统一接入和管理，用户无需自行配置模型服务地址和访问密钥，开通后即可直接使用。返回结果按模型分组（Group）组织，包含各模型的规格参数（ModelSpec）和计费信息（ModelChargingInfo）。

        # 通常在以下场景中使用：

        # 开通托管模型前：通过本接口查询平台支持的托管模型及其规格，结合 [UpdateAIModel](https://cloud.tencent.com/document/product/876/131316) 接口完成模型配置。

        # @param request: Request instance for DescribeManagedAIModelList.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeManagedAIModelListRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeManagedAIModelListResponse`
        def DescribeManagedAIModelList(request)
          body = send_request('DescribeManagedAIModelList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeManagedAIModelListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（DescribeMySQLClusterDetail）查询Mysql集群信息。

        # 调用该接口前需要先查询Mysql是否开通，可通过 [DescribeCreateMySQLResult ](https://cloud.tencent.com/document/api/876/128185) 查询，只有已开通的才能查到集群信息，Mysql开通成功后，可通过接口设置数据库账号相关功能包括但不限于【创建账号、删除账号、查询可授权权限列表、查询账号已有权限、修改主机、修改配置、修改账号库表权限】、集群操作相关【查询集群参数、修改集群参数】，连接设置相关【关闭外网、开通外网、查询集群信息】，备份回档相关【创建手动回档、删除手动回档、修改自动备份配置信息、查询备份文件列表、集群回档、查询任务列表、获取table列表、获取集群数据库列表、查询备份下载地址】，相关功能接口文档：[TDSQL-C MySQL API文档](https://cloud.tencent.com/document/product/1003/48106)，可以通过 [RunSql](https://cloud.tencent.com/document/api/876/127880) 接口来执行 MySql 命令，比如创建表格、插入数据、删除表格等 MySql 命令。

        # @param request: Request instance for DescribeMySQLClusterDetail.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeMySQLClusterDetailRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeMySQLClusterDetailResponse`
        def DescribeMySQLClusterDetail(request)
          body = send_request('DescribeMySQLClusterDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMySQLClusterDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（DescribeMySQLTaskStatus）用于查询Mysql任务状态。

        # @param request: Request instance for DescribeMySQLTaskStatus.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeMySQLTaskStatusRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeMySQLTaskStatusResponse`
        def DescribeMySQLTaskStatus(request)
          body = send_request('DescribeMySQLTaskStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMySQLTaskStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询 Realtime 配置信息，包括冻结状态，连接数量、消息频率、消息大小等设置

        # @param request: Request instance for DescribePGRealtimeSettings.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribePGRealtimeSettingsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribePGRealtimeSettingsResponse`
        def DescribePGRealtimeSettings(request)
          body = send_request('DescribePGRealtimeSettings', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePGRealtimeSettingsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（DescribePGUserMigration）用于查询目标环境指定 migration 详情。

        # @param request: Request instance for DescribePGUserMigration.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribePGUserMigrationRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribePGUserMigrationResponse`
        def DescribePGUserMigration(request)
          body = send_request('DescribePGUserMigration', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePGUserMigrationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询平台版资源计费周期。
        # 云开发平台版资源点都是按月结算的，每个月都有一定的抵扣额度。

        # 例如：
        #   某个平台版在 2026-01-05 购买了3个月(到期时间: 2026-04-05)，则他可以在以下3个周期内，分别享有40000资源点的额度：
        #   1. 2026-01-05 ~ 2026-02-05 23:59:59
        #   2. 2026-02-06 ~ 2026-03-05 23:59:59
        #   3. 2026-03-06 ~ 2026-04-05 23:59:59

        # 本接口，用于获取平台版当前属于哪个计费周期内。

        # 影响范围：只读查询，不影响平台版资源
        # 使用场景：控制台资源用量页面/API 主动查询当前计费周期等

        # @param request: Request instance for DescribePlatformAccountCircle.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribePlatformAccountCircleRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribePlatformAccountCircleResponse`
        def DescribePlatformAccountCircle(request)
          body = send_request('DescribePlatformAccountCircle', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformAccountCircleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询平台版本资源点模式下的资源点用量

        # @param request: Request instance for DescribePlatformCreditsUsage.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribePlatformCreditsUsageRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribePlatformCreditsUsageResponse`
        def DescribePlatformCreditsUsage(request)
          body = send_request('DescribePlatformCreditsUsage', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformCreditsUsageResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询平台版资源点模式下的资源点用量及原始用量明细

        # @param request: Request instance for DescribePlatformCreditsUsageDetail.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribePlatformCreditsUsageDetailRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribePlatformCreditsUsageDetailResponse`
        def DescribePlatformCreditsUsageDetail(request)
          body = send_request('DescribePlatformCreditsUsageDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformCreditsUsageDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询指定平台版（云开发）环境的资源使用情况。支持指定查询时间范围（起始/结束日期），按资源类型返回各资源指标的用量及用量明细（按天）。
        # 用量信息包含：
        # 资源点用量（Credits）：该指标/资源折算后的计费资源点数；
        # 原始用量值（UsageValue）：如流量、调用次数、容量等实际用量；
        # 原始用量单位（UsageUnit）：如次、Byte、MB、GBs、核秒、QPS 等；
        # 按天用量明细（DailyUsageList）：包含每天日期、当日用量值及当日资源点。
        # 影响范围 只读查询，不改变任何资源状态。
        # 使用场景 控制台「用量」页面 / 开放 API 查询平台版环境用量。
        # **数据实时性说明** 本接口返回的是已结算用量，并非秒级实时监控数据，各指标的更新粒度与数据延迟如下：
        # 存储容量类指标（如 Capacity、EnvAllocatedCapacity、Storage）按"自然日"统计，通常在次日凌晨完成前一日核算后才刷新；查询当日的值往往还未最终结算或显示为预估/0，需次日才能查询到完整数据。
        # 计算与调用类指标（如 Invocation、ReadRequests、WriteRequests、MemoryUse、Ccu、CPU、Mem 等）按小时聚合，隔天进行计算落库；查询范围的汇总值可能包含当日实时累计，而按天明细只包含已结算的历史完整日。
        # 流量类指标（如 Flux、Outflow、CDN/CI 流量等）中，云存储、CDN 流量多按天结算，云函数外网出流量按小时，均存在最多约 1 天的对账延迟。
        # 资源点（Credits）不是独立实时计数，而是由原始用量按 CreditsScale 换算而来，折算随底层原始指标一起更新；免费额度内的消耗通常显示为 0。
        # 按天用量明细（DailyUsageList）只返回已结算的完整日数据，当前进行中的当日一般不会完整出现在列表中；而指标层级的汇总字段 UsageValue 可能已包含当日实时累计，二者统计口径不同，不能简单相加比对。

        # @param request: Request instance for DescribePlatformEnvUsage.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribePlatformEnvUsageRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribePlatformEnvUsageResponse`
        def DescribePlatformEnvUsage(request)
          body = send_request('DescribePlatformEnvUsage', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformEnvUsageResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口DescribePlatformHTTPServiceCachePurgeTask为只读查询，不修改任何缓存或平台资源，仅返回指定平台下域名缓存刷新任务的状态与时间等信息。通过PurgePlatformHTTPServiceCache清除域名缓存后，可通过此接口传入任务id可查询清除任务状态、时间、缓存类型等信息。也可通过此接口查询历史任务记录。

        # @param request: Request instance for DescribePlatformHTTPServiceCachePurgeTask.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribePlatformHTTPServiceCachePurgeTaskRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribePlatformHTTPServiceCachePurgeTaskResponse`
        def DescribePlatformHTTPServiceCachePurgeTask(request)
          body = send_request('DescribePlatformHTTPServiceCachePurgeTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformHTTPServiceCachePurgeTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口DescribeHTTPServiceRoute用于查询平台版下HTTP访问服务路由信息。可通过Filters过滤。如果不存在不会返回错误。HTTP访问服务提供了默认域名，通过本接口可直接获取默认域名。前置需已开通 HTTP 访问服务；调用CreateHTTPServiceRoute或者ModifyHTTPServiceRoute后可使用本接口查询创建或者修改结果

        # @param request: Request instance for DescribePlatformHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribePlatformHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribePlatformHTTPServiceRouteResponse`
        def DescribePlatformHTTPServiceRoute(request)
          body = send_request('DescribePlatformHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询平台版资源信息列表，返回信息包括

        # 1.平台版基础信息如资源id，所属地域等;
        # 2.计费相关信息如：购买/过期时间，资源规格，计费状态等;
        # 3.底层资源信息如：存储，日志，静态托管等资源信息等;

        # 入参支持platformIds，可查询指定平台版套餐信息

        # 影响范围：查询接口，返回当前用户账号下平台版资源信息
        # 使用场景：控制台展示平台版套餐信息/查平台版资源详情/资源状态

        # @param request: Request instance for DescribePlatforms.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribePlatformsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribePlatformsResponse`
        def DescribePlatforms(request)
          body = send_request('DescribePlatforms', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询指定指标的配额使用量

        # @param request: Request instance for DescribeQuotaData.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeQuotaDataRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeQuotaDataResponse`
        def DescribeQuotaData(request)
          body = send_request('DescribeQuotaData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeQuotaDataResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源基础权限。

        # 查询云函数、云存储和数据库表的基础权限配置。支持单个资源查询和批量查询。

        # @param request: Request instance for DescribeResourcePermission.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeResourcePermissionRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeResourcePermissionResponse`
        def DescribeResourcePermission(request)
          body = send_request('DescribeResourcePermission', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeResourcePermissionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询数据库安全规则。
        # 安全规则，用于控制C端用户的访问权限。详见 [安全规则介绍](https://cloud.tencent.com/document/product/876/123478) 。

        # @param request: Request instance for DescribeSafeRule.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeSafeRuleRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeSafeRuleResponse`
        def DescribeSafeRule(request)
          body = send_request('DescribeSafeRule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSafeRuleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查看当前环境下静态托管资源信息，根据返回结果判断静态资源的状态

        # @param request: Request instance for DescribeStaticStore.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeStaticStoreRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeStaticStoreResponse`
        def DescribeStaticStore(request)
          body = send_request('DescribeStaticStore', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStaticStoreResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（DescribeTable）用于查询文档型数据库表的相关信息，包括索引等信息。

        # 接口入参中的 Tag 为文档型数据库的实例 Id，可以通过 [DescribeEnvs](https://cloud.tencent.com/document/api/876/34820) 接口返回的 EnvList[0].Databases[0].InstanceId 获取。

        # @param request: Request instance for DescribeTable.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeTableRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeTableResponse`
        def DescribeTable(request)
          body = send_request('DescribeTable', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTableResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口(DescribeTables)用于查询文档型数据库所有表信息，包括表名、表中数据条数、表中数据量、索引个数及索引的大小等。

        # @param request: Request instance for DescribeTables.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeTablesRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeTablesResponse`
        def DescribeTables(request)
          body = send_request('DescribeTables', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTablesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（DescribeTaskResult）用于查询任务结果。

        # @param request: Request instance for DescribeTaskResult.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeTaskResultRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeTaskResultResponse`
        def DescribeTaskResult(request)
          body = send_request('DescribeTaskResult', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTaskResultResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询tcb用户列表

        # @param request: Request instance for DescribeUserList.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DescribeUserListRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DescribeUserListResponse`
        def DescribeUserList(request)
          body = send_request('DescribeUserList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUserListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于销毁云开发环境。
        # 云开发环境遵循腾讯云包年包月预付费产品生命周期，因此环境销毁需要分两步：
        # 1. 资源退费。此时会根据当前环境剩余有效期，自动退还相关费用(代金券不退)。退款后，环境进入隔离期。
        # 2. 环境删除。环境在进入隔离期后15天会自动删除。也可以通过本接口，指定 IsForce=true 来强制删除隔离期环境。

        # **注意**⚠️
        #   1. 环境退费后进入隔离期，则所有资源均无法访问，控制台无法操作和管理。
        #   2. 环境被彻底删除后，所有数据均无法找回。请谨慎操作。

        # 可以通过接口 [tcb:DescribeBillingInfo](https://cloud.tencent.com/document/product/876/94390) 查询环境计费状态。

        # @param request: Request instance for DestroyEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DestroyEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DestroyEnvResponse`
        def DestroyEnv(request)
          body = send_request('DestroyEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DestroyEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（DestroyMySQL）用于销毁Mysql。

        # 销毁后可以通过 [DescribeMySQLTaskStatus](https://cloud.tencent.com/document/api/876/128183) 接口查询销毁结果，如果 `Response.Data. Status = FAILED ` 表示销毁失败，可以重新调用销毁接口重试。

        # @param request: Request instance for DestroyMySQL.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DestroyMySQLRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DestroyMySQLResponse`
        def DestroyMySQL(request)
          body = send_request('DestroyMySQL', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DestroyMySQLResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 用户可以调用本接口，删除平台版套餐下的指定平台版环境。

        # @param request: Request instance for DestroyPlatformEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DestroyPlatformEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DestroyPlatformEnvResponse`
        def DestroyPlatformEnv(request)
          body = send_request('DestroyPlatformEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DestroyPlatformEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 销毁静态托管资源，该接口创建异步销毁任务，资源最终状态可从DestroyStaticStore接口查看

        # @param request: Request instance for DestroyStaticStore.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DestroyStaticStoreRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DestroyStaticStoreResponse`
        def DestroyStaticStore(request)
          body = send_request('DestroyStaticStore', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DestroyStaticStoreResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取云函数地址并下载zip包

        # @param request: Request instance for DownloadFunction.
        # @type request: :class:`Tencentcloud::tcb::V20180608::DownloadFunctionRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::DownloadFunctionResponse`
        def DownloadFunction(request)
          body = send_request('DownloadFunction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DownloadFunctionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 当前环境下开启 Postgresql 数据库文档插件能力，开启后会在指定  EnvId 的 PostgreSQL 实例下自动生成  pgdoc schema 以提供文档能力，不会额外产生费用，可以云开发控制或云 API 开启使用。
        # 当前支持地域已环境开通时所在地域为准。

        # @param request: Request instance for EnablePGDocumentExt.
        # @type request: :class:`Tencentcloud::tcb::V20180608::EnablePGDocumentExtRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::EnablePGDocumentExtResponse`
        def EnablePGDocumentExt(request)
          body = send_request('EnablePGDocumentExt', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = EnablePGDocumentExtResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 在Postgres数据库上执行SQL

        # @param request: Request instance for ExecutePGSql.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ExecutePGSqlRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ExecutePGSqlResponse`
        def ExecutePGSql(request)
          body = send_request('ExecutePGSql', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExecutePGSqlResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取云函数详情

        # @param request: Request instance for GetFunction.
        # @type request: :class:`Tencentcloud::tcb::V20180608::GetFunctionRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::GetFunctionResponse`
        def GetFunction(request)
          body = send_request('GetFunction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetFunctionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询指定云开发环境下的身份认证源列表。返回该环境已配置的所有身份认证源信息，包括第三方登录（OAuth、OIDC、SAML）、微信小程序登录、自定义登录和邮箱登录等。返回结果包含认证源基本信息、关联应用、配置状态及启用情况。若自定义登录或邮箱登录的身份源尚未创建，接口会自动追加一个默认关闭状态的身份源记录。

        # @param request: Request instance for GetProviders.
        # @type request: :class:`Tencentcloud::tcb::V20180608::GetProvidersRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::GetProvidersResponse`
        def GetProviders(request)
          body = send_request('GetProviders', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetProvidersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口根据传入的查询参数返回相关函数信息。

        # @param request: Request instance for ListFunctions.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ListFunctionsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ListFunctionsResponse`
        def ListFunctions(request)
          body = send_request('ListFunctions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListFunctionsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（ListPGUserMigrations）用于查询目标环境已应用的用户 migration 列表。

        # @param request: Request instance for ListPGUserMigrations.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ListPGUserMigrationsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ListPGUserMigrationsResponse`
        def ListPGUserMigrations(request)
          body = send_request('ListPGUserMigrations', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListPGUserMigrationsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口(ListTables)用于查询文档型数据库所有表信息，包括表名、表中数据条数、表中数据量、索引个数及索引的大小等。

        # 该接口跟 [DescribeTables](https://cloud.tencent.com/document/api/876/127962) 接口功能一致，后续该接口可能会下线，请使用 [DescribeTable](https://cloud.tencent.com/document/api/876/127962)接口。

        # @param request: Request instance for ListTables.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ListTablesRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ListTablesResponse`
        def ListTables(request)
          body = send_request('ListTables', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListTablesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 启停AI模型，只支持内置分组 cloudbase 和 hunyuan-image

        # @param request: Request instance for ModifyAIModelStatus.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyAIModelStatusRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyAIModelStatusResponse`
        def ModifyAIModelStatus(request)
          body = send_request('ModifyAIModelStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAIModelStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-增量修改当前环境Auth服务配置(PATCH语义，未传字段保持不变)

        # @param request: Request instance for ModifyAuthConfig.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyAuthConfigRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyAuthConfigResponse`
        def ModifyAuthConfig(request)
          body = send_request('ModifyAuthConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAuthConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-把指定Auth邮件模板正文置空以恢复内置默认模板

        # @param request: Request instance for ModifyAuthEmailTemplate.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyAuthEmailTemplateRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyAuthEmailTemplateResponse`
        def ModifyAuthEmailTemplate(request)
          body = send_request('ModifyAuthEmailTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAuthEmailTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-更新认证用户，支持增量PATCH语义、封禁/解封

        # @param request: Request instance for ModifyAuthUser.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyAuthUserRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyAuthUserResponse`
        def ModifyAuthUser(request)
          body = send_request('ModifyAuthUser', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAuthUserResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改客户端配置。采用增量更新策略，仅更新请求中传入的非空字段，未传入的字段保持原值不变。支持修改客户端基本信息（名称、图标、描述、主页地址）、安全域名、允许的 Scope 列表、Token 有效期、会话控制策略及启用状态等配置。
        # Id、Secret、CreatedAt、Meta 等字段在该接口中不可修改，当客户端 ID 等于环境 ID 且客户端尚未创建时，将自动创建默认客户端配置。

        # @param request: Request instance for ModifyClient.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyClientRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyClientResponse`
        def ModifyClient(request)
          body = send_request('ModifyClient', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyClientResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改日志主题

        # @param request: Request instance for ModifyClsTopic.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyClsTopicRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyClsTopicResponse`
        def ModifyClsTopic(request)
          body = send_request('ModifyClsTopic', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyClsTopicResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # [身份认证v4](https://docs.cloudbase.net/authentication-v4/introduce)-增量修改自定义OAuth Provider(PATCH语义)。
        # 注：微信小程序、微信公众号、微信开放平台、钉钉和飞书的身份源可使用AuthV3版本的[修改第三方身份源](https://cloud.tencent.com/document/api/876/129350)接口来修改。

        # @param request: Request instance for ModifyCustomAuthProvider.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyCustomAuthProviderRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyCustomAuthProviderResponse`
        def ModifyCustomAuthProvider(request)
          body = send_request('ModifyCustomAuthProvider', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCustomAuthProviderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（ModifyDatabaseACL）用于修改文档型数据库权限。

        # @param request: Request instance for ModifyDatabaseACL.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyDatabaseACLRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyDatabaseACLResponse`
        def ModifyDatabaseACL(request)
          body = send_request('ModifyDatabaseACL', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDatabaseACLResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新环境信息

        # @param request: Request instance for ModifyEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyEnvResponse`
        def ModifyEnv(request)
          body = send_request('ModifyEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 云开发域名访问限制配置
        # （1）影响指定环境下域名来源访问策略，包含公网与 VPC 白名单
        # （2）可以通过配置 VPC 白名单指定放通特定 VPC 来源的请求
        # （3）可以通过云开发控制台调用修改访问配置，修改后可通过查询接口核对生效配置

        # @param request: Request instance for ModifyEnvAccessControl.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyEnvAccessControlRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyEnvAccessControlResponse`
        def ModifyEnvAccessControl(request)
          body = send_request('ModifyEnvAccessControl', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyEnvAccessControlResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改环境额外配置

        # @param request: Request instance for ModifyEnvExtra.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyEnvExtraRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyEnvExtraResponse`
        def ModifyEnvExtra(request)
          body = send_request('ModifyEnvExtra', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyEnvExtraResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于变更云开发环境套餐。
        # 该接口会自动下单并支付，会在腾讯云账户中扣除余额（余额不足会下单失败）。
        # 该接口支持自动扣除代金券（AutoVoucher=true时），符合条件的代金券会被自动扣除。

        # @param request: Request instance for ModifyEnvPlan.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyEnvPlanRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyEnvPlanResponse`
        def ModifyEnvPlan(request)
          body = send_request('ModifyEnvPlan', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyEnvPlanResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口ModifyHTTPServiceRoute用于修改HTTP访问服务路由。支持增量修改，对应字段不传参数则不修改

        # @param request: Request instance for ModifyHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyHTTPServiceRouteResponse`
        def ModifyHTTPServiceRoute(request)
          body = send_request('ModifyHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改指定云开发环境的登录策略配置。支持开启或关闭手机号短信登录、邮箱登录、用户名密码登录和匿名登录，同时可配置短信验证码发送通道、MFA 多因子认证和密码更新策略。
        # 修改后立即生效，影响该环境下所有终端用户的登录行为。

        # @param request: Request instance for ModifyLoginConfig.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyLoginConfigRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyLoginConfigResponse`
        def ModifyLoginConfig(request)
          body = send_request('ModifyLoginConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyLoginConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对 PG 独享实例变配

        # @param request: Request instance for ModifyPGInstanceSpec.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyPGInstanceSpecRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyPGInstanceSpecResponse`
        def ModifyPGInstanceSpec(request)
          body = send_request('ModifyPGInstanceSpec', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPGInstanceSpecResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改 Realtime 配置信息，可开启/关闭 Realtime 能力，关闭后断开所有已有连接。可更改 连接数、消息频率、消息体积等限制。

        # 使用时可配合 DescribePGRealtimeSettings 获取目前配置，基于当前配置可按需增量调整。

        # 资源描述六段式为 `qcs::tcb:${Region}:uin/:env/${EnvId}`

        # @param request: Request instance for ModifyPGRealtimeSettings.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyPGRealtimeSettingsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyPGRealtimeSettingsResponse`
        def ModifyPGRealtimeSettings(request)
          body = send_request('ModifyPGRealtimeSettings', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPGRealtimeSettingsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改平台版环境信息

        # @param request: Request instance for ModifyPlatformEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyPlatformEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyPlatformEnvResponse`
        def ModifyPlatformEnv(request)
          body = send_request('ModifyPlatformEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPlatformEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口ModifyHTTPServiceRoute用于修改平台版HTTP访问服务路由。支持增量修改，对应字段不传参数则不修改

        # @param request: Request instance for ModifyPlatformHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyPlatformHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyPlatformHTTPServiceRouteResponse`
        def ModifyPlatformHTTPServiceRoute(request)
          body = send_request('ModifyPlatformHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPlatformHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改身份认证源。更新指定云开发环境下已有身份认证源的配置信息，支持修改基本信息（名称、图标、描述）、协议连接配置（ClientId、ClientSecret、端点地址等）、登录行为控制（透传模式、自动注册、邮箱/手机号自动关联）以及启用状态。
        # 对于 OIDC 类型身份源，修改 Issuer 后将自动通过 OpenID Connect Discovery 重新获取端点配置。
        # 若自定义登录（CUSTOM）或邮箱登录（EMAIL）身份源尚不存在，调用该接口时将自动创建。

        # @param request: Request instance for ModifyProvider.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyProviderRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyProviderResponse`
        def ModifyProvider(request)
          body = send_request('ModifyProvider', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyProviderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改资源基础权限。

        # 修改云函数、云存储和数据库表的基础权限配置。支持预定义权限级别和自定义安全规则两种方式配置资源访问权限。

        # @param request: Request instance for ModifyResourcePermission.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyResourcePermissionRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyResourcePermissionResponse`
        def ModifyResourcePermission(request)
          body = send_request('ModifyResourcePermission', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyResourcePermissionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 设置数据库安全规则。
        # 安全规则，用于控制C端用户的访问权限。详见 [安全规则介绍 ](https://cloud.tencent.com/document/product/876/123478)。

        # @param request: Request instance for ModifySafeRule.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifySafeRuleRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifySafeRuleResponse`
        def ModifySafeRule(request)
          body = send_request('ModifySafeRule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySafeRuleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改指定云开发环境已绑定的外部云存储源配置。
        # 修改之后，大约3~5分钟生效。

        # 注意⚠️
        # 本接口仅更新存储源绑定关系，不会迁移您的数据。

        # @param request: Request instance for ModifyStorageSource.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyStorageSourceRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyStorageSourceResponse`
        def ModifyStorageSource(request)
          body = send_request('ModifyStorageSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStorageSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改tcb用户

        # @param request: Request instance for ModifyUser.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ModifyUserRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ModifyUserResponse`
        def ModifyUser(request)
          body = send_request('ModifyUser', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyUserResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（PreviewPGUserMigrations）用于预览SQL migrations 在远端的执行计划，不实际执行SQL。

        # @param request: Request instance for PreviewPGUserMigrations.
        # @type request: :class:`Tencentcloud::tcb::V20180608::PreviewPGUserMigrationsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::PreviewPGUserMigrationsResponse`
        def PreviewPGUserMigrations(request)
          body = send_request('PreviewPGUserMigrations', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = PreviewPGUserMigrationsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口PurgeHTTPServiceCache为异步操作，清除指定环境下 HTTPService 域名的缓存，操作不可逆，仅影响指定 Domain 的缓存命中，不影响源站数据。用于清除HTTP访问服务域名缓存。支持刷新CDN和EO两种类型。清除缓存后会生成任务id，通过DescribeHTTPServiceCachePurgeTask传入任务id可查询任务进度和详细信息。

        # @param request: Request instance for PurgeHTTPServiceCache.
        # @type request: :class:`Tencentcloud::tcb::V20180608::PurgeHTTPServiceCacheRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::PurgeHTTPServiceCacheResponse`
        def PurgeHTTPServiceCache(request)
          body = send_request('PurgeHTTPServiceCache', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = PurgeHTTPServiceCacheResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口PurgePlatformHTTPServiceCache为异步操作，清除指定平台下 HTTPService 域名的缓存，操作不可逆，仅影响指定 Domain 的缓存命中，不影响源站数据。用于清除HTTP访问服务域名缓存。支持刷新CDN和EO两种类型。清除缓存后会生成任务id，通过DescribePlatformHTTPServiceCachePurgeTask传入任务id可查询任务进度和详细信息。

        # @param request: Request instance for PurgePlatformHTTPServiceCache.
        # @type request: :class:`Tencentcloud::tcb::V20180608::PurgePlatformHTTPServiceCacheRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::PurgePlatformHTTPServiceCacheResponse`
        def PurgePlatformHTTPServiceCache(request)
          body = send_request('PurgePlatformHTTPServiceCache', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = PurgePlatformHTTPServiceCacheResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（PushPGUserMigrations）用于批量应用Migrations。

        # @param request: Request instance for PushPGUserMigrations.
        # @type request: :class:`Tencentcloud::tcb::V20180608::PushPGUserMigrationsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::PushPGUserMigrationsResponse`
        def PushPGUserMigrations(request)
          body = send_request('PushPGUserMigrations', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = PushPGUserMigrationsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 从环境池里立即取出1个环境

        # @param request: Request instance for ReleaseEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ReleaseEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ReleaseEnvResponse`
        def ReleaseEnv(request)
          body = send_request('ReleaseEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ReleaseEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于云开发环境套餐续费。
        # 该接口会自动下单并支付，会在腾讯云账户中扣除余额（余额不足会下单失败）。
        # 该接口支持自动扣除代金券（AutoVoucher=true时），符合条件的代金券会被自动扣除。

        # @param request: Request instance for RenewEnv.
        # @type request: :class:`Tencentcloud::tcb::V20180608::RenewEnvRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::RenewEnvResponse`
        def RenewEnv(request)
          body = send_request('RenewEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RenewEnvResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（RepairPGUserMigrationHistory）用于受控修复 history，只修改 user_schema_migrations，不执行 SQL。

        # @param request: Request instance for RepairPGUserMigrationHistory.
        # @type request: :class:`Tencentcloud::tcb::V20180608::RepairPGUserMigrationHistoryRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::RepairPGUserMigrationHistoryResponse`
        def RepairPGUserMigrationHistory(request)
          body = send_request('RepairPGUserMigrationHistory', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RepairPGUserMigrationHistoryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改 PG 实例用户角色密码。

        # @param request: Request instance for ResetPGAccountPassword.
        # @type request: :class:`Tencentcloud::tcb::V20180608::ResetPGAccountPasswordRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::ResetPGAccountPasswordResponse`
        def ResetPGAccountPassword(request)
          body = send_request('ResetPGAccountPassword', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ResetPGAccountPasswordResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（RunCommands）用于执行文档型数据库命令。

        # @param request: Request instance for RunCommands.
        # @type request: :class:`Tencentcloud::tcb::V20180608::RunCommandsRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::RunCommandsResponse`
        def RunCommands(request)
          body = send_request('RunCommands', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RunCommandsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（RunSql）用于执行MySQL语句。

        # 该接口用来执行 MySql 语句，比如创建表格、插入数据、修改数据、删除字段、添加索引等可以通过sql 语句实现的都可以使用该接口。

        # 调用该接口前需要先查询Mysql是否开通，可通过 [DescribeCreateMySQLResult ](https://cloud.tencent.com/document/api/876/128185) 查询，只有开通成功才能操作。

        # @param request: Request instance for RunSql.
        # @type request: :class:`Tencentcloud::tcb::V20180608::RunSqlRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::RunSqlResponse`
        def RunSql(request)
          body = send_request('RunSql', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RunSqlResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 搜索用户调用日志

        # @param request: Request instance for SearchClsLog.
        # @type request: :class:`Tencentcloud::tcb::V20180608::SearchClsLogRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::SearchClsLogResponse`
        def SearchClsLog(request)
          body = send_request('SearchClsLog', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = SearchClsLogResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 从指定云开发环境中解绑已绑定的外部云存储源。解绑后，该环境将不再关联外部 存储源，云存储功能恢复为未绑定状态。
        # 解绑操作仅移除 CloudBase 侧的绑定关系，不会删除桶本身及桶内数据，桶仍由用户自行管理。

        # 注意⚠️
        # 解绑之后，会导致云存储不可用，请谨慎操作。

        # @param request: Request instance for UnbindStorageSource.
        # @type request: :class:`Tencentcloud::tcb::V20180608::UnbindStorageSourceRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::UnbindStorageSourceResponse`
        def UnbindStorageSource(request)
          body = send_request('UnbindStorageSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnbindStorageSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新 AI 模型配置分组。支持修改分组的模型列表、服务地址、访问密钥、备注及启用状态。

        # 不同分组类型支持的更新操作如下：
        # 自定义类型（custom）：可更新模型服务地址（BaseUrl）、访问密钥（Secret）、模型列表及分组备注。
        # 内置类型（builtin）：默认由云开发平台统一管理服务地址和密钥。若同时传入自定义 BaseURL 和 Secret，该分组将自动转换为自定义类型（custom），后续使用用户自行提供的服务地址和访问密钥，平台不再托管其凭证。

        # 分组类型转换说明:
        # 调用本接口时，可通过传入 BaseURL 与 Secret 参数触发分组类型的自动转换，规则如下：
        # (1) builtin → custom（内置转自定义）
        # 当分组当前类型（Type）为 builtin 时，若请求中同时传入有效的 BaseURL（非 http://default.tcb）和 Secret，系统将自动将该分组转换为自定义类型（Type = custom）。转换后，平台不再托管该分组的服务地址和访问密钥，后续将使用用户自行提供的 BaseUrl 与 Secret 对模型服务发起请求。

        # (2) custom → builtin（自定义恢复内置托管）
        # 仅当分组的原始类型（OriginType）为 builtin 时，支持将分组恢复为内置托管类型。将 BaseUrl 传入固定值 http://default.tcb，且不传入 Secret，系统将自动将该分组转换回内置托管类型（Type = builtin），平台重新接管其服务地址和访问密钥。
        # 若 OriginType 为 CUSTOM（即用户通过 [CreateAIModel](https://cloud.tencent.com/document/product/876/131320) 接口自行创建的自定义分组），不支持恢复为内置托管类型。

        # 更新成功后，可通过 [DescribeAIModels](https://cloud.tencent.com/document/product/876/131318) 接口查询最新分组配置。

        # @param request: Request instance for UpdateAIModel.
        # @type request: :class:`Tencentcloud::tcb::V20180608::UpdateAIModelRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::UpdateAIModelResponse`
        def UpdateAIModel(request)
          body = send_request('UpdateAIModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateAIModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新云函数代码

        # @param request: Request instance for UpdateFunctionCode.
        # @type request: :class:`Tencentcloud::tcb::V20180608::UpdateFunctionCodeRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::UpdateFunctionCodeResponse`
        def UpdateFunctionCode(request)
          body = send_request('UpdateFunctionCode', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateFunctionCodeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口根据传入参数更新函数配置。

        # @param request: Request instance for UpdateFunctionConfiguration.
        # @type request: :class:`Tencentcloud::tcb::V20180608::UpdateFunctionConfigurationRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::UpdateFunctionConfigurationResponse`
        def UpdateFunctionConfiguration(request)
          body = send_request('UpdateFunctionConfiguration', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateFunctionConfigurationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口(UpdateTable)用于修改文档型数据库表信息，当前可以支持创建和删除索引。

        # @param request: Request instance for UpdateTable.
        # @type request: :class:`Tencentcloud::tcb::V20180608::UpdateTableRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::UpdateTableResponse`
        def UpdateTable(request)
          body = send_request('UpdateTable', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateTableResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（UpgradePGInstanceToDedicated）用于共享PG升级独享PG。

        # @param request: Request instance for UpgradePGInstanceToDedicated.
        # @type request: :class:`Tencentcloud::tcb::V20180608::UpgradePGInstanceToDedicatedRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::UpgradePGInstanceToDedicatedResponse`
        def UpgradePGInstanceToDedicated(request)
          body = send_request('UpgradePGInstanceToDedicated', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpgradePGInstanceToDedicatedResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 覆盖的校验项包括：
        # 1. Ownership：域名所有权（TXT/CNAME 记录）；
        # 2. Cert：证书与域名匹配（CertId 为空时跳过）；
        # 3. Quota：环境下域名/路径数量配额；
        # 4. RouteConflict：同域名下路由路径冲突；
        # 5. DomainConflict：域名被其他环境占用；
        # 6. InternalAccount：内部域名且非内部账号；
        # 7. Blacklist：域名黑名单；
        # 8. CDNResource：AccessType=CDN 时 CDN 资源存在性 / 状态（含 ICP 未备案提示）；
        # 9. EO：AccessType=EO 时 EdgeOne 侧域名冲突 / 备案 / 归属权预检。

        # 使用方式：
        # - 调用本接口前置校验，若 Passed=true 表示所有启用检查项均通过，可继续调用 CreateHTTPServiceRoute 正式创建；
        # - 若 Passed=false，前端应根据各 CheckItem 的 Code 精确渲染对应的错误提示与用户操作指引（如 DNS 归属权配置、ICP 备案指引等），用户修正参数后可重复调用本接口，直到通过后再进行创建。

        # 注意：本接口为只读 dry-run 操作，不落库、不创建任何资源，仅返回各项检查的详细结果。本接口通过不代表 CreateHTTPServiceRoute 必然成功（例如证书运行时状态、并发抢占等仍需创建时最终判定），但本接口不通过则 CreateHTTPServiceRoute 必然不通过。

        # @param request: Request instance for VerifyHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::VerifyHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::VerifyHTTPServiceRouteResponse`
        def VerifyHTTPServiceRoute(request)
          body = send_request('VerifyHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = VerifyHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口VerifyPlatformHTTPServiceRoute用于前置校验平台版HTTP访问服务域名或者路由。覆盖的校验项包括：
        # 1. Ownership：域名所有权（TXT/CNAME 记录）；
        # 2. Cert：证书与域名匹配（CertId 为空时跳过）；
        # 3. Quota：环境下域名/路径数量配额；
        # 4. RouteConflict：同域名下路由路径冲突；
        # 5. DomainConflict：域名被其他环境占用；
        # 6. InternalAccount：内部域名且非内部账号；
        # 7. Blacklist：域名黑名单；
        # 8. CDNResource：AccessType=CDN 时 CDN 资源存在性 / 状态（含 ICP 未备案提示）；
        # 9. EO：AccessType=EO 时 EdgeOne 侧域名冲突 / 备案 / 归属权预检。

        # 使用方式：
        # - 调用本接口前置校验，若 Passed=true 表示所有启用检查项均通过，可继续调用 CreateHTTPServiceRoute 正式创建；
        # - 若 Passed=false，前端应根据各 CheckItem 的 Code 精确渲染对应的错误提示与用户操作指引（如 DNS 归属权配置、ICP 备案指引等），用户修正参数后可重复调用本接口，直到通过后再进行创建。

        # 注意：本接口为只读 dry-run 操作，不落库、不创建任何资源，仅返回各项检查的详细结果。本接口通过不代表 CreateHTTPServiceRoute 必然成功（例如证书运行时状态、并发抢占等仍需创建时最终判定），但本接口不通过则 CreateHTTPServiceRoute 必然不通过。

        # @param request: Request instance for VerifyPlatformHTTPServiceRoute.
        # @type request: :class:`Tencentcloud::tcb::V20180608::VerifyPlatformHTTPServiceRouteRequest`
        # @rtype: :class:`Tencentcloud::tcb::V20180608::VerifyPlatformHTTPServiceRouteResponse`
        def VerifyPlatformHTTPServiceRoute(request)
          body = send_request('VerifyPlatformHTTPServiceRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = VerifyPlatformHTTPServiceRouteResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end


      end
    end
  end
end