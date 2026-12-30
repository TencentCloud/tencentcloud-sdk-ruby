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
  module Makers
    module V20261113
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2026-11-13'
            api_endpoint = 'makers.tencentcloudapi.com'
            sdk_version = 'MAKERS_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 把 READY 的库绑到同站点项目。下次部署按别名注入 {Alias}_URL、{Alias}_PUBLISHABLE_KEY、{Alias}_SECRET_KEY。别名缺省 MY_PG。

        # @param request: Request instance for BindDatabase.
        # @type request: :class:`Tencentcloud::makers::V20261113::BindDatabaseRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::BindDatabaseResponse`
        def BindDatabase(request)
          body = send_request('BindDatabase', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BindDatabaseResponse.new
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

        # 将当前账号和站点下的新 KV 命名空间按变量名绑定到同站点的存活项目；不接受旧 KV 命名空间。成功时无业务返回字段。

        # @param request: Request instance for BindKVNamespaceToProject.
        # @type request: :class:`Tencentcloud::makers::V20261113::BindKVNamespaceToProjectRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::BindKVNamespaceToProjectResponse`
        def BindKVNamespaceToProject(request)
          body = send_request('BindKVNamespaceToProject', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BindKVNamespaceToProjectResponse.new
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

        # 封禁或解封当前账号指定站点下的项目及域名。Status 支持 Ban或Normal。

        # @param request: Request instance for BlockProject.
        # @type request: :class:`Tencentcloud::makers::V20261113::BlockProjectRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::BlockProjectResponse`
        def BlockProject(request)
          body = send_request('BlockProject', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BlockProjectResponse.new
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

        # 取消 Pending 或 Process 状态的部署。

        # @param request: Request instance for CancelDeployment.
        # @type request: :class:`Tencentcloud::makers::V20261113::CancelDeploymentRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::CancelDeploymentResponse`
        def CancelDeployment(request)
          body = send_request('CancelDeployment', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CancelDeploymentResponse.new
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

        # 创建平台托管 PostgreSQL。同步完成，成功时 Status 为 READY。库地域用 DatabaseRegion，不能用公共参数 Region。可选在就绪后绑定到项目。

        # @param request: Request instance for CreateDatabase.
        # @type request: :class:`Tencentcloud::makers::V20261113::CreateDatabaseRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::CreateDatabaseResponse`
        def CreateDatabase(request)
          body = send_request('CreateDatabase', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDatabaseResponse.new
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

        # 创建部署。上传制品时 ViaMeta 和 Provider 传 Upload，TempBucketPath 传已上传对象的路径。

        # @param request: Request instance for CreateDeployment.
        # @type request: :class:`Tencentcloud::makers::V20261113::CreateDeploymentRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::CreateDeploymentResponse`
        def CreateDeployment(request)
          body = send_request('CreateDeployment', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDeploymentResponse.new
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

        # 为项目创建自定义环境（Custom 类型）。可指定环境标识 Slug、关联 Git 分支、自动部署开关及环境专属环境变量。自定义环境数量受站点套餐限制，免费版不支持；分支规则不能与项目内其他环境重叠。

        # @param request: Request instance for CreateEnvironment.
        # @type request: :class:`Tencentcloud::makers::V20261113::CreateEnvironmentRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::CreateEnvironmentResponse`
        def CreateEnvironment(request)
          body = send_request('CreateEnvironment', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEnvironmentResponse.new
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

        # 在站点下创建事件订阅，项目部署、项目变更、域名变更等事件发生时按通知方式推送。每个站点每种通知方式只能创建一个订阅。Webhook 方式需提供推送地址，推送时通过 WebhookToken 供接收方校验来源，未指定时自动生成。

        # @param request: Request instance for CreateEventSubscriptions.
        # @type request: :class:`Tencentcloud::makers::V20261113::CreateEventSubscriptionsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::CreateEventSubscriptionsResponse`
        def CreateEventSubscriptions(request)
          body = send_request('CreateEventSubscriptions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEventSubscriptionsResponse.new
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

        # 在显式指定的站点创建新 KV 命名空间，返回其 NamespaceId；创建时不可传入 NamespaceId。

        # @param request: Request instance for CreateKVNamespace.
        # @type request: :class:`Tencentcloud::makers::V20261113::CreateKVNamespaceRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::CreateKVNamespaceResponse`
        def CreateKVNamespace(request)
          body = send_request('CreateKVNamespace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateKVNamespaceResponse.new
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

        # 创建项目。上传制品时 Provider 传 Upload，Channel 传 Custom。

        # @param request: Request instance for CreateProject.
        # @type request: :class:`Tencentcloud::makers::V20261113::CreateProjectRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::CreateProjectResponse`
        def CreateProject(request)
          body = send_request('CreateProject', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateProjectResponse.new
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

        # 为租户签发子 API Token（Type 为 tenant）。子 Token 只能访问 TenantId 相同的项目。同一租户只有一个子 Token，再次签发会按新的 Expired 续期并返回同一个 Token。可用 DeleteTokens 接口按 TenantId 删除。

        # @param request: Request instance for CreateTenantToken.
        # @type request: :class:`Tencentcloud::makers::V20261113::CreateTenantTokenRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::CreateTenantTokenResponse`
        def CreateTenantToken(request)
          body = send_request('CreateTenantToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateTenantTokenResponse.new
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

        # 把一个自定义域名绑到项目的指定环境。

        # @param request: Request instance for CreateZoneCustomDomain.
        # @type request: :class:`Tencentcloud::makers::V20261113::CreateZoneCustomDomainRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::CreateZoneCustomDomainResponse`
        def CreateZoneCustomDomain(request)
          body = send_request('CreateZoneCustomDomain', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateZoneCustomDomainResponse.new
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

        # 删除平台托管 PostgreSQL。已经是 DELETED 时直接成功。MIGRATING 时拒绝。

        # @param request: Request instance for DeleteDatabase.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeleteDatabaseRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeleteDatabaseResponse`
        def DeleteDatabase(request)
          body = send_request('DeleteDatabase', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteDatabaseResponse.new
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

        # 删除项目的自定义环境，内置环境（Production、Preview）不可删除。删除后该环境下的部署记录归入 Preview 环境；仅作用于该环境的环境变量被删除，多环境共享的变量仅移除该环境作用域。

        # @param request: Request instance for DeleteEnvironment.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeleteEnvironmentRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeleteEnvironmentResponse`
        def DeleteEnvironment(request)
          body = send_request('DeleteEnvironment', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteEnvironmentResponse.new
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

        # 批量删除站点下的事件订阅，单次最多 100 个，重复 ID 自动去重。任一订阅不存在或不属于该站点时整批不删除并返回错误。

        # @param request: Request instance for DeleteEventSubscriptions.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeleteEventSubscriptionsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeleteEventSubscriptionsResponse`
        def DeleteEventSubscriptions(request)
          body = send_request('DeleteEventSubscriptions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteEventSubscriptionsResponse.new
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

        # 删除指定站点内已无项目绑定的新 KV 命名空间。仍被任何项目绑定时返回 ResourceInUse.KVNamespaceBound，须先解除全部绑定；不支持 Force 参数，不级联解绑。命名空间不存在时返回错误，不按删除成功处理。成功时无业务返回字段。

        # @param request: Request instance for DeleteKVNamespace.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeleteKVNamespaceRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeleteKVNamespaceResponse`
        def DeleteKVNamespace(request)
          body = send_request('DeleteKVNamespace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteKVNamespaceResponse.new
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

        # 按完整键名删除单条记录，成功时无业务返回字段。已确认键不存在也视为成功；命名空间不存在、无权限或服务出错不视为成功。

        # @param request: Request instance for DeleteKVRecord.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeleteKVRecordRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeleteKVRecordResponse`
        def DeleteKVRecord(request)
          body = send_request('DeleteKVRecord', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteKVRecordResponse.new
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

        # 删除平台请求中间件

        # @param request: Request instance for DeletePlatformMiddleware.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeletePlatformMiddlewareRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeletePlatformMiddlewareResponse`
        def DeletePlatformMiddleware(request)
          body = send_request('DeletePlatformMiddleware', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeletePlatformMiddlewareResponse.new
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

        # 删除项目。进行中的构建会阻止删除。

        # @param request: Request instance for DeleteProject.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeleteProjectRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeleteProjectResponse`
        def DeleteProject(request)
          body = send_request('DeleteProject', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteProjectResponse.new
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

        # 按域名解绑项目的自定义域名。

        # @param request: Request instance for DeleteProjectCustomDomains.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeleteProjectCustomDomainsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeleteProjectCustomDomainsResponse`
        def DeleteProjectCustomDomains(request)
          body = send_request('DeleteProjectCustomDomains', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteProjectCustomDomainsResponse.new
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

        # 按 EnvVars 删除环境变量。按 Id 或 Key 匹配。Value 必填但不参与匹配，可传任意值。

        # @param request: Request instance for DeleteProjectEnvs.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeleteProjectEnvsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeleteProjectEnvsResponse`
        def DeleteProjectEnvs(request)
          body = send_request('DeleteProjectEnvs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteProjectEnvsResponse.new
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

        # 按 TokenId 删除 API Token，或按 TenantId 作废该租户下的全部子 Token。TokenIds、TenantId 至少传一个。没有匹配的 Token 时返回 FailedOperation。

        # @param request: Request instance for DeleteTokens.
        # @type request: :class:`Tencentcloud::makers::V20261113::DeleteTokensRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DeleteTokensResponse`
        def DeleteTokens(request)
          body = send_request('DeleteTokens', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteTokensResponse.new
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

        # 查询站点维度 Agent 调用、模型调用、错误率、平均耗时、Token 消耗 KPI 概览、时序图表及按项目分页明细。

        # @param request: Request instance for DescribeAgentMetricsByZone.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeAgentMetricsByZoneRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeAgentMetricsByZoneResponse`
        def DescribeAgentMetricsByZone(request)
          body = send_request('DescribeAgentMetricsByZone', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentMetricsByZoneResponse.new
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

        # 查询站点或指定项目下 Blob 的读写请求次数、上下行流量时序以及存储容量快照曲线。

        # @param request: Request instance for DescribeBlobStats.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeBlobStatsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeBlobStatsResponse`
        def DescribeBlobStats(request)
          body = send_request('DescribeBlobStats', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBlobStatsResponse.new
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

        # 查询云函数或 Agent 的调用次数、执行时长、内存占用、资源使用量、状态码分布、错误率与路径 Top 时序数据。

        # @param request: Request instance for DescribeCloudFunctionMetrics.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeCloudFunctionMetricsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeCloudFunctionMetricsResponse`
        def DescribeCloudFunctionMetrics(request)
          body = send_request('DescribeCloudFunctionMetrics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudFunctionMetricsResponse.new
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

        # 查询指定时间范围内站点下各项目的云函数或 Agent 请求总数，按请求数倒序返回最多 1000 个项目。

        # @param request: Request instance for DescribeCloudFunctionProjectRequestCount.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeCloudFunctionProjectRequestCountRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeCloudFunctionProjectRequestCountResponse`
        def DescribeCloudFunctionProjectRequestCount(request)
          body = send_request('DescribeCloudFunctionProjectRequestCount', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudFunctionProjectRequestCountResponse.new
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

        # 获取上传制品用的 COS 桶、地域、目标路径和临时密钥。

        # @param request: Request instance for DescribeCosTempToken.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeCosTempTokenRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeCosTempTokenResponse`
        def DescribeCosTempToken(request)
          body = send_request('DescribeCosTempToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCosTempTokenResponse.new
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

        # 列出某库已绑定的项目，按绑定时间降序。

        # @param request: Request instance for DescribeDatabaseBindings.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeDatabaseBindingsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeDatabaseBindingsResponse`
        def DescribeDatabaseBindings(request)
          body = send_request('DescribeDatabaseBindings', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDatabaseBindingsResponse.new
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

        # 查询单个平台托管 PostgreSQL。不存在或不属于当前账号时返回 InvalidParameter。

        # @param request: Request instance for DescribeDatabaseDetail.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeDatabaseDetailRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeDatabaseDetailResponse`
        def DescribeDatabaseDetail(request)
          body = send_request('DescribeDatabaseDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDatabaseDetailResponse.new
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

        # 列出 public 下的表和视图。库必须 READY。

        # @param request: Request instance for DescribeDatabaseObjects.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeDatabaseObjectsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeDatabaseObjectsResponse`
        def DescribeDatabaseObjects(request)
          body = send_request('DescribeDatabaseObjects', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDatabaseObjectsResponse.new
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

        # 查询账号库数配额。Used 按 AppId 统计未删除的库。Limit 由入参 Plan 决定，缺省 plan-free。

        # @param request: Request instance for DescribeDatabaseQuota.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeDatabaseQuotaRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeDatabaseQuotaResponse`
        def DescribeDatabaseQuota(request)
          body = send_request('DescribeDatabaseQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDatabaseQuotaResponse.new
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

        # 列出该 AppId 下未删除的库，按创建时间降序。不传 PageSize 时返回全部。

        # @param request: Request instance for DescribeDatabases.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeDatabasesRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeDatabasesResponse`
        def DescribeDatabases(request)
          body = send_request('DescribeDatabases', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDatabasesResponse.new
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

        # 返回构建日志的访问地址。

        # @param request: Request instance for DescribeDeploymentLog.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeDeploymentLogRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeDeploymentLogResponse`
        def DescribeDeploymentLog(request)
          body = send_request('DescribeDeploymentLog', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeploymentLogResponse.new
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

        # 查询项目的部署记录。

        # @param request: Request instance for DescribeDeployments.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeDeploymentsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeDeploymentsResponse`
        def DescribeDeployments(request)
          body = send_request('DescribeDeployments', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeploymentsResponse.new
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

        # 查询项目下的环境，含内置 Production、Preview 和自定义环境。

        # @param request: Request instance for DescribeEnvironments.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeEnvironmentsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeEnvironmentsResponse`
        def DescribeEnvironments(request)
          body = send_request('DescribeEnvironments', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEnvironmentsResponse.new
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

        # 分页查询站点下的事件订阅，支持按项目、事件类型、通知方式和启用状态筛选，按订阅 ID 升序返回。

        # @param request: Request instance for DescribeEventSubscriptions.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeEventSubscriptionsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeEventSubscriptionsResponse`
        def DescribeEventSubscriptions(request)
          body = send_request('DescribeEventSubscriptions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEventSubscriptionsResponse.new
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

        # 查询当前账号在指定站点的新 KV 项目绑定。省略所有过滤条件时列出本站新 KV 的绑定；同时传入 NamespaceId 和 ProjectId 时取交集。按 ProjectId 查询时，项目校验可能返回 ResourceNotFound。

        # @param request: Request instance for DescribeKVBindings.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeKVBindingsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeKVBindingsResponse`
        def DescribeKVBindings(request)
          body = send_request('DescribeKVBindings', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeKVBindingsResponse.new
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

        # 在指定命名空间内分页列出键名，可按前缀过滤；不返回值。NextCursor 为空字符串时停止翻页。

        # @param request: Request instance for DescribeKVKeys.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeKVKeysRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeKVKeysResponse`
        def DescribeKVKeys(request)
          body = send_request('DescribeKVKeys', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeKVKeysResponse.new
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

        # 查询当前账号在指定站点的新 KV 命名空间。省略所有过滤条件时列出本站新 KV；同时传入 NamespaceId 和 Name 时取交集，Name 精确相等，不支持 LIKE 模糊匹配。

        # @param request: Request instance for DescribeKVNamespaces.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeKVNamespacesRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeKVNamespacesResponse`
        def DescribeKVNamespaces(request)
          body = send_request('DescribeKVNamespaces', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeKVNamespacesResponse.new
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

        # 按完整键名读取单条记录。仅确认键不存在时返回 Found=false、Value=null；无权限、命名空间不存在或服务出错均不算缺键。

        # @param request: Request instance for DescribeKVRecord.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeKVRecordRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeKVRecordResponse`
        def DescribeKVRecord(request)
          body = send_request('DescribeKVRecord', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeKVRecordResponse.new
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

        # 查询平台请求中间件。

        # @param request: Request instance for DescribePlatformMiddleware.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribePlatformMiddlewareRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribePlatformMiddlewareResponse`
        def DescribePlatformMiddleware(request)
          body = send_request('DescribePlatformMiddleware', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformMiddlewareResponse.new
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

        # 查询指定工作空间（站点）下平台请求中间件的环境变量列表，按创建时间倒序。加密变量的 Value 固定返回空字符串；环境变量注入到 fetch(request, env, ctx) 的 env 上，最多 64 个。

        # @param request: Request instance for DescribePlatformMiddlewareEnvs.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribePlatformMiddlewareEnvsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribePlatformMiddlewareEnvsResponse`
        def DescribePlatformMiddlewareEnvs(request)
          body = send_request('DescribePlatformMiddlewareEnvs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformMiddlewareEnvsResponse.new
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

        # 查询指定工作空间（站点）下平台请求中间件的 KV 命名空间绑定列表。绑定变量名会以 js_binding 注入运行时成为全局变量，供中间件脚本调用 KV 方法；NamespaceId 即其它 KV 接口里的 OeKvNsId。

        # @param request: Request instance for DescribePlatformMiddlewareKvBinds.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribePlatformMiddlewareKvBindsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribePlatformMiddlewareKvBindsResponse`
        def DescribePlatformMiddlewareKvBinds(request)
          body = send_request('DescribePlatformMiddlewareKvBinds', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformMiddlewareKvBindsResponse.new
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

        # 查询平台中间件上传Token。

        # @param request: Request instance for DescribePlatformMiddlewareToken.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribePlatformMiddlewareTokenRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribePlatformMiddlewareTokenResponse`
        def DescribePlatformMiddlewareToken(request)
          body = send_request('DescribePlatformMiddlewareToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformMiddlewareTokenResponse.new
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

        # 列出某项目已绑定的库，按绑定时间降序。已删除的库不出现。

        # @param request: Request instance for DescribeProjectDatabases.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeProjectDatabasesRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeProjectDatabasesResponse`
        def DescribeProjectDatabases(request)
          body = send_request('DescribeProjectDatabases', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeProjectDatabasesResponse.new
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

        # 查询项目环境变量。不传 Env 时返回全部作用域。

        # @param request: Request instance for DescribeProjectEnvs.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeProjectEnvsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeProjectEnvsResponse`
        def DescribeProjectEnvs(request)
          body = send_request('DescribeProjectEnvs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeProjectEnvsResponse.new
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

        # 分页查询站点下的项目。Offset 是页码偏移，后端按 Offset * Limit 跳过。

        # @param request: Request instance for DescribeProjects.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeProjectsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeProjectsResponse`
        def DescribeProjects(request)
          body = send_request('DescribeProjects', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeProjectsResponse.new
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

        # 查询站点或项目下边缘函数的执行次数、CPU 耗时、挂钟耗时及分位时序数据。

        # @param request: Request instance for DescribeTimingFunctionAnalysisData.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeTimingFunctionAnalysisDataRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeTimingFunctionAnalysisDataResponse`
        def DescribeTimingFunctionAnalysisData(request)
          body = send_request('DescribeTimingFunctionAnalysisData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTimingFunctionAnalysisDataResponse.new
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

        # 查询站点或项目下边缘函数总请求数、执行成功数与执行异常数三条时序曲线。

        # @param request: Request instance for DescribeTimingFunctionRequestCountData.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeTimingFunctionRequestCountDataRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeTimingFunctionRequestCountDataResponse`
        def DescribeTimingFunctionRequestCountData(request)
          body = send_request('DescribeTimingFunctionRequestCountData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTimingFunctionRequestCountDataResponse.new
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

        # 查询站点或指定项目下 1XX、2XX、3XX、4XX、5XX 五类 L7 状态码请求数时序曲线。

        # @param request: Request instance for DescribeTimingL7StatusCategoryData.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeTimingL7StatusCategoryDataRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeTimingL7StatusCategoryDataResponse`
        def DescribeTimingL7StatusCategoryData(request)
          body = send_request('DescribeTimingL7StatusCategoryData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTimingL7StatusCategoryDataResponse.new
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

        # 查询项目在站点下的自定义域名和预设域名。

        # @param request: Request instance for DescribeZoneCustomDomains.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeZoneCustomDomainsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeZoneCustomDomainsResponse`
        def DescribeZoneCustomDomains(request)
          body = send_request('DescribeZoneCustomDomains', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeZoneCustomDomainsResponse.new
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

        # 查询 Makers 站点级 L7 访问时序数据（流量、请求数、带宽），后台自动合并泛域名与非泛域名用量。

        # @param request: Request instance for DescribeZoneL7AnalysisData.
        # @type request: :class:`Tencentcloud::makers::V20261113::DescribeZoneL7AnalysisDataRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::DescribeZoneL7AnalysisDataResponse`
        def DescribeZoneL7AnalysisData(request)
          body = send_request('DescribeZoneL7AnalysisData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeZoneL7AnalysisDataResponse.new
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

        # 通过客户本身的 admin 账号来执行 PostgreSQL 数据库的管理操作。

        # @param request: Request instance for ExecuteDatabaseStatement.
        # @type request: :class:`Tencentcloud::makers::V20261113::ExecuteDatabaseStatementRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ExecuteDatabaseStatementResponse`
        def ExecuteDatabaseStatement(request)
          body = send_request('ExecuteDatabaseStatement', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExecuteDatabaseStatementResponse.new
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

        # 修改已有绑定的别名。别名不变时直接成功。没有这条绑定返回 ResourceNotFound。

        # @param request: Request instance for ModifyDatabaseBinding.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyDatabaseBindingRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyDatabaseBindingResponse`
        def ModifyDatabaseBinding(request)
          body = send_request('ModifyDatabaseBinding', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDatabaseBindingResponse.new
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

        # 修改域名的 HTTP 配置，包括 IPv6、HTTP/2、OCSP 装订、强制 HTTPS 跳转与 HSTS。未传的配置项保持原值。

        # @param request: Request instance for ModifyDomainHttpConfig.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyDomainHttpConfigRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyDomainHttpConfigResponse`
        def ModifyDomainHttpConfig(request)
          body = send_request('ModifyDomainHttpConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDomainHttpConfigResponse.new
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

        # 修改项目环境的名称、关联分支、自动部署开关或环境专属环境变量，通过 ProjectId + Slug 定位环境，Slug 不可修改。内置环境（Production、Preview）不允许修改名称；Production 始终自动部署，AutoDeploy 对其不生效。传入 EnvVars 时全量替换该环境下可见的环境变量。

        # @param request: Request instance for ModifyEnvironment.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyEnvironmentRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyEnvironmentResponse`
        def ModifyEnvironment(request)
          body = send_request('ModifyEnvironment', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyEnvironmentResponse.new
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

        # 修改站点下已有事件订阅的项目范围、事件类型、推送地址、鉴权 Token 或启用状态，通过 SubscriptionId 定位订阅，通知方式不可修改。未传入的字段保持不变，ProjectIds、EventTypes 传入即整体替换；至少需要传入一个可修改字段。

        # @param request: Request instance for ModifyEventSubscriptions.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyEventSubscriptionsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyEventSubscriptionsResponse`
        def ModifyEventSubscriptions(request)
          body = send_request('ModifyEventSubscriptions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyEventSubscriptionsResponse.new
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

        # 修改平台请求中间件。
        # 此接口无法直接上传文件或上传代码内容，正确步骤如下：

        # 1. 先使用DescribePlatformMiddlewareToken查询腾讯云COS临时秘钥
        # 2. 使用第一步的临时秘钥将中间件内容传至平台COS桶。
        # 3. 调用此接口传入DescribePlatformMiddlewareToken返回的SourceKey和FileName。

        # 否则此接口会报错。

        # @param request: Request instance for ModifyPlatformMiddleware.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyPlatformMiddlewareRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyPlatformMiddlewareResponse`
        def ModifyPlatformMiddleware(request)
          body = send_request('ModifyPlatformMiddleware', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPlatformMiddlewareResponse.new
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

        # 按完整目标列表全量覆盖本站点平台请求中间件的环境变量，最多 64 项；漏传的变量会被删除。保存成功后若中间件已发布，会从 COS 重读原文并重新编译下发 js_mod，不刷新泛域名。成功时返回与查询接口相同的 Envs 结构。

        # @param request: Request instance for ModifyPlatformMiddlewareEnvs.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyPlatformMiddlewareEnvsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyPlatformMiddlewareEnvsResponse`
        def ModifyPlatformMiddlewareEnvs(request)
          body = send_request('ModifyPlatformMiddlewareEnvs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPlatformMiddlewareEnvsResponse.new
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

        # 按完整目标列表全量覆盖本站点平台请求中间件的 KV 绑定，并刷新本站点全部平台泛域名；传空数组清空全部绑定。一个命名空间在同一站点只能绑定一次，变量名也不能重复。

        # @param request: Request instance for ModifyPlatformMiddlewareKvBinds.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyPlatformMiddlewareKvBindsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyPlatformMiddlewareKvBindsResponse`
        def ModifyPlatformMiddlewareKvBinds(request)
          body = send_request('ModifyPlatformMiddlewareKvBinds', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPlatformMiddlewareKvBindsResponse.new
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

        # 修改项目名称和构建配置。未传的字段保持原值。

        # @param request: Request instance for ModifyProject.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyProjectRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyProjectResponse`
        def ModifyProject(request)
          body = send_request('ModifyProject', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyProjectResponse.new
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

        # 按传入的 EnvVars 写入环境变量。

        # @param request: Request instance for ModifyProjectEnvs.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyProjectEnvsRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyProjectEnvsResponse`
        def ModifyProjectEnvs(request)
          body = send_request('ModifyProjectEnvs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyProjectEnvsResponse.new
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

        # 把已绑定的自定义域名切到另一个环境。

        # @param request: Request instance for ModifyZoneCustomDomainEnv.
        # @type request: :class:`Tencentcloud::makers::V20261113::ModifyZoneCustomDomainEnvRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::ModifyZoneCustomDomainEnvResponse`
        def ModifyZoneCustomDomainEnv(request)
          body = send_request('ModifyZoneCustomDomainEnv', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyZoneCustomDomainEnvResponse.new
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

        # 写入单条文本记录；键已存在时覆盖其值。不支持设置过期时间。存储容量限制只阻止写入；同时达到写操作配额时优先返回 LimitExceeded.CreateKvStorageQuotaExceeded。成功时无业务返回字段。

        # @param request: Request instance for PutKVRecord.
        # @type request: :class:`Tencentcloud::makers::V20261113::PutKVRecordRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::PutKVRecordResponse`
        def PutKVRecord(request)
          body = send_request('PutKVRecord', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = PutKVRecordResponse.new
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

        # 下发 Data API 的 pk_、sk_ 和地址。库必须 READY。Scope 只接受 authenticator。不返回数据库密码。

        # @param request: Request instance for RevealDatabaseCredential.
        # @type request: :class:`Tencentcloud::makers::V20261113::RevealDatabaseCredentialRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::RevealDatabaseCredentialResponse`
        def RevealDatabaseCredential(request)
          body = send_request('RevealDatabaseCredential', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RevealDatabaseCredentialResponse.new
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

        # 把生产环境切到指定的历史部署：预设域名和 Production 自定义域名指向它，并设为当前生产版本。只能切到 Env 为 Production 且 Status 为 Success 的部署，否则返回 ResourceNotFound。

        # @param request: Request instance for RevertDeployment.
        # @type request: :class:`Tencentcloud::makers::V20261113::RevertDeploymentRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::RevertDeploymentResponse`
        def RevertDeployment(request)
          body = send_request('RevertDeployment', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RevertDeploymentResponse.new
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

        # 更新密钥信息 PUBLISHABLE_KEY ，SECRET_KEY，更新后旧密钥立即失效。项目需要重新部署才能更新到新的密钥，过程中访问会中断。

        # @param request: Request instance for RotateDatabaseCredential.
        # @type request: :class:`Tencentcloud::makers::V20261113::RotateDatabaseCredentialRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::RotateDatabaseCredentialResponse`
        def RotateDatabaseCredential(request)
          body = send_request('RotateDatabaseCredential', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RotateDatabaseCredentialResponse.new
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

        # 删除一条数据库和项目的绑定。不删库、不删项目。没有这条绑定返回 ResourceNotFound。

        # @param request: Request instance for UnbindDatabase.
        # @type request: :class:`Tencentcloud::makers::V20261113::UnbindDatabaseRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::UnbindDatabaseResponse`
        def UnbindDatabase(request)
          body = send_request('UnbindDatabase', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnbindDatabaseResponse.new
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

        # 解除指定站点内新 KV 命名空间与项目的绑定。两者均仍有效时，即使绑定已不存在，重复解绑也成功；项目校验可能返回 ResourceNotFound。解绑只修改管理面配置，不会实时撤销已部署版本的访问权；原部署需重新部署或刷新相关配置后才生效。成功时无业务返回字段。

        # @param request: Request instance for UnbindKVNamespaceFromProject.
        # @type request: :class:`Tencentcloud::makers::V20261113::UnbindKVNamespaceFromProjectRequest`
        # @rtype: :class:`Tencentcloud::makers::V20261113::UnbindKVNamespaceFromProjectResponse`
        def UnbindKVNamespaceFromProject(request)
          body = send_request('UnbindKVNamespaceFromProject', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnbindKVNamespaceFromProjectResponse.new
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