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
  module Goosefs
    module V20220519
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2022-05-19'
            api_endpoint = 'goosefs.tencentcloudapi.com'
            sdk_version = 'GOOSEFS_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 为客户端节点添加跨vpc或子网访问能力

        # @param request: Request instance for AddCrossVpcSubnetSupportForClientNode.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::AddCrossVpcSubnetSupportForClientNodeRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::AddCrossVpcSubnetSupportForClientNodeResponse`
        def AddCrossVpcSubnetSupportForClientNode(request)
          body = send_request('AddCrossVpcSubnetSupportForClientNode', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddCrossVpcSubnetSupportForClientNodeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 为文件系统关联Bucket

        # @param request: Request instance for AttachFileSystemBucket.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::AttachFileSystemBucketRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::AttachFileSystemBucketResponse`
        def AttachFileSystemBucket(request)
          body = send_request('AttachFileSystemBucket', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AttachFileSystemBucketResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量添加客户端节点

        # @param request: Request instance for BatchAddClientNodes.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::BatchAddClientNodesRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::BatchAddClientNodesResponse`
        def BatchAddClientNodes(request)
          body = send_request('BatchAddClientNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BatchAddClientNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 批量删除客户端节点

        # @param request: Request instance for BatchDeleteClientNodes.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::BatchDeleteClientNodesRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::BatchDeleteClientNodesResponse`
        def BatchDeleteClientNodes(request)
          body = send_request('BatchDeleteClientNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BatchDeleteClientNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 生成客户端的挂载命令

        # @param request: Request instance for BuildClientNodeMountCommand.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::BuildClientNodeMountCommandRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::BuildClientNodeMountCommandResponse`
        def BuildClientNodeMountCommand(request)
          body = send_request('BuildClientNodeMountCommand', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BuildClientNodeMountCommandResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 构建客户端集群

        # @param request: Request instance for BuildCustomerCluster.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::BuildCustomerClusterRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::BuildCustomerClusterResponse`
        def BuildCustomerCluster(request)
          body = send_request('BuildCustomerCluster', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BuildCustomerClusterResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 取消单个预热任务，仅任务在 waiting、running 状态时可以调用此接口。注意，该接口需要 GooseFS 集群版本 ≥ 1.5.1。

        # @param request: Request instance for CancelLoadTask.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::CancelLoadTaskRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::CancelLoadTaskResponse`
        def CancelLoadTask(request)
          body = send_request('CancelLoadTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CancelLoadTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 取消正在执行的扫描任务，正在扫描的任务取消后没有结果

        # @param request: Request instance for CancelPolicyRuleExecuteRecord.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::CancelPolicyRuleExecuteRecordRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::CancelPolicyRuleExecuteRecordResponse`
        def CancelPolicyRuleExecuteRecord(request)
          body = send_request('CancelPolicyRuleExecuteRecord', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CancelPolicyRuleExecuteRecordResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建数据流通任务,包括从将文件系统的数据上传到存储桶下, 以及从存储桶下载到文件系统里。

        # @param request: Request instance for CreateDataRepositoryTask.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::CreateDataRepositoryTaskRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::CreateDataRepositoryTaskResponse`
        def CreateDataRepositoryTask(request)
          body = send_request('CreateDataRepositoryTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDataRepositoryTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建文件系统

        # @param request: Request instance for CreateFileSystem.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::CreateFileSystemRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::CreateFileSystemResponse`
        def CreateFileSystem(request)
          body = send_request('CreateFileSystem', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateFileSystemResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建Fileset

        # @param request: Request instance for CreateFileset.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::CreateFilesetRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::CreateFilesetResponse`
        def CreateFileset(request)
          body = send_request('CreateFileset', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateFilesetResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # GooseFS 预热相关接口，用于下发，列出，查询，修改预热任务。用于元数据预热、数据预热场景。 注意，该接口需要 GooseFS 集群版本 ≥ 1.5.1。

        # @param request: Request instance for CreateLoadTask.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::CreateLoadTaskRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::CreateLoadTaskResponse`
        def CreateLoadTask(request)
          body = send_request('CreateLoadTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateLoadTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建数据洞察任务

        # @param request: Request instance for CreatePolicyRule.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::CreatePolicyRuleRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::CreatePolicyRuleResponse`
        def CreatePolicyRule(request)
          body = send_request('CreatePolicyRule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePolicyRuleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建用户配额

        # @param request: Request instance for CreateUserQuota.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::CreateUserQuotaRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::CreateUserQuotaResponse`
        def CreateUserQuota(request)
          body = send_request('CreateUserQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateUserQuotaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 为客户端节点删除跨vpc子网访问能力

        # @param request: Request instance for DeleteCrossVpcSubnetSupportForClientNode.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DeleteCrossVpcSubnetSupportForClientNodeRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DeleteCrossVpcSubnetSupportForClientNodeResponse`
        def DeleteCrossVpcSubnetSupportForClientNode(request)
          body = send_request('DeleteCrossVpcSubnetSupportForClientNode', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCrossVpcSubnetSupportForClientNodeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除客户端集群

        # @param request: Request instance for DeleteCustomerCluster.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DeleteCustomerClusterRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DeleteCustomerClusterResponse`
        def DeleteCustomerCluster(request)
          body = send_request('DeleteCustomerCluster', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteCustomerClusterResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除文件系统

        # @param request: Request instance for DeleteFileSystem.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DeleteFileSystemRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DeleteFileSystemResponse`
        def DeleteFileSystem(request)
          body = send_request('DeleteFileSystem', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteFileSystemResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除Fileset

        # @param request: Request instance for DeleteFileset.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DeleteFilesetRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DeleteFilesetResponse`
        def DeleteFileset(request)
          body = send_request('DeleteFileset', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteFilesetResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除扫描规则

        # @param request: Request instance for DeletePolicyRule.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DeletePolicyRuleRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DeletePolicyRuleResponse`
        def DeletePolicyRule(request)
          body = send_request('DeletePolicyRule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeletePolicyRuleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除用户配额

        # @param request: Request instance for DeleteUserQuota.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DeleteUserQuotaRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DeleteUserQuotaResponse`
        def DeleteUserQuota(request)
          body = send_request('DeleteUserQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteUserQuotaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列出集群中所有的客户端节点

        # @param request: Request instance for DescribeClientNodes.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeClientNodesRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeClientNodesResponse`
        def DescribeClientNodes(request)
          body = send_request('DescribeClientNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeClientNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询GooseFS集群客户端凭证

        # @param request: Request instance for DescribeClusterClientToken.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeClusterClientTokenRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeClusterClientTokenResponse`
        def DescribeClusterClientToken(request)
          body = send_request('DescribeClusterClientToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeClusterClientTokenResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询GooseFS集群角色凭证

        # @param request: Request instance for DescribeClusterRoleToken.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeClusterRoleTokenRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeClusterRoleTokenResponse`
        def DescribeClusterRoleToken(request)
          body = send_request('DescribeClusterRoleToken', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeClusterRoleTokenResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询客户端集群

        # @param request: Request instance for DescribeCustomerCluster.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeCustomerClusterRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeCustomerClusterResponse`
        def DescribeCustomerCluster(request)
          body = send_request('DescribeCustomerCluster', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCustomerClusterResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取数据流通任务实时状态，用作客户端控制

        # @param request: Request instance for DescribeDataRepositoryTaskStatus.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeDataRepositoryTaskStatusRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeDataRepositoryTaskStatusResponse`
        def DescribeDataRepositoryTaskStatus(request)
          body = send_request('DescribeDataRepositoryTaskStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDataRepositoryTaskStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列出所有的数据流通任务

        # @param request: Request instance for DescribeDataRepositoryTasks.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeDataRepositoryTasksRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeDataRepositoryTasksResponse`
        def DescribeDataRepositoryTasks(request)
          body = send_request('DescribeDataRepositoryTasks', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDataRepositoryTasksResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 罗列文件系统关联的Bucket映射

        # @param request: Request instance for DescribeFileSystemBuckets.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeFileSystemBucketsRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeFileSystemBucketsResponse`
        def DescribeFileSystemBuckets(request)
          body = send_request('DescribeFileSystemBuckets', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeFileSystemBucketsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列出所有的文件系统

        # @param request: Request instance for DescribeFileSystems.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeFileSystemsRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeFileSystemsResponse`
        def DescribeFileSystems(request)
          body = send_request('DescribeFileSystems', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeFileSystemsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询Fileset通用配置

        # @param request: Request instance for DescribeFilesetGeneralConfig.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeFilesetGeneralConfigRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeFilesetGeneralConfigResponse`
        def DescribeFilesetGeneralConfig(request)
          body = send_request('DescribeFilesetGeneralConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeFilesetGeneralConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询Fileset列表

        # @param request: Request instance for DescribeFilesets.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeFilesetsRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeFilesetsResponse`
        def DescribeFilesets(request)
          body = send_request('DescribeFilesets', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeFilesetsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询单个预热任务执行情况。注意，该接口需要 GooseFS 集群版本 ≥ 1.5.1。

        # @param request: Request instance for DescribeLoadTask.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeLoadTaskRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeLoadTaskResponse`
        def DescribeLoadTask(request)
          body = send_request('DescribeLoadTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLoadTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列出所有的扫描规则

        # @param request: Request instance for DescribePolicyRule.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribePolicyRuleRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribePolicyRuleResponse`
        def DescribePolicyRule(request)
          body = send_request('DescribePolicyRule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePolicyRuleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列出指定扫描规则的执行记录

        # @param request: Request instance for DescribePolicyRuleExecuteRecord.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribePolicyRuleExecuteRecordRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribePolicyRuleExecuteRecordResponse`
        def DescribePolicyRuleExecuteRecord(request)
          body = send_request('DescribePolicyRuleExecuteRecord', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePolicyRuleExecuteRecordResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询用户配额

        # @param request: Request instance for DescribeUserQuota.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DescribeUserQuotaRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DescribeUserQuotaResponse`
        def DescribeUserQuota(request)
          body = send_request('DescribeUserQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeUserQuotaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 解绑文件系统与Bucket的映射

        # @param request: Request instance for DetachFileSystemBucket.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DetachFileSystemBucketRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DetachFileSystemBucketResponse`
        def DetachFileSystemBucket(request)
          body = send_request('DetachFileSystemBucket', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DetachFileSystemBucketResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 禁用扫描任务

        # @param request: Request instance for DisablePolicyRule.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::DisablePolicyRuleRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::DisablePolicyRuleResponse`
        def DisablePolicyRule(request)
          body = send_request('DisablePolicyRule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DisablePolicyRuleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 启用扫描任务

        # @param request: Request instance for EnablePolicyRule.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::EnablePolicyRuleRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::EnablePolicyRuleResponse`
        def EnablePolicyRule(request)
          body = send_request('EnablePolicyRule', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = EnablePolicyRuleResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 扩展文件系统容量

        # @param request: Request instance for ExpandCapacity.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::ExpandCapacityRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::ExpandCapacityResponse`
        def ExpandCapacity(request)
          body = send_request('ExpandCapacity', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExpandCapacityResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列出所有 GooseFS 集群

        # @param request: Request instance for ListClusters.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::ListClustersRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::ListClustersResponse`
        def ListClusters(request)
          body = send_request('ListClusters', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListClustersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列出该集群下所有预热任务。注意，该接口需要 GooseFS 集群版本 ≥ 1.5.1。

        # @param request: Request instance for ListLoadTasks.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::ListLoadTasksRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::ListLoadTasksResponse`
        def ListLoadTasks(request)
          body = send_request('ListLoadTasks', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ListLoadTasksResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改数据流动带宽

        # @param request: Request instance for ModifyDataRepositoryBandwidth.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::ModifyDataRepositoryBandwidthRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::ModifyDataRepositoryBandwidthResponse`
        def ModifyDataRepositoryBandwidth(request)
          body = send_request('ModifyDataRepositoryBandwidth', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDataRepositoryBandwidthResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改数据流动任务状态，目前支持任务暂停/恢复

        # @param request: Request instance for ModifyDataRepositoryTaskStatus.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::ModifyDataRepositoryTaskStatusRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::ModifyDataRepositoryTaskStatusResponse`
        def ModifyDataRepositoryTaskStatus(request)
          body = send_request('ModifyDataRepositoryTaskStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDataRepositoryTaskStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 客户端集群挂载存储集群

        # @param request: Request instance for MountMultipleStorageFileSystem.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::MountMultipleStorageFileSystemRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::MountMultipleStorageFileSystemResponse`
        def MountMultipleStorageFileSystem(request)
          body = send_request('MountMultipleStorageFileSystem', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = MountMultipleStorageFileSystemResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 生成客户端的挂载命令

        # @param request: Request instance for QueryClientNodeMountCommand.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::QueryClientNodeMountCommandRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::QueryClientNodeMountCommandResponse`
        def QueryClientNodeMountCommand(request)
          body = send_request('QueryClientNodeMountCommand', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = QueryClientNodeMountCommandResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询客户端节点跨vpc子网访问能力

        # @param request: Request instance for QueryCrossVpcSubnetSupportForClientNode.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::QueryCrossVpcSubnetSupportForClientNodeRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::QueryCrossVpcSubnetSupportForClientNodeResponse`
        def QueryCrossVpcSubnetSupportForClientNode(request)
          body = send_request('QueryCrossVpcSubnetSupportForClientNode', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = QueryCrossVpcSubnetSupportForClientNodeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询数据流动带宽

        # @param request: Request instance for QueryDataRepositoryBandwidth.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::QueryDataRepositoryBandwidthRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::QueryDataRepositoryBandwidthResponse`
        def QueryDataRepositoryBandwidth(request)
          body = send_request('QueryDataRepositoryBandwidth', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = QueryDataRepositoryBandwidthResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改FIleset

        # @param request: Request instance for UpdateFileset.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::UpdateFilesetRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::UpdateFilesetResponse`
        def UpdateFileset(request)
          body = send_request('UpdateFileset', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateFilesetResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改Fileset通用配置

        # @param request: Request instance for UpdateFilesetGeneralConfig.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::UpdateFilesetGeneralConfigRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::UpdateFilesetGeneralConfigResponse`
        def UpdateFilesetGeneralConfig(request)
          body = send_request('UpdateFilesetGeneralConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateFilesetGeneralConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 变更已有 GooseFS 预热任务配置，仅任务状态为 waiting 时可调用该接口。注意，该接口需要 GooseFS 集群版本 ≥ 1.5.1。

        # @param request: Request instance for UpdateLoadTaskPriority.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::UpdateLoadTaskPriorityRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::UpdateLoadTaskPriorityResponse`
        def UpdateLoadTaskPriority(request)
          body = send_request('UpdateLoadTaskPriority', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateLoadTaskPriorityResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改用户配额

        # @param request: Request instance for UpdateUserQuota.
        # @type request: :class:`Tencentcloud::goosefs::V20220519::UpdateUserQuotaRequest`
        # @rtype: :class:`Tencentcloud::goosefs::V20220519::UpdateUserQuotaResponse`
        def UpdateUserQuota(request)
          body = send_request('UpdateUserQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UpdateUserQuotaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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