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
  module Ioa
    module V20220601
      class Client < TencentCloud::Common::AbstractClient

        def initialize(credential, region, profile = nil)
            api_version = '2022-06-01'
            api_endpoint = 'ioa.tencentcloudapi.com'
            sdk_version = 'IOA_' + File.read(File.expand_path('../VERSION', __dir__)).strip
            super(credential, region, api_version, api_endpoint, sdk_version, profile)
        end


        # saas版本，创建/修改业务资源后，调用绑定连接器接口，私有化调用path为：capi/GatewayResource/BindBusinessResourceConnectorGroup

        # @param request: Request instance for BindBusinessResourceConnectorGroup.
        # @type request: :class:`Tencentcloud::ioa::V20220601::BindBusinessResourceConnectorGroupRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::BindBusinessResourceConnectorGroupResponse`
        def BindBusinessResourceConnectorGroup(request)
          body = send_request('BindBusinessResourceConnectorGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BindBusinessResourceConnectorGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 关联账户到虚拟组上，支持批量，私有化调用path为：capi/Assets/BindVirtualAccount，从7.x版本开始支持

        # @param request: Request instance for BindVirtualAccounts.
        # @type request: :class:`Tencentcloud::ioa::V20220601::BindVirtualAccountsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::BindVirtualAccountsResponse`
        def BindVirtualAccounts(request)
          body = send_request('BindVirtualAccounts', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = BindVirtualAccountsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建业务资源，会对一些必填参数进行校验和参数合法性校验，创建业务资源时，先调用下校验相同业务资源接口，看资源是不是有冲突。创建时也会做校验，但没有返回对应的异常信息

        # @param request: Request instance for CreateBusinessResource.
        # @type request: :class:`Tencentcloud::ioa::V20220601::CreateBusinessResourceRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::CreateBusinessResourceResponse`
        def CreateBusinessResource(request)
          body = send_request('CreateBusinessResource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateBusinessResourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建企业目录配置

        # @param request: Request instance for CreateCompanyDirectoryConfig.
        # @type request: :class:`Tencentcloud::ioa::V20220601::CreateCompanyDirectoryConfigRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::CreateCompanyDirectoryConfigResponse`
        def CreateCompanyDirectoryConfig(request)
          body = send_request('CreateCompanyDirectoryConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateCompanyDirectoryConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建文件鉴定任务，私有化调用path为：capi/DlpOpenApi/CreateDLPFileDetectTask

        # @param request: Request instance for CreateDLPFileDetectTask.
        # @type request: :class:`Tencentcloud::ioa::V20220601::CreateDLPFileDetectTaskRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::CreateDLPFileDetectTaskResponse`
        def CreateDLPFileDetectTask(request)
          body = send_request('CreateDLPFileDetectTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDLPFileDetectTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 提交送检任务

        # @param request: Request instance for CreateDLPFileDetectionTask.
        # @type request: :class:`Tencentcloud::ioa::V20220601::CreateDLPFileDetectionTaskRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::CreateDLPFileDetectionTaskResponse`
        def CreateDLPFileDetectionTask(request)
          body = send_request('CreateDLPFileDetectionTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDLPFileDetectionTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建获取终端进程网络服务信息任务，私有化调用path为：capi/Assets/Device/DescribeDeviceInfo

        # @param request: Request instance for CreateDeviceTask.
        # @type request: :class:`Tencentcloud::ioa::V20220601::CreateDeviceTaskRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::CreateDeviceTaskResponse`
        def CreateDeviceTask(request)
          body = send_request('CreateDeviceTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDeviceTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建终端自定义分组，私有化调用path为：/capi/Assets/Device/CreateDeviceVirtualGroup

        # @param request: Request instance for CreateDeviceVirtualGroup.
        # @type request: :class:`Tencentcloud::ioa::V20220601::CreateDeviceVirtualGroupRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::CreateDeviceVirtualGroupResponse`
        def CreateDeviceVirtualGroup(request)
          body = send_request('CreateDeviceVirtualGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateDeviceVirtualGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建网络设备

        # @param request: Request instance for CreateINacNetDev.
        # @type request: :class:`Tencentcloud::ioa::V20220601::CreateINacNetDevRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::CreateINacNetDevResponse`
        def CreateINacNetDev(request)
          body = send_request('CreateINacNetDev', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreateINacNetDevResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 生成特权码，私有化调用path为：capi/Assets/Device/CreatePrivilegeCode，生成的特权码、卸载码，仅对该设备当天有效

        # @param request: Request instance for CreatePrivilegeCode.
        # @type request: :class:`Tencentcloud::ioa::V20220601::CreatePrivilegeCodeRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::CreatePrivilegeCodeResponse`
        def CreatePrivilegeCode(request)
          body = send_request('CreatePrivilegeCode', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = CreatePrivilegeCodeResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 管理员在目录管理页面删除一个分组，私有化调用path为：capi/Assets/DeleteAccountGroup

        # @param request: Request instance for DeleteAccountGroup.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DeleteAccountGroupRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DeleteAccountGroupResponse`
        def DeleteAccountGroup(request)
          body = send_request('DeleteAccountGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAccountGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除账户组资源授权，私有化调用path为：capi/NGN/DeleteAccountGroupResources

        # @param request: Request instance for DeleteAccountGroupResources.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DeleteAccountGroupResourcesRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DeleteAccountGroupResourcesResponse`
        def DeleteAccountGroupResources(request)
          body = send_request('DeleteAccountGroupResources', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteAccountGroupResourcesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除对应的业务资源，会进行权限校验,私有化调用path为：capi/GatewayResource/DeleteBusinessResource

        # @param request: Request instance for DeleteBusinessResource.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DeleteBusinessResourceRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DeleteBusinessResourceResponse`
        def DeleteBusinessResource(request)
          body = send_request('DeleteBusinessResource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteBusinessResourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除转发服务器，私有化调用path为：capi/LogCenter/DeliveryLog/DeleteDeliveryServer

        # @param request: Request instance for DeleteDeliveryServer.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DeleteDeliveryServerRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DeleteDeliveryServerResponse`
        def DeleteDeliveryServer(request)
          body = send_request('DeleteDeliveryServer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteDeliveryServerResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除转发策略，私有化调用path为：capi/LogCenter/DeliveryLog/DeleteDeliveryStrategy

        # @param request: Request instance for DeleteDeliveryStrategy.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DeleteDeliveryStrategyRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DeleteDeliveryStrategyResponse`
        def DeleteDeliveryStrategy(request)
          body = send_request('DeleteDeliveryStrategy', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteDeliveryStrategyResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除终端自定义分组，私有化调用path为：/capi/Assets/Device/DeleteDeviceVirtualGroup

        # @param request: Request instance for DeleteDeviceVirtualGroup.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DeleteDeviceVirtualGroupRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DeleteDeviceVirtualGroupResponse`
        def DeleteDeviceVirtualGroup(request)
          body = send_request('DeleteDeviceVirtualGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteDeviceVirtualGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 删除网络设备

        # @param request: Request instance for DeleteINacNetDev.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DeleteINacNetDevRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DeleteINacNetDevResponse`
        def DeleteINacNetDev(request)
          body = send_request('DeleteINacNetDev', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DeleteINacNetDevResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 以分页的方式查询账号分组列表

        # @param request: Request instance for DescribeAccountGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeAccountGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeAccountGroupsResponse`
        def DescribeAccountGroups(request)
          body = send_request('DescribeAccountGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAccountGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列表账户虚拟组，支持分页，名称搜索，私有化调用path为：capi/Assets/DescribeAccountVirtualGroups，从7.x版本开始支持

        # @param request: Request instance for DescribeAccountVirtualGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeAccountVirtualGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeAccountVirtualGroupsResponse`
        def DescribeAccountVirtualGroups(request)
          body = send_request('DescribeAccountVirtualGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAccountVirtualGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 聚合的分类软件列表

        # @param request: Request instance for DescribeAggrSoftCategorySoftList.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeAggrSoftCategorySoftListRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeAggrSoftCategorySoftListResponse`
        def DescribeAggrSoftCategorySoftList(request)
          body = send_request('DescribeAggrSoftCategorySoftList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAggrSoftCategorySoftListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 聚合的软件详情

        # @param request: Request instance for DescribeAggrSoftDetail.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeAggrSoftDetailRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeAggrSoftDetailResponse`
        def DescribeAggrSoftDetail(request)
          body = send_request('DescribeAggrSoftDetail', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAggrSoftDetailResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 聚合软件的已安装终端列表

        # @param request: Request instance for DescribeAggrSoftDeviceList.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeAggrSoftDeviceListRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeAggrSoftDeviceListResponse`
        def DescribeAggrSoftDeviceList(request)
          body = send_request('DescribeAggrSoftDeviceList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeAggrSoftDeviceListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取业务资源列表

        # @param request: Request instance for DescribeBusinessResources.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeBusinessResourcesRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeBusinessResourcesResponse`
        def DescribeBusinessResources(request)
          body = send_request('DescribeBusinessResources', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeBusinessResourcesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取企业目录配置

        # @param request: Request instance for DescribeCompanyDirectoryConfig.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeCompanyDirectoryConfigRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeCompanyDirectoryConfigResponse`
        def DescribeCompanyDirectoryConfig(request)
          body = send_request('DescribeCompanyDirectoryConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeCompanyDirectoryConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询边缘节点分组，私有化调用path为：capi/Connectors/DescribeDLPEdgeNodeGroups

        # @param request: Request instance for DescribeDLPEdgeNodeGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDLPEdgeNodeGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDLPEdgeNodeGroupsResponse`
        def DescribeDLPEdgeNodeGroups(request)
          body = send_request('DescribeDLPEdgeNodeGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDLPEdgeNodeGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询边缘节点列表，私有化调用path为：capi/DlpOpenApi/DescribeDLPEdgeNodes

        # @param request: Request instance for DescribeDLPEdgeNodes.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDLPEdgeNodesRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDLPEdgeNodesResponse`
        def DescribeDLPEdgeNodes(request)
          body = send_request('DescribeDLPEdgeNodes', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDLPEdgeNodesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # webservice查询文件检测结果

        # @param request: Request instance for DescribeDLPFileDetectResult.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDLPFileDetectResultRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDLPFileDetectResultResponse`
        def DescribeDLPFileDetectResult(request)
          body = send_request('DescribeDLPFileDetectResult', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDLPFileDetectResultResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询文件鉴定任务结果

        # @param request: Request instance for DescribeDLPFileDetectTaskResult.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDLPFileDetectTaskResultRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDLPFileDetectTaskResultResponse`
        def DescribeDLPFileDetectTaskResult(request)
          body = send_request('DescribeDLPFileDetectTaskResult', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDLPFileDetectTaskResultResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 转发服务器详情，私有化调用path为：capi/LogCenter/DescribeDeliveryServer

        # @param request: Request instance for DescribeDeliveryServer.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDeliveryServerRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDeliveryServerResponse`
        def DescribeDeliveryServer(request)
          body = send_request('DescribeDeliveryServer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeliveryServerResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 转发策略详情，私有化调用path为：capi/LogCenter/DeliveryLog/DescribeDeliveryStrategy

        # @param request: Request instance for DescribeDeliveryStrategy.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDeliveryStrategyRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDeliveryStrategyResponse`
        def DescribeDeliveryStrategy(request)
          body = send_request('DescribeDeliveryStrategy', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeliveryStrategyResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询设备组子分组详情，私有化调用path为：capi/Assets/Device/DescribeDeviceChildGroups

        # @param request: Request instance for DescribeDeviceChildGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceChildGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceChildGroupsResponse`
        def DescribeDeviceChildGroups(request)
          body = send_request('DescribeDeviceChildGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeviceChildGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 不使用了

        # 基于软件查看终端详情列表,私有化调用path为：capi/Software/DescribeDeviceDetailList

        # @param request: Request instance for DescribeDeviceDetailList.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceDetailListRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceDetailListResponse`
        def DescribeDeviceDetailList(request)
          body = send_request('DescribeDeviceDetailList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeviceDetailListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询满足条件的查询终端硬件信息列表，私有化调用path为：/capi/Assets/Device/DescribeDeviceHardwareInfoList

        # @param request: Request instance for DescribeDeviceHardwareInfoList.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceHardwareInfoListRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceHardwareInfoListResponse`
        def DescribeDeviceHardwareInfoList(request)
          body = send_request('DescribeDeviceHardwareInfoList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeviceHardwareInfoListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取终端进程网络服务信息，私有化调用path为：capi/Assets/Device/DescribeDeviceInfo

        # @param request: Request instance for DescribeDeviceInfo.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceInfoRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceInfoResponse`
        def DescribeDeviceInfo(request)
          body = send_request('DescribeDeviceInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeviceInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询指定终端的病毒库版本、漏洞库版本、系统修复引擎版本、防火墙状态和实时防护状态

        # @param request: Request instance for DescribeDeviceSecurityInfo.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceSecurityInfoRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceSecurityInfoResponse`
        def DescribeDeviceSecurityInfo(request)
          body = send_request('DescribeDeviceSecurityInfo', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeviceSecurityInfoResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询终端自定义分组列表，私有化调用path为：/capi/Assets/Device/DescribeDeviceVirtualGroups

        # @param request: Request instance for DescribeDeviceVirtualGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceVirtualGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDeviceVirtualGroupsResponse`
        def DescribeDeviceVirtualGroups(request)
          body = send_request('DescribeDeviceVirtualGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDeviceVirtualGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询满足条件的终端数据详情，私有化调用path为：/capi/Assets/Device/DescribeDevices

        # @param request: Request instance for DescribeDevices.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDevicesRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDevicesResponse`
        def DescribeDevices(request)
          body = send_request('DescribeDevices', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDevicesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列表账户组直接关联的资源，私有化调用path为：capi/NGN/DescribeDirectAccountGroupResources

        # @param request: Request instance for DescribeDirectAccountGroupResources.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeDirectAccountGroupResourcesRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeDirectAccountGroupResourcesResponse`
        def DescribeDirectAccountGroupResources(request)
          body = send_request('DescribeDirectAccountGroupResources', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeDirectAccountGroupResourcesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取网络设备列表

        # @param request: Request instance for DescribeINacNetDeviceList.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeINacNetDeviceListRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeINacNetDeviceListResponse`
        def DescribeINacNetDeviceList(request)
          body = send_request('DescribeINacNetDeviceList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeINacNetDeviceListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取账号列表，支持分页，模糊搜索，私有化调用path为：/capi/Assets/Account/DescribeLocalAccounts

        # @param request: Request instance for DescribeLocalAccounts.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeLocalAccountsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeLocalAccountsResponse`
        def DescribeLocalAccounts(request)
          body = send_request('DescribeLocalAccounts', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeLocalAccountsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询终端描述字段数据,私有化调用path为：capi/Assets/Device/DescribeProfileFieldsMenu

        # @param request: Request instance for DescribeProfileFieldsMenu.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeProfileFieldsMenuRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeProfileFieldsMenuResponse`
        def DescribeProfileFieldsMenu(request)
          body = send_request('DescribeProfileFieldsMenu', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeProfileFieldsMenuResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 获取用于RSA加密的公钥，对敏感数据进行加密传输。

        # @param request: Request instance for DescribePublicEncryptKey.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribePublicEncryptKeyRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribePublicEncryptKeyResponse`
        def DescribePublicEncryptKey(request)
          body = send_request('DescribePublicEncryptKey', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribePublicEncryptKeyResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列表账户组直接关联的资源，私有化调用path为：capi/NGN/DescribeResourceGrantedAccounts

        # @param request: Request instance for DescribeResourceGrantedAccountGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeResourceGrantedAccountGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeResourceGrantedAccountGroupsResponse`
        def DescribeResourceGrantedAccountGroups(request)
          body = send_request('DescribeResourceGrantedAccountGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeResourceGrantedAccountGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列表账户组直接关联的资源，私有化调用path为：capi/NGN/DescribeResourceGrantedAccounts

        # @param request: Request instance for DescribeResourceGrantedAccounts.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeResourceGrantedAccountsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeResourceGrantedAccountsResponse`
        def DescribeResourceGrantedAccounts(request)
          body = send_request('DescribeResourceGrantedAccounts', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeResourceGrantedAccountsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列表账户组直接关联的资源，私有化调用path为：capi/NGN/DescribeResourceGrantedVirtualGroups

        # @param request: Request instance for DescribeResourceGrantedVirtualGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeResourceGrantedVirtualGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeResourceGrantedVirtualGroupsResponse`
        def DescribeResourceGrantedVirtualGroups(request)
          body = send_request('DescribeResourceGrantedVirtualGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeResourceGrantedVirtualGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查询账号根分组详情。对应“用户与授权管理”里内置不可见的全网根账号组，所有新建的目录，都挂在该全网根账号组下。

        # @param request: Request instance for DescribeRootAccountGroup.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeRootAccountGroupRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeRootAccountGroupResponse`
        def DescribeRootAccountGroup(request)
          body = send_request('DescribeRootAccountGroup', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeRootAccountGroupResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查看终端树下的软件列表,私有化调用path为：capi/Software/DescribeSoftCensusListByDevice

        # @param request: Request instance for DescribeSoftCensusListByDevice.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeSoftCensusListByDeviceRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeSoftCensusListByDeviceResponse`
        def DescribeSoftCensusListByDevice(request)
          body = send_request('DescribeSoftCensusListByDevice', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSoftCensusListByDeviceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 查看指定终端的软件详情列表,私有化调用path为：capi/Software/DescribeSoftwareInformation

        # @param request: Request instance for DescribeSoftwareInformation.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeSoftwareInformationRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeSoftwareInformationResponse`
        def DescribeSoftwareInformation(request)
          body = send_request('DescribeSoftwareInformation', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeSoftwareInformationResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 列表虚拟组的账户

        # @param request: Request instance for DescribeVirtualAccounts.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeVirtualAccountsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeVirtualAccountsResponse`
        def DescribeVirtualAccounts(request)
          body = send_request('DescribeVirtualAccounts', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeVirtualAccountsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 展示自定义分组终端列表，私有化调用path为：/capi/Assets/DescribeVirtualDevices

        # @param request: Request instance for DescribeVirtualDevices.
        # @type request: :class:`Tencentcloud::ioa::V20220601::DescribeVirtualDevicesRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::DescribeVirtualDevicesResponse`
        def DescribeVirtualDevices(request)
          body = send_request('DescribeVirtualDevices', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = DescribeVirtualDevicesResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建终端导出任务，私有化调用path为：capi/Assets/Device/ExportDeviceDownloadTask

        # @param request: Request instance for ExportDeviceDownloadTask.
        # @type request: :class:`Tencentcloud::ioa::V20220601::ExportDeviceDownloadTaskRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::ExportDeviceDownloadTaskResponse`
        def ExportDeviceDownloadTask(request)
          body = send_request('ExportDeviceDownloadTask', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExportDeviceDownloadTaskResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 导出基于指定终端查看软件信息详情列表查询,私有化调用path为：capi/Software/ExportSoftwareInformationList

        # @param request: Request instance for ExportSoftwareInformationList.
        # @type request: :class:`Tencentcloud::ioa::V20220601::ExportSoftwareInformationListRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::ExportSoftwareInformationListResponse`
        def ExportSoftwareInformationList(request)
          body = send_request('ExportSoftwareInformationList', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ExportSoftwareInformationListResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 添加资源授权到账号组

        # @param request: Request instance for GrantResourcesByAccountGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::GrantResourcesByAccountGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::GrantResourcesByAccountGroupsResponse`
        def GrantResourcesByAccountGroups(request)
          body = send_request('GrantResourcesByAccountGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GrantResourcesByAccountGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 添加资源授权到账号组

        # @param request: Request instance for GrantResourcesByAccounts.
        # @type request: :class:`Tencentcloud::ioa::V20220601::GrantResourcesByAccountsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::GrantResourcesByAccountsResponse`
        def GrantResourcesByAccounts(request)
          body = send_request('GrantResourcesByAccounts', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GrantResourcesByAccountsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 添加资源授权到账号组

        # @param request: Request instance for GrantResourcesByVirtualGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::GrantResourcesByVirtualGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::GrantResourcesByVirtualGroupsResponse`
        def GrantResourcesByVirtualGroups(request)
          body = send_request('GrantResourcesByVirtualGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = GrantResourcesByVirtualGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改业务资源，会对一些必填参数进行校验和参数合法性校验，修改业务资源时，先调用下校验相同业务资源接口，看资源是不是有冲突。修改时也会做校验，但没有返回对应的异常信息

        # @param request: Request instance for ModifyBusinessResource.
        # @type request: :class:`Tencentcloud::ioa::V20220601::ModifyBusinessResourceRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::ModifyBusinessResourceResponse`
        def ModifyBusinessResource(request)
          body = send_request('ModifyBusinessResource', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyBusinessResourceResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 编辑企业目录配置

        # @param request: Request instance for ModifyCompanyDirectoryConfig.
        # @type request: :class:`Tencentcloud::ioa::V20220601::ModifyCompanyDirectoryConfigRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::ModifyCompanyDirectoryConfigResponse`
        def ModifyCompanyDirectoryConfig(request)
          body = send_request('ModifyCompanyDirectoryConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyCompanyDirectoryConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建或编辑日志转发服务器，私有化调用path为：capi/LogCenter/DeliveryLog/ModifyDeliveryServer

        # @param request: Request instance for ModifyDeliveryServer.
        # @type request: :class:`Tencentcloud::ioa::V20220601::ModifyDeliveryServerRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::ModifyDeliveryServerResponse`
        def ModifyDeliveryServer(request)
          body = send_request('ModifyDeliveryServer', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDeliveryServerResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 创建或编辑日志转发策略，私有化调用path为：capi/LogCenter/DeliveryLog/ModifyDeliveryStrategy

        # @param request: Request instance for ModifyDeliveryStrategy.
        # @type request: :class:`Tencentcloud::ioa::V20220601::ModifyDeliveryStrategyRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::ModifyDeliveryStrategyResponse`
        def ModifyDeliveryStrategy(request)
          body = send_request('ModifyDeliveryStrategy', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDeliveryStrategyResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 给接入设备加黑加白,私有化调用path为：capi/NGN/ModifyDeviceTrustStatus

        # @param request: Request instance for ModifyDeviceTrustStatus.
        # @type request: :class:`Tencentcloud::ioa::V20220601::ModifyDeviceTrustStatusRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::ModifyDeviceTrustStatusResponse`
        def ModifyDeviceTrustStatus(request)
          body = send_request('ModifyDeviceTrustStatus', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyDeviceTrustStatusResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 修改网络设备配置

        # @param request: Request instance for ModifyINacNetDevConfig.
        # @type request: :class:`Tencentcloud::ioa::V20220601::ModifyINacNetDevConfigRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::ModifyINacNetDevConfigResponse`
        def ModifyINacNetDevConfig(request)
          body = send_request('ModifyINacNetDevConfig', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyINacNetDevConfigResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 终端自定义分组批量增减终端，私有化调用path为：/capi/Assets/Device/ModifyVirtualDeviceGroups

        # @param request: Request instance for ModifyVirtualDeviceGroups.
        # @type request: :class:`Tencentcloud::ioa::V20220601::ModifyVirtualDeviceGroupsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::ModifyVirtualDeviceGroupsResponse`
        def ModifyVirtualDeviceGroups(request)
          body = send_request('ModifyVirtualDeviceGroups', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = ModifyVirtualDeviceGroupsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
            message = response['Response']['Error']['Message']
            reqid = response['Response']['RequestId']
            raise TencentCloud::Common::TencentCloudSDKException.new(code, message, reqid)
          end
        rescue TencentCloud::Common::TencentCloudSDKException => e
          raise e
        rescue StandardError => e
          raise TencentCloud::Common::TencentCloudSDKException.new(nil, e.inspect)
        end

        # 取消关联账户到虚拟组上，支持批量，私有化调用path为：capi/Assets/UnbindVirtualAccount，从7.x版本开始支持

        # @param request: Request instance for UnbindVirtualAccounts.
        # @type request: :class:`Tencentcloud::ioa::V20220601::UnbindVirtualAccountsRequest`
        # @rtype: :class:`Tencentcloud::ioa::V20220601::UnbindVirtualAccountsResponse`
        def UnbindVirtualAccounts(request)
          body = send_request('UnbindVirtualAccounts', request.serialize)
          response = JSON.parse(body)
          if response['Response'].key?('Error') == false
            model = UnbindVirtualAccountsResponse.new
            model.deserialize(response['Response'])
            model
          else
            code = response['Response']['Error']['Code']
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