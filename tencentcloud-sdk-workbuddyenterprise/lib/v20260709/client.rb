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
  module Workbuddyenterprise
    module V20260709
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2026-07-09'
            api_endpoint = 'workbuddyenterprise.tencentcloudapi.com'
            sdk_version = 'WORKBUDDYENTERPRISE_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 把外部 agent 绑定到某 managed agent

        # @param request: Request instance for BindExternalAgent.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::BindExternalAgentRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::BindExternalAgentResponse`
        def BindExternalAgent(request)
          body = send_request('BindExternalAgent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BindExternalAgentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建一个新的 Managed Agent，同时自动生成 default 版本。配置采用 Manifest v2.0。

        # Manifest v2.0结构见数据结构 AgentManifest，字段明细与校验规则见[《Agent Manifest 字段说明》](https://cloud.tencent.com/document/product/1831/139534)。

        # @param request: Request instance for CreateAgent.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentResponse`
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

        # 按 Scope 提交一条自然语言修改指令，立即返回受理状态，最终结果通过 DescribeAgentMemorySummary 的 LatestEdit 查看。Scope=AGENT 仅创建人与管理员；Scope=USER 修改调用者本人的个人记忆，本人尚无记忆时直接返回 NO_CHANGE 且不创建 Space。同一 Space 的修改串行排队。记忆已关闭的 Agent 不接受修改。

        # @param request: Request instance for CreateAgentMemoryEdit.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentMemoryEditRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentMemoryEditResponse`
        def CreateAgentMemoryEdit(request)
          body = send_request('CreateAgentMemoryEdit', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAgentMemoryEditResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 整轮批准或驳回，仅 Agent 创建人与管理员可调用。批准发布所有未被单条驳回的变更，整轮驳回全部不发布。提交时实时校验：这一轮必须仍在待审；批准时重新拉取变更，确认没有未确认的冲突组（整轮驳回不受限）。批准不等于已写入：受理时 Status 恒为 SUBMITTING，后台跟踪到 SUCCEEDED 才算生效。同一轮的修正与审批按序处理；ClientToken 防止重复点击产生两次审批。记忆已关闭的 Agent 不接受审批。

        # @param request: Request instance for CreateAgentMemoryEvolutionReview.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentMemoryEvolutionReviewRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentMemoryEvolutionReviewResponse`
        def CreateAgentMemoryEvolutionReview(request)
          body = send_request('CreateAgentMemoryEvolutionReview', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAgentMemoryEvolutionReviewResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 按 Scope 导入文本：后端切分（每段不超过 9000 个字符）并按顺序逐段写入，立即返回受理结果，进度通过 DescribeAgentMemorySummary 的 LatestImport 查看。Content 最多 100000 个 Unicode 字符，切分后最多 50 段。同一 Space 上一次导入未结束时返回 ResourceInUse.MemoryImportRunning。重试：重新提交同一段文本即可，24 小时内已成功的段由平台去重复用，只重写失败的段。

        # @param request: Request instance for CreateAgentMemoryImport.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentMemoryImportRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentMemoryImportResponse`
        def CreateAgentMemoryImport(request)
          body = send_request('CreateAgentMemoryImport', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAgentMemoryImportResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 为指定 Agent 创建新的会话，返回会话 ID 和聊天凭证。

        # @param request: Request instance for CreateAgentSession.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentSessionRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentSessionResponse`
        def CreateAgentSession(request)
          body = send_request('CreateAgentSession', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAgentSessionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 完全新建版本：外部准备完整 Manifest 后直接传入，不引用任何已有版本。
        # Manifest v2.0结构见数据结构 AgentManifest，字段明细与校验规则见[《Agent Manifest 字段说明》](https://cloud.tencent.com/document/product/1831/139534)。

        # @param request: Request instance for CreateAgentVersion.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentVersionRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentVersionResponse`
        def CreateAgentVersion(request)
          body = send_request('CreateAgentVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAgentVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 基于源版本创建新版本：Manifest / Model / Description 传入即整体覆盖，未传则沿用源版本。

        # @param request: Request instance for CreateAgentVersionFromSource.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentVersionFromSourceRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateAgentVersionFromSourceResponse`
        def CreateAgentVersionFromSource(request)
          body = send_request('CreateAgentVersionFromSource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAgentVersionFromSourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建自动化任务。AgentConfig 由上游传入，managed-agent 仅做协议透传。

        # @param request: Request instance for CreateScheduledTask.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateScheduledTaskRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::CreateScheduledTaskResponse`
        def CreateScheduledTask(request)
          body = send_request('CreateScheduledTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateScheduledTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除指定的 Agent 及其所有版本。删除后不可恢复。

        # @param request: Request instance for DeleteAgent.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DeleteAgentRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DeleteAgentResponse`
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

        # 删除指定的自动化任务。删除后不可恢复。

        # @param request: Request instance for DeleteScheduledTask.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DeleteScheduledTaskRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DeleteScheduledTaskResponse`
        def DeleteScheduledTask(request)
          body = send_request('DeleteScheduledTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteScheduledTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除指定的物料，删除后不可恢复。

        # @param request: Request instance for DeleteSessionArtifactList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DeleteSessionArtifactListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DeleteSessionArtifactListResponse`
        def DeleteSessionArtifactList(request)
          body = send_request('DeleteSessionArtifactList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSessionArtifactListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询单个 Agent 的详细信息，包括基础配置和路由配置。

        # @param request: Request instance for DescribeAgent.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentResponse`
        def DescribeAgent(request)
          body = send_request('DescribeAgent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询当前企业的 Agent 列表，支持分页、过滤和排序。

        # @param request: Request instance for DescribeAgentList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentListResponse`
        def DescribeAgentList(request)
          body = send_request('DescribeAgentList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 审批详情：变更列表、冲突组、单条驳回状态与审批历史，仅 Agent 创建人与管理员可调用。变更由服务端向 kinfra 拉全后在内存里分页（Offset / Limit 分页的是 ChangeSet），并顺带刷新计数。待审的记录读取变更失败时直接返回 ResourceUnavailable.MemoryBackend；已结束的记录读取失败时 ChangesUnavailable=true。来源只含脱敏后的 domain / topic，不返回来源 Space。

        # @param request: Request instance for DescribeAgentMemoryEvolution.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentMemoryEvolutionRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentMemoryEvolutionResponse`
        def DescribeAgentMemoryEvolution(request)
          body = send_request('DescribeAgentMemoryEvolution', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentMemoryEvolutionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该版本的进化记录，仅 Agent 创建人与管理员可调用。打开时服务端先立即向 kinfra 拉取一次（按 Space 限频，拉取失败不影响列表，返回已有数据）。Status=PENDING_REVIEW 时的 TotalCount 是“进化记录”页签红点的数据源。记忆关闭时仍可查看已有记录。

        # @param request: Request instance for DescribeAgentMemoryEvolutionList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentMemoryEvolutionListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentMemoryEvolutionListResponse`
        def DescribeAgentMemoryEvolutionList(request)
          body = send_request('DescribeAgentMemoryEvolutionList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentMemoryEvolutionListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 一次返回该版本两级记忆的概览，以及最近一次对话修改与最近一次导入。Agent 级（AgentMemory）仅创建人与管理员可见，其他人只返回 Visible=false 且不含任何内容；个人级（UserMemory）恒为调用者本人，管理员也看不到他人的。只读平台已保存的概览，不触发重新生成，不创建 Space。记忆关闭时已有概览照常返回并带 MemoryEnabled=false。

        # @param request: Request instance for DescribeAgentMemorySummary.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentMemorySummaryRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentMemorySummaryResponse`
        def DescribeAgentMemorySummary(request)
          body = send_request('DescribeAgentMemorySummary', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentMemorySummaryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询单个 Agent 会话详情：返回会话基础信息（会话名称 / Agent / 版本 / 状态 / 来源 / 发起人）与可用的聊天接入点列表（EndpointSet）。数据面鉴权走 DescribeUserAccessToken 的用户级访问令牌。

        # @param request: Request instance for DescribeAgentSession.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentSessionRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentSessionResponse`
        def DescribeAgentSession(request)
          body = send_request('DescribeAgentSession', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentSessionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询企业下所有会话（跨 Agent）：支持按 SessionId / Status / AgentId / UserId 过滤，按创建 / 更新时间排序，返回会话摘要列表。

        # @param request: Request instance for DescribeAgentSessionList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentSessionListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentSessionListResponse`
        def DescribeAgentSessionList(request)
          body = send_request('DescribeAgentSessionList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentSessionListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询单个版本的详细信息，包括 Manifest、Model、状态等。

        # @param request: Request instance for DescribeAgentVersion.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentVersionRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentVersionResponse`
        def DescribeAgentVersion(request)
          body = send_request('DescribeAgentVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询指定 Agent 下的版本列表，支持分页和版本类型过滤。

        # @param request: Request instance for DescribeAgentVersionList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentVersionListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeAgentVersionListResponse`
        def DescribeAgentVersionList(request)
          body = send_request('DescribeAgentVersionList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAgentVersionListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询当前企业的内置模型列表，支持分页与过滤，内置模型由平台预置，企业可按需启用/停用。过滤字段支持：ModelId（模型ID，模糊）、Name（模型名称，模糊）、Vendor（供应商，模糊）、Status（状态，精确：enabled/disabled）。出参中的 SupportsThinking、ThinkingLevels、DefaultThinkingLevel、CanDisableThinking 描述模型的思考能力，用于配置 Agent 版本 Manifest 中的 thinking。

        # @param request: Request instance for DescribeBuiltinModelList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeBuiltinModelListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeBuiltinModelListResponse`
        def DescribeBuiltinModelList(request)
          body = send_request('DescribeBuiltinModelList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBuiltinModelListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询指定企业下的连接器列表（PageNumber/PageSize 分页，支持名称模糊与状态、来源过滤）。

        # @param request: Request instance for DescribeConnectorList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeConnectorListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeConnectorListResponse`
        def DescribeConnectorList(request)
          body = send_request('DescribeConnectorList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeConnectorListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询 Expert 列表，支持关键词、分类、发布状态过滤。

        # @param request: Request instance for DescribeExpertList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeExpertListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeExpertListResponse`
        def DescribeExpertList(request)
          body = send_request('DescribeExpertList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeExpertListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询某 managed agent 绑定的单个外部 agent 详情

        # @param request: Request instance for DescribeExternalAgent.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeExternalAgentRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeExternalAgentResponse`
        def DescribeExternalAgent(request)
          body = send_request('DescribeExternalAgent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeExternalAgentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列某 managed agent 绑定的外部 agent 列表

        # @param request: Request instance for DescribeExternalAgentList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeExternalAgentListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeExternalAgentListResponse`
        def DescribeExternalAgentList(request)
          body = send_request('DescribeExternalAgentList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeExternalAgentListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 跨 Agent 的待审列表：调用者作为创建人或管理员、且已开启记忆的所有 Agent 下的进化记录，供管理台首页待办与侧栏角标使用。云下普通成员只看自己创建的 Agent，超管与云上调用者不收敛。数据来自 WMA 待办表，不实时查询 kinfra，最多滞后一个发现周期（默认 15 分钟加抖动）。角标取数传 Limit=1 只读 TotalCount（Limit=0 按默认 20 条处理）。

        # @param request: Request instance for DescribeMemoryEvolutionReviewList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeMemoryEvolutionReviewListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeMemoryEvolutionReviewListResponse`
        def DescribeMemoryEvolutionReviewList(request)
          body = send_request('DescribeMemoryEvolutionReviewList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMemoryEvolutionReviewListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 按 Session 分页查询消息事件

        # @param request: Request instance for DescribeMessageEventList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeMessageEventListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeMessageEventListResponse`
        def DescribeMessageEventList(request)
          body = send_request('DescribeMessageEventList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeMessageEventListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询单个自动化任务的详细信息。

        # @param request: Request instance for DescribeScheduledTask.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeScheduledTaskRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeScheduledTaskResponse`
        def DescribeScheduledTask(request)
          body = send_request('DescribeScheduledTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeScheduledTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询自动化任务列表，支持按任务名称、状态、Agent 过滤。

        # @param request: Request instance for DescribeScheduledTaskList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeScheduledTaskListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeScheduledTaskListResponse`
        def DescribeScheduledTaskList(request)
          body = send_request('DescribeScheduledTaskList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeScheduledTaskListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询单条自动化任务执行日志的详细信息。

        # @param request: Request instance for DescribeScheduledTaskLog.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeScheduledTaskLogRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeScheduledTaskLogResponse`
        def DescribeScheduledTaskLog(request)
          body = send_request('DescribeScheduledTaskLog', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeScheduledTaskLogResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询自动化任务执行日志列表，支持状态和时间范围过滤，可选返回聚合统计。

        # @param request: Request instance for DescribeScheduledTaskLogList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeScheduledTaskLogListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeScheduledTaskLogListResponse`
        def DescribeScheduledTaskLogList(request)
          body = send_request('DescribeScheduledTaskLogList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeScheduledTaskLogListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取会话物料下载链接。

        # @param request: Request instance for DescribeSessionArtifactDownloadUrl.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeSessionArtifactDownloadUrlRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeSessionArtifactDownloadUrlResponse`
        def DescribeSessionArtifactDownloadUrl(request)
          body = send_request('DescribeSessionArtifactDownloadUrl', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSessionArtifactDownloadUrlResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询会话物料列表。

        # @param request: Request instance for DescribeSessionArtifactList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeSessionArtifactListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeSessionArtifactListResponse`
        def DescribeSessionArtifactList(request)
          body = send_request('DescribeSessionArtifactList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSessionArtifactListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询 Skill 列表，支持关键词、分类、发布状态过滤。

        # @param request: Request instance for DescribeSkillList.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeSkillListRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeSkillListResponse`
        def DescribeSkillList(request)
          body = send_request('DescribeSkillList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSkillListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据调用者的 Uin / SubAccountUin 调用 OneID 换取用户级 access_token。换取到的 token 是 OneID 用户身份的短期凭证，供调用方以用户身份访问 OneID 开平接口。默认开启 JIT，SubAccountUin 不存在时自动在目标企业下创建影子用户。

        # @param request: Request instance for DescribeUserAccessToken.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeUserAccessTokenRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::DescribeUserAccessTokenResponse`
        def DescribeUserAccessToken(request)
          body = send_request('DescribeUserAccessToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUserAccessTokenResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 将指定会话迁移到目标版本。SessionID / RuntimeID 保持不变，通过 AgentOS UpdateSession 在原沙箱上更新 manifest 到新版本；AgentId 必须与原 Session 一致（禁止跨 Agent 迁移）；ChatToken 复用旧值不轮转。

        # @param request: Request instance for MigrateAgentSession.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::MigrateAgentSessionRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::MigrateAgentSessionResponse`
        def MigrateAgentSession(request)
          body = send_request('MigrateAgentSession', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = MigrateAgentSessionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改 Agent 基础信息（名称、描述、头像）。AgentName / Description / AvatarUrl 均为可选，仅传递需要更新的字段。

        # @param request: Request instance for ModifyAgent.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentResponse`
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

        # 修改 Agent 的 A2A 配置。A2AEnabled 是 Agent 级唯一开关，与具体版本和流量分发策略无关。

        # @param request: Request instance for ModifyAgentA2AConfig.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentA2AConfigRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentA2AConfigResponse`
        def ModifyAgentA2AConfig(request)
          body = send_request('ModifyAgentA2AConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAgentA2AConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修正一条待审变更：标题与正文、冲突选边、驳回或取消驳回本条，仅 Agent 创建人与管理员可调用。Title / Body / Rejected 未传即不改，至少要有一项改动；RejectReason 只在 Rejected=true 时使用。这一轮必须仍在待审。修正与审批按 Run 串行，另一个操作进行中时返回 ResourceInUse.MemoryEvolutionBusy。成功后返回修正后的该条变更与重新拉全计算的计数。不开放 Domain / Topic 编辑。

        # @param request: Request instance for ModifyAgentMemoryEvolutionChange.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentMemoryEvolutionChangeRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentMemoryEvolutionChangeResponse`
        def ModifyAgentMemoryEvolutionChange(request)
          body = send_request('ModifyAgentMemoryEvolutionChange', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAgentMemoryEvolutionChangeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 覆盖式写入 Agent 路由配置（版本权重）。所有 VersionId 必须属于同一 Agent 且未弃用；允许空数组（下线 Agent 对外流量）；非空时权重总和须等于 1。

        # @param request: Request instance for ModifyAgentRouting.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentRoutingRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentRoutingResponse`
        def ModifyAgentRouting(request)
          body = send_request('ModifyAgentRouting', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAgentRoutingResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改会话名称、更新会话级配置，或两者同时进行。

        # @param request: Request instance for ModifyAgentSession.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentSessionRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentSessionResponse`
        def ModifyAgentSession(request)
          body = send_request('ModifyAgentSession', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAgentSessionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 原地更新 default 或 test 版本的 Manifest / Model / Description / SandboxTemplateId / ConnectorSet，五个可选字段至少提供一个。ConnectorSet 为全量覆盖语义：缺省表示不改动连接器绑定；空数组表示解绑全部连接器。
        # Manifest v2.0结构见数据结构 AgentManifest，字段明细与校验规则见[《Agent Manifest 字段说明》](https://cloud.tencent.com/document/product/1831/139534)。

        # @param request: Request instance for ModifyAgentVersion.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentVersionRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyAgentVersionResponse`
        def ModifyAgentVersion(request)
          body = send_request('ModifyAgentVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyAgentVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 部分更新自动化任务配置（Patch 语义：仅传递需要更新的字段），支持启停状态切换。

        # @param request: Request instance for ModifyScheduledTask.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyScheduledTaskRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::ModifyScheduledTaskResponse`
        def ModifyScheduledTask(request)
          body = send_request('ModifyScheduledTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyScheduledTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 手动触发一次自动化任务执行，返回执行日志 ID。

        # @param request: Request instance for TriggerScheduledTask.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::TriggerScheduledTaskRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::TriggerScheduledTaskResponse`
        def TriggerScheduledTask(request)
          body = send_request('TriggerScheduledTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = TriggerScheduledTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 解除外部 agent 与 managed agent 的绑定

        # @param request: Request instance for UnbindExternalAgent.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::UnbindExternalAgentRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::UnbindExternalAgentResponse`
        def UnbindExternalAgent(request)
          body = send_request('UnbindExternalAgent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnbindExternalAgentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 向已有会话上传一份附件。调用方需要具备该会话的写入权限。文件内容使用标准 Base64 编码，保存成功后返回产物 ID，可在该会话的下一条消息中引用。

        # @param request: Request instance for UploadSessionAttachment.
        # @type request: :class:`Tencentcloud::workbuddyenterprise::V20260709::UploadSessionAttachmentRequest`
        # @rtype: :class:`Tencentcloud::workbuddyenterprise::V20260709::UploadSessionAttachmentResponse`
        def UploadSessionAttachment(request)
          body = send_request('UploadSessionAttachment', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UploadSessionAttachmentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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