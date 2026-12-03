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
  module Adp
    module V20260520
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2026-05-20'
            api_endpoint = 'adp.tencentcloudapi.com'
            sdk_version = 'ADP_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 用户在 MCP App iframe 内触发的工具调用

        # @param request: Request instance for CallMCPTool.
        # @type request: :class:`Tencentcloud::adp::V20260520::CallMCPToolRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CallMCPToolResponse`
        def CallMCPTool(request)
          body = send_request('CallMCPTool', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CallMCPToolResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 校验标签

        # @param request: Request instance for CheckLabel.
        # @type request: :class:`Tencentcloud::adp::V20260520::CheckLabelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CheckLabelResponse`
        def CheckLabel(request)
          body = send_request('CheckLabel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CheckLabelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 复制 Agent（目前仅支持claw模式））

        # @param request: Request instance for CopyAgentFromApp.
        # @type request: :class:`Tencentcloud::adp::V20260520::CopyAgentFromAppRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CopyAgentFromAppResponse`
        def CopyAgentFromApp(request)
          body = send_request('CopyAgentFromApp', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CopyAgentFromAppResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 复制应用

        # @param request: Request instance for CopyApp.
        # @type request: :class:`Tencentcloud::adp::V20260520::CopyAppRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CopyAppResponse`
        def CopyApp(request)
          body = send_request('CopyApp', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CopyAppResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建Agent（目前仅支持claw模式）

        # @param request: Request instance for CreateAgent.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateAgentRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateAgentResponse`
        def CreateAgent(request)
          body = send_request('CreateAgent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAgentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建应用

        # @param request: Request instance for CreateApp.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateAppRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateAppResponse`
        def CreateApp(request)
          body = send_request('CreateApp', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAppResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # CreateAppTrigger

        # @param request: Request instance for CreateAppTrigger.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateAppTriggerRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateAppTriggerResponse`
        def CreateAppTrigger(request)
          body = send_request('CreateAppTrigger', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAppTriggerResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建分类

        # @param request: Request instance for CreateCategory.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateCategoryRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateCategoryResponse`
        def CreateCategory(request)
          body = send_request('CreateCategory', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCategoryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建渠道（通过scene区分B端应用发布渠道与C端IM渠道）

        # @param request: Request instance for CreateChannel.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateChannelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateChannelResponse`
        def CreateChannel(request)
          body = send_request('CreateChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 新建会话

        # @param request: Request instance for CreateConversation.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateConversationRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateConversationResponse`
        def CreateConversation(request)
          body = send_request('CreateConversation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateConversationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建知识库

        # @param request: Request instance for CreateKB.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateKBRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateKBResponse`
        def CreateKB(request)
          body = send_request('CreateKB', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateKBResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建标签

        # @param request: Request instance for CreateLabel.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateLabelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateLabelResponse`
        def CreateLabel(request)
          body = send_request('CreateLabel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateLabelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建一条消息记录分类，支持指定分类名称与父分类（ParentId 为 0 时表示一级分类）

        # @param request: Request instance for CreateMsgRecordCategory.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateMsgRecordCategoryRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateMsgRecordCategoryResponse`
        def CreateMsgRecordCategory(request)
          body = send_request('CreateMsgRecordCategory', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateMsgRecordCategoryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取插件详情

        # @param request: Request instance for CreatePlugin.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreatePluginRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreatePluginResponse`
        def CreatePlugin(request)
          body = send_request('CreatePlugin', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePluginResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建提示词模板

        # @param request: Request instance for CreatePromptTemplate.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreatePromptTemplateRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreatePromptTemplateResponse`
        def CreatePromptTemplate(request)
          body = send_request('CreatePromptTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePromptTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建提示词模板标签

        # @param request: Request instance for CreatePromptTemplateLabel.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreatePromptTemplateLabelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreatePromptTemplateLabelResponse`
        def CreatePromptTemplateLabel(request)
          body = send_request('CreatePromptTemplateLabel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePromptTemplateLabelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建 QA 生成任务

        # @param request: Request instance for CreateQAGenerationTask.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateQAGenerationTaskRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateQAGenerationTaskResponse`
        def CreateQAGenerationTask(request)
          body = send_request('CreateQAGenerationTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateQAGenerationTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量创建 QA

        # @param request: Request instance for CreateQAList.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateQAListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateQAListResponse`
        def CreateQAList(request)
          body = send_request('CreateQAList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateQAListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 新增发布任务

        # @param request: Request instance for CreateRelease.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateReleaseRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateReleaseResponse`
        def CreateRelease(request)
          body = send_request('CreateRelease', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateReleaseResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建 SSE Token

        # @param request: Request instance for CreateSSEToken.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateSSETokenRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateSSETokenResponse`
        def CreateSSEToken(request)
          body = send_request('CreateSSEToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSSETokenResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建相似问生成任务

        # @param request: Request instance for CreateSimilarQuestion.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateSimilarQuestionRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateSimilarQuestionResponse`
        def CreateSimilarQuestion(request)
          body = send_request('CreateSimilarQuestion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSimilarQuestionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建skill

        # @param request: Request instance for CreateSkill.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateSkillRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateSkillResponse`
        def CreateSkill(request)
          body = send_request('CreateSkill', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSkillResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 提交自定义Skill至企业级共享审批（两段式：提交→审批→回调创建共享任务）

        # @param request: Request instance for CreateSkillShare.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateSkillShareRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateSkillShareResponse`
        def CreateSkillShare(request)
          body = send_request('CreateSkillShare', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSkillShareResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建空间

        # @param request: Request instance for CreateSpace.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateSpaceRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateSpaceResponse`
        def CreateSpace(request)
          body = send_request('CreateSpace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSpaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建参数变量

        # @param request: Request instance for CreateVariable.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateVariableRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateVariableResponse`
        def CreateVariable(request)
          body = send_request('CreateVariable', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateVariableResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建 WebSocket Token

        # @param request: Request instance for CreateWebSocketToken.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateWebSocketTokenRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateWebSocketTokenResponse`
        def CreateWebSocketToken(request)
          body = send_request('CreateWebSocketToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateWebSocketTokenResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用来创建工作流的异步运行实例，创建成功后工作流会在后台异步运行，接口返回工作流运行实例ID（WorkflowRunId）等信息。后面可通过调用DescribeWorkflowRun接口查工作流运行的详情。
        # 注意：工作流的异步运行是基于应用的，需要先把对应的应用配置成“单工作流模式”，才能创建成功。

        # @param request: Request instance for CreateWorkflowRun.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateWorkflowRunRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateWorkflowRunResponse`
        def CreateWorkflowRun(request)
          body = send_request('CreateWorkflowRun', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateWorkflowRunResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建工作空间凭证

        # @param request: Request instance for CreateWorkspaceCredential.
        # @type request: :class:`Tencentcloud::adp::V20260520::CreateWorkspaceCredentialRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::CreateWorkspaceCredentialResponse`
        def CreateWorkspaceCredential(request)
          body = send_request('CreateWorkspaceCredential', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateWorkspaceCredentialResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除Agent

        # @param request: Request instance for DeleteAgent.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteAgentRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteAgentResponse`
        def DeleteAgent(request)
          body = send_request('DeleteAgent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAgentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除应用

        # @param request: Request instance for DeleteApp.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteAppRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteAppResponse`
        def DeleteApp(request)
          body = send_request('DeleteApp', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAppResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # DeleteAppTrigger

        # @param request: Request instance for DeleteAppTrigger.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteAppTriggerRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteAppTriggerResponse`
        def DeleteAppTrigger(request)
          body = send_request('DeleteAppTrigger', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAppTriggerResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除分类

        # @param request: Request instance for DeleteCategory.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteCategoryRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteCategoryResponse`
        def DeleteCategory(request)
          body = send_request('DeleteCategory', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCategoryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除渠道（通过scene区分场景）

        # @param request: Request instance for DeleteChannel.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteChannelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteChannelResponse`
        def DeleteChannel(request)
          body = send_request('DeleteChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除会话

        # @param request: Request instance for DeleteConversation.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteConversationRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteConversationResponse`
        def DeleteConversation(request)
          body = send_request('DeleteConversation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteConversationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量删除文档

        # @param request: Request instance for DeleteDocList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteDocListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteDocListResponse`
        def DeleteDocList(request)
          body = send_request('DeleteDocList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteDocListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除知识库

        # @param request: Request instance for DeleteKB.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteKBRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteKBResponse`
        def DeleteKB(request)
          body = send_request('DeleteKB', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteKBResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量删除标签

        # @param request: Request instance for DeleteLabelList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteLabelListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteLabelListResponse`
        def DeleteLabelList(request)
          body = send_request('DeleteLabelList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteLabelListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除指定的消息记录分类

        # @param request: Request instance for DeleteMsgRecordCategory.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteMsgRecordCategoryRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteMsgRecordCategoryResponse`
        def DeleteMsgRecordCategory(request)
          body = send_request('DeleteMsgRecordCategory', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteMsgRecordCategoryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改插件

        # @param request: Request instance for DeletePlugin.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeletePluginRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeletePluginResponse`
        def DeletePlugin(request)
          body = send_request('DeletePlugin', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeletePluginResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除提示词模板

        # @param request: Request instance for DeletePromptTemplate.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeletePromptTemplateRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeletePromptTemplateResponse`
        def DeletePromptTemplate(request)
          body = send_request('DeletePromptTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeletePromptTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除提示词模板标签

        # @param request: Request instance for DeletePromptTemplateLabel.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeletePromptTemplateLabelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeletePromptTemplateLabelResponse`
        def DeletePromptTemplateLabel(request)
          body = send_request('DeletePromptTemplateLabel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeletePromptTemplateLabelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量删除 QA

        # @param request: Request instance for DeleteQAList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteQAListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteQAListResponse`
        def DeleteQAList(request)
          body = send_request('DeleteQAList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteQAListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除自定义 Skill  鉴权：创建者 ∨ (编辑权限 ∧ 删除权限） 拒绝场景：非 Custom 类型 / 已共享 / 安全检测中 / 上架审批中 / 下架审批中

        # @param request: Request instance for DeleteSkill.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteSkillRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteSkillResponse`
        def DeleteSkill(request)
          body = send_request('DeleteSkill', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSkillResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 提交共享 Skill 下架审批（v2，两段式：提交→审批→回调下架共享 Skill） 鉴权：删除权 拒绝场景：未共享 / 上架审批中 / 下架审批中

        # @param request: Request instance for DeleteSkillShare.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteSkillShareRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteSkillShareResponse`
        def DeleteSkillShare(request)
          body = send_request('DeleteSkillShare', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSkillShareResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除空间

        # @param request: Request instance for DeleteSpace.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteSpaceRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteSpaceResponse`
        def DeleteSpace(request)
          body = send_request('DeleteSpace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSpaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除参数变量

        # @param request: Request instance for DeleteVariable.
        # @type request: :class:`Tencentcloud::adp::V20260520::DeleteVariableRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DeleteVariableResponse`
        def DeleteVariable(request)
          body = send_request('DeleteVariable', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteVariableResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查看企业下的员工列表

        # @param request: Request instance for DescribeAccountList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAccountListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAccountListResponse`
        def DescribeAccountList(request)
          body = send_request('DescribeAccountList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAccountListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询 Agent 详情

        # @param request: Request instance for DescribeAgentDetail.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAgentDetailRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAgentDetailResponse`
        def DescribeAgentDetail(request)
          body = send_request('DescribeAgentDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取应用下 Agent 的发布预览列表

        # @param request: Request instance for DescribeAgentReleasePreviewList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAgentReleasePreviewListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAgentReleasePreviewListResponse`
        def DescribeAgentReleasePreviewList(request)
          body = send_request('DescribeAgentReleasePreviewList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentReleasePreviewListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询 Agent 摘要信息列表

        # @param request: Request instance for DescribeAgentSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAgentSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAgentSummaryListResponse`
        def DescribeAgentSummaryList(request)
          body = send_request('DescribeAgentSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取应用信息

        # @param request: Request instance for DescribeApp.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAppRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAppResponse`
        def DescribeApp(request)
          body = send_request('DescribeApp', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAppResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询应用视图下的调用统计总览，包含总调用次数、调用成功率、总tokens平均耗时及首tokens平均耗时；RAG 应用额外返回各回复方式的调用次数及占比，用于绘制饼图

        # @param request: Request instance for DescribeAppStatisticsOverview.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAppStatisticsOverviewRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAppStatisticsOverviewResponse`
        def DescribeAppStatisticsOverview(request)
          body = send_request('DescribeAppStatisticsOverview', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAppStatisticsOverviewResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取应用摘要列表

        # @param request: Request instance for DescribeAppSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAppSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAppSummaryListResponse`
        def DescribeAppSummaryList(request)
          body = send_request('DescribeAppSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAppSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # DescribeAppTrigger

        # @param request: Request instance for DescribeAppTrigger.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAppTriggerRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAppTriggerResponse`
        def DescribeAppTrigger(request)
          body = send_request('DescribeAppTrigger', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAppTriggerResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # DescribeAppTriggerInstance

        # @param request: Request instance for DescribeAppTriggerInstance.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAppTriggerInstanceRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAppTriggerInstanceResponse`
        def DescribeAppTriggerInstance(request)
          body = send_request('DescribeAppTriggerInstance', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAppTriggerInstanceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # DescribeAppTriggerRunLogList

        # @param request: Request instance for DescribeAppTriggerRunLogList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAppTriggerRunLogListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAppTriggerRunLogListResponse`
        def DescribeAppTriggerRunLogList(request)
          body = send_request('DescribeAppTriggerRunLogList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAppTriggerRunLogListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # DescribeAppTriggerSummaryList

        # @param request: Request instance for DescribeAppTriggerSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAppTriggerSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAppTriggerSummaryListResponse`
        def DescribeAppTriggerSummaryList(request)
          body = send_request('DescribeAppTriggerSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAppTriggerSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查看操作日志列表

        # @param request: Request instance for DescribeAuditLogList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAuditLogListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAuditLogListResponse`
        def DescribeAuditLogList(request)
          body = send_request('DescribeAuditLogList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAuditLogListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取审计日志元信息

        # @param request: Request instance for DescribeAuditLogMeta.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeAuditLogMetaRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeAuditLogMetaResponse`
        def DescribeAuditLogMeta(request)
          body = send_request('DescribeAuditLogMeta', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAuditLogMetaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询分类列表

        # @param request: Request instance for DescribeCategoryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeCategoryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeCategoryListResponse`
        def DescribeCategoryList(request)
          body = send_request('DescribeCategoryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCategoryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取渠道详情（scene区分场景）

        # @param request: Request instance for DescribeChannel.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeChannelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeChannelResponse`
        def DescribeChannel(request)
          body = send_request('DescribeChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取渠道列表（scene区分场景）

        # @param request: Request instance for DescribeChannelList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeChannelListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeChannelListResponse`
        def DescribeChannelList(request)
          body = send_request('DescribeChannelList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeChannelListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询并发超限明细，包含QPM/TPM超限与专属并发超限记录，返回超限发生时间、空间、应用、模型及请求内容

        # @param request: Request instance for DescribeConcurrencyLimitDetailList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeConcurrencyLimitDetailListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeConcurrencyLimitDetailListResponse`
        def DescribeConcurrencyLimitDetailList(request)
          body = send_request('DescribeConcurrencyLimitDetailList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeConcurrencyLimitDetailListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询冲突问详情

        # @param request: Request instance for DescribeConflictQA.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeConflictQARequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeConflictQAResponse`
        def DescribeConflictQA(request)
          body = send_request('DescribeConflictQA', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeConflictQAResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询冲突问列表

        # @param request: Request instance for DescribeConflictQASummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeConflictQASummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeConflictQASummaryListResponse`
        def DescribeConflictQASummaryList(request)
          body = send_request('DescribeConflictQASummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeConflictQASummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源消耗明细，包含计费相关字段（消耗类型、消耗目标、消耗场景、套餐包及PU消耗等）

        # @param request: Request instance for DescribeConsumptionDetailList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeConsumptionDetailListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeConsumptionDetailListResponse`
        def DescribeConsumptionDetailList(request)
          body = send_request('DescribeConsumptionDetailList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeConsumptionDetailListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查看会话信息

        # @param request: Request instance for DescribeConversation.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeConversationRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeConversationResponse`
        def DescribeConversation(request)
          body = send_request('DescribeConversation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeConversationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取会话列表

        # @param request: Request instance for DescribeConversationList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeConversationListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeConversationListResponse`
        def DescribeConversationList(request)
          body = send_request('DescribeConversationList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeConversationListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取会话历史消息

        # @param request: Request instance for DescribeConversationMessageList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeConversationMessageListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeConversationMessageListResponse`
        def DescribeConversationMessageList(request)
          body = send_request('DescribeConversationMessageList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeConversationMessageListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询文档详情

        # @param request: Request instance for DescribeDoc.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeDocRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeDocResponse`
        def DescribeDoc(request)
          body = send_request('DescribeDoc', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDocResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询文档摘要列表

        # @param request: Request instance for DescribeDocSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeDocSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeDocSummaryListResponse`
        def DescribeDocSummaryList(request)
          body = send_request('DescribeDocSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDocSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询知识库详情

        # @param request: Request instance for DescribeKB.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeKBRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeKBResponse`
        def DescribeKB(request)
          body = send_request('DescribeKB', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeKBResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询知识库列表

        # @param request: Request instance for DescribeKBSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeKBSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeKBSummaryListResponse`
        def DescribeKBSummaryList(request)
          body = send_request('DescribeKBSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeKBSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询标签详情

        # @param request: Request instance for DescribeLabel.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeLabelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeLabelResponse`
        def DescribeLabel(request)
          body = send_request('DescribeLabel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLabelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询标签列表

        # @param request: Request instance for DescribeLabelSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeLabelSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeLabelSummaryListResponse`
        def DescribeLabelSummaryList(request)
          body = send_request('DescribeLabelSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLabelSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 拉取最新发布信息(包含发布时间、状态、渠道)

        # @param request: Request instance for DescribeLatestRelease.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeLatestReleaseRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeLatestReleaseResponse`
        def DescribeLatestRelease(request)
          body = send_request('DescribeLatestRelease', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLatestReleaseResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询看板总览KPI卡片数据，通过resource_type区分资源看板与业务看板域，返回各域KPI指标列表

        # @param request: Request instance for DescribeMetricOverviewList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeMetricOverviewListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeMetricOverviewListResponse`
        def DescribeMetricOverviewList(request)
          body = send_request('DescribeMetricOverviewList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMetricOverviewListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询模型列表

        # @param request: Request instance for DescribeModelList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeModelListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeModelListResponse`
        def DescribeModelList(request)
          body = send_request('DescribeModelList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeModelListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询应用的消息记录分类树，返回分类及子分类、各分类下记录数量与操作权限

        # @param request: Request instance for DescribeMsgRecordCategoryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeMsgRecordCategoryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeMsgRecordCategoryListResponse`
        def DescribeMsgRecordCategoryList(request)
          body = send_request('DescribeMsgRecordCategoryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMsgRecordCategoryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询应用的对话消息记录列表，支持按渠道类型、反馈类型、意图、调用结果等条件过滤，并支持游标分页与按创建时间排序

        # @param request: Request instance for DescribeMsgRecordList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeMsgRecordListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeMsgRecordListResponse`
        def DescribeMsgRecordList(request)
          body = send_request('DescribeMsgRecordList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMsgRecordListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # DescribeNodeBatchRun

        # @param request: Request instance for DescribeNodeBatchRun.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeNodeBatchRunRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeNodeBatchRunResponse`
        def DescribeNodeBatchRun(request)
          body = send_request('DescribeNodeBatchRun', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeNodeBatchRunResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查看工作流节点运行详情

        # @param request: Request instance for DescribeNodeRunDetail.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeNodeRunDetailRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeNodeRunDetailResponse`
        def DescribeNodeRunDetail(request)
          body = send_request('DescribeNodeRunDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeNodeRunDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取插件详情

        # @param request: Request instance for DescribePlugin.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribePluginRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribePluginResponse`
        def DescribePlugin(request)
          body = send_request('DescribePlugin', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePluginResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取插件列表

        # @param request: Request instance for DescribePluginSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribePluginSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribePluginSummaryListResponse`
        def DescribePluginSummaryList(request)
          body = send_request('DescribePluginSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePluginSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询提示词模板详情

        # @param request: Request instance for DescribePromptTemplate.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribePromptTemplateRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribePromptTemplateResponse`
        def DescribePromptTemplate(request)
          body = send_request('DescribePromptTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePromptTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询提示词模板分类列表

        # @param request: Request instance for DescribePromptTemplateCategoryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribePromptTemplateCategoryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribePromptTemplateCategoryListResponse`
        def DescribePromptTemplateCategoryList(request)
          body = send_request('DescribePromptTemplateCategoryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePromptTemplateCategoryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询提示词模板标签列表

        # @param request: Request instance for DescribePromptTemplateLabelList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribePromptTemplateLabelListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribePromptTemplateLabelListResponse`
        def DescribePromptTemplateLabelList(request)
          body = send_request('DescribePromptTemplateLabelList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePromptTemplateLabelListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询提示词模板摘要列表

        # @param request: Request instance for DescribePromptTemplateSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribePromptTemplateSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribePromptTemplateSummaryListResponse`
        def DescribePromptTemplateSummaryList(request)
          body = send_request('DescribePromptTemplateSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePromptTemplateSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询 QA 详情

        # @param request: Request instance for DescribeQA.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeQARequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeQAResponse`
        def DescribeQA(request)
          body = send_request('DescribeQA', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeQAResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询 QA 列表

        # @param request: Request instance for DescribeQASummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeQASummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeQASummaryListResponse`
        def DescribeQASummaryList(request)
          body = send_request('DescribeQASummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeQASummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 发布记录列表

        # @param request: Request instance for DescribeReleaseList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeReleaseListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeReleaseListResponse`
        def DescribeReleaseList(request)
          body = send_request('DescribeReleaseList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeReleaseListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询发布任务

        # @param request: Request instance for DescribeReleaseSummary.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeReleaseSummaryRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeReleaseSummaryResponse`
        def DescribeReleaseSummary(request)
          body = send_request('DescribeReleaseSummary', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeReleaseSummaryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取用户资源套餐和增值包用量信息

        # @param request: Request instance for DescribeResourceSummary.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeResourceSummaryRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeResourceSummaryResponse`
        def DescribeResourceSummary(request)
          body = send_request('DescribeResourceSummary', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeResourceSummaryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询账号资源详情，返回当前各项资源的配额与用量；每条用量均带资源类型（ResourceType）与计量单位（ResourceUnit），覆盖 PU、知识库存储容量、成员、共享知识库、空间、应用、云盘、专属并发、专属TPM、专属算力、应用接口QPM 等资源

        # @param request: Request instance for DescribeResourceUsageList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeResourceUsageListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeResourceUsageListResponse`
        def DescribeResourceUsageList(request)
          body = send_request('DescribeResourceUsageList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeResourceUsageListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询 Skill 分类列表

        # @param request: Request instance for DescribeSkillCategoryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeSkillCategoryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeSkillCategoryListResponse`
        def DescribeSkillCategoryList(request)
          body = send_request('DescribeSkillCategoryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSkillCategoryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询skill详情

        # @param request: Request instance for DescribeSkillDetail.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeSkillDetailRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeSkillDetailResponse`
        def DescribeSkillDetail(request)
          body = send_request('DescribeSkillDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSkillDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询某个 Skill 被引用的详情列表（按 SkillRefType 分组：OpenClaw / cloud agent / 企业助手 agent） 鉴权：同 DescribeSkillDetail（能看该 Skill 即可查）

        # @param request: Request instance for DescribeSkillReferenceList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeSkillReferenceListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeSkillReferenceListResponse`
        def DescribeSkillReferenceList(request)
          body = send_request('DescribeSkillReferenceList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSkillReferenceListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询 Skill 列表

        # @param request: Request instance for DescribeSkillSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeSkillSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeSkillSummaryListResponse`
        def DescribeSkillSummaryList(request)
          body = send_request('DescribeSkillSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSkillSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取空间列表

        # @param request: Request instance for DescribeSpaceList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeSpaceListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeSpaceListResponse`
        def DescribeSpaceList(request)
          body = send_request('DescribeSpaceList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSpaceListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取系统变量

        # @param request: Request instance for DescribeSystemVariableList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeSystemVariableListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeSystemVariableListResponse`
        def DescribeSystemVariableList(request)
          body = send_request('DescribeSystemVariableList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSystemVariableListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源调用时序明细，支持模型和插件两类资源，按时间顺序返回每条调用记录的详细信息

        # @param request: Request instance for DescribeUsageDetailList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeUsageDetailListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeUsageDetailListResponse`
        def DescribeUsageDetailList(request)
          body = send_request('DescribeUsageDetailList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUsageDetailListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询资源用量聚合明细，支持模型、插件、平台三类资源，按空间/应用维度聚合展示调用次数、Token消耗等指标

        # @param request: Request instance for DescribeUsageSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeUsageSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeUsageSummaryListResponse`
        def DescribeUsageSummaryList(request)
          body = send_request('DescribeUsageSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUsageSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取参数变量

        # @param request: Request instance for DescribeVariable.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeVariableRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeVariableResponse`
        def DescribeVariable(request)
          body = send_request('DescribeVariable', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeVariableResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取参数变量列表

        # @param request: Request instance for DescribeVariableList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeVariableListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeVariableListResponse`
        def DescribeVariableList(request)
          body = send_request('DescribeVariableList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeVariableListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作流运行详情

        # @param request: Request instance for DescribeWorkflowRun.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeWorkflowRunRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeWorkflowRunResponse`
        def DescribeWorkflowRun(request)
          body = send_request('DescribeWorkflowRun', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWorkflowRunResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作流运行实例列表

        # @param request: Request instance for DescribeWorkflowRunSummaryList.
        # @type request: :class:`Tencentcloud::adp::V20260520::DescribeWorkflowRunSummaryListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::DescribeWorkflowRunSummaryListResponse`
        def DescribeWorkflowRunSummaryList(request)
          body = send_request('DescribeWorkflowRunSummaryList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWorkflowRunSummaryListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 异步导出 QA

        # @param request: Request instance for ExportQA.
        # @type request: :class:`Tencentcloud::adp::V20260520::ExportQARequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ExportQAResponse`
        def ExportQA(request)
          body = send_request('ExportQA', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExportQAResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 收藏插件

        # @param request: Request instance for FavoritePlugin.
        # @type request: :class:`Tencentcloud::adp::V20260520::FavoritePluginRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::FavoritePluginResponse`
        def FavoritePlugin(request)
          body = send_request('FavoritePlugin', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = FavoritePluginResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 收藏提示词模板

        # @param request: Request instance for FavoritePromptTemplate.
        # @type request: :class:`Tencentcloud::adp::V20260520::FavoritePromptTemplateRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::FavoritePromptTemplateResponse`
        def FavoritePromptTemplate(request)
          body = send_request('FavoritePromptTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = FavoritePromptTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 收藏skill

        # @param request: Request instance for FavoriteSkill.
        # @type request: :class:`Tencentcloud::adp::V20260520::FavoriteSkillRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::FavoriteSkillResponse`
        def FavoriteSkill(request)
          body = send_request('FavoriteSkill', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = FavoriteSkillResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量导入文档

        # @param request: Request instance for ImportDocList.
        # @type request: :class:`Tencentcloud::adp::V20260520::ImportDocListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ImportDocListResponse`
        def ImportDocList(request)
          body = send_request('ImportDocList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ImportDocListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改Agent配置信息

        # @param request: Request instance for ModifyAgent.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyAgentRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyAgentResponse`
        def ModifyAgent(request)
          body = send_request('ModifyAgent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAgentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改应用

        # @param request: Request instance for ModifyApp.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyAppRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyAppResponse`
        def ModifyApp(request)
          body = send_request('ModifyApp', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAppResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # ModifyAppTrigger

        # @param request: Request instance for ModifyAppTrigger.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyAppTriggerRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyAppTriggerResponse`
        def ModifyAppTrigger(request)
          body = send_request('ModifyAppTrigger', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAppTriggerResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改分类

        # @param request: Request instance for ModifyCategory.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyCategoryRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyCategoryResponse`
        def ModifyCategory(request)
          body = send_request('ModifyCategory', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCategoryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改渠道（支持修改备注与企微机器人渠道回调机器人ID）

        # @param request: Request instance for ModifyChannel.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyChannelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyChannelResponse`
        def ModifyChannel(request)
          body = send_request('ModifyChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改冲突问

        # @param request: Request instance for ModifyConflictQA.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyConflictQARequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyConflictQAResponse`
        def ModifyConflictQA(request)
          body = send_request('ModifyConflictQA', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyConflictQAResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改会话信息

        # @param request: Request instance for ModifyConversation.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyConversationRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyConversationResponse`
        def ModifyConversation(request)
          body = send_request('ModifyConversation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyConversationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改单个文档

        # @param request: Request instance for ModifyDoc.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyDocRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyDocResponse`
        def ModifyDoc(request)
          body = send_request('ModifyDoc', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDocResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量修改文档

        # @param request: Request instance for ModifyDocList.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyDocListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyDocListResponse`
        def ModifyDocList(request)
          body = send_request('ModifyDocList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDocListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改知识库

        # @param request: Request instance for ModifyKB.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyKBRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyKBResponse`
        def ModifyKB(request)
          body = send_request('ModifyKB', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyKBResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改标签

        # @param request: Request instance for ModifyLabel.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyLabelRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyLabelResponse`
        def ModifyLabel(request)
          body = send_request('ModifyLabel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyLabelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改消息记录反馈

        # @param request: Request instance for ModifyMessageRecordFeedback.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyMessageRecordFeedbackRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyMessageRecordFeedbackResponse`
        def ModifyMessageRecordFeedback(request)
          body = send_request('ModifyMessageRecordFeedback', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyMessageRecordFeedbackResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改指定消息记录分类的名称

        # @param request: Request instance for ModifyMsgRecordCategory.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyMsgRecordCategoryRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyMsgRecordCategoryResponse`
        def ModifyMsgRecordCategory(request)
          body = send_request('ModifyMsgRecordCategory', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyMsgRecordCategoryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改插件

        # @param request: Request instance for ModifyPlugin.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyPluginRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyPluginResponse`
        def ModifyPlugin(request)
          body = send_request('ModifyPlugin', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPluginResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改提示词模板

        # @param request: Request instance for ModifyPromptTemplate.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyPromptTemplateRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyPromptTemplateResponse`
        def ModifyPromptTemplate(request)
          body = send_request('ModifyPromptTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPromptTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改单个 QA

        # @param request: Request instance for ModifyQA.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyQARequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyQAResponse`
        def ModifyQA(request)
          body = send_request('ModifyQA', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyQAResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量修改 QA

        # @param request: Request instance for ModifyQAList.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyQAListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyQAListResponse`
        def ModifyQAList(request)
          body = send_request('ModifyQAList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyQAListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # Skill修改

        # @param request: Request instance for ModifySkill.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifySkillRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifySkillResponse`
        def ModifySkill(request)
          body = send_request('ModifySkill', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySkillResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 编辑空间

        # @param request: Request instance for ModifySpace.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifySpaceRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifySpaceResponse`
        def ModifySpace(request)
          body = send_request('ModifySpace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySpaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新参数变量

        # @param request: Request instance for ModifyVariable.
        # @type request: :class:`Tencentcloud::adp::V20260520::ModifyVariableRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ModifyVariableResponse`
        def ModifyVariable(request)
          body = send_request('ModifyVariable', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyVariableResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # PauseAppTrigger

        # @param request: Request instance for PauseAppTrigger.
        # @type request: :class:`Tencentcloud::adp::V20260520::PauseAppTriggerRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::PauseAppTriggerResponse`
        def PauseAppTrigger(request)
          body = send_request('PauseAppTrigger', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = PauseAppTriggerResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 读取 MCP UI 资源（HTML），供前端 iframe 加载 MCP App 界面

        # @param request: Request instance for ReadMCPResource.
        # @type request: :class:`Tencentcloud::adp::V20260520::ReadMCPResourceRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ReadMCPResourceResponse`
        def ReadMCPResource(request)
          body = send_request('ReadMCPResource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ReadMCPResourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 上架skill

        # @param request: Request instance for ReleaseSkill.
        # @type request: :class:`Tencentcloud::adp::V20260520::ReleaseSkillRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ReleaseSkillResponse`
        def ReleaseSkill(request)
          body = send_request('ReleaseSkill', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ReleaseSkillResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于重置会话上下文。会话上下文重置后，对话处理中不会携带重置前的历史对话内容

        # @param request: Request instance for ResetConversation.
        # @type request: :class:`Tencentcloud::adp::V20260520::ResetConversationRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ResetConversationResponse`
        def ResetConversation(request)
          body = send_request('ResetConversation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ResetConversationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # ResumeAppTrigger

        # @param request: Request instance for ResumeAppTrigger.
        # @type request: :class:`Tencentcloud::adp::V20260520::ResumeAppTriggerRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ResumeAppTriggerResponse`
        def ResumeAppTrigger(request)
          body = send_request('ResumeAppTrigger', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ResumeAppTriggerResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 继续运行等待输入的工作流异步运行实例

        # @param request: Request instance for ResumeWorkflowRun.
        # @type request: :class:`Tencentcloud::adp::V20260520::ResumeWorkflowRunRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::ResumeWorkflowRunResponse`
        def ResumeWorkflowRun(request)
          body = send_request('ResumeWorkflowRun', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ResumeWorkflowRunResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 重试发布(发布暂停之后再次重新发布)

        # @param request: Request instance for RetryRelease.
        # @type request: :class:`Tencentcloud::adp::V20260520::RetryReleaseRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::RetryReleaseResponse`
        def RetryRelease(request)
          body = send_request('RetryRelease', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RetryReleaseResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 回滚发布

        # @param request: Request instance for RollbackRelease.
        # @type request: :class:`Tencentcloud::adp::V20260520::RollbackReleaseRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::RollbackReleaseResponse`
        def RollbackRelease(request)
          body = send_request('RollbackRelease', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RollbackReleaseResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # RunAppTriggerNow

        # @param request: Request instance for RunAppTriggerNow.
        # @type request: :class:`Tencentcloud::adp::V20260520::RunAppTriggerNowRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::RunAppTriggerNowResponse`
        def RunAppTriggerNow(request)
          body = send_request('RunAppTriggerNow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RunAppTriggerNowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # SaveWorkflowDebugContext

        # @param request: Request instance for SaveWorkflowDebugContext.
        # @type request: :class:`Tencentcloud::adp::V20260520::SaveWorkflowDebugContextRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::SaveWorkflowDebugContextResponse`
        def SaveWorkflowDebugContext(request)
          body = send_request('SaveWorkflowDebugContext', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = SaveWorkflowDebugContextResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # SaveWorkflowToolNodeOutput

        # @param request: Request instance for SaveWorkflowToolNodeOutput.
        # @type request: :class:`Tencentcloud::adp::V20260520::SaveWorkflowToolNodeOutputRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::SaveWorkflowToolNodeOutputResponse`
        def SaveWorkflowToolNodeOutput(request)
          body = send_request('SaveWorkflowToolNodeOutput', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = SaveWorkflowToolNodeOutputResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 知识检索

        # @param request: Request instance for SearchKnowledge.
        # @type request: :class:`Tencentcloud::adp::V20260520::SearchKnowledgeRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::SearchKnowledgeResponse`
        def SearchKnowledge(request)
          body = send_request('SearchKnowledge', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = SearchKnowledgeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量停止正在进行的工作流运行实例。

        # @param request: Request instance for StopWorkflowRunList.
        # @type request: :class:`Tencentcloud::adp::V20260520::StopWorkflowRunListRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::StopWorkflowRunListResponse`
        def StopWorkflowRunList(request)
          body = send_request('StopWorkflowRunList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopWorkflowRunListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 取消收藏插件

        # @param request: Request instance for UnfavoritePlugin.
        # @type request: :class:`Tencentcloud::adp::V20260520::UnfavoritePluginRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::UnfavoritePluginResponse`
        def UnfavoritePlugin(request)
          body = send_request('UnfavoritePlugin', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnfavoritePluginResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 取消收藏提示词模板

        # @param request: Request instance for UnfavoritePromptTemplate.
        # @type request: :class:`Tencentcloud::adp::V20260520::UnfavoritePromptTemplateRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::UnfavoritePromptTemplateResponse`
        def UnfavoritePromptTemplate(request)
          body = send_request('UnfavoritePromptTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnfavoritePromptTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 取消收藏skill

        # @param request: Request instance for UnfavoriteSkill.
        # @type request: :class:`Tencentcloud::adp::V20260520::UnfavoriteSkillRequest`
        # @rtype: :class:`Tencentcloud::adp::V20260520::UnfavoriteSkillResponse`
        def UnfavoriteSkill(request)
          body = send_request('UnfavoriteSkill', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnfavoriteSkillResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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