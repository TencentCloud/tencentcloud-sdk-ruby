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
  module Dbdc
    module V20201029
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2020-10-29'
            api_endpoint = 'dbdc.tencentcloudapi.com'
            sdk_version = 'DBDC_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # 该接口（AddDBCustomClusterContainerSubnets）用于增加 DB Custom 集群的容器子网。

        # @param request: Request instance for AddDBCustomClusterContainerSubnets.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::AddDBCustomClusterContainerSubnetsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::AddDBCustomClusterContainerSubnetsResponse`
        def AddDBCustomClusterContainerSubnets(request)
          body = send_request('AddDBCustomClusterContainerSubnets', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddDBCustomClusterContainerSubnetsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（AddNodesToDBCustomCluster）用于为 DB Custom 集群添加已存在的节点。

        # @param request: Request instance for AddNodesToDBCustomCluster.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::AddNodesToDBCustomClusterRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::AddNodesToDBCustomClusterResponse`
        def AddNodesToDBCustomCluster(request)
          body = send_request('AddNodesToDBCustomCluster', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = AddNodesToDBCustomClusterResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 检查服务相关角色是否已创建

        # @param request: Request instance for CheckRoleAuthorized.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::CheckRoleAuthorizedRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::CheckRoleAuthorizedResponse`
        def CheckRoleAuthorized(request)
          body = send_request('CheckRoleAuthorized', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CheckRoleAuthorizedResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（CreateDBCustomCluster）用于创建 DB Custom 集群。

        # @param request: Request instance for CreateDBCustomCluster.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::CreateDBCustomClusterRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::CreateDBCustomClusterResponse`
        def CreateDBCustomCluster(request)
          body = send_request('CreateDBCustomCluster', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDBCustomClusterResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（CreateDBCustomDisasterRecoverGroup）用于创建 DB Custom 置放群组。

        # @param request: Request instance for CreateDBCustomDisasterRecoverGroup.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::CreateDBCustomDisasterRecoverGroupRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::CreateDBCustomDisasterRecoverGroupResponse`
        def CreateDBCustomDisasterRecoverGroup(request)
          body = send_request('CreateDBCustomDisasterRecoverGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDBCustomDisasterRecoverGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（CreateDBCustomNodes）用于创建 DB Custom 节点(需支付)。

        # @param request: Request instance for CreateDBCustomNodes.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::CreateDBCustomNodesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::CreateDBCustomNodesResponse`
        def CreateDBCustomNodes(request)
          body = send_request('CreateDBCustomNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDBCustomNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DeleteDBCustomDisasterRecoverGroups）用于删除 DB Custom 置放群组。

        # @param request: Request instance for DeleteDBCustomDisasterRecoverGroups.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DeleteDBCustomDisasterRecoverGroupsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DeleteDBCustomDisasterRecoverGroupsResponse`
        def DeleteDBCustomDisasterRecoverGroups(request)
          body = send_request('DeleteDBCustomDisasterRecoverGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteDBCustomDisasterRecoverGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DeleteDBCustomNodesDisasterRecoverGroup）用于移除 DB Custom 节点的置放群组。

        # @param request: Request instance for DeleteDBCustomNodesDisasterRecoverGroup.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DeleteDBCustomNodesDisasterRecoverGroupRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DeleteDBCustomNodesDisasterRecoverGroupResponse`
        def DeleteDBCustomNodesDisasterRecoverGroup(request)
          body = send_request('DeleteDBCustomNodesDisasterRecoverGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteDBCustomNodesDisasterRecoverGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomAddons）用于查询 DB Custom 支持的组件列表。

        # @param request: Request instance for DescribeDBCustomAddons.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomAddonsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomAddonsResponse`
        def DescribeDBCustomAddons(request)
          body = send_request('DescribeDBCustomAddons', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomAddonsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomClusterAddonConfig）用于查询 DB Custom 集群中组件的配置。

        # @param request: Request instance for DescribeDBCustomClusterAddonConfig.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterAddonConfigRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterAddonConfigResponse`
        def DescribeDBCustomClusterAddonConfig(request)
          body = send_request('DescribeDBCustomClusterAddonConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomClusterAddonConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomClusterAddons）用于查询 DB Custom 集群的组件列表

        # @param request: Request instance for DescribeDBCustomClusterAddons.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterAddonsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterAddonsResponse`
        def DescribeDBCustomClusterAddons(request)
          body = send_request('DescribeDBCustomClusterAddons', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomClusterAddonsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口(DescribeDBCustomClusterDetail) 用于查询 DB Custom 集群的详情信息。

        # @param request: Request instance for DescribeDBCustomClusterDetail.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterDetailRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterDetailResponse`
        def DescribeDBCustomClusterDetail(request)
          body = send_request('DescribeDBCustomClusterDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomClusterDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomClusterKubeconfig）用于查询 DB Custom 集群 Kubeconfig。

        # @param request: Request instance for DescribeDBCustomClusterKubeconfig.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterKubeconfigRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterKubeconfigResponse`
        def DescribeDBCustomClusterKubeconfig(request)
          body = send_request('DescribeDBCustomClusterKubeconfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomClusterKubeconfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomClusterNodeConfig）用于查询 DB Custom 集群内节点的配置信息。

        # @param request: Request instance for DescribeDBCustomClusterNodeConfig.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterNodeConfigRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterNodeConfigResponse`
        def DescribeDBCustomClusterNodeConfig(request)
          body = send_request('DescribeDBCustomClusterNodeConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomClusterNodeConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomClusterNodeResources）用于查询 DB Custom 集群内节点的资源信息。

        # @param request: Request instance for DescribeDBCustomClusterNodeResources.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterNodeResourcesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterNodeResourcesResponse`
        def DescribeDBCustomClusterNodeResources(request)
          body = send_request('DescribeDBCustomClusterNodeResources', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomClusterNodeResourcesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomClusterNodes）用于查询 DB Custom 集群中的节点列表。

        # @param request: Request instance for DescribeDBCustomClusterNodes.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterNodesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterNodesResponse`
        def DescribeDBCustomClusterNodes(request)
          body = send_request('DescribeDBCustomClusterNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomClusterNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomClusterResources）用于查询 DB Custom 集群的资源信息。

        # @param request: Request instance for DescribeDBCustomClusterResources.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterResourcesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClusterResourcesResponse`
        def DescribeDBCustomClusterResources(request)
          body = send_request('DescribeDBCustomClusterResources', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomClusterResourcesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomClusters）为 DB Custom 集群列表查询接口。

        # @param request: Request instance for DescribeDBCustomClusters.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClustersRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomClustersResponse`
        def DescribeDBCustomClusters(request)
          body = send_request('DescribeDBCustomClusters', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomClustersResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomDisasterRecoverGroupQuota）用于查询 DB Custom 置放群组配额。

        # @param request: Request instance for DescribeDBCustomDisasterRecoverGroupQuota.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomDisasterRecoverGroupQuotaRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomDisasterRecoverGroupQuotaResponse`
        def DescribeDBCustomDisasterRecoverGroupQuota(request)
          body = send_request('DescribeDBCustomDisasterRecoverGroupQuota', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomDisasterRecoverGroupQuotaResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomDisasterRecoverGroups）用于查询 DB Custom 置放群组列表。

        # @param request: Request instance for DescribeDBCustomDisasterRecoverGroups.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomDisasterRecoverGroupsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomDisasterRecoverGroupsResponse`
        def DescribeDBCustomDisasterRecoverGroups(request)
          body = send_request('DescribeDBCustomDisasterRecoverGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomDisasterRecoverGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomImages）用于查询 DB Custom 可用的操作系统镜像列表。

        # @param request: Request instance for DescribeDBCustomImages.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomImagesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomImagesResponse`
        def DescribeDBCustomImages(request)
          body = send_request('DescribeDBCustomImages', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomImagesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomNodeSecurityGroups）用于查询 DB Custom 节点安全组信息。

        # @param request: Request instance for DescribeDBCustomNodeSecurityGroups.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomNodeSecurityGroupsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomNodeSecurityGroupsResponse`
        def DescribeDBCustomNodeSecurityGroups(request)
          body = send_request('DescribeDBCustomNodeSecurityGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomNodeSecurityGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口(DescribeDBCustomNodeTypes) 用于查询 DB Custom 节点支持的机型信息。

        # @param request: Request instance for DescribeDBCustomNodeTypes.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomNodeTypesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomNodeTypesResponse`
        def DescribeDBCustomNodeTypes(request)
          body = send_request('DescribeDBCustomNodeTypes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomNodeTypesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomNodes）用于查询 DB Custom 节点列表。

        # @param request: Request instance for DescribeDBCustomNodes.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomNodesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomNodesResponse`
        def DescribeDBCustomNodes(request)
          body = send_request('DescribeDBCustomNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口(DescribeDBCustomRegions) 用于查询 DB Custom 支持的地域列表。

        # @param request: Request instance for DescribeDBCustomRegions.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomRegionsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomRegionsResponse`
        def DescribeDBCustomRegions(request)
          body = send_request('DescribeDBCustomRegions', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomRegionsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DescribeDBCustomTaskStatus）用于查询 DB Custom 任务的状态。

        # @param request: Request instance for DescribeDBCustomTaskStatus.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomTaskStatusRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomTaskStatusResponse`
        def DescribeDBCustomTaskStatus(request)
          body = send_request('DescribeDBCustomTaskStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomTaskStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口(DescribeDBCustomZones) 用于查询指定地域的 DB Custom 可用区列表。

        # @param request: Request instance for DescribeDBCustomZones.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomZonesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBCustomZonesResponse`
        def DescribeDBCustomZones(request)
          body = send_request('DescribeDBCustomZones', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBCustomZonesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于查询独享集群内的DB实例列表

        # @param request: Request instance for DescribeDBInstances.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeDBInstancesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeDBInstancesResponse`
        def DescribeDBInstances(request)
          body = send_request('DescribeDBInstances', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDBInstancesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于查询主机列表

        # @param request: Request instance for DescribeHostList.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeHostListRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeHostListResponse`
        def DescribeHostList(request)
          body = send_request('DescribeHostList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeHostListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于查询独享集群详情

        # @param request: Request instance for DescribeInstanceDetail.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeInstanceDetailRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeInstanceDetailResponse`
        def DescribeInstanceDetail(request)
          body = send_request('DescribeInstanceDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeInstanceDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于查询独享集群实例列表

        # @param request: Request instance for DescribeInstanceList.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeInstanceListRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeInstanceListResponse`
        def DescribeInstanceList(request)
          body = send_request('DescribeInstanceList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeInstanceListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 根据不同地域不同用户，获取集群列表信息

        # @param request: Request instance for DescribeInstances.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DescribeInstancesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DescribeInstancesResponse`
        def DescribeInstances(request)
          body = send_request('DescribeInstances', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeInstancesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DestroyDBCustomCluster）用于销毁 DB Custom 集群。

        # @param request: Request instance for DestroyDBCustomCluster.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DestroyDBCustomClusterRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DestroyDBCustomClusterResponse`
        def DestroyDBCustomCluster(request)
          body = send_request('DestroyDBCustomCluster', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DestroyDBCustomClusterResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（DestroyDBCustomNode）用于销毁 DB Custom 节点。

        # @param request: Request instance for DestroyDBCustomNode.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::DestroyDBCustomNodeRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::DestroyDBCustomNodeResponse`
        def DestroyDBCustomNode(request)
          body = send_request('DestroyDBCustomNode', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DestroyDBCustomNodeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口 (IsolateDBCustomNode) 用于隔离 DB Custom 节点。

        # @param request: Request instance for IsolateDBCustomNode.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::IsolateDBCustomNodeRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::IsolateDBCustomNodeResponse`
        def IsolateDBCustomNode(request)
          body = send_request('IsolateDBCustomNode', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = IsolateDBCustomNodeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomClusterAddon）用于修改 DB Custom 集群中组件的配置。包括：开启/关闭集群中的某个组件，或者修改组件的运行配置。

        # @param request: Request instance for ModifyDBCustomClusterAddon.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomClusterAddonRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomClusterAddonResponse`
        def ModifyDBCustomClusterAddon(request)
          body = send_request('ModifyDBCustomClusterAddon', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomClusterAddonResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomClusterAttributes）用于修改 DB Custom 集群的属性。

        # @param request: Request instance for ModifyDBCustomClusterAttributes.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomClusterAttributesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomClusterAttributesResponse`
        def ModifyDBCustomClusterAttributes(request)
          body = send_request('ModifyDBCustomClusterAttributes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomClusterAttributesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomClusterNodeConfig）用于修改 DB Custom 集群中节点的配置。

        # @param request: Request instance for ModifyDBCustomClusterNodeConfig.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomClusterNodeConfigRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomClusterNodeConfigResponse`
        def ModifyDBCustomClusterNodeConfig(request)
          body = send_request('ModifyDBCustomClusterNodeConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomClusterNodeConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomClusterTags）用于修改 DB Custom 集群绑定的标签。

        # @param request: Request instance for ModifyDBCustomClusterTags.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomClusterTagsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomClusterTagsResponse`
        def ModifyDBCustomClusterTags(request)
          body = send_request('ModifyDBCustomClusterTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomClusterTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomDisasterRecoverGroupAttribute）用于修改 DB Custom 置放群组的属性。

        # @param request: Request instance for ModifyDBCustomDisasterRecoverGroupAttribute.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomDisasterRecoverGroupAttributeRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomDisasterRecoverGroupAttributeResponse`
        def ModifyDBCustomDisasterRecoverGroupAttribute(request)
          body = send_request('ModifyDBCustomDisasterRecoverGroupAttribute', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomDisasterRecoverGroupAttributeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomDisasterRecoverGroupTags）用于修改 DB Custom 置放群组绑定的标签。

        # @param request: Request instance for ModifyDBCustomDisasterRecoverGroupTags.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomDisasterRecoverGroupTagsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomDisasterRecoverGroupTagsResponse`
        def ModifyDBCustomDisasterRecoverGroupTags(request)
          body = send_request('ModifyDBCustomDisasterRecoverGroupTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomDisasterRecoverGroupTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomNodeAttributes）用于修改 DB Custom 节点的属性。

        # @param request: Request instance for ModifyDBCustomNodeAttributes.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodeAttributesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodeAttributesResponse`
        def ModifyDBCustomNodeAttributes(request)
          body = send_request('ModifyDBCustomNodeAttributes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomNodeAttributesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomNodeSecurityGroups）用于修改 DB Custom 节点安全组。

        # @param request: Request instance for ModifyDBCustomNodeSecurityGroups.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodeSecurityGroupsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodeSecurityGroupsResponse`
        def ModifyDBCustomNodeSecurityGroups(request)
          body = send_request('ModifyDBCustomNodeSecurityGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomNodeSecurityGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomNodeTags）用于修改 DB Custom 节点绑定的标签。

        # @param request: Request instance for ModifyDBCustomNodeTags.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodeTagsRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodeTagsResponse`
        def ModifyDBCustomNodeTags(request)
          body = send_request('ModifyDBCustomNodeTags', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomNodeTagsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomNodeType）用于修改 DB Custom 节点配置。
        # 修改节点配置过程中会重启节点。

        # @param request: Request instance for ModifyDBCustomNodeType.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodeTypeRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodeTypeResponse`
        def ModifyDBCustomNodeType(request)
          body = send_request('ModifyDBCustomNodeType', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomNodeTypeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ModifyDBCustomNodesDisasterRecoverGroup）用于修改 DB Custom 节点的置放群组。

        # @param request: Request instance for ModifyDBCustomNodesDisasterRecoverGroup.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodesDisasterRecoverGroupRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyDBCustomNodesDisasterRecoverGroupResponse`
        def ModifyDBCustomNodesDisasterRecoverGroup(request)
          body = send_request('ModifyDBCustomNodesDisasterRecoverGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDBCustomNodesDisasterRecoverGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 本接口用于修改集群名称

        # @param request: Request instance for ModifyInstanceName.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ModifyInstanceNameRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ModifyInstanceNameResponse`
        def ModifyInstanceName(request)
          body = send_request('ModifyInstanceName', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyInstanceNameResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（RebootDBCustomNodes）用于重启 DB Custom 节点。

        # @param request: Request instance for RebootDBCustomNodes.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::RebootDBCustomNodesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::RebootDBCustomNodesResponse`
        def RebootDBCustomNodes(request)
          body = send_request('RebootDBCustomNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RebootDBCustomNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（RemoveNodesFromDBCustomCluster）用于从 DB Custom 集群移出节点。

        # @param request: Request instance for RemoveNodesFromDBCustomCluster.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::RemoveNodesFromDBCustomClusterRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::RemoveNodesFromDBCustomClusterResponse`
        def RemoveNodesFromDBCustomCluster(request)
          body = send_request('RemoveNodesFromDBCustomCluster', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RemoveNodesFromDBCustomClusterResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（RenewDBCustomNode）用于给 DB Custom 节点续费，或者给已经隔离的实例解除隔离。

        # @param request: Request instance for RenewDBCustomNode.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::RenewDBCustomNodeRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::RenewDBCustomNodeResponse`
        def RenewDBCustomNode(request)
          body = send_request('RenewDBCustomNode', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = RenewDBCustomNodeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ResetDBCustomNode）用于重装 DB Custom 节点的操作系统。

        # @param request: Request instance for ResetDBCustomNode.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ResetDBCustomNodeRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ResetDBCustomNodeResponse`
        def ResetDBCustomNode(request)
          body = send_request('ResetDBCustomNode', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ResetDBCustomNodeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（ResizeDBCustomNodeDisk）用于调整 DB Custom 节点磁盘容量。

        # @param request: Request instance for ResizeDBCustomNodeDisk.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::ResizeDBCustomNodeDiskRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::ResizeDBCustomNodeDiskResponse`
        def ResizeDBCustomNodeDisk(request)
          body = send_request('ResizeDBCustomNodeDisk', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ResizeDBCustomNodeDiskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（StartDBCustomNodes）用于开机 DB Custom 节点。

        # @param request: Request instance for StartDBCustomNodes.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::StartDBCustomNodesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::StartDBCustomNodesResponse`
        def StartDBCustomNodes(request)
          body = send_request('StartDBCustomNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StartDBCustomNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 该接口（StopDBCustomNodes）用于关机 DB Custom 节点。

        # @param request: Request instance for StopDBCustomNodes.
        # @type request: :class:`Tencentcloud::dbdc::V20201029::StopDBCustomNodesRequest`
        # @rtype: :class:`Tencentcloud::dbdc::V20201029::StopDBCustomNodesResponse`
        def StopDBCustomNodes(request)
          body = send_request('StopDBCustomNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = StopDBCustomNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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