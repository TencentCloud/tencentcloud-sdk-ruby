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
  module Mps
    module V20190612
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2019-06-12'
            api_endpoint = 'mps.tencentcloudapi.com'
            sdk_version = 'MPS_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 开通SSAI

        # @param request: Request instance for ActivateSSAI.
        # @type request: :class:`Tencentcloud::mps::V20190612::ActivateSSAIRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ActivateSSAIResponse`
        def ActivateSSAI(request)
          body = send_request('ActivateSSAI', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ActivateSSAIResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建媒体封装用户。

        # @param request: Request instance for ActivateStreamPackage.
        # @type request: :class:`Tencentcloud::mps::V20190612::ActivateStreamPackageRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ActivateStreamPackageResponse`
        def ActivateStreamPackage(request)
          body = send_request('ActivateStreamPackage', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ActivateStreamPackageResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量删除媒体传输流。

        # @param request: Request instance for BatchDeleteStreamLinkFlow.
        # @type request: :class:`Tencentcloud::mps::V20190612::BatchDeleteStreamLinkFlowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::BatchDeleteStreamLinkFlowResponse`
        def BatchDeleteStreamLinkFlow(request)
          body = send_request('BatchDeleteStreamLinkFlow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BatchDeleteStreamLinkFlowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对 URL视频链接批量发起处理任务，功能包括：
        # 智能字幕（语音全文、语音热词、语音翻译）

        # @param request: Request instance for BatchProcessMedia.
        # @type request: :class:`Tencentcloud::mps::V20190612::BatchProcessMediaRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::BatchProcessMediaResponse`
        def BatchProcessMedia(request)
          body = send_request('BatchProcessMedia', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BatchProcessMediaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量启动媒体传输流。

        # @param request: Request instance for BatchStartStreamLinkFlow.
        # @type request: :class:`Tencentcloud::mps::V20190612::BatchStartStreamLinkFlowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::BatchStartStreamLinkFlowResponse`
        def BatchStartStreamLinkFlow(request)
          body = send_request('BatchStartStreamLinkFlow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BatchStartStreamLinkFlowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量停止媒体传输流。

        # @param request: Request instance for BatchStopStreamLinkFlow.
        # @type request: :class:`Tencentcloud::mps::V20190612::BatchStopStreamLinkFlowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::BatchStopStreamLinkFlowResponse`
        def BatchStopStreamLinkFlow(request)
          body = send_request('BatchStopStreamLinkFlow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BatchStopStreamLinkFlowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 同步音色转换，根据输入音频和指定音色将输入音频转换为指定音色

        # @param request: Request instance for ChangeVoice.
        # @type request: :class:`Tencentcloud::mps::V20190612::ChangeVoiceRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ChangeVoiceResponse`
        def ChangeVoice(request)
          body = send_request('ChangeVoice', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ChangeVoiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 爆款复刻。输入爆款参考视频+商品图，生成风格/节奏对齐的视频

        # @param request: Request instance for CloneViral.
        # @type request: :class:`Tencentcloud::mps::V20190612::CloneViralRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CloneViralResponse`
        def CloneViral(request)
          body = send_request('CloneViral', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CloneViralResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 同步接口，使用该接口从参考音频克隆音色。克隆/设计音色数量上限默认100

        # @param request: Request instance for CloneVoice.
        # @type request: :class:`Tencentcloud::mps::V20190612::CloneVoiceRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CloneVoiceResponse`
        def CloneVoice(request)
          body = send_request('CloneVoice', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CloneVoiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义内容分析模板，数量上限：50。

        # @param request: Request instance for CreateAIAnalysisTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAIAnalysisTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAIAnalysisTemplateResponse`
        def CreateAIAnalysisTemplate(request)
          body = send_request('CreateAIAnalysisTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAIAnalysisTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义内容识别模板，数量上限：50。

        # @param request: Request instance for CreateAIRecognitionTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAIRecognitionTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAIRecognitionTemplateResponse`
        def CreateAIRecognitionTemplate(request)
          body = send_request('CreateAIRecognitionTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAIRecognitionTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建转自适应码流模板，数量上限：100。

        # @param request: Request instance for CreateAdaptiveDynamicStreamingTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAdaptiveDynamicStreamingTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAdaptiveDynamicStreamingTemplateResponse`
        def CreateAdaptiveDynamicStreamingTemplate(request)
          body = send_request('CreateAdaptiveDynamicStreamingTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAdaptiveDynamicStreamingTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口，用于创建Agent录制任务。

        # @param request: Request instance for CreateAgentRecordTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAgentRecordTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAgentRecordTaskResponse`
        def CreateAgentRecordTask(request)
          body = send_request('CreateAgentRecordTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAgentRecordTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口，用于创建Agent白模任务。任务和产物只保留 14 天，如需长期保留请及时下载保存。

        # @param request: Request instance for CreateAgentWhiteModelTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAgentWhiteModelTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAgentWhiteModelTaskResponse`
        def CreateAgentWhiteModelTask(request)
          body = send_request('CreateAgentWhiteModelTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAgentWhiteModelTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # Ai漫剧工作流，输入剧本，自动拆分分镜，生成Ai漫剧

        # @param request: Request instance for CreateAiDramaTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAiDramaTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAiDramaTaskResponse`
        def CreateAiDramaTask(request)
          body = send_request('CreateAiDramaTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAiDramaTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建ai视频裂变任务

        # @param request: Request instance for CreateAiFissionTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAiFissionTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAiFissionTaskResponse`
        def CreateAiFissionTask(request)
          body = send_request('CreateAiFissionTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAiFissionTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口，用于创建AI生音频任务。

        # @param request: Request instance for CreateAigcAudioTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAigcAudioTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAigcAudioTaskResponse`
        def CreateAigcAudioTask(request)
          body = send_request('CreateAigcAudioTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAigcAudioTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口用于创建AIGC生图片任务。

        # @param request: Request instance for CreateAigcImageTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAigcImageTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAigcImageTaskResponse`
        def CreateAigcImageTask(request)
          body = send_request('CreateAigcImageTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAigcImageTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口，用于创建AI生视频任务。

        # @param request: Request instance for CreateAigcVideoTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAigcVideoTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAigcVideoTaskResponse`
        def CreateAigcVideoTask(request)
          body = send_request('CreateAigcVideoTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAigcVideoTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义转动图模板，数量上限：16。

        # @param request: Request instance for CreateAnimatedGraphicsTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAnimatedGraphicsTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAnimatedGraphicsTemplateResponse`
        def CreateAnimatedGraphicsTemplate(request)
          body = send_request('CreateAnimatedGraphicsTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAnimatedGraphicsTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 智能字幕新建热词库接口

        # @param request: Request instance for CreateAsrHotwords.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateAsrHotwordsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateAsrHotwordsResponse`
        def CreateAsrHotwords(request)
          body = send_request('CreateAsrHotwords', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAsrHotwordsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义数字水印模板。

        # @param request: Request instance for CreateBlindWatermarkTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateBlindWatermarkTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateBlindWatermarkTemplateResponse`
        def CreateBlindWatermarkTemplate(request)
          body = send_request('CreateBlindWatermarkTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateBlindWatermarkTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义内容审核模板，数量上限：50。

        # @param request: Request instance for CreateContentReviewTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateContentReviewTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateContentReviewTemplateResponse`
        def CreateContentReviewTemplate(request)
          body = send_request('CreateContentReviewTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateContentReviewTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建 AIGC 文档生成视频任务
        # （使用 DescribeAigcTaskStatus 接口进行任务查询）

        # @param request: Request instance for CreateDocToVideoTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateDocToVideoTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateDocToVideoTaskResponse`
        def CreateDocToVideoTask(request)
          body = send_request('CreateDocToVideoTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDocToVideoTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义雪碧图模板，数量上限：16。

        # @param request: Request instance for CreateImageSpriteTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateImageSpriteTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateImageSpriteTemplateResponse`
        def CreateImageSpriteTemplate(request)
          body = send_request('CreateImageSpriteTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateImageSpriteTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建直播录制模板

        # @param request: Request instance for CreateLiveRecordTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateLiveRecordTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateLiveRecordTemplateResponse`
        def CreateLiveRecordTemplate(request)
          body = send_request('CreateLiveRecordTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateLiveRecordTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 发起视频评测任务，功能包括：

        # 1. 对一个原视频和多个转码后的视频进行评分。
        # 2. 计算不同转码方式的 BD-Rate。

        # @param request: Request instance for CreateMediaEvaluation.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateMediaEvaluationRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateMediaEvaluationResponse`
        def CreateMediaEvaluation(request)
          body = send_request('CreateMediaEvaluation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateMediaEvaluationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 提交异步多模态理解任务，返回 TaskId

        # @param request: Request instance for CreateModelChatTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateModelChatTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateModelChatTaskResponse`
        def CreateModelChatTask(request)
          body = send_request('CreateModelChatTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateModelChatTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于创建素材样本，用于通过五官定位等技术，进行内容识别、内容不适宜等视频处理。

        # @param request: Request instance for CreatePersonSample.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreatePersonSampleRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreatePersonSampleResponse`
        def CreatePersonSample(request)
          body = send_request('CreatePersonSample', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePersonSampleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建图片处理模板

        # @param request: Request instance for CreateProcessImageTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateProcessImageTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateProcessImageTemplateResponse`
        def CreateProcessImageTemplate(request)
          body = send_request('CreateProcessImageTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateProcessImageTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 剧集项目创建

        # @param request: Request instance for CreateProject.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateProjectRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateProjectResponse`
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

        # 创建媒体质检模板，数量上限：50。

        # @param request: Request instance for CreateQualityControlTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateQualityControlTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateQualityControlTemplateResponse`
        def CreateQualityControlTemplate(request)
          body = send_request('CreateQualityControlTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateQualityControlTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义采样截图模板，数量上限：16。

        # @param request: Request instance for CreateSampleSnapshotTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateSampleSnapshotTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateSampleSnapshotTemplateResponse`
        def CreateSampleSnapshotTemplate(request)
          body = send_request('CreateSampleSnapshotTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSampleSnapshotTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对 COS 中指定 Bucket 的目录下上传的媒体文件，设置处理规则，包括：
        # 1. 视频转码（带水印）；
        # 2. 视频转动图；
        # 3. 对视频按指定时间点截图；
        # 4. 对视频采样截图；
        # 5. 对视频截图雪碧图；
        # 6. 对视频转自适应码流；
        # 7. 智能内容审核（鉴黄、敏感信息检测）；
        # 8. 智能内容分析（标签、分类、封面、按帧标签）；
        # 9. 智能内容识别（人脸、文本全文、文本关键词、语音全文、语音关键词）。
        # 10. 媒体质检（直播流格式诊断、音画内容检测（抖动、模糊、低光照、过曝光、黑边、白边、黑屏、白屏、花屏、噪点、马赛克、二维码等）、无参考打分）
        # 11. 智能字幕（语音全文、语音热词、语音翻译）
        # 12. 智能擦除（去水印、去字幕、隐私保护）；

        # 注意：创建编排成功后是禁用状态，需要手动启用。

        # @param request: Request instance for CreateSchedule.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateScheduleRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateScheduleResponse`
        def CreateSchedule(request)
          body = send_request('CreateSchedule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateScheduleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建自定义智能擦除模板

        # @param request: Request instance for CreateSmartEraseTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateSmartEraseTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateSmartEraseTemplateResponse`
        def CreateSmartEraseTemplate(request)
          body = send_request('CreateSmartEraseTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSmartEraseTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建自定义智能字幕模板

        # @param request: Request instance for CreateSmartSubtitleTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateSmartSubtitleTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateSmartSubtitleTemplateResponse`
        def CreateSmartSubtitleTemplate(request)
          body = send_request('CreateSmartSubtitleTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSmartSubtitleTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义指定时间点截图模板，数量上限：16。

        # @param request: Request instance for CreateSnapshotByTimeOffsetTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateSnapshotByTimeOffsetTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateSnapshotByTimeOffsetTemplateResponse`
        def CreateSnapshotByTimeOffsetTemplate(request)
          body = send_request('CreateSnapshotByTimeOffsetTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSnapshotByTimeOffsetTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建媒体传输的事件Event。

        # @param request: Request instance for CreateStreamLinkEvent.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkEventRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkEventResponse`
        def CreateStreamLinkEvent(request)
          body = send_request('CreateStreamLinkEvent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamLinkEventResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建媒体传输的传输流配置。

        # @param request: Request instance for CreateStreamLinkFlow.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkFlowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkFlowResponse`
        def CreateStreamLinkFlow(request)
          body = send_request('CreateStreamLinkFlow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamLinkFlowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建媒体传输的输入配置。

        # @param request: Request instance for CreateStreamLinkInput.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkInputRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkInputResponse`
        def CreateStreamLinkInput(request)
          body = send_request('CreateStreamLinkInput', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamLinkInputResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建媒体传输流的输出信息。

        # @param request: Request instance for CreateStreamLinkOutputInfo.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkOutputInfoRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkOutputInfoResponse`
        def CreateStreamLinkOutputInfo(request)
          body = send_request('CreateStreamLinkOutputInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamLinkOutputInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建安全组，数量限制5个。

        # @param request: Request instance for CreateStreamLinkSecurityGroup.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkSecurityGroupRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamLinkSecurityGroupResponse`
        def CreateStreamLinkSecurityGroup(request)
          body = send_request('CreateStreamLinkSecurityGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamLinkSecurityGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建媒体包装频道。

        # @param request: Request instance for CreateStreamPackageLinearAssemblyChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageLinearAssemblyChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageLinearAssemblyChannelResponse`
        def CreateStreamPackageLinearAssemblyChannel(request)
          body = send_request('CreateStreamPackageLinearAssemblyChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamPackageLinearAssemblyChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建线性组装Program。

        # @param request: Request instance for CreateStreamPackageLinearAssemblyProgram.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageLinearAssemblyProgramRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageLinearAssemblyProgramResponse`
        def CreateStreamPackageLinearAssemblyProgram(request)
          body = send_request('CreateStreamPackageLinearAssemblyProgram', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamPackageLinearAssemblyProgramResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建SSAI广告插入配置。

        # @param request: Request instance for CreateStreamPackageSSAIChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageSSAIChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageSSAIChannelResponse`
        def CreateStreamPackageSSAIChannel(request)
          body = send_request('CreateStreamPackageSSAIChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamPackageSSAIChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建媒体包装频道。

        # @param request: Request instance for CreateStreamPackageSource.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageSourceRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageSourceResponse`
        def CreateStreamPackageSource(request)
          body = send_request('CreateStreamPackageSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamPackageSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建媒体包装频道。

        # @param request: Request instance for CreateStreamPackageSourceLocation.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageSourceLocationRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateStreamPackageSourceLocationResponse`
        def CreateStreamPackageSourceLocation(request)
          body = send_request('CreateStreamPackageSourceLocation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateStreamPackageSourceLocationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建自定义字幕压制模板

        # @param request: Request instance for CreateSubtitleEmbedTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateSubtitleEmbedTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateSubtitleEmbedTemplateResponse`
        def CreateSubtitleEmbedTemplate(request)
          body = send_request('CreateSubtitleEmbedTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSubtitleEmbedTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义转码模板，数量上限：1000

        # @param request: Request instance for CreateTranscodeTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateTranscodeTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateTranscodeTemplateResponse`
        def CreateTranscodeTemplate(request)
          body = send_request('CreateTranscodeTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateTranscodeTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对URL链接或COS中的视频发起入库任务。
        # 可选在任务完成后向回调方发送任务完成状态信息。

        # @param request: Request instance for CreateVideoDatabaseEntryTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateVideoDatabaseEntryTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateVideoDatabaseEntryTaskResponse`
        def CreateVideoDatabaseEntryTask(request)
          body = send_request('CreateVideoDatabaseEntryTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateVideoDatabaseEntryTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建AIGC转绘任务

        # @param request: Request instance for CreateVideoRedrawTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateVideoRedrawTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateVideoRedrawTaskResponse`
        def CreateVideoRedrawTask(request)
          body = send_request('CreateVideoRedrawTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateVideoRedrawTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 使用检索值检索库中最接近检索值的若干视频。

        # @param request: Request instance for CreateVideoSearchTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateVideoSearchTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateVideoSearchTaskResponse`
        def CreateVideoSearchTask(request)
          body = send_request('CreateVideoSearchTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateVideoSearchTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户自定义水印模板，数量上限：1000。

        # @param request: Request instance for CreateWatermarkTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateWatermarkTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateWatermarkTemplateResponse`
        def CreateWatermarkTemplate(request)
          body = send_request('CreateWatermarkTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateWatermarkTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于批量创建关键词样本，样本用于通过OCR、ASR技术，进行不适宜内容识别、内容识别等视频处理。

        # @param request: Request instance for CreateWordSamples.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateWordSamplesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateWordSamplesResponse`
        def CreateWordSamples(request)
          body = send_request('CreateWordSamples', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateWordSamplesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对 COS 中指定 Bucket 的目录下上传的媒体文件，设置处理规则，包括：
        # 1. 视频转码（带水印）；
        # 2. 视频转动图；
        # 3. 对视频按指定时间点截图；
        # 4. 对视频采样截图；
        # 5. 对视频截图雪碧图；
        # 6. 对视频转自适应码流；
        # 7. 智能内容审核（鉴黄、敏感信息检测）；
        # 8. 智能内容分析（标签、分类、封面、按帧标签）；
        # 9. 智能内容识别（人脸、文本全文、文本关键词、语音全文、语音关键词）。

        # 注意：创建工作流成功后是禁用状态，需要手动启用。

        # @param request: Request instance for CreateWorkflow.
        # @type request: :class:`Tencentcloud::mps::V20190612::CreateWorkflowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::CreateWorkflowResponse`
        def CreateWorkflow(request)
          body = send_request('CreateWorkflow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateWorkflowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义内容分析模板。

        # 注意：模板 ID 为 10000 以下的为系统预置模板，不允许删除。

        # @param request: Request instance for DeleteAIAnalysisTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteAIAnalysisTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteAIAnalysisTemplateResponse`
        def DeleteAIAnalysisTemplate(request)
          body = send_request('DeleteAIAnalysisTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAIAnalysisTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义内容识别模板。

        # @param request: Request instance for DeleteAIRecognitionTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteAIRecognitionTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteAIRecognitionTemplateResponse`
        def DeleteAIRecognitionTemplate(request)
          body = send_request('DeleteAIRecognitionTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAIRecognitionTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除转自适应码流模板

        # @param request: Request instance for DeleteAdaptiveDynamicStreamingTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteAdaptiveDynamicStreamingTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteAdaptiveDynamicStreamingTemplateResponse`
        def DeleteAdaptiveDynamicStreamingTemplate(request)
          body = send_request('DeleteAdaptiveDynamicStreamingTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAdaptiveDynamicStreamingTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义转动图模板。

        # @param request: Request instance for DeleteAnimatedGraphicsTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteAnimatedGraphicsTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteAnimatedGraphicsTemplateResponse`
        def DeleteAnimatedGraphicsTemplate(request)
          body = send_request('DeleteAnimatedGraphicsTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAnimatedGraphicsTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除智能字幕热词库

        # @param request: Request instance for DeleteAsrHotwords.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteAsrHotwordsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteAsrHotwordsResponse`
        def DeleteAsrHotwords(request)
          body = send_request('DeleteAsrHotwords', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAsrHotwordsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义数字水印模板。

        # @param request: Request instance for DeleteBlindWatermarkTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteBlindWatermarkTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteBlindWatermarkTemplateResponse`
        def DeleteBlindWatermarkTemplate(request)
          body = send_request('DeleteBlindWatermarkTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteBlindWatermarkTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义内容审核模板。

        # @param request: Request instance for DeleteContentReviewTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteContentReviewTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteContentReviewTemplateResponse`
        def DeleteContentReviewTemplate(request)
          body = send_request('DeleteContentReviewTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteContentReviewTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除雪碧图模板。

        # @param request: Request instance for DeleteImageSpriteTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteImageSpriteTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteImageSpriteTemplateResponse`
        def DeleteImageSpriteTemplate(request)
          body = send_request('DeleteImageSpriteTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteImageSpriteTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除直播录制模板

        # @param request: Request instance for DeleteLiveRecordTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteLiveRecordTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteLiveRecordTemplateResponse`
        def DeleteLiveRecordTemplate(request)
          body = send_request('DeleteLiveRecordTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteLiveRecordTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于根据素材 ID，删除素材样本。

        # @param request: Request instance for DeletePersonSample.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeletePersonSampleRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeletePersonSampleResponse`
        def DeletePersonSample(request)
          body = send_request('DeletePersonSample', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeletePersonSampleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除图片处理模板

        # @param request: Request instance for DeleteProcessImageTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteProcessImageTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteProcessImageTemplateResponse`
        def DeleteProcessImageTemplate(request)
          body = send_request('DeleteProcessImageTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteProcessImageTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 剧集项目删除接口

        # @param request: Request instance for DeleteProject.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteProjectRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteProjectResponse`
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

        # 删除媒体质检模板

        # @param request: Request instance for DeleteQualityControlTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteQualityControlTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteQualityControlTemplateResponse`
        def DeleteQualityControlTemplate(request)
          body = send_request('DeleteQualityControlTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteQualityControlTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义采样截图模板。

        # @param request: Request instance for DeleteSampleSnapshotTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteSampleSnapshotTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteSampleSnapshotTemplateResponse`
        def DeleteSampleSnapshotTemplate(request)
          body = send_request('DeleteSampleSnapshotTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSampleSnapshotTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除编排

        # @param request: Request instance for DeleteSchedule.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteScheduleRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteScheduleResponse`
        def DeleteSchedule(request)
          body = send_request('DeleteSchedule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteScheduleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义智能擦除模板。

        # @param request: Request instance for DeleteSmartEraseTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteSmartEraseTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteSmartEraseTemplateResponse`
        def DeleteSmartEraseTemplate(request)
          body = send_request('DeleteSmartEraseTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSmartEraseTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义智能字幕模板。

        # @param request: Request instance for DeleteSmartSubtitleTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteSmartSubtitleTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteSmartSubtitleTemplateResponse`
        def DeleteSmartSubtitleTemplate(request)
          body = send_request('DeleteSmartSubtitleTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSmartSubtitleTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义指定时间点截图模板。

        # @param request: Request instance for DeleteSnapshotByTimeOffsetTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteSnapshotByTimeOffsetTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteSnapshotByTimeOffsetTemplateResponse`
        def DeleteSnapshotByTimeOffsetTemplate(request)
          body = send_request('DeleteSnapshotByTimeOffsetTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSnapshotByTimeOffsetTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除媒体传输的事件配置。

        # @param request: Request instance for DeleteStreamLinkEvent.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamLinkEventRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamLinkEventResponse`
        def DeleteStreamLinkEvent(request)
          body = send_request('DeleteStreamLinkEvent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamLinkEventResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除媒体传输的传输流配置。

        # @param request: Request instance for DeleteStreamLinkFlow.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamLinkFlowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamLinkFlowResponse`
        def DeleteStreamLinkFlow(request)
          body = send_request('DeleteStreamLinkFlow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamLinkFlowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除媒体传输流的输出配置。

        # @param request: Request instance for DeleteStreamLinkOutput.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamLinkOutputRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamLinkOutputResponse`
        def DeleteStreamLinkOutput(request)
          body = send_request('DeleteStreamLinkOutput', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamLinkOutputResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除安全组。

        # @param request: Request instance for DeleteStreamLinkSecurityGroup.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamLinkSecurityGroupRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamLinkSecurityGroupResponse`
        def DeleteStreamLinkSecurityGroup(request)
          body = send_request('DeleteStreamLinkSecurityGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamLinkSecurityGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除媒体包装Channel。

        # @param request: Request instance for DeleteStreamPackageLinearAssemblyChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyChannelResponse`
        def DeleteStreamPackageLinearAssemblyChannel(request)
          body = send_request('DeleteStreamPackageLinearAssemblyChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamPackageLinearAssemblyChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量删除媒体包装Channel。

        # @param request: Request instance for DeleteStreamPackageLinearAssemblyChannels.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyChannelsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyChannelsResponse`
        def DeleteStreamPackageLinearAssemblyChannels(request)
          body = send_request('DeleteStreamPackageLinearAssemblyChannels', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamPackageLinearAssemblyChannelsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除线性组装Program。

        # @param request: Request instance for DeleteStreamPackageLinearAssemblyProgram.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyProgramRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyProgramResponse`
        def DeleteStreamPackageLinearAssemblyProgram(request)
          body = send_request('DeleteStreamPackageLinearAssemblyProgram', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamPackageLinearAssemblyProgramResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量删除线性组装Program。

        # @param request: Request instance for DeleteStreamPackageLinearAssemblyPrograms.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyProgramsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyProgramsResponse`
        def DeleteStreamPackageLinearAssemblyPrograms(request)
          body = send_request('DeleteStreamPackageLinearAssemblyPrograms', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamPackageLinearAssemblyProgramsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量删除同一Channel下的ID

        # @param request: Request instance for DeleteStreamPackageLinearAssemblyProgramsByChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyProgramsByChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageLinearAssemblyProgramsByChannelResponse`
        def DeleteStreamPackageLinearAssemblyProgramsByChannel(request)
          body = send_request('DeleteStreamPackageLinearAssemblyProgramsByChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamPackageLinearAssemblyProgramsByChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除广告插入配置。

        # @param request: Request instance for DeleteStreamPackageSSAIChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageSSAIChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageSSAIChannelResponse`
        def DeleteStreamPackageSSAIChannel(request)
          body = send_request('DeleteStreamPackageSSAIChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamPackageSSAIChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量删除媒体包装Source。

        # @param request: Request instance for DeleteStreamPackageSource.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageSourceRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageSourceResponse`
        def DeleteStreamPackageSource(request)
          body = send_request('DeleteStreamPackageSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamPackageSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除媒体包装SourceLocation。

        # @param request: Request instance for DeleteStreamPackageSourceLocation.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageSourceLocationRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteStreamPackageSourceLocationResponse`
        def DeleteStreamPackageSourceLocation(request)
          body = send_request('DeleteStreamPackageSourceLocation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteStreamPackageSourceLocationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义字幕压制模板。

        # @param request: Request instance for DeleteSubtitleEmbedTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteSubtitleEmbedTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteSubtitleEmbedTemplateResponse`
        def DeleteSubtitleEmbedTemplate(request)
          body = send_request('DeleteSubtitleEmbedTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSubtitleEmbedTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义转码模板。

        # @param request: Request instance for DeleteTranscodeTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteTranscodeTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteTranscodeTemplateResponse`
        def DeleteTranscodeTemplate(request)
          body = send_request('DeleteTranscodeTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteTranscodeTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除音色（通过音色克隆或设计创建的）。

        # @param request: Request instance for DeleteVoice.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteVoiceRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteVoiceResponse`
        def DeleteVoice(request)
          body = send_request('DeleteVoice', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteVoiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户自定义水印模板。

        # @param request: Request instance for DeleteWatermarkTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteWatermarkTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteWatermarkTemplateResponse`
        def DeleteWatermarkTemplate(request)
          body = send_request('DeleteWatermarkTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteWatermarkTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于批量删除关键词样本。

        # @param request: Request instance for DeleteWordSamples.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteWordSamplesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteWordSamplesResponse`
        def DeleteWordSamples(request)
          body = send_request('DeleteWordSamples', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteWordSamplesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除工作流。对于已启用的工作流，需要禁用后才能删除。

        # @param request: Request instance for DeleteWorkflow.
        # @type request: :class:`Tencentcloud::mps::V20190612::DeleteWorkflowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DeleteWorkflowResponse`
        def DeleteWorkflow(request)
          body = send_request('DeleteWorkflow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteWorkflowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据内容分析模板唯一标识，获取内容分析模板详情列表。返回结果包含符合条件的所有用户自定义内容分析模板及系统预置视频内容分析模板

        # @param request: Request instance for DescribeAIAnalysisTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAIAnalysisTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAIAnalysisTemplatesResponse`
        def DescribeAIAnalysisTemplates(request)
          body = send_request('DescribeAIAnalysisTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIAnalysisTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据内容识别模板唯一标识，获取内容识别模板详情列表。返回结果包含符合条件的所有用户自定义内容识别模板及系统预置视频内容识别模板

        # @param request: Request instance for DescribeAIRecognitionTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAIRecognitionTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAIRecognitionTemplatesResponse`
        def DescribeAIRecognitionTemplates(request)
          body = send_request('DescribeAIRecognitionTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAIRecognitionTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询转自适应码流模板，支持根据条件，分页查询。

        # @param request: Request instance for DescribeAdaptiveDynamicStreamingTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAdaptiveDynamicStreamingTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAdaptiveDynamicStreamingTemplatesResponse`
        def DescribeAdaptiveDynamicStreamingTemplates(request)
          body = send_request('DescribeAdaptiveDynamicStreamingTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAdaptiveDynamicStreamingTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口，用于查询Agent录制任务的进度以及获取生成结果。

        # @param request: Request instance for DescribeAgentRecordTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAgentRecordTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAgentRecordTaskResponse`
        def DescribeAgentRecordTask(request)
          body = send_request('DescribeAgentRecordTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentRecordTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口，用于查询Agent录制任务的进度以及获取生成结果。

        # @param request: Request instance for DescribeAgentWhiteModelTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAgentWhiteModelTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAgentWhiteModelTaskResponse`
        def DescribeAgentWhiteModelTask(request)
          body = send_request('DescribeAgentWhiteModelTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentWhiteModelTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口，用于查询AIGC生视频任务的进度以及获取生成结果。

        # @param request: Request instance for DescribeAigcAudioTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAigcAudioTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAigcAudioTaskResponse`
        def DescribeAigcAudioTask(request)
          body = send_request('DescribeAigcAudioTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAigcAudioTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口，查询AIGC生图片任务进度以及获取生成结果。

        # @param request: Request instance for DescribeAigcImageTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAigcImageTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAigcImageTaskResponse`
        def DescribeAigcImageTask(request)
          body = send_request('DescribeAigcImageTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAigcImageTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询AIGC任务列表详细信息

        # @param request: Request instance for DescribeAigcTaskList.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAigcTaskListRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAigcTaskListResponse`
        def DescribeAigcTaskList(request)
          body = send_request('DescribeAigcTaskList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAigcTaskListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询AIGC场景任务接口

        # @param request: Request instance for DescribeAigcTaskStatus.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAigcTaskStatusRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAigcTaskStatusResponse`
        def DescribeAigcTaskStatus(request)
          body = send_request('DescribeAigcTaskStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAigcTaskStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 调用该接口，用于查询AIGC生视频任务的进度以及获取生成结果。

        # @param request: Request instance for DescribeAigcVideoTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAigcVideoTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAigcVideoTaskResponse`
        def DescribeAigcVideoTask(request)
          body = send_request('DescribeAigcVideoTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAigcVideoTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询转动图模板列表，支持根据条件，分页查询。

        # @param request: Request instance for DescribeAnimatedGraphicsTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAnimatedGraphicsTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAnimatedGraphicsTemplatesResponse`
        def DescribeAnimatedGraphicsTemplates(request)
          body = send_request('DescribeAnimatedGraphicsTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAnimatedGraphicsTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询智能字幕热词库

        # @param request: Request instance for DescribeAsrHotwords.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAsrHotwordsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAsrHotwordsResponse`
        def DescribeAsrHotwords(request)
          body = send_request('DescribeAsrHotwords', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAsrHotwordsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取热词库列表

        # @param request: Request instance for DescribeAsrHotwordsList.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeAsrHotwordsListRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeAsrHotwordsListResponse`
        def DescribeAsrHotwordsList(request)
          body = send_request('DescribeAsrHotwordsList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAsrHotwordsListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 通过任务 ID 查询任务的执行状态和结果的详细信息（最多可以查询7天之内提交的任务）。

        # @param request: Request instance for DescribeBatchTaskDetail.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeBatchTaskDetailRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeBatchTaskDetailResponse`
        def DescribeBatchTaskDetail(request)
          body = send_request('DescribeBatchTaskDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBatchTaskDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询用户自定义数字水印模板，支持根据条件，分页查询。

        # @param request: Request instance for DescribeBlindWatermarkTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeBlindWatermarkTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeBlindWatermarkTemplatesResponse`
        def DescribeBlindWatermarkTemplates(request)
          body = send_request('DescribeBlindWatermarkTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBlindWatermarkTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询爆款复刻任务结果

        # @param request: Request instance for DescribeCloneViralTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeCloneViralTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeCloneViralTaskResponse`
        def DescribeCloneViralTask(request)
          body = send_request('DescribeCloneViralTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCloneViralTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据智能审核模板唯一标识，获取智能审核模板详情列表。返回结果包含符合条件的所有用户自定义模板及系统预置智能审核模板。

        # @param request: Request instance for DescribeContentReviewTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeContentReviewTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeContentReviewTemplatesResponse`
        def DescribeContentReviewTemplates(request)
          body = send_request('DescribeContentReviewTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeContentReviewTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询音色设计任务（异步）结果

        # @param request: Request instance for DescribeDesignTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeDesignTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeDesignTaskResponse`
        def DescribeDesignTask(request)
          body = send_request('DescribeDesignTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDesignTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据安全组反差关联的Flow信息。

        # @param request: Request instance for DescribeGroupAttachFlowsById.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeGroupAttachFlowsByIdRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeGroupAttachFlowsByIdResponse`
        def DescribeGroupAttachFlowsById(request)
          body = send_request('DescribeGroupAttachFlowsById', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeGroupAttachFlowsByIdResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询雪碧图模板，支持根据条件，分页查询。

        # @param request: Request instance for DescribeImageSpriteTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeImageSpriteTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeImageSpriteTemplatesResponse`
        def DescribeImageSpriteTemplates(request)
          body = send_request('DescribeImageSpriteTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeImageSpriteTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 通过任务 ID 查询任务的执行状态和结果的详细信息（最多可以查询7天之内提交的任务）。

        # @param request: Request instance for DescribeImageTaskDetail.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeImageTaskDetailRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeImageTaskDetailResponse`
        def DescribeImageTaskDetail(request)
          body = send_request('DescribeImageTaskDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeImageTaskDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 图片处理任务查询接口。

        # @param request: Request instance for DescribeImageTasks.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeImageTasksRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeImageTasksResponse`
        def DescribeImageTasks(request)
          body = send_request('DescribeImageTasks', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeImageTasksResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取直播录制模板

        # @param request: Request instance for DescribeLiveRecordTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeLiveRecordTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeLiveRecordTemplatesResponse`
        def DescribeLiveRecordTemplates(request)
          body = send_request('DescribeLiveRecordTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLiveRecordTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询用户开通mps信息，是否开通/授权。

        # @param request: Request instance for DescribeMDPMPSUserInfo.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeMDPMPSUserInfoRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeMDPMPSUserInfoResponse`
        def DescribeMDPMPSUserInfo(request)
          body = send_request('DescribeMDPMPSUserInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMDPMPSUserInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取媒体的元信息，包括视频画面宽、高、编码格式、时长、帧率等。

        # @param request: Request instance for DescribeMediaMetaData.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeMediaMetaDataRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeMediaMetaDataResponse`
        def DescribeMediaMetaData(request)
          body = send_request('DescribeMediaMetaData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMediaMetaDataResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 按 TaskId 查询多模态理解任务结果

        # @param request: Request instance for DescribeModelChatTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeModelChatTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeModelChatTaskResponse`
        def DescribeModelChatTask(request)
          body = send_request('DescribeModelChatTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeModelChatTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于查询素材样本信息，支持根据素材 ID、名称、标签，分页查询。

        # @param request: Request instance for DescribePersonSamples.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribePersonSamplesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribePersonSamplesResponse`
        def DescribePersonSamples(request)
          body = send_request('DescribePersonSamples', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePersonSamplesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询图片处理模板列表。

        # @param request: Request instance for DescribeProcessImageTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeProcessImageTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeProcessImageTemplatesResponse`
        def DescribeProcessImageTemplates(request)
          body = send_request('DescribeProcessImageTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeProcessImageTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询用户自定义媒体质检模板，支持根据条件，分页查询。

        # @param request: Request instance for DescribeQualityControlTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeQualityControlTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeQualityControlTemplatesResponse`
        def DescribeQualityControlTemplates(request)
          body = send_request('DescribeQualityControlTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeQualityControlTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询SSAI开通状态

        # @param request: Request instance for DescribeSSAIActivateState.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeSSAIActivateStateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeSSAIActivateStateResponse`
        def DescribeSSAIActivateState(request)
          body = send_request('DescribeSSAIActivateState', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSSAIActivateStateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询采样截图模板，支持根据条件，分页查询。

        # @param request: Request instance for DescribeSampleSnapshotTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeSampleSnapshotTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeSampleSnapshotTemplatesResponse`
        def DescribeSampleSnapshotTemplates(request)
          body = send_request('DescribeSampleSnapshotTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSampleSnapshotTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询编排。

        # @param request: Request instance for DescribeSchedules.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeSchedulesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeSchedulesResponse`
        def DescribeSchedules(request)
          body = send_request('DescribeSchedules', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSchedulesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据智能擦除模板唯一标识，获取智能擦除模板详情列表。返回结果包含符合条件的所有用户自定义智能擦除模板及系统预置智能擦除模板

        # @param request: Request instance for DescribeSmartEraseTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeSmartEraseTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeSmartEraseTemplatesResponse`
        def DescribeSmartEraseTemplates(request)
          body = send_request('DescribeSmartEraseTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSmartEraseTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据智能字幕 模板唯一标识，获取智能字幕模板详情列表。返回结果包含符合条件的所有用户自定义智能字幕模板及系统预置智能字幕模板

        # @param request: Request instance for DescribeSmartSubtitleTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeSmartSubtitleTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeSmartSubtitleTemplatesResponse`
        def DescribeSmartSubtitleTemplates(request)
          body = send_request('DescribeSmartSubtitleTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSmartSubtitleTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询指定时间点截图模板，支持根据条件，分页查询。

        # @param request: Request instance for DescribeSnapshotByTimeOffsetTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeSnapshotByTimeOffsetTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeSnapshotByTimeOffsetTemplatesResponse`
        def DescribeSnapshotByTimeOffsetTemplates(request)
          body = send_request('DescribeSnapshotByTimeOffsetTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSnapshotByTimeOffsetTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体传输开通状态。

        # @param request: Request instance for DescribeStreamLinkActivateState.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkActivateStateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkActivateStateResponse`
        def DescribeStreamLinkActivateState(request)
          body = send_request('DescribeStreamLinkActivateState', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkActivateStateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体传输事件的配置信息。

        # @param request: Request instance for DescribeStreamLinkEvent.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkEventRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkEventResponse`
        def DescribeStreamLinkEvent(request)
          body = send_request('DescribeStreamLinkEvent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkEventResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体传输事件关联的所有媒体输入流的配置信息。

        # @param request: Request instance for DescribeStreamLinkEventAttachedFlows.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkEventAttachedFlowsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkEventAttachedFlowsResponse`
        def DescribeStreamLinkEventAttachedFlows(request)
          body = send_request('DescribeStreamLinkEventAttachedFlows', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkEventAttachedFlowsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量查询媒体传输事件的配置信息。

        # @param request: Request instance for DescribeStreamLinkEvents.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkEventsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkEventsResponse`
        def DescribeStreamLinkEvents(request)
          body = send_request('DescribeStreamLinkEvents', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkEventsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体输入流的配置信息。

        # @param request: Request instance for DescribeStreamLinkFlow.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowResponse`
        def DescribeStreamLinkFlow(request)
          body = send_request('DescribeStreamLinkFlow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkFlowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体传输流的日志信息。

        # @param request: Request instance for DescribeStreamLinkFlowLogs.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowLogsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowLogsResponse`
        def DescribeStreamLinkFlowLogs(request)
          body = send_request('DescribeStreamLinkFlowLogs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkFlowLogsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体传输流的媒体质量数据。

        # @param request: Request instance for DescribeStreamLinkFlowMediaStatistics.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowMediaStatisticsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowMediaStatisticsResponse`
        def DescribeStreamLinkFlowMediaStatistics(request)
          body = send_request('DescribeStreamLinkFlowMediaStatistics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkFlowMediaStatisticsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 实时查询流的当前状态

        # @param request: Request instance for DescribeStreamLinkFlowRealtimeStatus.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowRealtimeStatusRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowRealtimeStatusResponse`
        def DescribeStreamLinkFlowRealtimeStatus(request)
          body = send_request('DescribeStreamLinkFlowRealtimeStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkFlowRealtimeStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体传输流的SRT质量数据。

        # @param request: Request instance for DescribeStreamLinkFlowSRTStatistics.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowSRTStatisticsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowSRTStatisticsResponse`
        def DescribeStreamLinkFlowSRTStatistics(request)
          body = send_request('DescribeStreamLinkFlowSRTStatistics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkFlowSRTStatisticsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体传输流的媒体质量数据。

        # @param request: Request instance for DescribeStreamLinkFlowStatistics.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowStatisticsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowStatisticsResponse`
        def DescribeStreamLinkFlowStatistics(request)
          body = send_request('DescribeStreamLinkFlowStatistics', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkFlowStatisticsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量查询媒体输入流的配置信息。

        # @param request: Request instance for DescribeStreamLinkFlows.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkFlowsResponse`
        def DescribeStreamLinkFlows(request)
          body = send_request('DescribeStreamLinkFlows', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkFlowsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体传输所有地区。

        # @param request: Request instance for DescribeStreamLinkRegions.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkRegionsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkRegionsResponse`
        def DescribeStreamLinkRegions(request)
          body = send_request('DescribeStreamLinkRegions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkRegionsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量查询安全组信息。

        # @param request: Request instance for DescribeStreamLinkSecurityGroups.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkSecurityGroupsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamLinkSecurityGroupsResponse`
        def DescribeStreamLinkSecurityGroups(request)
          body = send_request('DescribeStreamLinkSecurityGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamLinkSecurityGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体封装用户开通情况。

        # @param request: Request instance for DescribeStreamPackageActivateState.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageActivateStateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageActivateStateResponse`
        def DescribeStreamPackageActivateState(request)
          body = send_request('DescribeStreamPackageActivateState', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageActivateStateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体包装线性组装频道信息。

        # @param request: Request instance for DescribeStreamPackageLinearAssemblyChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyChannelResponse`
        def DescribeStreamPackageLinearAssemblyChannel(request)
          body = send_request('DescribeStreamPackageLinearAssemblyChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageLinearAssemblyChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询线性组装频道告警信息。

        # @param request: Request instance for DescribeStreamPackageLinearAssemblyChannelAlerts.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyChannelAlertsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyChannelAlertsResponse`
        def DescribeStreamPackageLinearAssemblyChannelAlerts(request)
          body = send_request('DescribeStreamPackageLinearAssemblyChannelAlerts', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageLinearAssemblyChannelAlertsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询线性组装频道信息列表。

        # @param request: Request instance for DescribeStreamPackageLinearAssemblyChannels.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyChannelsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyChannelsResponse`
        def DescribeStreamPackageLinearAssemblyChannels(request)
          body = send_request('DescribeStreamPackageLinearAssemblyChannels', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageLinearAssemblyChannelsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体包装Program信息。

        # @param request: Request instance for DescribeStreamPackageLinearAssemblyProgram.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyProgramRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyProgramResponse`
        def DescribeStreamPackageLinearAssemblyProgram(request)
          body = send_request('DescribeStreamPackageLinearAssemblyProgram', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageLinearAssemblyProgramResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询Programe信息列表。

        # @param request: Request instance for DescribeStreamPackageLinearAssemblyProgramSchedules.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyProgramSchedulesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyProgramSchedulesResponse`
        def DescribeStreamPackageLinearAssemblyProgramSchedules(request)
          body = send_request('DescribeStreamPackageLinearAssemblyProgramSchedules', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageLinearAssemblyProgramSchedulesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询Programe信息列表。

        # @param request: Request instance for DescribeStreamPackageLinearAssemblyPrograms.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyProgramsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyProgramsResponse`
        def DescribeStreamPackageLinearAssemblyPrograms(request)
          body = send_request('DescribeStreamPackageLinearAssemblyPrograms', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageLinearAssemblyProgramsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 频道线性组装用量查询

        # @param request: Request instance for DescribeStreamPackageLinearAssemblyUsage.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyUsageRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageLinearAssemblyUsageResponse`
        def DescribeStreamPackageLinearAssemblyUsage(request)
          body = send_request('DescribeStreamPackageLinearAssemblyUsage', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageLinearAssemblyUsageResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询广告插入配置。

        # @param request: Request instance for DescribeStreamPackageSSAIChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSSAIChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSSAIChannelResponse`
        def DescribeStreamPackageSSAIChannel(request)
          body = send_request('DescribeStreamPackageSSAIChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageSSAIChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量查询广告插入配置。

        # @param request: Request instance for DescribeStreamPackageSSAIChannels.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSSAIChannelsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSSAIChannelsResponse`
        def DescribeStreamPackageSSAIChannels(request)
          body = send_request('DescribeStreamPackageSSAIChannels', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageSSAIChannelsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # SSAI广告替换用量查询

        # @param request: Request instance for DescribeStreamPackageSSAIUsage.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSSAIUsageRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSSAIUsageResponse`
        def DescribeStreamPackageSSAIUsage(request)
          body = send_request('DescribeStreamPackageSSAIUsage', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageSSAIUsageResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体包装Source信息。

        # @param request: Request instance for DescribeStreamPackageSource.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourceRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourceResponse`
        def DescribeStreamPackageSource(request)
          body = send_request('DescribeStreamPackageSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询线性组装Source告警信息。

        # @param request: Request instance for DescribeStreamPackageSourceAlerts.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourceAlertsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourceAlertsResponse`
        def DescribeStreamPackageSourceAlerts(request)
          body = send_request('DescribeStreamPackageSourceAlerts', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageSourceAlertsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询媒体包装SourceLocation信息。

        # @param request: Request instance for DescribeStreamPackageSourceLocation.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourceLocationRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourceLocationResponse`
        def DescribeStreamPackageSourceLocation(request)
          body = send_request('DescribeStreamPackageSourceLocation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageSourceLocationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询SourceLocation信息列表。

        # @param request: Request instance for DescribeStreamPackageSourceLocations.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourceLocationsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourceLocationsResponse`
        def DescribeStreamPackageSourceLocations(request)
          body = send_request('DescribeStreamPackageSourceLocations', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageSourceLocationsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询Source信息列表。

        # @param request: Request instance for DescribeStreamPackageSources.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourcesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeStreamPackageSourcesResponse`
        def DescribeStreamPackageSources(request)
          body = send_request('DescribeStreamPackageSources', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeStreamPackageSourcesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据字幕压制模板唯一标识，获取字幕压制模板详情列表。返回结果包含符合条件的所有用户自定义字幕压制模板及系统预置字幕压制模板

        # @param request: Request instance for DescribeSubtitleEmbedTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeSubtitleEmbedTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeSubtitleEmbedTemplatesResponse`
        def DescribeSubtitleEmbedTemplates(request)
          body = send_request('DescribeSubtitleEmbedTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSubtitleEmbedTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 通过任务 ID 查询任务的执行状态和结果的详细信息（最多可以查询7天之内提交的任务）。

        # @param request: Request instance for DescribeTaskDetail.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeTaskDetailRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeTaskDetailResponse`
        def DescribeTaskDetail(request)
          body = send_request('DescribeTaskDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTaskDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # * 该接口用于查询任务列表；
        # * 当列表数据比较多时，单次接口调用无法拉取整个列表，可通过 ScrollToken 参数，分批拉取；
        # * 只能查询到最近七天（168小时）内的任务。

        # @param request: Request instance for DescribeTasks.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeTasksRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeTasksResponse`
        def DescribeTasks(request)
          body = send_request('DescribeTasks', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTasksResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询异步语音合成任务结果

        # @param request: Request instance for DescribeTextToSpeechAsyncTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeTextToSpeechAsyncTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeTextToSpeechAsyncTaskResponse`
        def DescribeTextToSpeechAsyncTask(request)
          body = send_request('DescribeTextToSpeechAsyncTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTextToSpeechAsyncTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据转码模板唯一标识，获取转码模板详情列表。返回结果包含符合条件的所有用户自定义模板及[系统预置转码模板](https://cloud.tencent.com/document/product/266/33476#.E9.A2.84.E7.BD.AE.E8.BD.AC.E7.A0.81.E6.A8.A1.E6.9D.BF)。

        # @param request: Request instance for DescribeTranscodeTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeTranscodeTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeTranscodeTemplatesResponse`
        def DescribeTranscodeTemplates(request)
          body = send_request('DescribeTranscodeTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeTranscodeTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口返回查询时间范围内每天使用的媒体处理用量信息。
        #    1. 可以查询最近365天内的媒体处理统计数据。
        #    2. 查询时间跨度不超过90天。

        # @param request: Request instance for DescribeUsageData.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeUsageDataRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeUsageDataResponse`
        def DescribeUsageData(request)
          body = send_request('DescribeUsageData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUsageDataResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据任务ID查询视频入库任务的状态。

        # @param request: Request instance for DescribeVideoDatabaseEntryTaskDetail.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeVideoDatabaseEntryTaskDetailRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeVideoDatabaseEntryTaskDetailResponse`
        def DescribeVideoDatabaseEntryTaskDetail(request)
          body = send_request('DescribeVideoDatabaseEntryTaskDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeVideoDatabaseEntryTaskDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据任务ID查询视频检索任务的状态。

        # @param request: Request instance for DescribeVideoSearchTaskDetail.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeVideoSearchTaskDetailRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeVideoSearchTaskDetailResponse`
        def DescribeVideoSearchTaskDetail(request)
          body = send_request('DescribeVideoSearchTaskDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeVideoSearchTaskDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 同步接口。查询可用音色，支持通过类型、标签、语言等条件检索音色

        # @param request: Request instance for DescribeVoices.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeVoicesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeVoicesResponse`
        def DescribeVoices(request)
          body = send_request('DescribeVoices', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeVoicesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询用户自定义水印模板，支持根据条件，分页查询。

        # @param request: Request instance for DescribeWatermarkTemplates.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeWatermarkTemplatesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeWatermarkTemplatesResponse`
        def DescribeWatermarkTemplates(request)
          body = send_request('DescribeWatermarkTemplates', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWatermarkTemplatesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于根据应用场景、关键词、标签，分页查询关键词样本信息。

        # @param request: Request instance for DescribeWordSamples.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeWordSamplesRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeWordSamplesResponse`
        def DescribeWordSamples(request)
          body = send_request('DescribeWordSamples', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWordSamplesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据工作流 ID，获取工作流详情列表。

        # @param request: Request instance for DescribeWorkflows.
        # @type request: :class:`Tencentcloud::mps::V20190612::DescribeWorkflowsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DescribeWorkflowsResponse`
        def DescribeWorkflows(request)
          body = send_request('DescribeWorkflows', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeWorkflowsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 音色设计，根据prompt生成音色ID。克隆/设计音色数量上限默认100

        # @param request: Request instance for DesignVoiceAsync.
        # @type request: :class:`Tencentcloud::mps::V20190612::DesignVoiceAsyncRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DesignVoiceAsyncResponse`
        def DesignVoiceAsync(request)
          body = send_request('DesignVoiceAsync', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DesignVoiceAsyncResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 快速探测视频文件的硬字幕区域

        # @param request: Request instance for DetectVideoSubtitleArea.
        # @type request: :class:`Tencentcloud::mps::V20190612::DetectVideoSubtitleAreaRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DetectVideoSubtitleAreaResponse`
        def DetectVideoSubtitleArea(request)
          body = send_request('DetectVideoSubtitleArea', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DetectVideoSubtitleAreaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 快速探测视频文件是否包含水印

        # @param request: Request instance for DetectVideoWatermark.
        # @type request: :class:`Tencentcloud::mps::V20190612::DetectVideoWatermarkRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DetectVideoWatermarkResponse`
        def DetectVideoWatermark(request)
          body = send_request('DetectVideoWatermark', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DetectVideoWatermarkResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 禁用自动化触发编排任务。

        # @param request: Request instance for DisableSchedule.
        # @type request: :class:`Tencentcloud::mps::V20190612::DisableScheduleRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DisableScheduleResponse`
        def DisableSchedule(request)
          body = send_request('DisableSchedule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DisableScheduleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 禁用工作流。

        # @param request: Request instance for DisableWorkflow.
        # @type request: :class:`Tencentcloud::mps::V20190612::DisableWorkflowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DisableWorkflowResponse`
        def DisableWorkflow(request)
          body = send_request('DisableWorkflow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DisableWorkflowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量解绑安全组下面关联的输入输出。

        # @param request: Request instance for DisassociateSecurityGroup.
        # @type request: :class:`Tencentcloud::mps::V20190612::DisassociateSecurityGroupRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::DisassociateSecurityGroupResponse`
        def DisassociateSecurityGroup(request)
          body = send_request('DisassociateSecurityGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DisassociateSecurityGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对视频进行编辑，生成一个新的视频。编辑的功能包括：


        # 一、**剪辑任务**：简单的视频剪辑，如剪辑、拼接等
        # 1. 对一个文件进行剪辑，生成一个新的视频；
        # 2. 对多个文件进行拼接，生成一个新的视频；
        # 3. 对多个文件进行剪辑，然后再拼接，生成一个新的视频。

        # 二、**合成任务**：通过接口描述信息，合成一个新的视频。
        # 1. 多轨道（视频、音频、字幕）、多类型元素（视频、图片、音频、文字、空）
        # 2. 图像级别：贴图、缩放、任意角度旋转、镜像等
        # 3. 音频级别：音量控制、淡入淡出、混音等
        # 4. 视频级别：转场、倍数播放、拼接、剪切、字幕、画中画、音画分离、出入场动效等

        # @param request: Request instance for EditMedia.
        # @type request: :class:`Tencentcloud::mps::V20190612::EditMediaRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::EditMediaResponse`
        def EditMedia(request)
          body = send_request('EditMedia', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = EditMediaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 模型embedding 接口

        # @param request: Request instance for EmbeddingData.
        # @type request: :class:`Tencentcloud::mps::V20190612::EmbeddingDataRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::EmbeddingDataResponse`
        def EmbeddingData(request)
          body = send_request('EmbeddingData', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = EmbeddingDataResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 启用自动化触发编排任务。

        # @param request: Request instance for EnableSchedule.
        # @type request: :class:`Tencentcloud::mps::V20190612::EnableScheduleRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::EnableScheduleResponse`
        def EnableSchedule(request)
          body = send_request('EnableSchedule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = EnableScheduleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 启用工作流。

        # @param request: Request instance for EnableWorkflow.
        # @type request: :class:`Tencentcloud::mps::V20190612::EnableWorkflowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::EnableWorkflowResponse`
        def EnableWorkflow(request)
          body = send_request('EnableWorkflow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = EnableWorkflowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口仅用于定制开发的特殊场景，除非云媒体处理客服人员主动告知您需要使用本接口，其它情况请勿调用。

        # @param request: Request instance for ExecuteFunction.
        # @type request: :class:`Tencentcloud::mps::V20190612::ExecuteFunctionRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ExecuteFunctionResponse`
        def ExecuteFunction(request)
          body = send_request('ExecuteFunction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExecuteFunctionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 用于发起提取视频数字水印任务，提取结果可以通过DescribeTaskDetail查询。

        # @param request: Request instance for ExtractBlindWatermark.
        # @type request: :class:`Tencentcloud::mps::V20190612::ExtractBlindWatermarkRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ExtractBlindWatermarkResponse`
        def ExtractBlindWatermark(request)
          body = send_request('ExtractBlindWatermark', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExtractBlindWatermarkResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对已发起的任务进行管理。

        # @param request: Request instance for ManageTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::ManageTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ManageTaskResponse`
        def ManageTask(request)
          body = send_request('ManageTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ManageTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义内容分析模板。

        # 注意：模板 ID 10000 以下的为系统预置模板，不允许修改。

        # @param request: Request instance for ModifyAIAnalysisTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyAIAnalysisTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyAIAnalysisTemplateResponse`
        def ModifyAIAnalysisTemplate(request)
          body = send_request('ModifyAIAnalysisTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAIAnalysisTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义内容识别模板。

        # @param request: Request instance for ModifyAIRecognitionTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyAIRecognitionTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyAIRecognitionTemplateResponse`
        def ModifyAIRecognitionTemplate(request)
          body = send_request('ModifyAIRecognitionTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAIRecognitionTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改转自适应码流模板

        # @param request: Request instance for ModifyAdaptiveDynamicStreamingTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyAdaptiveDynamicStreamingTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyAdaptiveDynamicStreamingTemplateResponse`
        def ModifyAdaptiveDynamicStreamingTemplate(request)
          body = send_request('ModifyAdaptiveDynamicStreamingTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAdaptiveDynamicStreamingTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义转动图模板。

        # @param request: Request instance for ModifyAnimatedGraphicsTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyAnimatedGraphicsTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyAnimatedGraphicsTemplateResponse`
        def ModifyAnimatedGraphicsTemplate(request)
          body = send_request('ModifyAnimatedGraphicsTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAnimatedGraphicsTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 智能字幕更新热词库接口

        # @param request: Request instance for ModifyAsrHotwords.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyAsrHotwordsRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyAsrHotwordsResponse`
        def ModifyAsrHotwords(request)
          body = send_request('ModifyAsrHotwords', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAsrHotwordsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义数字水印模板，数字水印类型不允许修改。

        # @param request: Request instance for ModifyBlindWatermarkTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyBlindWatermarkTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyBlindWatermarkTemplateResponse`
        def ModifyBlindWatermarkTemplate(request)
          body = send_request('ModifyBlindWatermarkTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBlindWatermarkTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义内容审核模板。

        # @param request: Request instance for ModifyContentReviewTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyContentReviewTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyContentReviewTemplateResponse`
        def ModifyContentReviewTemplate(request)
          body = send_request('ModifyContentReviewTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyContentReviewTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改 AIGC 文档生视频任务状态。

        # 包含 confirm（确认当前阶段）和 regenerate（重新生成当前阶段）两种动作含义。

        # @param request: Request instance for ModifyDocToVideoTaskStatus.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyDocToVideoTaskStatusRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyDocToVideoTaskStatusResponse`
        def ModifyDocToVideoTaskStatus(request)
          body = send_request('ModifyDocToVideoTaskStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDocToVideoTaskStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义雪碧图模板。

        # @param request: Request instance for ModifyImageSpriteTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyImageSpriteTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyImageSpriteTemplateResponse`
        def ModifyImageSpriteTemplate(request)
          body = send_request('ModifyImageSpriteTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyImageSpriteTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改直播录制模板

        # @param request: Request instance for ModifyLiveRecordTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyLiveRecordTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyLiveRecordTemplateResponse`
        def ModifyLiveRecordTemplate(request)
          body = send_request('ModifyLiveRecordTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyLiveRecordTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于根据素材 ID，修改素材样本信息，包括名称、描述的修改，以及五官、标签的添加、删除、重置操作。五官删除操作需保证至少剩余 1 张图片，否则，请使用重置操作。

        # @param request: Request instance for ModifyPersonSample.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyPersonSampleRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyPersonSampleResponse`
        def ModifyPersonSample(request)
          body = send_request('ModifyPersonSample', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyPersonSampleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改图片处理模板。

        # @param request: Request instance for ModifyProcessImageTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyProcessImageTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyProcessImageTemplateResponse`
        def ModifyProcessImageTemplate(request)
          body = send_request('ModifyProcessImageTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyProcessImageTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改媒体质检模板。

        # @param request: Request instance for ModifyQualityControlTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyQualityControlTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyQualityControlTemplateResponse`
        def ModifyQualityControlTemplate(request)
          body = send_request('ModifyQualityControlTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyQualityControlTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义采样截图模板。

        # @param request: Request instance for ModifySampleSnapshotTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifySampleSnapshotTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifySampleSnapshotTemplateResponse`
        def ModifySampleSnapshotTemplate(request)
          body = send_request('ModifySampleSnapshotTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySampleSnapshotTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改编排

        # @param request: Request instance for ModifySchedule.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyScheduleRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyScheduleResponse`
        def ModifySchedule(request)
          body = send_request('ModifySchedule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyScheduleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义智能擦除模板。

        # @param request: Request instance for ModifySmartEraseTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifySmartEraseTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifySmartEraseTemplateResponse`
        def ModifySmartEraseTemplate(request)
          body = send_request('ModifySmartEraseTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySmartEraseTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义智能字幕模板。

        # @param request: Request instance for ModifySmartSubtitleTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifySmartSubtitleTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifySmartSubtitleTemplateResponse`
        def ModifySmartSubtitleTemplate(request)
          body = send_request('ModifySmartSubtitleTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySmartSubtitleTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义指定时间点截图模板。

        # @param request: Request instance for ModifySnapshotByTimeOffsetTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifySnapshotByTimeOffsetTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifySnapshotByTimeOffsetTemplateResponse`
        def ModifySnapshotByTimeOffsetTemplate(request)
          body = send_request('ModifySnapshotByTimeOffsetTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySnapshotByTimeOffsetTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改媒体传输的事件配置信息。

        # @param request: Request instance for ModifyStreamLinkEvent.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkEventRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkEventResponse`
        def ModifyStreamLinkEvent(request)
          body = send_request('ModifyStreamLinkEvent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamLinkEventResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改媒体传输的传输流配置信息。

        # @param request: Request instance for ModifyStreamLinkFlow.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkFlowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkFlowResponse`
        def ModifyStreamLinkFlow(request)
          body = send_request('ModifyStreamLinkFlow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamLinkFlowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改媒体传输流的输入信息。

        # @param request: Request instance for ModifyStreamLinkInput.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkInputRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkInputResponse`
        def ModifyStreamLinkInput(request)
          body = send_request('ModifyStreamLinkInput', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamLinkInputResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改媒体传输流的输出配置。

        # @param request: Request instance for ModifyStreamLinkOutputInfo.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkOutputInfoRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkOutputInfoResponse`
        def ModifyStreamLinkOutputInfo(request)
          body = send_request('ModifyStreamLinkOutputInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamLinkOutputInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新安全组。

        # @param request: Request instance for ModifyStreamLinkSecurityGroup.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkSecurityGroupRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamLinkSecurityGroupResponse`
        def ModifyStreamLinkSecurityGroup(request)
          body = send_request('ModifyStreamLinkSecurityGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamLinkSecurityGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改媒体包装Source信息。

        # @param request: Request instance for ModifyStreamPackageLinearAssemblyChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageLinearAssemblyChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageLinearAssemblyChannelResponse`
        def ModifyStreamPackageLinearAssemblyChannel(request)
          body = send_request('ModifyStreamPackageLinearAssemblyChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamPackageLinearAssemblyChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改媒体包装Program信息。

        # @param request: Request instance for ModifyStreamPackageLinearAssemblyProgram.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageLinearAssemblyProgramRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageLinearAssemblyProgramResponse`
        def ModifyStreamPackageLinearAssemblyProgram(request)
          body = send_request('ModifyStreamPackageLinearAssemblyProgram', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamPackageLinearAssemblyProgramResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改广告插入配置。

        # @param request: Request instance for ModifyStreamPackageSSAIChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageSSAIChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageSSAIChannelResponse`
        def ModifyStreamPackageSSAIChannel(request)
          body = send_request('ModifyStreamPackageSSAIChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamPackageSSAIChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改媒体包装Source信息。

        # @param request: Request instance for ModifyStreamPackageSource.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageSourceRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageSourceResponse`
        def ModifyStreamPackageSource(request)
          body = send_request('ModifyStreamPackageSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamPackageSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改媒体包装SourceLocation信息。

        # @param request: Request instance for ModifyStreamPackageSourceLocation.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageSourceLocationRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyStreamPackageSourceLocationResponse`
        def ModifyStreamPackageSourceLocation(request)
          body = send_request('ModifyStreamPackageSourceLocation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyStreamPackageSourceLocationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义字幕压制模板。

        # @param request: Request instance for ModifySubtitleEmbedTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifySubtitleEmbedTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifySubtitleEmbedTemplateResponse`
        def ModifySubtitleEmbedTemplate(request)
          body = send_request('ModifySubtitleEmbedTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifySubtitleEmbedTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义转码模板信息。

        # @param request: Request instance for ModifyTranscodeTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyTranscodeTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyTranscodeTemplateResponse`
        def ModifyTranscodeTemplate(request)
          body = send_request('ModifyTranscodeTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyTranscodeTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户自定义水印模板，水印类型不允许修改。

        # @param request: Request instance for ModifyWatermarkTemplate.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyWatermarkTemplateRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyWatermarkTemplateResponse`
        def ModifyWatermarkTemplate(request)
          body = send_request('ModifyWatermarkTemplate', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyWatermarkTemplateResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口用于修改关键词的应用场景、标签，关键词本身不可修改，如需修改，可删除重建。

        # @param request: Request instance for ModifyWordSample.
        # @type request: :class:`Tencentcloud::mps::V20190612::ModifyWordSampleRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ModifyWordSampleResponse`
        def ModifyWordSample(request)
          body = send_request('ModifyWordSample', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyWordSampleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 从 CMQ 获取到消息后，从消息的 msgBody 字段中解析出 MPS 直播流处理事件通知的内容。
        # 该接口不用于发起网络调用，而是用来帮助生成各个语言平台的 SDK，您可以参考 SDK 中的解析实现事件通知的解析。

        # @param request: Request instance for ParseLiveStreamProcessNotification.
        # @type request: :class:`Tencentcloud::mps::V20190612::ParseLiveStreamProcessNotificationRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ParseLiveStreamProcessNotificationResponse`
        def ParseLiveStreamProcessNotification(request)
          body = send_request('ParseLiveStreamProcessNotification', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ParseLiveStreamProcessNotificationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 从 CMQ 获取到消息后，从消息的 msgBody 字段中解析出 MPS 事件通知的内容。
        # 该接口不用于发起网络调用，而是用来帮助生成各个语言平台的 SDK，您可以参考 SDK 中的解析函数，实现事件通知的解析。

        # @param request: Request instance for ParseNotification.
        # @type request: :class:`Tencentcloud::mps::V20190612::ParseNotificationRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ParseNotificationResponse`
        def ParseNotification(request)
          body = send_request('ParseNotification', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ParseNotificationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 发起图片处理，功能包括：
        # 1. 格式转换；
        # 2. 图像增强；
        # 3. 图像擦除;
        # 4. 数字水印；
        # 5. 美颜滤镜；

        # @param request: Request instance for ProcessImage.
        # @type request: :class:`Tencentcloud::mps::V20190612::ProcessImageRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ProcessImageResponse`
        def ProcessImage(request)
          body = send_request('ProcessImage', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ProcessImageResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对直播流媒体发起处理任务，功能包括：

        # * 智能内容审核（画面鉴黄、敏感信息检测、声音鉴黄）；
        # * 智能内容识别（人脸、文本全文、文本关键词、语音全文、语音关键词、语音实时翻译、物体识别、游戏打点）。
        # * 智能内容分析（拆条，集锦）。
        # * 质检（直播流格式诊断、音画内容检测（抖动、模糊、低光照、过曝光、黑边、白边、黑屏、白屏、花屏、噪点、马赛克、二维码等）、无参考打分）。
        # * 录制

        # 直播流处理事件通知支持HTTP回调，也支持实时写入用户指定的消息队列 CMQ 中，用户从消息队列 CMQ 中获取事件通知结果，同时处理过程中存在输出文件的，会写入用户指定的输出文件的目标存储中。

        # @param request: Request instance for ProcessLiveStream.
        # @type request: :class:`Tencentcloud::mps::V20190612::ProcessLiveStreamRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ProcessLiveStreamResponse`
        def ProcessLiveStream(request)
          body = send_request('ProcessLiveStream', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ProcessLiveStreamResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对 URL视频链接 或 COS 中的媒体文件发起处理任务，功能包括：
        # - 音视频转码（例如普通转码、极速高清转码、音视频增强、添加明水印、添加数字水印）；
        # - 音视频转自适应码流；
        # - 视频转动图；
        # - 对视频按指定时间点截图；
        # - 对视频采样截图；
        # - 对视频截图雪碧图；
        # - 媒体质检（例如媒体格式诊断、音画内容检测、无参考打分，其中音画内容检测主要针对抖动、模糊、低光照、过曝光、花屏、噪点、马赛克、二维码等问题）;
        # - 智能字幕（例如生成字幕并翻译）；
        # - 智能擦除（例如去水印、去字幕、隐私保护）；
        # - 智能内容审核（例如鉴黄、敏感信息检测）；
        # - 智能内容分析（例如标签、分类、封面、按帧标签、拆条、集锦、片头片尾、游戏打点）；
        # - 智能内容识别（例如人脸、文本全文、文本关键词、语音全文、语音关键词、语音翻译、物体识别）；

        # @param request: Request instance for ProcessMedia.
        # @type request: :class:`Tencentcloud::mps::V20190612::ProcessMediaRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ProcessMediaResponse`
        def ProcessMedia(request)
          body = send_request('ProcessMedia', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ProcessMediaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询混元 3D 任务结果。传入 SubmitHunyuan3DTask 返回的 TaskId 轮询任务状态：WAIT（排队或等待）、RUN（执行中）、DONE（成功，ResultFile3Ds 有值）、FAIL（失败，ErrorCode / ErrorMessage 有值）。任务执行失败走平铺 ErrorCode / ErrorMessage；接口调用本身的错误（如 TaskId 不存在）走 Response.Error 错误信封。

        # @param request: Request instance for QueryHunyuan3DTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::QueryHunyuan3DTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::QueryHunyuan3DTaskResponse`
        def QueryHunyuan3DTask(request)
          body = send_request('QueryHunyuan3DTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = QueryHunyuan3DTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 剧集项目查询

        # @param request: Request instance for QueryProject.
        # @type request: :class:`Tencentcloud::mps::V20190612::QueryProjectRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::QueryProjectResponse`
        def QueryProject(request)
          body = send_request('QueryProject', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = QueryProjectResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 同步接口，返回语音识别结果

        # @param request: Request instance for RecognizeAudio.
        # @type request: :class:`Tencentcloud::mps::V20190612::RecognizeAudioRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::RecognizeAudioResponse`
        def RecognizeAudio(request)
          body = send_request('RecognizeAudio', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RecognizeAudioResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 智能媒体识别，包含表情和动作识别。仅用于智学，其他调用无效。

        # @param request: Request instance for RecognizeMediaForZhiXue.
        # @type request: :class:`Tencentcloud::mps::V20190612::RecognizeMediaForZhiXueRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::RecognizeMediaForZhiXueResponse`
        def RecognizeMediaForZhiXue(request)
          body = send_request('RecognizeMediaForZhiXue', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RecognizeMediaForZhiXueResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 重新设置一个已经存在且处于禁用状态的工作流。

        # @param request: Request instance for ResetWorkflow.
        # @type request: :class:`Tencentcloud::mps::V20190612::ResetWorkflowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::ResetWorkflowResponse`
        def ResetWorkflow(request)
          body = send_request('ResetWorkflow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ResetWorkflowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 启动媒体传输流。

        # @param request: Request instance for StartStreamLinkFlow.
        # @type request: :class:`Tencentcloud::mps::V20190612::StartStreamLinkFlowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::StartStreamLinkFlowResponse`
        def StartStreamLinkFlow(request)
          body = send_request('StartStreamLinkFlow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StartStreamLinkFlowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 启动媒体包装频道。

        # @param request: Request instance for StartStreamPackageLinearAssemblyChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::StartStreamPackageLinearAssemblyChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::StartStreamPackageLinearAssemblyChannelResponse`
        def StartStreamPackageLinearAssemblyChannel(request)
          body = send_request('StartStreamPackageLinearAssemblyChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StartStreamPackageLinearAssemblyChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 停止媒体传输流。

        # @param request: Request instance for StopStreamLinkFlow.
        # @type request: :class:`Tencentcloud::mps::V20190612::StopStreamLinkFlowRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::StopStreamLinkFlowResponse`
        def StopStreamLinkFlow(request)
          body = send_request('StopStreamLinkFlow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopStreamLinkFlowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 停止线性组装频道。

        # @param request: Request instance for StopStreamPackageLinearAssemblyChannel.
        # @type request: :class:`Tencentcloud::mps::V20190612::StopStreamPackageLinearAssemblyChannelRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::StopStreamPackageLinearAssemblyChannelResponse`
        def StopStreamPackageLinearAssemblyChannel(request)
          body = send_request('StopStreamPackageLinearAssemblyChannel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopStreamPackageLinearAssemblyChannelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 提交混元 3D 任务。支持 ModelVersion=3.1 / 3.6 / 3.6-flash，并按输入维度（Prompt / ImageUrl / MultiViewImages）与 GenerateType 路由到 8 类下游模型。任务异步执行，成功后返回 TaskId，请调用 QueryHunyuan3DTask 轮询结果。参数合法性主要由下游模型校验，网关仅校验 GenerateType 枚举与请求格式；不适用的参数可能被忽略或导致下游返回错误。

        # @param request: Request instance for SubmitHunyuan3DTask.
        # @type request: :class:`Tencentcloud::mps::V20190612::SubmitHunyuan3DTaskRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::SubmitHunyuan3DTaskResponse`
        def SubmitHunyuan3DTask(request)
          body = send_request('SubmitHunyuan3DTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = SubmitHunyuan3DTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 同步接口，返回克隆音色ID或合成音频结果。克隆/设计音色数量上限默认100

        # @param request: Request instance for SyncDubbing.
        # @type request: :class:`Tencentcloud::mps::V20190612::SyncDubbingRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::SyncDubbingResponse`
        def SyncDubbing(request)
          body = send_request('SyncDubbing', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = SyncDubbingResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 同步语音合成，根据输入文本和指定音色生成语音

        # @param request: Request instance for TextToSpeech.
        # @type request: :class:`Tencentcloud::mps::V20190612::TextToSpeechRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::TextToSpeechResponse`
        def TextToSpeech(request)
          body = send_request('TextToSpeech', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = TextToSpeechResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 异步语音合成接口，支持长文本转语音

        # @param request: Request instance for TextToSpeechAsync.
        # @type request: :class:`Tencentcloud::mps::V20190612::TextToSpeechAsyncRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::TextToSpeechAsyncResponse`
        def TextToSpeechAsync(request)
          body = send_request('TextToSpeechAsync', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = TextToSpeechAsyncResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 文本翻译，使用 翻译字幕（附加语种）计费项，按1100字符（按照 Unicode 码点数 统计，hello 算5个字符，你好 算2个字符）/分钟折算到时长计费

        # @param request: Request instance for TextTranslation.
        # @type request: :class:`Tencentcloud::mps::V20190612::TextTranslationRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::TextTranslationResponse`
        def TextTranslation(request)
          body = send_request('TextTranslation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = TextTranslationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 剧集项目更新

        # @param request: Request instance for UpdateProject.
        # @type request: :class:`Tencentcloud::mps::V20190612::UpdateProjectRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::UpdateProjectResponse`
        def UpdateProject(request)
          body = send_request('UpdateProject', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateProjectResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新音色信息

        # @param request: Request instance for UpdateVoice.
        # @type request: :class:`Tencentcloud::mps::V20190612::UpdateVoiceRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::UpdateVoiceResponse`
        def UpdateVoice(request)
          body = send_request('UpdateVoice', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateVoiceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 提取视频中的盲水印。

        # @param request: Request instance for WithdrawsWatermark.
        # @type request: :class:`Tencentcloud::mps::V20190612::WithdrawsWatermarkRequest`
        # @rtype: :class:`Tencentcloud::mps::V20190612::WithdrawsWatermarkResponse`
        def WithdrawsWatermark(request)
          body = send_request('WithdrawsWatermark', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = WithdrawsWatermarkResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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