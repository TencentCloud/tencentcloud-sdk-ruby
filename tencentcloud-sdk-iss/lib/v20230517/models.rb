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

module TencentCloud
  module Iss
    module V20230517
      # 增加设备接口返回数据
      class AddDeviceData < TencentCloud::Common::AbstractModel
        # @param DeviceId: <p>设备iD</p>
        # @type DeviceId: String
        # @param Code: <p>设备编码（国标设备即我们为设备生成的20位国标编码，rtmp 设备为10 位设备编码）</p>
        # @type Code: String
        # @param Name: <p>设备名称</p>
        # @type Name: String
        # @param AccessProtocol: <p>设备接入协议，1:RTMP,2:GB</p><p>枚举值：</p><ul><li>1： RTMP</li><li>2： GB</li><li>6： ISUP</li></ul>
        # @type AccessProtocol: Integer
        # @param Type: <p>设备类型，1:IPC,2:NVR</p>
        # @type Type: Integer
        # @param ClusterId: <p>设备接入服务节点ID</p>
        # @type ClusterId: String
        # @param ClusterName: <p>设备接入服务节点名称</p>
        # @type ClusterName: String
        # @param TransportProtocol: <p>设备流传输协议，1:UDP,2:TCP</p>
        # @type TransportProtocol: Integer
        # @param Password: <p>设备密码</p>
        # @type Password: String
        # @param Description: <p>设备描述</p>
        # @type Description: String
        # @param Status: <p>设备状态，0:未注册,1:在线,2:离线,3:禁用</p>
        # @type Status: Integer
        # @param OrganizationId: <p>设备所属组织ID</p>
        # @type OrganizationId: Integer
        # @param GatewayId: <p>设备接入网关ID（已不再使用，保留用于兼容，可忽略）</p>
        # @type GatewayId: String
        # @param ProtocolType: <p>网关接入协议类型（已不再使用，保留用于兼容，可忽略）</p>
        # @type ProtocolType: Integer
        # @param Ip: <p>设备接入IP（已不再使用，保留用于兼容，可忽略）</p>
        # @type Ip: String
        # @param Port: <p>设备Port（已不再使用，保留用于兼容，可忽略）</p>
        # @type Port: Integer
        # @param Username: <p>设备用户名（已不再使用，保留用于兼容，可忽略）</p>
        # @type Username: String
        # @param AppId: <p>用户ID</p>
        # @type AppId: Integer

        attr_accessor :DeviceId, :Code, :Name, :AccessProtocol, :Type, :ClusterId, :ClusterName, :TransportProtocol, :Password, :Description, :Status, :OrganizationId, :GatewayId, :ProtocolType, :Ip, :Port, :Username, :AppId

        def initialize(deviceid=nil, code=nil, name=nil, accessprotocol=nil, type=nil, clusterid=nil, clustername=nil, transportprotocol=nil, password=nil, description=nil, status=nil, organizationid=nil, gatewayid=nil, protocoltype=nil, ip=nil, port=nil, username=nil, appid=nil)
          @DeviceId = deviceid
          @Code = code
          @Name = name
          @AccessProtocol = accessprotocol
          @Type = type
          @ClusterId = clusterid
          @ClusterName = clustername
          @TransportProtocol = transportprotocol
          @Password = password
          @Description = description
          @Status = status
          @OrganizationId = organizationid
          @GatewayId = gatewayid
          @ProtocolType = protocoltype
          @Ip = ip
          @Port = port
          @Username = username
          @AppId = appid
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Code = params['Code']
          @Name = params['Name']
          @AccessProtocol = params['AccessProtocol']
          @Type = params['Type']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @TransportProtocol = params['TransportProtocol']
          @Password = params['Password']
          @Description = params['Description']
          @Status = params['Status']
          @OrganizationId = params['OrganizationId']
          @GatewayId = params['GatewayId']
          @ProtocolType = params['ProtocolType']
          @Ip = params['Ip']
          @Port = params['Port']
          @Username = params['Username']
          @AppId = params['AppId']
        end
      end

      # 增加组织接口返回数据
      class AddOrgData < TencentCloud::Common::AbstractModel
        # @param OrganizationId: 组织 ID
        # @type OrganizationId: String
        # @param Name: 组织名称
        # @type Name: String
        # @param ParentId: 组织父节点 ID
        # @type ParentId: String
        # @param Level: 组织层级
        # @type Level: Integer
        # @param AppId: 用户ID
        # @type AppId: Integer
        # @param ParentIds: 组织结构
        # @type ParentIds: String
        # @param Total: 设备总数
        # @type Total: Integer
        # @param Online: 设备在线数量
        # @type Online: Integer

        attr_accessor :OrganizationId, :Name, :ParentId, :Level, :AppId, :ParentIds, :Total, :Online

        def initialize(organizationid=nil, name=nil, parentid=nil, level=nil, appid=nil, parentids=nil, total=nil, online=nil)
          @OrganizationId = organizationid
          @Name = name
          @ParentId = parentid
          @Level = level
          @AppId = appid
          @ParentIds = parentids
          @Total = total
          @Online = online
        end

        def deserialize(params)
          @OrganizationId = params['OrganizationId']
          @Name = params['Name']
          @ParentId = params['ParentId']
          @Level = params['Level']
          @AppId = params['AppId']
          @ParentIds = params['ParentIds']
          @Total = params['Total']
          @Online = params['Online']
        end
      end

      # AddOrganization请求参数结构体
      class AddOrganizationRequest < TencentCloud::Common::AbstractModel
        # @param Name: 组织名称（仅支持中文、英文、数字、空格、中英文括号、_、-, 长度不超过64位，且组织名称不能重复）
        # @type Name: String
        # @param ParentId: 组织父节点 ID（从查询组织接口DescribeOrganization中获取，填0代表根组织）
        # @type ParentId: String

        attr_accessor :Name, :ParentId

        def initialize(name=nil, parentid=nil)
          @Name = name
          @ParentId = parentid
        end

        def deserialize(params)
          @Name = params['Name']
          @ParentId = params['ParentId']
        end
      end

      # AddOrganization返回参数结构体
      class AddOrganizationResponse < TencentCloud::Common::AbstractModel
        # @param Data: 增加组织接口返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.AddOrgData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AddOrgData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 新增录像上云计划返回数据
      class AddRecordBackupPlanData < TencentCloud::Common::AbstractModel
        # @param PlanId: 录像上云计划ID
        # @type PlanId: String
        # @param PlanName: 录像上云计划名称
        # @type PlanName: String
        # @param TemplateId: 录像上云模板ID
        # @type TemplateId: String
        # @param Describe: 录像上云计划描述
        # @type Describe: String
        # @param LifeCycle: 云文件生命周期
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param Status: 录像上云计划状态，1:正常使用中，0:删除中，无法使用
        # @type Status: Integer
        # @param ChannelCount: 通道数量
        # @type ChannelCount: Integer
        # @param CreateAt: 创建时间
        # @type CreateAt: String
        # @param UpdateAt: 修改时间
        # @type UpdateAt: String

        attr_accessor :PlanId, :PlanName, :TemplateId, :Describe, :LifeCycle, :Status, :ChannelCount, :CreateAt, :UpdateAt

        def initialize(planid=nil, planname=nil, templateid=nil, describe=nil, lifecycle=nil, status=nil, channelcount=nil, createat=nil, updateat=nil)
          @PlanId = planid
          @PlanName = planname
          @TemplateId = templateid
          @Describe = describe
          @LifeCycle = lifecycle
          @Status = status
          @ChannelCount = channelcount
          @CreateAt = createat
          @UpdateAt = updateat
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          @PlanName = params['PlanName']
          @TemplateId = params['TemplateId']
          @Describe = params['Describe']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          @Status = params['Status']
          @ChannelCount = params['ChannelCount']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
        end
      end

      # AddRecordBackupPlan请求参数结构体
      class AddRecordBackupPlanRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 录制模板ID（录像计划关联的模板ID，从查询录像上云模板列表接口ListRecordBackupTemplates中获取）
        # @type TemplateId: String
        # @param PlanName: 录像计划名称（仅支持中文、英文、数字、_、-，长度不超过32个字符，计划名称全局唯一，不能为空，不能重复）
        # @type PlanName: String
        # @param Describe: 录像计划描述（仅支持中文、英文、数字、_、-，长度不超过128个字符）
        # @type Describe: String
        # @param LifeCycle: 生命周期（录像文件生命周期设置，管理文件冷、热存储的时间）
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param Channels: 通道及通道所属设备（添加录像的设备的通道信息，一次添加通道总数不超过5000个，包括组织目录下的通道数量）
        # @type Channels: Array
        # @param OrganizationId: 添加组织目录下所有设备通道（Json数组，可以为空，通道总数量不超过5000个（包括Channel字段的数量））
        # @type OrganizationId: Array

        attr_accessor :TemplateId, :PlanName, :Describe, :LifeCycle, :Channels, :OrganizationId

        def initialize(templateid=nil, planname=nil, describe=nil, lifecycle=nil, channels=nil, organizationid=nil)
          @TemplateId = templateid
          @PlanName = planname
          @Describe = describe
          @LifeCycle = lifecycle
          @Channels = channels
          @OrganizationId = organizationid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @PlanName = params['PlanName']
          @Describe = params['Describe']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          unless params['Channels'].nil?
            @Channels = []
            params['Channels'].each do |i|
              channelinfo_tmp = ChannelInfo.new
              channelinfo_tmp.deserialize(i)
              @Channels << channelinfo_tmp
            end
          end
          @OrganizationId = params['OrganizationId']
        end
      end

      # AddRecordBackupPlan返回参数结构体
      class AddRecordBackupPlanResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.AddRecordBackupPlanData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AddRecordBackupPlanData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 新增录像上云模板返回数据
      class AddRecordBackupTemplateData < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板ID</p>
        # @type TemplateId: String
        # @param TemplateName: <p>模板名称</p>
        # @type TemplateName: String
        # @param TimeSections: <p>上云时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type TimeSections: Array
        # @param DevTimeSections: <p>录像时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type DevTimeSections: Array
        # @param Scale: <p>上云倍速（支持1，2，4倍速）</p>
        # @type Scale: Integer
        # @param CreateAt: <p>创建时间</p>
        # @type CreateAt: String
        # @param UpdateAt: <p>更新时间</p>
        # @type UpdateAt: String
        # @param DayOffset: <p>周期偏移量，默认1，表示拉取昨天的设备录像，0表示取去今天的设备录像，3表示拉取前天的设备录像</p><p>默认值：1</p>
        # @type DayOffset: Integer

        attr_accessor :TemplateId, :TemplateName, :TimeSections, :DevTimeSections, :Scale, :CreateAt, :UpdateAt, :DayOffset

        def initialize(templateid=nil, templatename=nil, timesections=nil, devtimesections=nil, scale=nil, createat=nil, updateat=nil, dayoffset=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @TimeSections = timesections
          @DevTimeSections = devtimesections
          @Scale = scale
          @CreateAt = createat
          @UpdateAt = updateat
          @DayOffset = dayoffset
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          unless params['TimeSections'].nil?
            @TimeSections = []
            params['TimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @TimeSections << recordtemplatetimesections_tmp
            end
          end
          unless params['DevTimeSections'].nil?
            @DevTimeSections = []
            params['DevTimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @DevTimeSections << recordtemplatetimesections_tmp
            end
          end
          @Scale = params['Scale']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
          @DayOffset = params['DayOffset']
        end
      end

      # AddRecordBackupTemplate请求参数结构体
      class AddRecordBackupTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: <p>模板名称（仅支持中文、英文、数字、_、-，长度不超过32个字符，模板名称全局唯一，不能为空，不能重复）</p>
        # @type TemplateName: String
        # @param TimeSections: <p>上云时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type TimeSections: Array
        # @param DevTimeSections: <p>录像时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type DevTimeSections: Array
        # @param Scale: <p>上云倍速（支持1，2，4倍速）</p>
        # @type Scale: Integer
        # @param DayOffset: <p>周期偏移量，默认1，表示拉取昨天的设备录像，0表示拉取今天的设备录像，3表示拉取前天的设备录像</p><p>取值范围：[0, 90]</p><p>默认值：1</p>
        # @type DayOffset: Integer

        attr_accessor :TemplateName, :TimeSections, :DevTimeSections, :Scale, :DayOffset

        def initialize(templatename=nil, timesections=nil, devtimesections=nil, scale=nil, dayoffset=nil)
          @TemplateName = templatename
          @TimeSections = timesections
          @DevTimeSections = devtimesections
          @Scale = scale
          @DayOffset = dayoffset
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          unless params['TimeSections'].nil?
            @TimeSections = []
            params['TimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @TimeSections << recordtemplatetimesections_tmp
            end
          end
          unless params['DevTimeSections'].nil?
            @DevTimeSections = []
            params['DevTimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @DevTimeSections << recordtemplatetimesections_tmp
            end
          end
          @Scale = params['Scale']
          @DayOffset = params['DayOffset']
        end
      end

      # AddRecordBackupTemplate返回参数结构体
      class AddRecordBackupTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回数据</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.AddRecordBackupTemplateData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AddRecordBackupTemplateData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # AddRecordPlan请求参数结构体
      class AddRecordPlanRequest < TencentCloud::Common::AbstractModel
        # @param PlanName: 实时上云计划名称，仅支持中文、英文、数字、_、-，长度不超过32个字符，计划名称全局唯一，不能为空，不能重复
        # @type PlanName: String
        # @param TemplateId: 实时上云模板ID
        # @type TemplateId: String
        # @param LifeCycle: 生命周期
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param Describe: 上云计划描述，仅支持中文、英文、数字、_、-，长度不超过128个字符
        # @type Describe: String
        # @param StreamType: 码流类型，default:不指定码流类型，以设备默认推送类型为主， main:主码流，sub:子码流，其他根据设备能力集自定义，不填按默认类型处理，长度不能超过32个字节
        # @type StreamType: String
        # @param Channels: 添加录像的设备的通道信息，一次添加通道总数不超过5000个，包括组织目录下的通道数量
        # @type Channels: Array
        # @param OrganizationId: 添加组织目录下所有设备通道，Json数组，可以为空，通道总数量不超过5000个（包括Channel字段的数量）
        # @type OrganizationId: Array
        # @param RepairMode: 录像补录模式（0:不启用，1:启用），无该字段，默认不启用
        # @type RepairMode: Integer

        attr_accessor :PlanName, :TemplateId, :LifeCycle, :Describe, :StreamType, :Channels, :OrganizationId, :RepairMode

        def initialize(planname=nil, templateid=nil, lifecycle=nil, describe=nil, streamtype=nil, channels=nil, organizationid=nil, repairmode=nil)
          @PlanName = planname
          @TemplateId = templateid
          @LifeCycle = lifecycle
          @Describe = describe
          @StreamType = streamtype
          @Channels = channels
          @OrganizationId = organizationid
          @RepairMode = repairmode
        end

        def deserialize(params)
          @PlanName = params['PlanName']
          @TemplateId = params['TemplateId']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          @Describe = params['Describe']
          @StreamType = params['StreamType']
          unless params['Channels'].nil?
            @Channels = []
            params['Channels'].each do |i|
              channelinfo_tmp = ChannelInfo.new
              channelinfo_tmp.deserialize(i)
              @Channels << channelinfo_tmp
            end
          end
          @OrganizationId = params['OrganizationId']
          @RepairMode = params['RepairMode']
        end
      end

      # AddRecordPlan返回参数结构体
      class AddRecordPlanResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.RecordPlanOptData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RecordPlanOptData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询取回任务详情返回数据
      class AddRecordRetrieveTaskData < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param TaskName: 任务名称
        # @type TaskName: String
        # @param StartTime: 取回录像的开始时间
        # @type StartTime: Integer
        # @param EndTime: 取回录像的结束时间
        # @type EndTime: Integer
        # @param Mode: 取回模式，1:极速模式，其他暂不支持
        # @type Mode: Integer
        # @param Expiration: 副本有效期
        # @type Expiration: Integer
        # @param Status: 任务状态，0:已取回，1:取回中，2:待取回
        # @type Status: Integer
        # @param Capacity: 取回容量，单位MB
        # @type Capacity: Float
        # @param Describe: 任务描述
        # @type Describe: String

        attr_accessor :TaskId, :TaskName, :StartTime, :EndTime, :Mode, :Expiration, :Status, :Capacity, :Describe

        def initialize(taskid=nil, taskname=nil, starttime=nil, endtime=nil, mode=nil, expiration=nil, status=nil, capacity=nil, describe=nil)
          @TaskId = taskid
          @TaskName = taskname
          @StartTime = starttime
          @EndTime = endtime
          @Mode = mode
          @Expiration = expiration
          @Status = status
          @Capacity = capacity
          @Describe = describe
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Mode = params['Mode']
          @Expiration = params['Expiration']
          @Status = params['Status']
          @Capacity = params['Capacity']
          @Describe = params['Describe']
        end
      end

      # AddRecordRetrieveTask请求参数结构体
      class AddRecordRetrieveTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskName: 任务名称，仅支持中文、英文、数字、_、-，长度不超过32个字符，名称全局唯一，不能为空，不能重复
        # @type TaskName: String
        # @param StartTime: 取回录像的开始时间，UTC秒数，例如：1662114146，开始和结束时间段最长为一天，且不能跨天
        # @type StartTime: Integer
        # @param EndTime: 取回录像的结束时间，UTC秒数，例如：1662114146，开始和结束时间段最长为一天，且不能跨天
        # @type EndTime: Integer
        # @param Mode: 取回模式， 1:极速模式，其他暂不支持
        # @type Mode: Integer
        # @param Expiration: 取回录像副本有效期，最小为1天，最大为365天
        # @type Expiration: Integer
        # @param Channels: 设备通道，一个任务最多32个设备通道
        # @type Channels: Array
        # @param Describe: 取回任务描述
        # @type Describe: String

        attr_accessor :TaskName, :StartTime, :EndTime, :Mode, :Expiration, :Channels, :Describe

        def initialize(taskname=nil, starttime=nil, endtime=nil, mode=nil, expiration=nil, channels=nil, describe=nil)
          @TaskName = taskname
          @StartTime = starttime
          @EndTime = endtime
          @Mode = mode
          @Expiration = expiration
          @Channels = channels
          @Describe = describe
        end

        def deserialize(params)
          @TaskName = params['TaskName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Mode = params['Mode']
          @Expiration = params['Expiration']
          unless params['Channels'].nil?
            @Channels = []
            params['Channels'].each do |i|
              channelinfo_tmp = ChannelInfo.new
              channelinfo_tmp.deserialize(i)
              @Channels << channelinfo_tmp
            end
          end
          @Describe = params['Describe']
        end
      end

      # AddRecordRetrieveTask返回参数结构体
      class AddRecordRetrieveTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.AddRecordRetrieveTaskData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AddRecordRetrieveTaskData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # AddRecordTemplate请求参数结构体
      class AddRecordTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateName: 模板名称， 仅支持中文、英文、数字、_、-，长度不超过32个字符，模板名称全局唯一，不能为空，不能重复
        # @type TemplateName: String
        # @param TimeSections: 上云时间段，按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟
        # @type TimeSections: Array

        attr_accessor :TemplateName, :TimeSections

        def initialize(templatename=nil, timesections=nil)
          @TemplateName = templatename
          @TimeSections = timesections
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          unless params['TimeSections'].nil?
            @TimeSections = []
            params['TimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @TimeSections << recordtemplatetimesections_tmp
            end
          end
        end
      end

      # AddRecordTemplate返回参数结构体
      class AddRecordTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.RecordTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RecordTemplateInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 设置推拉流鉴权返回数据结构
      class AddStreamAuthData < TencentCloud::Common::AbstractModel
        # @param Id: <p>鉴权配置ID（uuid）</p>
        # @type Id: String
        # @param PullState: <p>是否开播放鉴权（1:开启,0:关闭）</p>
        # @type PullState: Integer
        # @param PullSecret: <p>播放密钥（仅支持字母数字，长度0-10位）</p>
        # @type PullSecret: String
        # @param PullExpired: <p>播放过期时间（单位：分钟）</p>
        # @type PullExpired: Integer
        # @param PushState: <p>是否开启推流鉴权（1:开启,0:关闭）</p>
        # @type PushState: Integer
        # @param PushSecret: <p>推流密钥（仅支持字母数字，长度0-10位）</p>
        # @type PushSecret: String
        # @param PushExpired: <p>推流过期时间（单位：分钟）</p>
        # @type PushExpired: Integer
        # @param AppId: <p>用户ID</p>
        # @type AppId: Integer
        # @param ExcludePushDomainIds: <p>不生效推流鉴权的域名 ID 列表</p>
        # @type ExcludePushDomainIds: Array

        attr_accessor :Id, :PullState, :PullSecret, :PullExpired, :PushState, :PushSecret, :PushExpired, :AppId, :ExcludePushDomainIds

        def initialize(id=nil, pullstate=nil, pullsecret=nil, pullexpired=nil, pushstate=nil, pushsecret=nil, pushexpired=nil, appid=nil, excludepushdomainids=nil)
          @Id = id
          @PullState = pullstate
          @PullSecret = pullsecret
          @PullExpired = pullexpired
          @PushState = pushstate
          @PushSecret = pushsecret
          @PushExpired = pushexpired
          @AppId = appid
          @ExcludePushDomainIds = excludepushdomainids
        end

        def deserialize(params)
          @Id = params['Id']
          @PullState = params['PullState']
          @PullSecret = params['PullSecret']
          @PullExpired = params['PullExpired']
          @PushState = params['PushState']
          @PushSecret = params['PushSecret']
          @PushExpired = params['PushExpired']
          @AppId = params['AppId']
          @ExcludePushDomainIds = params['ExcludePushDomainIds']
        end
      end

      # AddStreamAuth请求参数结构体
      class AddStreamAuthRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>鉴权配置ID（uuid）</p>
        # @type Id: String
        # @param PullState: <p>是否开播放鉴权（1:开启,0:关闭）</p>
        # @type PullState: Integer
        # @param PullSecret: <p>播放密钥（仅支持字母数字，长度0-10位）</p>
        # @type PullSecret: String
        # @param PullExpired: <p>播放过期时间（单位：分钟）</p>
        # @type PullExpired: Integer
        # @param PushState: <p>是否开启推流鉴权（1:开启,0:关闭）</p>
        # @type PushState: Integer
        # @param PushSecret: <p>推流密钥（仅支持字母数字，长度0-10位）</p>
        # @type PushSecret: String
        # @param PushExpired: <p>推流过期时间（单位：分钟）</p>
        # @type PushExpired: Integer
        # @param ExcludePushDomainIds: <p>不生效推流鉴权的域名 ID 列表</p>
        # @type ExcludePushDomainIds: Array

        attr_accessor :Id, :PullState, :PullSecret, :PullExpired, :PushState, :PushSecret, :PushExpired, :ExcludePushDomainIds

        def initialize(id=nil, pullstate=nil, pullsecret=nil, pullexpired=nil, pushstate=nil, pushsecret=nil, pushexpired=nil, excludepushdomainids=nil)
          @Id = id
          @PullState = pullstate
          @PullSecret = pullsecret
          @PullExpired = pullexpired
          @PushState = pushstate
          @PushSecret = pushsecret
          @PushExpired = pushexpired
          @ExcludePushDomainIds = excludepushdomainids
        end

        def deserialize(params)
          @Id = params['Id']
          @PullState = params['PullState']
          @PullSecret = params['PullSecret']
          @PullExpired = params['PullExpired']
          @PushState = params['PushState']
          @PushSecret = params['PushSecret']
          @PushExpired = params['PushExpired']
          @ExcludePushDomainIds = params['ExcludePushDomainIds']
        end
      end

      # AddStreamAuth返回参数结构体
      class AddStreamAuthResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>设置推拉流鉴权返回数据</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.AddStreamAuthData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AddStreamAuthData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # AddUserDevice请求参数结构体
      class AddUserDeviceRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>设备名称，仅支持中文、英文、数字、空格、中英文括号、_、-, 长度不超过128位；（设备名称无需全局唯一，可以重复）</p>
        # @type Name: String
        # @param AccessProtocol: <p>设备接入协议（1:RTMP,2:GB,6:ISUP）</p><p>枚举值：</p><ul><li>1： RTMP</li><li>2： GB</li><li>6： ISUP</li></ul><p>默认值：2</p>
        # @type AccessProtocol: Integer
        # @param Type: <p>设备类型，1:IPC,2:NVR；（若设备接入协议选择RTMP，则设备类型只能选择IPC）</p><p>枚举值：</p><ul><li>1： IPC</li><li>2： NVR</li></ul>
        # @type Type: Integer
        # @param OrganizationId: <p>设备所属组织ID，从查询组织接口DescribeOrganization中获取</p>
        # @type OrganizationId: String
        # @param ClusterId: <p>设备接入服务节点ID（从查询设备可用服务节点接口DescribeRegionDomain中获取的Value字段）</p>
        # @type ClusterId: String
        # @param TransportProtocol: <p>设备流传输协议，1:UDP,2:TCP；(国标设备有效，不填写则默认UDP协议)</p>
        # @type TransportProtocol: Integer
        # @param Password: <p>设备密码（国标设备必填，长度为1-64个字符）</p>
        # @type Password: String
        # @param Description: <p>设备描述，长度不超过128个字符</p>
        # @type Description: String
        # @param GatewayId: <p>设备接入网关ID（已不再使用，保留用于兼容，可忽略）</p>
        # @type GatewayId: String
        # @param ProtocolType: <p>网关接入协议类型（已不再使用，保留用于兼容，可忽略）</p>
        # @type ProtocolType: Integer
        # @param Ip: <p>设备接入IP（已不再使用，保留用于兼容，可忽略）</p>
        # @type Ip: String
        # @param Port: <p>设备端口（已不再使用，保留用于兼容，可忽略）</p><p>取值范围：[1, 65535]</p><p>单位： 端口</p>
        # @type Port: Integer
        # @param Username: <p>设备用户名（已不再使用，保留用于兼容，可忽略）</p>
        # @type Username: String
        # @param SNCode: <p>设备 SN（已不再使用，保留用于兼容，可忽略）</p>
        # @type SNCode: String
        # @param AppName: <p>RTMP推流地址自定义AppName（仅RTMP需要，支持英文、数字、_、-、.、长度不超过64位）</p>
        # @type AppName: String
        # @param StreamName: <p>RTMP推流地址自定义StreamName（仅RTMP需要，支持英文、数字、_、-、.、长度不超过64位）</p>
        # @type StreamName: String

        attr_accessor :Name, :AccessProtocol, :Type, :OrganizationId, :ClusterId, :TransportProtocol, :Password, :Description, :GatewayId, :ProtocolType, :Ip, :Port, :Username, :SNCode, :AppName, :StreamName

        def initialize(name=nil, accessprotocol=nil, type=nil, organizationid=nil, clusterid=nil, transportprotocol=nil, password=nil, description=nil, gatewayid=nil, protocoltype=nil, ip=nil, port=nil, username=nil, sncode=nil, appname=nil, streamname=nil)
          @Name = name
          @AccessProtocol = accessprotocol
          @Type = type
          @OrganizationId = organizationid
          @ClusterId = clusterid
          @TransportProtocol = transportprotocol
          @Password = password
          @Description = description
          @GatewayId = gatewayid
          @ProtocolType = protocoltype
          @Ip = ip
          @Port = port
          @Username = username
          @SNCode = sncode
          @AppName = appname
          @StreamName = streamname
        end

        def deserialize(params)
          @Name = params['Name']
          @AccessProtocol = params['AccessProtocol']
          @Type = params['Type']
          @OrganizationId = params['OrganizationId']
          @ClusterId = params['ClusterId']
          @TransportProtocol = params['TransportProtocol']
          @Password = params['Password']
          @Description = params['Description']
          @GatewayId = params['GatewayId']
          @ProtocolType = params['ProtocolType']
          @Ip = params['Ip']
          @Port = params['Port']
          @Username = params['Username']
          @SNCode = params['SNCode']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
        end
      end

      # AddUserDevice返回参数结构体
      class AddUserDeviceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>增加设备返回数据</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.AddDeviceData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AddDeviceData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # BatchAddVideoSnapshotConfigChannel请求参数结构体
      class BatchAddVideoSnapshotConfigChannelRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: <p>截图配置Id</p>
        # @type ConfigId: String
        # @param Channels: <p>通道Id列表</p>
        # @type Channels: Array

        attr_accessor :ConfigId, :Channels

        def initialize(configid=nil, channels=nil)
          @ConfigId = configid
          @Channels = channels
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @Channels = params['Channels']
        end
      end

      # BatchAddVideoSnapshotConfigChannel返回参数结构体
      class BatchAddVideoSnapshotConfigChannelResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # BatchAssignVLPlanChannels请求参数结构体
      class BatchAssignVLPlanChannelsRequest < TencentCloud::Common::AbstractModel
        # @param VLPlanId: <p>计划 ID</p>
        # @type VLPlanId: String
        # @param Cmd: <p>操作命令：1=关联，2=解绑</p>
        # @type Cmd: Integer
        # @param ChannelIds: <p>通道 ID 列表，最多 500 个；与 OrganizationIds 至少传一个（Cmd=1 时）</p>
        # @type ChannelIds: Array
        # @param OrganizationIds: <p>组织 ID 列表（仅 Cmd=1 时有效，Cmd=2 时不允许传入）；展开该组织下所有通道参与关联，与 ChannelIds 取并集去重</p>
        # @type OrganizationIds: Array

        attr_accessor :VLPlanId, :Cmd, :ChannelIds, :OrganizationIds

        def initialize(vlplanid=nil, cmd=nil, channelids=nil, organizationids=nil)
          @VLPlanId = vlplanid
          @Cmd = cmd
          @ChannelIds = channelids
          @OrganizationIds = organizationids
        end

        def deserialize(params)
          @VLPlanId = params['VLPlanId']
          @Cmd = params['Cmd']
          @ChannelIds = params['ChannelIds']
          @OrganizationIds = params['OrganizationIds']
        end
      end

      # BatchAssignVLPlanChannels返回参数结构体
      class BatchAssignVLPlanChannelsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # BatchDeleteVideoDownloadTask请求参数结构体
      class BatchDeleteVideoDownloadTaskRequest < TencentCloud::Common::AbstractModel
        # @param DownloadTaskIds: 本地录像下载任务 ID 列表
        # @type DownloadTaskIds: Array

        attr_accessor :DownloadTaskIds

        def initialize(downloadtaskids=nil)
          @DownloadTaskIds = downloadtaskids
        end

        def deserialize(params)
          @DownloadTaskIds = params['DownloadTaskIds']
        end
      end

      # BatchDeleteVideoDownloadTask返回参数结构体
      class BatchDeleteVideoDownloadTaskResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # BatchGetVLPlanSourceFileURL请求参数结构体
      class BatchGetVLPlanSourceFileURLRequest < TencentCloud::Common::AbstractModel
        # @param VLPlanResultIds: <p>分析结果 ID 列表，最多 200 个</p>
        # @type VLPlanResultIds: Array
        # @param Expire: <p>URL 有效期（秒），范围 [60, 86400]，默认 600</p>
        # @type Expire: Integer

        attr_accessor :VLPlanResultIds, :Expire

        def initialize(vlplanresultids=nil, expire=nil)
          @VLPlanResultIds = vlplanresultids
          @Expire = expire
        end

        def deserialize(params)
          @VLPlanResultIds = params['VLPlanResultIds']
          @Expire = params['Expire']
        end
      end

      # BatchGetVLPlanSourceFileURL返回参数结构体
      class BatchGetVLPlanSourceFileURLResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>URL 列表</p>
        # @type Data: Array
        # @param TotalCount: <p>总数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :TotalCount, :RequestId

        def initialize(data=nil, totalcount=nil, requestid=nil)
          @Data = data
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              vlplanresultsnapshotimageurlinfo_tmp = VLPlanResultSnapshotImageUrlInfo.new
              vlplanresultsnapshotimageurlinfo_tmp.deserialize(i)
              @Data << vlplanresultsnapshotimageurlinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 批量获取截图图片URL列表信息
      class BatchGetVideoSnapshotImageUrlData < TencentCloud::Common::AbstractModel
        # @param Images: <p>图片Url信息</p>
        # @type Images: Array
        # @param ImageUrlExpires: <p>图片Url有效期</p><p>单位：秒</p><p>默认值：600</p>
        # @type ImageUrlExpires: Integer

        attr_accessor :Images, :ImageUrlExpires

        def initialize(images=nil, imageurlexpires=nil)
          @Images = images
          @ImageUrlExpires = imageurlexpires
        end

        def deserialize(params)
          unless params['Images'].nil?
            @Images = []
            params['Images'].each do |i|
              imageurlinfo_tmp = ImageUrlInfo.new
              imageurlinfo_tmp.deserialize(i)
              @Images << imageurlinfo_tmp
            end
          end
          @ImageUrlExpires = params['ImageUrlExpires']
        end
      end

      # BatchGetVideoSnapshotImageUrl请求参数结构体
      class BatchGetVideoSnapshotImageUrlRequest < TencentCloud::Common::AbstractModel
        # @param ImageIds: <p>图片Id</p>
        # @type ImageIds: Array
        # @param ImageUrlExpires: <p>图片URL有效期，单位：秒</p><p>取值范围：[60, 86400]</p><p>默认值：600</p>
        # @type ImageUrlExpires: Integer

        attr_accessor :ImageIds, :ImageUrlExpires

        def initialize(imageids=nil, imageurlexpires=nil)
          @ImageIds = imageids
          @ImageUrlExpires = imageurlexpires
        end

        def deserialize(params)
          @ImageIds = params['ImageIds']
          @ImageUrlExpires = params['ImageUrlExpires']
        end
      end

      # BatchGetVideoSnapshotImageUrl返回参数结构体
      class BatchGetVideoSnapshotImageUrlResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>截图图片URL结果列表</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.BatchGetVideoSnapshotImageUrlData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = BatchGetVideoSnapshotImageUrlData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 批量操作设备返回结果
      class BatchOperateDeviceData < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务 ID（用于在查询任务的子任务列表接口ListSubTasks中查询任务进度）
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # BatchOperateDevice请求参数结构体
      class BatchOperateDeviceRequest < TencentCloud::Common::AbstractModel
        # @param DeviceIds: <p>设备 ID 数组（从获取设备列表接口ListDevices中获取）</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/1344/95871">ListDevices</a></p>
        # @type DeviceIds: Array
        # @param Cmd: <p>操作命令</p><p>枚举值：</p><ul><li>enable： 启用</li><li>disable： 禁用</li><li>delete： 删除</li><li>sync： 同步设备通道</li></ul>
        # @type Cmd: String

        attr_accessor :DeviceIds, :Cmd

        def initialize(deviceids=nil, cmd=nil)
          @DeviceIds = deviceids
          @Cmd = cmd
        end

        def deserialize(params)
          @DeviceIds = params['DeviceIds']
          @Cmd = params['Cmd']
        end
      end

      # BatchOperateDevice返回参数结构体
      class BatchOperateDeviceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.BatchOperateDeviceData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = BatchOperateDeviceData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 视频通道码率返回结果
      class BitRateInfo < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道Id
        # @type ChannelId: String
        # @param Bitrate: 码率,单位:kbps
        # @type Bitrate: Float

        attr_accessor :ChannelId, :Bitrate

        def initialize(channelid=nil, bitrate=nil)
          @ChannelId = channelid
          @Bitrate = bitrate
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Bitrate = params['Bitrate']
        end
      end

      # CallISAPI请求参数结构体
      class CallISAPIRequest < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备ID
        # @type DeviceId: String
        # @param Url: url 资源
        # @type Url: String
        # @param InputData: 输入参数
        # @type InputData: String

        attr_accessor :DeviceId, :Url, :InputData

        def initialize(deviceid=nil, url=nil, inputdata=nil)
          @DeviceId = deviceid
          @Url = url
          @InputData = inputdata
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Url = params['Url']
          @InputData = params['InputData']
        end
      end

      # CallISAPI返回参数结构体
      class CallISAPIResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ISAPIOutputData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ISAPIOutputData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 截图结果的回调地址配置
      class CallbackURL < TencentCloud::Common::AbstractModel
        # @param Url: <p>图片回调地址</p>
        # @type Url: String
        # @param Token: <p>Token</p>
        # @type Token: String
        # @param Enable: <p>是否开启</p>
        # @type Enable: Boolean

        attr_accessor :Url, :Token, :Enable

        def initialize(url=nil, token=nil, enable=nil)
          @Url = url
          @Token = token
          @Enable = enable
        end

        def deserialize(params)
          @Url = params['Url']
          @Token = params['Token']
          @Enable = params['Enable']
        end
      end

      # 通道属性信息
      class ChannelAttrInfo < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备通道所属的设备ID
        # @type DeviceId: String
        # @param DeviceName: 设备通道所属的设备名称
        # @type DeviceName: String
        # @param ChannelId: 设备通道ID
        # @type ChannelId: String
        # @param ChannelName: 设备通道名称
        # @type ChannelName: String

        attr_accessor :DeviceId, :DeviceName, :ChannelId, :ChannelName

        def initialize(deviceid=nil, devicename=nil, channelid=nil, channelname=nil)
          @DeviceId = deviceid
          @DeviceName = devicename
          @ChannelId = channelid
          @ChannelName = channelname
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
        end
      end

      # 通道及通道所属设备信息
      class ChannelInfo < TencentCloud::Common::AbstractModel
        # @param DeviceId: 通道所属的设备ID
        # @type DeviceId: String
        # @param ChannelId: 设备通道ID，一个设备通道只允许被一个上云计划添加
        # @type ChannelId: String

        attr_accessor :DeviceId, :ChannelId

        def initialize(deviceid=nil, channelid=nil)
          @DeviceId = deviceid
          @ChannelId = channelid
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @ChannelId = params['ChannelId']
        end
      end

      # ControlCloudRecord请求参数结构体
      class ControlCloudRecordRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道 ID。</p>
        # @type ChannelId: String
        # @param Session: <p>录像会话 ID，取自 Flv 回放地址中的 session 查询参数。</p><p>参数格式：https://domain/playback/{ChannelId}/record.flv?starttime=1727164597&amp;endtime=1727164770&amp;session={SessionId}&amp;token=<strong>****</strong></p>
        # @type Session: String
        # @param ControlAction: <p>录像控制操作。取值：play（播放）、pause（暂停）、stop（关闭）。</p>
        # @type ControlAction: String
        # @param Position: <p>跳转位置，单位为秒，表示相对录像开始时间的偏移量。取值范围：≥ 0；0 表示从录像开始时间播放。仅当 ControlAction 为 play 时生效，且不可与 Scale 同时传入。</p>
        # @type Position: Integer
        # @param Scale: <p>播放倍速。可选值：0.25、0.5、1、2、4、8。仅当 ControlAction 为 play 时生效，且不可与 Position 同时传入。</p>
        # @type Scale: Float

        attr_accessor :ChannelId, :Session, :ControlAction, :Position, :Scale

        def initialize(channelid=nil, session=nil, controlaction=nil, position=nil, scale=nil)
          @ChannelId = channelid
          @Session = session
          @ControlAction = controlaction
          @Position = position
          @Scale = scale
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Session = params['Session']
          @ControlAction = params['ControlAction']
          @Position = params['Position']
          @Scale = params['Scale']
        end
      end

      # ControlCloudRecord返回参数结构体
      class ControlCloudRecordResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ControlDevicePTZ请求参数结构体
      class ControlDevicePTZRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道 ID（从通道查询接口DescribeDeviceChannel中获取）
        # @type ChannelId: String
        # @param Type: 命令类型（上:up,下:down,左:left,右:right
        # 上左:leftup,上右:rightup,下左:leftdown,下右:rightdown
        # 放大:zoomin,缩小:zoomout
        # 聚焦远:focusfar,聚焦近:focusnear
        # 光圈放大:irisin,光圈缩小:irisout）
        # @type Type: String
        # @param Speed: 命令描述（速度值范围1-8）
        # @type Speed: Integer

        attr_accessor :ChannelId, :Type, :Speed

        def initialize(channelid=nil, type=nil, speed=nil)
          @ChannelId = channelid
          @Type = type
          @Speed = speed
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Type = params['Type']
          @Speed = params['Speed']
        end
      end

      # ControlDevicePTZ返回参数结构体
      class ControlDevicePTZResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ControlDevicePreset请求参数结构体
      class ControlDevicePresetRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道 ID（从通道查询接口DescribeDeviceChannel中获取）
        # @type ChannelId: String
        # @param Cmd: 命令（goto:预置位调用；
        # set:预置位设置；
        # del:预置位删除）
        # @type Cmd: String
        # @param Index: 预置位索引（只支持1-10的索引位置，超出报错）
        # @type Index: Integer

        attr_accessor :ChannelId, :Cmd, :Index

        def initialize(channelid=nil, cmd=nil, index=nil)
          @ChannelId = channelid
          @Cmd = cmd
          @Index = index
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Cmd = params['Cmd']
          @Index = params['Index']
        end
      end

      # ControlDevicePreset返回参数结构体
      class ControlDevicePresetResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ControlDeviceSnapshot请求参数结构体
      class ControlDeviceSnapshotRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道ID
        # @type ChannelId: String
        # @param SnapNum: 连拍张数，可选值范围1～10
        # @type SnapNum: Integer
        # @param Interval: 抓拍间隔时间，可选值范围1～1800
        # @type Interval: Integer
        # @param Expire: 图片存储时间，默认 7 天，仅支持（7, 15, 30, 60, 90, 180, 365）天
        # @type Expire: Integer

        attr_accessor :ChannelId, :SnapNum, :Interval, :Expire

        def initialize(channelid=nil, snapnum=nil, interval=nil, expire=nil)
          @ChannelId = channelid
          @SnapNum = snapnum
          @Interval = interval
          @Expire = expire
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @SnapNum = params['SnapNum']
          @Interval = params['Interval']
          @Expire = params['Expire']
        end
      end

      # ControlDeviceSnapshot返回参数结构体
      class ControlDeviceSnapshotResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 获取开流地址返回数据
      class ControlDeviceStreamData < TencentCloud::Common::AbstractModel
        # @param Flv: <p>flv 流地址</p>
        # @type Flv: String
        # @param Hls: <p>hls 流地址</p>
        # @type Hls: String
        # @param Rtmp: <p>rtmp 流地址</p>
        # @type Rtmp: String
        # @param FMp4: <p>fmp4地址</p>
        # @type FMp4: String

        attr_accessor :Flv, :Hls, :Rtmp, :FMp4

        def initialize(flv=nil, hls=nil, rtmp=nil, fmp4=nil)
          @Flv = flv
          @Hls = hls
          @Rtmp = rtmp
          @FMp4 = fmp4
        end

        def deserialize(params)
          @Flv = params['Flv']
          @Hls = params['Hls']
          @Rtmp = params['Rtmp']
          @FMp4 = params['FMp4']
        end
      end

      # ControlDeviceStream请求参数结构体
      class ControlDeviceStreamRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道 ID（从通道查询接口DescribeDeviceChannel中获取）</p>
        # @type ChannelId: String
        # @param StreamType: <p>流类型（1:主码流；<br>2:子码流（不可以和 Resolution 同时下发））</p>
        # @type StreamType: String
        # @param Resolution: <p>分辨率（1:QCIF；<br>2:CIF；<br>3:4CIF；<br>4:D1；<br>5:720P；<br>6:1080P/I；<br>自定义的19201080等等（需设备支持）（不可以和 StreamType 同时下发））</p>
        # @type Resolution: String
        # @param IsInternal: <p>是否内网</p>
        # @type IsInternal: Boolean

        attr_accessor :ChannelId, :StreamType, :Resolution, :IsInternal

        def initialize(channelid=nil, streamtype=nil, resolution=nil, isinternal=nil)
          @ChannelId = channelid
          @StreamType = streamtype
          @Resolution = resolution
          @IsInternal = isinternal
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @StreamType = params['StreamType']
          @Resolution = params['Resolution']
          @IsInternal = params['IsInternal']
        end
      end

      # ControlDeviceStream返回参数结构体
      class ControlDeviceStreamResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回数据</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ControlDeviceStreamData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ControlDeviceStreamData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ControlRecord请求参数结构体
      class ControlRecordRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道ID（录像播放地址格式 https://${domain}/live/${ChannelId}@${Session}）
        # @type ChannelId: String
        # @param Session: 录像会话 ID （ 录像播放地址格式 https://${domain}/live/${ChannelId}@${Session}）
        # @type Session: String
        # @param ControlAction: 录像操作类型 （play:播放；pause:暂停 ；stop:关闭）
        # @type ControlAction: String
        # @param Position: 跳转进度 （ 参数应大于等于0，跳转到录像开始时间的相对时间（单位秒），例如0就是跳转到录像开始的时间,不可以和 Scale 参数同时出现）
        # @type Position: Integer
        # @param Scale: 速度 （ 范围（0.25,0.5,1,2,4,8），不可以和 Pos 参数同时出现）
        # @type Scale: Float

        attr_accessor :ChannelId, :Session, :ControlAction, :Position, :Scale

        def initialize(channelid=nil, session=nil, controlaction=nil, position=nil, scale=nil)
          @ChannelId = channelid
          @Session = session
          @ControlAction = controlaction
          @Position = position
          @Scale = scale
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Session = params['Session']
          @ControlAction = params['ControlAction']
          @Position = params['Position']
          @Scale = params['Scale']
        end
      end

      # ControlRecord返回参数结构体
      class ControlRecordResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # ControlRecordTimeline请求参数结构体
      class ControlRecordTimelineRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道 ID（从通道查询接口DescribeDeviceChannel中获取）
        # @type ChannelId: String
        # @param Start: 起始时间
        # @type Start: Integer
        # @param End: 结束时间
        # @type End: Integer

        attr_accessor :ChannelId, :Start, :End

        def initialize(channelid=nil, start=nil, _end=nil)
          @ChannelId = channelid
          @Start = start
          @End = _end
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Start = params['Start']
          @End = params['End']
        end
      end

      # ControlRecordTimeline返回参数结构体
      class ControlRecordTimelineResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              timeline_tmp = Timeline.new
              timeline_tmp.deserialize(i)
              @Data << timeline_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateVLPlan请求参数结构体
      class CreateVLPlanRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>计划名称，仅支持中文/英文/数字/_/-，最长 32 个字符</p>
        # @type Name: String
        # @param VLTemplateId: <p>关联的视觉理解模板 ID</p>
        # @type VLTemplateId: String
        # @param Describe: <p>计划描述，最长 256 个字符</p>
        # @type Describe: String
        # @param FileExpires: <p>截图文件存储天数，范围 [7, 1080]；图片模式必填，视频模式不传</p>
        # @type FileExpires: Integer
        # @param Callback: <p>回调通知配置</p>
        # @type Callback: :class:`Tencentcloud::Iss.v20230517.models.CallbackURL`

        attr_accessor :Name, :VLTemplateId, :Describe, :FileExpires, :Callback

        def initialize(name=nil, vltemplateid=nil, describe=nil, fileexpires=nil, callback=nil)
          @Name = name
          @VLTemplateId = vltemplateid
          @Describe = describe
          @FileExpires = fileexpires
          @Callback = callback
        end

        def deserialize(params)
          @Name = params['Name']
          @VLTemplateId = params['VLTemplateId']
          @Describe = params['Describe']
          @FileExpires = params['FileExpires']
          unless params['Callback'].nil?
            @Callback = CallbackURL.new
            @Callback.deserialize(params['Callback'])
          end
        end
      end

      # CreateVLPlan返回参数结构体
      class CreateVLPlanResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>视觉理解计划信息</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VLPlanInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VLPlanInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateVLTemplate请求参数结构体
      class CreateVLTemplateRequest < TencentCloud::Common::AbstractModel
        # @param AIModel: <p>AI 模型</p><p>枚举值：</p><ul><li>ivc-vl-1.0： 视图大模型</li></ul>
        # @type AIModel: String
        # @param Name: <p>模板名称，仅支持中文/英文/数字/_/-，最长 32 个字符</p>
        # @type Name: String
        # @param Prompt: <p>提示词，最大 2MB</p>
        # @type Prompt: String
        # @param AnalysisMode: <p>分析模式</p><p>枚举值：</p><ul><li>image： 图片模式</li><li>video： 视频模式</li></ul>
        # @type AnalysisMode: String
        # @param Times: <p>生效时段列表，最多 100 条</p>
        # @type Times: Array
        # @param Describe: <p>模板描述，最长 256 个字符</p>
        # @type Describe: String
        # @param ImageConfig: <p>图片场景配置（AnalysisMode=image 时必填）</p>
        # @type ImageConfig: :class:`Tencentcloud::Iss.v20230517.models.ImageSceneInfo`

        attr_accessor :AIModel, :Name, :Prompt, :AnalysisMode, :Times, :Describe, :ImageConfig

        def initialize(aimodel=nil, name=nil, prompt=nil, analysismode=nil, times=nil, describe=nil, imageconfig=nil)
          @AIModel = aimodel
          @Name = name
          @Prompt = prompt
          @AnalysisMode = analysismode
          @Times = times
          @Describe = describe
          @ImageConfig = imageconfig
        end

        def deserialize(params)
          @AIModel = params['AIModel']
          @Name = params['Name']
          @Prompt = params['Prompt']
          @AnalysisMode = params['AnalysisMode']
          unless params['Times'].nil?
            @Times = []
            params['Times'].each do |i|
              effectivetime_tmp = EffectiveTime.new
              effectivetime_tmp.deserialize(i)
              @Times << effectivetime_tmp
            end
          end
          @Describe = params['Describe']
          unless params['ImageConfig'].nil?
            @ImageConfig = ImageSceneInfo.new
            @ImageConfig.deserialize(params['ImageConfig'])
          end
        end
      end

      # CreateVLTemplate返回参数结构体
      class CreateVLTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>视觉理解模板信息</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VLTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VLTemplateInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateVideoDownloadTask请求参数结构体
      class CreateVideoDownloadTaskRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道ID
        # @type ChannelId: String
        # @param BeginTime: 开始时间
        # @type BeginTime: Integer
        # @param EndTime: 结束时间
        # @type EndTime: Integer
        # @param Scale: 默认1倍速，支持（1,2,4,8）倍速
        # @type Scale: Integer
        # @param Expire: 转码后的mp4文件过期时间（支持7,15,30,60,90,180,365）
        # @type Expire: Integer
        # @param FileType: 下载文件格式，当前仅支持（1：mp4）
        # @type FileType: Integer
        # @param CompletionPolicy: 完成策略（0：拉流失败但是录像不完整则认为任务失败，不生成 MP4；1：拉流失败但是录像不完整则认为任务成功，生成 mp4）
        # @type CompletionPolicy: Integer

        attr_accessor :ChannelId, :BeginTime, :EndTime, :Scale, :Expire, :FileType, :CompletionPolicy

        def initialize(channelid=nil, begintime=nil, endtime=nil, scale=nil, expire=nil, filetype=nil, completionpolicy=nil)
          @ChannelId = channelid
          @BeginTime = begintime
          @EndTime = endtime
          @Scale = scale
          @Expire = expire
          @FileType = filetype
          @CompletionPolicy = completionpolicy
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @Scale = params['Scale']
          @Expire = params['Expire']
          @FileType = params['FileType']
          @CompletionPolicy = params['CompletionPolicy']
        end
      end

      # CreateVideoDownloadTask返回参数结构体
      class CreateVideoDownloadTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: 下载任务返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VideoDownloadTaskData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VideoDownloadTaskData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateVideoSnapshotConfig请求参数结构体
      class CreateVideoSnapshotConfigRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>截图配置名称</p><p>入参限制：中文、英文、数字、“-”、“_” 长度不超过128个字符</p>
        # @type Name: String
        # @param TemplateId: <p>截图模板Id</p>
        # @type TemplateId: String
        # @param FileExpires: <p>图片文件的热存储天数</p><p>枚举值：</p><ul><li>7： 7天</li><li>15： 15天</li><li>30： 30天</li><li>60： 60天</li><li>90： 90天</li><li>180： 180天</li><li>270： 270天</li><li>360： 360天</li><li>540： 540天</li><li>720： 720天</li><li>900： 900天</li><li>1080： 1080天</li></ul>
        # @type FileExpires: Integer
        # @param Callback: <p>截图结果回调地址</p>
        # @type Callback: :class:`Tencentcloud::Iss.v20230517.models.CallbackURL`

        attr_accessor :Name, :TemplateId, :FileExpires, :Callback

        def initialize(name=nil, templateid=nil, fileexpires=nil, callback=nil)
          @Name = name
          @TemplateId = templateid
          @FileExpires = fileexpires
          @Callback = callback
        end

        def deserialize(params)
          @Name = params['Name']
          @TemplateId = params['TemplateId']
          @FileExpires = params['FileExpires']
          unless params['Callback'].nil?
            @Callback = CallbackURL.new
            @Callback.deserialize(params['Callback'])
          end
        end
      end

      # CreateVideoSnapshotConfig返回参数结构体
      class CreateVideoSnapshotConfigResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>截图配置信息</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VideoSnapshotConfigInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VideoSnapshotConfigInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateVideoSnapshotTemplate请求参数结构体
      class CreateVideoSnapshotTemplateRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>模板名称： 中文、英文、数字、“-”、“_” 长度不超过128个字符</p>
        # @type Name: String
        # @param Type: <p>截图类型： 1-实时截帧 2-低频截帧<br>注意：实时截帧在生效时段期间一直拉取实时流， 低频截帧在生效时段期间按需拉取实时流，每次拉流的最短持续时间不低于1分钟</p><p>枚举值：</p><ul><li>1： 实时截帧</li><li>2： 低频截帧</li></ul>
        # @type Type: Integer
        # @param Interval: <p>截帧频率： Type = 1时，取值[5, 180]秒 Type = 2时 取值[30, 36000]秒</p>
        # @type Interval: Integer
        # @param Times: <p>生效时段，注：数组大小不超过100个且每个时间段不低于1分钟</p>
        # @type Times: Array
        # @param MultiMode: <p>多张模式</p>
        # @type MultiMode: :class:`Tencentcloud::Iss.v20230517.models.MultiVideoSnapshotMode`

        attr_accessor :Name, :Type, :Interval, :Times, :MultiMode

        def initialize(name=nil, type=nil, interval=nil, times=nil, multimode=nil)
          @Name = name
          @Type = type
          @Interval = interval
          @Times = times
          @MultiMode = multimode
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Interval = params['Interval']
          unless params['Times'].nil?
            @Times = []
            params['Times'].each do |i|
              effectivetime_tmp = EffectiveTime.new
              effectivetime_tmp.deserialize(i)
              @Times << effectivetime_tmp
            end
          end
          unless params['MultiMode'].nil?
            @MultiMode = MultiVideoSnapshotMode.new
            @MultiMode.deserialize(params['MultiMode'])
          end
        end
      end

      # CreateVideoSnapshotTemplate返回参数结构体
      class CreateVideoSnapshotTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>截图模板信息</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VideoSnapshotTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VideoSnapshotTemplateInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteDomain请求参数结构体
      class DeleteDomainRequest < TencentCloud::Common::AbstractModel
        # @param Id: 域名 ID
        # @type Id: String

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # DeleteDomain返回参数结构体
      class DeleteDomainResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteOrganization请求参数结构体
      class DeleteOrganizationRequest < TencentCloud::Common::AbstractModel
        # @param OrganizationId: 组织ID（从查询组织接口DescribeOrganization中获取）
        # @type OrganizationId: String

        attr_accessor :OrganizationId

        def initialize(organizationid=nil)
          @OrganizationId = organizationid
        end

        def deserialize(params)
          @OrganizationId = params['OrganizationId']
        end
      end

      # DeleteOrganization返回参数结构体
      class DeleteOrganizationResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteRecordBackupPlan请求参数结构体
      class DeleteRecordBackupPlanRequest < TencentCloud::Common::AbstractModel
        # @param PlanId: 录像上云计划ID（从查询录像上云计划列表接口ListRecordBackupPlans中获取）
        # @type PlanId: String

        attr_accessor :PlanId

        def initialize(planid=nil)
          @PlanId = planid
        end

        def deserialize(params)
          @PlanId = params['PlanId']
        end
      end

      # DeleteRecordBackupPlan返回参数结构体
      class DeleteRecordBackupPlanResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteRecordBackupTemplate请求参数结构体
      class DeleteRecordBackupTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID（从查询录像上云模板列表接口ListRecordBackupTemplates中获取）
        # @type TemplateId: String

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteRecordBackupTemplate返回参数结构体
      class DeleteRecordBackupTemplateResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteRecordPlan请求参数结构体
      class DeleteRecordPlanRequest < TencentCloud::Common::AbstractModel
        # @param PlanId: 上云计划ID
        # @type PlanId: String

        attr_accessor :PlanId

        def initialize(planid=nil)
          @PlanId = planid
        end

        def deserialize(params)
          @PlanId = params['PlanId']
        end
      end

      # DeleteRecordPlan返回参数结构体
      class DeleteRecordPlanResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteRecordRetrieveTask请求参数结构体
      class DeleteRecordRetrieveTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 取回任务ID
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteRecordRetrieveTask返回参数结构体
      class DeleteRecordRetrieveTaskResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteRecordTemplate请求参数结构体
      class DeleteRecordTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID
        # @type TemplateId: String

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteRecordTemplate返回参数结构体
      class DeleteRecordTemplateResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteTask请求参数结构体
      class DeleteTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteTask返回参数结构体
      class DeleteTaskResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteUserDevice请求参数结构体
      class DeleteUserDeviceRequest < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备ID（从获取设备列表ListDevices接口中获取）
        # @type DeviceId: String

        attr_accessor :DeviceId

        def initialize(deviceid=nil)
          @DeviceId = deviceid
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
        end
      end

      # DeleteUserDevice返回参数结构体
      class DeleteUserDeviceResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteVLPlan请求参数结构体
      class DeleteVLPlanRequest < TencentCloud::Common::AbstractModel
        # @param VLPlanId: <p>计划 ID</p>
        # @type VLPlanId: String

        attr_accessor :VLPlanId

        def initialize(vlplanid=nil)
          @VLPlanId = vlplanid
        end

        def deserialize(params)
          @VLPlanId = params['VLPlanId']
        end
      end

      # DeleteVLPlan返回参数结构体
      class DeleteVLPlanResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteVLTemplate请求参数结构体
      class DeleteVLTemplateRequest < TencentCloud::Common::AbstractModel
        # @param VLTemplateId: <p>模板 ID</p>
        # @type VLTemplateId: String

        attr_accessor :VLTemplateId

        def initialize(vltemplateid=nil)
          @VLTemplateId = vltemplateid
        end

        def deserialize(params)
          @VLTemplateId = params['VLTemplateId']
        end
      end

      # DeleteVLTemplate返回参数结构体
      class DeleteVLTemplateResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteVideoSnapshotConfig请求参数结构体
      class DeleteVideoSnapshotConfigRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: <p>截图配置Id</p>
        # @type ConfigId: String

        attr_accessor :ConfigId

        def initialize(configid=nil)
          @ConfigId = configid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
        end
      end

      # DeleteVideoSnapshotConfig返回参数结构体
      class DeleteVideoSnapshotConfigResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteVideoSnapshotTemplate请求参数结构体
      class DeleteVideoSnapshotTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>截图模板Id</p>
        # @type TemplateId: String

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DeleteVideoSnapshotTemplate返回参数结构体
      class DeleteVideoSnapshotTemplateResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DescribeCNAME请求参数结构体
      class DescribeCNAMERequest < TencentCloud::Common::AbstractModel
        # @param ClusterId: 服务节点 ID（从查询域名可绑定服务节点接口DescribeDomainRegion中获取）
        # @type ClusterId: String
        # @param DomainType: 域名类型，0:拉流域名 1:推流域名
        # @type DomainType: Integer

        attr_accessor :ClusterId, :DomainType

        def initialize(clusterid=nil, domaintype=nil)
          @ClusterId = clusterid
          @DomainType = domaintype
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @DomainType = params['DomainType']
        end
      end

      # DescribeCNAME返回参数结构体
      class DescribeCNAMEResponse < TencentCloud::Common::AbstractModel
        # @param Data: CNAME 记录值
        # @type Data: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @RequestId = params['RequestId']
        end
      end

      # 查询国标设备地址列表
      class DescribeDeviceAddrList < TencentCloud::Common::AbstractModel
        # @param RemoteAddrs: 设备地址列表
        # @type RemoteAddrs: Array

        attr_accessor :RemoteAddrs

        def initialize(remoteaddrs=nil)
          @RemoteAddrs = remoteaddrs
        end

        def deserialize(params)
          unless params['RemoteAddrs'].nil?
            @RemoteAddrs = []
            params['RemoteAddrs'].each do |i|
              remoteaddrinfo_tmp = RemoteAddrInfo.new
              remoteaddrinfo_tmp.deserialize(i)
              @RemoteAddrs << remoteaddrinfo_tmp
            end
          end
        end
      end

      # 查询设备通道信息返回结果
      class DescribeDeviceChannelData < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备 ID
        # @type DeviceId: String
        # @param ChannelId: 通道 ID
        # @type ChannelId: String
        # @param ChannelCode: 通道编码
        # @type ChannelCode: String
        # @param Name: 通道名称
        # @type Name: String
        # @param Status: 流状态（0:未传输,1:传输中）
        # @type Status: Integer
        # @param PTZType: 是否可控 Ptz（0:不可控,1:可控）
        # @type PTZType: Integer
        # @param Manufacturer: 通道厂商
        # @type Manufacturer: String
        # @param Resolution: 通道支持分辨率（分辨率列表由‘/’隔开，国标协议样例（6/3），自定义样例（12800960/640480））
        # @type Resolution: String
        # @param State: 通道在离线状态（0:离线,1:在线）
        # @type State: Integer
        # @param Region: 所在地域
        # @type Region: String

        attr_accessor :DeviceId, :ChannelId, :ChannelCode, :Name, :Status, :PTZType, :Manufacturer, :Resolution, :State, :Region

        def initialize(deviceid=nil, channelid=nil, channelcode=nil, name=nil, status=nil, ptztype=nil, manufacturer=nil, resolution=nil, state=nil, region=nil)
          @DeviceId = deviceid
          @ChannelId = channelid
          @ChannelCode = channelcode
          @Name = name
          @Status = status
          @PTZType = ptztype
          @Manufacturer = manufacturer
          @Resolution = resolution
          @State = state
          @Region = region
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @ChannelId = params['ChannelId']
          @ChannelCode = params['ChannelCode']
          @Name = params['Name']
          @Status = params['Status']
          @PTZType = params['PTZType']
          @Manufacturer = params['Manufacturer']
          @Resolution = params['Resolution']
          @State = params['State']
          @Region = params['Region']
        end
      end

      # DescribeDeviceChannel请求参数结构体
      class DescribeDeviceChannelRequest < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备ID（从获取设备列表接口ListDevices中获取）
        # @type DeviceId: String

        attr_accessor :DeviceId

        def initialize(deviceid=nil)
          @DeviceId = deviceid
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
        end
      end

      # DescribeDeviceChannel返回参数结构体
      class DescribeDeviceChannelResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              describedevicechanneldata_tmp = DescribeDeviceChannelData.new
              describedevicechanneldata_tmp.deserialize(i)
              @Data << describedevicechanneldata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询设备接口返回数据
      class DescribeDeviceData < TencentCloud::Common::AbstractModel
        # @param DeviceId: <p>设备ID</p>
        # @type DeviceId: String
        # @param Code: <p>设备编码（国标设备即我们为设备生成的20位国标编码，rtmp 设备为10 位设备编码）</p>
        # @type Code: String
        # @param Name: <p>设备名称</p>
        # @type Name: String
        # @param AccessProtocol: <p>设备接入协议，1:RTMP,2:GB</p><p>枚举值：</p><ul><li>1： RTMP</li><li>2： GB</li></ul>
        # @type AccessProtocol: Integer
        # @param Type: <p>设备类型，1:IPC,2:NVR</p>
        # @type Type: Integer
        # @param ClusterId: <p>设备接入服务节点id</p>
        # @type ClusterId: String
        # @param ClusterName: <p>设备接入服务节点名称</p>
        # @type ClusterName: String
        # @param TransportProtocol: <p>设备流传输协议，1:UDP,2:TCP</p>
        # @type TransportProtocol: Integer
        # @param Password: <p>设备密码</p>
        # @type Password: String
        # @param Description: <p>设备描述</p>
        # @type Description: String
        # @param SipId: <p>sip服务ID</p>
        # @type SipId: String
        # @param SipDomain: <p>sip服务域</p>
        # @type SipDomain: String
        # @param SipIp: <p>sip服务IP地址</p>
        # @type SipIp: String
        # @param SipPort: <p>sip服务端口</p>
        # @type SipPort: Integer
        # @param PushStreamUrl: <p>Rtmp设备推流地址(仅rtmp设备有效)</p>
        # @type PushStreamUrl: String
        # @param Status: <p>设备状态，0:未注册,1:在线,2:离线,3:禁用</p>
        # @type Status: Integer
        # @param OrganizationId: <p>设备所属组织ID</p>
        # @type OrganizationId: String
        # @param GatewayId: <p>设备接入网关ID（已不再使用，保留用于兼容，可忽略）</p>
        # @type GatewayId: String
        # @param GatewayName: <p>设备所属网关名称（已不再使用，保留用于兼容，可忽略）</p>
        # @type GatewayName: String
        # @param ProtocolTypeName: <p>设备网关协议名称（已不再使用，保留用于兼容，可忽略）</p>
        # @type ProtocolTypeName: String
        # @param ProtocolType: <p>网关接入协议类型（已不再使用，保留用于兼容，可忽略）</p>
        # @type ProtocolType: Integer
        # @param Ip: <p>设备接入IP（已不再使用，保留用于兼容，可忽略）</p>
        # @type Ip: String
        # @param Port: <p>设备Port（已不再使用，保留用于兼容，可忽略）</p>
        # @type Port: Integer
        # @param Username: <p>设备用户名（已不再使用，保留用于兼容，可忽略）</p>
        # @type Username: String
        # @param Region: <p>设备地域</p>
        # @type Region: String
        # @param Manufacturer: <p>设备厂商</p>
        # @type Manufacturer: String
        # @param AudioSwitch: <p>音频关开（0：关闭；1：开启）关闭时丢弃音频</p>
        # @type AudioSwitch: Integer
        # @param SubscribeSwitch: <p>订阅开关（0：关闭；1：开启）默认开启，开启状态下会订阅设备通道变化，仅国标NVR设备有效</p>
        # @type SubscribeSwitch: Integer
        # @param AppName: <p>RTMP推流地址自定义appName</p>
        # @type AppName: String
        # @param StreamName: <p>RTMP推流地址自定义streamName</p>
        # @type StreamName: String
        # @param SilentFrameSwitch: <p>是否开启静音帧（0：关闭；1 开启）</p>
        # @type SilentFrameSwitch: Integer
        # @param PushStreamSecureUrl: <p>Rtmp设备安全认证推流地址(仅rtmp设备有效)</p>
        # @type PushStreamSecureUrl: String
        # @param SipFQDN: <p>国标SIP域名</p>
        # @type SipFQDN: String
        # @param SipCarrierEndpoints: <p>国标SIP三网IP地址</p>
        # @type SipCarrierEndpoints: :class:`Tencentcloud::Iss.v20230517.models.SipCarrierEndpoints`
        # @param TimeSyncSwitch: <p>国标校时开关</p><p>枚举值：</p><ul><li>0： 关闭</li><li>1： 开启</li></ul><p>默认值： 1</p>
        # @type TimeSyncSwitch: Integer

        attr_accessor :DeviceId, :Code, :Name, :AccessProtocol, :Type, :ClusterId, :ClusterName, :TransportProtocol, :Password, :Description, :SipId, :SipDomain, :SipIp, :SipPort, :PushStreamUrl, :Status, :OrganizationId, :GatewayId, :GatewayName, :ProtocolTypeName, :ProtocolType, :Ip, :Port, :Username, :Region, :Manufacturer, :AudioSwitch, :SubscribeSwitch, :AppName, :StreamName, :SilentFrameSwitch, :PushStreamSecureUrl, :SipFQDN, :SipCarrierEndpoints, :TimeSyncSwitch

        def initialize(deviceid=nil, code=nil, name=nil, accessprotocol=nil, type=nil, clusterid=nil, clustername=nil, transportprotocol=nil, password=nil, description=nil, sipid=nil, sipdomain=nil, sipip=nil, sipport=nil, pushstreamurl=nil, status=nil, organizationid=nil, gatewayid=nil, gatewayname=nil, protocoltypename=nil, protocoltype=nil, ip=nil, port=nil, username=nil, region=nil, manufacturer=nil, audioswitch=nil, subscribeswitch=nil, appname=nil, streamname=nil, silentframeswitch=nil, pushstreamsecureurl=nil, sipfqdn=nil, sipcarrierendpoints=nil, timesyncswitch=nil)
          @DeviceId = deviceid
          @Code = code
          @Name = name
          @AccessProtocol = accessprotocol
          @Type = type
          @ClusterId = clusterid
          @ClusterName = clustername
          @TransportProtocol = transportprotocol
          @Password = password
          @Description = description
          @SipId = sipid
          @SipDomain = sipdomain
          @SipIp = sipip
          @SipPort = sipport
          @PushStreamUrl = pushstreamurl
          @Status = status
          @OrganizationId = organizationid
          @GatewayId = gatewayid
          @GatewayName = gatewayname
          @ProtocolTypeName = protocoltypename
          @ProtocolType = protocoltype
          @Ip = ip
          @Port = port
          @Username = username
          @Region = region
          @Manufacturer = manufacturer
          @AudioSwitch = audioswitch
          @SubscribeSwitch = subscribeswitch
          @AppName = appname
          @StreamName = streamname
          @SilentFrameSwitch = silentframeswitch
          @PushStreamSecureUrl = pushstreamsecureurl
          @SipFQDN = sipfqdn
          @SipCarrierEndpoints = sipcarrierendpoints
          @TimeSyncSwitch = timesyncswitch
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Code = params['Code']
          @Name = params['Name']
          @AccessProtocol = params['AccessProtocol']
          @Type = params['Type']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @TransportProtocol = params['TransportProtocol']
          @Password = params['Password']
          @Description = params['Description']
          @SipId = params['SipId']
          @SipDomain = params['SipDomain']
          @SipIp = params['SipIp']
          @SipPort = params['SipPort']
          @PushStreamUrl = params['PushStreamUrl']
          @Status = params['Status']
          @OrganizationId = params['OrganizationId']
          @GatewayId = params['GatewayId']
          @GatewayName = params['GatewayName']
          @ProtocolTypeName = params['ProtocolTypeName']
          @ProtocolType = params['ProtocolType']
          @Ip = params['Ip']
          @Port = params['Port']
          @Username = params['Username']
          @Region = params['Region']
          @Manufacturer = params['Manufacturer']
          @AudioSwitch = params['AudioSwitch']
          @SubscribeSwitch = params['SubscribeSwitch']
          @AppName = params['AppName']
          @StreamName = params['StreamName']
          @SilentFrameSwitch = params['SilentFrameSwitch']
          @PushStreamSecureUrl = params['PushStreamSecureUrl']
          @SipFQDN = params['SipFQDN']
          unless params['SipCarrierEndpoints'].nil?
            @SipCarrierEndpoints = SipCarrierEndpoints.new
            @SipCarrierEndpoints.deserialize(params['SipCarrierEndpoints'])
          end
          @TimeSyncSwitch = params['TimeSyncSwitch']
        end
      end

      # 批量查询设备接口返回数据
      class DescribeDeviceListData < TencentCloud::Common::AbstractModel
        # @param List: 设备详情列表
        # @type List: Array

        attr_accessor :List

        def initialize(list=nil)
          @List = list
        end

        def deserialize(params)
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              describedevicedata_tmp = DescribeDeviceData.new
              describedevicedata_tmp.deserialize(i)
              @List << describedevicedata_tmp
            end
          end
        end
      end

      # 查询设备预置位返回数据
      class DescribeDevicePresetData < TencentCloud::Common::AbstractModel
        # @param Index: 预置位索引    只支持1-10的索引
        # @type Index: Integer
        # @param Name: 预置位名称
        # @type Name: String

        attr_accessor :Index, :Name

        def initialize(index=nil, name=nil)
          @Index = index
          @Name = name
        end

        def deserialize(params)
          @Index = params['Index']
          @Name = params['Name']
        end
      end

      # DescribeDevicePreset请求参数结构体
      class DescribeDevicePresetRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道ID（从通道查询接口DescribeDeviceChannel中获取）
        # @type ChannelId: String

        attr_accessor :ChannelId

        def initialize(channelid=nil)
          @ChannelId = channelid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
        end
      end

      # DescribeDevicePreset返回参数结构体
      class DescribeDevicePresetResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              describedevicepresetdata_tmp = DescribeDevicePresetData.new
              describedevicepresetdata_tmp.deserialize(i)
              @Data << describedevicepresetdata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询设备可接入集群信息
      class DescribeDeviceRegion < TencentCloud::Common::AbstractModel
        # @param Label: 服务节点描述
        # @type Label: String
        # @param Value: 服务节点 ID（对应为其他接口中所需的 ClusterId）
        # @type Value: String
        # @param Region: 地域信息
        # @type Region: String

        attr_accessor :Label, :Value, :Region

        def initialize(label=nil, value=nil, region=nil)
          @Label = label
          @Value = value
          @Region = region
        end

        def deserialize(params)
          @Label = params['Label']
          @Value = params['Value']
          @Region = params['Region']
        end
      end

      # DescribeDeviceRegion请求参数结构体
      class DescribeDeviceRegionRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeDeviceRegion返回参数结构体
      class DescribeDeviceRegionResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              describedeviceregion_tmp = DescribeDeviceRegion.new
              describedeviceregion_tmp.deserialize(i)
              @Data << describedeviceregion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询域名详情数据
      class DescribeDomainData < TencentCloud::Common::AbstractModel
        # @param Id: 域名ID
        # @type Id: String
        # @param PlayDomain: 播放域名
        # @type PlayDomain: String
        # @param InternalDomain: CNAME 记录值
        # @type InternalDomain: String
        # @param HaveCert: 是否上传证书（0：否，1：是）
        # @type HaveCert: Integer
        # @param ClusterId: 服务节点 ID
        # @type ClusterId: String
        # @param ClusterName: 服务节点名称
        # @type ClusterName: String
        # @param AppId: 用户ID
        # @type AppId: Integer
        # @param CertId: 证书ID
        # @type CertId: String
        # @param DomainType: 域名类型 0:拉流域名 1:推流域名
        # @type DomainType: Integer

        attr_accessor :Id, :PlayDomain, :InternalDomain, :HaveCert, :ClusterId, :ClusterName, :AppId, :CertId, :DomainType

        def initialize(id=nil, playdomain=nil, internaldomain=nil, havecert=nil, clusterid=nil, clustername=nil, appid=nil, certid=nil, domaintype=nil)
          @Id = id
          @PlayDomain = playdomain
          @InternalDomain = internaldomain
          @HaveCert = havecert
          @ClusterId = clusterid
          @ClusterName = clustername
          @AppId = appid
          @CertId = certid
          @DomainType = domaintype
        end

        def deserialize(params)
          @Id = params['Id']
          @PlayDomain = params['PlayDomain']
          @InternalDomain = params['InternalDomain']
          @HaveCert = params['HaveCert']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @AppId = params['AppId']
          @CertId = params['CertId']
          @DomainType = params['DomainType']
        end
      end

      # 查询域名可绑定集群数据
      class DescribeDomainRegionData < TencentCloud::Common::AbstractModel
        # @param Label: 服务节点描述
        # @type Label: String
        # @param Value: 服务节点 ID（对应为其他接口中所需的 ClusterId）
        # @type Value: String
        # @param Region: 地域信息
        # @type Region: String

        attr_accessor :Label, :Value, :Region

        def initialize(label=nil, value=nil, region=nil)
          @Label = label
          @Value = value
          @Region = region
        end

        def deserialize(params)
          @Label = params['Label']
          @Value = params['Value']
          @Region = params['Region']
        end
      end

      # DescribeDomainRegion请求参数结构体
      class DescribeDomainRegionRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeDomainRegion返回参数结构体
      class DescribeDomainRegionResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              describedomainregiondata_tmp = DescribeDomainRegionData.new
              describedomainregiondata_tmp.deserialize(i)
              @Data << describedomainregiondata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDomain请求参数结构体
      class DescribeDomainRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeDomain返回参数结构体
      class DescribeDomainResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              describedomaindata_tmp = DescribeDomainData.new
              describedomaindata_tmp.deserialize(i)
              @Data << describedomaindata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGBDeviceAddr请求参数结构体
      class DescribeGBDeviceAddrRequest < TencentCloud::Common::AbstractModel
        # @param DeviceIds: 设备ID列表
        # @type DeviceIds: Array

        attr_accessor :DeviceIds

        def initialize(deviceids=nil)
          @DeviceIds = deviceids
        end

        def deserialize(params)
          @DeviceIds = params['DeviceIds']
        end
      end

      # DescribeGBDeviceAddr返回参数结构体
      class DescribeGBDeviceAddrResponse < TencentCloud::Common::AbstractModel
        # @param Data: 无
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeDeviceAddrList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDeviceAddrList.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询组织数据返回结果
      class DescribeOrganizationData < TencentCloud::Common::AbstractModel
        # @param OrganizationId: 组织 ID
        # @type OrganizationId: String
        # @param Name: 组织名称
        # @type Name: String
        # @param ParentId: 组织父节点 ID
        # @type ParentId: String
        # @param Level: 组织层级
        # @type Level: Integer
        # @param AppId: 用户id
        # @type AppId: Integer
        # @param ParentIds: 组织结构
        # @type ParentIds: String
        # @param Total: 设备总数
        # @type Total: Integer
        # @param Online: 设备在线数量
        # @type Online: Integer

        attr_accessor :OrganizationId, :Name, :ParentId, :Level, :AppId, :ParentIds, :Total, :Online

        def initialize(organizationid=nil, name=nil, parentid=nil, level=nil, appid=nil, parentids=nil, total=nil, online=nil)
          @OrganizationId = organizationid
          @Name = name
          @ParentId = parentid
          @Level = level
          @AppId = appid
          @ParentIds = parentids
          @Total = total
          @Online = online
        end

        def deserialize(params)
          @OrganizationId = params['OrganizationId']
          @Name = params['Name']
          @ParentId = params['ParentId']
          @Level = params['Level']
          @AppId = params['AppId']
          @ParentIds = params['ParentIds']
          @Total = params['Total']
          @Online = params['Online']
        end
      end

      # DescribeOrganization请求参数结构体
      class DescribeOrganizationRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeOrganization返回参数结构体
      class DescribeOrganizationResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              describeorganizationdata_tmp = DescribeOrganizationData.new
              describeorganizationdata_tmp.deserialize(i)
              @Data << describeorganizationdata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询录像上云计划返回数据
      class DescribeRecordBackupPlanData < TencentCloud::Common::AbstractModel
        # @param PlanId: 录像上云计划ID
        # @type PlanId: String
        # @param PlanName: 录像上云计划名称
        # @type PlanName: String
        # @param TemplateId: 录像上云模板ID
        # @type TemplateId: String
        # @param Describe: 录像上云计划描述
        # @type Describe: String
        # @param LifeCycle: 云文件生命周期
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param Status: 录像上云计划状态，1:正常使用中，0:删除中，无法使用
        # @type Status: Integer
        # @param ChannelCount: 通道数量
        # @type ChannelCount: Integer
        # @param CreateAt: 创建时间
        # @type CreateAt: String
        # @param UpdateAt: 修改时间
        # @type UpdateAt: String

        attr_accessor :PlanId, :PlanName, :TemplateId, :Describe, :LifeCycle, :Status, :ChannelCount, :CreateAt, :UpdateAt

        def initialize(planid=nil, planname=nil, templateid=nil, describe=nil, lifecycle=nil, status=nil, channelcount=nil, createat=nil, updateat=nil)
          @PlanId = planid
          @PlanName = planname
          @TemplateId = templateid
          @Describe = describe
          @LifeCycle = lifecycle
          @Status = status
          @ChannelCount = channelcount
          @CreateAt = createat
          @UpdateAt = updateat
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          @PlanName = params['PlanName']
          @TemplateId = params['TemplateId']
          @Describe = params['Describe']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          @Status = params['Status']
          @ChannelCount = params['ChannelCount']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
        end
      end

      # DescribeRecordBackupPlan请求参数结构体
      class DescribeRecordBackupPlanRequest < TencentCloud::Common::AbstractModel
        # @param PlanId: 录像上云计划ID（从查询录像上云计划列表接口ListRecordBackupPlans中获取）
        # @type PlanId: String

        attr_accessor :PlanId

        def initialize(planid=nil)
          @PlanId = planid
        end

        def deserialize(params)
          @PlanId = params['PlanId']
        end
      end

      # DescribeRecordBackupPlan返回参数结构体
      class DescribeRecordBackupPlanResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeRecordBackupPlanData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeRecordBackupPlanData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询录像上云模板返回数据
      class DescribeRecordBackupTemplateData < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板ID</p>
        # @type TemplateId: String
        # @param TemplateName: <p>模板名称</p>
        # @type TemplateName: String
        # @param TimeSections: <p>上云时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type TimeSections: Array
        # @param DevTimeSections: <p>录像时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type DevTimeSections: Array
        # @param Scale: <p>上云倍速（支持1，2，4倍速）</p>
        # @type Scale: Integer
        # @param CreateAt: <p>创建时间</p>
        # @type CreateAt: String
        # @param UpdateAt: <p>更新时间</p>
        # @type UpdateAt: String
        # @param DayOffset: <p>周期偏移量，默认1，表示拉取昨天的设备录像，0表示取去今天的设备录像，3表示拉取前天的设备录像</p>
        # @type DayOffset: Integer

        attr_accessor :TemplateId, :TemplateName, :TimeSections, :DevTimeSections, :Scale, :CreateAt, :UpdateAt, :DayOffset

        def initialize(templateid=nil, templatename=nil, timesections=nil, devtimesections=nil, scale=nil, createat=nil, updateat=nil, dayoffset=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @TimeSections = timesections
          @DevTimeSections = devtimesections
          @Scale = scale
          @CreateAt = createat
          @UpdateAt = updateat
          @DayOffset = dayoffset
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          unless params['TimeSections'].nil?
            @TimeSections = []
            params['TimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @TimeSections << recordtemplatetimesections_tmp
            end
          end
          unless params['DevTimeSections'].nil?
            @DevTimeSections = []
            params['DevTimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @DevTimeSections << recordtemplatetimesections_tmp
            end
          end
          @Scale = params['Scale']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
          @DayOffset = params['DayOffset']
        end
      end

      # DescribeRecordBackupTemplate请求参数结构体
      class DescribeRecordBackupTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID（从查询录像上云模板列表接口ListRecordBackupTemplates中获取）
        # @type TemplateId: String

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeRecordBackupTemplate返回参数结构体
      class DescribeRecordBackupTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeRecordBackupTemplateData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeRecordBackupTemplateData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 用于查询设备云端录像时间轴信息返回数据
      class DescribeRecordFileData < TencentCloud::Common::AbstractModel
        # @param Tips: 提示类型，0:时间段内无归档录像，1:时间段内有归档录像
        # @type Tips: Integer
        # @param List: 存在为数组格式，不存在字段内容为空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type List: Array

        attr_accessor :Tips, :List

        def initialize(tips=nil, list=nil)
          @Tips = tips
          @List = list
        end

        def deserialize(params)
          @Tips = params['Tips']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              recordtimeline_tmp = RecordTimeLine.new
              recordtimeline_tmp.deserialize(i)
              @List << recordtimeline_tmp
            end
          end
        end
      end

      # DescribeRecordFile请求参数结构体
      class DescribeRecordFileRequest < TencentCloud::Common::AbstractModel
        # @param DeviceId: 通道所属设备ID
        # @type DeviceId: String
        # @param ChannelId: 通道ID
        # @type ChannelId: String
        # @param StartTime: 检索开始时间，UTC秒数，例如：1662114146，开始和结束时间段最长为一天，且不能跨天
        # @type StartTime: Integer
        # @param EndTime: 检索结束时间，UTC秒数，例如：1662114246，开始和结束时间段最长为一天，且不能跨天
        # @type EndTime: Integer
        # @param WithUrl: 是否携带每个时间段的播放url
        # @type WithUrl: Boolean

        attr_accessor :DeviceId, :ChannelId, :StartTime, :EndTime, :WithUrl

        def initialize(deviceid=nil, channelid=nil, starttime=nil, endtime=nil, withurl=nil)
          @DeviceId = deviceid
          @ChannelId = channelid
          @StartTime = starttime
          @EndTime = endtime
          @WithUrl = withurl
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @ChannelId = params['ChannelId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @WithUrl = params['WithUrl']
        end
      end

      # DescribeRecordFile返回参数结构体
      class DescribeRecordFileResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeRecordFileData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeRecordFileData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRecordPlan请求参数结构体
      class DescribeRecordPlanRequest < TencentCloud::Common::AbstractModel
        # @param PlanId: 实时上云计划ID
        # @type PlanId: String

        attr_accessor :PlanId

        def initialize(planid=nil)
          @PlanId = planid
        end

        def deserialize(params)
          @PlanId = params['PlanId']
        end
      end

      # DescribeRecordPlan返回参数结构体
      class DescribeRecordPlanResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.RecordPlanBaseInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RecordPlanBaseInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRecordPlaybackUrl请求参数结构体
      class DescribeRecordPlaybackUrlRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>设备通道ID</p>
        # @type ChannelId: String
        # @param StartTime: <p>回放开始时间，UTC秒数，例如：1662114146，开始和结束时间段最长为一天，且不能跨天</p>
        # @type StartTime: Integer
        # @param EndTime: <p>回放结束时间，UTC秒数，例如：1662114246，开始和结束时间段最长为一天，且不能跨天</p>
        # @type EndTime: Integer
        # @param IsInternal: <p>是否获取内网地址</p>
        # @type IsInternal: Boolean
        # @param CorrectTimestamp: <p>云录像回放时，是否需要开启时间戳矫正，主要解决时间戳反转、回退等问题导致无法播放</p>
        # @type CorrectTimestamp: Boolean
        # @param Scale: <p>播放倍速，仅对 flv 地址生效。可选值：0.25、0.5、1、2、4、8。不带默认是 1 倍速</p><p>默认值：1</p>
        # @type Scale: Float

        attr_accessor :ChannelId, :StartTime, :EndTime, :IsInternal, :CorrectTimestamp, :Scale

        def initialize(channelid=nil, starttime=nil, endtime=nil, isinternal=nil, correcttimestamp=nil, scale=nil)
          @ChannelId = channelid
          @StartTime = starttime
          @EndTime = endtime
          @IsInternal = isinternal
          @CorrectTimestamp = correcttimestamp
          @Scale = scale
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @IsInternal = params['IsInternal']
          @CorrectTimestamp = params['CorrectTimestamp']
          @Scale = params['Scale']
        end
      end

      # DescribeRecordPlaybackUrl返回参数结构体
      class DescribeRecordPlaybackUrlResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.RecordPlaybackUrl`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RecordPlaybackUrl.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询云录像取回任务详情返回数据
      class DescribeRecordRetrieveTaskData < TencentCloud::Common::AbstractModel
        # @param TaskId: 取回任务ID
        # @type TaskId: String
        # @param TaskName: 取回任务名称
        # @type TaskName: String
        # @param StartTime: 取回录像的开始时间
        # @type StartTime: Integer
        # @param EndTime: 取回录像的结束时间
        # @type EndTime: Integer
        # @param Mode: 取回模式，1:极速模式，其他暂不支持
        # @type Mode: Integer
        # @param Expiration: 副本有效期
        # @type Expiration: Integer
        # @param Status: 任务状态，0:已取回，1:取回中，2:待取回
        # @type Status: Integer
        # @param Capacity: 取回容量，单位MB
        # @type Capacity: Float
        # @param Channels: 任务的设备通道id
        # @type Channels: Array
        # @param Describe: 任务描述
        # @type Describe: String
        # @param ChannelCount: 任务通道数量
        # @type ChannelCount: Integer

        attr_accessor :TaskId, :TaskName, :StartTime, :EndTime, :Mode, :Expiration, :Status, :Capacity, :Channels, :Describe, :ChannelCount

        def initialize(taskid=nil, taskname=nil, starttime=nil, endtime=nil, mode=nil, expiration=nil, status=nil, capacity=nil, channels=nil, describe=nil, channelcount=nil)
          @TaskId = taskid
          @TaskName = taskname
          @StartTime = starttime
          @EndTime = endtime
          @Mode = mode
          @Expiration = expiration
          @Status = status
          @Capacity = capacity
          @Channels = channels
          @Describe = describe
          @ChannelCount = channelcount
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Mode = params['Mode']
          @Expiration = params['Expiration']
          @Status = params['Status']
          @Capacity = params['Capacity']
          unless params['Channels'].nil?
            @Channels = []
            params['Channels'].each do |i|
              recordretrievetaskchannelinfo_tmp = RecordRetrieveTaskChannelInfo.new
              recordretrievetaskchannelinfo_tmp.deserialize(i)
              @Channels << recordretrievetaskchannelinfo_tmp
            end
          end
          @Describe = params['Describe']
          @ChannelCount = params['ChannelCount']
        end
      end

      # DescribeRecordRetrieveTask请求参数结构体
      class DescribeRecordRetrieveTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 云录像取回任务ID
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeRecordRetrieveTask返回参数结构体
      class DescribeRecordRetrieveTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeRecordRetrieveTaskData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeRecordRetrieveTaskData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRecordSlice请求参数结构体
      class DescribeRecordSliceRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道ID
        # @type ChannelId: String
        # @param StartTime: 检索开始时间，UTC秒数，例如：1662114146，开始和结束时间段最长为一天，且不能跨天
        # @type StartTime: Integer
        # @param EndTime: 检索结束时间，UTC秒数，例如：1662114246，开始和结束时间段最长为一天，且不能跨天
        # @type EndTime: Integer

        attr_accessor :ChannelId, :StartTime, :EndTime

        def initialize(channelid=nil, starttime=nil, endtime=nil)
          @ChannelId = channelid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeRecordSlice返回参数结构体
      class DescribeRecordSliceResponse < TencentCloud::Common::AbstractModel
        # @param Data: 云录像切片信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              recordsliceinfo_tmp = RecordSliceInfo.new
              recordsliceinfo_tmp.deserialize(i)
              @Data << recordsliceinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRecordTemplate请求参数结构体
      class DescribeRecordTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID
        # @type TemplateId: String

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeRecordTemplate返回参数结构体
      class DescribeRecordTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.RecordTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RecordTemplateInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询推拉流鉴权返回数据结构
      class DescribeStreamAuthData < TencentCloud::Common::AbstractModel
        # @param Id: <p>鉴权配置ID（uuid）</p>
        # @type Id: String
        # @param PullState: <p>是否开播放鉴权（1:开启,0:关闭）</p>
        # @type PullState: Integer
        # @param PullSecret: <p>播放密钥（仅支持字母数字，长度0-10位）</p>
        # @type PullSecret: String
        # @param PullExpired: <p>播放过期时间（单位：分钟）</p>
        # @type PullExpired: Integer
        # @param PushState: <p>是否开启推流鉴权（1:开启,0:关闭）</p>
        # @type PushState: Integer
        # @param PushSecret: <p>推流密钥（仅支持字母数字，长度0-10位）</p>
        # @type PushSecret: String
        # @param PushExpired: <p>推流过期时间（单位：分钟）</p>
        # @type PushExpired: Integer
        # @param AppId: <p>用户ID</p>
        # @type AppId: Integer
        # @param ExcludePushDomainIds: <p>不生效推流鉴权的域名 ID 列表</p>
        # @type ExcludePushDomainIds: Array

        attr_accessor :Id, :PullState, :PullSecret, :PullExpired, :PushState, :PushSecret, :PushExpired, :AppId, :ExcludePushDomainIds

        def initialize(id=nil, pullstate=nil, pullsecret=nil, pullexpired=nil, pushstate=nil, pushsecret=nil, pushexpired=nil, appid=nil, excludepushdomainids=nil)
          @Id = id
          @PullState = pullstate
          @PullSecret = pullsecret
          @PullExpired = pullexpired
          @PushState = pushstate
          @PushSecret = pushsecret
          @PushExpired = pushexpired
          @AppId = appid
          @ExcludePushDomainIds = excludepushdomainids
        end

        def deserialize(params)
          @Id = params['Id']
          @PullState = params['PullState']
          @PullSecret = params['PullSecret']
          @PullExpired = params['PullExpired']
          @PushState = params['PushState']
          @PushSecret = params['PushSecret']
          @PushExpired = params['PushExpired']
          @AppId = params['AppId']
          @ExcludePushDomainIds = params['ExcludePushDomainIds']
        end
      end

      # DescribeStreamAuth请求参数结构体
      class DescribeStreamAuthRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeStreamAuth返回参数结构体
      class DescribeStreamAuthResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeStreamAuthData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeStreamAuthData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTask请求参数结构体
      class DescribeTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 简单任务或复杂任务ID
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeTask返回参数结构体
      class DescribeTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: 任务详情
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.TaskData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = TaskData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserDeviceList请求参数结构体
      class DescribeUserDeviceListRequest < TencentCloud::Common::AbstractModel
        # @param DeviceIds: 设备Id列表
        # @type DeviceIds: Array

        attr_accessor :DeviceIds

        def initialize(deviceids=nil)
          @DeviceIds = deviceids
        end

        def deserialize(params)
          @DeviceIds = params['DeviceIds']
        end
      end

      # DescribeUserDeviceList返回参数结构体
      class DescribeUserDeviceListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeDeviceListData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDeviceListData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserDevice请求参数结构体
      class DescribeUserDeviceRequest < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备ID（从获取设备列表接口ListDevices中获取）
        # @type DeviceId: String

        attr_accessor :DeviceId

        def initialize(deviceid=nil)
          @DeviceId = deviceid
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
        end
      end

      # DescribeUserDevice返回参数结构体
      class DescribeUserDeviceResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeDeviceData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeDeviceData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVLPlan请求参数结构体
      class DescribeVLPlanRequest < TencentCloud::Common::AbstractModel
        # @param VLPlanId: <p>计划 ID</p>
        # @type VLPlanId: String

        attr_accessor :VLPlanId

        def initialize(vlplanid=nil)
          @VLPlanId = vlplanid
        end

        def deserialize(params)
          @VLPlanId = params['VLPlanId']
        end
      end

      # DescribeVLPlan返回参数结构体
      class DescribeVLPlanResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>视觉理解计划信息</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VLPlanInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VLPlanInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVLPlanResult请求参数结构体
      class DescribeVLPlanResultRequest < TencentCloud::Common::AbstractModel
        # @param VLPlanResultId: <p>分析结果 ID</p>
        # @type VLPlanResultId: String

        attr_accessor :VLPlanResultId

        def initialize(vlplanresultid=nil)
          @VLPlanResultId = vlplanresultid
        end

        def deserialize(params)
          @VLPlanResultId = params['VLPlanResultId']
        end
      end

      # DescribeVLPlanResult返回参数结构体
      class DescribeVLPlanResultResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>分析结果详情</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VLPlanResultDetailInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VLPlanResultDetailInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVLTemplate请求参数结构体
      class DescribeVLTemplateRequest < TencentCloud::Common::AbstractModel
        # @param VLTemplateId: <p>模板 ID</p>
        # @type VLTemplateId: String

        attr_accessor :VLTemplateId

        def initialize(vltemplateid=nil)
          @VLTemplateId = vltemplateid
        end

        def deserialize(params)
          @VLTemplateId = params['VLTemplateId']
        end
      end

      # DescribeVLTemplate返回参数结构体
      class DescribeVLTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>视觉理解模板信息</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VLTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VLTemplateInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询视频通道码率的返回结果列表
      class DescribeVideoBitRateList < TencentCloud::Common::AbstractModel
        # @param BitRates: 通道码率列表
        # @type BitRates: Array

        attr_accessor :BitRates

        def initialize(bitrates=nil)
          @BitRates = bitrates
        end

        def deserialize(params)
          unless params['BitRates'].nil?
            @BitRates = []
            params['BitRates'].each do |i|
              bitrateinfo_tmp = BitRateInfo.new
              bitrateinfo_tmp.deserialize(i)
              @BitRates << bitrateinfo_tmp
            end
          end
        end
      end

      # DescribeVideoBitRate请求参数结构体
      class DescribeVideoBitRateRequest < TencentCloud::Common::AbstractModel
        # @param ChannelIds: 通道ID列表
        # @type ChannelIds: Array

        attr_accessor :ChannelIds

        def initialize(channelids=nil)
          @ChannelIds = channelids
        end

        def deserialize(params)
          @ChannelIds = params['ChannelIds']
        end
      end

      # DescribeVideoBitRate返回参数结构体
      class DescribeVideoBitRateResponse < TencentCloud::Common::AbstractModel
        # @param Data: 无
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeVideoBitRateList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeVideoBitRateList.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取云录像下载URL返回的数据
      class DescribeVideoDownloadUrlData < TencentCloud::Common::AbstractModel
        # @param Url: 录像文件下载 URL
        # 注意：
        # URL 有效期是10分钟，过期后将拒绝访问，若需再用请重新获取
        # 录像文件下载采用分块传输编码，响应头Transfer-Encoding:chunked
        # 下载文件命名格式为{ChannelId}-{BeginTime}-{EndTime}.{FileType}
        # @type Url: String
        # @param ActualBeginTime: 实际下载录像的开始时间
        # 注意：当请求中指定IsRespActualTime参数为true时，才有该字段
        # @type ActualBeginTime: String
        # @param ActualEndTime: 实际下载录像的结束时间
        # 注意：当请求中指定IsRespActualTime参数为true时，才有该字段
        # @type ActualEndTime: String

        attr_accessor :Url, :ActualBeginTime, :ActualEndTime

        def initialize(url=nil, actualbegintime=nil, actualendtime=nil)
          @Url = url
          @ActualBeginTime = actualbegintime
          @ActualEndTime = actualendtime
        end

        def deserialize(params)
          @Url = params['Url']
          @ActualBeginTime = params['ActualBeginTime']
          @ActualEndTime = params['ActualEndTime']
        end
      end

      # DescribeVideoDownloadUrl请求参数结构体
      class DescribeVideoDownloadUrlRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道 ID
        # @type ChannelId: String
        # @param BeginTime: 下载的开始时间，UTC 秒数，开始和结束时间段最长为60分钟，且不能跨天。
        # 注意：实际下载的文件时长可能会大于该时段时长，通过指定IsRespActualTime参数可以获取实际下载的开始时间和结束时间。 原因是下载是TS切片对齐的，其目的也是为了保证用户下载数据的完整性，完全包含其指定的时间段。
        # @type BeginTime: String
        # @param EndTime: 下载的结束时间，UTC 秒数，开始和结束时间段最长为60分钟，且不能跨天。
        # 注意：实际下载的文件时长可能会大于该时段时长，通过指定IsRespActualTime参数可以获取实际下载的开始时间和结束时间。 原因是下载是TS切片对齐的，其目的也是为了保证用户下载数据的完整性，完全包含其指定的时间段。
        # @type EndTime: String
        # @param FileType: 文件格式，"mp4"：mp4格式，"ts"：ts文件格式
        # @type FileType: String
        # @param IsRespActualTime: 响应data中是否携带实际下载录像的开始时间与结束时间
        # @type IsRespActualTime: Boolean
        # @param IsInternal: 是否返回内网下载URL，默认是false，返回公网下载URL，true则返回内网下载URL
        # @type IsInternal: Boolean
        # @param Expires: 设置URL的有效期, 最小值是1秒, 最大值是86400秒, 不设置的话, 默认是600秒
        # @type Expires: Integer
        # @param IsSupportG711: 下载的MP4文件是否支持G711音频编码.
        # 注意: 如果云端录像中的音频编码为AAC, 那么下载的MP4默认是支持AAC编码的
        # 如果云端录像中的音频编码为G711且 IsSupportG711设置为true时, 下载的MP4是支持G711音频编码
        # 如果云端录像中的音频编码为G711且 IsSupportG711设置为false时, 下载的MP4是不支持G711音频编码
        # 该参数只对FileType为mp4才有效, 不设置的话, 默认是false
        # @type IsSupportG711: Boolean

        attr_accessor :ChannelId, :BeginTime, :EndTime, :FileType, :IsRespActualTime, :IsInternal, :Expires, :IsSupportG711

        def initialize(channelid=nil, begintime=nil, endtime=nil, filetype=nil, isrespactualtime=nil, isinternal=nil, expires=nil, issupportg711=nil)
          @ChannelId = channelid
          @BeginTime = begintime
          @EndTime = endtime
          @FileType = filetype
          @IsRespActualTime = isrespactualtime
          @IsInternal = isinternal
          @Expires = expires
          @IsSupportG711 = issupportg711
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @FileType = params['FileType']
          @IsRespActualTime = params['IsRespActualTime']
          @IsInternal = params['IsInternal']
          @Expires = params['Expires']
          @IsSupportG711 = params['IsSupportG711']
        end
      end

      # DescribeVideoDownloadUrl返回参数结构体
      class DescribeVideoDownloadUrlResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回的数据结构
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.DescribeVideoDownloadUrlData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DescribeVideoDownloadUrlData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVideoSnapshotConfig请求参数结构体
      class DescribeVideoSnapshotConfigRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: <p>截图配置Id</p>
        # @type ConfigId: String

        attr_accessor :ConfigId

        def initialize(configid=nil)
          @ConfigId = configid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
        end
      end

      # DescribeVideoSnapshotConfig返回参数结构体
      class DescribeVideoSnapshotConfigResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>截图配置详情结果</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VideoSnapshotConfigInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VideoSnapshotConfigInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVideoSnapshotTemplate请求参数结构体
      class DescribeVideoSnapshotTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>截图模板Id</p>
        # @type TemplateId: String

        attr_accessor :TemplateId

        def initialize(templateid=nil)
          @TemplateId = templateid
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
        end
      end

      # DescribeVideoSnapshotTemplate返回参数结构体
      class DescribeVideoSnapshotTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>截图模板详情</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VideoSnapshotTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VideoSnapshotTemplateInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 生效时段
      class EffectiveTime < TencentCloud::Common::AbstractModel
        # @param BeginTime: <p>开始时间</p><p>参数格式：hh:mm:ss</p>
        # @type BeginTime: String
        # @param EndTime: <p>结束时间</p><p>参数格式：hh:mm:ss</p>
        # @type EndTime: String
        # @param WeekDay: <p>重复周期： 1-周一 2-周二 3-周三 4-周四 5-周五 6-周六 7-周日</p><p>取值范围：[1, 7]</p>
        # @type WeekDay: Integer

        attr_accessor :BeginTime, :EndTime, :WeekDay

        def initialize(begintime=nil, endtime=nil, weekday=nil)
          @BeginTime = begintime
          @EndTime = endtime
          @WeekDay = weekday
        end

        def deserialize(params)
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @WeekDay = params['WeekDay']
        end
      end

      # 抓拍结果信息
      class GBDeviceSnapInfo < TencentCloud::Common::AbstractModel
        # @param FileName: 文件名称
        # @type FileName: String
        # @param DownloadUrl: 下载地址，空值表示存储图片过期
        # @type DownloadUrl: String
        # @param ImageSize: 图片大小，单位B
        # @type ImageSize: Integer
        # @param CreatedTime: 文件的创建时间
        # @type CreatedTime: String
        # @param ReceivedTime: 图片的接收时间
        # @type ReceivedTime: String
        # @param PreviewUrl: 预览地址，空值表示存储图片过期
        # @type PreviewUrl: String
        # @param SessionId: 国标信令会话ID，同时对应控制设备抓拍 ( ControlDeviceSnapshot )接口返回的request_id
        # @type SessionId: String

        attr_accessor :FileName, :DownloadUrl, :ImageSize, :CreatedTime, :ReceivedTime, :PreviewUrl, :SessionId

        def initialize(filename=nil, downloadurl=nil, imagesize=nil, createdtime=nil, receivedtime=nil, previewurl=nil, sessionid=nil)
          @FileName = filename
          @DownloadUrl = downloadurl
          @ImageSize = imagesize
          @CreatedTime = createdtime
          @ReceivedTime = receivedtime
          @PreviewUrl = previewurl
          @SessionId = sessionid
        end

        def deserialize(params)
          @FileName = params['FileName']
          @DownloadUrl = params['DownloadUrl']
          @ImageSize = params['ImageSize']
          @CreatedTime = params['CreatedTime']
          @ReceivedTime = params['ReceivedTime']
          @PreviewUrl = params['PreviewUrl']
          @SessionId = params['SessionId']
        end
      end

      # ISUP智能安全接入 API返回数据
      class ISAPIOutputData < TencentCloud::Common::AbstractModel
        # @param OutputData: 输出参数
        # @type OutputData: String

        attr_accessor :OutputData

        def initialize(outputdata=nil)
          @OutputData = outputdata
        end

        def deserialize(params)
          @OutputData = params['OutputData']
        end
      end

      # 图片场景配置
      class ImageSceneInfo < TencentCloud::Common::AbstractModel
        # @param Type: <p>截图类型</p><p>枚举值：</p><ul><li>1：实时截帧</li><li>2：低频截帧</li></ul>
        # @type Type: Integer
        # @param Interval: <p>截帧频率</p><p>Type=1时取值[5, 180]秒，Type=2时取值[30, 36000]秒</p>
        # @type Interval: Integer
        # @param MultiMode: <p>多张截图模式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MultiMode: :class:`Tencentcloud::Iss.v20230517.models.MultiSnapshotMode`

        attr_accessor :Type, :Interval, :MultiMode

        def initialize(type=nil, interval=nil, multimode=nil)
          @Type = type
          @Interval = interval
          @MultiMode = multimode
        end

        def deserialize(params)
          @Type = params['Type']
          @Interval = params['Interval']
          unless params['MultiMode'].nil?
            @MultiMode = MultiSnapshotMode.new
            @MultiMode.deserialize(params['MultiMode'])
          end
        end
      end

      # 图片下载URL信息
      class ImageUrlInfo < TencentCloud::Common::AbstractModel
        # @param ImageId: <p>图片Id</p>
        # @type ImageId: String
        # @param ImageUrl: <p>图片Url</p>
        # @type ImageUrl: String
        # @param ErrorMessage: <p>错误信息</p><p>说明获取图片url失败的原因</p>
        # @type ErrorMessage: String

        attr_accessor :ImageId, :ImageUrl, :ErrorMessage

        def initialize(imageid=nil, imageurl=nil, errormessage=nil)
          @ImageId = imageid
          @ImageUrl = imageurl
          @ErrorMessage = errormessage
        end

        def deserialize(params)
          @ImageId = params['ImageId']
          @ImageUrl = params['ImageUrl']
          @ErrorMessage = params['ErrorMessage']
        end
      end

      # 生命周期，云文件生命周期设置，管理文件冷、热存储的时间
      class LifeCycleData < TencentCloud::Common::AbstractModel
        # @param Transition: 云文件热存储时长，单位天，最小1天，最大3650天
        # @type Transition: Integer
        # @param Expiration: 云文件冷存储时长， 单位天，0表示不设置，设置时最小60天，Expiration字段加Transition字段不超过3650天
        # @type Expiration: Integer

        attr_accessor :Transition, :Expiration

        def initialize(transition=nil, expiration=nil)
          @Transition = transition
          @Expiration = expiration
        end

        def deserialize(params)
          @Transition = params['Transition']
          @Expiration = params['Expiration']
        end
      end

      # 获取设备列表的响应
      class ListDeviceInfo < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备 ID
        # @type DeviceId: String
        # @param Code: 设备编码
        # @type Code: String
        # @param Status: 设备状态。0:未注册，1:在线，2:离线，3:禁用
        # @type Status: Integer
        # @param TransportProtocol: 设备流传输协议。1:UDP,2:TCP
        # @type TransportProtocol: Integer
        # @param Name: 设备名称
        # @type Name: String
        # @param Type: 设备类型。1:IPC,2:NVR
        # @type Type: Integer
        # @param Password: 设备密码
        # @type Password: String
        # @param Description: 描述
        # @type Description: String
        # @param ClusterId: 设备接入服务节点 ID
        # @type ClusterId: String
        # @param ClusterName: 服务节点名称
        # @type ClusterName: String
        # @param AccessProtocol: 接入协议。1:RTMP,2:GB,3:GW
        # @type AccessProtocol: Integer
        # @param OrganizationId: 设备所属组织 ID
        # @type OrganizationId: String
        # @param ChannelNum: 通道数量
        # @type ChannelNum: Integer

        attr_accessor :DeviceId, :Code, :Status, :TransportProtocol, :Name, :Type, :Password, :Description, :ClusterId, :ClusterName, :AccessProtocol, :OrganizationId, :ChannelNum

        def initialize(deviceid=nil, code=nil, status=nil, transportprotocol=nil, name=nil, type=nil, password=nil, description=nil, clusterid=nil, clustername=nil, accessprotocol=nil, organizationid=nil, channelnum=nil)
          @DeviceId = deviceid
          @Code = code
          @Status = status
          @TransportProtocol = transportprotocol
          @Name = name
          @Type = type
          @Password = password
          @Description = description
          @ClusterId = clusterid
          @ClusterName = clustername
          @AccessProtocol = accessprotocol
          @OrganizationId = organizationid
          @ChannelNum = channelnum
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Code = params['Code']
          @Status = params['Status']
          @TransportProtocol = params['TransportProtocol']
          @Name = params['Name']
          @Type = params['Type']
          @Password = params['Password']
          @Description = params['Description']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @AccessProtocol = params['AccessProtocol']
          @OrganizationId = params['OrganizationId']
          @ChannelNum = params['ChannelNum']
        end
      end

      # ListDeviceSnapshots请求参数结构体
      class ListDeviceSnapshotsRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道ID
        # @type ChannelId: String
        # @param DeviceId: 设备ID（该字段暂不生效）
        # @type DeviceId: String
        # @param Start: 查询开始时间，默认查询当天
        # @type Start: Integer
        # @param End: 查询结束时间，默认查询当天
        # @type End: Integer
        # @param PageNumber: 分页页码，默认1
        # @type PageNumber: Integer
        # @param PageSize: 分页大小，默认200，最大2000
        # @type PageSize: Integer

        attr_accessor :ChannelId, :DeviceId, :Start, :End, :PageNumber, :PageSize

        def initialize(channelid=nil, deviceid=nil, start=nil, _end=nil, pagenumber=nil, pagesize=nil)
          @ChannelId = channelid
          @DeviceId = deviceid
          @Start = start
          @End = _end
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @DeviceId = params['DeviceId']
          @Start = params['Start']
          @End = params['End']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListDeviceSnapshots返回参数结构体
      class ListDeviceSnapshotsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 抓拍结果信息列表
        # @type Data: Array
        # @param TotalCount: 抓拍结果总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :TotalCount, :RequestId

        def initialize(data=nil, totalcount=nil, requestid=nil)
          @Data = data
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              gbdevicesnapinfo_tmp = GBDeviceSnapInfo.new
              gbdevicesnapinfo_tmp.deserialize(i)
              @Data << gbdevicesnapinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # ListDevices请求参数结构体
      class ListDevicesRequest < TencentCloud::Common::AbstractModel
        # @param OrganizationId: 组织ID
        # @type OrganizationId: String
        # @param IsContainSubLevel: 是否获取当前层级及子层级的设备列表，默认false
        # @type IsContainSubLevel: Boolean
        # @param IsContainUser: 是否包含当前用户已关联的设备，默认false
        # @type IsContainUser: Boolean
        # @param AccessProtocol: 设备接入协议。1:RTMP，2:GB，3:GW，4:IVCP(私有协议)
        # @type AccessProtocol: Integer
        # @param Type: 设备类型。1:IPC，2:NVR
        # @type Type: Integer
        # @param Status: 设备状态。0:未注册，1:在线，2:离线，3:禁用
        # @type Status: Integer
        # @param ClusterId: 服务节点ID
        # @type ClusterId: String
        # @param Keyword: 模糊搜索设备的关键字
        # @type Keyword: String
        # @param CurrentUin: 当前用户Uin
        # @type CurrentUin: Integer
        # @param PageNumber: 页码，默认为1。
        # @type PageNumber: Integer
        # @param PageSize: 每页数量，默认为20，单页最大10000条
        # @type PageSize: Integer

        attr_accessor :OrganizationId, :IsContainSubLevel, :IsContainUser, :AccessProtocol, :Type, :Status, :ClusterId, :Keyword, :CurrentUin, :PageNumber, :PageSize

        def initialize(organizationid=nil, iscontainsublevel=nil, iscontainuser=nil, accessprotocol=nil, type=nil, status=nil, clusterid=nil, keyword=nil, currentuin=nil, pagenumber=nil, pagesize=nil)
          @OrganizationId = organizationid
          @IsContainSubLevel = iscontainsublevel
          @IsContainUser = iscontainuser
          @AccessProtocol = accessprotocol
          @Type = type
          @Status = status
          @ClusterId = clusterid
          @Keyword = keyword
          @CurrentUin = currentuin
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @OrganizationId = params['OrganizationId']
          @IsContainSubLevel = params['IsContainSubLevel']
          @IsContainUser = params['IsContainUser']
          @AccessProtocol = params['AccessProtocol']
          @Type = params['Type']
          @Status = params['Status']
          @ClusterId = params['ClusterId']
          @Keyword = params['Keyword']
          @CurrentUin = params['CurrentUin']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListDevices返回参数结构体
      class ListDevicesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 设备列表详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param TotalCount: 设备总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :TotalCount, :RequestId

        def initialize(data=nil, totalcount=nil, requestid=nil)
          @Data = data
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              listdeviceinfo_tmp = ListDeviceInfo.new
              listdeviceinfo_tmp.deserialize(i)
              @Data << listdeviceinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 用户禁止播流的通道列表返回数据
      class ListForbidplayChannelsData < TencentCloud::Common::AbstractModel
        # @param PageNumber: 第几页
        # @type PageNumber: Integer
        # @param PageSize: 当前页的设备数量
        # @type PageSize: Integer
        # @param TotalCount: 本次查询的设备通道总数
        # @type TotalCount: Integer
        # @param List: 设备通道信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type List: Array

        attr_accessor :PageNumber, :PageSize, :TotalCount, :List

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, list=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @List = list
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              channelattrinfo_tmp = ChannelAttrInfo.new
              channelattrinfo_tmp.deserialize(i)
              @List << channelattrinfo_tmp
            end
          end
        end
      end

      # 组织目录下的未添加到实时上云计划中的通道数量返回数据
      class ListOrganizationChannelNumbersData < TencentCloud::Common::AbstractModel
        # @param TotalCount: 组织下通道总数
        # @type TotalCount: Integer
        # @param NotInPlanCount: 组织下未添加到计划的通道总数
        # @type NotInPlanCount: Integer

        attr_accessor :TotalCount, :NotInPlanCount

        def initialize(totalcount=nil, notinplancount=nil)
          @TotalCount = totalcount
          @NotInPlanCount = notinplancount
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @NotInPlanCount = params['NotInPlanCount']
        end
      end

      # ListOrganizationChannelNumbers请求参数结构体
      class ListOrganizationChannelNumbersRequest < TencentCloud::Common::AbstractModel
        # @param OrganizationId: 组织ID，json数组格式，最多一次支持10个组织
        # @type OrganizationId: Array

        attr_accessor :OrganizationId

        def initialize(organizationid=nil)
          @OrganizationId = organizationid
        end

        def deserialize(params)
          @OrganizationId = params['OrganizationId']
        end
      end

      # ListOrganizationChannelNumbers返回参数结构体
      class ListOrganizationChannelNumbersResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListOrganizationChannelNumbersData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListOrganizationChannelNumbersData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询组织目录下的通道列表返回数据
      class ListOrganizationChannelsData < TencentCloud::Common::AbstractModel
        # @param PageNumber: 第几页
        # @type PageNumber: Integer
        # @param PageSize: 当前页的设备数量
        # @type PageSize: Integer
        # @param TotalCount: 本次查询的设备通道总数
        # @type TotalCount: Integer
        # @param List: 设备通道信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type List: Array

        attr_accessor :PageNumber, :PageSize, :TotalCount, :List

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, list=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @List = list
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              organizationchannelinfo_tmp = OrganizationChannelInfo.new
              organizationchannelinfo_tmp.deserialize(i)
              @List << organizationchannelinfo_tmp
            end
          end
        end
      end

      # ListOrganizationChannels请求参数结构体
      class ListOrganizationChannelsRequest < TencentCloud::Common::AbstractModel
        # @param OrganizationId: 组织ID
        # @type OrganizationId: String
        # @param PageSize: 每页最大数量
        # @type PageSize: Integer
        # @param PageNumber: 第几页
        # @type PageNumber: Integer
        # @param DeviceName: 查询条件，则按照设备名称查询
        # 查询条件同时只有一个生效。长度不超过32字节
        # @type DeviceName: String
        # @param ChannelName: 查询条件，则按照通道名称查询
        # 查询条件同时只有一个生效。长度不超过32字节
        # @type ChannelName: String

        attr_accessor :OrganizationId, :PageSize, :PageNumber, :DeviceName, :ChannelName

        def initialize(organizationid=nil, pagesize=nil, pagenumber=nil, devicename=nil, channelname=nil)
          @OrganizationId = organizationid
          @PageSize = pagesize
          @PageNumber = pagenumber
          @DeviceName = devicename
          @ChannelName = channelname
        end

        def deserialize(params)
          @OrganizationId = params['OrganizationId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @DeviceName = params['DeviceName']
          @ChannelName = params['ChannelName']
        end
      end

      # ListOrganizationChannels返回参数结构体
      class ListOrganizationChannelsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListOrganizationChannelsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListOrganizationChannelsData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询录像上云计划列表返回数据
      class ListRecordBackupPlanData < TencentCloud::Common::AbstractModel
        # @param PlanId: 录像上云计划ID
        # @type PlanId: String
        # @param PlanName: 录像上云计划名称
        # @type PlanName: String
        # @param TemplateId: 录像上云模板ID
        # @type TemplateId: String
        # @param Describe: 录像上云计划描述
        # @type Describe: String
        # @param LifeCycle: 云文件生命周期
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param Status: 录像上云计划状态，1:正常使用中，0:删除中，无法使用
        # @type Status: Integer
        # @param ChannelCount: 通道数量
        # @type ChannelCount: Integer
        # @param CreateAt: 创建时间
        # @type CreateAt: String
        # @param UpdateAt: 修改时间
        # @type UpdateAt: String

        attr_accessor :PlanId, :PlanName, :TemplateId, :Describe, :LifeCycle, :Status, :ChannelCount, :CreateAt, :UpdateAt

        def initialize(planid=nil, planname=nil, templateid=nil, describe=nil, lifecycle=nil, status=nil, channelcount=nil, createat=nil, updateat=nil)
          @PlanId = planid
          @PlanName = planname
          @TemplateId = templateid
          @Describe = describe
          @LifeCycle = lifecycle
          @Status = status
          @ChannelCount = channelcount
          @CreateAt = createat
          @UpdateAt = updateat
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          @PlanName = params['PlanName']
          @TemplateId = params['TemplateId']
          @Describe = params['Describe']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          @Status = params['Status']
          @ChannelCount = params['ChannelCount']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
        end
      end

      # 查询录像上云计划关联通道的返回数据
      class ListRecordBackupPlanDevicesData < TencentCloud::Common::AbstractModel
        # @param PageNumber: 第几页
        # @type PageNumber: Integer
        # @param PageSize: 当前页的设备数量
        # @type PageSize: Integer
        # @param TotalCount: 本次查询的设备通道总数
        # @type TotalCount: Integer
        # @param List: 设备通道信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type List: Array

        attr_accessor :PageNumber, :PageSize, :TotalCount, :List

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, list=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @List = list
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              recordplanchannelinfo_tmp = RecordPlanChannelInfo.new
              recordplanchannelinfo_tmp.deserialize(i)
              @List << recordplanchannelinfo_tmp
            end
          end
        end
      end

      # ListRecordBackupPlanDevices请求参数结构体
      class ListRecordBackupPlanDevicesRequest < TencentCloud::Common::AbstractModel
        # @param PlanId: 录像计划ID（从查询录像上云计划列表接口ListRecordBackupPlans中获取）
        # @type PlanId: String
        # @param DeviceName: 按照设备名称查询（为空时，不参考该参数）
        # @type DeviceName: String
        # @param ChannelName: 按照通道名称查询（为空时，不参考该参数）
        # @type ChannelName: String
        # @param OrganizationName: 按照组织名称查询（为空时，不参考该参数）
        # @type OrganizationName: String
        # @param PageSize: 每页最大数量
        # @type PageSize: Integer
        # @param PageNumber: 分页页数
        # @type PageNumber: Integer

        attr_accessor :PlanId, :DeviceName, :ChannelName, :OrganizationName, :PageSize, :PageNumber

        def initialize(planid=nil, devicename=nil, channelname=nil, organizationname=nil, pagesize=nil, pagenumber=nil)
          @PlanId = planid
          @DeviceName = devicename
          @ChannelName = channelname
          @OrganizationName = organizationname
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          @DeviceName = params['DeviceName']
          @ChannelName = params['ChannelName']
          @OrganizationName = params['OrganizationName']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # ListRecordBackupPlanDevices返回参数结构体
      class ListRecordBackupPlanDevicesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListRecordBackupPlanDevicesData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListRecordBackupPlanDevicesData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ListRecordBackupPlans请求参数结构体
      class ListRecordBackupPlansRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ListRecordBackupPlans返回参数结构体
      class ListRecordBackupPlansResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              listrecordbackupplandata_tmp = ListRecordBackupPlanData.new
              listrecordbackupplandata_tmp.deserialize(i)
              @Data << listrecordbackupplandata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询录像上云模板列表返回数据
      class ListRecordBackupTemplatesData < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板ID</p>
        # @type TemplateId: String
        # @param TemplateName: <p>模板名称</p>
        # @type TemplateName: String
        # @param TimeSections: <p>上云时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type TimeSections: Array
        # @param DevTimeSections: <p>录像时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type DevTimeSections: Array
        # @param Scale: <p>上云倍速（支持1，2，4倍速）</p>
        # @type Scale: Integer
        # @param CreateAt: <p>创建时间</p>
        # @type CreateAt: String
        # @param UpdateAt: <p>更新时间</p>
        # @type UpdateAt: String
        # @param DayOffset: <p>周期偏移量，默认1，表示拉去昨天的，0表示拉去今天的，3表示拉去前天的</p>
        # @type DayOffset: Integer

        attr_accessor :TemplateId, :TemplateName, :TimeSections, :DevTimeSections, :Scale, :CreateAt, :UpdateAt, :DayOffset

        def initialize(templateid=nil, templatename=nil, timesections=nil, devtimesections=nil, scale=nil, createat=nil, updateat=nil, dayoffset=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @TimeSections = timesections
          @DevTimeSections = devtimesections
          @Scale = scale
          @CreateAt = createat
          @UpdateAt = updateat
          @DayOffset = dayoffset
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          unless params['TimeSections'].nil?
            @TimeSections = []
            params['TimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @TimeSections << recordtemplatetimesections_tmp
            end
          end
          unless params['DevTimeSections'].nil?
            @DevTimeSections = []
            params['DevTimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @DevTimeSections << recordtemplatetimesections_tmp
            end
          end
          @Scale = params['Scale']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
          @DayOffset = params['DayOffset']
        end
      end

      # ListRecordBackupTemplates请求参数结构体
      class ListRecordBackupTemplatesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ListRecordBackupTemplates返回参数结构体
      class ListRecordBackupTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              listrecordbackuptemplatesdata_tmp = ListRecordBackupTemplatesData.new
              listrecordbackuptemplatesdata_tmp.deserialize(i)
              @Data << listrecordbackuptemplatesdata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 用户下所有实时上云计划中的通道id列表返回数据
      class ListRecordPlanChannelsData < TencentCloud::Common::AbstractModel
        # @param List: 用户所有计划下通道id，存在通道是为数组格式，不存在时，字段数据为空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type List: Array

        attr_accessor :List

        def initialize(list=nil)
          @List = list
        end

        def deserialize(params)
          @List = params['List']
        end
      end

      # ListRecordPlanChannels请求参数结构体
      class ListRecordPlanChannelsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ListRecordPlanChannels返回参数结构体
      class ListRecordPlanChannelsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListRecordPlanChannelsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListRecordPlanChannelsData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 云计划下的设备通道列表返回数据
      class ListRecordPlanDevicesData < TencentCloud::Common::AbstractModel
        # @param PageNumber: 第几页
        # @type PageNumber: Integer
        # @param PageSize: 当前页的设备数量
        # @type PageSize: Integer
        # @param TotalCount: 本次查询的设备通道总数
        # @type TotalCount: Integer
        # @param List: 设备通道信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type List: Array

        attr_accessor :PageNumber, :PageSize, :TotalCount, :List

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, list=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @List = list
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              recordplanchannelinfo_tmp = RecordPlanChannelInfo.new
              recordplanchannelinfo_tmp.deserialize(i)
              @List << recordplanchannelinfo_tmp
            end
          end
        end
      end

      # ListRecordPlanDevices请求参数结构体
      class ListRecordPlanDevicesRequest < TencentCloud::Common::AbstractModel
        # @param PlanId: 上云计划ID
        # @type PlanId: String
        # @param PageSize: 每页最大数量
        # @type PageSize: Integer
        # @param PageNumber: 第几页
        # @type PageNumber: Integer
        # @param DeviceName: 按照设备名称查询，为空时，不参考该参数
        # 通道名称、设备名称、组织名称同时只有一个有效，如果同时多个字段有值，按照通道名称、设备名称、组织名称的优先级顺序查询，如果都为空，则全量查询。长度不超过32字节
        # @type DeviceName: String
        # @param ChannelName: 按照通道名称查询，为空时，不参考该参数
        # 通道名称、设备名称、组织名称同时只有一个有效，如果同时多个字段有值，按照通道名称、设备名称、组织名称的优先级顺序查询，如果都为空，则全量查询。长度不超过32字节
        # @type ChannelName: String
        # @param OrganizationName: 按照组织名称查询|，为空时，不参考该参数
        # 通道名称、设备名称、组织名称同时只有一个有效，如果同时多个字段有值，按照通道名称、设备名称、组织名称的优先级顺序查询，如果都为空，则全量查询。长度不超过32字节
        # @type OrganizationName: String

        attr_accessor :PlanId, :PageSize, :PageNumber, :DeviceName, :ChannelName, :OrganizationName

        def initialize(planid=nil, pagesize=nil, pagenumber=nil, devicename=nil, channelname=nil, organizationname=nil)
          @PlanId = planid
          @PageSize = pagesize
          @PageNumber = pagenumber
          @DeviceName = devicename
          @ChannelName = channelname
          @OrganizationName = organizationname
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @DeviceName = params['DeviceName']
          @ChannelName = params['ChannelName']
          @OrganizationName = params['OrganizationName']
        end
      end

      # ListRecordPlanDevices返回参数结构体
      class ListRecordPlanDevicesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListRecordPlanDevicesData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListRecordPlanDevicesData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ListRecordPlans请求参数结构体
      class ListRecordPlansRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ListRecordPlans返回参数结构体
      class ListRecordPlansResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果，存在计划时，为Json数组格式，不存在计划时，字段数据为空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              recordplanbaseinfo_tmp = RecordPlanBaseInfo.new
              recordplanbaseinfo_tmp.deserialize(i)
              @Data << recordplanbaseinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ListRecordRetrieveTasks请求参数结构体
      class ListRecordRetrieveTasksRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ListRecordRetrieveTasks返回参数结构体
      class ListRecordRetrieveTasksResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              recordretrievetaskdetailsinfo_tmp = RecordRetrieveTaskDetailsInfo.new
              recordretrievetaskdetailsinfo_tmp.deserialize(i)
              @Data << recordretrievetaskdetailsinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ListRecordTemplates请求参数结构体
      class ListRecordTemplatesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ListRecordTemplates返回参数结构体
      class ListRecordTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果，存在模板时，为Json数组格式，不存在模板时，字段数据为空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              recordtemplateinfo_tmp = RecordTemplateInfo.new
              recordtemplateinfo_tmp.deserialize(i)
              @Data << recordtemplateinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 列举子任务列表
      class ListSubTasksData < TencentCloud::Common::AbstractModel
        # @param List: 子任务列表
        # @type List: Array
        # @param TotalCount: 子任务数量
        # @type TotalCount: Integer

        attr_accessor :List, :TotalCount

        def initialize(list=nil, totalcount=nil)
          @List = list
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              subtaskdata_tmp = SubTaskData.new
              subtaskdata_tmp.deserialize(i)
              @List << subtaskdata_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # ListSubTasks请求参数结构体
      class ListSubTasksRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 复杂任务ID
        # @type TaskId: String
        # @param PageNumber: 页码，默认为1
        # @type PageNumber: Integer
        # @param PageSize: 每页数量，默认为10
        # @type PageSize: Integer
        # @param Status: 默认不对该字段进行筛选，否则根据任务状态进行筛选。状态码：1-NEW，2-RUNNING，3-COMPLETED，4-FAILED
        # @type Status: Integer

        attr_accessor :TaskId, :PageNumber, :PageSize, :Status

        def initialize(taskid=nil, pagenumber=nil, pagesize=nil, status=nil)
          @TaskId = taskid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Status = status
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Status = params['Status']
        end
      end

      # ListSubTasks返回参数结构体
      class ListSubTasksResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListSubTasksData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListSubTasksData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询任务列表
      class ListTasksData < TencentCloud::Common::AbstractModel
        # @param List: 任务列表
        # @type List: Array
        # @param TotalCount: 任务数量
        # @type TotalCount: Integer

        attr_accessor :List, :TotalCount

        def initialize(list=nil, totalcount=nil)
          @List = list
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              taskdata_tmp = TaskData.new
              taskdata_tmp.deserialize(i)
              @List << taskdata_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # ListTasks请求参数结构体
      class ListTasksRequest < TencentCloud::Common::AbstractModel
        # @param PageNumber: 页码，默认为1
        # @type PageNumber: Integer
        # @param PageSize: 每页数量，默认为20
        # @type PageSize: Integer
        # @param Operation: 默认不根据该字段进行筛选，否则根据设备操作类型进行筛选，目前值有：BatchDeleteUserDevice，BatchDisableDevice，BatchEnableDevice，
        # BatchUpgradeDevice，
        # BatchResetDevice,
        # BatchRebootDevice,
        # BatchRefreshDeviceChannel
        # @type Operation: String
        # @param Status: 默认不根据该字段进行筛选，否则根据任务状态进行筛选。状态码：1-未执行，2-执行中，3-完成，4-取消
        # @type Status: Integer
        # @param BeginTime: 开始时间
        # @type BeginTime: Integer
        # @param EndTime: 结束时间
        # @type EndTime: Integer

        attr_accessor :PageNumber, :PageSize, :Operation, :Status, :BeginTime, :EndTime

        def initialize(pagenumber=nil, pagesize=nil, operation=nil, status=nil, begintime=nil, endtime=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Operation = operation
          @Status = status
          @BeginTime = begintime
          @EndTime = endtime
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Operation = params['Operation']
          @Status = params['Status']
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
        end
      end

      # ListTasks返回参数结构体
      class ListTasksResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListTasksData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListTasksData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ListVLPlanResults请求参数结构体
      class ListVLPlanResultsRequest < TencentCloud::Common::AbstractModel
        # @param Start: <p>开始时间戳（秒），不早于 30 天前</p>
        # @type Start: Integer
        # @param End: <p>结束时间戳（秒），不超过当前时间，时间范围不超过 30 天</p>
        # @type End: Integer
        # @param VLPlanId: <p>分析计划 ID，不传则查询所有计划的结果</p>
        # @type VLPlanId: String
        # @param ChannelIds: <p>通道 ID 列表，支持多值（英文逗号分隔），不传则查询所有通道的结果</p>
        # @type ChannelIds: Array
        # @param PageNumber: <p>页码，默认 1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认 20，最大 200</p>
        # @type PageSize: Integer
        # @param AnalysisMode: <p>分析模式</p><p>枚举值：</p><ul><li>image： 图片模式</li><li>video： 视频模式</li></ul>
        # @type AnalysisMode: String

        attr_accessor :Start, :End, :VLPlanId, :ChannelIds, :PageNumber, :PageSize, :AnalysisMode

        def initialize(start=nil, _end=nil, vlplanid=nil, channelids=nil, pagenumber=nil, pagesize=nil, analysismode=nil)
          @Start = start
          @End = _end
          @VLPlanId = vlplanid
          @ChannelIds = channelids
          @PageNumber = pagenumber
          @PageSize = pagesize
          @AnalysisMode = analysismode
        end

        def deserialize(params)
          @Start = params['Start']
          @End = params['End']
          @VLPlanId = params['VLPlanId']
          @ChannelIds = params['ChannelIds']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @AnalysisMode = params['AnalysisMode']
        end
      end

      # ListVLPlanResults返回参数结构体
      class ListVLPlanResultsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>结果列表</p>
        # @type Data: Array
        # @param TotalCount: <p>总数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :TotalCount, :RequestId

        def initialize(data=nil, totalcount=nil, requestid=nil)
          @Data = data
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              vlplanresultinfo_tmp = VLPlanResultInfo.new
              vlplanresultinfo_tmp.deserialize(i)
              @Data << vlplanresultinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # ListVLPlans请求参数结构体
      class ListVLPlansRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>计划名称，精确匹配</p>
        # @type Name: String
        # @param PageNumber: <p>页码，默认 1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认 20，最大 200</p>
        # @type PageSize: Integer

        attr_accessor :Name, :PageNumber, :PageSize

        def initialize(name=nil, pagenumber=nil, pagesize=nil)
          @Name = name
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @Name = params['Name']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListVLPlans返回参数结构体
      class ListVLPlansResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>计划列表</p>
        # @type Data: Array
        # @param TotalCount: <p>总数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :TotalCount, :RequestId

        def initialize(data=nil, totalcount=nil, requestid=nil)
          @Data = data
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              vlplaninfo_tmp = VLPlanInfo.new
              vlplaninfo_tmp.deserialize(i)
              @Data << vlplaninfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # ListVLTemplates请求参数结构体
      class ListVLTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>模板名称，精确匹配</p>
        # @type Name: String
        # @param AnalysisMode: <p>分析模式过滤，image / video</p>
        # @type AnalysisMode: String
        # @param CaptureType: <p>截图类型过滤（仅 AnalysisMode=image 时生效）：realtime / low</p>
        # @type CaptureType: String
        # @param PageNumber: <p>页码，默认 1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认 20，最大 200</p>
        # @type PageSize: Integer

        attr_accessor :Name, :AnalysisMode, :CaptureType, :PageNumber, :PageSize

        def initialize(name=nil, analysismode=nil, capturetype=nil, pagenumber=nil, pagesize=nil)
          @Name = name
          @AnalysisMode = analysismode
          @CaptureType = capturetype
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @Name = params['Name']
          @AnalysisMode = params['AnalysisMode']
          @CaptureType = params['CaptureType']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListVLTemplates返回参数结构体
      class ListVLTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>模板列表</p>
        # @type Data: Array
        # @param TotalCount: <p>总数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :TotalCount, :RequestId

        def initialize(data=nil, totalcount=nil, requestid=nil)
          @Data = data
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              vltemplateinfo_tmp = VLTemplateInfo.new
              vltemplateinfo_tmp.deserialize(i)
              @Data << vltemplateinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 本地录像下载任务列表
      class ListVideoDownloadTaskData < TencentCloud::Common::AbstractModel
        # @param List: 任务列表
        # @type List: Array
        # @param TotalCount: 任务总数
        # @type TotalCount: Integer

        attr_accessor :List, :TotalCount

        def initialize(list=nil, totalcount=nil)
          @List = list
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              videodownloadtask_tmp = VideoDownloadTask.new
              videodownloadtask_tmp.deserialize(i)
              @List << videodownloadtask_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # ListVideoDownloadTask请求参数结构体
      class ListVideoDownloadTaskRequest < TencentCloud::Common::AbstractModel
        # @param DeviceName: 设备名称，用于模糊搜索
        # @type DeviceName: String
        # @param ChannelName: 通道名称，用于模糊搜索
        # @type ChannelName: String
        # @param Status: 任务状态（0：准备中，1：执行中，2：已完成，3：失败）
        # @type Status: Integer
        # @param SortRule: 排序规则（仅支持 StartTime，倒序为-StartTime）
        # @type SortRule: String
        # @param WithPreviewUrl: 响应是否携带预览地址(0:不携带；1:携带)
        # @type WithPreviewUrl: Integer
        # @param PageNumber: 分页页数
        # @type PageNumber: Integer
        # @param PageSize: 分页大小
        # @type PageSize: Integer
        # @param DownloadTaskId: 下载任务 ID
        # @type DownloadTaskId: String
        # @param UrlExpires: 下载地址过期时间，单位秒，最大为 1 天， 86400秒
        # @type UrlExpires: Integer
        # @param Date: 任务日期，默认当天
        # @type Date: String

        attr_accessor :DeviceName, :ChannelName, :Status, :SortRule, :WithPreviewUrl, :PageNumber, :PageSize, :DownloadTaskId, :UrlExpires, :Date

        def initialize(devicename=nil, channelname=nil, status=nil, sortrule=nil, withpreviewurl=nil, pagenumber=nil, pagesize=nil, downloadtaskid=nil, urlexpires=nil, date=nil)
          @DeviceName = devicename
          @ChannelName = channelname
          @Status = status
          @SortRule = sortrule
          @WithPreviewUrl = withpreviewurl
          @PageNumber = pagenumber
          @PageSize = pagesize
          @DownloadTaskId = downloadtaskid
          @UrlExpires = urlexpires
          @Date = date
        end

        def deserialize(params)
          @DeviceName = params['DeviceName']
          @ChannelName = params['ChannelName']
          @Status = params['Status']
          @SortRule = params['SortRule']
          @WithPreviewUrl = params['WithPreviewUrl']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @DownloadTaskId = params['DownloadTaskId']
          @UrlExpires = params['UrlExpires']
          @Date = params['Date']
        end
      end

      # ListVideoDownloadTask返回参数结构体
      class ListVideoDownloadTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: 本地录像下载任务列表
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListVideoDownloadTaskData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListVideoDownloadTaskData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 截图结果列表信息
      class ListVideoSnapshotResultData < TencentCloud::Common::AbstractModel
        # @param List: <p>截图信息列表</p>
        # @type List: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param PageNumber: <p>页码</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数目</p>
        # @type PageSize: Integer

        attr_accessor :List, :TotalCount, :PageNumber, :PageSize

        def initialize(list=nil, totalcount=nil, pagenumber=nil, pagesize=nil)
          @List = list
          @TotalCount = totalcount
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              videosnapshotinfo_tmp = VideoSnapshotInfo.new
              videosnapshotinfo_tmp.deserialize(i)
              @List << videosnapshotinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListVideoSnapshotResult请求参数结构体
      class ListVideoSnapshotResultRequest < TencentCloud::Common::AbstractModel
        # @param BeginTime: <p>开始时间</p><p>单位：秒</p>
        # @type BeginTime: Integer
        # @param EndTime: <p>结束时间</p><p>单位：秒</p>
        # @type EndTime: Integer
        # @param ConfigId: <p>截图配置Id</p>
        # @type ConfigId: String
        # @param ChannelId: <p>通道Id</p>
        # @type ChannelId: String
        # @param Type: <p>截图类型</p><p>枚举值：</p><ul><li>1： 实时截帧</li><li>2： 低频截帧</li></ul>
        # @type Type: Integer
        # @param ImageUrlExpires: <p>图片URL有效期，单位：秒</p><p>取值范围：[60, 86400]</p><p>默认值：600</p>
        # @type ImageUrlExpires: Integer
        # @param PageNumber: <p>页码</p><p>默认值：1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数目</p><p>取值范围：[1, 200]</p><p>默认值：20</p>
        # @type PageSize: Integer

        attr_accessor :BeginTime, :EndTime, :ConfigId, :ChannelId, :Type, :ImageUrlExpires, :PageNumber, :PageSize

        def initialize(begintime=nil, endtime=nil, configid=nil, channelid=nil, type=nil, imageurlexpires=nil, pagenumber=nil, pagesize=nil)
          @BeginTime = begintime
          @EndTime = endtime
          @ConfigId = configid
          @ChannelId = channelid
          @Type = type
          @ImageUrlExpires = imageurlexpires
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @BeginTime = params['BeginTime']
          @EndTime = params['EndTime']
          @ConfigId = params['ConfigId']
          @ChannelId = params['ChannelId']
          @Type = params['Type']
          @ImageUrlExpires = params['ImageUrlExpires']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListVideoSnapshotResult返回参数结构体
      class ListVideoSnapshotResultResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>截图结果列表</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListVideoSnapshotResultData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListVideoSnapshotResultData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取截图模板详情列表
      class ListVideoSnapshotTemplateData < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param Sort: <p>排序参数</p>
        # @type Sort: String
        # @param Order: <p>排序顺序</p>
        # @type Order: String
        # @param PageNumber: <p>页码</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数目</p>
        # @type PageSize: Integer
        # @param List: <p>截图模板列表</p>
        # @type List: Array

        attr_accessor :TotalCount, :Sort, :Order, :PageNumber, :PageSize, :List

        def initialize(totalcount=nil, sort=nil, order=nil, pagenumber=nil, pagesize=nil, list=nil)
          @TotalCount = totalcount
          @Sort = sort
          @Order = order
          @PageNumber = pagenumber
          @PageSize = pagesize
          @List = list
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @Sort = params['Sort']
          @Order = params['Order']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              videosnapshottemplateinfo_tmp = VideoSnapshotTemplateInfo.new
              videosnapshottemplateinfo_tmp.deserialize(i)
              @List << videosnapshottemplateinfo_tmp
            end
          end
        end
      end

      # ListVideoSnapshotTemplate请求参数结构体
      class ListVideoSnapshotTemplateRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>模板名称</p>
        # @type Name: String
        # @param Type: <p>截图类型</p><p>枚举值：</p><ul><li>1： 实时截帧</li><li>2： 低频截帧</li></ul>
        # @type Type: Integer
        # @param Sort: <p>排序参数</p><p>默认值：update_time</p>
        # @type Sort: String
        # @param Order: <p>排序顺序</p><p>枚举值：</p><ul><li>desc： 降序</li><li>asc： 生序</li></ul><p>默认值：desc</p>
        # @type Order: String
        # @param PageNumber: <p>页码</p><p>默认值：1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数目</p><p>默认值：20</p>
        # @type PageSize: Integer

        attr_accessor :Name, :Type, :Sort, :Order, :PageNumber, :PageSize

        def initialize(name=nil, type=nil, sort=nil, order=nil, pagenumber=nil, pagesize=nil)
          @Name = name
          @Type = type
          @Sort = sort
          @Order = order
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Sort = params['Sort']
          @Order = params['Order']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListVideoSnapshotTemplate返回参数结构体
      class ListVideoSnapshotTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>截图模板结果列表</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListVideoSnapshotTemplateData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListVideoSnapshotTemplateData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyVLPlan请求参数结构体
      class ModifyVLPlanRequest < TencentCloud::Common::AbstractModel
        # @param VLPlanId: <p>计划 ID</p>
        # @type VLPlanId: String
        # @param Name: <p>新计划名称</p>
        # @type Name: String
        # @param Describe: <p>新计划描述</p>
        # @type Describe: String
        # @param VLTemplateId: <p>新关联视觉理解模板 ID</p>
        # @type VLTemplateId: String
        # @param FileExpires: <p>新存储天数，范围 [7, 1080]，0 表示不修改</p>
        # @type FileExpires: Integer
        # @param Callback: <p>新回调配置</p>
        # @type Callback: :class:`Tencentcloud::Iss.v20230517.models.CallbackURL`

        attr_accessor :VLPlanId, :Name, :Describe, :VLTemplateId, :FileExpires, :Callback

        def initialize(vlplanid=nil, name=nil, describe=nil, vltemplateid=nil, fileexpires=nil, callback=nil)
          @VLPlanId = vlplanid
          @Name = name
          @Describe = describe
          @VLTemplateId = vltemplateid
          @FileExpires = fileexpires
          @Callback = callback
        end

        def deserialize(params)
          @VLPlanId = params['VLPlanId']
          @Name = params['Name']
          @Describe = params['Describe']
          @VLTemplateId = params['VLTemplateId']
          @FileExpires = params['FileExpires']
          unless params['Callback'].nil?
            @Callback = CallbackURL.new
            @Callback.deserialize(params['Callback'])
          end
        end
      end

      # ModifyVLPlan返回参数结构体
      class ModifyVLPlanResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>视觉理解计划信息</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VLPlanInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VLPlanInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyVideoSnapshotConfig请求参数结构体
      class ModifyVideoSnapshotConfigRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: <p>截图配置Id</p>
        # @type ConfigId: String
        # @param Name: <p>截图配置名称</p><p>入参限制：中文、英文、数字、“-”、“_” 长度不超过128个字符</p>
        # @type Name: String
        # @param TemplateId: <p>截图模板Id</p>
        # @type TemplateId: String
        # @param FileExpires: <p>图片文件的热存储天数</p><p>枚举值：</p><ul><li>7： 7天</li><li>15： 15天</li><li>30： 30天</li><li>60： 60天</li><li>90： 90天</li><li>180： 180天</li><li>270： 270天</li><li>360： 360天</li><li>540： 540天</li><li>720： 720天</li><li>900： 900天</li><li>1080： 1080天</li></ul>
        # @type FileExpires: Integer
        # @param Callback: <p>回调配置</p>
        # @type Callback: :class:`Tencentcloud::Iss.v20230517.models.CallbackURL`

        attr_accessor :ConfigId, :Name, :TemplateId, :FileExpires, :Callback

        def initialize(configid=nil, name=nil, templateid=nil, fileexpires=nil, callback=nil)
          @ConfigId = configid
          @Name = name
          @TemplateId = templateid
          @FileExpires = fileexpires
          @Callback = callback
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @Name = params['Name']
          @TemplateId = params['TemplateId']
          @FileExpires = params['FileExpires']
          unless params['Callback'].nil?
            @Callback = CallbackURL.new
            @Callback.deserialize(params['Callback'])
          end
        end
      end

      # ModifyVideoSnapshotConfig返回参数结构体
      class ModifyVideoSnapshotConfigResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>截图配置信息</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.VideoSnapshotConfigInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = VideoSnapshotConfigInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 多张截图模式
      class MultiSnapshotMode < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否启用多张模式</p><p>false时为单张模式，忽略Interval、Total参数</p><p>默认值：false</p>
        # @type Enable: Boolean
        # @param Interval: <p>截帧间隔</p><p>取值范围：[10, 600]</p><p>单位：秒</p>
        # @type Interval: Integer
        # @param Total: <p>截帧张数</p><p>取值范围：[1, 10]</p>
        # @type Total: Integer

        attr_accessor :Enable, :Interval, :Total

        def initialize(enable=nil, interval=nil, total=nil)
          @Enable = enable
          @Interval = interval
          @Total = total
        end

        def deserialize(params)
          @Enable = params['Enable']
          @Interval = params['Interval']
          @Total = params['Total']
        end
      end

      # 多张模式参数
      class MultiVideoSnapshotMode < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否启用多张模式， false时，为单张模式，忽略Interval、Total参数</p><p>默认值：false</p>
        # @type Enable: Boolean
        # @param Interval: <p>截帧间隔</p><p>取值范围：[10, 600]</p><p>单位：秒</p>
        # @type Interval: Integer
        # @param Total: <p>截帧张数</p><p>取值范围：[1, 10]</p>
        # @type Total: Integer

        attr_accessor :Enable, :Interval, :Total

        def initialize(enable=nil, interval=nil, total=nil)
          @Enable = enable
          @Interval = interval
          @Total = total
        end

        def deserialize(params)
          @Enable = params['Enable']
          @Interval = params['Interval']
          @Total = params['Total']
        end
      end

      # 组织目录下的通道信息
      class OrganizationChannelInfo < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备通道所属的设备ID
        # @type DeviceId: String
        # @param DeviceName: 设备通道所属的设备名称
        # @type DeviceName: String
        # @param ChannelId: 设备通道ID
        # @type ChannelId: String
        # @param ChannelName: 设备通道名称
        # @type ChannelName: String
        # @param InPlan: 该通道是否在上云计划中，如果是，则不能在添加到其他上云计划|true：在上云计划中，false：不在上云计划中
        # @type InPlan: Boolean

        attr_accessor :DeviceId, :DeviceName, :ChannelId, :ChannelName, :InPlan

        def initialize(deviceid=nil, devicename=nil, channelid=nil, channelname=nil, inplan=nil)
          @DeviceId = deviceid
          @DeviceName = devicename
          @ChannelId = channelid
          @ChannelName = channelname
          @InPlan = inplan
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
          @InPlan = params['InPlan']
        end
      end

      # 本地录像播放url数据结构
      class PlayRecordData < TencentCloud::Common::AbstractModel
        # @param Flv: <p>flv录像播放地址</p>
        # @type Flv: String
        # @param FMp4: <p>fmp4录像播放地址</p>
        # @type FMp4: String

        attr_accessor :Flv, :FMp4

        def initialize(flv=nil, fmp4=nil)
          @Flv = flv
          @FMp4 = fmp4
        end

        def deserialize(params)
          @Flv = params['Flv']
          @FMp4 = params['FMp4']
        end
      end

      # PlayRecord请求参数结构体
      class PlayRecordRequest < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通道 ID（从查询通道DescribeDeviceChannel接口中获取）</p>
        # @type ChannelId: String
        # @param Start: <p>起始时间</p>
        # @type Start: Integer
        # @param End: <p>结束时间</p>
        # @type End: Integer
        # @param StreamType: <p>流类型（1:主码流；2:子码流（不可以和 Resolution 同时下发））</p>
        # @type StreamType: Integer
        # @param Resolution: <p>分辨率（1:QCIF；2:CIF； 3:4CIF； 4:D1； 5:720P； 6:1080P/I； 自定义的19201080等等（需设备支持）（不可以和 StreamType 同时下发））</p>
        # @type Resolution: String
        # @param IsInternal: <p>是否内网</p>
        # @type IsInternal: Boolean

        attr_accessor :ChannelId, :Start, :End, :StreamType, :Resolution, :IsInternal

        def initialize(channelid=nil, start=nil, _end=nil, streamtype=nil, resolution=nil, isinternal=nil)
          @ChannelId = channelid
          @Start = start
          @End = _end
          @StreamType = streamtype
          @Resolution = resolution
          @IsInternal = isinternal
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Start = params['Start']
          @End = params['End']
          @StreamType = params['StreamType']
          @Resolution = params['Resolution']
          @IsInternal = params['IsInternal']
        end
      end

      # PlayRecord返回参数结构体
      class PlayRecordResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.PlayRecordData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = PlayRecordData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # QueryForbidPlayChannelList请求参数结构体
      class QueryForbidPlayChannelListRequest < TencentCloud::Common::AbstractModel
        # @param UserId: 子用户uin，也可以是主用户的uin
        # @type UserId: String
        # @param PageSize: 每页最大数量，最大为200，超过按照200返回
        # @type PageSize: Integer
        # @param PageNumber: 第几页
        # @type PageNumber: Integer

        attr_accessor :UserId, :PageSize, :PageNumber

        def initialize(userid=nil, pagesize=nil, pagenumber=nil)
          @UserId = userid
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @UserId = params['UserId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # QueryForbidPlayChannelList返回参数结构体
      class QueryForbidPlayChannelListResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.ListForbidplayChannelsData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListForbidplayChannelsData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 实时上云计划基础信息
      class RecordPlanBaseInfo < TencentCloud::Common::AbstractModel
        # @param PlanId: 上云计划ID
        # @type PlanId: String
        # @param PlanName: 上云计划名称
        # @type PlanName: String
        # @param TemplateId: 上云模板ID
        # @type TemplateId: String
        # @param Describe: 上云计划描述
        # @type Describe: String
        # @param StreamType: 码流类型，default:设备默认码流类型，main:主码流，sub:子码流，其他根据设备能力集自定义
        # @type StreamType: String
        # @param LifeCycle: 云文件生命周期
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param Status: 录像计划状态，1:正常使用中，0:删除中，无法使用
        # @type Status: Integer
        # @param ChannelCount: 通道总数
        # @type ChannelCount: Integer
        # @param RepairMode: 录像补录模式（0:不启用，1:启用）
        # @type RepairMode: Integer

        attr_accessor :PlanId, :PlanName, :TemplateId, :Describe, :StreamType, :LifeCycle, :Status, :ChannelCount, :RepairMode

        def initialize(planid=nil, planname=nil, templateid=nil, describe=nil, streamtype=nil, lifecycle=nil, status=nil, channelcount=nil, repairmode=nil)
          @PlanId = planid
          @PlanName = planname
          @TemplateId = templateid
          @Describe = describe
          @StreamType = streamtype
          @LifeCycle = lifecycle
          @Status = status
          @ChannelCount = channelcount
          @RepairMode = repairmode
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          @PlanName = params['PlanName']
          @TemplateId = params['TemplateId']
          @Describe = params['Describe']
          @StreamType = params['StreamType']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          @Status = params['Status']
          @ChannelCount = params['ChannelCount']
          @RepairMode = params['RepairMode']
        end
      end

      # 计划下的设备通道信息
      class RecordPlanChannelInfo < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备通道所属的设备ID
        # @type DeviceId: String
        # @param DeviceName: 设备通道所属的设备名称
        # @type DeviceName: String
        # @param ChannelId: 设备通道ID
        # @type ChannelId: String
        # @param ChannelName: 设备通道名称
        # @type ChannelName: String
        # @param OrganizationName: 所属组织名称
        # @type OrganizationName: String
        # @param AccessProtocol: 通道所属设备的接入协议类型
        # @type AccessProtocol: Integer

        attr_accessor :DeviceId, :DeviceName, :ChannelId, :ChannelName, :OrganizationName, :AccessProtocol

        def initialize(deviceid=nil, devicename=nil, channelid=nil, channelname=nil, organizationname=nil, accessprotocol=nil)
          @DeviceId = deviceid
          @DeviceName = devicename
          @ChannelId = channelid
          @ChannelName = channelname
          @OrganizationName = organizationname
          @AccessProtocol = accessprotocol
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
          @OrganizationName = params['OrganizationName']
          @AccessProtocol = params['AccessProtocol']
        end
      end

      # 实时上云计划添加和修改的返回数据
      class RecordPlanOptData < TencentCloud::Common::AbstractModel
        # @param PlanId: 上云计划ID
        # @type PlanId: String
        # @param PlanName: 上云计划名称
        # @type PlanName: String
        # @param TemplateId: 上云模板ID
        # @type TemplateId: String
        # @param Describe: 上云计划描述
        # @type Describe: String
        # @param LifeCycle: 云文件生命周期
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param StreamType: 码流类型，default:设备默认码流类型，main:主码流，sub:子码流，其他根据设备能力集自定义
        # @type StreamType: String
        # @param RepairMode: 录像补录模式（0:不启用，1:启用）
        # @type RepairMode: Integer

        attr_accessor :PlanId, :PlanName, :TemplateId, :Describe, :LifeCycle, :StreamType, :RepairMode

        def initialize(planid=nil, planname=nil, templateid=nil, describe=nil, lifecycle=nil, streamtype=nil, repairmode=nil)
          @PlanId = planid
          @PlanName = planname
          @TemplateId = templateid
          @Describe = describe
          @LifeCycle = lifecycle
          @StreamType = streamtype
          @RepairMode = repairmode
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          @PlanName = params['PlanName']
          @TemplateId = params['TemplateId']
          @Describe = params['Describe']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          @StreamType = params['StreamType']
          @RepairMode = params['RepairMode']
        end
      end

      # 云录像回放url
      class RecordPlaybackUrl < TencentCloud::Common::AbstractModel
        # @param Hls: <p>hls回放url</p>
        # @type Hls: String
        # @param Flv: <p>flv播放地址</p>
        # @type Flv: String

        attr_accessor :Hls, :Flv

        def initialize(hls=nil, flv=nil)
          @Hls = hls
          @Flv = flv
        end

        def deserialize(params)
          @Hls = params['Hls']
          @Flv = params['Flv']
        end
      end

      # 取回任务通道信息
      class RecordRetrieveTaskChannelInfo < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备通道所属的设备ID
        # @type DeviceId: String
        # @param DeviceName: 设备通道所属的设备名称
        # @type DeviceName: String
        # @param ChannelId: 设备通道ID
        # @type ChannelId: String
        # @param ChannelName: 设备通道名称
        # @type ChannelName: String
        # @param Status: 任务状态，0:已取回，1:取回中，2:待取回, 3:无归档录像
        # @type Status: Integer

        attr_accessor :DeviceId, :DeviceName, :ChannelId, :ChannelName, :Status

        def initialize(deviceid=nil, devicename=nil, channelid=nil, channelname=nil, status=nil)
          @DeviceId = deviceid
          @DeviceName = devicename
          @ChannelId = channelid
          @ChannelName = channelname
          @Status = status
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
          @Status = params['Status']
        end
      end

      # 录像取回任务详情基础信息
      class RecordRetrieveTaskDetailsInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param TaskName: 任务名称
        # @type TaskName: String
        # @param StartTime: 取回录像的开始时间
        # @type StartTime: Integer
        # @param EndTime: 取回录像的结束时间
        # @type EndTime: Integer
        # @param Mode: 取回模式，1:极速模式，其他暂不支持
        # @type Mode: Integer
        # @param Expiration: 副本有效期
        # @type Expiration: Integer
        # @param Status: 任务状态， 0:已取回，1:取回中，2:待取回
        # @type Status: Integer
        # @param Capacity: 取回容量，单位MB
        # @type Capacity: Integer
        # @param Describe: 任务描述
        # @type Describe: String
        # @param ChannelCount: 任务通道数量
        # @type ChannelCount: Integer

        attr_accessor :TaskId, :TaskName, :StartTime, :EndTime, :Mode, :Expiration, :Status, :Capacity, :Describe, :ChannelCount

        def initialize(taskid=nil, taskname=nil, starttime=nil, endtime=nil, mode=nil, expiration=nil, status=nil, capacity=nil, describe=nil, channelcount=nil)
          @TaskId = taskid
          @TaskName = taskname
          @StartTime = starttime
          @EndTime = endtime
          @Mode = mode
          @Expiration = expiration
          @Status = status
          @Capacity = capacity
          @Describe = describe
          @ChannelCount = channelcount
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Mode = params['Mode']
          @Expiration = params['Expiration']
          @Status = params['Status']
          @Capacity = params['Capacity']
          @Describe = params['Describe']
          @ChannelCount = params['ChannelCount']
        end
      end

      # 录像切片信息
      class RecordSliceInfo < TencentCloud::Common::AbstractModel
        # @param PlanId: 计划ID
        # @type PlanId: String
        # @param List: 录像切片开始和结束时间列表
        # @type List: Array

        attr_accessor :PlanId, :List

        def initialize(planid=nil, list=nil)
          @PlanId = planid
          @List = list
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              recordtimeline_tmp = RecordTimeLine.new
              recordtimeline_tmp.deserialize(i)
              @List << recordtimeline_tmp
            end
          end
        end
      end

      # 实时上云模板信息数据
      class RecordTemplateInfo < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID
        # @type TemplateId: String
        # @param TemplateName: 模板名称
        # @type TemplateName: String
        # @param TimeSections: 上云时间段，按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟
        # @type TimeSections: Array

        attr_accessor :TemplateId, :TemplateName, :TimeSections

        def initialize(templateid=nil, templatename=nil, timesections=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @TimeSections = timesections
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          unless params['TimeSections'].nil?
            @TimeSections = []
            params['TimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @TimeSections << recordtemplatetimesections_tmp
            end
          end
        end
      end

      # 上云模板的时间片段数据格式
      class RecordTemplateTimeSections < TencentCloud::Common::AbstractModel
        # @param DayOfWeek: 周日期，取值范围1～7（对应周一～周日
        # @type DayOfWeek: Integer
        # @param StartTime: 开始时间，格式：HH:MM:SS，范围：[00:00:00～23:59:59]
        # @type StartTime: String
        # @param EndTime: 结束时间，格式：HH:MM:SS，范围：[00:00:00～23:59:59]
        # @type EndTime: String

        attr_accessor :DayOfWeek, :StartTime, :EndTime

        def initialize(dayofweek=nil, starttime=nil, endtime=nil)
          @DayOfWeek = dayofweek
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @DayOfWeek = params['DayOfWeek']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # 云录像时间片段
      class RecordTimeLine < TencentCloud::Common::AbstractModel
        # @param Begin: <p>时间片段开始时间，UTC秒数，例如：1662114146</p>
        # @type Begin: Integer
        # @param End: <p>时间片段结束时间，UTC秒数，例如：1662114146</p>
        # @type End: Integer
        # @param HlsUrl: <p>对应时间片段的hls播放url</p>
        # @type HlsUrl: String
        # @param FlvUrl: <p>对应时间片段的flv播放url</p>
        # @type FlvUrl: String

        attr_accessor :Begin, :End, :HlsUrl, :FlvUrl

        def initialize(_begin=nil, _end=nil, hlsurl=nil, flvurl=nil)
          @Begin = _begin
          @End = _end
          @HlsUrl = hlsurl
          @FlvUrl = flvurl
        end

        def deserialize(params)
          @Begin = params['Begin']
          @End = params['End']
          @HlsUrl = params['HlsUrl']
          @FlvUrl = params['FlvUrl']
        end
      end

      # RefreshDeviceChannel请求参数结构体
      class RefreshDeviceChannelRequest < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备 ID（从获取设备列表ListDevices接口中获取）
        # @type DeviceId: String

        attr_accessor :DeviceId

        def initialize(deviceid=nil)
          @DeviceId = deviceid
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
        end
      end

      # RefreshDeviceChannel返回参数结构体
      class RefreshDeviceChannelResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 设备地址返回结果
      class RemoteAddrInfo < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备Id
        # @type DeviceId: String
        # @param Addr: IP地址
        # @type Addr: String

        attr_accessor :DeviceId, :Addr

        def initialize(deviceid=nil, addr=nil)
          @DeviceId = deviceid
          @Addr = addr
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Addr = params['Addr']
        end
      end

      # SetForbidPlayChannels请求参数结构体
      class SetForbidPlayChannelsRequest < TencentCloud::Common::AbstractModel
        # @param Channels: 要禁播的通道参数，一次最多可以设置200个通道
        # @type Channels: Array
        # @param UserId: 用户uin，可以是子用户的也可以是主用户的uin
        # @type UserId: String

        attr_accessor :Channels, :UserId

        def initialize(channels=nil, userid=nil)
          @Channels = channels
          @UserId = userid
        end

        def deserialize(params)
          unless params['Channels'].nil?
            @Channels = []
            params['Channels'].each do |i|
              setforbidplaychannelparam_tmp = SetForbidplayChannelParam.new
              setforbidplaychannelparam_tmp.deserialize(i)
              @Channels << setforbidplaychannelparam_tmp
            end
          end
          @UserId = params['UserId']
        end
      end

      # SetForbidPlayChannels返回参数结构体
      class SetForbidPlayChannelsResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 设置通道禁止播流，有通道Id和使能enable字段
      class SetForbidplayChannelParam < TencentCloud::Common::AbstractModel
        # @param ChannelId: 通道Id
        # @type ChannelId: String
        # @param Enable: 是否禁止通道播流
        # @type Enable: Boolean

        attr_accessor :ChannelId, :Enable

        def initialize(channelid=nil, enable=nil)
          @ChannelId = channelid
          @Enable = enable
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @Enable = params['Enable']
        end
      end

      # 多运营商的国标服务器IP地址
      class SipCarrierEndpoints < TencentCloud::Common::AbstractModel
        # @param CT: <p>电信IP</p>
        # @type CT: String
        # @param CU: <p>联通IP</p>
        # @type CU: String
        # @param CMCC: <p>移动IP</p>
        # @type CMCC: String
        # @param BGP: <p>腾讯网络IP</p>
        # @type BGP: String
        # @param CAP: <p>中小运营商IP</p>
        # @type CAP: String

        attr_accessor :CT, :CU, :CMCC, :BGP, :CAP

        def initialize(ct=nil, cu=nil, cmcc=nil, bgp=nil, cap=nil)
          @CT = ct
          @CU = cu
          @CMCC = cmcc
          @BGP = bgp
          @CAP = cap
        end

        def deserialize(params)
          @CT = params['CT']
          @CU = params['CU']
          @CMCC = params['CMCC']
          @BGP = params['BGP']
          @CAP = params['CAP']
        end
      end

      # 子任务详情
      class SubTaskData < TencentCloud::Common::AbstractModel
        # @param SubTaskId: 子任务ID
        # @type SubTaskId: String
        # @param Status: 任务状态1:NEW,2:RUNNING,3:COMPLETED ,4:FAILED
        # @type Status: Integer
        # @param FailReason: 任务失败原因
        # @type FailReason: String
        # @param Progress: 任务进度
        # @type Progress: Float
        # @param Action: 操作类型
        # @type Action: String
        # @param ActionZhDesc: 操作类型中文描述
        # @type ActionZhDesc: String
        # @param ResourceId: 资源ID
        # @type ResourceId: String
        # @param StartedAt: 启动任务时间
        # @type StartedAt: String
        # @param CreatedAt: 创建任务时间
        # @type CreatedAt: String
        # @param UpdatedAt: 更新任务时间
        # @type UpdatedAt: String
        # @param Runtime: 任务运行时间，单位ms
        # @type Runtime: Integer
        # @param DeviceId: 设备ID
        # @type DeviceId: String
        # @param DeviceName: 设备名称
        # @type DeviceName: String
        # @param ChannelId: 通道ID
        # @type ChannelId: String
        # @param ChannelName: 通道名称
        # @type ChannelName: String

        attr_accessor :SubTaskId, :Status, :FailReason, :Progress, :Action, :ActionZhDesc, :ResourceId, :StartedAt, :CreatedAt, :UpdatedAt, :Runtime, :DeviceId, :DeviceName, :ChannelId, :ChannelName

        def initialize(subtaskid=nil, status=nil, failreason=nil, progress=nil, action=nil, actionzhdesc=nil, resourceid=nil, startedat=nil, createdat=nil, updatedat=nil, runtime=nil, deviceid=nil, devicename=nil, channelid=nil, channelname=nil)
          @SubTaskId = subtaskid
          @Status = status
          @FailReason = failreason
          @Progress = progress
          @Action = action
          @ActionZhDesc = actionzhdesc
          @ResourceId = resourceid
          @StartedAt = startedat
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @Runtime = runtime
          @DeviceId = deviceid
          @DeviceName = devicename
          @ChannelId = channelid
          @ChannelName = channelname
        end

        def deserialize(params)
          @SubTaskId = params['SubTaskId']
          @Status = params['Status']
          @FailReason = params['FailReason']
          @Progress = params['Progress']
          @Action = params['Action']
          @ActionZhDesc = params['ActionZhDesc']
          @ResourceId = params['ResourceId']
          @StartedAt = params['StartedAt']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          @Runtime = params['Runtime']
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
        end
      end

      # 查询复杂任务详情返回结果
      class TaskData < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param Status: 任务状态1:NEW,2:RUNNING,3:COMPLETED ,4:FAILED
        # @type Status: Integer
        # @param FailReason: 失败原因
        # @type FailReason: String
        # @param Progress: 进度（0-1）
        # @type Progress: Float
        # @param Action: 任务操作类型，批量任务类型以Batch开头
        # @type Action: String
        # @param ActionZhDesc: 操作类型中文描述
        # @type ActionZhDesc: String
        # @param TaskType: 任务类型 1.简单 2.复杂 3.子任务
        # @type TaskType: Integer
        # @param ResourceId: 任务资源id（复杂任务该字段无效）
        # @type ResourceId: String
        # @param Total: 总任务数（仅复杂任务有效）
        # @type Total: Integer
        # @param SuccessCount: 成功任务数（仅复杂任务有效）
        # @type SuccessCount: Integer
        # @param FailCount: 失败任务数（仅复杂任务有效）
        # @type FailCount: Integer
        # @param RunningCount: 运行任务数（仅复杂任务有效）
        # @type RunningCount: Integer
        # @param StartedAt: 启动任务时间
        # @type StartedAt: String
        # @param CreatedAt: 创建任务时间
        # @type CreatedAt: String
        # @param UpdatedAt: 更新任务时间
        # @type UpdatedAt: String
        # @param Runtime: 任务运行时间，单位ms
        # @type Runtime: Integer
        # @param DeviceId: 设备ID
        # @type DeviceId: String
        # @param DeviceName: 设备名称
        # @type DeviceName: String
        # @param ChannelId: 通道ID
        # @type ChannelId: String
        # @param ChannelName:  通道名称
        # @type ChannelName: String

        attr_accessor :TaskId, :Status, :FailReason, :Progress, :Action, :ActionZhDesc, :TaskType, :ResourceId, :Total, :SuccessCount, :FailCount, :RunningCount, :StartedAt, :CreatedAt, :UpdatedAt, :Runtime, :DeviceId, :DeviceName, :ChannelId, :ChannelName

        def initialize(taskid=nil, status=nil, failreason=nil, progress=nil, action=nil, actionzhdesc=nil, tasktype=nil, resourceid=nil, total=nil, successcount=nil, failcount=nil, runningcount=nil, startedat=nil, createdat=nil, updatedat=nil, runtime=nil, deviceid=nil, devicename=nil, channelid=nil, channelname=nil)
          @TaskId = taskid
          @Status = status
          @FailReason = failreason
          @Progress = progress
          @Action = action
          @ActionZhDesc = actionzhdesc
          @TaskType = tasktype
          @ResourceId = resourceid
          @Total = total
          @SuccessCount = successcount
          @FailCount = failcount
          @RunningCount = runningcount
          @StartedAt = startedat
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @Runtime = runtime
          @DeviceId = deviceid
          @DeviceName = devicename
          @ChannelId = channelid
          @ChannelName = channelname
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Status = params['Status']
          @FailReason = params['FailReason']
          @Progress = params['Progress']
          @Action = params['Action']
          @ActionZhDesc = params['ActionZhDesc']
          @TaskType = params['TaskType']
          @ResourceId = params['ResourceId']
          @Total = params['Total']
          @SuccessCount = params['SuccessCount']
          @FailCount = params['FailCount']
          @RunningCount = params['RunningCount']
          @StartedAt = params['StartedAt']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          @Runtime = params['Runtime']
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
        end
      end

      # 时间片段结构体
      class Timeline < TencentCloud::Common::AbstractModel
        # @param Begin: 分片起始时间
        # @type Begin: Integer
        # @param End: 分片结束时间
        # @type End: Integer

        attr_accessor :Begin, :End

        def initialize(_begin=nil, _end=nil)
          @Begin = _begin
          @End = _end
        end

        def deserialize(params)
          @Begin = params['Begin']
          @End = params['End']
        end
      end

      # 修改设备接口返回数据
      class UpdateDeviceData < TencentCloud::Common::AbstractModel
        # @param DeviceId: <p>设备ID</p>
        # @type DeviceId: String
        # @param Code: <p>设备编码（国标设备即我们为设备生成的20位国标编码，rtmp 设备为10 位设备编码）</p>
        # @type Code: String
        # @param Name: <p>设备名称</p>
        # @type Name: String
        # @param AccessProtocol: <p>设备接入协议，1:RTMP,2:GB</p><p>枚举值：</p><ul><li>1： RTMP</li><li>2： GB</li></ul>
        # @type AccessProtocol: Integer
        # @param Type: <p>设备类型，1:IPC,2:NVR</p>
        # @type Type: Integer
        # @param ClusterId: <p>设备接入服务节点ID</p>
        # @type ClusterId: String
        # @param ClusterName: <p>设备接入服务节点名称</p>
        # @type ClusterName: String
        # @param TransportProtocol: <p>设备流传输协议，1:UDP,2:TCP</p>
        # @type TransportProtocol: Integer
        # @param Password: <p>设备密码</p>
        # @type Password: String
        # @param Description: <p>设备描述</p>
        # @type Description: String
        # @param Status: <p>设备状态，0:未注册,1:在线,2:离线,3:禁用</p>
        # @type Status: Integer
        # @param OrganizationId: <p>设备所属组织ID</p>
        # @type OrganizationId: Integer
        # @param GatewayId: <p>设备接入网关ID（已不再使用，保留用于兼容，可忽略）</p>
        # @type GatewayId: String
        # @param ProtocolType: <p>网关接入协议类型（已不再使用，保留用于兼容，可忽略）</p>
        # @type ProtocolType: Integer
        # @param Ip: <p>设备接入IP</p>
        # @type Ip: String
        # @param Port: <p>设备Port</p>
        # @type Port: Integer
        # @param Username: <p>设备用户名</p>
        # @type Username: String
        # @param AppId: <p>用户Id</p>
        # @type AppId: Integer

        attr_accessor :DeviceId, :Code, :Name, :AccessProtocol, :Type, :ClusterId, :ClusterName, :TransportProtocol, :Password, :Description, :Status, :OrganizationId, :GatewayId, :ProtocolType, :Ip, :Port, :Username, :AppId

        def initialize(deviceid=nil, code=nil, name=nil, accessprotocol=nil, type=nil, clusterid=nil, clustername=nil, transportprotocol=nil, password=nil, description=nil, status=nil, organizationid=nil, gatewayid=nil, protocoltype=nil, ip=nil, port=nil, username=nil, appid=nil)
          @DeviceId = deviceid
          @Code = code
          @Name = name
          @AccessProtocol = accessprotocol
          @Type = type
          @ClusterId = clusterid
          @ClusterName = clustername
          @TransportProtocol = transportprotocol
          @Password = password
          @Description = description
          @Status = status
          @OrganizationId = organizationid
          @GatewayId = gatewayid
          @ProtocolType = protocoltype
          @Ip = ip
          @Port = port
          @Username = username
          @AppId = appid
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Code = params['Code']
          @Name = params['Name']
          @AccessProtocol = params['AccessProtocol']
          @Type = params['Type']
          @ClusterId = params['ClusterId']
          @ClusterName = params['ClusterName']
          @TransportProtocol = params['TransportProtocol']
          @Password = params['Password']
          @Description = params['Description']
          @Status = params['Status']
          @OrganizationId = params['OrganizationId']
          @GatewayId = params['GatewayId']
          @ProtocolType = params['ProtocolType']
          @Ip = params['Ip']
          @Port = params['Port']
          @Username = params['Username']
          @AppId = params['AppId']
        end
      end

      # UpdateDeviceOrganization请求参数结构体
      class UpdateDeviceOrganizationRequest < TencentCloud::Common::AbstractModel
        # @param DeviceIds: 设备 ID 数组（从获取设备列表接口ListDevices中获取）
        # @type DeviceIds: Array
        # @param OrganizationId: 组织 ID（从查询组织接口DescribeOrganization中获取）
        # @type OrganizationId: String

        attr_accessor :DeviceIds, :OrganizationId

        def initialize(deviceids=nil, organizationid=nil)
          @DeviceIds = deviceids
          @OrganizationId = organizationid
        end

        def deserialize(params)
          @DeviceIds = params['DeviceIds']
          @OrganizationId = params['OrganizationId']
        end
      end

      # UpdateDeviceOrganization返回参数结构体
      class UpdateDeviceOrganizationResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # UpdateDeviceStatus请求参数结构体
      class UpdateDeviceStatusRequest < TencentCloud::Common::AbstractModel
        # @param DeviceId: 设备 ID（从获取设备列表接口ListDevices中获取）
        # @type DeviceId: String
        # @param Status: 禁用启用状态码（2：启用，3:禁用）
        # @type Status: Integer

        attr_accessor :DeviceId, :Status

        def initialize(deviceid=nil, status=nil)
          @DeviceId = deviceid
          @Status = status
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Status = params['Status']
        end
      end

      # UpdateDeviceStatus返回参数结构体
      class UpdateDeviceStatusResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 修改组织接口返回数据
      class UpdateOrgData < TencentCloud::Common::AbstractModel
        # @param OrganizationId: 组织 ID
        # @type OrganizationId: String
        # @param Name: 组织名称
        # @type Name: String
        # @param ParentId: 组织父节点 ID
        # @type ParentId: String
        # @param Level: 组织层级
        # @type Level: Integer
        # @param AppId: 用户ID
        # @type AppId: Integer
        # @param ParentIds: 组织结构
        # @type ParentIds: String
        # @param Total: 设备总数
        # @type Total: Integer
        # @param Online: 设备在线数量
        # @type Online: Integer

        attr_accessor :OrganizationId, :Name, :ParentId, :Level, :AppId, :ParentIds, :Total, :Online

        def initialize(organizationid=nil, name=nil, parentid=nil, level=nil, appid=nil, parentids=nil, total=nil, online=nil)
          @OrganizationId = organizationid
          @Name = name
          @ParentId = parentid
          @Level = level
          @AppId = appid
          @ParentIds = parentids
          @Total = total
          @Online = online
        end

        def deserialize(params)
          @OrganizationId = params['OrganizationId']
          @Name = params['Name']
          @ParentId = params['ParentId']
          @Level = params['Level']
          @AppId = params['AppId']
          @ParentIds = params['ParentIds']
          @Total = params['Total']
          @Online = params['Online']
        end
      end

      # UpdateOrganization请求参数结构体
      class UpdateOrganizationRequest < TencentCloud::Common::AbstractModel
        # @param OrganizationId: 组织ID（从查询组织接口DescribeOrganization中获取）
        # @type OrganizationId: String
        # @param Name: 组织名称，支持中文、英文、数字、空格、中英文括号、_、-, 长度不超过64位，且组织名称不能重复
        # @type Name: String

        attr_accessor :OrganizationId, :Name

        def initialize(organizationid=nil, name=nil)
          @OrganizationId = organizationid
          @Name = name
        end

        def deserialize(params)
          @OrganizationId = params['OrganizationId']
          @Name = params['Name']
        end
      end

      # UpdateOrganization返回参数结构体
      class UpdateOrganizationResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.UpdateOrgData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateOrgData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改录像上云计划返回数据
      class UpdateRecordBackupPlanData < TencentCloud::Common::AbstractModel
        # @param PlanId: 录像上云计划ID
        # @type PlanId: String
        # @param PlanName: 录像上云计划名称
        # @type PlanName: String
        # @param TemplateId: 录像上云模板ID
        # @type TemplateId: String
        # @param Describe: 录像上云计划描述
        # @type Describe: String
        # @param LifeCycle: 云文件生命周期
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param Status: 录像上云计划状态，1:正常使用中，0:删除中，无法使用
        # @type Status: Integer
        # @param ChannelCount: 通道数量
        # @type ChannelCount: Integer
        # @param CreateAt: 创建时间
        # @type CreateAt: String
        # @param UpdateAt: 修改时间
        # @type UpdateAt: String

        attr_accessor :PlanId, :PlanName, :TemplateId, :Describe, :LifeCycle, :Status, :ChannelCount, :CreateAt, :UpdateAt

        def initialize(planid=nil, planname=nil, templateid=nil, describe=nil, lifecycle=nil, status=nil, channelcount=nil, createat=nil, updateat=nil)
          @PlanId = planid
          @PlanName = planname
          @TemplateId = templateid
          @Describe = describe
          @LifeCycle = lifecycle
          @Status = status
          @ChannelCount = channelcount
          @CreateAt = createat
          @UpdateAt = updateat
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          @PlanName = params['PlanName']
          @TemplateId = params['TemplateId']
          @Describe = params['Describe']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          @Status = params['Status']
          @ChannelCount = params['ChannelCount']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
        end
      end

      # 修改录像上云计划数据结构
      class UpdateRecordBackupPlanModify < TencentCloud::Common::AbstractModel
        # @param PlanName: 录像上云计划名称（仅支持中文、英文、数字、_、-，长度不超过32个字符，计划名称全局唯一，不能为空，不能重复，不修改名称时，不需要该字段）
        # @type PlanName: String
        # @param TemplateId: 录制模板ID（从查询录像上云模板列表接口ListRecordBackupTemplates中获取，不修改模板ID时，不需要该字段）
        # @type TemplateId: String
        # @param Describe: 录像上云计划描述（仅支持中文、英文、数字、_、-，长度不超过128个字符， 不修改描述时，不需要该字段）
        # @type Describe: String
        # @param LifeCycle: 生命周期（录像文件生命周期设置，管理文件冷、热存储的时间，不修改生命周期时，不需要该字段）
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param Add: 要新增的设备通道（Json数组，没有新增时，不需要该字段，一次添加通道总数不超过5000个，包括组织目录下的通道数量）
        # @type Add: Array
        # @param Del: 要删除的设备通道（Json数组，内容为要删除的设备通道id，没有删除设备通道时，不需要该字段）
        # @type Del: Array
        # @param OrganizationId: 添加组织目录下所有设备通道（Json数组，可以为空，并且通道总数量不超过5000个（包括Add字段通道数量））
        # @type OrganizationId: Array

        attr_accessor :PlanName, :TemplateId, :Describe, :LifeCycle, :Add, :Del, :OrganizationId

        def initialize(planname=nil, templateid=nil, describe=nil, lifecycle=nil, add=nil, del=nil, organizationid=nil)
          @PlanName = planname
          @TemplateId = templateid
          @Describe = describe
          @LifeCycle = lifecycle
          @Add = add
          @Del = del
          @OrganizationId = organizationid
        end

        def deserialize(params)
          @PlanName = params['PlanName']
          @TemplateId = params['TemplateId']
          @Describe = params['Describe']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          unless params['Add'].nil?
            @Add = []
            params['Add'].each do |i|
              channelinfo_tmp = ChannelInfo.new
              channelinfo_tmp.deserialize(i)
              @Add << channelinfo_tmp
            end
          end
          @Del = params['Del']
          @OrganizationId = params['OrganizationId']
        end
      end

      # UpdateRecordBackupPlan请求参数结构体
      class UpdateRecordBackupPlanRequest < TencentCloud::Common::AbstractModel
        # @param PlanId: 计划ID
        # @type PlanId: String
        # @param Mod: 修改的内容
        # @type Mod: :class:`Tencentcloud::Iss.v20230517.models.UpdateRecordBackupPlanModify`

        attr_accessor :PlanId, :Mod

        def initialize(planid=nil, mod=nil)
          @PlanId = planid
          @Mod = mod
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          unless params['Mod'].nil?
            @Mod = UpdateRecordBackupPlanModify.new
            @Mod.deserialize(params['Mod'])
          end
        end
      end

      # UpdateRecordBackupPlan返回参数结构体
      class UpdateRecordBackupPlanResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.UpdateRecordBackupPlanData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateRecordBackupPlanData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改录像上云模板返回数据
      class UpdateRecordBackupTemplateData < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>模板ID</p>
        # @type TemplateId: String
        # @param TemplateName: <p>模板名称</p>
        # @type TemplateName: String
        # @param TimeSections: <p>上云时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type TimeSections: Array
        # @param DevTimeSections: <p>录像时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）</p>
        # @type DevTimeSections: Array
        # @param Scale: <p>上云倍速（支持1，2，4倍速）</p>
        # @type Scale: Integer
        # @param CreateAt: <p>创建时间</p>
        # @type CreateAt: String
        # @param UpdateAt: <p>更新时间</p>
        # @type UpdateAt: String
        # @param DayOffset: <p>周期偏移量，默认1，表示拉取昨天的设备录像，0表示取去今天的设备录像，3表示拉取前天的设备录像</p>
        # @type DayOffset: Integer

        attr_accessor :TemplateId, :TemplateName, :TimeSections, :DevTimeSections, :Scale, :CreateAt, :UpdateAt, :DayOffset

        def initialize(templateid=nil, templatename=nil, timesections=nil, devtimesections=nil, scale=nil, createat=nil, updateat=nil, dayoffset=nil)
          @TemplateId = templateid
          @TemplateName = templatename
          @TimeSections = timesections
          @DevTimeSections = devtimesections
          @Scale = scale
          @CreateAt = createat
          @UpdateAt = updateat
          @DayOffset = dayoffset
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          unless params['TimeSections'].nil?
            @TimeSections = []
            params['TimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @TimeSections << recordtemplatetimesections_tmp
            end
          end
          unless params['DevTimeSections'].nil?
            @DevTimeSections = []
            params['DevTimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @DevTimeSections << recordtemplatetimesections_tmp
            end
          end
          @Scale = params['Scale']
          @CreateAt = params['CreateAt']
          @UpdateAt = params['UpdateAt']
          @DayOffset = params['DayOffset']
        end
      end

      # 修改录像上云模板数据结构
      class UpdateRecordBackupTemplateModify < TencentCloud::Common::AbstractModel
        # @param TemplateName: 模板名称（不修改名称时，不需要带该字段）
        # @type TemplateName: String
        # @param TimeSections: 上云时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）
        # @type TimeSections: Array
        # @param DevTimeSections: 录像时间段（按周进行设置，支持一天设置多个时间段，每个时间段不小于10分钟）
        # @type DevTimeSections: Array
        # @param Scale: 上云倍速（支持1，2，4倍速）
        # @type Scale: Integer

        attr_accessor :TemplateName, :TimeSections, :DevTimeSections, :Scale

        def initialize(templatename=nil, timesections=nil, devtimesections=nil, scale=nil)
          @TemplateName = templatename
          @TimeSections = timesections
          @DevTimeSections = devtimesections
          @Scale = scale
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          unless params['TimeSections'].nil?
            @TimeSections = []
            params['TimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @TimeSections << recordtemplatetimesections_tmp
            end
          end
          unless params['DevTimeSections'].nil?
            @DevTimeSections = []
            params['DevTimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @DevTimeSections << recordtemplatetimesections_tmp
            end
          end
          @Scale = params['Scale']
        end
      end

      # UpdateRecordBackupTemplate请求参数结构体
      class UpdateRecordBackupTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID（从查询录像上云模板列表接口ListRecordBackupTemplates中获取）
        # @type TemplateId: String
        # @param Mod: 修改录像上云模板数据
        # @type Mod: :class:`Tencentcloud::Iss.v20230517.models.UpdateRecordBackupTemplateModify`

        attr_accessor :TemplateId, :Mod

        def initialize(templateid=nil, mod=nil)
          @TemplateId = templateid
          @Mod = mod
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          unless params['Mod'].nil?
            @Mod = UpdateRecordBackupTemplateModify.new
            @Mod.deserialize(params['Mod'])
          end
        end
      end

      # UpdateRecordBackupTemplate返回参数结构体
      class UpdateRecordBackupTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回数据
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.UpdateRecordBackupTemplateData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateRecordBackupTemplateData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改实时上云录像计划的数据
      class UpdateRecordPlanData < TencentCloud::Common::AbstractModel
        # @param PlanName: 上云计划名称，仅支持中文、英文、数字、_、-，长度不超过32个字符，计划名称全局唯一，不能为空，不能重复，不修改名称时，不需要该字段
        # @type PlanName: String
        # @param TemplateId: 上云模板ID，不修改模板ID时，不需要该字段
        # @type TemplateId: String
        # @param Describe: 上云计划描述，仅支持中文、英文、数字、_、-，长度不超过128个字符， 不修改描述时，不需要该字段
        # @type Describe: String
        # @param StreamType: 码流类型，default:不指定码流类型，以设备默认推送类型为主， main:主码流，sub:子码流，其他根据设备能力集自定义，长度不能超过32个字节
        # @type StreamType: String
        # @param LifeCycle: 生命周期，文件生命周期设置，管理文件冷、热存储的时间，不修改生命周期时，不需要该字段
        # @type LifeCycle: :class:`Tencentcloud::Iss.v20230517.models.LifeCycleData`
        # @param Add: 要新增的设备通道,Json数组，没有新增时，不需要该字段，一次添加通道总数不超过5000个，包括组织目录下的通道数量
        # @type Add: Array
        # @param Del: 要删除的设备通道，Json数组，内容为要删除的设备通道id，没有删除设备通道时，不需要该字段
        # @type Del: Array
        # @param OrganizationId: 组织目录ID，添加组织目录下所有设备通道，Json数组，可以为空，并且通道总数量不超过5000个（包括Add字段通道数量）
        # @type OrganizationId: Array
        # @param RepairMode: 录像补录模式（0:不启用，1:启用）
        # @type RepairMode: Integer

        attr_accessor :PlanName, :TemplateId, :Describe, :StreamType, :LifeCycle, :Add, :Del, :OrganizationId, :RepairMode

        def initialize(planname=nil, templateid=nil, describe=nil, streamtype=nil, lifecycle=nil, add=nil, del=nil, organizationid=nil, repairmode=nil)
          @PlanName = planname
          @TemplateId = templateid
          @Describe = describe
          @StreamType = streamtype
          @LifeCycle = lifecycle
          @Add = add
          @Del = del
          @OrganizationId = organizationid
          @RepairMode = repairmode
        end

        def deserialize(params)
          @PlanName = params['PlanName']
          @TemplateId = params['TemplateId']
          @Describe = params['Describe']
          @StreamType = params['StreamType']
          unless params['LifeCycle'].nil?
            @LifeCycle = LifeCycleData.new
            @LifeCycle.deserialize(params['LifeCycle'])
          end
          unless params['Add'].nil?
            @Add = []
            params['Add'].each do |i|
              channelinfo_tmp = ChannelInfo.new
              channelinfo_tmp.deserialize(i)
              @Add << channelinfo_tmp
            end
          end
          @Del = params['Del']
          @OrganizationId = params['OrganizationId']
          @RepairMode = params['RepairMode']
        end
      end

      # UpdateRecordPlan请求参数结构体
      class UpdateRecordPlanRequest < TencentCloud::Common::AbstractModel
        # @param PlanId: 计划ID
        # @type PlanId: String
        # @param Mod: 修改计划的内容
        # @type Mod: :class:`Tencentcloud::Iss.v20230517.models.UpdateRecordPlanData`

        attr_accessor :PlanId, :Mod

        def initialize(planid=nil, mod=nil)
          @PlanId = planid
          @Mod = mod
        end

        def deserialize(params)
          @PlanId = params['PlanId']
          unless params['Mod'].nil?
            @Mod = UpdateRecordPlanData.new
            @Mod.deserialize(params['Mod'])
          end
        end
      end

      # UpdateRecordPlan返回参数结构体
      class UpdateRecordPlanResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.RecordPlanOptData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RecordPlanOptData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改实时上云模板的请求数据结构
      class UpdateRecordTemplateData < TencentCloud::Common::AbstractModel
        # @param TemplateName: 模板名称， 不修改名称时，不需要带该字段
        # @type TemplateName: String
        # @param TimeSections: 上云时间段，不修改名称时，不需要带该字段
        # @type TimeSections: Array

        attr_accessor :TemplateName, :TimeSections

        def initialize(templatename=nil, timesections=nil)
          @TemplateName = templatename
          @TimeSections = timesections
        end

        def deserialize(params)
          @TemplateName = params['TemplateName']
          unless params['TimeSections'].nil?
            @TimeSections = []
            params['TimeSections'].each do |i|
              recordtemplatetimesections_tmp = RecordTemplateTimeSections.new
              recordtemplatetimesections_tmp.deserialize(i)
              @TimeSections << recordtemplatetimesections_tmp
            end
          end
        end
      end

      # UpdateRecordTemplate请求参数结构体
      class UpdateRecordTemplateRequest < TencentCloud::Common::AbstractModel
        # @param TemplateId: 模板ID
        # @type TemplateId: String
        # @param Mod: 修改内容
        # @type Mod: :class:`Tencentcloud::Iss.v20230517.models.UpdateRecordTemplateData`

        attr_accessor :TemplateId, :Mod

        def initialize(templateid=nil, mod=nil)
          @TemplateId = templateid
          @Mod = mod
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          unless params['Mod'].nil?
            @Mod = UpdateRecordTemplateData.new
            @Mod.deserialize(params['Mod'])
          end
        end
      end

      # UpdateRecordTemplate返回参数结构体
      class UpdateRecordTemplateResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.RecordTemplateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RecordTemplateInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateUserDevice请求参数结构体
      class UpdateUserDeviceRequest < TencentCloud::Common::AbstractModel
        # @param DeviceId: <p>设备ID（从获取设备列表接口ListDevices中获取）</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/1344/95871">ListDevices</a></p>
        # @type DeviceId: String
        # @param Name: <p>设备名称（仅支持中文、英文、数字、空格、中英文括号、_、-, 长度不超过128位）</p>
        # @type Name: String
        # @param TransportProtocol: <p>设备流传输协议，仅国标设备有效，填0则不做更改（1:UDP,2:TCP）</p>
        # @type TransportProtocol: Integer
        # @param Password: <p>设备密码（仅国标设备支持，长度不超过 64 位）</p>
        # @type Password: String
        # @param Description: <p>设备描述（长度不超过128位）</p>
        # @type Description: String
        # @param Ip: <p>设备接入IP（已不再使用，保留用于兼容，可忽略）</p>
        # @type Ip: String
        # @param Port: <p>设备Port（已不再使用，保留用于兼容，可忽略）</p>
        # @type Port: Integer
        # @param Username: <p>设备用户名（已不再使用，保留用于兼容，可忽略）</p>
        # @type Username: String
        # @param ProtocolType: <p>网关设备接入协议（已不再使用，保留用于兼容，可忽略）</p>
        # @type ProtocolType: Integer
        # @param AudioSwitch: <p>音频关开（0：关闭；1：开启）默认开启，关闭时丢弃音频</p>
        # @type AudioSwitch: Integer
        # @param SubscribeSwitch: <p>订阅开关（0：关闭；1：开启）默认开启，开启状态下会订阅设备通道变化，仅国标NVR设备有效</p>
        # @type SubscribeSwitch: Integer
        # @param SilentFrameSwitch: <p>是否开启静音帧（0：关闭；1 开启）</p>
        # @type SilentFrameSwitch: Integer
        # @param TimeSyncSwitch: <p>时钟同步开关（仅国标设备生效）</p><p>枚举值：</p><ul><li>0： 关闭</li><li>1： 开启</li></ul><p>默认值： 1</p>
        # @type TimeSyncSwitch: Integer

        attr_accessor :DeviceId, :Name, :TransportProtocol, :Password, :Description, :Ip, :Port, :Username, :ProtocolType, :AudioSwitch, :SubscribeSwitch, :SilentFrameSwitch, :TimeSyncSwitch

        def initialize(deviceid=nil, name=nil, transportprotocol=nil, password=nil, description=nil, ip=nil, port=nil, username=nil, protocoltype=nil, audioswitch=nil, subscribeswitch=nil, silentframeswitch=nil, timesyncswitch=nil)
          @DeviceId = deviceid
          @Name = name
          @TransportProtocol = transportprotocol
          @Password = password
          @Description = description
          @Ip = ip
          @Port = port
          @Username = username
          @ProtocolType = protocoltype
          @AudioSwitch = audioswitch
          @SubscribeSwitch = subscribeswitch
          @SilentFrameSwitch = silentframeswitch
          @TimeSyncSwitch = timesyncswitch
        end

        def deserialize(params)
          @DeviceId = params['DeviceId']
          @Name = params['Name']
          @TransportProtocol = params['TransportProtocol']
          @Password = params['Password']
          @Description = params['Description']
          @Ip = params['Ip']
          @Port = params['Port']
          @Username = params['Username']
          @ProtocolType = params['ProtocolType']
          @AudioSwitch = params['AudioSwitch']
          @SubscribeSwitch = params['SubscribeSwitch']
          @SilentFrameSwitch = params['SilentFrameSwitch']
          @TimeSyncSwitch = params['TimeSyncSwitch']
        end
      end

      # UpdateUserDevice返回参数结构体
      class UpdateUserDeviceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回数据</p>
        # @type Data: :class:`Tencentcloud::Iss.v20230517.models.UpdateDeviceData`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateDeviceData.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 视觉理解计划信息
      class VLPlanInfo < TencentCloud::Common::AbstractModel
        # @param VLPlanId: <p>计划ID</p>
        # @type VLPlanId: String
        # @param Name: <p>计划名称</p>
        # @type Name: String
        # @param Describe: <p>计划描述</p>
        # @type Describe: String
        # @param VLTemplateId: <p>视觉理解模板ID</p>
        # @type VLTemplateId: String
        # @param Callback: <p>回调通知配置</p>
        # @type Callback: :class:`Tencentcloud::Iss.v20230517.models.CallbackURL`
        # @param FileExpires: <p>文件过期时间（秒）</p>
        # @type FileExpires: Integer
        # @param ChannelCount: <p>计划包含的通道数量</p>
        # @type ChannelCount: Integer
        # @param CreatedAt: <p>创建时间</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>最近一次更新时间</p>
        # @type UpdatedAt: String

        attr_accessor :VLPlanId, :Name, :Describe, :VLTemplateId, :Callback, :FileExpires, :ChannelCount, :CreatedAt, :UpdatedAt

        def initialize(vlplanid=nil, name=nil, describe=nil, vltemplateid=nil, callback=nil, fileexpires=nil, channelcount=nil, createdat=nil, updatedat=nil)
          @VLPlanId = vlplanid
          @Name = name
          @Describe = describe
          @VLTemplateId = vltemplateid
          @Callback = callback
          @FileExpires = fileexpires
          @ChannelCount = channelcount
          @CreatedAt = createdat
          @UpdatedAt = updatedat
        end

        def deserialize(params)
          @VLPlanId = params['VLPlanId']
          @Name = params['Name']
          @Describe = params['Describe']
          @VLTemplateId = params['VLTemplateId']
          unless params['Callback'].nil?
            @Callback = CallbackURL.new
            @Callback.deserialize(params['Callback'])
          end
          @FileExpires = params['FileExpires']
          @ChannelCount = params['ChannelCount']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
        end
      end

      # 视觉理解计划结果详情
      class VLPlanResultDetailInfo < TencentCloud::Common::AbstractModel
        # @param VLPlanResultId: <p>分析结果 ID</p>
        # @type VLPlanResultId: String
        # @param MediaType: <p>媒体类型，当前固定为 image</p>
        # @type MediaType: String
        # @param VLPlanId: <p>所属分析计划 ID</p>
        # @type VLPlanId: String
        # @param VLPlanName: <p>计划名称</p>
        # @type VLPlanName: String
        # @param ChannelId: <p>通道 ID</p>
        # @type ChannelId: String
        # @param ChannelName: <p>通道名称</p>
        # @type ChannelName: String
        # @param DeviceId: <p>设备 ID</p>
        # @type DeviceId: String
        # @param DeviceName: <p>设备名称</p>
        # @type DeviceName: String
        # @param OrganizationId: <p>所属组织 ID</p>
        # @type OrganizationId: String
        # @param OrganizationName: <p>所属组织名称</p>
        # @type OrganizationName: String
        # @param VLResultTimestamp: <p>分析时间戳（秒）</p>
        # @type VLResultTimestamp: Integer
        # @param SnapshotTimestamp: <p>图片模式截图时间戳（秒）</p>
        # @type SnapshotTimestamp: Integer
        # @param VideoStartTimestamp: <p>视频片段开始时间戳（秒）</p>
        # @type VideoStartTimestamp: Integer
        # @param VideoEndTimestamp: <p>视频片段结束时间戳（秒）</p>
        # @type VideoEndTimestamp: Integer
        # @param BilledFrameCount: <p>视频模式计费帧数</p>
        # @type BilledFrameCount: Integer
        # @param Content: <p>AI 分析结果内容（JSON 字符串）</p>
        # @type Content: String
        # @param ImageUrl: <p>截图临时下载 URL（有效期 300 秒）</p>
        # @type ImageUrl: String
        # @param ImageUrlExpire: <p>截图 URL 有效期（秒）</p>
        # @type ImageUrlExpire: Integer
        # @param CreatedAt: <p>创建时间，格式 2006-01-02 15:04:05</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间，格式 2006-01-02 15:04:05</p>
        # @type UpdatedAt: String

        attr_accessor :VLPlanResultId, :MediaType, :VLPlanId, :VLPlanName, :ChannelId, :ChannelName, :DeviceId, :DeviceName, :OrganizationId, :OrganizationName, :VLResultTimestamp, :SnapshotTimestamp, :VideoStartTimestamp, :VideoEndTimestamp, :BilledFrameCount, :Content, :ImageUrl, :ImageUrlExpire, :CreatedAt, :UpdatedAt

        def initialize(vlplanresultid=nil, mediatype=nil, vlplanid=nil, vlplanname=nil, channelid=nil, channelname=nil, deviceid=nil, devicename=nil, organizationid=nil, organizationname=nil, vlresulttimestamp=nil, snapshottimestamp=nil, videostarttimestamp=nil, videoendtimestamp=nil, billedframecount=nil, content=nil, imageurl=nil, imageurlexpire=nil, createdat=nil, updatedat=nil)
          @VLPlanResultId = vlplanresultid
          @MediaType = mediatype
          @VLPlanId = vlplanid
          @VLPlanName = vlplanname
          @ChannelId = channelid
          @ChannelName = channelname
          @DeviceId = deviceid
          @DeviceName = devicename
          @OrganizationId = organizationid
          @OrganizationName = organizationname
          @VLResultTimestamp = vlresulttimestamp
          @SnapshotTimestamp = snapshottimestamp
          @VideoStartTimestamp = videostarttimestamp
          @VideoEndTimestamp = videoendtimestamp
          @BilledFrameCount = billedframecount
          @Content = content
          @ImageUrl = imageurl
          @ImageUrlExpire = imageurlexpire
          @CreatedAt = createdat
          @UpdatedAt = updatedat
        end

        def deserialize(params)
          @VLPlanResultId = params['VLPlanResultId']
          @MediaType = params['MediaType']
          @VLPlanId = params['VLPlanId']
          @VLPlanName = params['VLPlanName']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
          @DeviceId = params['DeviceId']
          @DeviceName = params['DeviceName']
          @OrganizationId = params['OrganizationId']
          @OrganizationName = params['OrganizationName']
          @VLResultTimestamp = params['VLResultTimestamp']
          @SnapshotTimestamp = params['SnapshotTimestamp']
          @VideoStartTimestamp = params['VideoStartTimestamp']
          @VideoEndTimestamp = params['VideoEndTimestamp']
          @BilledFrameCount = params['BilledFrameCount']
          @Content = params['Content']
          @ImageUrl = params['ImageUrl']
          @ImageUrlExpire = params['ImageUrlExpire']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
        end
      end

      # 视觉理解计划结果信息
      class VLPlanResultInfo < TencentCloud::Common::AbstractModel
        # @param VLPlanResultId: <p>分析结果 ID</p>
        # @type VLPlanResultId: String
        # @param VLPlanId: <p>所属分析计划 ID</p>
        # @type VLPlanId: String
        # @param VLPlanName: <p>计划名称</p>
        # @type VLPlanName: String
        # @param ChannelId: <p>通道 ID</p>
        # @type ChannelId: String
        # @param ChannelName: <p>通道名称</p>
        # @type ChannelName: String
        # @param AnalysisMode: <p>分析模式：image=图片模式，video=视频模式（预留）</p>
        # @type AnalysisMode: String
        # @param VLResultTimestamp: <p>分析时间戳（秒）</p>
        # @type VLResultTimestamp: Integer
        # @param SnapshotTimestamp: <p>截图时间戳</p>
        # @type SnapshotTimestamp: Integer
        # @param VideoStartTimestamp: <p>视频开始时间戳</p>
        # @type VideoStartTimestamp: Integer
        # @param VideoEndTimestamp: <p>视频结束时间戳</p>
        # @type VideoEndTimestamp: Integer
        # @param BilledFrameCount: <p>视频模式计费帧数</p>
        # @type BilledFrameCount: Integer
        # @param Content: <p>AI 分析结果内容（JSON 字符串）</p>
        # @type Content: String
        # @param CreatedAt: <p>创建时间，格式 2006-01-02 15:04:05</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>更新时间，格式 2006-01-02 15:04:05</p>
        # @type UpdatedAt: String

        attr_accessor :VLPlanResultId, :VLPlanId, :VLPlanName, :ChannelId, :ChannelName, :AnalysisMode, :VLResultTimestamp, :SnapshotTimestamp, :VideoStartTimestamp, :VideoEndTimestamp, :BilledFrameCount, :Content, :CreatedAt, :UpdatedAt

        def initialize(vlplanresultid=nil, vlplanid=nil, vlplanname=nil, channelid=nil, channelname=nil, analysismode=nil, vlresulttimestamp=nil, snapshottimestamp=nil, videostarttimestamp=nil, videoendtimestamp=nil, billedframecount=nil, content=nil, createdat=nil, updatedat=nil)
          @VLPlanResultId = vlplanresultid
          @VLPlanId = vlplanid
          @VLPlanName = vlplanname
          @ChannelId = channelid
          @ChannelName = channelname
          @AnalysisMode = analysismode
          @VLResultTimestamp = vlresulttimestamp
          @SnapshotTimestamp = snapshottimestamp
          @VideoStartTimestamp = videostarttimestamp
          @VideoEndTimestamp = videoendtimestamp
          @BilledFrameCount = billedframecount
          @Content = content
          @CreatedAt = createdat
          @UpdatedAt = updatedat
        end

        def deserialize(params)
          @VLPlanResultId = params['VLPlanResultId']
          @VLPlanId = params['VLPlanId']
          @VLPlanName = params['VLPlanName']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
          @AnalysisMode = params['AnalysisMode']
          @VLResultTimestamp = params['VLResultTimestamp']
          @SnapshotTimestamp = params['SnapshotTimestamp']
          @VideoStartTimestamp = params['VideoStartTimestamp']
          @VideoEndTimestamp = params['VideoEndTimestamp']
          @BilledFrameCount = params['BilledFrameCount']
          @Content = params['Content']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
        end
      end

      # 视觉理解计划源素材 URL 信息
      class VLPlanResultSnapshotImageUrlInfo < TencentCloud::Common::AbstractModel
        # @param VLPlanResultId: <p>分析结果 ID</p>
        # @type VLPlanResultId: String
        # @param SourceFileURL: <p>源素材下载 URL（失败时为空）</p>
        # @type SourceFileURL: String
        # @param Expire: <p>URL 有效期（秒，失败时为 0）</p>
        # @type Expire: Integer
        # @param ErrMsg: <p>错误信息（失败时有值）</p>
        # @type ErrMsg: String

        attr_accessor :VLPlanResultId, :SourceFileURL, :Expire, :ErrMsg

        def initialize(vlplanresultid=nil, sourcefileurl=nil, expire=nil, errmsg=nil)
          @VLPlanResultId = vlplanresultid
          @SourceFileURL = sourcefileurl
          @Expire = expire
          @ErrMsg = errmsg
        end

        def deserialize(params)
          @VLPlanResultId = params['VLPlanResultId']
          @SourceFileURL = params['SourceFileURL']
          @Expire = params['Expire']
          @ErrMsg = params['ErrMsg']
        end
      end

      # 视觉理解模板信息
      class VLTemplateInfo < TencentCloud::Common::AbstractModel
        # @param VLTemplateId: <p>模板ID</p>
        # @type VLTemplateId: String
        # @param AIModel: <p>AI 模型</p><p>枚举值：</p><ul><li>IVC-G： 视图默认大模型</li></ul>
        # @type AIModel: String
        # @param Name: <p>AI场景名称</p>
        # @type Name: String
        # @param Describe: <p>AI场景描述</p>
        # @type Describe: String
        # @param Prompt: <p>提示词</p>
        # @type Prompt: String
        # @param AnalysisMode: <p>分析模式</p><p>枚举值：</p><ul><li>image： 图片模式</li><li>video： 视频模式</li></ul>
        # @type AnalysisMode: String
        # @param ImageConfig: <p>图片场景配置</p>
        # @type ImageConfig: :class:`Tencentcloud::Iss.v20230517.models.ImageSceneInfo`
        # @param Times: <p>生效时段列表</p>
        # @type Times: Array
        # @param CreatedAt: <p>创建时间</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>最近一次更新时间</p>
        # @type UpdatedAt: String
        # @param IsUsed: <p>是否关联到视觉理解计划</p>
        # @type IsUsed: Boolean
        # @param VideoConfig: <p>视频场景配置</p>
        # @type VideoConfig: :class:`Tencentcloud::Iss.v20230517.models.VideoSceneInfo`

        attr_accessor :VLTemplateId, :AIModel, :Name, :Describe, :Prompt, :AnalysisMode, :ImageConfig, :Times, :CreatedAt, :UpdatedAt, :IsUsed, :VideoConfig

        def initialize(vltemplateid=nil, aimodel=nil, name=nil, describe=nil, prompt=nil, analysismode=nil, imageconfig=nil, times=nil, createdat=nil, updatedat=nil, isused=nil, videoconfig=nil)
          @VLTemplateId = vltemplateid
          @AIModel = aimodel
          @Name = name
          @Describe = describe
          @Prompt = prompt
          @AnalysisMode = analysismode
          @ImageConfig = imageconfig
          @Times = times
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @IsUsed = isused
          @VideoConfig = videoconfig
        end

        def deserialize(params)
          @VLTemplateId = params['VLTemplateId']
          @AIModel = params['AIModel']
          @Name = params['Name']
          @Describe = params['Describe']
          @Prompt = params['Prompt']
          @AnalysisMode = params['AnalysisMode']
          unless params['ImageConfig'].nil?
            @ImageConfig = ImageSceneInfo.new
            @ImageConfig.deserialize(params['ImageConfig'])
          end
          unless params['Times'].nil?
            @Times = []
            params['Times'].each do |i|
              effectivetime_tmp = EffectiveTime.new
              effectivetime_tmp.deserialize(i)
              @Times << effectivetime_tmp
            end
          end
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          @IsUsed = params['IsUsed']
          unless params['VideoConfig'].nil?
            @VideoConfig = VideoSceneInfo.new
            @VideoConfig.deserialize(params['VideoConfig'])
          end
        end
      end

      # 本地录像下载任务
      class VideoDownloadTask < TencentCloud::Common::AbstractModel
        # @param DownloadTaskId: <p>下载任务 ID</p>
        # @type DownloadTaskId: String
        # @param ChannelId: <p>通道 ID</p>
        # @type ChannelId: String
        # @param ChannelName: <p>通道名称</p>
        # @type ChannelName: String
        # @param ChannelCode: <p>通道编码</p>
        # @type ChannelCode: String
        # @param DeviceName: <p>设备名称</p>
        # @type DeviceName: String
        # @param DeviceCode: <p>设备编码</p>
        # @type DeviceCode: String
        # @param Status: <p>任务状态（0：未执行；1：执行中；2 任务完成；<br>3：任务失败）</p>
        # @type Status: Integer
        # @param VideoTimeSection: <p>下载录像时间段</p>
        # @type VideoTimeSection: String
        # @param Scale: <p>倍速</p>
        # @type Scale: Integer
        # @param DownloadTime: <p>下载时长</p><p>单位：秒</p>
        # @type DownloadTime: Integer
        # @param VideoSize: <p>录像大小</p><p>单位：字节（Byte）</p>
        # @type VideoSize: Integer
        # @param StartTime: <p>任务开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>任务结束时间</p>
        # @type EndTime: String
        # @param FileDownloadUrl: <p>文件下载地址</p>
        # @type FileDownloadUrl: String
        # @param FailedReason: <p>失败原因</p>
        # @type FailedReason: String
        # @param Expire: <p>生命周期规则，热存天数</p>
        # @type Expire: Integer
        # @param PreviewUrl: <p>mp4预览地址</p>
        # @type PreviewUrl: String

        attr_accessor :DownloadTaskId, :ChannelId, :ChannelName, :ChannelCode, :DeviceName, :DeviceCode, :Status, :VideoTimeSection, :Scale, :DownloadTime, :VideoSize, :StartTime, :EndTime, :FileDownloadUrl, :FailedReason, :Expire, :PreviewUrl

        def initialize(downloadtaskid=nil, channelid=nil, channelname=nil, channelcode=nil, devicename=nil, devicecode=nil, status=nil, videotimesection=nil, scale=nil, downloadtime=nil, videosize=nil, starttime=nil, endtime=nil, filedownloadurl=nil, failedreason=nil, expire=nil, previewurl=nil)
          @DownloadTaskId = downloadtaskid
          @ChannelId = channelid
          @ChannelName = channelname
          @ChannelCode = channelcode
          @DeviceName = devicename
          @DeviceCode = devicecode
          @Status = status
          @VideoTimeSection = videotimesection
          @Scale = scale
          @DownloadTime = downloadtime
          @VideoSize = videosize
          @StartTime = starttime
          @EndTime = endtime
          @FileDownloadUrl = filedownloadurl
          @FailedReason = failedreason
          @Expire = expire
          @PreviewUrl = previewurl
        end

        def deserialize(params)
          @DownloadTaskId = params['DownloadTaskId']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
          @ChannelCode = params['ChannelCode']
          @DeviceName = params['DeviceName']
          @DeviceCode = params['DeviceCode']
          @Status = params['Status']
          @VideoTimeSection = params['VideoTimeSection']
          @Scale = params['Scale']
          @DownloadTime = params['DownloadTime']
          @VideoSize = params['VideoSize']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @FileDownloadUrl = params['FileDownloadUrl']
          @FailedReason = params['FailedReason']
          @Expire = params['Expire']
          @PreviewUrl = params['PreviewUrl']
        end
      end

      # 录像下载任务数据结构
      class VideoDownloadTaskData < TencentCloud::Common::AbstractModel
        # @param DownloadTaskId: 下载任务ID
        # @type DownloadTaskId: String

        attr_accessor :DownloadTaskId

        def initialize(downloadtaskid=nil)
          @DownloadTaskId = downloadtaskid
        end

        def deserialize(params)
          @DownloadTaskId = params['DownloadTaskId']
        end
      end

      # 视频场景配置
      class VideoSceneInfo < TencentCloud::Common::AbstractModel
        # @param Interval: <p>分析周期（秒）：每隔多少秒从云端录像中截取一个视频片段进行分析。例如 Interval=3600、Duration=600，表示每隔1小时 取一个 10 分钟的视频片段进行分析。需满足 Duration ≤ Interval，否则相邻片段将重叠。取值范围［5,86400］。</p>
        # @type Interval: Integer
        # @param Duration: <p>分析片段时长（秒）：每次分析截取的视频片段长度，即单次分析覆盖的视频时长。取值范围［5,12800］。</p>
        # @type Duration: Integer
        # @param Fps: <p>抽帧率（FPS）：在片段内每隔1/Fps 秒截取一帧进行分析。取值越大，分析越精细，单次分析的帧数越多。默认值1，取值范围［0.1,1</p>
        # @type Fps: Float

        attr_accessor :Interval, :Duration, :Fps

        def initialize(interval=nil, duration=nil, fps=nil)
          @Interval = interval
          @Duration = duration
          @Fps = fps
        end

        def deserialize(params)
          @Interval = params['Interval']
          @Duration = params['Duration']
          @Fps = params['Fps']
        end
      end

      # 截图配置信息
      class VideoSnapshotConfigInfo < TencentCloud::Common::AbstractModel
        # @param ConfigId: <p>截图配置Id</p>
        # @type ConfigId: String
        # @param Name: <p>截图配置名称</p>
        # @type Name: String
        # @param TemplateId: <p>截图模板Id</p>
        # @type TemplateId: String
        # @param TemplateName: <p>截图模板名称</p>
        # @type TemplateName: String
        # @param Type: <p>截图类型</p><p>枚举值：</p><ul><li>1： 实时截帧</li><li>2： 低频截帧</li></ul>
        # @type Type: Integer
        # @param FileExpires: <p>图片存储天数</p><p>单位：天</p>
        # @type FileExpires: Integer
        # @param Callback: <p>回调配置</p>
        # @type Callback: :class:`Tencentcloud::Iss.v20230517.models.CallbackURL`
        # @param RelatedChannelCount: <p>截图配置关联的通道数</p>
        # @type RelatedChannelCount: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>最近一次更新时间</p>
        # @type UpdateTime: String

        attr_accessor :ConfigId, :Name, :TemplateId, :TemplateName, :Type, :FileExpires, :Callback, :RelatedChannelCount, :CreateTime, :UpdateTime

        def initialize(configid=nil, name=nil, templateid=nil, templatename=nil, type=nil, fileexpires=nil, callback=nil, relatedchannelcount=nil, createtime=nil, updatetime=nil)
          @ConfigId = configid
          @Name = name
          @TemplateId = templateid
          @TemplateName = templatename
          @Type = type
          @FileExpires = fileexpires
          @Callback = callback
          @RelatedChannelCount = relatedchannelcount
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @Name = params['Name']
          @TemplateId = params['TemplateId']
          @TemplateName = params['TemplateName']
          @Type = params['Type']
          @FileExpires = params['FileExpires']
          unless params['Callback'].nil?
            @Callback = CallbackURL.new
            @Callback.deserialize(params['Callback'])
          end
          @RelatedChannelCount = params['RelatedChannelCount']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 视频截图信息
      class VideoSnapshotInfo < TencentCloud::Common::AbstractModel
        # @param ImageId: <p>图片Id</p>
        # @type ImageId: String
        # @param ConfigId: <p>截图配置Id</p>
        # @type ConfigId: String
        # @param ConfigName: <p>截图配置名称</p>
        # @type ConfigName: String
        # @param ChannelId: <p>通道Id</p>
        # @type ChannelId: String
        # @param ChannelName: <p>通道名称</p>
        # @type ChannelName: String
        # @param Type: <p>截图类型</p><p>枚举值：</p><ul><li>1： 实时截帧</li><li>2： 低频截帧</li></ul>
        # @type Type: Integer
        # @param ImageUrl: <p>图片Url</p>
        # @type ImageUrl: String
        # @param ImageUrlExpires: <p>图片Url有效期</p>
        # @type ImageUrlExpires: Integer
        # @param Timestamp: <p>截图时间点</p>
        # @type Timestamp: Integer
        # @param FileSize: <p>图片大小</p><p>单位：字节</p>
        # @type FileSize: Integer

        attr_accessor :ImageId, :ConfigId, :ConfigName, :ChannelId, :ChannelName, :Type, :ImageUrl, :ImageUrlExpires, :Timestamp, :FileSize

        def initialize(imageid=nil, configid=nil, configname=nil, channelid=nil, channelname=nil, type=nil, imageurl=nil, imageurlexpires=nil, timestamp=nil, filesize=nil)
          @ImageId = imageid
          @ConfigId = configid
          @ConfigName = configname
          @ChannelId = channelid
          @ChannelName = channelname
          @Type = type
          @ImageUrl = imageurl
          @ImageUrlExpires = imageurlexpires
          @Timestamp = timestamp
          @FileSize = filesize
        end

        def deserialize(params)
          @ImageId = params['ImageId']
          @ConfigId = params['ConfigId']
          @ConfigName = params['ConfigName']
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
          @Type = params['Type']
          @ImageUrl = params['ImageUrl']
          @ImageUrlExpires = params['ImageUrlExpires']
          @Timestamp = params['Timestamp']
          @FileSize = params['FileSize']
        end
      end

      # 截图模板信息
      class VideoSnapshotTemplateInfo < TencentCloud::Common::AbstractModel
        # @param TemplateId: <p>截图模板Id</p>
        # @type TemplateId: String
        # @param Name: <p>截图模板名称</p>
        # @type Name: String
        # @param Type: <p>截图类型</p><p>枚举值：</p><ul><li>1： 实时截帧</li><li>2： 低频截帧</li></ul>
        # @type Type: Integer
        # @param Interval: <p>截帧频率</p>
        # @type Interval: Integer
        # @param MultiMode: <p>多张模式</p>
        # @type MultiMode: :class:`Tencentcloud::Iss.v20230517.models.MultiVideoSnapshotMode`
        # @param Times: <p>生效时段</p>
        # @type Times: Array
        # @param RelatedConfigCount: <p>模板关联的配置数</p>
        # @type RelatedConfigCount: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>最近一次更新时间</p>
        # @type UpdateTime: String

        attr_accessor :TemplateId, :Name, :Type, :Interval, :MultiMode, :Times, :RelatedConfigCount, :CreateTime, :UpdateTime

        def initialize(templateid=nil, name=nil, type=nil, interval=nil, multimode=nil, times=nil, relatedconfigcount=nil, createtime=nil, updatetime=nil)
          @TemplateId = templateid
          @Name = name
          @Type = type
          @Interval = interval
          @MultiMode = multimode
          @Times = times
          @RelatedConfigCount = relatedconfigcount
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @TemplateId = params['TemplateId']
          @Name = params['Name']
          @Type = params['Type']
          @Interval = params['Interval']
          unless params['MultiMode'].nil?
            @MultiMode = MultiVideoSnapshotMode.new
            @MultiMode.deserialize(params['MultiMode'])
          end
          unless params['Times'].nil?
            @Times = []
            params['Times'].each do |i|
              effectivetime_tmp = EffectiveTime.new
              effectivetime_tmp.deserialize(i)
              @Times << effectivetime_tmp
            end
          end
          @RelatedConfigCount = params['RelatedConfigCount']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

    end
  end
end

