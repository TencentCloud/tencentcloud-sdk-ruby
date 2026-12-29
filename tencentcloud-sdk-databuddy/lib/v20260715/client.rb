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
  module Databuddy
    module V20260715
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2026-07-15'
            api_endpoint = 'databuddy.tencentcloudapi.com'
            sdk_version = 'DATABUDDY_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 添加控制台用户，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for AddConsoleUsers.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::AddConsoleUsersRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::AddConsoleUsersResponse`
        def AddConsoleUsers(request)
          body = send_request('AddConsoleUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddConsoleUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 添加工作空间用户组

        # @param request: Request instance for AddWorkspaceGroups.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::AddWorkspaceGroupsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::AddWorkspaceGroupsResponse`
        def AddWorkspaceGroups(request)
          body = send_request('AddWorkspaceGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddWorkspaceGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户组

        # @param request: Request instance for AddWorkspaceUsers.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::AddWorkspaceUsersRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::AddWorkspaceUsersResponse`
        def AddWorkspaceUsers(request)
          body = send_request('AddWorkspaceUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddWorkspaceUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 对多个资产批量打标，按资产维度独立处理，支持资产级标签和字段级标签同时更新。

        # @param request: Request instance for BatchAttachAssetTag.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::BatchAttachAssetTagRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::BatchAttachAssetTagResponse`
        def BatchAttachAssetTag(request)
          body = send_request('BatchAttachAssetTag', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BatchAttachAssetTagResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建分析空间，可同时绑定 TABLE、SEMANTIC_MODEL、ENTITY、LOGICAL_VIEW 四类资源。后端会按资源类型校验 ResourceId 格式及上游资源有效性；创建成功后返回 AnalysisSpaceId。

        # @param request: Request instance for CreateAnalysisSpace.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateAnalysisSpaceRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateAnalysisSpaceResponse`
        def CreateAnalysisSpace(request)
          body = send_request('CreateAnalysisSpace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateAnalysisSpaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建数据目录接口

        # @param request: Request instance for CreateCatalog.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateCatalogRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateCatalogResponse`
        def CreateCatalog(request)
          body = send_request('CreateCatalog', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCatalogResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建计算资源

        # @param request: Request instance for CreateCompute.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateComputeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateComputeResponse`
        def CreateCompute(request)
          body = send_request('CreateCompute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateComputeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建控制台用户组，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for CreateConsoleGroup.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateConsoleGroupRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateConsoleGroupResponse`
        def CreateConsoleGroup(request)
          body = send_request('CreateConsoleGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateConsoleGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建实验。实验是 MLflow 训练跟踪的容器，用于承载训练运行记录与已记录模型。支持 MACHINE_LEARNING/CLASSIFICATION/REGRESSION/FORECASTING/AGENT 五种类型；AutoML 类型（分类/回归/时序预测）需同时传入 AutoMlConf、TrainingData 与 ResourceGroupId。

        # @param request: Request instance for CreateExperiment.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateExperimentRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateExperimentResponse`
        def CreateExperiment(request)
          body = send_request('CreateExperiment', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateExperimentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 在Studio（统一开发 IDE）的工作空间文件树中新建一个文件（Notebook/SQL/Python等），创建成功后返回文件的完整元信息。

        # **前置条件**
        # 1. WorkspaceId 对应工作空间存在，且调用方为该工作空间成员；
        # 2. ParentFolderPath 对应的父文件夹必须存在，且调用方对其有写权限（根目录传 `/`）；
        # 3. FileName 在同一父文件夹下不能重名（含后缀比较）；
        # 4. FileName 后缀必须与 FileType 匹配（`.ipynb`↔`NOTEBOOK_FILE`、`.sql`↔`SQL_FILE`）；
        # 5. 需带文件内容创建时通过 Storage 传入（大文件走 COS 中转，小文件放 Storage.Content）。

        # @param request: Request instance for CreateFile.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateFileRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateFileResponse`
        def CreateFile(request)
          body = send_request('CreateFile', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateFileResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建文件夹

        # @param request: Request instance for CreateFolder.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateFolderRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateFolderResponse`
        def CreateFolder(request)
          body = send_request('CreateFolder', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateFolderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建存储位置
        # 使用场景：在数据湖仓库中创建新的存储位置

        # @param request: Request instance for CreateLocation.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateLocationRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateLocationResponse`
        def CreateLocation(request)
          body = send_request('CreateLocation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateLocationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建模型接口

        # @param request: Request instance for CreateModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateModelResponse`
        def CreateModel(request)
          body = send_request('CreateModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建模型版本

        # @param request: Request instance for CreateModelVersion.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateModelVersionRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateModelVersionResponse`
        def CreateModelVersion(request)
          body = send_request('CreateModelVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateModelVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建SQL脚本

        # @param request: Request instance for CreateQuery.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateQueryRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateQueryResponse`
        def CreateQuery(request)
          body = send_request('CreateQuery', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateQueryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建定时任务。

        # @param request: Request instance for CreateScheduledTask.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateScheduledTaskRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateScheduledTaskResponse`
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

        # 创建schema

        # @param request: Request instance for CreateSchema.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateSchemaRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateSchemaResponse`
        def CreateSchema(request)
          body = send_request('CreateSchema', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSchemaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建语义实体（YAML格式）

        # @param request: Request instance for CreateSemanticModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateSemanticModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateSemanticModelResponse`
        def CreateSemanticModel(request)
          body = send_request('CreateSemanticModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateSemanticModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建标签，支持批量创建标签及其标签值。

        # @param request: Request instance for CreateTags.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateTagsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateTagsResponse`
        def CreateTags(request)
          body = send_request('CreateTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建数据卷接口

        # @param request: Request instance for CreateVolume.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateVolumeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateVolumeResponse`
        def CreateVolume(request)
          body = send_request('CreateVolume', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateVolumeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建工作流

        # @param request: Request instance for CreateWorkflow.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateWorkflowRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateWorkflowResponse`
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

        # 创建工作空间，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for CreateWorkspace.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateWorkspaceRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateWorkspaceResponse`
        def CreateWorkspace(request)
          body = send_request('CreateWorkspace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateWorkspaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建工作空间角色

        # @param request: Request instance for CreateWorkspaceRole.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::CreateWorkspaceRoleRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::CreateWorkspaceRoleResponse`
        def CreateWorkspaceRole(request)
          body = send_request('CreateWorkspaceRole', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateWorkspaceRoleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除分析空间（软删除）。AnalysisSpaceId 可通过 CreateAnalysisSpace、ListAnalysisSpaces 或 GetAnalysisSpace 获取。

        # @param request: Request instance for DeleteAnalysisSpace.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteAnalysisSpaceRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteAnalysisSpaceResponse`
        def DeleteAnalysisSpace(request)
          body = send_request('DeleteAnalysisSpace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAnalysisSpaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除catalog

        # @param request: Request instance for DeleteCatalog.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteCatalogRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteCatalogResponse`
        def DeleteCatalog(request)
          body = send_request('DeleteCatalog', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCatalogResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除计算资源

        # @param request: Request instance for DeleteCompute.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteComputeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteComputeResponse`
        def DeleteCompute(request)
          body = send_request('DeleteCompute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteComputeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除控制台用户组，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for DeleteConsoleGroups.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteConsoleGroupsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteConsoleGroupsResponse`
        def DeleteConsoleGroups(request)
          body = send_request('DeleteConsoleGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteConsoleGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 将文件移入回收站（软删除），同时清理该文件的版本记录与执行结果快照。

        # **前置条件**
        # 1. FileId 对应文件必须存在且为活跃状态；
        # 2. 调用方对该文件有删除权限；
        # 3. 文件未被工作流任务引用。

        # **错误码（Module 均为 `Studio`）**

        # | 错误码（Code） | InnerCode | 描述 | 处理建议 |
        # | --- | --- | --- | --- |
        # | `MissingParameter.WorkspaceId` | 1030001 | 缺少 WorkspaceId | 请传入 WorkspaceId |
        # | `MissingParameter.FileId` | 1030003 | 缺少 FileId | 请传入 FileId  |
        # | `InvalidParameterValue.FileType` | 1030102 | FileType 取值不支持 | FileType 取 FILE/NOTEBOOK_FILE/SQL_FILE |
        # | `ResourceNotFound.FileNotFound` | 1030203 | 文件不存在或已删除 | 请确认 FileId |
        # | `ResourceInUse.FileReferencedByTask` | 1030204 | 文件被工作流任务引用，不允许删除 | 请先解除任务引用后再删除 |
        # | `UnauthorizedOperation.FileDeleteDenied` | 1030303 | 对该文件无删除权限 | 请联系文件负责人或空间管理员授权 |
        # | `InternalError` | 1030900 | 服务内部异常 | 请携带 RequestId 联系支持 |

        # @param request: Request instance for DeleteFile.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteFileRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteFileResponse`
        def DeleteFile(request)
          body = send_request('DeleteFile', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteFileResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除文件夹

        # @param request: Request instance for DeleteFolder.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteFolderRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteFolderResponse`
        def DeleteFolder(request)
          body = send_request('DeleteFolder', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteFolderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除存储位置
        # 使用场景：删除指定的存储位置
        # 前置条件：存储位置名称必须存在
        # 错误码：MetaLakeNotFound - 存储位置不存在

        # @param request: Request instance for DeleteLocation.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteLocationRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteLocationResponse`
        def DeleteLocation(request)
          body = send_request('DeleteLocation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteLocationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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

        # @param request: Request instance for DeleteModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteModelResponse`
        def DeleteModel(request)
          body = send_request('DeleteModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除SQL脚本

        # @param request: Request instance for DeleteQuery.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteQueryRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteQueryResponse`
        def DeleteQuery(request)
          body = send_request('DeleteQuery', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteQueryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除定时任务。

        # @param request: Request instance for DeleteScheduledTask.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteScheduledTaskRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteScheduledTaskResponse`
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

        # 删除schema

        # @param request: Request instance for DeleteSchema.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteSchemaRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteSchemaResponse`
        def DeleteSchema(request)
          body = send_request('DeleteSchema', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSchemaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除语义实体（YAML格式）

        # @param request: Request instance for DeleteSemanticModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteSemanticModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteSemanticModelResponse`
        def DeleteSemanticModel(request)
          body = send_request('DeleteSemanticModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteSemanticModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除table

        # @param request: Request instance for DeleteTable.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteTableRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteTableResponse`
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

        # 批量删除标签。治理标签会转换为自定义标签而非物理删除。

        # @param request: Request instance for DeleteTags.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteTagsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteTagsResponse`
        def DeleteTags(request)
          body = send_request('DeleteTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除view

        # @param request: Request instance for DeleteView.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteViewRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteViewResponse`
        def DeleteView(request)
          body = send_request('DeleteView', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteViewResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除数据卷

        # @param request: Request instance for DeleteVolume.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteVolumeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteVolumeResponse`
        def DeleteVolume(request)
          body = send_request('DeleteVolume', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteVolumeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除工作流

        # @param request: Request instance for DeleteWorkflow.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteWorkflowRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteWorkflowResponse`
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

        # 删除工作空间

        # @param request: Request instance for DeleteWorkspace.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteWorkspaceRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteWorkspaceResponse`
        def DeleteWorkspace(request)
          body = send_request('DeleteWorkspace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteWorkspaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除工作空间角色

        # @param request: Request instance for DeleteWorkspaceRole.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DeleteWorkspaceRoleRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DeleteWorkspaceRoleResponse`
        def DeleteWorkspaceRole(request)
          body = send_request('DeleteWorkspaceRole', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteWorkspaceRoleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 下线语义实体（YAML格式）

        # @param request: Request instance for DisableSemanticModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::DisableSemanticModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::DisableSemanticModelResponse`
        def DisableSemanticModel(request)
          body = send_request('DisableSemanticModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DisableSemanticModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 上线语义实体（YAML格式）

        # @param request: Request instance for EnableSemanticModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::EnableSemanticModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::EnableSemanticModelResponse`
        def EnableSemanticModel(request)
          body = send_request('EnableSemanticModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = EnableSemanticModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 导出语义资产（YAML格式）

        # @param request: Request instance for ExportSemanticModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ExportSemanticModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ExportSemanticModelResponse`
        def ExportSemanticModel(request)
          body = send_request('ExportSemanticModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExportSemanticModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取分析空间详情（仅基础信息，不含资源列表）。资源列表请调用 ListAnalysisSpaceResources。

        # @param request: Request instance for GetAnalysisSpace.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetAnalysisSpaceRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetAnalysisSpaceResponse`
        def GetAnalysisSpace(request)
          body = send_request('GetAnalysisSpace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetAnalysisSpaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量查询资产的标签信息。

        # @param request: Request instance for GetAssetTags.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetAssetTagsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetAssetTagsResponse`
        def GetAssetTags(request)
          body = send_request('GetAssetTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetAssetTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询catalog详情

        # @param request: Request instance for GetCatalog.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetCatalogRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetCatalogResponse`
        def GetCatalog(request)
          body = send_request('GetCatalog', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetCatalogResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询计算资源详情

        # @param request: Request instance for GetCompute.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetComputeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetComputeResponse`
        def GetCompute(request)
          body = send_request('GetCompute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetComputeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取文件的元信息，可选包含文件内容，支持按版本读取历史快照。

        # **前置条件**
        # 1. FileId 与 FilePath 二选一，至少传一个；同时传时以 FileId 为准；
        # 2. 对应文件必须存在，且调用方对该文件有读权限；
        # 3. 传 VersionId 时该版本必须存在。

        # **错误码（Module 均为 `Studio`）**

        # | 错误码（Code） | InnerCode | 描述 | 处理建议 |
        # | --- | --- | --- | --- |
        # | `MissingParameter.WorkspaceId` | 1030001 | 缺少 WorkspaceId | 请传入 WorkspaceId |
        # | `MissingParameter.FileId` | 1030003 | FileId 与 FilePath 同时为空 | FileId 与 FilePath 二选一，至少传一个 |
        # | `InvalidParameterValue.FileType` | 1030102 | FileType 取值不支持 | FileType 取 FILE/NOTEBOOK_FILE/SQL_FILE |
        # | `ResourceNotFound.FileNotFound` | 1030203 | 文件不存在或已删除 | 请确认 FileId 或 FilePath |
        # | `ResourceNotFound.FileVersionNotFound` | 1030205 | 指定的文件版本不存在 | 请确认 VersionId，或调用 ListFileVersions 获取 |
        # | `UnauthorizedOperation.FileReadDenied` | 1030304 | 对该文件无读权限 | 请联系文件负责人或空间管理员授权 |
        # | `InternalError` | 1030900 | 服务内部异常 | 请携带 RequestId 联系支持 |

        # @param request: Request instance for GetFile.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetFileRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetFileResponse`
        def GetFile(request)
          body = send_request('GetFile', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetFileResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取文件内容。第一期：支持 FileId 定位

        # @param request: Request instance for GetFileContent.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetFileContentRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetFileContentResponse`
        def GetFileContent(request)
          body = send_request('GetFileContent', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetFileContentResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取文件夹详情

        # @param request: Request instance for GetFolder.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetFolderRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetFolderResponse`
        def GetFolder(request)
          body = send_request('GetFolder', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetFolderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询存储位置详情
        # 使用场景：根据存储位置名获取单个存储位置的详细信息
        # 前置条件：存储位置名称必须存在
        # 错误码：MetaLakeNotFound - 存储位置不存在

        # @param request: Request instance for GetLocation.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetLocationRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetLocationResponse`
        def GetLocation(request)
          body = send_request('GetLocation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetLocationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取模型详情

        # @param request: Request instance for GetModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetModelResponse`
        def GetModel(request)
          body = send_request('GetModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取模型版本详情

        # @param request: Request instance for GetModelVersion.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetModelVersionRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetModelVersionResponse`
        def GetModelVersion(request)
          body = send_request('GetModelVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetModelVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取SQL脚本详情

        # @param request: Request instance for GetQuery.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetQueryRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetQueryResponse`
        def GetQuery(request)
          body = send_request('GetQuery', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetQueryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取SQL脚本运行记录的结果

        # @param request: Request instance for GetQueryRun.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetQueryRunRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetQueryRunResponse`
        def GetQueryRun(request)
          body = send_request('GetQueryRun', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetQueryRunResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询schema详情

        # @param request: Request instance for GetSchema.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetSchemaRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetSchemaResponse`
        def GetSchema(request)
          body = send_request('GetSchema', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetSchemaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询单个语义模型详情

        # @param request: Request instance for GetSemanticModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetSemanticModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetSemanticModelResponse`
        def GetSemanticModel(request)
          body = send_request('GetSemanticModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetSemanticModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询会话任务运行状态（支持批量）

        # @param request: Request instance for GetSessionStatus.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetSessionStatusRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetSessionStatusResponse`
        def GetSessionStatus(request)
          body = send_request('GetSessionStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetSessionStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询table详情

        # @param request: Request instance for GetTable.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetTableRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetTableResponse`
        def GetTable(request)
          body = send_request('GetTable', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetTableResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量获取表的元数据。使用场景：根据表的全名列表（catalogName.schemaName.tableName）批量获取表的详细元数据信息。前置条件：需要有对应workspace的读权限，仅返回当前workspace有权限的catalog下的表。权限校验：通过getAuthedCatalogNames获取有权限的catalogName进行过滤，不在权限范围内的表会被静默跳过。限制：FullNames最大支持20个表全名

        # @param request: Request instance for GetTables.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetTablesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetTablesResponse`
        def GetTables(request)
          body = send_request('GetTables', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetTablesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据标签ID和值ID批量查询标签名称和标签值，结果与请求QueryItems保持顺序对应。

        # @param request: Request instance for GetTags.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetTagsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetTagsResponse`
        def GetTags(request)
          body = send_request('GetTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询view详情

        # @param request: Request instance for GetView.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetViewRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetViewResponse`
        def GetView(request)
          body = send_request('GetView', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetViewResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取模型详情

        # @param request: Request instance for GetVolume.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetVolumeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetVolumeResponse`
        def GetVolume(request)
          body = send_request('GetVolume', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetVolumeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取工作流详细信息

        # @param request: Request instance for GetWorkflow.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetWorkflowRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetWorkflowResponse`
        def GetWorkflow(request)
          body = send_request('GetWorkflow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetWorkflowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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

        # @param request: Request instance for GetWorkflowRun.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetWorkflowRunRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetWorkflowRunResponse`
        def GetWorkflowRun(request)
          body = send_request('GetWorkflowRun', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetWorkflowRunResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询任务运行详情

        # @param request: Request instance for GetWorkflowTaskRun.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetWorkflowTaskRunRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetWorkflowTaskRunResponse`
        def GetWorkflowTaskRun(request)
          body = send_request('GetWorkflowTaskRun', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetWorkflowTaskRunResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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

        # @param request: Request instance for GetWorkspace.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GetWorkspaceRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GetWorkspaceResponse`
        def GetWorkspace(request)
          body = send_request('GetWorkspace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GetWorkspaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量授予实体操作权限

        # @param request: Request instance for GrantEntityPermission.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::GrantEntityPermissionRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::GrantEntityPermissionResponse`
        def GrantEntityPermission(request)
          body = send_request('GrantEntityPermission', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GrantEntityPermissionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 终止工作流的运行。WorkflowRunIds、KillAllRuns、OnlyKillPendingRuns 三者至少指定一项；同时指定时，按 WorkflowRunIds、KillAllRuns、OnlyKillPendingRuns 的顺序只取第一个生效

        # @param request: Request instance for KillWorkflowRun.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::KillWorkflowRunRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::KillWorkflowRunResponse`
        def KillWorkflowRun(request)
          body = send_request('KillWorkflowRun', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = KillWorkflowRunResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询分析空间列表（页码分页）。企业级共享：同企业同工作空间下的成员均可见。按创建时间倒序固定排序。

        # @param request: Request instance for ListAnalysisSpaces.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListAnalysisSpacesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListAnalysisSpacesResponse`
        def ListAnalysisSpaces(request)
          body = send_request('ListAnalysisSpaces', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListAnalysisSpacesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询数据目录名称列表

        # @param request: Request instance for ListCatalogNames.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListCatalogNamesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListCatalogNamesResponse`
        def ListCatalogNames(request)
          body = send_request('ListCatalogNames', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListCatalogNamesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页获取数据目录列表

        # @param request: Request instance for ListCatalogs.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListCatalogsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListCatalogsResponse`
        def ListCatalogs(request)
          body = send_request('ListCatalogs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListCatalogsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询控制台用户组成员列表，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for ListConsoleGroupUsers.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListConsoleGroupUsersRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListConsoleGroupUsersResponse`
        def ListConsoleGroupUsers(request)
          body = send_request('ListConsoleGroupUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListConsoleGroupUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询控制台用户组列表，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for ListConsoleGroups.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListConsoleGroupsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListConsoleGroupsResponse`
        def ListConsoleGroups(request)
          body = send_request('ListConsoleGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListConsoleGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询控制台角色列表，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for ListConsoleRoles.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListConsoleRolesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListConsoleRolesResponse`
        def ListConsoleRoles(request)
          body = send_request('ListConsoleRoles', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListConsoleRolesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询控制台用户列表，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for ListConsoleUsers.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListConsoleUsersRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListConsoleUsersResponse`
        def ListConsoleUsers(request)
          body = send_request('ListConsoleUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListConsoleUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询实体权限类型

        # @param request: Request instance for ListEntityPermissionScopes.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListEntityPermissionScopesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListEntityPermissionScopesResponse`
        def ListEntityPermissionScopes(request)
          body = send_request('ListEntityPermissionScopes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListEntityPermissionScopesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询实体已授权列表

        # @param request: Request instance for ListEntityPermissions.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListEntityPermissionsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListEntityPermissionsResponse`
        def ListEntityPermissions(request)
          body = send_request('ListEntityPermissions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListEntityPermissionsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询所有支持的实体类型及显示名称

        # @param request: Request instance for ListEntityTypeMetas.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListEntityTypeMetasRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListEntityTypeMetasResponse`
        def ListEntityTypeMetas(request)
          body = send_request('ListEntityTypeMetas', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListEntityTypeMetasResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询特征表列表

        # @param request: Request instance for ListFeatureTables.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListFeatureTablesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListFeatureTablesResponse`
        def ListFeatureTables(request)
          body = send_request('ListFeatureTables', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListFeatureTablesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取文件夹和文件列表

        # @param request: Request instance for ListFiles.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListFilesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListFilesResponse`
        def ListFiles(request)
          body = send_request('ListFiles', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListFilesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询存储位置列表
        # 使用场景：分页查询数据湖仓库中的存储位置详情列表，支持模式匹配和快照分页

        # @param request: Request instance for ListLocations.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListLocationsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListLocationsResponse`
        def ListLocations(request)
          body = send_request('ListLocations', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListLocationsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页获取模型信息

        # @param request: Request instance for ListModels.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListModelsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListModelsResponse`
        def ListModels(request)
          body = send_request('ListModels', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListModelsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取SQL脚本列表

        # @param request: Request instance for ListQueries.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListQueriesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListQueriesResponse`
        def ListQueries(request)
          body = send_request('ListQueries', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListQueriesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取SQL脚本的所有运行记录

        # @param request: Request instance for ListQueryRuns.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListQueryRunsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListQueryRunsResponse`
        def ListQueryRuns(request)
          body = send_request('ListQueryRuns', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListQueryRunsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取已发布的SQL脚本列表

        # @param request: Request instance for ListReleasedQueries.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListReleasedQueriesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListReleasedQueriesResponse`
        def ListReleasedQueries(request)
          body = send_request('ListReleasedQueries', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListReleasedQueriesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询执行记录列表

        # @param request: Request instance for ListScheduledTaskLogs.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListScheduledTaskLogsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListScheduledTaskLogsResponse`
        def ListScheduledTaskLogs(request)
          body = send_request('ListScheduledTaskLogs', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListScheduledTaskLogsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询工作空间下的定时任务列表；支持按 SessionType、AnalysisSpaceId、TaskName 过滤。返回内容包含任务的完整详情，含 SkillIds 与 MCPIds。

        # @param request: Request instance for ListScheduledTasks.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListScheduledTasksRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListScheduledTasksResponse`
        def ListScheduledTasks(request)
          body = send_request('ListScheduledTasks', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListScheduledTasksResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询数据库名称列表

        # @param request: Request instance for ListSchemaNames.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListSchemaNamesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListSchemaNamesResponse`
        def ListSchemaNames(request)
          body = send_request('ListSchemaNames', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListSchemaNamesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取schema列表

        # @param request: Request instance for ListSchemas.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListSchemasRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListSchemasResponse`
        def ListSchemas(request)
          body = send_request('ListSchemas', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListSchemasResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询语义模型列表

        # @param request: Request instance for ListSemanticModels.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListSemanticModelsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListSemanticModelsResponse`
        def ListSemanticModels(request)
          body = send_request('ListSemanticModels', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListSemanticModelsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询数据表名称列表

        # @param request: Request instance for ListTableNames.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListTableNamesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListTableNamesResponse`
        def ListTableNames(request)
          body = send_request('ListTableNames', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListTableNamesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取table列表

        # @param request: Request instance for ListTables.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListTablesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListTablesResponse`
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

        # 查询标签列表，支持按条件过滤，包含分页功能。

        # @param request: Request instance for ListTags.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListTagsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListTagsResponse`
        def ListTags(request)
          body = send_request('ListTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页查询视图名称列表

        # @param request: Request instance for ListViewNames.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListViewNamesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListViewNamesResponse`
        def ListViewNames(request)
          body = send_request('ListViewNames', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListViewNamesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取view列表

        # @param request: Request instance for ListViews.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListViewsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListViewsResponse`
        def ListViews(request)
          body = send_request('ListViews', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListViewsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 分页获取数据卷信息

        # @param request: Request instance for ListVolumes.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListVolumesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListVolumesResponse`
        def ListVolumes(request)
          body = send_request('ListVolumes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListVolumesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 工作流运行列表

        # @param request: Request instance for ListWorkflowRuns.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListWorkflowRunsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListWorkflowRunsResponse`
        def ListWorkflowRuns(request)
          body = send_request('ListWorkflowRuns', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListWorkflowRunsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作流任务历史运行列表

        # @param request: Request instance for ListWorkflowTaskRuns.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListWorkflowTaskRunsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListWorkflowTaskRunsResponse`
        def ListWorkflowTaskRuns(request)
          body = send_request('ListWorkflowTaskRuns', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListWorkflowTaskRunsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作流列表

        # @param request: Request instance for ListWorkflows.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListWorkflowsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListWorkflowsResponse`
        def ListWorkflows(request)
          body = send_request('ListWorkflows', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListWorkflowsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作空间用户组用户列表

        # @param request: Request instance for ListWorkspaceGroupUsers.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListWorkspaceGroupUsersRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListWorkspaceGroupUsersResponse`
        def ListWorkspaceGroupUsers(request)
          body = send_request('ListWorkspaceGroupUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListWorkspaceGroupUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作空间用户组列表

        # @param request: Request instance for ListWorkspaceGroups.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListWorkspaceGroupsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListWorkspaceGroupsResponse`
        def ListWorkspaceGroups(request)
          body = send_request('ListWorkspaceGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListWorkspaceGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作空间角色列表

        # @param request: Request instance for ListWorkspaceRoles.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListWorkspaceRolesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListWorkspaceRolesResponse`
        def ListWorkspaceRoles(request)
          body = send_request('ListWorkspaceRoles', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListWorkspaceRolesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作空间用户列表

        # @param request: Request instance for ListWorkspaceUsers.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListWorkspaceUsersRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListWorkspaceUsersResponse`
        def ListWorkspaceUsers(request)
          body = send_request('ListWorkspaceUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListWorkspaceUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询工作空间列表，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for ListWorkspaces.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ListWorkspacesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ListWorkspacesResponse`
        def ListWorkspaces(request)
          body = send_request('ListWorkspaces', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListWorkspacesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 发布SQL脚本

        # @param request: Request instance for PublishQuery.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::PublishQueryRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::PublishQueryResponse`
        def PublishQuery(request)
          body = send_request('PublishQuery', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = PublishQueryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # databuddy 产物获取接口

        # @param request: Request instance for ReadProductJson.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::ReadProductJsonRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::ReadProductJsonResponse`
        def ReadProductJson(request)
          body = send_request('ReadProductJson', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ReadProductJsonResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # <p>批量移除控制台用户（单次最多10个；前置校验任一不满足整体拒绝；执行阶段单个失败不中断后续删除，成败以 SuccessUins/FailItems 为准），该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。</p>

        # @param request: Request instance for RemoveConsoleUsers.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::RemoveConsoleUsersRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::RemoveConsoleUsersResponse`
        def RemoveConsoleUsers(request)
          body = send_request('RemoveConsoleUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveConsoleUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 移除工作空间用户组

        # @param request: Request instance for RemoveWorkspaceGroups.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::RemoveWorkspaceGroupsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::RemoveWorkspaceGroupsResponse`
        def RemoveWorkspaceGroups(request)
          body = send_request('RemoveWorkspaceGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveWorkspaceGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # <p>批量移除工作空间用户（单次最多10个；单个 UIN 失败不影响其他 UIN 移除，成败以 SuccessUins/FailItems 为准）</p>

        # @param request: Request instance for RemoveWorkspaceUsers.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::RemoveWorkspaceUsersRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::RemoveWorkspaceUsersResponse`
        def RemoveWorkspaceUsers(request)
          body = send_request('RemoveWorkspaceUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveWorkspaceUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 重跑工作流

        # @param request: Request instance for RerunWorkflowRun.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::RerunWorkflowRunRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::RerunWorkflowRunResponse`
        def RerunWorkflowRun(request)
          body = send_request('RerunWorkflowRun', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RerunWorkflowRunResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量回收实体操作权限

        # @param request: Request instance for RevokeEntityPermission.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::RevokeEntityPermissionRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::RevokeEntityPermissionResponse`
        def RevokeEntityPermission(request)
          body = send_request('RevokeEntityPermission', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RevokeEntityPermissionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 运行工作流

        # @param request: Request instance for RunWorkflow.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::RunWorkflowRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::RunWorkflowResponse`
        def RunWorkflow(request)
          body = send_request('RunWorkflow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RunWorkflowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 资产统一搜索

        # @param request: Request instance for SearchAsset.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::SearchAssetRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::SearchAssetResponse`
        def SearchAsset(request)
          body = send_request('SearchAsset', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = SearchAssetResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 启动计算资源

        # @param request: Request instance for StartCompute.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::StartComputeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::StartComputeResponse`
        def StartCompute(request)
          body = send_request('StartCompute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StartComputeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 停止计算资源

        # @param request: Request instance for StopCompute.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::StopComputeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::StopComputeResponse`
        def StopCompute(request)
          body = send_request('StopCompute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopComputeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 解绑工作流Bundle信息
        # 说明：本接口语义等同于规范动词清单中的 Detach，因兼容既有产品形态保留 Unbind 命名

        # @param request: Request instance for UnbindWorkflowBundle.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UnbindWorkflowBundleRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UnbindWorkflowBundleResponse`
        def UnbindWorkflowBundle(request)
          body = send_request('UnbindWorkflowBundle', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnbindWorkflowBundleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新分析空间基础信息（名称、描述、示例问题）。Name 和 Description 未传时保持不变；ExampleQuestions 为必填全量覆盖字段。资源绑定更新请调用 UpdateAnalysisSpaceResources。

        # @param request: Request instance for UpdateAnalysisSpace.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateAnalysisSpaceRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateAnalysisSpaceResponse`
        def UpdateAnalysisSpace(request)
          body = send_request('UpdateAnalysisSpace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateAnalysisSpaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改数据目录信息
        # 使用场景：修改数据目录的注释，按需传入NewComment字段
        # 前置条件：数据目录必须存在

        # @param request: Request instance for UpdateCatalog.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateCatalogRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateCatalogResponse`
        def UpdateCatalog(request)
          body = send_request('UpdateCatalog', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateCatalogResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新计算资源

        # @param request: Request instance for UpdateCompute.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateComputeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateComputeResponse`
        def UpdateCompute(request)
          body = send_request('UpdateCompute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateComputeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改控制台用户组，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for UpdateConsoleGroup.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateConsoleGroupRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateConsoleGroupResponse`
        def UpdateConsoleGroup(request)
          body = send_request('UpdateConsoleGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateConsoleGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改控制台用户角色，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for UpdateConsoleUsers.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateConsoleUsersRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateConsoleUsersResponse`
        def UpdateConsoleUsers(request)
          body = send_request('UpdateConsoleUsers', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateConsoleUsersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量更新实体操作权限

        # @param request: Request instance for UpdateEntityPermission.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateEntityPermissionRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateEntityPermissionResponse`
        def UpdateEntityPermission(request)
          body = send_request('UpdateEntityPermission', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateEntityPermissionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新文件内容与运行配置（计算资源、默认 catalog/schema、参数等），返回更新后的文件元信息。

        # **前置条件**
        # 1. FileId 对应文件必须存在且为活跃状态；
        # 2. 调用方对该文件有写权限；
        # 3. 仅更新配置时不传 Storage；仅更新内容时不传 FileConfig；
        # 4. FileConfig.ResourceId 非空时会校验资源类型与文件类型的匹配性。

        # **错误码（Module 均为 `Studio`）**

        # | 错误码（Code） | InnerCode | 描述 | 处理建议 |
        # | --- | --- | --- | --- |
        # | `MissingParameter.WorkspaceId` | 1030001 | 缺少 WorkspaceId | 请传入 WorkspaceId |
        # | `MissingParameter.FileId` | 1030003 | 缺少 FileId | 请传入 FileId |
        # | `InvalidParameterValue.FileType` | 1030102 | FileType 取值不支持 | FileType 取 FILE/NOTEBOOK_FILE/SQL_FILE |
        # | `InvalidParameterValue.ResourceId` | 1030104 | 计算资源类型与文件类型不匹配 | Python/Notebook 选数据计算资源，SQL 选数据分析资源 |
        # | `ResourceNotFound.FileNotFound` | 1030203 | 文件不存在或已删除 | 请确认 FileId，或调用 GetFile 校验文件状态 |
        # | `UnauthorizedOperation.FileWriteDenied` | 1030302 | 对该文件无写权限 | 请联系文件负责人或空间管理员授权 |
        # | `FailedOperation.FileStorageUpdateFailed` | 1030401 | 文件内容写入存储失败 | 请稍后重试，持续失败请携带 RequestId 联系支持 |
        # | `InternalError` | 1030900 | 服务内部异常 | 请携带 RequestId 联系支持 |

        # @param request: Request instance for UpdateFile.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateFileRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateFileResponse`
        def UpdateFile(request)
          body = send_request('UpdateFile', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateFileResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新文件夹（支持重命名+移动）

        # @param request: Request instance for UpdateFolder.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateFolderRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateFolderResponse`
        def UpdateFolder(request)
          body = send_request('UpdateFolder', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateFolderResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改函数信息
        # 使用场景：修改函数的注释，按需传入NewComment字段
        # 前置条件：函数必须存在

        # @param request: Request instance for UpdateFunction.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateFunctionRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateFunctionResponse`
        def UpdateFunction(request)
          body = send_request('UpdateFunction', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateFunctionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改存储位置
        # 使用场景：修改存储位置的名称、描述或属性信息
        # 前置条件：存储位置名称必须存在
        # 错误码：MetaLakeNotFound - 存储位置不存在

        # @param request: Request instance for UpdateLocation.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateLocationRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateLocationResponse`
        def UpdateLocation(request)
          body = send_request('UpdateLocation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateLocationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改模型信息
        # 使用场景：修改模型的名称或注释，按需传入NewName/NewComment字段
        # 前置条件：模型必须存在

        # @param request: Request instance for UpdateModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateModelResponse`
        def UpdateModel(request)
          body = send_request('UpdateModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改模型版本信息
        # 使用场景：修改模型版本的别名或注释，按需传入对应字段
        # 前置条件：模型版本必须存在

        # @param request: Request instance for UpdateModelVersion.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateModelVersionRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateModelVersionResponse`
        def UpdateModelVersion(request)
          body = send_request('UpdateModelVersion', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateModelVersionResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新SQL脚本

        # @param request: Request instance for UpdateQuery.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateQueryRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateQueryResponse`
        def UpdateQuery(request)
          body = send_request('UpdateQuery', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateQueryResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新定时任务（PATCH 语义，只传需要更新的字段）。SkillIds/ModelId 变化会在下次执行时重建沙箱 Runtime；MCPIds 变化仅刷新 prompt 软引导，不重建 Runtime。三态字段（SkillIds、MCPIds）：不传保持原值、传空串清空、传非空覆盖。

        # @param request: Request instance for UpdateScheduledTask.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateScheduledTaskRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateScheduledTaskResponse`
        def UpdateScheduledTask(request)
          body = send_request('UpdateScheduledTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateScheduledTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改schema信息
        # 使用场景：修改schema的注释，按需传入NewComment字段
        # 前置条件：schema必须存在

        # @param request: Request instance for UpdateSchema.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateSchemaRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateSchemaResponse`
        def UpdateSchema(request)
          body = send_request('UpdateSchema', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateSchemaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新语义实体（YAML格式）

        # @param request: Request instance for UpdateSemanticModel.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateSemanticModelRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateSemanticModelResponse`
        def UpdateSemanticModel(request)
          body = send_request('UpdateSemanticModel', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateSemanticModelResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改表信息
        # 使用场景：修改表的名称或注释，按需传入NewName/NewComment字段
        # 前置条件：表必须存在

        # @param request: Request instance for UpdateTable.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateTableRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateTableResponse`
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

        # 修改表字段描述
        # 使用场景：修改表中一个或多个字段的注释
        # 前置条件：用户需对目标表有写权限；字段名必须存在于目标表中

        # @param request: Request instance for UpdateTableColumn.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateTableColumnRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateTableColumnResponse`
        def UpdateTableColumn(request)
          body = send_request('UpdateTableColumn', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateTableColumnResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改标签基本信息和标签值。

        # @param request: Request instance for UpdateTags.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateTagsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateTagsResponse`
        def UpdateTags(request)
          body = send_request('UpdateTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改视图信息
        # 使用场景：修改视图的名称或注释，按需传入NewName/NewComment字段
        # 前置条件：视图必须存在

        # @param request: Request instance for UpdateView.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateViewRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateViewResponse`
        def UpdateView(request)
          body = send_request('UpdateView', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateViewResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改数据卷信息
        # 使用场景：修改数据卷的名称或注释，按需传入NewName/NewComment字段
        # 前置条件：数据卷必须存在

        # @param request: Request instance for UpdateVolume.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateVolumeRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateVolumeResponse`
        def UpdateVolume(request)
          body = send_request('UpdateVolume', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateVolumeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新工作流

        # @param request: Request instance for UpdateWorkflow.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkflowRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkflowResponse`
        def UpdateWorkflow(request)
          body = send_request('UpdateWorkflow', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateWorkflowResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改工作空间，该接口为控制台级接口，仅支持在中心地域调用：国内站请传入 ap-guangzhou，国际站请传入 ap-singapore；其他地域调用将返回 UnsupportedRegion。

        # @param request: Request instance for UpdateWorkspace.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceResponse`
        def UpdateWorkspace(request)
          body = send_request('UpdateWorkspace', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateWorkspaceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新工作空间用户组角色

        # @param request: Request instance for UpdateWorkspaceGroupsRoles.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceGroupsRolesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceGroupsRolesResponse`
        def UpdateWorkspaceGroupsRoles(request)
          body = send_request('UpdateWorkspaceGroupsRoles', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateWorkspaceGroupsRolesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改工作空间用户组标签

        # @param request: Request instance for UpdateWorkspaceGroupsTags.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceGroupsTagsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceGroupsTagsResponse`
        def UpdateWorkspaceGroupsTags(request)
          body = send_request('UpdateWorkspaceGroupsTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateWorkspaceGroupsTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 更新工作空间角色

        # @param request: Request instance for UpdateWorkspaceRole.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceRoleRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceRoleResponse`
        def UpdateWorkspaceRole(request)
          body = send_request('UpdateWorkspaceRole', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateWorkspaceRoleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改工作空间用户角色

        # @param request: Request instance for UpdateWorkspaceUsersRoles.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceUsersRolesRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceUsersRolesResponse`
        def UpdateWorkspaceUsersRoles(request)
          body = send_request('UpdateWorkspaceUsersRoles', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateWorkspaceUsersRolesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改工作空间用户标签
        # 本接口为整体覆盖式修改：每次调用以请求中的 Tags 为准，替换指定用户的全部直绑标签，而非增量追加。
        # 1、传入 Tags（含 TagId/TagValueId）：替换为该批标签
        # 2、不传 Tags 或传入空数组（"Tags": []）：将清除 UserUins 中所有用户的全部直绑标签，且操作不可逆，请谨慎调用
        # 3、多个用户将共享同一批 Tags；仅修改单个用户时，UserUins 请只传该用户
        # 4、仅清除用户直绑（Source=1）的标签，用户从用户组继承的标签（Source=2）不受影响

        # @param request: Request instance for UpdateWorkspaceUsersTags.
        # @type request: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceUsersTagsRequest`
        # @rtype: :class:`Tencentcloud::databuddy::V20260715::UpdateWorkspaceUsersTagsResponse`
        def UpdateWorkspaceUsersTags(request)
          body = send_request('UpdateWorkspaceUsersTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateWorkspaceUsersTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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