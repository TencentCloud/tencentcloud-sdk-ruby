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
  module Cngw
    module V20230418
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2023-04-18'
            api_endpoint = 'cngw.tencentcloudapi.com'
            sdk_version = 'CNGW_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 批量授权指定消费者可访问的资源列表

        # @param request: Request instance for AddAIGWAuthResourceToConsumer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::AddAIGWAuthResourceToConsumerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::AddAIGWAuthResourceToConsumerResponse`
        def AddAIGWAuthResourceToConsumer(request)
          body = send_request('AddAIGWAuthResourceToConsumer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddAIGWAuthResourceToConsumerResponse.new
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

        # 将消费者（Consumer）授权到指定资源，实现消费者维度认证。

        # @param request: Request instance for AddAIGWConsumerAuthToResource.
        # @type request: :class:`Tencentcloud::cngw::V20230418::AddAIGWConsumerAuthToResourceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::AddAIGWConsumerAuthToResourceResponse`
        def AddAIGWConsumerAuthToResource(request)
          body = send_request('AddAIGWConsumerAuthToResource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddAIGWConsumerAuthToResourceResponse.new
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

        # 消费者组添加授权资源

        # @param request: Request instance for AddCloudNativeAPIGatewayAuthResourceToConsumerGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::AddCloudNativeAPIGatewayAuthResourceToConsumerGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::AddCloudNativeAPIGatewayAuthResourceToConsumerGroupResponse`
        def AddCloudNativeAPIGatewayAuthResourceToConsumerGroup(request)
          body = send_request('AddCloudNativeAPIGatewayAuthResourceToConsumerGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddCloudNativeAPIGatewayAuthResourceToConsumerGroupResponse.new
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

        # 为资源（模型 API / MCP Server）添加消费者组授权。

        # @param request: Request instance for AddCloudNativeAPIGatewayConsumerGroupAuth.
        # @type request: :class:`Tencentcloud::cngw::V20230418::AddCloudNativeAPIGatewayConsumerGroupAuthRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::AddCloudNativeAPIGatewayConsumerGroupAuthResponse`
        def AddCloudNativeAPIGatewayConsumerGroupAuth(request)
          body = send_request('AddCloudNativeAPIGatewayConsumerGroupAuth', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddCloudNativeAPIGatewayConsumerGroupAuthResponse.new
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

        # 将消费者添加到消费者组。

        # @param request: Request instance for AddCloudNativeAPIGatewayConsumerInGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::AddCloudNativeAPIGatewayConsumerInGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::AddCloudNativeAPIGatewayConsumerInGroupResponse`
        def AddCloudNativeAPIGatewayConsumerInGroup(request)
          body = send_request('AddCloudNativeAPIGatewayConsumerInGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddCloudNativeAPIGatewayConsumerInGroupResponse.new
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

        # 添加Tools到MCP Tool分组

        # @param request: Request instance for AddCloudNativeAPIGatewayToolsToMCPToolGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::AddCloudNativeAPIGatewayToolsToMCPToolGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::AddCloudNativeAPIGatewayToolsToMCPToolGroupResponse`
        def AddCloudNativeAPIGatewayToolsToMCPToolGroup(request)
          body = send_request('AddCloudNativeAPIGatewayToolsToMCPToolGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddCloudNativeAPIGatewayToolsToMCPToolGroupResponse.new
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

        # 创建 模型API 缓存策略

        # @param request: Request instance for ApplyCloudNativeAPIGatewayLLMCache.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ApplyCloudNativeAPIGatewayLLMCacheRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ApplyCloudNativeAPIGatewayLLMCacheResponse`
        def ApplyCloudNativeAPIGatewayLLMCache(request)
          body = send_request('ApplyCloudNativeAPIGatewayLLMCache', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ApplyCloudNativeAPIGatewayLLMCacheResponse.new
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

        # 添加密钥与资源的引用关系接口
        # 【消费者批量自动分配 API Key｜修改：内部并发/配额逻辑，字段不变】ResourceType=Consumer 时与批量预留共用实例写锁，单消费者绑定配额使用当前锁定读。仍按原 SecretKeyId、ResourceIds 绑定；消费者目标最多一个，单密钥不能同时绑定多个消费者，成功仍返回 Result=true。此入口不新增 OperationDenied.BatchKeyPending；该错误属于下述四个变更入口的保护逻辑。
        # 【消费者 API Key 有效期 v1.0.7】禁止绑定已过期的私有消费者 ApiKey；锁内重读并校验最新期限与权限，凭证创建/重建携带最新截止时间。绑定不重置明文展示机会；KMS 期限支持受服务端同步能力限制。

        # @param request: Request instance for BindCloudNativeAPIGatewaySecretKey.
        # @type request: :class:`Tencentcloud::cngw::V20230418::BindCloudNativeAPIGatewaySecretKeyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::BindCloudNativeAPIGatewaySecretKeyResponse`
        def BindCloudNativeAPIGatewaySecretKey(request)
          body = send_request('BindCloudNativeAPIGatewaySecretKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BindCloudNativeAPIGatewaySecretKeyResponse.new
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

        # 检查AI网关配额是否冲突

        # 支持 ConsumerGroup。只检查同网关、同资源、同配额类型和同周期的规则是否已存在，停用规则也占用组合；Result=true 表示冲突，不检查上下级分配预算。

        # @param request: Request instance for CheckCloudNativeAPIGatewayAIQuotaConflict.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CheckCloudNativeAPIGatewayAIQuotaConflictRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CheckCloudNativeAPIGatewayAIQuotaConflictResponse`
        def CheckCloudNativeAPIGatewayAIQuotaConflict(request)
          body = send_request('CheckCloudNativeAPIGatewayAIQuotaConflict', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CheckCloudNativeAPIGatewayAIQuotaConflictResponse.new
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

        # 上传插件前置操作，获取COS相关信息

        # @param request: Request instance for CheckCloudNativeAPIGatewayMCPRouteMatch.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CheckCloudNativeAPIGatewayMCPRouteMatchRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CheckCloudNativeAPIGatewayMCPRouteMatchResponse`
        def CheckCloudNativeAPIGatewayMCPRouteMatch(request)
          body = send_request('CheckCloudNativeAPIGatewayMCPRouteMatch', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CheckCloudNativeAPIGatewayMCPRouteMatchResponse.new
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

        # 修改云原生智能网关MCP Tool

        # @param request: Request instance for CheckCloudNativeAPIGatewayMCPToolVersionExist.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CheckCloudNativeAPIGatewayMCPToolVersionExistRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CheckCloudNativeAPIGatewayMCPToolVersionExistResponse`
        def CheckCloudNativeAPIGatewayMCPToolVersionExist(request)
          body = send_request('CheckCloudNativeAPIGatewayMCPToolVersionExist', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CheckCloudNativeAPIGatewayMCPToolVersionExistResponse.new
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

        # 修改云原生智能网关MCP Tool

        # @param request: Request instance for CompareCloudNativeAPIGatewayMCPToolVersion.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CompareCloudNativeAPIGatewayMCPToolVersionRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CompareCloudNativeAPIGatewayMCPToolVersionResponse`
        def CompareCloudNativeAPIGatewayMCPToolVersion(request)
          body = send_request('CompareCloudNativeAPIGatewayMCPToolVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CompareCloudNativeAPIGatewayMCPToolVersionResponse.new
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

        # 创建自定义安全服务策略。支持按方向审核、外部鉴权、送审窗口与优先级。3.9.9 起每个资源每项能力合计最多绑定 50 条策略，PII 按日志和转发分别计数。相同资源与策略重复绑定不重复占用。超过上限返回 LimitExceeded.LimitExceeded。

        # @param request: Request instance for CreateAIGWCustomGuardrailPolicy.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateAIGWCustomGuardrailPolicyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateAIGWCustomGuardrailPolicyResponse`
        def CreateAIGWCustomGuardrailPolicy(request)
          body = send_request('CreateAIGWCustomGuardrailPolicy', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAIGWCustomGuardrailPolicyResponse.new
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

        # 创建指定网关实例的 AUTO 路由推荐。

        # @param request: Request instance for CreateAIGWLLMAutoRouteRecommendation.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateAIGWLLMAutoRouteRecommendationRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateAIGWLLMAutoRouteRecommendationResponse`
        def CreateAIGWLLMAutoRouteRecommendation(request)
          body = send_request('CreateAIGWLLMAutoRouteRecommendation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAIGWLLMAutoRouteRecommendationResponse.new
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

        # 创建AI网关模型访问组。

        # @param request: Request instance for CreateAIGWMAG.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateAIGWMAGRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateAIGWMAGResponse`
        def CreateAIGWMAG(request)
          body = send_request('CreateAIGWMAG', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAIGWMAGResponse.new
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

        # 创建云原生API网关实例

        # @param request: Request instance for CreateCloudNativeAPIGateway.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayResponse`
        def CreateCloudNativeAPIGateway(request)
          body = send_request('CreateCloudNativeAPIGateway', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayResponse.new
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

        # 创建AI网关配额

        # 支持消费者和消费者组配额。组配额要求网关版本不低于 3.9.8、组处于 active 且不是系统未分组节点；允许超过上下级预算建议保存。

        # @param request: Request instance for CreateCloudNativeAPIGatewayAIQuota.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayAIQuotaRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayAIQuotaResponse`
        def CreateCloudNativeAPIGatewayAIQuota(request)
          body = send_request('CreateCloudNativeAPIGatewayAIQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayAIQuotaResponse.new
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

        # 创建云原生网关AI服务来源

        # @param request: Request instance for CreateCloudNativeAPIGatewayAIServiceSource.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayAIServiceSourceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayAIServiceSourceResponse`
        def CreateCloudNativeAPIGatewayAIServiceSource(request)
          body = send_request('CreateCloudNativeAPIGatewayAIServiceSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayAIServiceSourceResponse.new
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

        # 创建云原生网关证书

        # @param request: Request instance for CreateCloudNativeAPIGatewayCertificate.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayCertificateRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayCertificateResponse`
        def CreateCloudNativeAPIGatewayCertificate(request)
          body = send_request('CreateCloudNativeAPIGatewayCertificate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayCertificateResponse.new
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

        # 创建AI网关消费者。
        # 【消费者 API Key 有效期 v1.0.7】SecretBindType=AutoGenerate 时 AutoSecretKey 支持可选 Validity，期限规则与单条创建一致。Explicit Existing/None 禁止传 AutoSecretKey；省略 SecretBindType 沿用旧绑定推断，不处理 AutoSecretKey。返回 ID 为消费者 ID，不是密钥 ID。

        # @param request: Request instance for CreateCloudNativeAPIGatewayConsumer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayConsumerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayConsumerResponse`
        def CreateCloudNativeAPIGatewayConsumer(request)
          body = send_request('CreateCloudNativeAPIGatewayConsumer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayConsumerResponse.new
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

        # 创建AI 网关消费者组

        # @param request: Request instance for CreateCloudNativeAPIGatewayConsumerGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayConsumerGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayConsumerGroupResponse`
        def CreateCloudNativeAPIGatewayConsumerGroup(request)
          body = send_request('CreateCloudNativeAPIGatewayConsumerGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayConsumerGroupResponse.new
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

        # 创建 LLM 模型 API。AUTO 智能路由可通过 ModelServiceRoute.AutoRouteConfig.CompressionEnabled 开启智能压缩，要求 Chat 场景、网关不低于 3.9.9 且具备上下文压缩能力。CompressionStatus、CompressionError 为只读查询字段，提交时忽略。敏感信息路由可通过 SensitiveWordRoute.PolicyIds 引用已启用且覆盖该模型 API 的内容安全策略。

        # @param request: Request instance for CreateCloudNativeAPIGatewayLLMModelAPI.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayLLMModelAPIRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayLLMModelAPIResponse`
        def CreateCloudNativeAPIGatewayLLMModelAPI(request)
          body = send_request('CreateCloudNativeAPIGatewayLLMModelAPI', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayLLMModelAPIResponse.new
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

        # 创建模型 API 和模型服务的关联关系

        # @param request: Request instance for CreateCloudNativeAPIGatewayLLMModelAPIBindModelService.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayLLMModelAPIBindModelServiceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayLLMModelAPIBindModelServiceResponse`
        def CreateCloudNativeAPIGatewayLLMModelAPIBindModelService(request)
          body = send_request('CreateCloudNativeAPIGatewayLLMModelAPIBindModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayLLMModelAPIBindModelServiceResponse.new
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

        # 创建AI网关模型单价配置

        # @param request: Request instance for CreateCloudNativeAPIGatewayLLMModelPrice.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayLLMModelPriceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayLLMModelPriceResponse`
        def CreateCloudNativeAPIGatewayLLMModelPrice(request)
          body = send_request('CreateCloudNativeAPIGatewayLLMModelPrice', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayLLMModelPriceResponse.new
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

        # 创建指定网关实例内的 LLM 模型服务。同一网关下 Name 唯一。可为明确请求 gzip 的供应商选择是否关闭上游压缩协商。

        # @param request: Request instance for CreateCloudNativeAPIGatewayLLMModelService.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayLLMModelServiceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayLLMModelServiceResponse`
        def CreateCloudNativeAPIGatewayLLMModelService(request)
          body = send_request('CreateCloudNativeAPIGatewayLLMModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayLLMModelServiceResponse.new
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

        # 上传插件前置操作，获取COS相关信息

        # @param request: Request instance for CreateCloudNativeAPIGatewayMCPRoute.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayMCPRouteRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayMCPRouteResponse`
        def CreateCloudNativeAPIGatewayMCPRoute(request)
          body = send_request('CreateCloudNativeAPIGatewayMCPRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayMCPRouteResponse.new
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

        # 创建AI网关MCP Server

        # @param request: Request instance for CreateCloudNativeAPIGatewayMCPServer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayMCPServerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayMCPServerResponse`
        def CreateCloudNativeAPIGatewayMCPServer(request)
          body = send_request('CreateCloudNativeAPIGatewayMCPServer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayMCPServerResponse.new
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

        # 创建AI网关MCP Tool

        # @param request: Request instance for CreateCloudNativeAPIGatewayMCPTool.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayMCPToolRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayMCPToolResponse`
        def CreateCloudNativeAPIGatewayMCPTool(request)
          body = send_request('CreateCloudNativeAPIGatewayMCPTool', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayMCPToolResponse.new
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

        # 创建MCP Tool分组

        # @param request: Request instance for CreateCloudNativeAPIGatewayMCPToolGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayMCPToolGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewayMCPToolGroupResponse`
        def CreateCloudNativeAPIGatewayMCPToolGroup(request)
          body = send_request('CreateCloudNativeAPIGatewayMCPToolGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewayMCPToolGroupResponse.new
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

        # 创建消费者密钥。
        # 【消费者批量自动分配 API Key｜修改：内部并发/配额逻辑，字段不变】消费者密钥单条创建在事务中使用与批量预留相同的实例写锁，配额检查使用当前锁定读，避免单条与批量并发绕过配额。仍是单条创建；原 GenerateType、请求字段、既有配额错误语义及 Result.Success/ID 不变，不增加 ConsumerIds/ClientToken。
        # 【消费者 API Key 有效期 v1.0.7】私有消费者 ApiKey 新增可选 Validity。网关版本 >=3.9.9 省略时默认 90 个自然日、Asia/Shanghai；显式 Permanent 表示永久，旧版本省略保持永久、显式传入拒绝。System 新 Key 初始化一次性明文展示机会；Custom/KMS 不授予展示机会。有限期 KMS 依赖服务端同步能力。

        # @param request: Request instance for CreateCloudNativeAPIGatewaySecretKey.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewaySecretKeyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateCloudNativeAPIGatewaySecretKeyResponse`
        def CreateCloudNativeAPIGatewaySecretKey(request)
          body = send_request('CreateCloudNativeAPIGatewaySecretKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCloudNativeAPIGatewaySecretKeyResponse.new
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

        # 创建或编辑云原生网关访问控制

        # @param request: Request instance for CreateOrModifyCloudNativeAPIGatewayIPRestriction.
        # @type request: :class:`Tencentcloud::cngw::V20230418::CreateOrModifyCloudNativeAPIGatewayIPRestrictionRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::CreateOrModifyCloudNativeAPIGatewayIPRestrictionResponse`
        def CreateOrModifyCloudNativeAPIGatewayIPRestriction(request)
          body = send_request('CreateOrModifyCloudNativeAPIGatewayIPRestriction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateOrModifyCloudNativeAPIGatewayIPRestrictionResponse.new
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

        # 先清理该策略的 Route 插件投影，再删除策略和绑定。清理失败返回 Result.Success=false，保留策略供排障后重试；不删除绑定的模型、MCP、Agent 或审核引擎服务。网关需满足最低版本 3.9.6，且已安装、启用并加载 cngw-ai-custom-guardrail。创建、修改、删除要求网关处于稳定 Running 状态，升级/回滚/撤销升级期间不能修改策略。

        # 本产品为 cngw，版本为 2023-04-18。公共参数及签名按云 API 规范配置；在 API Explorer 选择目标环境，示例正文仅为业务参数，中文诊断示例以公共参数 Language=zh-CN 为前提。响应业务字段统一位于 Response.Result，Response.RequestId 为云 API 请求 ID；HTTP 成功不代表 Result.Success=true。示例 ID、域名和鉴权值均为占位内容，须替换为实际值。

        # @param request: Request instance for DeleteAIGWCustomGuardrailPolicy.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteAIGWCustomGuardrailPolicyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteAIGWCustomGuardrailPolicyResponse`
        def DeleteAIGWCustomGuardrailPolicy(request)
          body = send_request('DeleteAIGWCustomGuardrailPolicy', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAIGWCustomGuardrailPolicyResponse.new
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

        # 删除指定网关实例下的自定义模型。

        # @param request: Request instance for DeleteAIGWLLMCustomModel.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteAIGWLLMCustomModelRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteAIGWLLMCustomModelResponse`
        def DeleteAIGWLLMCustomModel(request)
          body = send_request('DeleteAIGWLLMCustomModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAIGWLLMCustomModelResponse.new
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

        # 删除AI网关模型访问组。

        # @param request: Request instance for DeleteAIGWMAG.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteAIGWMAGRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteAIGWMAGResponse`
        def DeleteAIGWMAG(request)
          body = send_request('DeleteAIGWMAG', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAIGWMAGResponse.new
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

        # 删除云原生API网关实例

        # @param request: Request instance for DeleteCloudNativeAPIGateway.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayResponse`
        def DeleteCloudNativeAPIGateway(request)
          body = send_request('DeleteCloudNativeAPIGateway', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayResponse.new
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

        # 删除AI网关配额

        # 按规则 Id 删除 Consumer 或 ConsumerGroup 配额；组织失效后仍可删除其规则。成功无业务 Result 字段。

        # @param request: Request instance for DeleteCloudNativeAPIGatewayAIQuota.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayAIQuotaRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayAIQuotaResponse`
        def DeleteCloudNativeAPIGatewayAIQuota(request)
          body = send_request('DeleteCloudNativeAPIGatewayAIQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayAIQuotaResponse.new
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

        # 删除云原生网关AI服务来源

        # @param request: Request instance for DeleteCloudNativeAPIGatewayAIServiceSource.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayAIServiceSourceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayAIServiceSourceResponse`
        def DeleteCloudNativeAPIGatewayAIServiceSource(request)
          body = send_request('DeleteCloudNativeAPIGatewayAIServiceSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayAIServiceSourceResponse.new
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

        # 删除云原生网关证书

        # @param request: Request instance for DeleteCloudNativeAPIGatewayCertificate.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayCertificateRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayCertificateResponse`
        def DeleteCloudNativeAPIGatewayCertificate(request)
          body = send_request('DeleteCloudNativeAPIGatewayCertificate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayCertificateResponse.new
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

        # 删除AI 网关消费者（被绑定到消费者组/密钥时需先解绑）。

        # @param request: Request instance for DeleteCloudNativeAPIGatewayConsumer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayConsumerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayConsumerResponse`
        def DeleteCloudNativeAPIGatewayConsumer(request)
          body = send_request('DeleteCloudNativeAPIGatewayConsumer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayConsumerResponse.new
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

        # 删除AI网关消费者组

        # 同步组仅在 soft_deleted 状态且全部依赖已清理后允许手动硬删除；ConsumerGroupId 使用组织 UUID。存在配额规则时须先删除规则，单纯停用不能解除依赖。硬删除时重新校验，依赖变化可能导致删除失败。

        # @param request: Request instance for DeleteCloudNativeAPIGatewayConsumerGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayConsumerGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayConsumerGroupResponse`
        def DeleteCloudNativeAPIGatewayConsumerGroup(request)
          body = send_request('DeleteCloudNativeAPIGatewayConsumerGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayConsumerGroupResponse.new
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

        # 删除云原生网关访问控制

        # @param request: Request instance for DeleteCloudNativeAPIGatewayIPRestriction.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayIPRestrictionRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayIPRestrictionResponse`
        def DeleteCloudNativeAPIGatewayIPRestriction(request)
          body = send_request('DeleteCloudNativeAPIGatewayIPRestriction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayIPRestrictionResponse.new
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

        # 删除模型API 缓存策略

        # @param request: Request instance for DeleteCloudNativeAPIGatewayLLMCache.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMCacheRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMCacheResponse`
        def DeleteCloudNativeAPIGatewayLLMCache(request)
          body = send_request('DeleteCloudNativeAPIGatewayLLMCache', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayLLMCacheResponse.new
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

        # 删除 LLM 模型 API。

        # @param request: Request instance for DeleteCloudNativeAPIGatewayLLMModelAPI.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMModelAPIRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMModelAPIResponse`
        def DeleteCloudNativeAPIGatewayLLMModelAPI(request)
          body = send_request('DeleteCloudNativeAPIGatewayLLMModelAPI', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayLLMModelAPIResponse.new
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

        # 删除模型 API 和模型服务的关联关系

        # @param request: Request instance for DeleteCloudNativeAPIGatewayLLMModelAPIBindModelService.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMModelAPIBindModelServiceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMModelAPIBindModelServiceResponse`
        def DeleteCloudNativeAPIGatewayLLMModelAPIBindModelService(request)
          body = send_request('DeleteCloudNativeAPIGatewayLLMModelAPIBindModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayLLMModelAPIBindModelServiceResponse.new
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

        # 删除AI网关LLM模型单价配置

        # @param request: Request instance for DeleteCloudNativeAPIGatewayLLMModelPrice.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMModelPriceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMModelPriceResponse`
        def DeleteCloudNativeAPIGatewayLLMModelPrice(request)
          body = send_request('DeleteCloudNativeAPIGatewayLLMModelPrice', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayLLMModelPriceResponse.new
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

        # 删除 LLM 模型服务（被模型 API 绑定时需先解绑）。

        # @param request: Request instance for DeleteCloudNativeAPIGatewayLLMModelService.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMModelServiceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayLLMModelServiceResponse`
        def DeleteCloudNativeAPIGatewayLLMModelService(request)
          body = send_request('DeleteCloudNativeAPIGatewayLLMModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayLLMModelServiceResponse.new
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

        # 上传插件前置操作，获取COS相关信息

        # @param request: Request instance for DeleteCloudNativeAPIGatewayMCPRoute.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPRouteRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPRouteResponse`
        def DeleteCloudNativeAPIGatewayMCPRoute(request)
          body = send_request('DeleteCloudNativeAPIGatewayMCPRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayMCPRouteResponse.new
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

        # 删除AI网关MCP服务

        # @param request: Request instance for DeleteCloudNativeAPIGatewayMCPServer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPServerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPServerResponse`
        def DeleteCloudNativeAPIGatewayMCPServer(request)
          body = send_request('DeleteCloudNativeAPIGatewayMCPServer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayMCPServerResponse.new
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

        # 删除AI网关MCP Tool

        # @param request: Request instance for DeleteCloudNativeAPIGatewayMCPTool.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPToolRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPToolResponse`
        def DeleteCloudNativeAPIGatewayMCPTool(request)
          body = send_request('DeleteCloudNativeAPIGatewayMCPTool', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayMCPToolResponse.new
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

        # 删除MCP Tool 分组

        # @param request: Request instance for DeleteCloudNativeAPIGatewayMCPToolGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPToolGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPToolGroupResponse`
        def DeleteCloudNativeAPIGatewayMCPToolGroup(request)
          body = send_request('DeleteCloudNativeAPIGatewayMCPToolGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayMCPToolGroupResponse.new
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

        # 修改云原生智能网关MCP Tool

        # @param request: Request instance for DeleteCloudNativeAPIGatewayMCPToolVersion.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPToolVersionRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewayMCPToolVersionResponse`
        def DeleteCloudNativeAPIGatewayMCPToolVersion(request)
          body = send_request('DeleteCloudNativeAPIGatewayMCPToolVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewayMCPToolVersionResponse.new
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

        # 删除消费者密钥（被绑定时需先解绑）。
        # 【消费者批量自动分配 API Key｜修改：新增未完成批次保护，字段不变】目标密钥属于批次且对应项处于 Pending/Running/Reconciling 时，删除返回 OperationDenied.BatchKeyPending。完成后仍执行原绑定/依赖删除检查；原 GatewayId/SecretKeyId 不变，成功不新增业务 Result。删除已生成密钥不改写批次历史成功，
        # 【消费者 API Key 有效期 v1.0.7】删除私有消费者 ApiKey 后取消尚未发布的临期提醒；不重置一次性明文展示状态。批次历史成功不改写；批次查询仅脱敏，IncludeSecretValues=true 已停用。

        # @param request: Request instance for DeleteCloudNativeAPIGatewaySecretKey.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewaySecretKeyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DeleteCloudNativeAPIGatewaySecretKeyResponse`
        def DeleteCloudNativeAPIGatewaySecretKey(request)
          body = send_request('DeleteCloudNativeAPIGatewaySecretKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCloudNativeAPIGatewaySecretKeyResponse.new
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

        # 查询创建或修改消费者组配额时的配置参考。按同配额类型和同周期返回 AllocatedQuota 及可选 SuggestedQuotaLimit，不读取实际用量、不预占额度、不阻止保存。无有效配额祖先时省略 SuggestedQuotaLimit，表示无上级限额约束。要求网关不低于 3.9.8、目标组 active 且非系统未分组节点。

        # @param request: Request instance for DescribeAIGWConsumerGroupAIQuotaAllocation.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWConsumerGroupAIQuotaAllocationRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWConsumerGroupAIQuotaAllocationResponse`
        def DescribeAIGWConsumerGroupAIQuotaAllocation(request)
          body = send_request('DescribeAIGWConsumerGroupAIQuotaAllocation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWConsumerGroupAIQuotaAllocationResponse.new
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

        # 按当前组与祖先或下级组与直属成员的关系查询实际配额规则、用量和告警。返回启用及停用规则，不为无规则资源补零，不返回 DefaultPolicy。先筛选再分页，告警统计覆盖完整关系范围。自定义和同步组织均按全部父边及全部成员归属确定范围，不按 IsPrimary 筛选，重复资源去重。网关版本不低于 3.9.8，失效组可读取规则。

        # @param request: Request instance for DescribeAIGWConsumerGroupAIQuotaList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWConsumerGroupAIQuotaListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWConsumerGroupAIQuotaListResponse`
        def DescribeAIGWConsumerGroupAIQuotaList(request)
          body = send_request('DescribeAIGWConsumerGroupAIQuotaList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWConsumerGroupAIQuotaListResponse.new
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

        # 按一种业务资源类型分页查询绑定候选及 Route 占用情况。编辑策略时传 PolicyId 排除自身占用，选择时同时检查 Supported 和 Occupied。当前屏蔽的 Dify/Custom Agent、Legacy SSE MCP 不进入可绑定列表。创建策略时使用 ResourceId，不使用 RouteIds。

        # 本产品为 cngw，版本为 2023-04-18。公共参数及签名按云 API 规范配置；在 API Explorer 选择目标环境，示例正文仅为业务参数，中文诊断示例以公共参数 Language=zh-CN 为前提。响应业务字段统一位于 Response.Result，Response.RequestId 为云 API 请求 ID；HTTP 成功不代表 Result.Success=true。示例 ID、域名和鉴权值均为占位内容，须替换为实际值。

        # @param request: Request instance for DescribeAIGWCustomGuardrailBindableResources.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailBindableResourcesRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailBindableResourcesResponse`
        def DescribeAIGWCustomGuardrailBindableResources(request)
          body = send_request('DescribeAIGWCustomGuardrailBindableResources', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWCustomGuardrailBindableResourcesResponse.new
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

        # 查询当前控制面支持的协议分类、业务资源类型、审核方向及限制。会校验网关版本和插件可用性。Limits 是能力说明，不等于创建/修改策略可配置的字段，也不是逐个数据面实例的实时状态。

        # 本产品为 cngw，版本为 2023-04-18。公共参数及签名按云 API 规范配置；在 API Explorer 选择目标环境，示例正文仅为业务参数，中文诊断示例以公共参数 Language=zh-CN 为前提。响应业务字段统一位于 Response.Result，Response.RequestId 为云 API 请求 ID；HTTP 成功不代表 Result.Success=true。示例 ID、域名和鉴权值均为占位内容，须替换为实际值。

        # @param request: Request instance for DescribeAIGWCustomGuardrailCapabilities.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailCapabilitiesRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailCapabilitiesResponse`
        def DescribeAIGWCustomGuardrailCapabilities(request)
          body = send_request('DescribeAIGWCustomGuardrailCapabilities', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWCustomGuardrailCapabilitiesResponse.new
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

        # 从网关 RuntimeEventLog 对应 CLS 主题分页查询审核记录，调用前需开启日志投递。按时间倒序返回，查询时间入参为 Unix 秒，记录 Timestamp 为 Unix 毫秒；同一流式业务请求可有多次审核记录。当前查询无导出接口的 1000 条截断限制，使用 Offset/Limit 翻页。

        # 本产品为 cngw，版本为 2023-04-18。公共参数及签名按云 API 规范配置；在 API Explorer 选择目标环境，示例正文仅为业务参数，中文诊断示例以公共参数 Language=zh-CN 为前提。响应业务字段统一位于 Response.Result，Response.RequestId 为云 API 请求 ID；HTTP 成功不代表 Result.Success=true。示例 ID、域名和鉴权值均为占位内容，须替换为实际值。

        # @param request: Request instance for DescribeAIGWCustomGuardrailHits.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailHitsRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailHitsResponse`
        def DescribeAIGWCustomGuardrailHits(request)
          body = send_request('DescribeAIGWCustomGuardrailHits', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWCustomGuardrailHitsResponse.new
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

        # 查询已有策略、脱敏鉴权配置、资源绑定与配置同步状态。Result 本身就是策略对象，不是 Result.Policy。密钥不返回明文，编辑时省略 ApiKey 即可保留。

        # 本产品为 cngw，版本为 2023-04-18。公共参数及签名按云 API 规范配置；在 API Explorer 选择目标环境，示例正文仅为业务参数，中文诊断示例以公共参数 Language=zh-CN 为前提。响应业务字段统一位于 Response.Result，Response.RequestId 为云 API 请求 ID；HTTP 成功不代表 Result.Success=true。示例 ID、域名和鉴权值均为占位内容，须替换为实际值。

        # @param request: Request instance for DescribeAIGWCustomGuardrailPolicy.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailPolicyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailPolicyResponse`
        def DescribeAIGWCustomGuardrailPolicy(request)
          body = send_request('DescribeAIGWCustomGuardrailPolicy', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWCustomGuardrailPolicyResponse.new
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

        # 按网关分页查询策略；Limit 必填，范围 1～100，Offset 默认 0。支持名称/描述搜索及配置过滤；同项多值 OR，不同过滤项 AND。Result.DataList 为策略数组。

        # 本产品为 cngw，版本为 2023-04-18。公共参数及签名按云 API 规范配置；在 API Explorer 选择目标环境，示例正文仅为业务参数，中文诊断示例以公共参数 Language=zh-CN 为前提。响应业务字段统一位于 Response.Result，Response.RequestId 为云 API 请求 ID；HTTP 成功不代表 Result.Success=true。示例 ID、域名和鉴权值均为占位内容，须替换为实际值。

        # @param request: Request instance for DescribeAIGWCustomGuardrailPolicyList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailPolicyListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWCustomGuardrailPolicyListResponse`
        def DescribeAIGWCustomGuardrailPolicyList(request)
          body = send_request('DescribeAIGWCustomGuardrailPolicyList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWCustomGuardrailPolicyListResponse.new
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

        # 查询指定模型 API 的 IP 黑白名单配置。已配置时返回启用状态、名单类型和地址列表。

        # 在支持空名单回包的管控版本中，未配置 IP 黑白名单或网关不支持该能力时，返回 Enable=false、AddressList=[]，并省略 RestrictionType。

        # @param request: Request instance for DescribeAIGWLLMModelAPIIPRestriction.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWLLMModelAPIIPRestrictionRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWLLMModelAPIIPRestrictionResponse`
        def DescribeAIGWLLMModelAPIIPRestriction(request)
          body = send_request('DescribeAIGWLLMModelAPIIPRestriction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWLLMModelAPIIPRestrictionResponse.new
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

        # 查询已启用且当前引擎兼容的多模态模型计费目录，用于选择模型、计价单位及固定计费项。

        # @param request: Request instance for DescribeAIGWLLMModelBillingCatalogs.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWLLMModelBillingCatalogsRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWLLMModelBillingCatalogsResponse`
        def DescribeAIGWLLMModelBillingCatalogs(request)
          body = send_request('DescribeAIGWLLMModelBillingCatalogs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWLLMModelBillingCatalogsResponse.new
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

        # 查询模型访问组详情。

        # @param request: Request instance for DescribeAIGWMAG.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWMAGRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWMAGResponse`
        def DescribeAIGWMAG(request)
          body = send_request('DescribeAIGWMAG', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWMAGResponse.new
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

        # 查询模型访问组列表。

        # @param request: Request instance for DescribeAIGWMAGList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWMAGListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeAIGWMAGListResponse`
        def DescribeAIGWMAGList(request)
          body = send_request('DescribeAIGWMAGList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIGWMAGListResponse.new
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

        # 查询云原生网关服务和路由列表

        # @param request: Request instance for DescribeCNGWServicesWithRoutes.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCNGWServicesWithRoutesRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCNGWServicesWithRoutesResponse`
        def DescribeCNGWServicesWithRoutes(request)
          body = send_request('DescribeCNGWServicesWithRoutes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCNGWServicesWithRoutesResponse.new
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

        # 获取云原生API网关实例信息

        # @param request: Request instance for DescribeCloudNativeAPIGateway.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayResponse`
        def DescribeCloudNativeAPIGateway(request)
          body = send_request('DescribeCloudNativeAPIGateway', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayResponse.new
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

        # 查询AI网关配额

        # 支持 ConsumerGroup 配额，返回 ConsumerGroupPath、ConsumerGroupActive 及实际用量；失效组的规则仍可查询。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayAIQuota.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayAIQuotaRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayAIQuotaResponse`
        def DescribeCloudNativeAPIGatewayAIQuota(request)
          body = send_request('DescribeCloudNativeAPIGatewayAIQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayAIQuotaResponse.new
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

        # 查询AI配额配置列表

        # 支持按 ConsumerGroup 查询组自身配额，默认仍只查询 Consumer；返回组路径、有效状态及实际用量。上下级关联配额请使用 DescribeAIGWConsumerGroupAIQuotaList。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayAIQuotaList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayAIQuotaListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayAIQuotaListResponse`
        def DescribeCloudNativeAPIGatewayAIQuotaList(request)
          body = send_request('DescribeCloudNativeAPIGatewayAIQuotaList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayAIQuotaListResponse.new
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

        # 查询云原生网关AI服务来源

        # @param request: Request instance for DescribeCloudNativeAPIGatewayAIServiceSourceList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayAIServiceSourceListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayAIServiceSourceListResponse`
        def DescribeCloudNativeAPIGatewayAIServiceSourceList(request)
          body = send_request('DescribeCloudNativeAPIGatewayAIServiceSourceList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayAIServiceSourceListResponse.new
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

        # 查询云原生网关单个证书详情

        # @param request: Request instance for DescribeCloudNativeAPIGatewayCertificateDetails.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayCertificateDetailsRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayCertificateDetailsResponse`
        def DescribeCloudNativeAPIGatewayCertificateDetails(request)
          body = send_request('DescribeCloudNativeAPIGatewayCertificateDetails', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayCertificateDetailsResponse.new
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

        # 查询云原生网关证书列表

        # @param request: Request instance for DescribeCloudNativeAPIGatewayCertificates.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayCertificatesRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayCertificatesResponse`
        def DescribeCloudNativeAPIGatewayCertificates(request)
          body = send_request('DescribeCloudNativeAPIGatewayCertificates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayCertificatesResponse.new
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

        # 查询云原生消费者详情

        # 组织架构扩展：保留原消费者详情与完整字段，ConsumerGroups 补齐对应组织成员关系；同步成员保持目录归属隔离。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayConsumer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayConsumerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayConsumerResponse`
        def DescribeCloudNativeAPIGatewayConsumer(request)
          body = send_request('DescribeCloudNativeAPIGatewayConsumer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayConsumerResponse.new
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

        # 查询消费者组详情。

        # 组织架构扩展：ConsumerGroupId 同时支持原 cg-* 和组织部门 UUID；保留状态、数量、时间和描述逻辑。原普通组状态为 Enable/Disable，目录部门状态为 active/disabled/soft_deleted。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayConsumerGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayConsumerGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayConsumerGroupResponse`
        def DescribeCloudNativeAPIGatewayConsumerGroup(request)
          body = send_request('DescribeCloudNativeAPIGatewayConsumerGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayConsumerGroupResponse.new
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

        # 查询消费者组平铺列表。普通查询在 GatewayVersion≥3.9.8 的 AI 网关中合并存量组、自定义部门和已配置同步源的部门（含暂停源）；其他网关保留原查询。默认排除系统根、未归属、软删除及旧组的重复投影，Status=soft_deleted 可显式查询暂留部门。UseToBind=true 或指定 ResourceId 时仍只查询原授权消费者组。统一分页顺序：存量组原 id 倒序、自定义部门、按 SourceId 字典序的同步部门；各来源内按 Name、ExternalId、ID 升序。组织变化导致本次查询无法一致读取时返回 OperationDenied（OrganizationSnapshotChanged），应重试本次请求。不新增 Revision 或跨请求快照保证。新行为需配套发布管控及 Kong common 插件。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayConsumerGroupList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayConsumerGroupListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayConsumerGroupListResponse`
        def DescribeCloudNativeAPIGatewayConsumerGroupList(request)
          body = send_request('DescribeCloudNativeAPIGatewayConsumerGroupList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayConsumerGroupListResponse.new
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

        # 查询消费者列表。

        # 组织架构扩展：支持 SyncSourceId、WithoutSyncSource、Origin、Status；Origin 使用 manual/sync，Status 使用 active/disabled/soft_deleted。保留原筛选、分页、返回模型及字段。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayConsumerList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayConsumerListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayConsumerListResponse`
        def DescribeCloudNativeAPIGatewayConsumerList(request)
          body = send_request('DescribeCloudNativeAPIGatewayConsumerList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayConsumerListResponse.new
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

        # 查询云原生网关访问控制

        # @param request: Request instance for DescribeCloudNativeAPIGatewayIPRestriction.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayIPRestrictionRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayIPRestrictionResponse`
        def DescribeCloudNativeAPIGatewayIPRestriction(request)
          body = send_request('DescribeCloudNativeAPIGatewayIPRestriction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayIPRestrictionResponse.new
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

        # 查询 模型API 缓存策略

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMCache.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMCacheRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMCacheResponse`
        def DescribeCloudNativeAPIGatewayLLMCache(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMCache', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMCacheResponse.new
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

        # 分页查询模型API缓存策略列表

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMCacheList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMCacheListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMCacheListResponse`
        def DescribeCloudNativeAPIGatewayLLMCacheList(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMCacheList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMCacheListResponse.new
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

        # 查询模型API缓存策略配置汇总信息

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMCacheOverview.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMCacheOverviewRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMCacheOverviewResponse`
        def DescribeCloudNativeAPIGatewayLLMCacheOverview(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMCacheOverview', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMCacheOverviewResponse.new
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

        # 查询单个 LLM 模型 API 详情。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMModelAPI.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelAPIRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelAPIResponse`
        def DescribeCloudNativeAPIGatewayLLMModelAPI(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMModelAPI', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMModelAPIResponse.new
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

        # 查询指定网关实例下的所有 LLM 模型 API 列表。支持按名称关键词模糊搜索、按过滤器筛选，以及分页查询。用于绑定场景时，可通过 ConsumerGroupId 和 UseToBind 参数筛选可绑定的模型 API。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMModelAPIs.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelAPIsRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelAPIsResponse`
        def DescribeCloudNativeAPIGatewayLLMModelAPIs(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMModelAPIs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMModelAPIsResponse.new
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

        # 查询 AI 网关LLM模型单价列表

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMModelPriceList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelPriceListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelPriceListResponse`
        def DescribeCloudNativeAPIGatewayLLMModelPriceList(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMModelPriceList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMModelPriceListResponse.new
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

        # 查询单个 LLM 模型服务详情。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMModelService.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelServiceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelServiceResponse`
        def DescribeCloudNativeAPIGatewayLLMModelService(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMModelServiceResponse.new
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

        # 查询 LLM 模型服务列表。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMModelServices.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelServicesRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMModelServicesResponse`
        def DescribeCloudNativeAPIGatewayLLMModelServices(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMModelServices', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMModelServicesResponse.new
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

        # 查询指定模型 API 或模型服务的有序参数改写规则。

        # 资源上仍是旧结构时，本次响应转换成有序规则返回，不会改写已保存的配置。未配置或配置不可读时不返回 Result。Schema 为 v2。Legacy 为 true 表示该配置或动作来自旧结构。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMParamRewritesV2.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMParamRewritesV2Request`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMParamRewritesV2Response`
        def DescribeCloudNativeAPIGatewayLLMParamRewritesV2(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMParamRewritesV2', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMParamRewritesV2Response.new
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

        # 查询 AI 网关 Token 用量列表。网关版本不低于 3.9.8 且 Dimension=ConsumerGroup 时，未指定节点筛选则列出 Kong CP 当前目录的全部真实节点，包含同步、自定义、禁用及保留中的软删节点，排除合成展示节点。按当前名称、节点 UUID 升序，先分页节点再查询历史指标；无调用节点仍返回，Token 与请求数补零。节点指标包含历史下属，同一请求可计入多个组行，不能逐行相加作为网关总量。 网关版本不低于 3.9.8 时，所有支持维度的消费者组筛选统一为 ConsumerGroupId / ConsumerGroupName，均按历史归属查询；旧 OrganizationNodeId / OrganizationNodeName 筛选不再接受。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMTokenUsageList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMTokenUsageListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMTokenUsageListResponse`
        def DescribeCloudNativeAPIGatewayLLMTokenUsageList(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMTokenUsageList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMTokenUsageListResponse.new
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

        # 查询 AI 网关 Token 用量汇总。网关版本不低于 3.9.8 且 Dimension=ConsumerGroup 时，按历史归属对日志并集去重统计；无节点筛选则查询全部成功归属且祖先集合非空的日志，不依赖当前组织目录候选。返回一份汇总，TopConsumers 为空数组。 网关版本不低于 3.9.8 时，所有支持维度的消费者组筛选统一为 ConsumerGroupId / ConsumerGroupName，均按历史归属查询；旧 OrganizationNodeId / OrganizationNodeName 筛选不再接受。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayLLMTokenUsageStatistics.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMTokenUsageStatisticsRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayLLMTokenUsageStatisticsResponse`
        def DescribeCloudNativeAPIGatewayLLMTokenUsageStatistics(request)
          body = send_request('DescribeCloudNativeAPIGatewayLLMTokenUsageStatistics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayLLMTokenUsageStatisticsResponse.new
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

        # 上传插件前置操作，获取COS相关信息

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPRouteList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPRouteListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPRouteListResponse`
        def DescribeCloudNativeAPIGatewayMCPRouteList(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPRouteList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPRouteListResponse.new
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

        # 查询AI 网关MCP服务信息

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPServer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPServerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPServerResponse`
        def DescribeCloudNativeAPIGatewayMCPServer(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPServer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPServerResponse.new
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

        # 查看 MCP Server ACL

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPServerACL.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPServerACLRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPServerACLResponse`
        def DescribeCloudNativeAPIGatewayMCPServerACL(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPServerACL', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPServerACLResponse.new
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

        # 查询 MCP Server 的认证配置

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPServerAuth.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPServerAuthRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPServerAuthResponse`
        def DescribeCloudNativeAPIGatewayMCPServerAuth(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPServerAuth', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPServerAuthResponse.new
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

        # AI网关查询MCP服务列表

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPServerList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPServerListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPServerListResponse`
        def DescribeCloudNativeAPIGatewayMCPServerList(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPServerList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPServerListResponse.new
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

        # 查看AI网关MCP Tool

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPTool.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolResponse`
        def DescribeCloudNativeAPIGatewayMCPTool(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPTool', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPToolResponse.new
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

        # 查询云原生网关 MCP Server 下所有 Tool 的 ACL 状态一览（含 Server ACLType 回显）。

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPToolACLList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolACLListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolACLListResponse`
        def DescribeCloudNativeAPIGatewayMCPToolACLList(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPToolACLList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPToolACLListResponse.new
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

        # 查询MCP Tool分组的详情

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPToolGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolGroupResponse`
        def DescribeCloudNativeAPIGatewayMCPToolGroup(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPToolGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPToolGroupResponse.new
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

        # 查询MCP Tool分组内 Tool 列表（分页）

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPToolGroupToolList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolGroupToolListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolGroupToolListResponse`
        def DescribeCloudNativeAPIGatewayMCPToolGroupToolList(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPToolGroupToolList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPToolGroupToolListResponse.new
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

        # 查询批量导入MCP Tools的任务进度

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPToolImportTask.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolImportTaskRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolImportTaskResponse`
        def DescribeCloudNativeAPIGatewayMCPToolImportTask(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPToolImportTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPToolImportTaskResponse.new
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

        # 查询 AI 网关MCP Tool 列表

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPToolList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolListResponse`
        def DescribeCloudNativeAPIGatewayMCPToolList(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPToolList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPToolListResponse.new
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

        # 修改云原生智能网关MCP Tool

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPToolVersion.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolVersionRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolVersionResponse`
        def DescribeCloudNativeAPIGatewayMCPToolVersion(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPToolVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPToolVersionResponse.new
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

        # 修改云原生智能网关MCP Tool

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPToolVersionList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolVersionListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolVersionListResponse`
        def DescribeCloudNativeAPIGatewayMCPToolVersionList(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPToolVersionList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPToolVersionListResponse.new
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

        # 从OpenAPI文件中解析出可导入的MCP tools

        # @param request: Request instance for DescribeCloudNativeAPIGatewayMCPToolsFromFile.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolsFromFileRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewayMCPToolsFromFileResponse`
        def DescribeCloudNativeAPIGatewayMCPToolsFromFile(request)
          body = send_request('DescribeCloudNativeAPIGatewayMCPToolsFromFile', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewayMCPToolsFromFileResponse.new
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

        # 查询密钥详情（SecretValue 字段会被掩码）。
        # 普通版批量新建密钥的生成来源扩展：新页面按需 IncludeCreationInfo=true，省略/false 保持原响应字段。原 GenerateType 不新增 Batch；批量记录仍为 System。
        # 【消费者批量自动分配 API Key｜修改：可选参数及可选出参】增加可选 IncludeCreationInfo（默认 false）。仅 true 且 ResourceType=Consumer 时在原 Result 增加 CredentialGenerateType、CreationSource、BatchId 三个非必返字段；省略/false 保持旧响应。原字段、SecretValue 脱敏和单条详情结构不变。
        # 【消费者 API Key 有效期 v1.0.7】消费者私有 ApiKey 返回 ExpireTime、ExpireDate、ExpireTimeZone、ReminderDays、ExpireVersion、ExpirationStatus、ExpirationSyncStatus、DisableReason、RecoveryTime，以及 CanRevealSecretValue。ExpireTime 为 UTC RFC3339 最后有效秒；原 Status 仍为 Enable/Disable，过期由 ExpirationStatus 表示。非适用类型不启用有效期能力。CanRevealSecretValue 仅为提示，明文读取时原子复核。

        # @param request: Request instance for DescribeCloudNativeAPIGatewaySecretKey.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewaySecretKeyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewaySecretKeyResponse`
        def DescribeCloudNativeAPIGatewaySecretKey(request)
          body = send_request('DescribeCloudNativeAPIGatewaySecretKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewaySecretKeyResponse.new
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

        # 查询密钥列表。
        # 普通版批量新建密钥的生成来源扩展：新页面按需 IncludeCreationInfo=true，省略/false 保持原响应字段。原 GenerateType 不新增 Batch；批量记录仍为 System。
        # 【消费者批量自动分配 API Key｜修改：可选参数、可选出参及筛选】增加可选 IncludeCreationInfo（默认 false）。仅 true 且 ResourceType=Consumer 时在原 Result.SecretKeys[] 增加 CredentialGenerateType、CreationSource、BatchId 三个非必返字段；Result.TotalCount/SecretKeys 结构不变。Filters 新增 CredentialGenerateType、CreationSource，先过滤后计数分页，与是否返回来源字段独立；保留原 GenerateType 枚举和原分页上限。
        # 【消费者 API Key 有效期 v1.0.7】消费者私有 ApiKey 支持 ExpirationStatus=Permanent/Valid/ExpiringSoon/Expired 筛选；与其它筛选 AND，同字段多值 OR。Result.ExpiringSoonCount 统计可见、启用、未过期且 7 天内到期的 Key，应用其它筛选但忽略 ExpirationStatus 和分页；TotalCount 应用全部筛选。UseToBind=true 排除已过期 Key。新增详情同源的有效期及一次性展示提示字段。

        # @param request: Request instance for DescribeCloudNativeAPIGatewaySecretKeyList.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewaySecretKeyListRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewaySecretKeyListResponse`
        def DescribeCloudNativeAPIGatewaySecretKeyList(request)
          body = send_request('DescribeCloudNativeAPIGatewaySecretKeyList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewaySecretKeyListResponse.new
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

        # 查询密钥明文值（KMS 类型密钥不可获取）。
        # 【消费者 API Key 有效期 v1.0.7】消费者 ApiKey 明文仅一次性读取：本期新建的私有 System/AutoWithConsumer（含批量 System）可由有权用户原子消费一次；Custom、KMS、升级前存量、Public/SourceDeleted 副本或已展示的 Key 拒绝。解密失败不消费，响应丢失不恢复机会。响应仍为 Result:string，禁止持久化、日志记录及自动重试。其它类型沿用原契约。

        # @param request: Request instance for DescribeCloudNativeAPIGatewaySecretKeyValue.
        # @type request: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewaySecretKeyValueRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::DescribeCloudNativeAPIGatewaySecretKeyValueResponse`
        def DescribeCloudNativeAPIGatewaySecretKeyValue(request)
          body = send_request('DescribeCloudNativeAPIGatewaySecretKeyValue', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloudNativeAPIGatewaySecretKeyValueResponse.new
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

        # 从 RuntimeEventLog 对应 CLS 主题同步导出审核记录，需先开启投递。单次最多 1000 条，可选择 csv（默认）或 json；Result.Content 是 Base64 编码文件内容，不是下载链接。Truncated=true 时可能还有更多记录，请缩小时间范围分别导出。

        # 本产品为 cngw，版本为 2023-04-18。公共参数及签名按云 API 规范配置；在 API Explorer 选择目标环境，示例正文仅为业务参数，中文诊断示例以公共参数 Language=zh-CN 为前提。响应业务字段统一位于 Response.Result，Response.RequestId 为云 API 请求 ID；HTTP 成功不代表 Result.Success=true。示例 ID、域名和鉴权值均为占位内容，须替换为实际值。

        # @param request: Request instance for ExportAIGWCustomGuardrailHits.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ExportAIGWCustomGuardrailHitsRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ExportAIGWCustomGuardrailHitsResponse`
        def ExportAIGWCustomGuardrailHits(request)
          body = send_request('ExportAIGWCustomGuardrailHits', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExportAIGWCustomGuardrailHitsResponse.new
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

        # 修改自定义安全服务策略。支持按方向审核、外部鉴权、送审窗口与优先级。3.9.9 起每个资源每项能力合计最多绑定 50 条策略，PII 按日志和转发分别计数。相同资源与策略重复绑定不重复占用。超过上限返回 LimitExceeded.LimitExceeded。

        # @param request: Request instance for ModifyAIGWCustomGuardrailPolicy.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyAIGWCustomGuardrailPolicyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyAIGWCustomGuardrailPolicyResponse`
        def ModifyAIGWCustomGuardrailPolicy(request)
          body = send_request('ModifyAIGWCustomGuardrailPolicy', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAIGWCustomGuardrailPolicyResponse.new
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

        # 为指定模型 API 启用、更新或关闭 IP 黑白名单。启用时须提供名单类型和 IP 地址列表。每次请求整体覆盖原配置。

        # @param request: Request instance for ModifyAIGWLLMModelAPIIPRestriction.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyAIGWLLMModelAPIIPRestrictionRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyAIGWLLMModelAPIIPRestrictionResponse`
        def ModifyAIGWLLMModelAPIIPRestriction(request)
          body = send_request('ModifyAIGWLLMModelAPIIPRestriction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAIGWLLMModelAPIIPRestrictionResponse.new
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

        # 修改AI网关模型访问组。

        # @param request: Request instance for ModifyAIGWMAG.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyAIGWMAGRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyAIGWMAGResponse`
        def ModifyAIGWMAG(request)
          body = send_request('ModifyAIGWMAG', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAIGWMAGResponse.new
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

        # 修改云原生API网关实例基础信息

        # @param request: Request instance for ModifyCloudNativeAPIGateway.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayResponse`
        def ModifyCloudNativeAPIGateway(request)
          body = send_request('ModifyCloudNativeAPIGateway', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayResponse.new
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

        # 修改AI网关配额

        # 根据规则 Id 修改，不能更换资源绑定。除 GatewayId、Id 外均可选；仅停用时可清理失效组规则。ConsumerGroup 只支持 Reject，修改规则不强校验上下级分配预算。

        # @param request: Request instance for ModifyCloudNativeAPIGatewayAIQuota.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayAIQuotaRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayAIQuotaResponse`
        def ModifyCloudNativeAPIGatewayAIQuota(request)
          body = send_request('ModifyCloudNativeAPIGatewayAIQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayAIQuotaResponse.new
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

        # 修改云原生网关AI服务来源

        # @param request: Request instance for ModifyCloudNativeAPIGatewayAIServiceSource.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayAIServiceSourceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayAIServiceSourceResponse`
        def ModifyCloudNativeAPIGatewayAIServiceSource(request)
          body = send_request('ModifyCloudNativeAPIGatewayAIServiceSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayAIServiceSourceResponse.new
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

        # 本接口用于更新云原生API网关中的SSL/TLS证书。支持两种证书来源：
        # - SSL平台证书（ssl）：通过指定CertId更新，证书由SSL证书平台统一管理
        # - 自定义证书（native）：通过直接上传证书私钥（Key）和证书PEM内容（Crt）进行更新

        # 更新证书后，网关会自动加载新证书配置，已有路由的HTTPS配置不受影响。如需修改证书的绑定域名或名称，请使用UpdateCloudNativeAPIGatewayCertificateInfo接口。

        # @param request: Request instance for ModifyCloudNativeAPIGatewayCertificate.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayCertificateRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayCertificateResponse`
        def ModifyCloudNativeAPIGatewayCertificate(request)
          body = send_request('ModifyCloudNativeAPIGatewayCertificate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayCertificateResponse.new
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

        # 修改AI网关消费者

        # @param request: Request instance for ModifyCloudNativeAPIGatewayConsumer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayConsumerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayConsumerResponse`
        def ModifyCloudNativeAPIGatewayConsumer(request)
          body = send_request('ModifyCloudNativeAPIGatewayConsumer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayConsumerResponse.new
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

        # 修改消费者组。

        # @param request: Request instance for ModifyCloudNativeAPIGatewayConsumerGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayConsumerGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayConsumerGroupResponse`
        def ModifyCloudNativeAPIGatewayConsumerGroup(request)
          body = send_request('ModifyCloudNativeAPIGatewayConsumerGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayConsumerGroupResponse.new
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

        # 修改 LLM 模型 API。AUTO 智能路由可通过 ModelServiceRoute.AutoRouteConfig.CompressionEnabled 开启智能压缩，要求 Chat 场景、网关不低于 3.9.9 且具备上下文压缩能力。CompressionStatus、CompressionError 为只读查询字段，提交时忽略。敏感信息路由可通过 SensitiveWordRoute.PolicyIds 引用已启用且覆盖该模型 API 的内容安全策略。

        # @param request: Request instance for ModifyCloudNativeAPIGatewayLLMModelAPI.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayLLMModelAPIRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayLLMModelAPIResponse`
        def ModifyCloudNativeAPIGatewayLLMModelAPI(request)
          body = send_request('ModifyCloudNativeAPIGatewayLLMModelAPI', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayLLMModelAPIResponse.new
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

        # 修改 LLM 模型单价配置

        # @param request: Request instance for ModifyCloudNativeAPIGatewayLLMModelPrice.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayLLMModelPriceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayLLMModelPriceResponse`
        def ModifyCloudNativeAPIGatewayLLMModelPrice(request)
          body = send_request('ModifyCloudNativeAPIGatewayLLMModelPrice', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayLLMModelPriceResponse.new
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

        # 更新指定网关实例内的 LLM 模型服务，可调整该服务向上游请求压缩响应的协商方式。

        # @param request: Request instance for ModifyCloudNativeAPIGatewayLLMModelService.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayLLMModelServiceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayLLMModelServiceResponse`
        def ModifyCloudNativeAPIGatewayLLMModelService(request)
          body = send_request('ModifyCloudNativeAPIGatewayLLMModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayLLMModelServiceResponse.new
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

        # 编辑配置参数改写规则

        # @param request: Request instance for ModifyCloudNativeAPIGatewayLLMParamRewritesV2.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayLLMParamRewritesV2Request`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayLLMParamRewritesV2Response`
        def ModifyCloudNativeAPIGatewayLLMParamRewritesV2(request)
          body = send_request('ModifyCloudNativeAPIGatewayLLMParamRewritesV2', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayLLMParamRewritesV2Response.new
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

        # 上传插件前置操作，获取COS相关信息

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPRoute.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPRouteRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPRouteResponse`
        def ModifyCloudNativeAPIGatewayMCPRoute(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPRoute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPRouteResponse.new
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

        # 上传插件前置操作，获取COS相关信息

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPRouteStatus.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPRouteStatusRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPRouteStatusResponse`
        def ModifyCloudNativeAPIGatewayMCPRouteStatus(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPRouteStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPRouteStatusResponse.new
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

        # 修改MCP服务配置

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPServer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPServerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPServerResponse`
        def ModifyCloudNativeAPIGatewayMCPServer(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPServer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPServerResponse.new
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

        # 修改 MCP Server ACL

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPServerACL.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPServerACLRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPServerACLResponse`
        def ModifyCloudNativeAPIGatewayMCPServerACL(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPServerACL', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPServerACLResponse.new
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

        # 修改 MCP Server 的认证配置

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPServerAuth.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPServerAuthRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPServerAuthResponse`
        def ModifyCloudNativeAPIGatewayMCPServerAuth(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPServerAuth', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPServerAuthResponse.new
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

        # 创建AI 网关MCP Server

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPServerStatus.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPServerStatusRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPServerStatusResponse`
        def ModifyCloudNativeAPIGatewayMCPServerStatus(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPServerStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPServerStatusResponse.new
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

        # 修改AI网关MCP Tool

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPTool.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPToolRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPToolResponse`
        def ModifyCloudNativeAPIGatewayMCPTool(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPTool', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPToolResponse.new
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

        # 修改 MCP Server Tool ACL

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPToolACL.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPToolACLRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPToolACLResponse`
        def ModifyCloudNativeAPIGatewayMCPToolACL(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPToolACL', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPToolACLResponse.new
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

        # 修改MCP Tool分组的信息

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPToolGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPToolGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPToolGroupResponse`
        def ModifyCloudNativeAPIGatewayMCPToolGroup(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPToolGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPToolGroupResponse.new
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

        # AI网关修改MCP Tool上下线状态

        # @param request: Request instance for ModifyCloudNativeAPIGatewayMCPToolStatus.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPToolStatusRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewayMCPToolStatusResponse`
        def ModifyCloudNativeAPIGatewayMCPToolStatus(request)
          body = send_request('ModifyCloudNativeAPIGatewayMCPToolStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewayMCPToolStatusResponse.new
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

        # 修改AI网关密钥
        # 【消费者批量自动分配 API Key｜修改：新增未完成批次保护，字段不变】目标密钥属于批次且对应项处于 Pending/Running/Reconciling 时，编辑返回 OperationDenied.BatchKeyPending，提示等待批次完成。其他情况继续原编辑校验和行为；原 GatewayId/SecretKeyId/Name/Description 不变，成功不新增业务 Result。
        # 【消费者 API Key 有效期 v1.0.7】本接口仅修改名称/描述，Name 仍必填；不接受任意 Validity 字段（含 null），修改有效期请调用 ModifyAIGWConsumerSecretKeyValidity。

        # @param request: Request instance for ModifyCloudNativeAPIGatewaySecretKey.
        # @type request: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewaySecretKeyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::ModifyCloudNativeAPIGatewaySecretKeyResponse`
        def ModifyCloudNativeAPIGatewaySecretKey(request)
          body = send_request('ModifyCloudNativeAPIGatewaySecretKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCloudNativeAPIGatewaySecretKeyResponse.new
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

        # 批量解除消费者与资源的授权关系

        # @param request: Request instance for RemoveAIGWAuthResourceFromConsumer.
        # @type request: :class:`Tencentcloud::cngw::V20230418::RemoveAIGWAuthResourceFromConsumerRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::RemoveAIGWAuthResourceFromConsumerResponse`
        def RemoveAIGWAuthResourceFromConsumer(request)
          body = send_request('RemoveAIGWAuthResourceFromConsumer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveAIGWAuthResourceFromConsumerResponse.new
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

        # 解除消费者与指定资源的认证授权关系。

        # @param request: Request instance for RemoveAIGWConsumerAuthFromResource.
        # @type request: :class:`Tencentcloud::cngw::V20230418::RemoveAIGWConsumerAuthFromResourceRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::RemoveAIGWConsumerAuthFromResourceResponse`
        def RemoveAIGWConsumerAuthFromResource(request)
          body = send_request('RemoveAIGWConsumerAuthFromResource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveAIGWConsumerAuthFromResourceResponse.new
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

        # 消费者组移除授权资源

        # @param request: Request instance for RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroupResponse`
        def RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroup(request)
          body = send_request('RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroupResponse.new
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

        # 从资源（模型 API / MCP Server）移除消费者组授权。

        # @param request: Request instance for RemoveCloudNativeAPIGatewayConsumerGroupAuth.
        # @type request: :class:`Tencentcloud::cngw::V20230418::RemoveCloudNativeAPIGatewayConsumerGroupAuthRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::RemoveCloudNativeAPIGatewayConsumerGroupAuthResponse`
        def RemoveCloudNativeAPIGatewayConsumerGroupAuth(request)
          body = send_request('RemoveCloudNativeAPIGatewayConsumerGroupAuth', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveCloudNativeAPIGatewayConsumerGroupAuthResponse.new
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

        # 将消费者从消费者组移除。

        # @param request: Request instance for RemoveCloudNativeAPIGatewayConsumerInGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::RemoveCloudNativeAPIGatewayConsumerInGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::RemoveCloudNativeAPIGatewayConsumerInGroupResponse`
        def RemoveCloudNativeAPIGatewayConsumerInGroup(request)
          body = send_request('RemoveCloudNativeAPIGatewayConsumerInGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveCloudNativeAPIGatewayConsumerInGroupResponse.new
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

        # 移除MCP Tool分组的Tools

        # @param request: Request instance for RemoveCloudNativeAPIGatewayToolsFromMCPToolGroup.
        # @type request: :class:`Tencentcloud::cngw::V20230418::RemoveCloudNativeAPIGatewayToolsFromMCPToolGroupRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::RemoveCloudNativeAPIGatewayToolsFromMCPToolGroupResponse`
        def RemoveCloudNativeAPIGatewayToolsFromMCPToolGroup(request)
          body = send_request('RemoveCloudNativeAPIGatewayToolsFromMCPToolGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveCloudNativeAPIGatewayToolsFromMCPToolGroupResponse.new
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

        # 修改云原生智能网关MCP Tool

        # @param request: Request instance for RollbackCloudNativeAPIGatewayMCPToolVersion.
        # @type request: :class:`Tencentcloud::cngw::V20230418::RollbackCloudNativeAPIGatewayMCPToolVersionRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::RollbackCloudNativeAPIGatewayMCPToolVersionResponse`
        def RollbackCloudNativeAPIGatewayMCPToolVersion(request)
          body = send_request('RollbackCloudNativeAPIGatewayMCPToolVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RollbackCloudNativeAPIGatewayMCPToolVersionResponse.new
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

        # 解绑密钥
        # 【消费者批量自动分配 API Key｜修改：新增未完成批次保护，字段不变】目标密钥属于批次且对应项处于 Pending/Running/Reconciling 时，解绑返回 OperationDenied.BatchKeyPending。完成后继续原解绑；原 GatewayId/SecretKeyId/ResourceType/ResourceIds 不变，成功不新增业务 Result。解绑不改写批次历史成功，
        # 【消费者 API Key 有效期 v1.0.7】解绑保留 Key 的有效期和提醒配置，不重置一次性明文展示状态。批次历史成功不改写；批次查询仅脱敏，IncludeSecretValues=true 已停用。

        # @param request: Request instance for UnbindCloudNativeAPIGatewaySecretKey.
        # @type request: :class:`Tencentcloud::cngw::V20230418::UnbindCloudNativeAPIGatewaySecretKeyRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::UnbindCloudNativeAPIGatewaySecretKeyResponse`
        def UnbindCloudNativeAPIGatewaySecretKey(request)
          body = send_request('UnbindCloudNativeAPIGatewaySecretKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnbindCloudNativeAPIGatewaySecretKeyResponse.new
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

        # 批量导入从OpenAPI文件中解析的MCP Tools

        # @param request: Request instance for UpdateCloudNativeAPIGatewayMCPTools.
        # @type request: :class:`Tencentcloud::cngw::V20230418::UpdateCloudNativeAPIGatewayMCPToolsRequest`
        # @rtype: :class:`Tencentcloud::cngw::V20230418::UpdateCloudNativeAPIGatewayMCPToolsResponse`
        def UpdateCloudNativeAPIGatewayMCPTools(request)
          body = send_request('UpdateCloudNativeAPIGatewayMCPTools', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateCloudNativeAPIGatewayMCPToolsResponse.new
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