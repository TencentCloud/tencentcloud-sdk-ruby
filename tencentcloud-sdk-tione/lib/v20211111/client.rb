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
  module Tione
    module V20211111
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2021-11-11'
            api_endpoint = 'tione.tencentcloudapi.com'
            sdk_version = 'TIONE_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 该接口支持与自行部署的大模型的聊天。

        # 使用该接口调用时需要携带腾讯云的密钥信息用于身份信息鉴权，建议通过腾讯云的云 API SDK调用，具体可以参考
        # https://cloud.tencent.com/document/product/1278/85305

        # @param request: Request instance for ChatCompletion.
        # @type request: :class:`Tencentcloud::tione::V20211111::ChatCompletionRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ChatCompletionResponse`
        def ChatCompletion(request)
          body = send_request('ChatCompletion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ChatCompletionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建聚合指标配置

        # @param request: Request instance for CreateAggregatedMetricConfig.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateAggregatedMetricConfigRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateAggregatedMetricConfigResponse`
        def CreateAggregatedMetricConfig(request)
          body = send_request('CreateAggregatedMetricConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAggregatedMetricConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建基线标准

        # @param request: Request instance for CreateBaseline.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateBaselineRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateBaselineResponse`
        def CreateBaseline(request)
          body = send_request('CreateBaseline', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateBaselineResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建纳管预检查任务

        # @param request: Request instance for CreateBillingInstanceSemiCheckTask.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateBillingInstanceSemiCheckTaskRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateBillingInstanceSemiCheckTaskResponse`
        def CreateBillingInstanceSemiCheckTask(request)
          body = send_request('CreateBillingInstanceSemiCheckTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateBillingInstanceSemiCheckTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建按量计费的资源组纳管节点

        # @param request: Request instance for CreateBillingPostpaidSWInstances.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateBillingPostpaidSWInstancesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateBillingPostpaidSWInstancesResponse`
        def CreateBillingPostpaidSWInstances(request)
          body = send_request('CreateBillingPostpaidSWInstances', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateBillingPostpaidSWInstancesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建资源组

        # @param request: Request instance for CreateBillingResourceGroup.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateBillingResourceGroupRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateBillingResourceGroupResponse`
        def CreateBillingResourceGroup(request)
          body = send_request('CreateBillingResourceGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateBillingResourceGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 真实下单购买节点请至控制台！
        # 此接口仅用于校验子账号添加资源组节点资格(CAM鉴权)；
        # 支持场景(资源组添加节点);

        # @param request: Request instance for CreateBillingResourceInstance.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateBillingResourceInstanceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateBillingResourceInstanceResponse`
        def CreateBillingResourceInstance(request)
          body = send_request('CreateBillingResourceInstance', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateBillingResourceInstanceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建资源组节点健康检测任务

        # @param request: Request instance for CreateBillingResourceInstanceHealthCheckTask.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateBillingResourceInstanceHealthCheckTaskRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateBillingResourceInstanceHealthCheckTaskResponse`
        def CreateBillingResourceInstanceHealthCheckTask(request)
          body = send_request('CreateBillingResourceInstanceHealthCheckTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateBillingResourceInstanceHealthCheckTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建数据源

        # @param request: Request instance for CreateDataSource.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateDataSourceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateDataSourceResponse`
        def CreateDataSource(request)
          body = send_request('CreateDataSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDataSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建数据集

        # @param request: Request instance for CreateDataset.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateDatasetRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateDatasetResponse`
        def CreateDataset(request)
          body = send_request('CreateDataset', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDatasetResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建评测任务配置

        # @param request: Request instance for CreateEvaluationCustomSpec.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateEvaluationCustomSpecRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateEvaluationCustomSpecResponse`
        def CreateEvaluationCustomSpec(request)
          body = send_request('CreateEvaluationCustomSpec', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEvaluationCustomSpecResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建评测的数据集指标配置
        # 备注：因为数据集可能含有15个指标，每个指标可能含有10个步骤，每个步骤可能最长可配置400000字符的脚本/打分模板。
        # 因此需要单独创建每个数据集的配置，否则一个请求体可能装不下

        # @param request: Request instance for CreateEvaluationDatasetMetrics.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateEvaluationDatasetMetricsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateEvaluationDatasetMetricsResponse`
        def CreateEvaluationDatasetMetrics(request)
          body = send_request('CreateEvaluationDatasetMetrics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEvaluationDatasetMetricsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建评测打分模板

        # @param request: Request instance for CreateEvaluationJudgeTemplate.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateEvaluationJudgeTemplateRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateEvaluationJudgeTemplateResponse`
        def CreateEvaluationJudgeTemplate(request)
          body = send_request('CreateEvaluationJudgeTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEvaluationJudgeTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建一个供应商及其下至少一个模型配置，返回供应商 ID 和模型 ID 列表

        # @param request: Request instance for CreateEvaluationModelInfo.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateEvaluationModelInfoRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateEvaluationModelInfoResponse`
        def CreateEvaluationModelInfo(request)
          body = send_request('CreateEvaluationModelInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEvaluationModelInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建评测项

        # @param request: Request instance for CreateEvaluationSet.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateEvaluationSetRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateEvaluationSetResponse`
        def CreateEvaluationSet(request)
          body = send_request('CreateEvaluationSet', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEvaluationSetResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建评测模板

        # @param request: Request instance for CreateEvaluationTemplate.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateEvaluationTemplateRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateEvaluationTemplateResponse`
        def CreateEvaluationTemplate(request)
          body = send_request('CreateEvaluationTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateEvaluationTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建任务式建模训练任务，Notebook，在线服务和批量预测任务日志下载任务API

        # @param request: Request instance for CreateExport.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateExportRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateExportResponse`
        def CreateExport(request)
          body = send_request('CreateExport', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateExportResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 用于创建、发布一个新的模型服务

        # @param request: Request instance for CreateModelService.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateModelServiceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateModelServiceResponse`
        def CreateModelService(request)
          body = send_request('CreateModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateModelServiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建一个 AuthToken

        # @param request: Request instance for CreateModelServiceAuthToken.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateModelServiceAuthTokenRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateModelServiceAuthTokenResponse`
        def CreateModelServiceAuthToken(request)
          body = send_request('CreateModelServiceAuthToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateModelServiceAuthTokenResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建挂载限制

        # @param request: Request instance for CreateMountLimit.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateMountLimitRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateMountLimitResponse`
        def CreateMountLimit(request)
          body = send_request('CreateMountLimit', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateMountLimitResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建Notebook

        # @param request: Request instance for CreateNotebook.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateNotebookRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateNotebookResponse`
        def CreateNotebook(request)
          body = send_request('CreateNotebook', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateNotebookResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 保存镜像

        # @param request: Request instance for CreateNotebookImage.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateNotebookImageRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateNotebookImageResponse`
        def CreateNotebookImage(request)
          body = send_request('CreateNotebookImage', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateNotebookImageResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建客观评测接口

        # @param request: Request instance for CreateObjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateObjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateObjectiveEvaluationResponse`
        def CreateObjectiveEvaluation(request)
          body = send_request('CreateObjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateObjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建客观评测草稿

        # @param request: Request instance for CreateObjectiveEvaluationDraft.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateObjectiveEvaluationDraftRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateObjectiveEvaluationDraftResponse`
        def CreateObjectiveEvaluationDraft(request)
          body = send_request('CreateObjectiveEvaluationDraft', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateObjectiveEvaluationDraftResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建性能评测接口

        # @param request: Request instance for CreatePerformanceEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreatePerformanceEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreatePerformanceEvaluationResponse`
        def CreatePerformanceEvaluation(request)
          body = send_request('CreatePerformanceEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePerformanceEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 生成Notebook访问链接

        # @param request: Request instance for CreatePresignedNotebookUrl.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreatePresignedNotebookUrlRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreatePresignedNotebookUrlResponse`
        def CreatePresignedNotebookUrl(request)
          body = send_request('CreatePresignedNotebookUrl', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePresignedNotebookUrlResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建自定义角色

        # @param request: Request instance for CreateRole.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateRoleRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateRoleResponse`
        def CreateRole(request)
          body = send_request('CreateRole', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateRoleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建主观评测接口

        # @param request: Request instance for CreateSubjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateSubjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateSubjectiveEvaluationResponse`
        def CreateSubjectiveEvaluation(request)
          body = send_request('CreateSubjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSubjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 导入模型

        # @param request: Request instance for CreateTrainingModel.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateTrainingModelRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateTrainingModelResponse`
        def CreateTrainingModel(request)
          body = send_request('CreateTrainingModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateTrainingModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建模型训练任务

        # @param request: Request instance for CreateTrainingTask.
        # @type request: :class:`Tencentcloud::tione::V20211111::CreateTrainingTaskRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::CreateTrainingTaskResponse`
        def CreateTrainingTask(request)
          body = send_request('CreateTrainingTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateTrainingTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除聚合指标配置

        # @param request: Request instance for DeleteAggregatedMetricConfig.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteAggregatedMetricConfigRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteAggregatedMetricConfigResponse`
        def DeleteAggregatedMetricConfig(request)
          body = send_request('DeleteAggregatedMetricConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAggregatedMetricConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除基线标准

        # @param request: Request instance for DeleteBaseline.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteBaselineRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteBaselineResponse`
        def DeleteBaseline(request)
          body = send_request('DeleteBaseline', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteBaselineResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除资源组，支持场景：资源组下节点不存在部署中，运行中，释放中状态

        # @param request: Request instance for DeleteBillingResourceGroup.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteBillingResourceGroupRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteBillingResourceGroupResponse`
        def DeleteBillingResourceGroup(request)
          body = send_request('DeleteBillingResourceGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteBillingResourceGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除数据源

        # @param request: Request instance for DeleteDataSource.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteDataSourceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteDataSourceResponse`
        def DeleteDataSource(request)
          body = send_request('DeleteDataSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteDataSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除数据集

        # @param request: Request instance for DeleteDataset.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteDatasetRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteDatasetResponse`
        def DeleteDataset(request)
          body = send_request('DeleteDataset', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteDatasetResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除评测任务配置

        # @param request: Request instance for DeleteEvaluationCustomSpec.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationCustomSpecRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationCustomSpecResponse`
        def DeleteEvaluationCustomSpec(request)
          body = send_request('DeleteEvaluationCustomSpec', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteEvaluationCustomSpecResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除评测打分模板

        # @param request: Request instance for DeleteEvaluationJudgeTemplate.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationJudgeTemplateRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationJudgeTemplateResponse`
        def DeleteEvaluationJudgeTemplate(request)
          body = send_request('DeleteEvaluationJudgeTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteEvaluationJudgeTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 按供应商删除待评测模型服务配置，并同步删除其下所属模型

        # @param request: Request instance for DeleteEvaluationModelInfo.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationModelInfoRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationModelInfoResponse`
        def DeleteEvaluationModelInfo(request)
          body = send_request('DeleteEvaluationModelInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteEvaluationModelInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除评测项

        # @param request: Request instance for DeleteEvaluationSet.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationSetRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationSetResponse`
        def DeleteEvaluationSet(request)
          body = send_request('DeleteEvaluationSet', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteEvaluationSetResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除评测模板

        # @param request: Request instance for DeleteEvaluationTemplate.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationTemplateRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteEvaluationTemplateResponse`
        def DeleteEvaluationTemplate(request)
          body = send_request('DeleteEvaluationTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteEvaluationTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除任务式建模训练任务，Notebook，在线服务和批量预测任务日志导出任务API

        # @param request: Request instance for DeleteExport.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteExportRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteExportResponse`
        def DeleteExport(request)
          body = send_request('DeleteExport', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteExportResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据服务id删除模型服务

        # @param request: Request instance for DeleteModelService.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteModelServiceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteModelServiceResponse`
        def DeleteModelService(request)
          body = send_request('DeleteModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteModelServiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除一个 AuthToken

        # @param request: Request instance for DeleteModelServiceAuthToken.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteModelServiceAuthTokenRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteModelServiceAuthTokenResponse`
        def DeleteModelServiceAuthToken(request)
          body = send_request('DeleteModelServiceAuthToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteModelServiceAuthTokenResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据服务组id删除服务组下所有模型服务

        # @param request: Request instance for DeleteModelServiceGroup.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteModelServiceGroupRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteModelServiceGroupResponse`
        def DeleteModelServiceGroup(request)
          body = send_request('DeleteModelServiceGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteModelServiceGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除挂载限制。注意：删除挂载限制后，该存储对应的所有数据源也会被删除

        # @param request: Request instance for DeleteMountLimit.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteMountLimitRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteMountLimitResponse`
        def DeleteMountLimit(request)
          body = send_request('DeleteMountLimit', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteMountLimitResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除Notebook

        # @param request: Request instance for DeleteNotebook.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteNotebookRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteNotebookResponse`
        def DeleteNotebook(request)
          body = send_request('DeleteNotebook', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteNotebookResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除客观评测接口

        # @param request: Request instance for DeleteObjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteObjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteObjectiveEvaluationResponse`
        def DeleteObjectiveEvaluation(request)
          body = send_request('DeleteObjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteObjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除性能评测接口

        # @param request: Request instance for DeletePerformanceEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeletePerformanceEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeletePerformanceEvaluationResponse`
        def DeletePerformanceEvaluation(request)
          body = send_request('DeletePerformanceEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeletePerformanceEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除权限角色

        # @param request: Request instance for DeleteRole.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteRoleRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteRoleResponse`
        def DeleteRole(request)
          body = send_request('DeleteRole', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteRoleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除主观评测接口

        # @param request: Request instance for DeleteSubjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteSubjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteSubjectiveEvaluationResponse`
        def DeleteSubjectiveEvaluation(request)
          body = send_request('DeleteSubjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSubjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除模型

        # @param request: Request instance for DeleteTrainingModel.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteTrainingModelRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteTrainingModelResponse`
        def DeleteTrainingModel(request)
          body = send_request('DeleteTrainingModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteTrainingModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除模型版本

        # @param request: Request instance for DeleteTrainingModelVersion.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteTrainingModelVersionRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteTrainingModelVersionResponse`
        def DeleteTrainingModelVersion(request)
          body = send_request('DeleteTrainingModelVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteTrainingModelVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除训练任务

        # @param request: Request instance for DeleteTrainingTask.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteTrainingTaskRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteTrainingTaskResponse`
        def DeleteTrainingTask(request)
          body = send_request('DeleteTrainingTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteTrainingTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除已上传的聚合指标配置文件

        # @param request: Request instance for DeleteUploadedAggregatedMetricsFile.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteUploadedAggregatedMetricsFileRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteUploadedAggregatedMetricsFileResponse`
        def DeleteUploadedAggregatedMetricsFile(request)
          body = send_request('DeleteUploadedAggregatedMetricsFile', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteUploadedAggregatedMetricsFileResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除已上传的指标配置文件

        # @param request: Request instance for DeleteUploadedDatasetMetricsFile.
        # @type request: :class:`Tencentcloud::tione::V20211111::DeleteUploadedDatasetMetricsFileRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DeleteUploadedDatasetMetricsFileResponse`
        def DeleteUploadedDatasetMetricsFile(request)
          body = send_request('DeleteUploadedDatasetMetricsFile', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteUploadedDatasetMetricsFileResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列取访问权限规则列表

        # @param request: Request instance for DescribeAccessRules.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeAccessRulesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeAccessRulesResponse`
        def DescribeAccessRules(request)
          body = send_request('DescribeAccessRules', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAccessRulesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取聚合指标配置

        # @param request: Request instance for DescribeAggregatedMetricConfigs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeAggregatedMetricConfigsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeAggregatedMetricConfigsResponse`
        def DescribeAggregatedMetricConfigs(request)
          body = send_request('DescribeAggregatedMetricConfigs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAggregatedMetricConfigsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取聚合指标配置文件上传密钥

        # @param request: Request instance for DescribeAggregatedMetricsFilesCredential.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeAggregatedMetricsFilesCredentialRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeAggregatedMetricsFilesCredentialResponse`
        def DescribeAggregatedMetricsFilesCredential(request)
          body = send_request('DescribeAggregatedMetricsFilesCredential', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAggregatedMetricsFilesCredentialResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取聚合指标对比结果

        # @param request: Request instance for DescribeAggregatedMetricsOutputFile.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeAggregatedMetricsOutputFileRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeAggregatedMetricsOutputFileResponse`
        def DescribeAggregatedMetricsOutputFile(request)
          body = send_request('DescribeAggregatedMetricsOutputFile', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAggregatedMetricsOutputFileResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口（DescribeAnnotatedTaskList）用于查询用户标注任务详细信息列表；支持各种过滤条件；

        # @param request: Request instance for DescribeAnnotatedTaskList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeAnnotatedTaskListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeAnnotatedTaskListResponse`
        def DescribeAnnotatedTaskList(request)
          body = send_request('DescribeAnnotatedTaskList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAnnotatedTaskListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取可纳管实例

        # @param request: Request instance for DescribeAvailableSWInstances.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeAvailableSWInstancesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeAvailableSWInstancesResponse`
        def DescribeAvailableSWInstances(request)
          body = send_request('DescribeAvailableSWInstances', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAvailableSWInstancesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 按已选基线查询可对比的评测项、指标选项和基线指标值；任一基线不存在、无权限或类别为 CAPABILITY 时整体失败，不返回部分结果

        # @param request: Request instance for DescribeBaselineComparisonData.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBaselineComparisonDataRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBaselineComparisonDataResponse`
        def DescribeBaselineComparisonData(request)
          body = send_request('DescribeBaselineComparisonData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBaselineComparisonDataResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询基线标准模型能力对比的入口概览；不分页，统计和模型摘要覆盖调用方有读取权限的全部可对比基线，只统计类别为 QUALITY 或 EFFICIENCY 的基线

        # @param request: Request instance for DescribeBaselineComparisonOverview.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBaselineComparisonOverviewRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBaselineComparisonOverviewResponse`
        def DescribeBaselineComparisonOverview(request)
          body = send_request('DescribeBaselineComparisonOverview', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBaselineComparisonOverviewResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取基线标准列表

        # @param request: Request instance for DescribeBaselineList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBaselineListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBaselineListResponse`
        def DescribeBaselineList(request)
          body = send_request('DescribeBaselineList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBaselineListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取有权限的资源组

        # @param request: Request instance for DescribeBillingPermissionResourceGroups.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBillingPermissionResourceGroupsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBillingPermissionResourceGroupsResponse`
        def DescribeBillingPermissionResourceGroups(request)
          body = send_request('DescribeBillingPermissionResourceGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingPermissionResourceGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源组节点列表

        # @param request: Request instance for DescribeBillingResourceGroup.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceGroupRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceGroupResponse`
        def DescribeBillingResourceGroup(request)
          body = send_request('DescribeBillingResourceGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingResourceGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源组关联的工作空间列表

        # @param request: Request instance for DescribeBillingResourceGroupAttachedWorkspaces.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceGroupAttachedWorkspacesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceGroupAttachedWorkspacesResponse`
        def DescribeBillingResourceGroupAttachedWorkspaces(request)
          body = send_request('DescribeBillingResourceGroupAttachedWorkspaces', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingResourceGroupAttachedWorkspacesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源组运行中的任务

        # @param request: Request instance for DescribeBillingResourceGroupRunningJobs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceGroupRunningJobsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceGroupRunningJobsResponse`
        def DescribeBillingResourceGroupRunningJobs(request)
          body = send_request('DescribeBillingResourceGroupRunningJobs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingResourceGroupRunningJobsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源组列表

        # @param request: Request instance for DescribeBillingResourceGroups.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceGroupsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceGroupsResponse`
        def DescribeBillingResourceGroups(request)
          body = send_request('DescribeBillingResourceGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingResourceGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源组节点运行中的任务

        # @param request: Request instance for DescribeBillingResourceInstanceRunningJobs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceInstanceRunningJobsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceInstanceRunningJobsResponse`
        def DescribeBillingResourceInstanceRunningJobs(request)
          body = send_request('DescribeBillingResourceInstanceRunningJobs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingResourceInstanceRunningJobsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源组节点状态统计

        # @param request: Request instance for DescribeBillingResourceInstanceStatusStatistic.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceInstanceStatusStatisticRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBillingResourceInstanceStatusStatisticResponse`
        def DescribeBillingResourceInstanceStatusStatistic(request)
          body = send_request('DescribeBillingResourceInstanceStatusStatistic', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingResourceInstanceStatusStatisticResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口(DescribeBillingSpecs) 提供查询计费项列表

        # @param request: Request instance for DescribeBillingSpecs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBillingSpecsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBillingSpecsResponse`
        def DescribeBillingSpecs(request)
          body = send_request('DescribeBillingSpecs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingSpecsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口(DescribeBillingSpecsPrice)用于查询按量计费计费项价格。

        # @param request: Request instance for DescribeBillingSpecsPrice.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBillingSpecsPriceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBillingSpecsPriceResponse`
        def DescribeBillingSpecsPrice(request)
          body = send_request('DescribeBillingSpecsPrice', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBillingSpecsPriceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取内置镜像列表

        # @param request: Request instance for DescribeBuildInImages.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeBuildInImagesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeBuildInImagesResponse`
        def DescribeBuildInImages(request)
          body = send_request('DescribeBuildInImages', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBuildInImagesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 在纳管CVM节点前，检查CVM节点的配置是否符合纳管要求

        # @param request: Request instance for DescribeCVMSemiPrecheck.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeCVMSemiPrecheckRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeCVMSemiPrecheckResponse`
        def DescribeCVMSemiPrecheck(request)
          body = send_request('DescribeCVMSemiPrecheck', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCVMSemiPrecheckResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对比大模型评测

        # @param request: Request instance for DescribeComparisonResults.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeComparisonResultsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeComparisonResultsResponse`
        def DescribeComparisonResults(request)
          body = send_request('DescribeComparisonResults', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeComparisonResultsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 下载对比结果

        # @param request: Request instance for DescribeComparisonsOutputs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeComparisonsOutputsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeComparisonsOutputsResponse`
        def DescribeComparisonsOutputs(request)
          body = send_request('DescribeComparisonsOutputs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeComparisonsOutputsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取跨账号日志数量直方图

        # @param request: Request instance for DescribeCrossAccountLogHistogram.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeCrossAccountLogHistogramRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeCrossAccountLogHistogramResponse`
        def DescribeCrossAccountLogHistogram(request)
          body = send_request('DescribeCrossAccountLogHistogram', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCrossAccountLogHistogramResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 跨账号检索分析日志

        # @param request: Request instance for DescribeCrossAccountLogs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeCrossAccountLogsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeCrossAccountLogsResponse`
        def DescribeCrossAccountLogs(request)
          body = send_request('DescribeCrossAccountLogs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCrossAccountLogsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取跨账号日志集列表

        # @param request: Request instance for DescribeCrossAccountLogsets.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeCrossAccountLogsetsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeCrossAccountLogsetsResponse`
        def DescribeCrossAccountLogsets(request)
          body = send_request('DescribeCrossAccountLogsets', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCrossAccountLogsetsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取跨账号日志主题列表

        # @param request: Request instance for DescribeCrossAccountTopics.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeCrossAccountTopicsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeCrossAccountTopicsResponse`
        def DescribeCrossAccountTopics(request)
          body = send_request('DescribeCrossAccountTopics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCrossAccountTopicsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取数据源详情

        # @param request: Request instance for DescribeDataSource.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeDataSourceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeDataSourceResponse`
        def DescribeDataSource(request)
          body = send_request('DescribeDataSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDataSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取数据源列表

        # @param request: Request instance for DescribeDataSources.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeDataSourcesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeDataSourcesResponse`
        def DescribeDataSources(request)
          body = send_request('DescribeDataSources', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDataSourcesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取上传指标配置COS临时目录凭证

        # @param request: Request instance for DescribeDatasetMetricsFilesCredential.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeDatasetMetricsFilesCredentialRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeDatasetMetricsFilesCredentialResponse`
        def DescribeDatasetMetricsFilesCredential(request)
          body = send_request('DescribeDatasetMetricsFilesCredential', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDatasetMetricsFilesCredentialResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询数据集列表

        # @param request: Request instance for DescribeDatasets.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeDatasetsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeDatasetsResponse`
        def DescribeDatasets(request)
          body = send_request('DescribeDatasets', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDatasetsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取内置评测集

        # @param request: Request instance for DescribeEvaluationBuiltInDatasets.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationBuiltInDatasetsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationBuiltInDatasetsResponse`
        def DescribeEvaluationBuiltInDatasets(request)
          body = send_request('DescribeEvaluationBuiltInDatasets', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationBuiltInDatasetsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 按已选模型返回模板清单、对比分组的执行记录候选与评测项指标选项；Models 与 ModelTemplateSelections 必须且只能填写一个

        # @param request: Request instance for DescribeEvaluationComparisonContext.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationComparisonContextRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationComparisonContextResponse`
        def DescribeEvaluationComparisonContext(request)
          body = send_request('DescribeEvaluationComparisonContext', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationComparisonContextResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 按模型身份聚合评测模板任务，返回可参与任务报告对比的模型列表；筛选在服务端聚合与分页之前生效

        # @param request: Request instance for DescribeEvaluationComparisonModelList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationComparisonModelListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationComparisonModelListResponse`
        def DescribeEvaluationComparisonModelList(request)
          body = send_request('DescribeEvaluationComparisonModelList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationComparisonModelListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 按执行记录、模型下标和评测项指标范围查询对比取值；任一执行记录不存在、无权限或模型下标越界时整体失败，不返回部分结果

        # @param request: Request instance for DescribeEvaluationComparisonResults.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationComparisonResultsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationComparisonResultsResponse`
        def DescribeEvaluationComparisonResults(request)
          body = send_request('DescribeEvaluationComparisonResults', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationComparisonResultsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取评测任务配置

        # @param request: Request instance for DescribeEvaluationCustomSpecList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationCustomSpecListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationCustomSpecListResponse`
        def DescribeEvaluationCustomSpecList(request)
          body = send_request('DescribeEvaluationCustomSpecList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationCustomSpecListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取指标配置详情（根据指标配置ID）

        # @param request: Request instance for DescribeEvaluationDatasetMetrics.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationDatasetMetricsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationDatasetMetricsResponse`
        def DescribeEvaluationDatasetMetrics(request)
          body = send_request('DescribeEvaluationDatasetMetrics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationDatasetMetricsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取指标调试待评测服务响应：获取异步结果

        # @param request: Request instance for DescribeEvaluationJudgeAdjustmentAsyncResponse.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeAdjustmentAsyncResponseRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeAdjustmentAsyncResponseResponse`
        def DescribeEvaluationJudgeAdjustmentAsyncResponse(request)
          body = send_request('DescribeEvaluationJudgeAdjustmentAsyncResponse', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationJudgeAdjustmentAsyncResponseResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取指标调试的异步打分：获取异步结果

        # @param request: Request instance for DescribeEvaluationJudgeAdjustmentAsyncScore.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeAdjustmentAsyncScoreRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeAdjustmentAsyncScoreResponse`
        def DescribeEvaluationJudgeAdjustmentAsyncScore(request)
          body = send_request('DescribeEvaluationJudgeAdjustmentAsyncScore', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationJudgeAdjustmentAsyncScoreResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取指标调试待评测服务响应：创建异步请求

        # @param request: Request instance for DescribeEvaluationJudgeAdjustmentResponse.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeAdjustmentResponseRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeAdjustmentResponseResponse`
        def DescribeEvaluationJudgeAdjustmentResponse(request)
          body = send_request('DescribeEvaluationJudgeAdjustmentResponse', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationJudgeAdjustmentResponseResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取指标调试的异步打分：创建异步请求

        # @param request: Request instance for DescribeEvaluationJudgeAdjustmentScore.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeAdjustmentScoreRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeAdjustmentScoreResponse`
        def DescribeEvaluationJudgeAdjustmentScore(request)
          body = send_request('DescribeEvaluationJudgeAdjustmentScore', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationJudgeAdjustmentScoreResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取评测打分模板内容

        # @param request: Request instance for DescribeEvaluationJudgeTemplateContent.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeTemplateContentRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeTemplateContentResponse`
        def DescribeEvaluationJudgeTemplateContent(request)
          body = send_request('DescribeEvaluationJudgeTemplateContent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationJudgeTemplateContentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取评测打分模板名称列表

        # @param request: Request instance for DescribeEvaluationJudgeTemplateList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeTemplateListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationJudgeTemplateListResponse`
        def DescribeEvaluationJudgeTemplateList(request)
          body = send_request('DescribeEvaluationJudgeTemplateList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationJudgeTemplateListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 按 BY_SUPPLIER 或 BY_MODEL 查询待评测模型服务配置；响应不返回鉴权值

        # @param request: Request instance for DescribeEvaluationModelInfoList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationModelInfoListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationModelInfoListResponse`
        def DescribeEvaluationModelInfoList(request)
          body = send_request('DescribeEvaluationModelInfoList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationModelInfoListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询评测路径名称

        # @param request: Request instance for DescribeEvaluationPathName.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationPathNameRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationPathNameResponse`
        def DescribeEvaluationPathName(request)
          body = send_request('DescribeEvaluationPathName', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationPathNameResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取评测项

        # @param request: Request instance for DescribeEvaluationSetList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationSetListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationSetListResponse`
        def DescribeEvaluationSetList(request)
          body = send_request('DescribeEvaluationSetList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationSetListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取评测结果

        # @param request: Request instance for DescribeEvaluationSummaries.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationSummariesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationSummariesResponse`
        def DescribeEvaluationSummaries(request)
          body = send_request('DescribeEvaluationSummaries', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationSummariesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取评测模板

        # @param request: Request instance for DescribeEvaluationTemplateList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationTemplateListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationTemplateListResponse`
        def DescribeEvaluationTemplateList(request)
          body = send_request('DescribeEvaluationTemplateList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationTemplateListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取评测任务对应的所有评测指标

        # @param request: Request instance for DescribeEvaluationsMetrics.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationsMetricsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEvaluationsMetricsResponse`
        def DescribeEvaluationsMetrics(request)
          body = send_request('DescribeEvaluationsMetrics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEvaluationsMetricsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取任务式建模训练任务，Notebook，在线服务和批量预测任务的事件API

        # @param request: Request instance for DescribeEvents.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeEventsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeEventsResponse`
        def DescribeEvents(request)
          body = send_request('DescribeEvents', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeEventsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查看任务式建模训练任务，Notebook，在线服务和批量预测任务日志下载任务状态API

        # @param request: Request instance for DescribeExport.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeExportRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeExportResponse`
        def DescribeExport(request)
          body = send_request('DescribeExport', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeExportResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 已废弃，收敛到统一接口

        # 查询推理镜像模板

        # @param request: Request instance for DescribeInferTemplates.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeInferTemplatesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeInferTemplatesResponse`
        def DescribeInferTemplates(request)
          body = send_request('DescribeInferTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeInferTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取打分模板输入提示

        # @param request: Request instance for DescribeJudgeTemplateHints.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeJudgeTemplateHintsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeJudgeTemplateHintsResponse`
        def DescribeJudgeTemplateHints(request)
          body = send_request('DescribeJudgeTemplateHints', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeJudgeTemplateHintsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取评测后单条评测数据集内容

        # @param request: Request instance for DescribeJudgedDatum.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeJudgedDatumRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeJudgedDatumResponse`
        def DescribeJudgedDatum(request)
          body = send_request('DescribeJudgedDatum', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeJudgedDatumResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取单条评测结果详情

        # @param request: Request instance for DescribeJudgedDatumScoringDetail.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeJudgedDatumScoringDetailRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeJudgedDatumScoringDetailResponse`
        def DescribeJudgedDatumScoringDetail(request)
          body = send_request('DescribeJudgedDatumScoringDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeJudgedDatumScoringDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 模型评测第三方API连通性测试

        # @param request: Request instance for DescribeLLMAPIConnectivity.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeLLMAPIConnectivityRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeLLMAPIConnectivityResponse`
        def DescribeLLMAPIConnectivity(request)
          body = send_request('DescribeLLMAPIConnectivity', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLLMAPIConnectivityResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取该子用户上一次的模型对比情况，包括所选的任务，以及对应任务包含的模型、CFS评测集/开源数据集

        # @param request: Request instance for DescribeLatestComparisonEvaluations.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeLatestComparisonEvaluationsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeLatestComparisonEvaluationsResponse`
        def DescribeLatestComparisonEvaluations(request)
          body = send_request('DescribeLatestComparisonEvaluations', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLatestComparisonEvaluationsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取任务式建模训练任务，Notebook，在线服务和批量预测任务的日志API

        # @param request: Request instance for DescribeLogs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeLogsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeLogsResponse`
        def DescribeLogs(request)
          body = send_request('DescribeLogs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLogsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询模型优化任务详情

        # @param request: Request instance for DescribeModelAccelerateTask.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeModelAccelerateTaskRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeModelAccelerateTaskResponse`
        def DescribeModelAccelerateTask(request)
          body = send_request('DescribeModelAccelerateTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeModelAccelerateTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 模型加速之后的模型版本列表

        # @param request: Request instance for DescribeModelAccelerateVersions.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeModelAccelerateVersionsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeModelAccelerateVersionsResponse`
        def DescribeModelAccelerateVersions(request)
          body = send_request('DescribeModelAccelerateVersions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeModelAccelerateVersionsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询单个服务

        # @param request: Request instance for DescribeModelService.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceResponse`
        def DescribeModelService(request)
          body = send_request('DescribeModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeModelServiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 展示服务的调用信息

        # @param request: Request instance for DescribeModelServiceCallInfo.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceCallInfoRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceCallInfoResponse`
        def DescribeModelServiceCallInfo(request)
          body = send_request('DescribeModelServiceCallInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeModelServiceCallInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询单个服务组

        # @param request: Request instance for DescribeModelServiceGroup.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceGroupRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceGroupResponse`
        def DescribeModelServiceGroup(request)
          body = send_request('DescribeModelServiceGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeModelServiceGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列举在线推理服务组

        # @param request: Request instance for DescribeModelServiceGroups.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceGroupsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceGroupsResponse`
        def DescribeModelServiceGroups(request)
          body = send_request('DescribeModelServiceGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeModelServiceGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 用于查询模型服务能否开启热更新

        # @param request: Request instance for DescribeModelServiceHotUpdated.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceHotUpdatedRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeModelServiceHotUpdatedResponse`
        def DescribeModelServiceHotUpdated(request)
          body = send_request('DescribeModelServiceHotUpdated', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeModelServiceHotUpdatedResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # DescribeMountInstance

        # @param request: Request instance for DescribeMountInstance.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeMountInstanceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeMountInstanceResponse`
        def DescribeMountInstance(request)
          body = send_request('DescribeMountInstance', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMountInstanceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 非数据源挂载时获取实例列表

        # @param request: Request instance for DescribeMountInstances.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeMountInstancesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeMountInstancesResponse`
        def DescribeMountInstances(request)
          body = send_request('DescribeMountInstances', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMountInstancesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取挂载限制列表

        # @param request: Request instance for DescribeMountLimits.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeMountLimitsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeMountLimitsResponse`
        def DescribeMountLimits(request)
          body = send_request('DescribeMountLimits', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMountLimitsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # Notebook详情

        # @param request: Request instance for DescribeNotebook.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeNotebookRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeNotebookResponse`
        def DescribeNotebook(request)
          body = send_request('DescribeNotebook', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeNotebookResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # Notebook列表

        # @param request: Request instance for DescribeNotebooks.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeNotebooksRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeNotebooksResponse`
        def DescribeNotebooks(request)
          body = send_request('DescribeNotebooks', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeNotebooksResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取客观评测详情

        # @param request: Request instance for DescribeObjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationResponse`
        def DescribeObjectiveEvaluation(request)
          body = send_request('DescribeObjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeObjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取客观评测草稿

        # @param request: Request instance for DescribeObjectiveEvaluationDraft.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationDraftRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationDraftResponse`
        def DescribeObjectiveEvaluationDraft(request)
          body = send_request('DescribeObjectiveEvaluationDraft', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeObjectiveEvaluationDraftResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取自动评测整体指标

        # @param request: Request instance for DescribeObjectiveEvaluationMetrics.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationMetricsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationMetricsResponse`
        def DescribeObjectiveEvaluationMetrics(request)
          body = send_request('DescribeObjectiveEvaluationMetrics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeObjectiveEvaluationMetricsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取客观评测模型推理输出

        # @param request: Request instance for DescribeObjectiveEvaluationOutputs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationOutputsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationOutputsResponse`
        def DescribeObjectiveEvaluationOutputs(request)
          body = send_request('DescribeObjectiveEvaluationOutputs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeObjectiveEvaluationOutputsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取客观评测推理进度

        # @param request: Request instance for DescribeObjectiveEvaluationProgress.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationProgressRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationProgressResponse`
        def DescribeObjectiveEvaluationProgress(request)
          body = send_request('DescribeObjectiveEvaluationProgress', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeObjectiveEvaluationProgressResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取自动评测复用已有结果的 execution 候选

        # @param request: Request instance for DescribeObjectiveEvaluationReuseCandidates.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationReuseCandidatesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationReuseCandidatesResponse`
        def DescribeObjectiveEvaluationReuseCandidates(request)
          body = send_request('DescribeObjectiveEvaluationReuseCandidates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeObjectiveEvaluationReuseCandidatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取客观评测任务列表

        # @param request: Request instance for DescribeObjectiveEvaluations.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeObjectiveEvaluationsResponse`
        def DescribeObjectiveEvaluations(request)
          body = send_request('DescribeObjectiveEvaluations', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeObjectiveEvaluationsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取性能评测详情

        # @param request: Request instance for DescribePerformanceEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationResponse`
        def DescribePerformanceEvaluation(request)
          body = send_request('DescribePerformanceEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePerformanceEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取性能评测任务列表

        # @param request: Request instance for DescribePerformanceEvaluationList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationListResponse`
        def DescribePerformanceEvaluationList(request)
          body = send_request('DescribePerformanceEvaluationList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePerformanceEvaluationListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取性能评测整体结果

        # @param request: Request instance for DescribePerformanceEvaluationMetrics.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationMetricsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationMetricsResponse`
        def DescribePerformanceEvaluationMetrics(request)
          body = send_request('DescribePerformanceEvaluationMetrics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePerformanceEvaluationMetricsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取性能评测结果下载链接

        # @param request: Request instance for DescribePerformanceEvaluationOutputs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationOutputsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationOutputsResponse`
        def DescribePerformanceEvaluationOutputs(request)
          body = send_request('DescribePerformanceEvaluationOutputs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePerformanceEvaluationOutputsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取性能评测复用已有结果的执行记录候选结果

        # @param request: Request instance for DescribePerformanceEvaluationReuseCandidates.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationReuseCandidatesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribePerformanceEvaluationReuseCandidatesResponse`
        def DescribePerformanceEvaluationReuseCandidates(request)
          body = send_request('DescribePerformanceEvaluationReuseCandidates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePerformanceEvaluationReuseCandidatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询平台镜像信息

        # @param request: Request instance for DescribePlatformImages.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribePlatformImagesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribePlatformImagesResponse`
        def DescribePlatformImages(request)
          body = send_request('DescribePlatformImages', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePlatformImagesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于查询内置镜像列表

        # @param request: Request instance for DescribePresetImageList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribePresetImageListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribePresetImageListResponse`
        def DescribePresetImageList(request)
          body = send_request('DescribePresetImageList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePresetImageListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 公共算法版本列表

        # @param request: Request instance for DescribePublicAlgoVersionList.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribePublicAlgoVersionListRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribePublicAlgoVersionListResponse`
        def DescribePublicAlgoVersionList(request)
          body = send_request('DescribePublicAlgoVersionList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePublicAlgoVersionListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取角色详情

        # @param request: Request instance for DescribeRole.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeRoleRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeRoleResponse`
        def DescribeRole(request)
          body = send_request('DescribeRole', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeRoleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取角色下已授权的用户列表

        # @param request: Request instance for DescribeRoleUsers.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeRoleUsersRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeRoleUsersResponse`
        def DescribeRoleUsers(request)
          body = send_request('DescribeRoleUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeRoleUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取角色列表

        # @param request: Request instance for DescribeRoles.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeRolesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeRolesResponse`
        def DescribeRoles(request)
          body = send_request('DescribeRoles', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeRolesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取打分页面的信息

        # @param request: Request instance for DescribeScoringDetail.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeScoringDetailRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeScoringDetailResponse`
        def DescribeScoringDetail(request)
          body = send_request('DescribeScoringDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeScoringDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量查询子账号Linux用户信息

        # @param request: Request instance for DescribeSubAccountLinuxUserInfos.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeSubAccountLinuxUserInfosRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeSubAccountLinuxUserInfosResponse`
        def DescribeSubAccountLinuxUserInfos(request)
          body = send_request('DescribeSubAccountLinuxUserInfos', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSubAccountLinuxUserInfosResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取主观评测详情

        # @param request: Request instance for DescribeSubjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeSubjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeSubjectiveEvaluationResponse`
        def DescribeSubjectiveEvaluation(request)
          body = send_request('DescribeSubjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSubjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取主观评测模型推理输出

        # @param request: Request instance for DescribeSubjectiveEvaluationOutputs.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeSubjectiveEvaluationOutputsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeSubjectiveEvaluationOutputsResponse`
        def DescribeSubjectiveEvaluationOutputs(request)
          body = send_request('DescribeSubjectiveEvaluationOutputs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSubjectiveEvaluationOutputsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取主观评测推理进度接口

        # @param request: Request instance for DescribeSubjectiveEvaluationProgress.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeSubjectiveEvaluationProgressRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeSubjectiveEvaluationProgressResponse`
        def DescribeSubjectiveEvaluationProgress(request)
          body = send_request('DescribeSubjectiveEvaluationProgress', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSubjectiveEvaluationProgressResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取主观评测任务列表

        # @param request: Request instance for DescribeSubjectiveEvaluations.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeSubjectiveEvaluationsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeSubjectiveEvaluationsResponse`
        def DescribeSubjectiveEvaluations(request)
          body = send_request('DescribeSubjectiveEvaluations', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSubjectiveEvaluationsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询模型版本

        # @param request: Request instance for DescribeTrainingModelVersion.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeTrainingModelVersionRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeTrainingModelVersionResponse`
        def DescribeTrainingModelVersion(request)
          body = send_request('DescribeTrainingModelVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTrainingModelVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 模型版本列表

        # @param request: Request instance for DescribeTrainingModelVersions.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeTrainingModelVersionsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeTrainingModelVersionsResponse`
        def DescribeTrainingModelVersions(request)
          body = send_request('DescribeTrainingModelVersions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTrainingModelVersionsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 训练任务详情

        # @param request: Request instance for DescribeTrainingTask.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeTrainingTaskRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeTrainingTaskResponse`
        def DescribeTrainingTask(request)
          body = send_request('DescribeTrainingTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTrainingTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取单个训练任务实例的登录链接

        # @param request: Request instance for DescribeTrainingTaskPodUrl.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeTrainingTaskPodUrlRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeTrainingTaskPodUrlResponse`
        def DescribeTrainingTaskPodUrl(request)
          body = send_request('DescribeTrainingTaskPodUrl', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTrainingTaskPodUrlResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 训练任务pod列表

        # @param request: Request instance for DescribeTrainingTaskPods.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeTrainingTaskPodsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeTrainingTaskPodsResponse`
        def DescribeTrainingTaskPods(request)
          body = send_request('DescribeTrainingTaskPods', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTrainingTaskPodsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 训练任务列表

        # @param request: Request instance for DescribeTrainingTasks.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeTrainingTasksRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeTrainingTasksResponse`
        def DescribeTrainingTasks(request)
          body = send_request('DescribeTrainingTasks', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTrainingTasksResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取已上传文件解析后的指标配置

        # @param request: Request instance for DescribeUploadedAggregatedMetricsConfig.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeUploadedAggregatedMetricsConfigRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeUploadedAggregatedMetricsConfigResponse`
        def DescribeUploadedAggregatedMetricsConfig(request)
          body = send_request('DescribeUploadedAggregatedMetricsConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUploadedAggregatedMetricsConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取已上传的聚合指标配置文件

        # @param request: Request instance for DescribeUploadedAggregatedMetricsFiles.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeUploadedAggregatedMetricsFilesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeUploadedAggregatedMetricsFilesResponse`
        def DescribeUploadedAggregatedMetricsFiles(request)
          body = send_request('DescribeUploadedAggregatedMetricsFiles', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUploadedAggregatedMetricsFilesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取已上传文件解析后的指标配置

        # @param request: Request instance for DescribeUploadedDatasetMetricsConfig.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeUploadedDatasetMetricsConfigRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeUploadedDatasetMetricsConfigResponse`
        def DescribeUploadedDatasetMetricsConfig(request)
          body = send_request('DescribeUploadedDatasetMetricsConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUploadedDatasetMetricsConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取已上传的指标配置文件

        # @param request: Request instance for DescribeUploadedDatasetMetricsFiles.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeUploadedDatasetMetricsFilesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeUploadedDatasetMetricsFilesResponse`
        def DescribeUploadedDatasetMetricsFiles(request)
          body = send_request('DescribeUploadedDatasetMetricsFiles', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUploadedDatasetMetricsFilesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作空间详情

        # @param request: Request instance for DescribeWorkspace.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeWorkspaceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeWorkspaceResponse`
        def DescribeWorkspace(request)
          body = send_request('DescribeWorkspace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWorkspaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询空间成员列表

        # @param request: Request instance for DescribeWorkspaceMembers.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeWorkspaceMembersRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeWorkspaceMembersResponse`
        def DescribeWorkspaceMembers(request)
          body = send_request('DescribeWorkspaceMembers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWorkspaceMembersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # ## DescribeWorkspaceQuotaUsage 接口文档

        # ### 接口描述
        # 查询工作空间配额用量信息。该接口用于查询指定工作空间下某个子账号的配额使用情况，支持多种配额类型（CBS存储配额、Notebook开发机数量配额、托管按量资源规格限制）。

        # ### 错误码

        # | 错误码 | 说明 |
        # |--------|------|
        # | InvalidParameterValue | 参数值无效（如必填参数为空、QuotaType不在枚举范围内） |
        # | FailedOperation.QueryDatabaseFail | 数据库查询失败 |

        # ### 示例

        # **请求示例**：
        # ```json
        # {
        #   "QuotaType": "Notebook",
        #   "SupervisorUin": "100012345678",
        #   "SupervisorSubUin": "100012345679",
        #   "TiProjectId": "ti-proj-123456"
        # }
        # ```

        # **响应示例**：
        # ```json
        # {
        #   "QuotaType": "Notebook",
        #   "QuotaEnabled": true,
        #   "TotalQuota": 10,
        #   "UsedQuota": 3,
        # }
        # ```

        # @param request: Request instance for DescribeWorkspaceQuotaUsage.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeWorkspaceQuotaUsageRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeWorkspaceQuotaUsageResponse`
        def DescribeWorkspaceQuotaUsage(request)
          body = send_request('DescribeWorkspaceQuotaUsage', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWorkspaceQuotaUsageResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # # DescribeWorkspaceQuotas 接口文档

        # ## 接口描述

        # 查询指定工作空间下的配额配置和配额列表。该接口用于获取主账号在某个工作空间下的配额管理配置，包括是否启用配额管理、默认配额值以及针对子账号或用户组的具体配额分配情况。

        # 支持三种配额类型：
        # - **CBS**：CBS存储配额管理
        # - **Notebook**：开发机数量配额管理
        # - **PostPaySpec**：托管按量资源规格限制



        # ## 请求参数

        # ### 公共参数（HTTP Header）
        # | 参数名 | 类型 | 必填 | 描述 |
        # |--------|------|------|------|
        # | X-TC-Uin | string | 是 | 主账号Uin |
        # | X-TC-ProjectId | uint32 | 是 | 工作空间ID |

        # ### 请求体参数
        # | 参数名 | 类型 | 必填 | 描述 |
        # |--------|------|------|------|
        # | QuotaType | string | 是 | 配额类型，可选值：<br>- `CBS`：CBS存储配额<br>- `Notebook`：开发机数量配额<br>- `PostPaySpec`：托管按量资源规格限制 |

        # ## 响应参数

        # | 参数名 | 类型 | 描述 |
        # |--------|------|------|
        # | QuotaType | string | 配额类型 |
        # | QuotaEnabled | bool | 是否启用配额管理功能 |
        # | DefaultQuota | WorkspaceQuota | 默认配额配置（当QuotaEnabled为false时为空对象） |
        # | Quotas | ][WorkspaceQuota | 配额列表，包含所有子账号或用户组的配额配置（仅当QuotaEnabled为true时返回） |

        # ### WorkspaceQuota

        # | 参数名 | 类型 | 描述 |
        # |--------|------|------|
        # | Id | string | 配额ID，格式：<br>- 用户配额：`{quota_type}-{uin}-{subuin}-{TiProjectId}`<br>- 用户组配额：`{quota_type}-{uin}-{groupid}-{TiProjectId}`<br>- 默认配额：`{quota_type}-{uin}-default-{TiProjectId}` |
        # | QuotaType | string | 配额类型 |
        # | Uin | string | 主账号Uin |
        # | SubUin | string | 子账号Uin（当TargetType为USER时有值） |
        # | SubUinName | string | 子账号名称（当TargetType为USER时有值） |
        # | QuotaValue | uint32 | 配额值：<br>- CBS：容量（GiB），默认100，范围10-10000<br>- Notebook：数量（个），默认1，范围1-999<br>- PostPaySpec：无意义，关注QuotaData字段 |
        # | QuotaData | []string | 配额数据（JSON数组格式）：<br>- 当QuotaType为PostPaySpec时，存储允许使用的规格ID列表 |
        # | TargetType | string | 配额目标类型：<br>- `USER`：用户配额<br>- `USER_GROUP`：用户组配额 |
        # | GroupId | string | 用户组ID（当TargetType为USER_GROUP时有值） |
        # | GroupName | string | 用户组名称（当TargetType为USER_GROUP时有值） |
        # | TiProjectId | string | 工作空间ID |

        # ## 业务逻辑

        # 1. **参数校验**：验证QuotaType参数是否合法
        # 2. **查询配额配置**：根据主账号Uin、工作空间ID和配额类型查询配额配置
        # 3. **配置不存在**：
        #    - 返回系统默认的配额启用状态和默认配额值
        #    - CBS默认启用，默认值100GiB
        #    - Notebook默认启用，默认值1个
        #    - PostPaySpec默认不启用
        # 4. **配置存在但未启用**：
        #    - QuotaEnabled返回false
        #    - DefaultQuota返回空对象
        #    - Quotas不返回
        # 5. **配置存在且已启用**：
        #    - QuotaEnabled返回true
        #    - DefaultQuota返回配置的默认配额值
        #    - Quotas返回所有子账号或用户组的配额列表
        #    - 自动反序列化QuotaData字段（JSON数组）

        # ## 使用场景

        # 1. **配额管理页面初始化**：获取当前工作空间的配额配置状态
        # 2. **配额列表展示**：展示所有子账号或用户组的配额分配情况
        # 3. **配额编辑前查询**：在修改配额前获取当前配置
        # 4. **权限控制判断**：判断是否启用了配额管理功能

        # ## 错误码

        # | 错误码 | 描述 | 解决方案 |
        # |--------|------|----------|
        # | InvalidParameterValue | 参数值错误 | 检查QuotaType参数是否为合法值（CBS/Notebook/PostPaySpec） |
        # | FailedOperation.QueryDatabaseFail | 数据库查询失败 | 稍后重试或联系管理员 |

        # ## 请求示例

        # ```json
        # {
        #   "QuotaType": "CBS"
        # }
        # ```

        # **HTTP Header:**
        # ```
        # X-TC-Uin: 100012345678
        # X-TC-ProjectId: 123456
        # ```

        # ## 响应示例

        # ### 示例1：配额已启用且有配额列表

        # ```json
        # {
        #   "QuotaType": "CBS",
        #   "QuotaEnabled": true,
        #   "DefaultQuota": {
        #     "Id": "CBS-100012345678-default-123456",
        #     "QuotaType": "CBS",
        #     "Uin": "100012345678",
        #     "SubUin": "",
        #     "SubUinName": "",
        #     "QuotaValue": 100,
        #     "QuotaData": [],
        #     "TargetType": "",
        #     "GroupId": "",
        #     "GroupName": "",
        #     "TiProjectId": "123456"
        #   },
        #   "Quotas": [
        #     {
        #       "Id": "CBS-100012345678-100012345679-123456",
        #       "QuotaType": "CBS",
        #       "Uin": "100012345678",
        #       "SubUin": "100012345679",
        #       "SubUinName": "张三",
        #       "QuotaValue": 200,
        #       "QuotaData": [],
        #       "TargetType": "USER",
        #       "GroupId": "",
        #       "GroupName": "",
        #       "TiProjectId": "123456"
        #     },
        #     {
        #       "Id": "CBS-100012345678-group001-123456",
        #       "QuotaType": "CBS",
        #       "Uin": "100012345678",
        #       "SubUin": "",
        #       "SubUinName": "",
        #       "QuotaValue": 500,
        #       "QuotaData": [],
        #       "TargetType": "USER_GROUP",
        #       "GroupId": "group001",
        #       "GroupName": "开发组",
        #       "TiProjectId": "123456"
        #     }
        #   ]
        # }
        # ```

        # ### 示例2：配额未启用

        # ```json
        # {
        #   "QuotaType": "PostPaySpec",
        #   "QuotaEnabled": false,
        #   "DefaultQuota": {},
        #   "Quotas": []
        # }
        # ```

        # ### 示例3：PostPaySpec类型配额（带QuotaData）

        # ```json
        # {
        #   "QuotaType": "PostPaySpec",
        #   "QuotaEnabled": true,
        #   "DefaultQuota": {
        #     "Id": "PostPaySpec-100012345678-default-123456",
        #     "QuotaType": "PostPaySpec",
        #     "Uin": "100012345678",
        #     "SubUin": "",
        #     "SubUinName": "",
        #     "QuotaValue": 0,
        #     "QuotaData": ["spec-001", "spec-002", "spec-003"],
        #     "TargetType": "",
        #     "GroupId": "",
        #     "GroupName": "",
        #     "TiProjectId": "123456"
        #   },
        #   "Quotas": [
        #     {
        #       "Id": "PostPaySpec-100012345678-100012345679-123456",
        #       "QuotaType": "PostPaySpec",
        #       "Uin": "100012345678",
        #       "SubUin": "100012345679",
        #       "SubUinName": "李四",
        #       "QuotaValue": 0,
        #       "QuotaData": ["spec-001", "spec-002"],
        #       "TargetType": "USER",
        #       "GroupId": "",
        #       "GroupName": "",
        #       "TiProjectId": "123456"
        #     }
        #   ]
        # }
        # ```

        # ## 注意事项

        # 1. **配额继承规则**：
        #    - 如果子账号或用户组没有单独配置配额，则使用DefaultQuota的值
        #    - 用户组配额优先级高于默认配额，用户配额优先级最高

        # 2. **QuotaData字段**：
        #    - 仅在QuotaType为PostPaySpec时有实际意义
        #    - 存储的是允许使用的规格ID列表
        #    - 其他类型的配额该字段为空数组

        # 3. **TargetType字段**：
        #    - DefaultQuota的TargetType为空字符串
        #    - Quotas列表中的每个配额都有明确的TargetType

        # 4. **配额值单位**：
        #    - CBS配额：GiB（1 GiB = 1024 MiB）
        #    - Notebook配额：个数

        # 5. **性能优化**：
        #    - 接口会一次性返回所有配额列表，避免多次查询
        #    - 建议前端做好缓存，减少重复请求

        # @param request: Request instance for DescribeWorkspaceQuotas.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeWorkspaceQuotasRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeWorkspaceQuotasResponse`
        def DescribeWorkspaceQuotas(request)
          body = send_request('DescribeWorkspaceQuotas', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWorkspaceQuotasResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作空间列表

        # @param request: Request instance for DescribeWorkspaces.
        # @type request: :class:`Tencentcloud::tione::V20211111::DescribeWorkspacesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DescribeWorkspacesResponse`
        def DescribeWorkspaces(request)
          body = send_request('DescribeWorkspaces', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWorkspacesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 释放资源组节点; 适用场景：运行中和异常状态的节点

        # @param request: Request instance for DestroyBillingResource.
        # @type request: :class:`Tencentcloud::tione::V20211111::DestroyBillingResourceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::DestroyBillingResourceResponse`
        def DestroyBillingResource(request)
          body = send_request('DestroyBillingResource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DestroyBillingResourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 开启CLS日志投递

        # @param request: Request instance for EnableTrainingTaskClsConfig.
        # @type request: :class:`Tencentcloud::tione::V20211111::EnableTrainingTaskClsConfigRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::EnableTrainingTaskClsConfigResponse`
        def EnableTrainingTaskClsConfig(request)
          body = send_request('EnableTrainingTaskClsConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = EnableTrainingTaskClsConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 编辑基线标准

        # @param request: Request instance for ModifyBaseline.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBaselineRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBaselineResponse`
        def ModifyBaseline(request)
          body = send_request('ModifyBaseline', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBaselineResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新资源组名称以及标签绑定

        # @param request: Request instance for ModifyBillingResourceGroup.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupResponse`
        def ModifyBillingResourceGroup(request)
          body = send_request('ModifyBillingResourceGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBillingResourceGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改资源组关联的工作空间列表

        # @param request: Request instance for ModifyBillingResourceGroupAttachedWorkspaces.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupAttachedWorkspacesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupAttachedWorkspacesResponse`
        def ModifyBillingResourceGroupAttachedWorkspaces(request)
          body = send_request('ModifyBillingResourceGroupAttachedWorkspaces', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBillingResourceGroupAttachedWorkspacesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新第三方资源组独立容器网络配置

        # @param request: Request instance for ModifyBillingResourceGroupContainerNetwork.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupContainerNetworkRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupContainerNetworkResponse`
        def ModifyBillingResourceGroupContainerNetwork(request)
          body = send_request('ModifyBillingResourceGroupContainerNetwork', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBillingResourceGroupContainerNetworkResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新资源组可用模块

        # @param request: Request instance for ModifyBillingResourceGroupEnableModels.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupEnableModelsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupEnableModelsResponse`
        def ModifyBillingResourceGroupEnableModels(request)
          body = send_request('ModifyBillingResourceGroupEnableModels', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBillingResourceGroupEnableModelsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新是否热备资源组

        # @param request: Request instance for ModifyBillingResourceGroupHotBackup.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupHotBackupRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupHotBackupResponse`
        def ModifyBillingResourceGroupHotBackup(request)
          body = send_request('ModifyBillingResourceGroupHotBackup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBillingResourceGroupHotBackupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新资源组预设资源

        # @param request: Request instance for ModifyBillingResourceGroupPresetResource.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupPresetResourceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupPresetResourceResponse`
        def ModifyBillingResourceGroupPresetResource(request)
          body = send_request('ModifyBillingResourceGroupPresetResource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBillingResourceGroupPresetResourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改资源组配额

        # @param request: Request instance for ModifyBillingResourceGroupQuota.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupQuotaRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupQuotaResponse`
        def ModifyBillingResourceGroupQuota(request)
          body = send_request('ModifyBillingResourceGroupQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBillingResourceGroupQuotaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新资源组资源出借范围、调度策略、回收策略

        # @param request: Request instance for ModifyBillingResourceGroupScheduleStrategy.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupScheduleStrategyRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupScheduleStrategyResponse`
        def ModifyBillingResourceGroupScheduleStrategy(request)
          body = send_request('ModifyBillingResourceGroupScheduleStrategy', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBillingResourceGroupScheduleStrategyResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改资源组空间内编辑开关

        # @param request: Request instance for ModifyBillingResourceGroupSpaceEditEnabled.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupSpaceEditEnabledRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyBillingResourceGroupSpaceEditEnabledResponse`
        def ModifyBillingResourceGroupSpaceEditEnabled(request)
          body = send_request('ModifyBillingResourceGroupSpaceEditEnabled', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBillingResourceGroupSpaceEditEnabledResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 编辑待评测模型服务配置；按供应商编辑与单独编辑模型互斥，Supplier 与 ModelInfo 必须且只能填写一个

        # @param request: Request instance for ModifyEvaluationModelInfo.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyEvaluationModelInfoRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyEvaluationModelInfoResponse`
        def ModifyEvaluationModelInfo(request)
          body = send_request('ModifyEvaluationModelInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyEvaluationModelInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 编辑评测项

        # @param request: Request instance for ModifyEvaluationSet.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyEvaluationSetRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyEvaluationSetResponse`
        def ModifyEvaluationSet(request)
          body = send_request('ModifyEvaluationSet', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyEvaluationSetResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 编辑评测模板

        # @param request: Request instance for ModifyEvaluationTemplate.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyEvaluationTemplateRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyEvaluationTemplateResponse`
        def ModifyEvaluationTemplate(request)
          body = send_request('ModifyEvaluationTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyEvaluationTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 用于更新模型服务

        # @param request: Request instance for ModifyModelService.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyModelServiceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyModelServiceResponse`
        def ModifyModelService(request)
          body = send_request('ModifyModelService', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyModelServiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改一个 AuthToken

        # @param request: Request instance for ModifyModelServiceAuthToken.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyModelServiceAuthTokenRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyModelServiceAuthTokenResponse`
        def ModifyModelServiceAuthToken(request)
          body = send_request('ModifyModelServiceAuthToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyModelServiceAuthTokenResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改服务鉴权配置

        # @param request: Request instance for ModifyModelServiceAuthorization.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyModelServiceAuthorizationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyModelServiceAuthorizationResponse`
        def ModifyModelServiceAuthorization(request)
          body = send_request('ModifyModelServiceAuthorization', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyModelServiceAuthorizationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改Notebook

        # @param request: Request instance for ModifyNotebook.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyNotebookRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyNotebookResponse`
        def ModifyNotebook(request)
          body = send_request('ModifyNotebook', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyNotebookResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改Notebook标签

        # @param request: Request instance for ModifyNotebookTags.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyNotebookTagsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyNotebookTagsResponse`
        def ModifyNotebookTags(request)
          body = send_request('ModifyNotebookTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyNotebookTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 编辑客观评测接口

        # @param request: Request instance for ModifyObjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyObjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyObjectiveEvaluationResponse`
        def ModifyObjectiveEvaluation(request)
          body = send_request('ModifyObjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyObjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改评测整体指标权重

        # @param request: Request instance for ModifyObjectiveEvaluationMetricsWeights.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyObjectiveEvaluationMetricsWeightsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyObjectiveEvaluationMetricsWeightsResponse`
        def ModifyObjectiveEvaluationMetricsWeights(request)
          body = send_request('ModifyObjectiveEvaluationMetricsWeights', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyObjectiveEvaluationMetricsWeightsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改客观评测名称

        # @param request: Request instance for ModifyObjectiveEvaluationName.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyObjectiveEvaluationNameRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyObjectiveEvaluationNameResponse`
        def ModifyObjectiveEvaluationName(request)
          body = send_request('ModifyObjectiveEvaluationName', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyObjectiveEvaluationNameResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改客观评测任务标签

        # @param request: Request instance for ModifyObjevalTags.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyObjevalTagsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyObjevalTagsResponse`
        def ModifyObjevalTags(request)
          body = send_request('ModifyObjevalTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyObjevalTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改性能评测接口

        # @param request: Request instance for ModifyPerformanceEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyPerformanceEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyPerformanceEvaluationResponse`
        def ModifyPerformanceEvaluation(request)
          body = send_request('ModifyPerformanceEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPerformanceEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 编辑性能评测任务最终指标配置

        # @param request: Request instance for ModifyPerformanceEvaluationConclusionConfig.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyPerformanceEvaluationConclusionConfigRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyPerformanceEvaluationConclusionConfigResponse`
        def ModifyPerformanceEvaluationConclusionConfig(request)
          body = send_request('ModifyPerformanceEvaluationConclusionConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPerformanceEvaluationConclusionConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改自定义角色

        # @param request: Request instance for ModifyRole.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyRoleRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyRoleResponse`
        def ModifyRole(request)
          body = send_request('ModifyRole', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyRoleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改自定义角色的权限规则

        # @param request: Request instance for ModifyRoleAccessRules.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyRoleAccessRulesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyRoleAccessRulesResponse`
        def ModifyRoleAccessRules(request)
          body = send_request('ModifyRoleAccessRules', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyRoleAccessRulesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改角色下用户的授权状态

        # @param request: Request instance for ModifyRoleUserGrant.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyRoleUserGrantRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyRoleUserGrantResponse`
        def ModifyRoleUserGrant(request)
          body = send_request('ModifyRoleUserGrant', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyRoleUserGrantResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新推理服务组流量分配

        # @param request: Request instance for ModifyServiceGroupWeights.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyServiceGroupWeightsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyServiceGroupWeightsResponse`
        def ModifyServiceGroupWeights(request)
          body = send_request('ModifyServiceGroupWeights', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyServiceGroupWeightsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改主观评测任务标签

        # @param request: Request instance for ModifySubevalTags.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifySubevalTagsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifySubevalTagsResponse`
        def ModifySubevalTags(request)
          body = send_request('ModifySubevalTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySubevalTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 编辑主观评测接口

        # @param request: Request instance for ModifySubjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifySubjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifySubjectiveEvaluationResponse`
        def ModifySubjectiveEvaluation(request)
          body = send_request('ModifySubjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySubjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改主观评测名称

        # @param request: Request instance for ModifySubjectiveEvaluationName.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifySubjectiveEvaluationNameRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifySubjectiveEvaluationNameResponse`
        def ModifySubjectiveEvaluationName(request)
          body = send_request('ModifySubjectiveEvaluationName', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySubjectiveEvaluationNameResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新训练任务的调度策略

        # @param request: Request instance for ModifyTrainingTaskSchedulingPolicy.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyTrainingTaskSchedulingPolicyRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyTrainingTaskSchedulingPolicyResponse`
        def ModifyTrainingTaskSchedulingPolicy(request)
          body = send_request('ModifyTrainingTaskSchedulingPolicy', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyTrainingTaskSchedulingPolicyResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新用户授权

        # @param request: Request instance for ModifyUserGrant.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyUserGrantRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyUserGrantResponse`
        def ModifyUserGrant(request)
          body = send_request('ModifyUserGrant', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyUserGrantResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新空间用户列表

        # @param request: Request instance for ModifyWorkspaceMembers.
        # @type request: :class:`Tencentcloud::tione::V20211111::ModifyWorkspaceMembersRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ModifyWorkspaceMembersResponse`
        def ModifyWorkspaceMembers(request)
          body = send_request('ModifyWorkspaceMembers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyWorkspaceMembersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 上报训练自定义指标

        # @param request: Request instance for PushTrainingMetrics.
        # @type request: :class:`Tencentcloud::tione::V20211111::PushTrainingMetricsRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::PushTrainingMetricsResponse`
        def PushTrainingMetrics(request)
          body = send_request('PushTrainingMetrics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = PushTrainingMetricsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 释放按量计费的纳管节点

        # @param request: Request instance for ReleaseBillingPostpaidSWInstances.
        # @type request: :class:`Tencentcloud::tione::V20211111::ReleaseBillingPostpaidSWInstancesRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::ReleaseBillingPostpaidSWInstancesResponse`
        def ReleaseBillingPostpaidSWInstances(request)
          body = send_request('ReleaseBillingPostpaidSWInstances', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ReleaseBillingPostpaidSWInstancesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 启动Notebook

        # @param request: Request instance for StartNotebook.
        # @type request: :class:`Tencentcloud::tione::V20211111::StartNotebookRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::StartNotebookResponse`
        def StartNotebook(request)
          body = send_request('StartNotebook', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StartNotebookResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 启动模型训练任务

        # @param request: Request instance for StartTrainingTask.
        # @type request: :class:`Tencentcloud::tione::V20211111::StartTrainingTaskRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::StartTrainingTaskResponse`
        def StartTrainingTask(request)
          body = send_request('StartTrainingTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StartTrainingTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 停止模型加速任务

        # @param request: Request instance for StopModelAccelerateTask.
        # @type request: :class:`Tencentcloud::tione::V20211111::StopModelAccelerateTaskRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::StopModelAccelerateTaskResponse`
        def StopModelAccelerateTask(request)
          body = send_request('StopModelAccelerateTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopModelAccelerateTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 停止Notebook

        # @param request: Request instance for StopNotebook.
        # @type request: :class:`Tencentcloud::tione::V20211111::StopNotebookRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::StopNotebookResponse`
        def StopNotebook(request)
          body = send_request('StopNotebook', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopNotebookResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 停止客观评测接口

        # @param request: Request instance for StopObjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::StopObjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::StopObjectiveEvaluationResponse`
        def StopObjectiveEvaluation(request)
          body = send_request('StopObjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopObjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 停止性能评测接口

        # @param request: Request instance for StopPerformanceEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::StopPerformanceEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::StopPerformanceEvaluationResponse`
        def StopPerformanceEvaluation(request)
          body = send_request('StopPerformanceEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopPerformanceEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 停止主观评测接口

        # @param request: Request instance for StopSubjectiveEvaluation.
        # @type request: :class:`Tencentcloud::tione::V20211111::StopSubjectiveEvaluationRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::StopSubjectiveEvaluationResponse`
        def StopSubjectiveEvaluation(request)
          body = send_request('StopSubjectiveEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopSubjectiveEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 停止模型训练任务

        # @param request: Request instance for StopTrainingTask.
        # @type request: :class:`Tencentcloud::tione::V20211111::StopTrainingTaskRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::StopTrainingTaskResponse`
        def StopTrainingTask(request)
          body = send_request('StopTrainingTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopTrainingTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对在线服务的回复进行打分

        # @param request: Request instance for SubmitEvaluationScore.
        # @type request: :class:`Tencentcloud::tione::V20211111::SubmitEvaluationScoreRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::SubmitEvaluationScoreResponse`
        def SubmitEvaluationScore(request)
          body = send_request('SubmitEvaluationScore', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = SubmitEvaluationScoreResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新数据源

        # @param request: Request instance for UpdateDataSource.
        # @type request: :class:`Tencentcloud::tione::V20211111::UpdateDataSourceRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::UpdateDataSourceResponse`
        def UpdateDataSource(request)
          body = send_request('UpdateDataSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateDataSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建挂载限制

        # @param request: Request instance for UpdateMountLimit.
        # @type request: :class:`Tencentcloud::tione::V20211111::UpdateMountLimitRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::UpdateMountLimitResponse`
        def UpdateMountLimit(request)
          body = send_request('UpdateMountLimit', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateMountLimitResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新子账号Linux用户信息

        # @param request: Request instance for UpdateSubAccountLinuxUserInfo.
        # @type request: :class:`Tencentcloud::tione::V20211111::UpdateSubAccountLinuxUserInfoRequest`
        # @rtype: :class:`Tencentcloud::tione::V20211111::UpdateSubAccountLinuxUserInfoResponse`
        def UpdateSubAccountLinuxUserInfo(request)
          body = send_request('UpdateSubAccountLinuxUserInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateSubAccountLinuxUserInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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