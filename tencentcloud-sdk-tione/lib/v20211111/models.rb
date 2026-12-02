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
  module Tione
    module V20211111
      # 访问规则
      class AccessRule < TencentCloud::Common::AbstractModel
        # @param Module: <p>模块</p>
        # @type Module: String
        # @param ActionType: <p>功能权限点</p>
        # @type ActionType: Array
        # @param DataActionType: <p>数据权限点</p>
        # @type DataActionType: Array
        # @param ActionTypeName: <p>功能权限点名称</p>
        # @type ActionTypeName: Array

        attr_accessor :Module, :ActionType, :DataActionType, :ActionTypeName

        def initialize(_module=nil, actiontype=nil, dataactiontype=nil, actiontypename=nil)
          @Module = _module
          @ActionType = actiontype
          @DataActionType = dataactiontype
          @ActionTypeName = actiontypename
        end

        def deserialize(params)
          @Module = params['Module']
          @ActionType = params['ActionType']
          @DataActionType = params['DataActionType']
          @ActionTypeName = params['ActionTypeName']
        end
      end

      # 聚合后的公共算法版本
      class AggregatePublicAlgoVersion < TencentCloud::Common::AbstractModel
        # @param GroupName: 用于聚合的系列名字
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupName: String
        # @param PublicAlgoVersions: 算法公共版本列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicAlgoVersions: Array

        attr_accessor :GroupName, :PublicAlgoVersions

        def initialize(groupname=nil, publicalgoversions=nil)
          @GroupName = groupname
          @PublicAlgoVersions = publicalgoversions
        end

        def deserialize(params)
          @GroupName = params['GroupName']
          unless params['PublicAlgoVersions'].nil?
            @PublicAlgoVersions = []
            params['PublicAlgoVersions'].each do |i|
              publicalgoversion_tmp = PublicAlgoVersion.new
              publicalgoversion_tmp.deserialize(i)
              @PublicAlgoVersions << publicalgoversion_tmp
            end
          end
        end
      end

      # 描述标注任务详细信息
      class AnnotationTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>标注任务id</p>
        # @type TaskId: String
        # @param TaskName: <p>标注任务名称</p>
        # @type TaskName: String
        # @param DatasetId: <p>数据集id</p>
        # @type DatasetId: String
        # @param DatasetName: <p>数据集名称</p>
        # @type DatasetName: String
        # @param SceneName: <p>标注场景名称</p>
        # @type SceneName: String
        # @param LabelValueList: <p>标注任务的label信息数组</p>
        # @type LabelValueList: Array
        # @param CamTagList: <p>tag详情数组</p>
        # @type CamTagList: Array
        # @param Status: <p>任务状态</p>
        # @type Status: Integer
        # @param AbnormalMsg: <p>创建任务失败原因说明</p>
        # @type AbnormalMsg: String
        # @param IsSubmitting: <p>标注任务是否正在提交</p>
        # @type IsSubmitting: Boolean
        # @param TaskNote: <p>任务详情描述</p>
        # @type TaskNote: String
        # @param DataSetVersion: <p>数据集版本</p>
        # @type DataSetVersion: String
        # @param NumAnnotated: <p>已经标注的图片数量</p>
        # @type NumAnnotated: Integer
        # @param NumTotal: <p>标注的总图片数量</p>
        # @type NumTotal: Integer
        # @param CreateTime: <p>创建任务的时间戳</p>
        # @type CreateTime: Integer
        # @param OcrToolType: <p>Ocr Tool Type</p>
        # @type OcrToolType: Integer
        # @param OcrTextAttributeAnnotateEnable: <p>Ocr Text Attribute Annotate Enable</p>
        # @type OcrTextAttributeAnnotateEnable: Boolean
        # @param ExportFormat: <p>导出格式</p>
        # @type ExportFormat: String
        # @param SubmittingErrorMsg: <p>提交错误说明</p>
        # @type SubmittingErrorMsg: String
        # @param OcrAnnotationContentType: <p>ocr任务类型：1-识别。2-智能结构化</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrAnnotationContentType: Integer
        # @param EnableAuxiliaryAnnotation: <p>OCR任务：是否启用辅助标注</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableAuxiliaryAnnotation: Boolean
        # @param DatasetCreator: <p>数据集创建者UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetCreator: String
        # @param Creator: <p>任务创建者UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Creator: String
        # @param DatasetCreatorName: <p>数据集创建者名称</p>
        # @type DatasetCreatorName: String
        # @param CreatorName: <p>任务创建者名称</p>
        # @type CreatorName: String
        # @param TaskStatus: <p>标注任务状态枚举</p><p>枚举值：</p><ul><li>CREATING： 创建中</li><li>CREATE_SUCCESS： 创建成功，可标注</li><li>CREATE_FAILED： 创建失败</li><li>SUBMITTING： 提交中</li><li>SUBMIT_SUCCESS： 提交成功，需重启才可标注</li><li>SUBMIT_FAILED： 提交失败</li><li>ABNORMAL： 数据版本异常，需删除重建（大模型场景）</li></ul>
        # @type TaskStatus: String

        attr_accessor :TaskId, :TaskName, :DatasetId, :DatasetName, :SceneName, :LabelValueList, :CamTagList, :Status, :AbnormalMsg, :IsSubmitting, :TaskNote, :DataSetVersion, :NumAnnotated, :NumTotal, :CreateTime, :OcrToolType, :OcrTextAttributeAnnotateEnable, :ExportFormat, :SubmittingErrorMsg, :OcrAnnotationContentType, :EnableAuxiliaryAnnotation, :DatasetCreator, :Creator, :DatasetCreatorName, :CreatorName, :TaskStatus

        def initialize(taskid=nil, taskname=nil, datasetid=nil, datasetname=nil, scenename=nil, labelvaluelist=nil, camtaglist=nil, status=nil, abnormalmsg=nil, issubmitting=nil, tasknote=nil, datasetversion=nil, numannotated=nil, numtotal=nil, createtime=nil, ocrtooltype=nil, ocrtextattributeannotateenable=nil, exportformat=nil, submittingerrormsg=nil, ocrannotationcontenttype=nil, enableauxiliaryannotation=nil, datasetcreator=nil, creator=nil, datasetcreatorname=nil, creatorname=nil, taskstatus=nil)
          @TaskId = taskid
          @TaskName = taskname
          @DatasetId = datasetid
          @DatasetName = datasetname
          @SceneName = scenename
          @LabelValueList = labelvaluelist
          @CamTagList = camtaglist
          @Status = status
          @AbnormalMsg = abnormalmsg
          @IsSubmitting = issubmitting
          @TaskNote = tasknote
          @DataSetVersion = datasetversion
          @NumAnnotated = numannotated
          @NumTotal = numtotal
          @CreateTime = createtime
          @OcrToolType = ocrtooltype
          @OcrTextAttributeAnnotateEnable = ocrtextattributeannotateenable
          @ExportFormat = exportformat
          @SubmittingErrorMsg = submittingerrormsg
          @OcrAnnotationContentType = ocrannotationcontenttype
          @EnableAuxiliaryAnnotation = enableauxiliaryannotation
          @DatasetCreator = datasetcreator
          @Creator = creator
          @DatasetCreatorName = datasetcreatorname
          @CreatorName = creatorname
          @TaskStatus = taskstatus
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @DatasetId = params['DatasetId']
          @DatasetName = params['DatasetName']
          @SceneName = params['SceneName']
          unless params['LabelValueList'].nil?
            @LabelValueList = []
            params['LabelValueList'].each do |i|
              labelvalue_tmp = LabelValue.new
              labelvalue_tmp.deserialize(i)
              @LabelValueList << labelvalue_tmp
            end
          end
          unless params['CamTagList'].nil?
            @CamTagList = []
            params['CamTagList'].each do |i|
              camtag_tmp = CamTag.new
              camtag_tmp.deserialize(i)
              @CamTagList << camtag_tmp
            end
          end
          @Status = params['Status']
          @AbnormalMsg = params['AbnormalMsg']
          @IsSubmitting = params['IsSubmitting']
          @TaskNote = params['TaskNote']
          @DataSetVersion = params['DataSetVersion']
          @NumAnnotated = params['NumAnnotated']
          @NumTotal = params['NumTotal']
          @CreateTime = params['CreateTime']
          @OcrToolType = params['OcrToolType']
          @OcrTextAttributeAnnotateEnable = params['OcrTextAttributeAnnotateEnable']
          @ExportFormat = params['ExportFormat']
          @SubmittingErrorMsg = params['SubmittingErrorMsg']
          @OcrAnnotationContentType = params['OcrAnnotationContentType']
          @EnableAuxiliaryAnnotation = params['EnableAuxiliaryAnnotation']
          @DatasetCreator = params['DatasetCreator']
          @Creator = params['Creator']
          @DatasetCreatorName = params['DatasetCreatorName']
          @CreatorName = params['CreatorName']
          @TaskStatus = params['TaskStatus']
        end
      end

      # 镜像属性
      class Attribute < TencentCloud::Common::AbstractModel
        # @param Type: 为‘List’时属性值取Values 否则取Value
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Key: 属性key
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: 属性值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String
        # @param Values: 属性值列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Values: Array

        attr_accessor :Type, :Key, :Value, :Values

        def initialize(type=nil, key=nil, value=nil, values=nil)
          @Type = type
          @Key = key
          @Value = value
          @Values = values
        end

        def deserialize(params)
          @Type = params['Type']
          @Key = params['Key']
          @Value = params['Value']
          @Values = params['Values']
        end
      end

      # 在线服务的 AuthToken 数据
      class AuthToken < TencentCloud::Common::AbstractModel
        # @param Base: AuthToken 基础信息
        # @type Base: :class:`Tencentcloud::Tione.v20211111.models.AuthTokenBase`
        # @param Limits: AuthToken 限流数组
        # @type Limits: Array

        attr_accessor :Base, :Limits

        def initialize(base=nil, limits=nil)
          @Base = base
          @Limits = limits
        end

        def deserialize(params)
          unless params['Base'].nil?
            @Base = AuthTokenBase.new
            @Base.deserialize(params['Base'])
          end
          unless params['Limits'].nil?
            @Limits = []
            params['Limits'].each do |i|
              authtokenlimit_tmp = AuthTokenLimit.new
              authtokenlimit_tmp.deserialize(i)
              @Limits << authtokenlimit_tmp
            end
          end
        end
      end

      # AuthToken 的基础信息
      class AuthTokenBase < TencentCloud::Common::AbstractModel
        # @param Value: token 值
        # @type Value: String
        # @param Name: token 别名
        # @type Name: String
        # @param Description: token 描述
        # @type Description: String
        # @param CreateTime: token 创建时间
        # @type CreateTime: String
        # @param Status: token状态
        # @type Status: String
        # @param Id: token的唯一id，与value一一对应，重置后id也会一并变化
        # @type Id: String

        attr_accessor :Value, :Name, :Description, :CreateTime, :Status, :Id

        def initialize(value=nil, name=nil, description=nil, createtime=nil, status=nil, id=nil)
          @Value = value
          @Name = name
          @Description = description
          @CreateTime = createtime
          @Status = status
          @Id = id
        end

        def deserialize(params)
          @Value = params['Value']
          @Name = params['Name']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          @Id = params['Id']
        end
      end

      # AuthToken 限流信息
      class AuthTokenLimit < TencentCloud::Common::AbstractModel
        # @param Strategy: 限频策略：PerMinute 每分钟限频；PerDay 每日限频
        # @type Strategy: String
        # @param Max: 上限值
        # @type Max: Integer

        attr_accessor :Strategy, :Max

        def initialize(strategy=nil, max=nil)
          @Strategy = strategy
          @Max = max
        end

        def deserialize(params)
          @Strategy = params['Strategy']
          @Max = params['Max']
        end
      end

      # CBS存储配置
      class CBSConfig < TencentCloud::Common::AbstractModel
        # @param VolumeSizeInGB: 存储大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeSizeInGB: Integer

        attr_accessor :VolumeSizeInGB

        def initialize(volumesizeingb=nil)
          @VolumeSizeInGB = volumesizeingb
        end

        def deserialize(params)
          @VolumeSizeInGB = params['VolumeSizeInGB']
        end
      end

      # CFS存储的配置
      class CFSConfig < TencentCloud::Common::AbstractModel
        # @param Id: <p>cfs的实例的ID</p>
        # @type Id: String
        # @param Path: <p>存储的路径</p>
        # @type Path: String
        # @param MountType: <p>cfs的挂载类型，可选值为：STORAGE、SOURCE 分别表示存储拓展模式和数据源模式，默认为 STORAGE</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MountType: String
        # @param Protocol: <p>协议 1: NFS, 2: TURBO</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Protocol: String
        # @param IsPresetStorage: <p>是否平台预置存储</p>
        # @type IsPresetStorage: Boolean

        attr_accessor :Id, :Path, :MountType, :Protocol, :IsPresetStorage

        def initialize(id=nil, path=nil, mounttype=nil, protocol=nil, ispresetstorage=nil)
          @Id = id
          @Path = path
          @MountType = mounttype
          @Protocol = protocol
          @IsPresetStorage = ispresetstorage
        end

        def deserialize(params)
          @Id = params['Id']
          @Path = params['Path']
          @MountType = params['MountType']
          @Protocol = params['Protocol']
          @IsPresetStorage = params['IsPresetStorage']
        end
      end

      # 配置CFSTurbo参数
      class CFSTurbo < TencentCloud::Common::AbstractModel
        # @param Id: CFSTurbo实例id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Path: CFSTurbo路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String

        attr_accessor :Id, :Path

        def initialize(id=nil, path=nil)
          @Id = id
          @Path = path
        end

        def deserialize(params)
          @Id = params['Id']
          @Path = params['Path']
        end
      end

      # cam详细信息
      class CamTag < TencentCloud::Common::AbstractModel
        # @param Key: tag键值
        # @type Key: String
        # @param Value: tag值
        # @type Value: String

        attr_accessor :Key, :Value

        def initialize(key=nil, value=nil)
          @Key = key
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
        end
      end

      # ChatCompletion请求参数结构体
      class ChatCompletionRequest < TencentCloud::Common::AbstractModel
        # @param Model: <p>对话的目标模型ID。<br>自行部署的开源大模型聊天：部署的模型服务组ID，形如ms-q7pfr29p。</p>
        # @type Model: String
        # @param Messages: <p>输入对话历史。旧的对话在前，数组中最后一项应该为这次的问题。</p>
        # @type Messages: Array
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Temperature: <p>仅当模型为自行部署的开源大模型时生效。采样随机值，默认值为0.7，取值范围[0,2]。较高的值(如0.8)将使输出更加随机，而较低的值(如0.2)将使输出更加确定。建议仅修改此参数或TopP，但不建议两者都修改。</p>
        # @type Temperature: Float
        # @param TopP: <p>仅当模型为自行部署的开源大模型时生效。核采样，默认值为1，取值范围[0,1]。指的是预先设置一个概率界限 p，然后将所有可能生成的token，根据概率大小从高到低排列，依次选取。当这些选取的token的累积概率大于或等于 p 值时停止，然后从已经选取的token中进行采样，生成下一个token。例如top_p为0.1时意味着模型只考虑累积概率为10%的token。建议仅修改此参数或Temperature，不建议两者都修改。</p>
        # @type TopP: Float
        # @param MaxTokens: <p>仅当模型为自行部署的开源大模型时生效。默认 512，模型可生成内容的最长 token 数量，最大不能超过模型支持的上下文长度。</p>
        # @type MaxTokens: Integer

        attr_accessor :Model, :Messages, :TiProjectId, :Temperature, :TopP, :MaxTokens

        def initialize(model=nil, messages=nil, tiprojectid=nil, temperature=nil, topp=nil, maxtokens=nil)
          @Model = model
          @Messages = messages
          @TiProjectId = tiprojectid
          @Temperature = temperature
          @TopP = topp
          @MaxTokens = maxtokens
        end

        def deserialize(params)
          @Model = params['Model']
          unless params['Messages'].nil?
            @Messages = []
            params['Messages'].each do |i|
              message_tmp = Message.new
              message_tmp.deserialize(i)
              @Messages << message_tmp
            end
          end
          @TiProjectId = params['TiProjectId']
          @Temperature = params['Temperature']
          @TopP = params['TopP']
          @MaxTokens = params['MaxTokens']
        end
      end

      # ChatCompletion返回参数结构体
      class ChatCompletionResponse < TencentCloud::Common::AbstractModel
        # @param Model: <p>对话的模型服务组ID</p>
        # @type Model: String
        # @param Choices: <p>本次问答的答案。</p>
        # @type Choices: Array
        # @param Id: <p>会话Id。</p>
        # @type Id: String
        # @param Usage: <p>token统计</p>
        # @type Usage: :class:`Tencentcloud::Tione.v20211111.models.Usage`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Model, :Choices, :Id, :Usage, :RequestId

        def initialize(model=nil, choices=nil, id=nil, usage=nil, requestid=nil)
          @Model = model
          @Choices = choices
          @Id = id
          @Usage = usage
          @RequestId = requestid
        end

        def deserialize(params)
          @Model = params['Model']
          unless params['Choices'].nil?
            @Choices = []
            params['Choices'].each do |i|
              choice_tmp = Choice.new
              choice_tmp.deserialize(i)
              @Choices << choice_tmp
            end
          end
          @Id = params['Id']
          unless params['Usage'].nil?
            @Usage = Usage.new
            @Usage.deserialize(params['Usage'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 对话结果
      class Choice < TencentCloud::Common::AbstractModel
        # @param Message: 对话结果
        # @type Message: :class:`Tencentcloud::Tione.v20211111.models.Message`
        # @param FinishReason: 结束理由: stop, length, content_filter, null
        # @type FinishReason: String
        # @param Index: 序号
        # @type Index: Integer

        attr_accessor :Message, :FinishReason, :Index

        def initialize(message=nil, finishreason=nil, index=nil)
          @Message = message
          @FinishReason = finishreason
          @Index = index
        end

        def deserialize(params)
          unless params['Message'].nil?
            @Message = Message.new
            @Message.deserialize(params['Message'])
          end
          @FinishReason = params['FinishReason']
          @Index = params['Index']
        end
      end

      # 代码仓库配置
      class CodeRepoConfig < TencentCloud::Common::AbstractModel
        # @param Id: 代码仓库Id
        # @type Id: String
        # @param TargetPath: 代码仓下载目标地址
        # @type TargetPath: String

        attr_accessor :Id, :TargetPath

        def initialize(id=nil, targetpath=nil)
          @Id = id
          @TargetPath = targetpath
        end

        def deserialize(params)
          @Id = params['Id']
          @TargetPath = params['TargetPath']
        end
      end

      # 容器信息
      class Container < TencentCloud::Common::AbstractModel
        # @param Name: 名字
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param ContainerId: id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContainerId: String
        # @param Image: 镜像地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Image: String
        # @param Status: 容器状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: :class:`Tencentcloud::Tione.v20211111.models.ContainerStatus`

        attr_accessor :Name, :ContainerId, :Image, :Status

        def initialize(name=nil, containerid=nil, image=nil, status=nil)
          @Name = name
          @ContainerId = containerid
          @Image = image
          @Status = status
        end

        def deserialize(params)
          @Name = params['Name']
          @ContainerId = params['ContainerId']
          @Image = params['Image']
          unless params['Status'].nil?
            @Status = ContainerStatus.new
            @Status.deserialize(params['Status'])
          end
        end
      end

      # 容器状态
      class ContainerStatus < TencentCloud::Common::AbstractModel
        # @param RestartCount: 重启次数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RestartCount: Integer
        # @param State: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String
        # @param Ready: 是否就绪
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Ready: Boolean
        # @param Reason: 状态原因
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Reason: String
        # @param Message: 容器的错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String

        attr_accessor :RestartCount, :State, :Ready, :Reason, :Message

        def initialize(restartcount=nil, state=nil, ready=nil, reason=nil, message=nil)
          @RestartCount = restartcount
          @State = state
          @Ready = ready
          @Reason = reason
          @Message = message
        end

        def deserialize(params)
          @RestartCount = params['RestartCount']
          @State = params['State']
          @Ready = params['Ready']
          @Reason = params['Reason']
          @Message = params['Message']
        end
      end

      # cos的路径信息
      class CosPathInfo < TencentCloud::Common::AbstractModel
        # @param Bucket: <p>存储桶</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Bucket: String
        # @param Region: <p>所在地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param Paths: <p>路径列表，目前只支持单个</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Paths: Array
        # @param MountParams: <p>COSFS 自定义挂载参数，用于覆盖 cosfs2 默认配置。</p>
        # @type MountParams: String

        attr_accessor :Bucket, :Region, :Paths, :MountParams

        def initialize(bucket=nil, region=nil, paths=nil, mountparams=nil)
          @Bucket = bucket
          @Region = region
          @Paths = paths
          @MountParams = mountparams
        end

        def deserialize(params)
          @Bucket = params['Bucket']
          @Region = params['Region']
          @Paths = params['Paths']
          @MountParams = params['MountParams']
        end
      end

      # CreateDataSource请求参数结构体
      class CreateDataSourceRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Name: <p>数据源名称</p>
        # @type Name: String
        # @param Type: <p>数据源类型英文名</p>
        # @type Type: String
        # @param Permission: <p>数据源权限，取值有RW RO</p>
        # @type Permission: String
        # @param StorageId: <p>存储实例ID</p>
        # @type StorageId: String
        # @param MountConfigure: <p>数据源挂载配置</p>
        # @type MountConfigure: :class:`Tencentcloud::Tione.v20211111.models.MountConfigureInfo`
        # @param Tags: <p>标签配置</p>
        # @type Tags: Array
        # @param ContainerPath: <p>挂载数据源时默认填充的容器内路径</p>
        # @type ContainerPath: String

        attr_accessor :TiProjectId, :Name, :Type, :Permission, :StorageId, :MountConfigure, :Tags, :ContainerPath

        def initialize(tiprojectid=nil, name=nil, type=nil, permission=nil, storageid=nil, mountconfigure=nil, tags=nil, containerpath=nil)
          @TiProjectId = tiprojectid
          @Name = name
          @Type = type
          @Permission = permission
          @StorageId = storageid
          @MountConfigure = mountconfigure
          @Tags = tags
          @ContainerPath = containerpath
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Name = params['Name']
          @Type = params['Type']
          @Permission = params['Permission']
          @StorageId = params['StorageId']
          unless params['MountConfigure'].nil?
            @MountConfigure = MountConfigureInfo.new
            @MountConfigure.deserialize(params['MountConfigure'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @ContainerPath = params['ContainerPath']
        end
      end

      # CreateDataSource返回参数结构体
      class CreateDataSourceResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>数据源ID</p>
        # @type Id: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateDataset请求参数结构体
      class CreateDatasetRequest < TencentCloud::Common::AbstractModel
        # @param DatasetName: <p>数据集名称，不超过60个字符，仅支持中英文、数字、下划线&quot;_&quot;、短横&quot;-&quot;，只能以中英文、数字开头</p>
        # @type DatasetName: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param DatasetType: <p>数据集类型</p><p>枚举值：</p><ul><li>TYPE_DATASET_IMAGE： 图片</li><li>TYPE_DATASET_LLM： 大模型</li><li>TYPE_DATASET_TABLE： 表格</li><li>TYPE_DATASET_OTHER： 其他</li></ul>
        # @type DatasetType: String
        # @param StorageDataPath: <p>数据源cos路径</p>
        # @type StorageDataPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param StorageLabelPath: <p>数据集标签cos存储路径</p>
        # @type StorageLabelPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param DatasetTags: <p>数据集标签</p>
        # @type DatasetTags: Array
        # @param AnnotationStatus: <p>数据集标注状态</p><p>枚举值：</p><ul><li>STATUS_NON_ANNOTATED： 未标注</li><li>STATUS_ANNOTATED： 已标注</li></ul>
        # @type AnnotationStatus: String
        # @param AnnotationType: <p>标注类型</p><p>枚举值：</p><ul><li>ANNOTATION_TYPE_CLASSIFICATION： 图片分类</li><li>ANNOTATION_TYPE_DETECTION： 目标检测</li><li>ANNOTATION_TYPE_SEGMENTATION： 图片分割</li><li>ANNOTATION_TYPE_TRACKING： 目标跟踪</li><li>ANNOTATION_TYPE_OCR： OCR</li></ul>
        # @type AnnotationType: String
        # @param AnnotationFormat: <p>标注格式</p><p>枚举值：</p><ul><li>ANNOTATION_FORMAT_TI： TI-ONE平台格式</li><li>ANNOTATION_FORMAT_PASCAL： Pascal Voc格式</li><li>ANNOTATION_FORMAT_COCO： COCO格式</li><li>ANNOTATION_FORMAT_FILE： 文件目录结构</li></ul>
        # @type AnnotationFormat: String
        # @param SchemaInfos: <p>表头信息</p>
        # @type SchemaInfos: Array
        # @param IsSchemaExisted: <p>数据是否存在表头</p>
        # @type IsSchemaExisted: Boolean
        # @param ContentType: <p>导入文件粒度</p><p>枚举值：</p><ul><li>TYPE_TEXT_LINE： 按行</li><li>TYPE_TEXT_FILE： 按文件</li></ul>
        # @type ContentType: String
        # @param DatasetScene: <p>数据集建模一级类别</p><p>枚举值：</p><ul><li>LLM： 大模型建模</li><li>CV： 传统CV建模</li><li>STRUCTURE： 大数据建模</li><li>OTHER： 其它</li></ul>
        # @type DatasetScene: String
        # @param SceneTags: <p>数据集标签。</p>
        # @type SceneTags: Array
        # @param CFSConfig: <p>数据集CFS配置。仅支持LLM场景</p>
        # @type CFSConfig: :class:`Tencentcloud::Tione.v20211111.models.CFSConfig`

        attr_accessor :DatasetName, :TiProjectId, :DatasetType, :StorageDataPath, :StorageLabelPath, :DatasetTags, :AnnotationStatus, :AnnotationType, :AnnotationFormat, :SchemaInfos, :IsSchemaExisted, :ContentType, :DatasetScene, :SceneTags, :CFSConfig

        def initialize(datasetname=nil, tiprojectid=nil, datasettype=nil, storagedatapath=nil, storagelabelpath=nil, datasettags=nil, annotationstatus=nil, annotationtype=nil, annotationformat=nil, schemainfos=nil, isschemaexisted=nil, contenttype=nil, datasetscene=nil, scenetags=nil, cfsconfig=nil)
          @DatasetName = datasetname
          @TiProjectId = tiprojectid
          @DatasetType = datasettype
          @StorageDataPath = storagedatapath
          @StorageLabelPath = storagelabelpath
          @DatasetTags = datasettags
          @AnnotationStatus = annotationstatus
          @AnnotationType = annotationtype
          @AnnotationFormat = annotationformat
          @SchemaInfos = schemainfos
          @IsSchemaExisted = isschemaexisted
          @ContentType = contenttype
          @DatasetScene = datasetscene
          @SceneTags = scenetags
          @CFSConfig = cfsconfig
        end

        def deserialize(params)
          @DatasetName = params['DatasetName']
          @TiProjectId = params['TiProjectId']
          @DatasetType = params['DatasetType']
          unless params['StorageDataPath'].nil?
            @StorageDataPath = CosPathInfo.new
            @StorageDataPath.deserialize(params['StorageDataPath'])
          end
          unless params['StorageLabelPath'].nil?
            @StorageLabelPath = CosPathInfo.new
            @StorageLabelPath.deserialize(params['StorageLabelPath'])
          end
          unless params['DatasetTags'].nil?
            @DatasetTags = []
            params['DatasetTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @DatasetTags << tag_tmp
            end
          end
          @AnnotationStatus = params['AnnotationStatus']
          @AnnotationType = params['AnnotationType']
          @AnnotationFormat = params['AnnotationFormat']
          unless params['SchemaInfos'].nil?
            @SchemaInfos = []
            params['SchemaInfos'].each do |i|
              schemainfo_tmp = SchemaInfo.new
              schemainfo_tmp.deserialize(i)
              @SchemaInfos << schemainfo_tmp
            end
          end
          @IsSchemaExisted = params['IsSchemaExisted']
          @ContentType = params['ContentType']
          @DatasetScene = params['DatasetScene']
          @SceneTags = params['SceneTags']
          unless params['CFSConfig'].nil?
            @CFSConfig = CFSConfig.new
            @CFSConfig.deserialize(params['CFSConfig'])
          end
        end
      end

      # CreateDataset返回参数结构体
      class CreateDatasetResponse < TencentCloud::Common::AbstractModel
        # @param DatasetId: <p>数据集ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatasetId, :RequestId

        def initialize(datasetid=nil, requestid=nil)
          @DatasetId = datasetid
          @RequestId = requestid
        end

        def deserialize(params)
          @DatasetId = params['DatasetId']
          @RequestId = params['RequestId']
        end
      end

      # CreateExport请求参数结构体
      class CreateExportRequest < TencentCloud::Common::AbstractModel
        # @param Service: 服务类型，TRAIN为任务式建模, NOTEBOOK为Notebook, INFER为在线服务, BATCH为批量预测枚举值：- TRAIN- NOTEBOOK- INFER- BATCH
        # @type Service: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ServiceId: 服务ID，和Service参数对应，不同Service的服务ID获取方式不同，具体如下：- Service类型为TRAIN：  调用[DescribeTrainingTask接口](/document/product/851/75089)查询训练任务详情，ServiceId为接口返回值中Response.TrainingTaskDetail.LatestInstanceId- Service类型为NOTEBOOK：  调用[DescribeNotebook接口](/document/product/851/95662)查询Notebook详情，ServiceId为接口返回值中Response.NotebookDetail.PodName- Service类型为INFER：  调用[DescribeModelServiceGroup接口](/document/product/851/82285)查询服务组详情，ServiceId为接口返回值中Response.ServiceGroup.Services.ServiceId- Service类型为BATCH：  调用[DescribeBatchTask接口](/document/product/851/80180)查询跑批任务详情，ServiceId为接口返回值中Response.BatchTaskDetail.LatestInstanceId
        # @type ServiceId: String
        # @param StartTime: 日志查询开始时间（RFC3339格式的时间字符串），默认值为当前时间的前一个小时
        # @type StartTime: String
        # @param EndTime: 日志查询结束时间（RFC3339格式的时间字符串），开始时间和结束时间必须同时填或同时不填，默认值为当前时间
        # @type EndTime: String
        # @param Format: 日志导出数据格式。json，csv，默认为csv
        # @type Format: String
        # @param PodName: Pod的名称，即需要查询服务对应的Pod，和Service参数对应，不同Service的PodName获取方式不同，具体如下：- Service类型为TRAIN：  调用[DescribeTrainingTaskPods接口](/document/product/851/75088)查询训练任务pod列表，PodName为接口返回值中Response.PodNames- Service类型为NOTEBOOK：  调用[DescribeNotebook接口](/document/product/851/95662)查询Notebook详情，PodName为接口返回值中Response.NotebookDetail.PodName- Service类型为INFER：  调用[DescribeModelService接口](/document/product/851/82287)查询单个服务详情，PodName为接口返回值中Response.Service.ServiceInfo.PodInfos- Service类型为BATCH：  调用[DescribeBatchTask接口](/document/product/851/80180)查询跑批任务详情，PodName为接口返回值中Response.BatchTaskDetail. PodList注：支持结尾通配符*
        # @type PodName: String
        # @param JobCategory: 描述任务的类型
        # @type JobCategory: String
        # @param InstanceType: 实例的类型
        # @type InstanceType: String
        # @param InstanceId: 查实例Id
        # @type InstanceId: String
        # @param Type: 日志类型： PLATFORM_INIT, PLATFORM_SANITY_CHECK, USER
        # @type Type: String

        attr_accessor :Service, :TiProjectId, :ServiceId, :StartTime, :EndTime, :Format, :PodName, :JobCategory, :InstanceType, :InstanceId, :Type

        def initialize(service=nil, tiprojectid=nil, serviceid=nil, starttime=nil, endtime=nil, format=nil, podname=nil, jobcategory=nil, instancetype=nil, instanceid=nil, type=nil)
          @Service = service
          @TiProjectId = tiprojectid
          @ServiceId = serviceid
          @StartTime = starttime
          @EndTime = endtime
          @Format = format
          @PodName = podname
          @JobCategory = jobcategory
          @InstanceType = instancetype
          @InstanceId = instanceid
          @Type = type
        end

        def deserialize(params)
          @Service = params['Service']
          @TiProjectId = params['TiProjectId']
          @ServiceId = params['ServiceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Format = params['Format']
          @PodName = params['PodName']
          @JobCategory = params['JobCategory']
          @InstanceType = params['InstanceType']
          @InstanceId = params['InstanceId']
          @Type = params['Type']
        end
      end

      # CreateExport返回参数结构体
      class CreateExportResponse < TencentCloud::Common::AbstractModel
        # @param ExportId: 日志下载任务的ID
        # @type ExportId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ExportId, :RequestId

        def initialize(exportid=nil, requestid=nil)
          @ExportId = exportid
          @RequestId = requestid
        end

        def deserialize(params)
          @ExportId = params['ExportId']
          @RequestId = params['RequestId']
        end
      end

      # CreateModelServiceAuthToken请求参数结构体
      class CreateModelServiceAuthTokenRequest < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: <p>服务组 id</p>
        # @type ServiceGroupId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Name: <p>token 名称</p>
        # @type Name: String
        # @param Description: <p>Description 描述</p>
        # @type Description: String

        attr_accessor :ServiceGroupId, :TiProjectId, :Name, :Description

        def initialize(servicegroupid=nil, tiprojectid=nil, name=nil, description=nil)
          @ServiceGroupId = servicegroupid
          @TiProjectId = tiprojectid
          @Name = name
          @Description = description
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @TiProjectId = params['TiProjectId']
          @Name = params['Name']
          @Description = params['Description']
        end
      end

      # CreateModelServiceAuthToken返回参数结构体
      class CreateModelServiceAuthTokenResponse < TencentCloud::Common::AbstractModel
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

      # CreateModelService请求参数结构体
      class CreateModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ServiceGroupId: <p>新增版本时需要填写</p>
        # @type ServiceGroupId: String
        # @param ServiceGroupName: <p>不超过60个字，仅支持英文、数字、下划线&quot;_&quot;、短横&quot;-&quot;，只能以英文、数字开头</p>
        # @type ServiceGroupName: String
        # @param ServiceDescription: <p>模型服务的描述</p>
        # @type ServiceDescription: String
        # @param ChargeType: <p>付费模式,有 PREPAID （包年包月）和 POSTPAID_BY_HOUR（按量付费）</p>
        # @type ChargeType: String
        # @param ResourceGroupId: <p>预付费模式下所属的资源组id，同服务组下唯一</p>
        # @type ResourceGroupId: String
        # @param ModelInfo: <p>模型信息，需要挂载模型时填写</p>
        # @type ModelInfo: :class:`Tencentcloud::Tione.v20211111.models.ModelInfo`
        # @param ImageInfo: <p>镜像信息，配置服务运行所需的镜像地址等信息</p>
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param Env: <p>环境变量，可选参数，用于配置容器中的环境变量</p>
        # @type Env: Array
        # @param Resources: <p>资源描述，指定包年包月模式下的cpu,mem,gpu等信息，后付费无需填写</p>
        # @type Resources: :class:`Tencentcloud::Tione.v20211111.models.ResourceInfo`
        # @param InstanceType: <p>使用DescribeBillingSpecs接口返回的规格列表中的值，或者参考实例列表:<br>TI.S.MEDIUM.POST    2C4G<br>TI.S.LARGE.POST    4C8G<br>TI.S.2XLARGE16.POST    8C16G<br>TI.S.2XLARGE32.POST    8C32G<br>TI.S.4XLARGE32.POST    16C32G<br>TI.S.4XLARGE64.POST    16C64G<br>TI.S.6XLARGE48.POST    24C48G<br>TI.S.6XLARGE96.POST    24C96G<br>TI.S.8XLARGE64.POST    32C64G<br>TI.S.8XLARGE128.POST 32C128G<br>TI.GN7.LARGE20.POST    4C20G T4<em>1/4<br>TI.GN7.2XLARGE40.POST    10C40G T4</em>1/2<br>TI.GN7.2XLARGE32.POST    8C32G T4<em>1<br>TI.GN7.5XLARGE80.POST    20C80G T4</em>1<br>TI.GN7.8XLARGE128.POST    32C128G T4<em>1<br>TI.GN7.10XLARGE160.POST    40C160G T4</em>2<br>TI.GN7.20XLARGE320.POST    80C320G T4*4</p>
        # @type InstanceType: String
        # @param ScaleMode: <p>扩缩容类型 支持：自动 - &quot;AUTO&quot;, 手动 - &quot;MANUAL&quot;,默认为MANUAL</p>
        # @type ScaleMode: String
        # @param Replicas: <p>实例数量, 不同计费模式和调节模式下对应关系如下<br>PREPAID 和 POSTPAID_BY_HOUR:<br>手动调节模式下对应 实例数量<br>自动调节模式下对应 基于时间的默认策略的实例数量<br>HYBRID_PAID:<br>后付费实例手动调节模式下对应 实例数量<br>后付费实例自动调节模式下对应 时间策略的默认策略的实例数量</p>
        # @type Replicas: Integer
        # @param HorizontalPodAutoscaler: <p>自动伸缩信息</p>
        # @type HorizontalPodAutoscaler: :class:`Tencentcloud::Tione.v20211111.models.HorizontalPodAutoscaler`
        # @param LogEnable: <p>是否开启日志投递，开启后需填写配置投递到指定cls</p>
        # @type LogEnable: Boolean
        # @param LogConfig: <p>日志配置，需要投递服务日志到指定cls时填写</p>
        # @type LogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param AuthorizationEnable: <p>是否开启接口鉴权，开启后自动生成token信息，访问需要token鉴权</p>
        # @type AuthorizationEnable: Boolean
        # @param Tags: <p>腾讯云标签</p>
        # @type Tags: Array
        # @param NewVersion: <p>是否新增版本</p>
        # @type NewVersion: Boolean
        # @param CronScaleJobs: <p>定时任务配置，使用定时策略时填写</p>
        # @type CronScaleJobs: Array
        # @param ScaleStrategy: <p>自动伸缩策略配置 HPA : 通过HPA进行弹性伸缩 CRON 通过定时任务进行伸缩</p>
        # @type ScaleStrategy: String
        # @param HybridBillingPrepaidReplicas: <p>计费模式[HYBRID_PAID]时生效, 用于标识混合计费模式下的预付费实例数</p>
        # @type HybridBillingPrepaidReplicas: Integer
        # @param CreateSource: <p>[AUTO_ML 自动学习，自动学习正式发布 AUTO_ML_FORMAL, DEFAULT 默认]</p>
        # @type CreateSource: String
        # @param ModelHotUpdateEnable: <p>是否开启模型的热更新。默认不开启</p>
        # @type ModelHotUpdateEnable: Boolean
        # @param ScheduledAction: <p>定时停止配置</p>
        # @type ScheduledAction: :class:`Tencentcloud::Tione.v20211111.models.ScheduledAction`
        # @param VolumeMount: <p>挂载配置，目前只支持CFS</p>
        # @type VolumeMount: :class:`Tencentcloud::Tione.v20211111.models.VolumeMount`
        # @param ServiceLimit: <p>服务限速限流相关配置</p>
        # @type ServiceLimit: :class:`Tencentcloud::Tione.v20211111.models.ServiceLimit`
        # @param CallbackUrl: <p>回调地址，用于回调创建服务状态信息，回调格式&amp;内容详情见：<a href="https://cloud.tencent.com/document/product/851/84292">TI-ONE 接口回调说明</a></p>
        # @type CallbackUrl: String
        # @param ModelTurboEnable: <p>是否开启模型的加速, 仅对StableDiffusion(动态加速)格式的模型有效。</p>
        # @type ModelTurboEnable: Boolean
        # @param ServiceCategory: <p>服务分类</p>
        # @type ServiceCategory: String
        # @param Command: <p>服务的启动命令，如遇特殊字符导致配置失败，可使用CommandBase64参数</p>
        # @type Command: String
        # @param ServiceEIP: <p>是否开启TIONE内网访问外部，此功能仅支持后付费机型与从TIONE平台购买的预付费机型；使用从CVM选择资源组时此配置不生效。</p>
        # @type ServiceEIP: :class:`Tencentcloud::Tione.v20211111.models.ServiceEIP`
        # @param CommandBase64: <p>服务的启动命令，以base64格式进行输入，与Command同时配置时，仅当前参数生效</p>
        # @type CommandBase64: String
        # @param ServicePort: <p>服务端口，仅在非内置镜像时生效，默认8501。不支持输入8501-8510,6006,9092</p>
        # @type ServicePort: Integer
        # @param DeployType: <p>服务的部署类型 [标准部署，分布式多机部署，] 默认STANDARD</p><p>枚举值：</p><ul><li>STANDARD： 标准部署</li><li>DIST： 多机分布式部署</li><li>ROLE_SET： 多角色部署</li></ul>
        # @type DeployType: String
        # @param InstancePerReplicas: <p>单副本下的实例数，仅在部署类型为DIST时生效，默认1</p>
        # @type InstancePerReplicas: Integer
        # @param TerminationGracePeriodSeconds: <p>服务的优雅退出时限。单位为秒，默认值为30，最小为1</p>
        # @type TerminationGracePeriodSeconds: Integer
        # @param PreStopCommand: <p>服务实例停止前执行的命令，执行完毕或执行时间超过优雅退出时限后实例结束</p>
        # @type PreStopCommand: Array
        # @param GrpcEnable: <p>是否启用 grpc 端口</p>
        # @type GrpcEnable: Boolean
        # @param HealthProbe: <p>健康探针</p>
        # @type HealthProbe: :class:`Tencentcloud::Tione.v20211111.models.HealthProbe`
        # @param RollingUpdate: <p>滚动更新策略</p>
        # @type RollingUpdate: :class:`Tencentcloud::Tione.v20211111.models.RollingUpdate`
        # @param Sidecar: <p>sidecar配置</p>
        # @type Sidecar: :class:`Tencentcloud::Tione.v20211111.models.SidecarSpec`
        # @param VolumeMounts: <p>数据盘批量挂载配置，当前仅支持CFS，仅针对“模型来源-腾讯云存储、模型来源-腾讯云容器镜像、模型来源-资源组、模型来源-数据源”。</p>
        # @type VolumeMounts: Array
        # @param SchedulingStrategy: <p>调度策略 [binpack] 优先占满整机，尽量避免碎卡（默认值）[spread] 优先分散在各个节点，确保服务高可用</p>
        # @type SchedulingStrategy: String
        # @param GatewayLogConfig: <p>网关日志投递相关配置</p>
        # @type GatewayLogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param GatewayConfig: <p>网关相关配置</p>
        # @type GatewayConfig: :class:`Tencentcloud::Tione.v20211111.models.GatewayConfig`
        # @param ResourceSupplyAttribute: <p>资源供应属性(潮汐/竞价等供应模式);空表示常规按量后付费</p>
        # @type ResourceSupplyAttribute: :class:`Tencentcloud::Tione.v20211111.models.ResourceSupplyAttribute`
        # @param InferTemplateId: <p>推理模板 ID</p>
        # @type InferTemplateId: String
        # @param Priority: <p>服务的优先级</p><p>取值范围：[0, 9]</p>
        # @type Priority: Integer

        attr_accessor :TiProjectId, :ServiceGroupId, :ServiceGroupName, :ServiceDescription, :ChargeType, :ResourceGroupId, :ModelInfo, :ImageInfo, :Env, :Resources, :InstanceType, :ScaleMode, :Replicas, :HorizontalPodAutoscaler, :LogEnable, :LogConfig, :AuthorizationEnable, :Tags, :NewVersion, :CronScaleJobs, :ScaleStrategy, :HybridBillingPrepaidReplicas, :CreateSource, :ModelHotUpdateEnable, :ScheduledAction, :VolumeMount, :ServiceLimit, :CallbackUrl, :ModelTurboEnable, :ServiceCategory, :Command, :ServiceEIP, :CommandBase64, :ServicePort, :DeployType, :InstancePerReplicas, :TerminationGracePeriodSeconds, :PreStopCommand, :GrpcEnable, :HealthProbe, :RollingUpdate, :Sidecar, :VolumeMounts, :SchedulingStrategy, :GatewayLogConfig, :GatewayConfig, :ResourceSupplyAttribute, :InferTemplateId, :Priority

        def initialize(tiprojectid=nil, servicegroupid=nil, servicegroupname=nil, servicedescription=nil, chargetype=nil, resourcegroupid=nil, modelinfo=nil, imageinfo=nil, env=nil, resources=nil, instancetype=nil, scalemode=nil, replicas=nil, horizontalpodautoscaler=nil, logenable=nil, logconfig=nil, authorizationenable=nil, tags=nil, newversion=nil, cronscalejobs=nil, scalestrategy=nil, hybridbillingprepaidreplicas=nil, createsource=nil, modelhotupdateenable=nil, scheduledaction=nil, volumemount=nil, servicelimit=nil, callbackurl=nil, modelturboenable=nil, servicecategory=nil, command=nil, serviceeip=nil, commandbase64=nil, serviceport=nil, deploytype=nil, instanceperreplicas=nil, terminationgraceperiodseconds=nil, prestopcommand=nil, grpcenable=nil, healthprobe=nil, rollingupdate=nil, sidecar=nil, volumemounts=nil, schedulingstrategy=nil, gatewaylogconfig=nil, gatewayconfig=nil, resourcesupplyattribute=nil, infertemplateid=nil, priority=nil)
          @TiProjectId = tiprojectid
          @ServiceGroupId = servicegroupid
          @ServiceGroupName = servicegroupname
          @ServiceDescription = servicedescription
          @ChargeType = chargetype
          @ResourceGroupId = resourcegroupid
          @ModelInfo = modelinfo
          @ImageInfo = imageinfo
          @Env = env
          @Resources = resources
          @InstanceType = instancetype
          @ScaleMode = scalemode
          @Replicas = replicas
          @HorizontalPodAutoscaler = horizontalpodautoscaler
          @LogEnable = logenable
          @LogConfig = logconfig
          @AuthorizationEnable = authorizationenable
          @Tags = tags
          @NewVersion = newversion
          @CronScaleJobs = cronscalejobs
          @ScaleStrategy = scalestrategy
          @HybridBillingPrepaidReplicas = hybridbillingprepaidreplicas
          @CreateSource = createsource
          @ModelHotUpdateEnable = modelhotupdateenable
          @ScheduledAction = scheduledaction
          @VolumeMount = volumemount
          @ServiceLimit = servicelimit
          @CallbackUrl = callbackurl
          @ModelTurboEnable = modelturboenable
          @ServiceCategory = servicecategory
          @Command = command
          @ServiceEIP = serviceeip
          @CommandBase64 = commandbase64
          @ServicePort = serviceport
          @DeployType = deploytype
          @InstancePerReplicas = instanceperreplicas
          @TerminationGracePeriodSeconds = terminationgraceperiodseconds
          @PreStopCommand = prestopcommand
          @GrpcEnable = grpcenable
          @HealthProbe = healthprobe
          @RollingUpdate = rollingupdate
          @Sidecar = sidecar
          @VolumeMounts = volumemounts
          @SchedulingStrategy = schedulingstrategy
          @GatewayLogConfig = gatewaylogconfig
          @GatewayConfig = gatewayconfig
          @ResourceSupplyAttribute = resourcesupplyattribute
          @InferTemplateId = infertemplateid
          @Priority = priority
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @ServiceGroupId = params['ServiceGroupId']
          @ServiceGroupName = params['ServiceGroupName']
          @ServiceDescription = params['ServiceDescription']
          @ChargeType = params['ChargeType']
          @ResourceGroupId = params['ResourceGroupId']
          unless params['ModelInfo'].nil?
            @ModelInfo = ModelInfo.new
            @ModelInfo.deserialize(params['ModelInfo'])
          end
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          unless params['Env'].nil?
            @Env = []
            params['Env'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @Env << envvar_tmp
            end
          end
          unless params['Resources'].nil?
            @Resources = ResourceInfo.new
            @Resources.deserialize(params['Resources'])
          end
          @InstanceType = params['InstanceType']
          @ScaleMode = params['ScaleMode']
          @Replicas = params['Replicas']
          unless params['HorizontalPodAutoscaler'].nil?
            @HorizontalPodAutoscaler = HorizontalPodAutoscaler.new
            @HorizontalPodAutoscaler.deserialize(params['HorizontalPodAutoscaler'])
          end
          @LogEnable = params['LogEnable']
          unless params['LogConfig'].nil?
            @LogConfig = LogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          @AuthorizationEnable = params['AuthorizationEnable']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @NewVersion = params['NewVersion']
          unless params['CronScaleJobs'].nil?
            @CronScaleJobs = []
            params['CronScaleJobs'].each do |i|
              cronscalejob_tmp = CronScaleJob.new
              cronscalejob_tmp.deserialize(i)
              @CronScaleJobs << cronscalejob_tmp
            end
          end
          @ScaleStrategy = params['ScaleStrategy']
          @HybridBillingPrepaidReplicas = params['HybridBillingPrepaidReplicas']
          @CreateSource = params['CreateSource']
          @ModelHotUpdateEnable = params['ModelHotUpdateEnable']
          unless params['ScheduledAction'].nil?
            @ScheduledAction = ScheduledAction.new
            @ScheduledAction.deserialize(params['ScheduledAction'])
          end
          unless params['VolumeMount'].nil?
            @VolumeMount = VolumeMount.new
            @VolumeMount.deserialize(params['VolumeMount'])
          end
          unless params['ServiceLimit'].nil?
            @ServiceLimit = ServiceLimit.new
            @ServiceLimit.deserialize(params['ServiceLimit'])
          end
          @CallbackUrl = params['CallbackUrl']
          @ModelTurboEnable = params['ModelTurboEnable']
          @ServiceCategory = params['ServiceCategory']
          @Command = params['Command']
          unless params['ServiceEIP'].nil?
            @ServiceEIP = ServiceEIP.new
            @ServiceEIP.deserialize(params['ServiceEIP'])
          end
          @CommandBase64 = params['CommandBase64']
          @ServicePort = params['ServicePort']
          @DeployType = params['DeployType']
          @InstancePerReplicas = params['InstancePerReplicas']
          @TerminationGracePeriodSeconds = params['TerminationGracePeriodSeconds']
          @PreStopCommand = params['PreStopCommand']
          @GrpcEnable = params['GrpcEnable']
          unless params['HealthProbe'].nil?
            @HealthProbe = HealthProbe.new
            @HealthProbe.deserialize(params['HealthProbe'])
          end
          unless params['RollingUpdate'].nil?
            @RollingUpdate = RollingUpdate.new
            @RollingUpdate.deserialize(params['RollingUpdate'])
          end
          unless params['Sidecar'].nil?
            @Sidecar = SidecarSpec.new
            @Sidecar.deserialize(params['Sidecar'])
          end
          unless params['VolumeMounts'].nil?
            @VolumeMounts = []
            params['VolumeMounts'].each do |i|
              volumemount_tmp = VolumeMount.new
              volumemount_tmp.deserialize(i)
              @VolumeMounts << volumemount_tmp
            end
          end
          @SchedulingStrategy = params['SchedulingStrategy']
          unless params['GatewayLogConfig'].nil?
            @GatewayLogConfig = LogConfig.new
            @GatewayLogConfig.deserialize(params['GatewayLogConfig'])
          end
          unless params['GatewayConfig'].nil?
            @GatewayConfig = GatewayConfig.new
            @GatewayConfig.deserialize(params['GatewayConfig'])
          end
          unless params['ResourceSupplyAttribute'].nil?
            @ResourceSupplyAttribute = ResourceSupplyAttribute.new
            @ResourceSupplyAttribute.deserialize(params['ResourceSupplyAttribute'])
          end
          @InferTemplateId = params['InferTemplateId']
          @Priority = params['Priority']
        end
      end

      # CreateModelService返回参数结构体
      class CreateModelServiceResponse < TencentCloud::Common::AbstractModel
        # @param Service: <p>生成的模型服务</p>
        # @type Service: :class:`Tencentcloud::Tione.v20211111.models.Service`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Service, :RequestId

        def initialize(service=nil, requestid=nil)
          @Service = service
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Service'].nil?
            @Service = Service.new
            @Service.deserialize(params['Service'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateMountLimit请求参数结构体
      class CreateMountLimitRequest < TencentCloud::Common::AbstractModel
        # @param Type: 数据源类型英文名
        # @type Type: String
        # @param StorageId: 存储实例ID
        # @type StorageId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param LimitMount: 限制开关是否开启，只有开启时才有限制，默认关闭
        # @type LimitMount: Boolean

        attr_accessor :Type, :StorageId, :TiProjectId, :LimitMount

        def initialize(type=nil, storageid=nil, tiprojectid=nil, limitmount=nil)
          @Type = type
          @StorageId = storageid
          @TiProjectId = tiprojectid
          @LimitMount = limitmount
        end

        def deserialize(params)
          @Type = params['Type']
          @StorageId = params['StorageId']
          @TiProjectId = params['TiProjectId']
          @LimitMount = params['LimitMount']
        end
      end

      # CreateMountLimit返回参数结构体
      class CreateMountLimitResponse < TencentCloud::Common::AbstractModel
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

      # CreateNotebookImage请求参数结构体
      class CreateNotebookImageRequest < TencentCloud::Common::AbstractModel
        # @param ImageInfo: <p>镜像信息</p>
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param NotebookId: <p>notebook id</p>
        # @type NotebookId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Kernels: <p>要保存的kernel数组</p>
        # @type Kernels: Array
        # @param RegisterToImageCenter: <p>是否保存到镜像中心</p>
        # @type RegisterToImageCenter: Boolean
        # @param IgnoreUnfreezableProcesses: <p>是否忽略无法被冻结的进程</p>
        # @type IgnoreUnfreezableProcesses: Boolean

        attr_accessor :ImageInfo, :NotebookId, :TiProjectId, :Kernels, :RegisterToImageCenter, :IgnoreUnfreezableProcesses

        def initialize(imageinfo=nil, notebookid=nil, tiprojectid=nil, kernels=nil, registertoimagecenter=nil, ignoreunfreezableprocesses=nil)
          @ImageInfo = imageinfo
          @NotebookId = notebookid
          @TiProjectId = tiprojectid
          @Kernels = kernels
          @RegisterToImageCenter = registertoimagecenter
          @IgnoreUnfreezableProcesses = ignoreunfreezableprocesses
        end

        def deserialize(params)
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          @NotebookId = params['NotebookId']
          @TiProjectId = params['TiProjectId']
          @Kernels = params['Kernels']
          @RegisterToImageCenter = params['RegisterToImageCenter']
          @IgnoreUnfreezableProcesses = params['IgnoreUnfreezableProcesses']
        end
      end

      # CreateNotebookImage返回参数结构体
      class CreateNotebookImageResponse < TencentCloud::Common::AbstractModel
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

      # CreateNotebook请求参数结构体
      class CreateNotebookRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>名称。不超过60个字符，仅支持中英文、数字、下划线&quot;_&quot;、短横&quot;-&quot;，只能以中英文、数字开头</p>
        # @type Name: String
        # @param ChargeType: <p>计算资源付费模式 ，可选值为：<br>PREPAID：预付费，即包年包月<br>POSTPAID_BY_HOUR：按小时后付费</p>
        # @type ChargeType: String
        # @param ResourceConf: <p>计算资源配置</p>
        # @type ResourceConf: :class:`Tencentcloud::Tione.v20211111.models.ResourceConf`
        # @param LogEnable: <p>是否上报日志</p>
        # @type LogEnable: Boolean
        # @param RootAccess: <p>是否ROOT权限</p>
        # @type RootAccess: Boolean
        # @param AutoStopping: <p>是否自动停止</p>
        # @type AutoStopping: Boolean
        # @param DirectInternetAccess: <p>是否访问公网</p>
        # @type DirectInternetAccess: Boolean
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ResourceGroupId: <p>资源组ID(for预付费)</p>
        # @type ResourceGroupId: String
        # @param VpcId: <p>Vpc-Id</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网Id</p>
        # @type SubnetId: String
        # @param VolumeSourceType: <p>存储的类型。取值包含：<br>FREE：预付费的免费存储<br>CLOUD_PREMIUM：高性能云硬盘<br>CLOUD_SSD：SSD云硬盘<br>CFS：CFS存储<br>CFS_TURBO：CFS Turbo存储<br>GooseFSx：GooseFSx存储</p>
        # @type VolumeSourceType: String
        # @param VolumeSizeInGB: <p>云硬盘存储卷大小，单位GB</p>
        # @type VolumeSizeInGB: Integer
        # @param VolumeSourceCFS: <p>CFS存储的配置</p>
        # @type VolumeSourceCFS: :class:`Tencentcloud::Tione.v20211111.models.CFSConfig`
        # @param LogConfig: <p>日志配置</p>
        # @type LogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param LifecycleScriptId: <p>生命周期脚本的ID</p>
        # @type LifecycleScriptId: String
        # @param DefaultCodeRepoId: <p>默认GIT存储库的ID</p>
        # @type DefaultCodeRepoId: String
        # @param AdditionalCodeRepoIds: <p>其他GIT存储库的ID，最多3个</p>
        # @type AdditionalCodeRepoIds: Array
        # @param AutomaticStopTime: <p>自动停止时间，单位小时</p>
        # @type AutomaticStopTime: Integer
        # @param Tags: <p>标签配置</p>
        # @type Tags: Array
        # @param DataConfigs: <p>数据存储挂载配置</p>
        # @type DataConfigs: Array
        # @param ImageInfo: <p>镜像信息</p>
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param ImageType: <p>镜像类型，包括SYSTEM、TCR、CCR</p>
        # @type ImageType: String
        # @param SSHConfig: <p>SSH配置信息</p>
        # @type SSHConfig: :class:`Tencentcloud::Tione.v20211111.models.SSHConfig`
        # @param VolumeSourceGooseFS: <p>GooseFS存储配置</p>
        # @type VolumeSourceGooseFS: :class:`Tencentcloud::Tione.v20211111.models.GooseFS`
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param ResourceSupplyAttribute: <p>资源供应属性</p>
        # @type ResourceSupplyAttribute: :class:`Tencentcloud::Tione.v20211111.models.ResourceSupplyAttribute`
        # @param Queues: <p>队列ID</p>
        # @type Queues: Array

        attr_accessor :Name, :ChargeType, :ResourceConf, :LogEnable, :RootAccess, :AutoStopping, :DirectInternetAccess, :TiProjectId, :ResourceGroupId, :VpcId, :SubnetId, :VolumeSourceType, :VolumeSizeInGB, :VolumeSourceCFS, :LogConfig, :LifecycleScriptId, :DefaultCodeRepoId, :AdditionalCodeRepoIds, :AutomaticStopTime, :Tags, :DataConfigs, :ImageInfo, :ImageType, :SSHConfig, :VolumeSourceGooseFS, :Description, :ResourceSupplyAttribute, :Queues

        def initialize(name=nil, chargetype=nil, resourceconf=nil, logenable=nil, rootaccess=nil, autostopping=nil, directinternetaccess=nil, tiprojectid=nil, resourcegroupid=nil, vpcid=nil, subnetid=nil, volumesourcetype=nil, volumesizeingb=nil, volumesourcecfs=nil, logconfig=nil, lifecyclescriptid=nil, defaultcoderepoid=nil, additionalcoderepoids=nil, automaticstoptime=nil, tags=nil, dataconfigs=nil, imageinfo=nil, imagetype=nil, sshconfig=nil, volumesourcegoosefs=nil, description=nil, resourcesupplyattribute=nil, queues=nil)
          @Name = name
          @ChargeType = chargetype
          @ResourceConf = resourceconf
          @LogEnable = logenable
          @RootAccess = rootaccess
          @AutoStopping = autostopping
          @DirectInternetAccess = directinternetaccess
          @TiProjectId = tiprojectid
          @ResourceGroupId = resourcegroupid
          @VpcId = vpcid
          @SubnetId = subnetid
          @VolumeSourceType = volumesourcetype
          @VolumeSizeInGB = volumesizeingb
          @VolumeSourceCFS = volumesourcecfs
          @LogConfig = logconfig
          @LifecycleScriptId = lifecyclescriptid
          @DefaultCodeRepoId = defaultcoderepoid
          @AdditionalCodeRepoIds = additionalcoderepoids
          @AutomaticStopTime = automaticstoptime
          @Tags = tags
          @DataConfigs = dataconfigs
          @ImageInfo = imageinfo
          @ImageType = imagetype
          @SSHConfig = sshconfig
          @VolumeSourceGooseFS = volumesourcegoosefs
          @Description = description
          @ResourceSupplyAttribute = resourcesupplyattribute
          @Queues = queues
        end

        def deserialize(params)
          @Name = params['Name']
          @ChargeType = params['ChargeType']
          unless params['ResourceConf'].nil?
            @ResourceConf = ResourceConf.new
            @ResourceConf.deserialize(params['ResourceConf'])
          end
          @LogEnable = params['LogEnable']
          @RootAccess = params['RootAccess']
          @AutoStopping = params['AutoStopping']
          @DirectInternetAccess = params['DirectInternetAccess']
          @TiProjectId = params['TiProjectId']
          @ResourceGroupId = params['ResourceGroupId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @VolumeSourceType = params['VolumeSourceType']
          @VolumeSizeInGB = params['VolumeSizeInGB']
          unless params['VolumeSourceCFS'].nil?
            @VolumeSourceCFS = CFSConfig.new
            @VolumeSourceCFS.deserialize(params['VolumeSourceCFS'])
          end
          unless params['LogConfig'].nil?
            @LogConfig = LogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          @LifecycleScriptId = params['LifecycleScriptId']
          @DefaultCodeRepoId = params['DefaultCodeRepoId']
          @AdditionalCodeRepoIds = params['AdditionalCodeRepoIds']
          @AutomaticStopTime = params['AutomaticStopTime']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['DataConfigs'].nil?
            @DataConfigs = []
            params['DataConfigs'].each do |i|
              dataconfig_tmp = DataConfig.new
              dataconfig_tmp.deserialize(i)
              @DataConfigs << dataconfig_tmp
            end
          end
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          @ImageType = params['ImageType']
          unless params['SSHConfig'].nil?
            @SSHConfig = SSHConfig.new
            @SSHConfig.deserialize(params['SSHConfig'])
          end
          unless params['VolumeSourceGooseFS'].nil?
            @VolumeSourceGooseFS = GooseFS.new
            @VolumeSourceGooseFS.deserialize(params['VolumeSourceGooseFS'])
          end
          @Description = params['Description']
          unless params['ResourceSupplyAttribute'].nil?
            @ResourceSupplyAttribute = ResourceSupplyAttribute.new
            @ResourceSupplyAttribute.deserialize(params['ResourceSupplyAttribute'])
          end
          @Queues = params['Queues']
        end
      end

      # CreateNotebook返回参数结构体
      class CreateNotebookResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>notebook标志</p>
        # @type Id: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreatePresignedNotebookUrl请求参数结构体
      class CreatePresignedNotebookUrlRequest < TencentCloud::Common::AbstractModel
        # @param Id: Notebook ID
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Id, :TiProjectId

        def initialize(id=nil, tiprojectid=nil)
          @Id = id
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
        end
      end

      # CreatePresignedNotebookUrl返回参数结构体
      class CreatePresignedNotebookUrlResponse < TencentCloud::Common::AbstractModel
        # @param AuthorizedUrl: 携带认证TOKEN的URL
        # @type AuthorizedUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AuthorizedUrl, :RequestId

        def initialize(authorizedurl=nil, requestid=nil)
          @AuthorizedUrl = authorizedurl
          @RequestId = requestid
        end

        def deserialize(params)
          @AuthorizedUrl = params['AuthorizedUrl']
          @RequestId = params['RequestId']
        end
      end

      # CreateRole请求参数结构体
      class CreateRoleRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param RoleName: <p>角色名称</p>
        # @type RoleName: String
        # @param Description: <p>角色备注</p>
        # @type Description: String

        attr_accessor :TiProjectId, :RoleName, :Description

        def initialize(tiprojectid=nil, rolename=nil, description=nil)
          @TiProjectId = tiprojectid
          @RoleName = rolename
          @Description = description
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @RoleName = params['RoleName']
          @Description = params['Description']
        end
      end

      # CreateRole返回参数结构体
      class CreateRoleResponse < TencentCloud::Common::AbstractModel
        # @param RoleId: <p>角色ID</p>
        # @type RoleId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RoleId, :RequestId

        def initialize(roleid=nil, requestid=nil)
          @RoleId = roleid
          @RequestId = requestid
        end

        def deserialize(params)
          @RoleId = params['RoleId']
          @RequestId = params['RequestId']
        end
      end

      # CreateTrainingModel请求参数结构体
      class CreateTrainingModelRequest < TencentCloud::Common::AbstractModel
        # @param ImportMethod: 导入方式
        # MODEL：导入新模型
        # VERSION：导入新版本
        # EXIST：导入现有版本
        # @type ImportMethod: String
        # @param ReasoningEnvironmentSource: 推理环境来源（SYSTEM/CUSTOM）
        # @type ReasoningEnvironmentSource: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param TrainingModelName: 模型名称，不超过60个字符，仅支持中英文、数字、下划线"_"、短横"-"，只能以中英文、数字开头
        # @type TrainingModelName: String
        # @param Tags: 标签配置
        # @type Tags: Array
        # @param TrainingJobName: 训练任务名称
        # @type TrainingJobName: String
        # @param TrainingModelCosPath: 模型来源cos目录，以/结尾
        # @type TrainingModelCosPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param AlgorithmFramework: 算法框架 （PYTORCH/TENSORFLOW/DETECTRON2/PMML/MMDETECTION/ONNX)
        # @type AlgorithmFramework: String
        # @param ReasoningEnvironment: 推理环境
        # @type ReasoningEnvironment: String
        # @param TrainingModelIndex: 训练指标，最多支持1000字符
        # @type TrainingModelIndex: String
        # @param TrainingModelVersion: 模型版本
        # @type TrainingModelVersion: String
        # @param ReasoningImageInfo: 自定义推理环境
        # @type ReasoningImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param ModelMoveMode: 模型移动方式（CUT/COPY）
        # @type ModelMoveMode: String
        # @param TrainingJobId: 训练任务ID
        # @type TrainingJobId: String
        # @param TrainingModelId: 模型ID（导入新模型不需要，导入新版本需要）
        # @type TrainingModelId: String
        # @param ModelOutputPath: 模型存储cos目录
        # @type ModelOutputPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param TrainingModelSource: 模型来源 （JOB/COS）
        # @type TrainingModelSource: String
        # @param TrainingPreference: 模型偏好
        # @type TrainingPreference: String
        # @param AutoMLTaskId: 自动学习任务ID（已废弃）
        # @type AutoMLTaskId: String
        # @param TrainingJobVersion: 任务版本
        # @type TrainingJobVersion: String
        # @param ModelVersionType: 模型版本类型；
        # 枚举值：NORMAL(通用)  ACCELERATE(加速)
        # 注意:  默认为NORMAL
        # @type ModelVersionType: String
        # @param ModelFormat: 模型格式 （PYTORCH/TORCH_SCRIPT/DETECTRON2/SAVED_MODEL/FROZEN_GRAPH/PMML/MMDETECTION/ONNX/HUGGING_FACE_BERT/HUGGING_FACE_STABLE_DIFFUSION/HUGGING_FACE_STABLE_DIFFUSION_LORA/WEB_UI_STABLE_DIFFUSION）
        # @type ModelFormat: String
        # @param ReasoningEnvironmentId: 推理镜像ID
        # @type ReasoningEnvironmentId: String
        # @param AutoClean: 模型自动清理开关(true/false)，当前版本仅支持SAVED_MODEL格式模型
        # @type AutoClean: String
        # @param MaxReservedModels: 模型数量保留上限(默认值为24个，上限为24，下限为1，步长为1)
        # @type MaxReservedModels: Integer
        # @param ModelCleanPeriod: 模型清理周期(默认值为1分钟，上限为1440，下限为1分钟，步长为1)
        # @type ModelCleanPeriod: Integer
        # @param IsQAT: 是否QAT模型
        # @type IsQAT: Boolean

        attr_accessor :ImportMethod, :ReasoningEnvironmentSource, :TiProjectId, :TrainingModelName, :Tags, :TrainingJobName, :TrainingModelCosPath, :AlgorithmFramework, :ReasoningEnvironment, :TrainingModelIndex, :TrainingModelVersion, :ReasoningImageInfo, :ModelMoveMode, :TrainingJobId, :TrainingModelId, :ModelOutputPath, :TrainingModelSource, :TrainingPreference, :AutoMLTaskId, :TrainingJobVersion, :ModelVersionType, :ModelFormat, :ReasoningEnvironmentId, :AutoClean, :MaxReservedModels, :ModelCleanPeriod, :IsQAT

        def initialize(importmethod=nil, reasoningenvironmentsource=nil, tiprojectid=nil, trainingmodelname=nil, tags=nil, trainingjobname=nil, trainingmodelcospath=nil, algorithmframework=nil, reasoningenvironment=nil, trainingmodelindex=nil, trainingmodelversion=nil, reasoningimageinfo=nil, modelmovemode=nil, trainingjobid=nil, trainingmodelid=nil, modeloutputpath=nil, trainingmodelsource=nil, trainingpreference=nil, automltaskid=nil, trainingjobversion=nil, modelversiontype=nil, modelformat=nil, reasoningenvironmentid=nil, autoclean=nil, maxreservedmodels=nil, modelcleanperiod=nil, isqat=nil)
          @ImportMethod = importmethod
          @ReasoningEnvironmentSource = reasoningenvironmentsource
          @TiProjectId = tiprojectid
          @TrainingModelName = trainingmodelname
          @Tags = tags
          @TrainingJobName = trainingjobname
          @TrainingModelCosPath = trainingmodelcospath
          @AlgorithmFramework = algorithmframework
          @ReasoningEnvironment = reasoningenvironment
          @TrainingModelIndex = trainingmodelindex
          @TrainingModelVersion = trainingmodelversion
          @ReasoningImageInfo = reasoningimageinfo
          @ModelMoveMode = modelmovemode
          @TrainingJobId = trainingjobid
          @TrainingModelId = trainingmodelid
          @ModelOutputPath = modeloutputpath
          @TrainingModelSource = trainingmodelsource
          @TrainingPreference = trainingpreference
          @AutoMLTaskId = automltaskid
          @TrainingJobVersion = trainingjobversion
          @ModelVersionType = modelversiontype
          @ModelFormat = modelformat
          @ReasoningEnvironmentId = reasoningenvironmentid
          @AutoClean = autoclean
          @MaxReservedModels = maxreservedmodels
          @ModelCleanPeriod = modelcleanperiod
          @IsQAT = isqat
        end

        def deserialize(params)
          @ImportMethod = params['ImportMethod']
          @ReasoningEnvironmentSource = params['ReasoningEnvironmentSource']
          @TiProjectId = params['TiProjectId']
          @TrainingModelName = params['TrainingModelName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @TrainingJobName = params['TrainingJobName']
          unless params['TrainingModelCosPath'].nil?
            @TrainingModelCosPath = CosPathInfo.new
            @TrainingModelCosPath.deserialize(params['TrainingModelCosPath'])
          end
          @AlgorithmFramework = params['AlgorithmFramework']
          @ReasoningEnvironment = params['ReasoningEnvironment']
          @TrainingModelIndex = params['TrainingModelIndex']
          @TrainingModelVersion = params['TrainingModelVersion']
          unless params['ReasoningImageInfo'].nil?
            @ReasoningImageInfo = ImageInfo.new
            @ReasoningImageInfo.deserialize(params['ReasoningImageInfo'])
          end
          @ModelMoveMode = params['ModelMoveMode']
          @TrainingJobId = params['TrainingJobId']
          @TrainingModelId = params['TrainingModelId']
          unless params['ModelOutputPath'].nil?
            @ModelOutputPath = CosPathInfo.new
            @ModelOutputPath.deserialize(params['ModelOutputPath'])
          end
          @TrainingModelSource = params['TrainingModelSource']
          @TrainingPreference = params['TrainingPreference']
          @AutoMLTaskId = params['AutoMLTaskId']
          @TrainingJobVersion = params['TrainingJobVersion']
          @ModelVersionType = params['ModelVersionType']
          @ModelFormat = params['ModelFormat']
          @ReasoningEnvironmentId = params['ReasoningEnvironmentId']
          @AutoClean = params['AutoClean']
          @MaxReservedModels = params['MaxReservedModels']
          @ModelCleanPeriod = params['ModelCleanPeriod']
          @IsQAT = params['IsQAT']
        end
      end

      # CreateTrainingModel返回参数结构体
      class CreateTrainingModelResponse < TencentCloud::Common::AbstractModel
        # @param Id: 模型ID，TrainingModel ID
        # @type Id: String
        # @param TrainingModelVersionId: 模型版本ID
        # @type TrainingModelVersionId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :TrainingModelVersionId, :RequestId

        def initialize(id=nil, trainingmodelversionid=nil, requestid=nil)
          @Id = id
          @TrainingModelVersionId = trainingmodelversionid
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @TrainingModelVersionId = params['TrainingModelVersionId']
          @RequestId = params['RequestId']
        end
      end

      # CreateTrainingTask请求参数结构体
      class CreateTrainingTaskRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>训练任务名称，不超过256个字符，仅支持中英文、数字、下划线&quot;_&quot;、短横&quot;-&quot;，只能以中英文、数字开头</p>
        # @type Name: String
        # @param ChargeType: <p>计费模式，eg：PREPAID 包年包月（资源组）;<br>POSTPAID_BY_HOUR 按量计费</p>
        # @type ChargeType: String
        # @param ResourceConfigInfos: <p>资源配置，需填写对应算力规格ID和节点数量，算力规格ID查询接口为DescribeBillingSpecsPrice，eg：[{&quot;Role&quot;:&quot;WORKER&quot;, &quot;InstanceType&quot;: &quot;TI.S.MEDIUM.POST&quot;, &quot;InstanceNum&quot;: 1}]</p>
        # @type ResourceConfigInfos: Array
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param FrameworkName: <p>训练框架名称，通过DescribeTrainingFrameworks接口查询，eg：SPARK、PYSPARK、TENSORFLOW、PYTORCH</p>
        # @type FrameworkName: String
        # @param FrameworkVersion: <p>训练框架版本，通过DescribeTrainingFrameworks接口查询，eg：1.15、1.9</p>
        # @type FrameworkVersion: String
        # @param FrameworkEnvironment: <p>训练框架环境，通过DescribeTrainingFrameworks接口查询，eg：tf1.15-py3.7-cpu、torch1.9-py3.8-cuda11.1-gpu</p>
        # @type FrameworkEnvironment: String
        # @param ResourceGroupId: <p>预付费专用资源组ID，通过DescribeBillingResourceGroups接口查询</p>
        # @type ResourceGroupId: String
        # @param Tags: <p>标签配置</p>
        # @type Tags: Array
        # @param ImageInfo: <p>自定义镜像信息</p>
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param CodePackagePath: <p>COS代码包路径</p>
        # @type CodePackagePath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param StartCmdInfo: <p>任务的启动命令，按任务训练模式输入，如遇特殊字符导致配置失败，可使用EncodedStartCmdInfo参数</p>
        # @type StartCmdInfo: :class:`Tencentcloud::Tione.v20211111.models.StartCmdInfo`
        # @param TrainingMode: <p>训练模式，通过DescribeTrainingFrameworks接口查询，eg：PS_WORKER、DDP、MPI、HOROVOD</p>
        # @type TrainingMode: String
        # @param DataConfigs: <p>数据配置，数量不超过10个</p>
        # @type DataConfigs: Array
        # @param VpcId: <p>VPC Id</p>
        # @type VpcId: String
        # @param SubnetId: <p>子网Id</p>
        # @type SubnetId: String
        # @param Output: <p>COS训练输出路径</p>
        # @type Output: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param LogConfig: <p>CLS日志配置</p>
        # @type LogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param TuningParameters: <p>调优参数，不超过2048个字符</p>
        # @type TuningParameters: String
        # @param LogEnable: <p>是否上报日志</p>
        # @type LogEnable: Boolean
        # @param Remark: <p>备注，不超过1024个字符</p>
        # @type Remark: String
        # @param DataSource: <p>数据来源，eg：DATASET、COS、CFS、CFSTurbo、HDFS、GooseFSx</p>
        # @type DataSource: String
        # @param CallbackUrl: <p>回调地址，用于创建/启动/停止训练任务的异步回调。回调格式&amp;内容详见：<a href="https://cloud.tencent.com/document/product/851/84292">[TI-ONE接口回调说明]</a></p>
        # @type CallbackUrl: String
        # @param EncodedStartCmdInfo: <p>编码后的任务启动命令，与StartCmdInfo同时配置时，仅当前参数生效</p>
        # @type EncodedStartCmdInfo: :class:`Tencentcloud::Tione.v20211111.models.EncodedStartCmdInfo`
        # @param CodeRepos: <p>代码仓库配置</p>
        # @type CodeRepos: Array
        # @param ExposeNetworkConfig: <p>网络暴露配置</p>
        # @type ExposeNetworkConfig: :class:`Tencentcloud::Tione.v20211111.models.ExposeNetworkConfig`
        # @param Envs: <p>环境变量</p>
        # @type Envs: Array
        # @param TrainToolConfig: <p>训练诊断工具配置</p>
        # @type TrainToolConfig: :class:`Tencentcloud::Tione.v20211111.models.TrainToolConfig`
        # @param ResourceSupplyAttribute: <p>资源供应属性</p>
        # @type ResourceSupplyAttribute: :class:`Tencentcloud::Tione.v20211111.models.ResourceSupplyAttribute`
        # @param Queues: <p>队列ID</p>
        # @type Queues: Array

        attr_accessor :Name, :ChargeType, :ResourceConfigInfos, :TiProjectId, :FrameworkName, :FrameworkVersion, :FrameworkEnvironment, :ResourceGroupId, :Tags, :ImageInfo, :CodePackagePath, :StartCmdInfo, :TrainingMode, :DataConfigs, :VpcId, :SubnetId, :Output, :LogConfig, :TuningParameters, :LogEnable, :Remark, :DataSource, :CallbackUrl, :EncodedStartCmdInfo, :CodeRepos, :ExposeNetworkConfig, :Envs, :TrainToolConfig, :ResourceSupplyAttribute, :Queues

        def initialize(name=nil, chargetype=nil, resourceconfiginfos=nil, tiprojectid=nil, frameworkname=nil, frameworkversion=nil, frameworkenvironment=nil, resourcegroupid=nil, tags=nil, imageinfo=nil, codepackagepath=nil, startcmdinfo=nil, trainingmode=nil, dataconfigs=nil, vpcid=nil, subnetid=nil, output=nil, logconfig=nil, tuningparameters=nil, logenable=nil, remark=nil, datasource=nil, callbackurl=nil, encodedstartcmdinfo=nil, coderepos=nil, exposenetworkconfig=nil, envs=nil, traintoolconfig=nil, resourcesupplyattribute=nil, queues=nil)
          @Name = name
          @ChargeType = chargetype
          @ResourceConfigInfos = resourceconfiginfos
          @TiProjectId = tiprojectid
          @FrameworkName = frameworkname
          @FrameworkVersion = frameworkversion
          @FrameworkEnvironment = frameworkenvironment
          @ResourceGroupId = resourcegroupid
          @Tags = tags
          @ImageInfo = imageinfo
          @CodePackagePath = codepackagepath
          @StartCmdInfo = startcmdinfo
          @TrainingMode = trainingmode
          @DataConfigs = dataconfigs
          @VpcId = vpcid
          @SubnetId = subnetid
          @Output = output
          @LogConfig = logconfig
          @TuningParameters = tuningparameters
          @LogEnable = logenable
          @Remark = remark
          @DataSource = datasource
          @CallbackUrl = callbackurl
          @EncodedStartCmdInfo = encodedstartcmdinfo
          @CodeRepos = coderepos
          @ExposeNetworkConfig = exposenetworkconfig
          @Envs = envs
          @TrainToolConfig = traintoolconfig
          @ResourceSupplyAttribute = resourcesupplyattribute
          @Queues = queues
        end

        def deserialize(params)
          @Name = params['Name']
          @ChargeType = params['ChargeType']
          unless params['ResourceConfigInfos'].nil?
            @ResourceConfigInfos = []
            params['ResourceConfigInfos'].each do |i|
              resourceconfiginfo_tmp = ResourceConfigInfo.new
              resourceconfiginfo_tmp.deserialize(i)
              @ResourceConfigInfos << resourceconfiginfo_tmp
            end
          end
          @TiProjectId = params['TiProjectId']
          @FrameworkName = params['FrameworkName']
          @FrameworkVersion = params['FrameworkVersion']
          @FrameworkEnvironment = params['FrameworkEnvironment']
          @ResourceGroupId = params['ResourceGroupId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          unless params['CodePackagePath'].nil?
            @CodePackagePath = CosPathInfo.new
            @CodePackagePath.deserialize(params['CodePackagePath'])
          end
          unless params['StartCmdInfo'].nil?
            @StartCmdInfo = StartCmdInfo.new
            @StartCmdInfo.deserialize(params['StartCmdInfo'])
          end
          @TrainingMode = params['TrainingMode']
          unless params['DataConfigs'].nil?
            @DataConfigs = []
            params['DataConfigs'].each do |i|
              dataconfig_tmp = DataConfig.new
              dataconfig_tmp.deserialize(i)
              @DataConfigs << dataconfig_tmp
            end
          end
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          unless params['Output'].nil?
            @Output = CosPathInfo.new
            @Output.deserialize(params['Output'])
          end
          unless params['LogConfig'].nil?
            @LogConfig = LogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          @TuningParameters = params['TuningParameters']
          @LogEnable = params['LogEnable']
          @Remark = params['Remark']
          @DataSource = params['DataSource']
          @CallbackUrl = params['CallbackUrl']
          unless params['EncodedStartCmdInfo'].nil?
            @EncodedStartCmdInfo = EncodedStartCmdInfo.new
            @EncodedStartCmdInfo.deserialize(params['EncodedStartCmdInfo'])
          end
          unless params['CodeRepos'].nil?
            @CodeRepos = []
            params['CodeRepos'].each do |i|
              coderepoconfig_tmp = CodeRepoConfig.new
              coderepoconfig_tmp.deserialize(i)
              @CodeRepos << coderepoconfig_tmp
            end
          end
          unless params['ExposeNetworkConfig'].nil?
            @ExposeNetworkConfig = ExposeNetworkConfig.new
            @ExposeNetworkConfig.deserialize(params['ExposeNetworkConfig'])
          end
          unless params['Envs'].nil?
            @Envs = []
            params['Envs'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @Envs << envvar_tmp
            end
          end
          unless params['TrainToolConfig'].nil?
            @TrainToolConfig = TrainToolConfig.new
            @TrainToolConfig.deserialize(params['TrainToolConfig'])
          end
          unless params['ResourceSupplyAttribute'].nil?
            @ResourceSupplyAttribute = ResourceSupplyAttribute.new
            @ResourceSupplyAttribute.deserialize(params['ResourceSupplyAttribute'])
          end
          @Queues = params['Queues']
        end
      end

      # CreateTrainingTask返回参数结构体
      class CreateTrainingTaskResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>训练任务ID</p>
        # @type Id: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # 定时扩缩任务
      class CronScaleJob < TencentCloud::Common::AbstractModel
        # @param Schedule: Cron表达式，标识任务的执行时间，精确到分钟级
        # @type Schedule: String
        # @param Name: 定时任务名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param TargetReplicas: 目标实例数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetReplicas: Integer
        # @param MinReplicas: 目标min
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MinReplicas: Integer
        # @param MaxReplicas: 目标max
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxReplicas: Integer
        # @param ExcludeDates: 例外时间，Cron表达式，在对应时间内不执行任务。最多支持3条。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExcludeDates: Array

        attr_accessor :Schedule, :Name, :TargetReplicas, :MinReplicas, :MaxReplicas, :ExcludeDates

        def initialize(schedule=nil, name=nil, targetreplicas=nil, minreplicas=nil, maxreplicas=nil, excludedates=nil)
          @Schedule = schedule
          @Name = name
          @TargetReplicas = targetreplicas
          @MinReplicas = minreplicas
          @MaxReplicas = maxreplicas
          @ExcludeDates = excludedates
        end

        def deserialize(params)
          @Schedule = params['Schedule']
          @Name = params['Name']
          @TargetReplicas = params['TargetReplicas']
          @MinReplicas = params['MinReplicas']
          @MaxReplicas = params['MaxReplicas']
          @ExcludeDates = params['ExcludeDates']
        end
      end

      # 跨租户弹性网卡下Pod调用信息
      class CrossTenantENIInfo < TencentCloud::Common::AbstractModel
        # @param PrimaryIP: Pod IP
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrimaryIP: String
        # @param Port: Pod Port
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Port: String

        attr_accessor :PrimaryIP, :Port

        def initialize(primaryip=nil, port=nil)
          @PrimaryIP = primaryip
          @Port = port
        end

        def deserialize(params)
          @PrimaryIP = params['PrimaryIP']
          @Port = params['Port']
        end
      end

      # 数据配置
      class DataConfig < TencentCloud::Common::AbstractModel
        # @param MappingPath: <p>映射路径</p>
        # @type MappingPath: String
        # @param DataSourceUsage: <p>存储用途，用于标识该数据配置中数据的使用场景。</p><p>枚举值：</p><ul><li>BUILTIN_CODE： 内置代码</li><li>BUILTIN_DATA： 内置数据</li><li>BUILTIN_MODEL： 内置模型</li><li>USER_DATA： 用户数据</li><li>USER_CODE： 用户代码</li><li>USER_MODEL： 用户模型</li><li>OUTPUT： 训练输出</li><li>DEFAULT： 其他</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataSourceUsage: String
        # @param DataSourceType: <p>存储类型，各取值对应的数据结构见下方枚举值说明。</p><p>枚举值：</p><ul><li>DATASET： 数据集，填 DataSetSource</li><li>COS： COS 对象存储，填 COSSource；仅 Train 支持</li><li>COSFS： COS 挂载（COSFS），填 COSSource</li><li>CFS： CFS 文件存储，填 CFSSource</li><li>CFSTurbo： CFSTurbo 文件存储，填 CFSSource；兼容历史字段 CFSTurboSource；仅 Train 支持</li><li>GooseFS： GooseFS 实例，填 GooseFSSource</li><li>GooseFSx： GooseFSx 实例，填 GooseFSSource</li><li>HDFS： HDFS 存储，填 HDFSSource；仅 Train 支持</li><li>LOCAL_DISK： 本地磁盘，填 LocalDiskSource</li><li>HOST_PATH： 宿主机路径，填 HostPathSource</li><li>PUBLIC_DATA_SOURCE： 公有云数据源，填 PublicDataSource</li><li>CLOUD_PREMIUM： 高性能云硬盘（CBS），填 CBSSource，需指定 VolumeSizeInGB；仅 Notebook 支持</li><li>CLOUD_SSD： SSD 云硬盘（CBS），填 CBSSource，需指定 VolumeSizeInGB；仅 Notebook 支持</li><li>FREE： 免费云硬盘（CBS），填 CBSSource；仅 Notebook 支持</li><li>CFS_TURBO： CFSTurbo 文件存储，填 CFSSource；仅 Notebook 支持</li><li>BUILTIN_DATASET： 平台内置数据集，填 DataSetSource</li><li>PRELOAD_FILE： 预加载文件，填 PreloadFileSource</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataSourceType: String
        # @param DataSetSource: <p>来自数据集的数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataSetSource: :class:`Tencentcloud::Tione.v20211111.models.DataSetConfig`
        # @param COSSource: <p>来自cos的数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type COSSource: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param CFSSource: <p>来自CFS的数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CFSSource: :class:`Tencentcloud::Tione.v20211111.models.CFSConfig`
        # @param HDFSSource: <p>来自HDFS的数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HDFSSource: :class:`Tencentcloud::Tione.v20211111.models.HDFSConfig`
        # @param GooseFSSource: <p>配置GooseFS的数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GooseFSSource: :class:`Tencentcloud::Tione.v20211111.models.GooseFS`
        # @param CFSTurboSource: <p>配置TurboFS的数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CFSTurboSource: :class:`Tencentcloud::Tione.v20211111.models.CFSTurbo`
        # @param LocalDiskSource: <p>来自本地磁盘的信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LocalDiskSource: :class:`Tencentcloud::Tione.v20211111.models.LocalDisk`
        # @param CBSSource: <p>CBS配置信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CBSSource: :class:`Tencentcloud::Tione.v20211111.models.CBSConfig`
        # @param HostPathSource: <p>主机路径信息</p>
        # @type HostPathSource: :class:`Tencentcloud::Tione.v20211111.models.HostPath`
        # @param PublicDataSource: <p>公有云数据源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicDataSource: :class:`Tencentcloud::Tione.v20211111.models.PublicDataSourceFS`
        # @param ReadOnly: <p>是否是只读存储</p>
        # @type ReadOnly: Boolean

        attr_accessor :MappingPath, :DataSourceUsage, :DataSourceType, :DataSetSource, :COSSource, :CFSSource, :HDFSSource, :GooseFSSource, :CFSTurboSource, :LocalDiskSource, :CBSSource, :HostPathSource, :PublicDataSource, :ReadOnly

        def initialize(mappingpath=nil, datasourceusage=nil, datasourcetype=nil, datasetsource=nil, cossource=nil, cfssource=nil, hdfssource=nil, goosefssource=nil, cfsturbosource=nil, localdisksource=nil, cbssource=nil, hostpathsource=nil, publicdatasource=nil, readonly=nil)
          @MappingPath = mappingpath
          @DataSourceUsage = datasourceusage
          @DataSourceType = datasourcetype
          @DataSetSource = datasetsource
          @COSSource = cossource
          @CFSSource = cfssource
          @HDFSSource = hdfssource
          @GooseFSSource = goosefssource
          @CFSTurboSource = cfsturbosource
          @LocalDiskSource = localdisksource
          @CBSSource = cbssource
          @HostPathSource = hostpathsource
          @PublicDataSource = publicdatasource
          @ReadOnly = readonly
        end

        def deserialize(params)
          @MappingPath = params['MappingPath']
          @DataSourceUsage = params['DataSourceUsage']
          @DataSourceType = params['DataSourceType']
          unless params['DataSetSource'].nil?
            @DataSetSource = DataSetConfig.new
            @DataSetSource.deserialize(params['DataSetSource'])
          end
          unless params['COSSource'].nil?
            @COSSource = CosPathInfo.new
            @COSSource.deserialize(params['COSSource'])
          end
          unless params['CFSSource'].nil?
            @CFSSource = CFSConfig.new
            @CFSSource.deserialize(params['CFSSource'])
          end
          unless params['HDFSSource'].nil?
            @HDFSSource = HDFSConfig.new
            @HDFSSource.deserialize(params['HDFSSource'])
          end
          unless params['GooseFSSource'].nil?
            @GooseFSSource = GooseFS.new
            @GooseFSSource.deserialize(params['GooseFSSource'])
          end
          unless params['CFSTurboSource'].nil?
            @CFSTurboSource = CFSTurbo.new
            @CFSTurboSource.deserialize(params['CFSTurboSource'])
          end
          unless params['LocalDiskSource'].nil?
            @LocalDiskSource = LocalDisk.new
            @LocalDiskSource.deserialize(params['LocalDiskSource'])
          end
          unless params['CBSSource'].nil?
            @CBSSource = CBSConfig.new
            @CBSSource.deserialize(params['CBSSource'])
          end
          unless params['HostPathSource'].nil?
            @HostPathSource = HostPath.new
            @HostPathSource.deserialize(params['HostPathSource'])
          end
          unless params['PublicDataSource'].nil?
            @PublicDataSource = PublicDataSourceFS.new
            @PublicDataSource.deserialize(params['PublicDataSource'])
          end
          @ReadOnly = params['ReadOnly']
        end
      end

      # 数据点
      class DataPoint < TencentCloud::Common::AbstractModel
        # @param Name: 指标名字
        # @type Name: String
        # @param Value: 值
        # @type Value: Float

        attr_accessor :Name, :Value

        def initialize(name=nil, value=nil)
          @Name = name
          @Value = value
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
        end
      end

      # 数据集结构体
      class DataSetConfig < TencentCloud::Common::AbstractModel
        # @param Id: 数据集ID
        # @type Id: String

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # 数据源简要信息
      class DataSourceBrief < TencentCloud::Common::AbstractModel
        # @param StorageId: <p>存储实例ID</p>
        # @type StorageId: String
        # @param StorageName: <p>存储实例名称</p>
        # @type StorageName: String
        # @param WorkDir: <p>存储目录</p>
        # @type WorkDir: String
        # @param Permission: <p>数据源读写权限，RW/RO</p>
        # @type Permission: String

        attr_accessor :StorageId, :StorageName, :WorkDir, :Permission

        def initialize(storageid=nil, storagename=nil, workdir=nil, permission=nil)
          @StorageId = storageid
          @StorageName = storagename
          @WorkDir = workdir
          @Permission = permission
        end

        def deserialize(params)
          @StorageId = params['StorageId']
          @StorageName = params['StorageName']
          @WorkDir = params['WorkDir']
          @Permission = params['Permission']
        end
      end

      # 数据源信息
      class DataSourceInfo < TencentCloud::Common::AbstractModel
        # @param Id: <p>数据源ID</p>
        # @type Id: String
        # @param Name: <p>数据源名称</p>
        # @type Name: String
        # @param Creator: <p>创建者uin</p>
        # @type Creator: String
        # @param CreatorName: <p>创建者名称</p>
        # @type CreatorName: String
        # @param Type: <p>数据源类型英文名</p>
        # @type Type: String
        # @param Permission: <p>数据源权限，取值有RW RO</p>
        # @type Permission: String
        # @param StorageId: <p>数据源所属存储实例ID</p>
        # @type StorageId: String
        # @param StorageName: <p>数据源所属存储实例名称</p>
        # @type StorageName: String
        # @param MountConfigure: <p>数据源挂载配置</p>
        # @type MountConfigure: :class:`Tencentcloud::Tione.v20211111.models.MountConfigureInfo`
        # @param CreateTime: <p>创建时间, 格式为yyyy-mm-ddThh:mm:ssZ</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间, 格式为yyyy-mm-ddThh:mm:ssZ</p>
        # @type UpdateTime: String
        # @param LimitMount: <p>限制开关是否开启，只有开启时才有限制</p>
        # @type LimitMount: Boolean
        # @param Tags: <p>标签配置</p>
        # @type Tags: Array
        # @param ExtraConf: <p>额外配置,对应存储实例的额外配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraConf: :class:`Tencentcloud::Tione.v20211111.models.StorageExtraConf`
        # @param ContainerPath: <p>挂载数据源时默认填充的容器内路径</p>
        # @type ContainerPath: String

        attr_accessor :Id, :Name, :Creator, :CreatorName, :Type, :Permission, :StorageId, :StorageName, :MountConfigure, :CreateTime, :UpdateTime, :LimitMount, :Tags, :ExtraConf, :ContainerPath

        def initialize(id=nil, name=nil, creator=nil, creatorname=nil, type=nil, permission=nil, storageid=nil, storagename=nil, mountconfigure=nil, createtime=nil, updatetime=nil, limitmount=nil, tags=nil, extraconf=nil, containerpath=nil)
          @Id = id
          @Name = name
          @Creator = creator
          @CreatorName = creatorname
          @Type = type
          @Permission = permission
          @StorageId = storageid
          @StorageName = storagename
          @MountConfigure = mountconfigure
          @CreateTime = createtime
          @UpdateTime = updatetime
          @LimitMount = limitmount
          @Tags = tags
          @ExtraConf = extraconf
          @ContainerPath = containerpath
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Creator = params['Creator']
          @CreatorName = params['CreatorName']
          @Type = params['Type']
          @Permission = params['Permission']
          @StorageId = params['StorageId']
          @StorageName = params['StorageName']
          unless params['MountConfigure'].nil?
            @MountConfigure = MountConfigureInfo.new
            @MountConfigure.deserialize(params['MountConfigure'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @LimitMount = params['LimitMount']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['ExtraConf'].nil?
            @ExtraConf = StorageExtraConf.new
            @ExtraConf.deserialize(params['ExtraConf'])
          end
          @ContainerPath = params['ContainerPath']
        end
      end

      # 数据集组
      class DatasetGroup < TencentCloud::Common::AbstractModel
        # @param DatasetId: 数据集ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetId: String
        # @param DatasetName: 数据集名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetName: String
        # @param Creator: 创建者
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Creator: String
        # @param DatasetVersion: 数据集版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetVersion: String
        # @param DatasetType: 数据集类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetType: String
        # @param DatasetTags: 数据集标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetTags: Array
        # @param DatasetAnnotationTaskName: 数据集标注任务名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetAnnotationTaskName: String
        # @param DatasetAnnotationTaskId: 数据集标注任务ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetAnnotationTaskId: String
        # @param Process: 处理进度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Process: Integer
        # @param DatasetStatus: 数据集状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetStatus: String
        # @param ErrorMsg: 错误详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMsg: String
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param ExternalTaskType: 外部关联TASKType
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExternalTaskType: String
        # @param DatasetSize: 数据集大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetSize: String
        # @param FileNum: 数据集数据量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileNum: Integer
        # @param StorageDataPath: 数据集源COS路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageDataPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param StorageLabelPath: 数据集标签存储路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageLabelPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param DatasetVersions: 数据集版本聚合详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetVersions: Array
        # @param AnnotationStatus: 数据集标注状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationStatus: String
        # @param AnnotationType: 数据集类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationType: String
        # @param AnnotationFormat: 数据集标注格式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationFormat: String
        # @param DatasetScope: 数据集范围
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetScope: String
        # @param OcrScene: 数据集OCR子场景
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrScene: String
        # @param AnnotationKeyStatus: 数据集字典修改状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationKeyStatus: String
        # @param ContentType: 文本数据集导入方式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentType: String
        # @param DatasetScene: 数据集建模类别。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetScene: String
        # @param CFSConfig: CFS配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CFSConfig: :class:`Tencentcloud::Tione.v20211111.models.CFSConfig`
        # @param SceneTags: 数据集标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SceneTags: Array
        # @param NumAnnotated: 已标注数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NumAnnotated: Integer
        # @param AnnotationSpecification: 标注规范
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationSpecification: String
        # @param AnnotationSchemaConfigured: 标注Schema是否配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationSchemaConfigured: Boolean
        # @param CreatorNickname: 创建者名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorNickname: String
        # @param IsCfsUpdated: cfs路径是否有修改
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsCfsUpdated: Boolean

        attr_accessor :DatasetId, :DatasetName, :Creator, :DatasetVersion, :DatasetType, :DatasetTags, :DatasetAnnotationTaskName, :DatasetAnnotationTaskId, :Process, :DatasetStatus, :ErrorMsg, :CreateTime, :UpdateTime, :ExternalTaskType, :DatasetSize, :FileNum, :StorageDataPath, :StorageLabelPath, :DatasetVersions, :AnnotationStatus, :AnnotationType, :AnnotationFormat, :DatasetScope, :OcrScene, :AnnotationKeyStatus, :ContentType, :DatasetScene, :CFSConfig, :SceneTags, :NumAnnotated, :AnnotationSpecification, :AnnotationSchemaConfigured, :CreatorNickname, :IsCfsUpdated

        def initialize(datasetid=nil, datasetname=nil, creator=nil, datasetversion=nil, datasettype=nil, datasettags=nil, datasetannotationtaskname=nil, datasetannotationtaskid=nil, process=nil, datasetstatus=nil, errormsg=nil, createtime=nil, updatetime=nil, externaltasktype=nil, datasetsize=nil, filenum=nil, storagedatapath=nil, storagelabelpath=nil, datasetversions=nil, annotationstatus=nil, annotationtype=nil, annotationformat=nil, datasetscope=nil, ocrscene=nil, annotationkeystatus=nil, contenttype=nil, datasetscene=nil, cfsconfig=nil, scenetags=nil, numannotated=nil, annotationspecification=nil, annotationschemaconfigured=nil, creatornickname=nil, iscfsupdated=nil)
          @DatasetId = datasetid
          @DatasetName = datasetname
          @Creator = creator
          @DatasetVersion = datasetversion
          @DatasetType = datasettype
          @DatasetTags = datasettags
          @DatasetAnnotationTaskName = datasetannotationtaskname
          @DatasetAnnotationTaskId = datasetannotationtaskid
          @Process = process
          @DatasetStatus = datasetstatus
          @ErrorMsg = errormsg
          @CreateTime = createtime
          @UpdateTime = updatetime
          @ExternalTaskType = externaltasktype
          @DatasetSize = datasetsize
          @FileNum = filenum
          @StorageDataPath = storagedatapath
          @StorageLabelPath = storagelabelpath
          @DatasetVersions = datasetversions
          @AnnotationStatus = annotationstatus
          @AnnotationType = annotationtype
          @AnnotationFormat = annotationformat
          @DatasetScope = datasetscope
          @OcrScene = ocrscene
          @AnnotationKeyStatus = annotationkeystatus
          @ContentType = contenttype
          @DatasetScene = datasetscene
          @CFSConfig = cfsconfig
          @SceneTags = scenetags
          @NumAnnotated = numannotated
          @AnnotationSpecification = annotationspecification
          @AnnotationSchemaConfigured = annotationschemaconfigured
          @CreatorNickname = creatornickname
          @IsCfsUpdated = iscfsupdated
        end

        def deserialize(params)
          @DatasetId = params['DatasetId']
          @DatasetName = params['DatasetName']
          @Creator = params['Creator']
          @DatasetVersion = params['DatasetVersion']
          @DatasetType = params['DatasetType']
          unless params['DatasetTags'].nil?
            @DatasetTags = []
            params['DatasetTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @DatasetTags << tag_tmp
            end
          end
          @DatasetAnnotationTaskName = params['DatasetAnnotationTaskName']
          @DatasetAnnotationTaskId = params['DatasetAnnotationTaskId']
          @Process = params['Process']
          @DatasetStatus = params['DatasetStatus']
          @ErrorMsg = params['ErrorMsg']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @ExternalTaskType = params['ExternalTaskType']
          @DatasetSize = params['DatasetSize']
          @FileNum = params['FileNum']
          unless params['StorageDataPath'].nil?
            @StorageDataPath = CosPathInfo.new
            @StorageDataPath.deserialize(params['StorageDataPath'])
          end
          unless params['StorageLabelPath'].nil?
            @StorageLabelPath = CosPathInfo.new
            @StorageLabelPath.deserialize(params['StorageLabelPath'])
          end
          unless params['DatasetVersions'].nil?
            @DatasetVersions = []
            params['DatasetVersions'].each do |i|
              datasetinfo_tmp = DatasetInfo.new
              datasetinfo_tmp.deserialize(i)
              @DatasetVersions << datasetinfo_tmp
            end
          end
          @AnnotationStatus = params['AnnotationStatus']
          @AnnotationType = params['AnnotationType']
          @AnnotationFormat = params['AnnotationFormat']
          @DatasetScope = params['DatasetScope']
          @OcrScene = params['OcrScene']
          @AnnotationKeyStatus = params['AnnotationKeyStatus']
          @ContentType = params['ContentType']
          @DatasetScene = params['DatasetScene']
          unless params['CFSConfig'].nil?
            @CFSConfig = CFSConfig.new
            @CFSConfig.deserialize(params['CFSConfig'])
          end
          @SceneTags = params['SceneTags']
          @NumAnnotated = params['NumAnnotated']
          @AnnotationSpecification = params['AnnotationSpecification']
          @AnnotationSchemaConfigured = params['AnnotationSchemaConfigured']
          @CreatorNickname = params['CreatorNickname']
          @IsCfsUpdated = params['IsCfsUpdated']
        end
      end

      # 数据集详情
      class DatasetInfo < TencentCloud::Common::AbstractModel
        # @param DatasetId: 数据集id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetId: String
        # @param DatasetName: 数据集名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetName: String
        # @param Creator: 数据集创建者
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Creator: String
        # @param DatasetVersion: 数据集版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetVersion: String
        # @param DatasetType: 数据集类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetType: String
        # @param DatasetTags: 数据集标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetTags: Array
        # @param DatasetAnnotationTaskName: 数据集对应标注任务名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetAnnotationTaskName: String
        # @param DatasetAnnotationTaskId: 数据集对应标注任务ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetAnnotationTaskId: String
        # @param Process: 处理进度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Process: Integer
        # @param DatasetStatus: 数据集状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetStatus: String
        # @param ErrorMsg: 错误详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMsg: String
        # @param CreateTime: 数据集创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: 数据集更新时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param ExternalTaskType: 外部任务类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExternalTaskType: String
        # @param DatasetSize: 数据集存储大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetSize: String
        # @param FileNum: 数据集数据数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileNum: Integer
        # @param StorageDataPath: 数据集源cos 路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageDataPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param StorageLabelPath: 数据集输出cos路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageLabelPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param AnnotationStatus: 数据集标注状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationStatus: String
        # @param AnnotationType: 数据集类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationType: String
        # @param AnnotationFormat: 数据集标注格式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationFormat: String
        # @param DatasetScope: 数据集范围
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetScope: String
        # @param OcrScene: 数据集OCR子场景
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OcrScene: String
        # @param AnnotationKeyStatus: 数据集字典修改状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationKeyStatus: String
        # @param ContentType: 内容类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentType: String
        # @param DatasetScene: 数据集建模类别。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetScene: String
        # @param CFSConfig: CFS配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CFSConfig: :class:`Tencentcloud::Tione.v20211111.models.CFSConfig`
        # @param SceneTags: 数据集标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SceneTags: Array
        # @param NumAnnotated: 已标注数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NumAnnotated: Integer
        # @param AnnotationSpecification: 标注规范
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationSpecification: String
        # @param AnnotationSchemaConfigured: 标注Schema是否配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnnotationSchemaConfigured: Boolean
        # @param CreatorNickname: 创建者名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorNickname: String
        # @param IsCfsUpdated: cfs路径是否有修改
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsCfsUpdated: Boolean

        attr_accessor :DatasetId, :DatasetName, :Creator, :DatasetVersion, :DatasetType, :DatasetTags, :DatasetAnnotationTaskName, :DatasetAnnotationTaskId, :Process, :DatasetStatus, :ErrorMsg, :CreateTime, :UpdateTime, :ExternalTaskType, :DatasetSize, :FileNum, :StorageDataPath, :StorageLabelPath, :AnnotationStatus, :AnnotationType, :AnnotationFormat, :DatasetScope, :OcrScene, :AnnotationKeyStatus, :ContentType, :DatasetScene, :CFSConfig, :SceneTags, :NumAnnotated, :AnnotationSpecification, :AnnotationSchemaConfigured, :CreatorNickname, :IsCfsUpdated

        def initialize(datasetid=nil, datasetname=nil, creator=nil, datasetversion=nil, datasettype=nil, datasettags=nil, datasetannotationtaskname=nil, datasetannotationtaskid=nil, process=nil, datasetstatus=nil, errormsg=nil, createtime=nil, updatetime=nil, externaltasktype=nil, datasetsize=nil, filenum=nil, storagedatapath=nil, storagelabelpath=nil, annotationstatus=nil, annotationtype=nil, annotationformat=nil, datasetscope=nil, ocrscene=nil, annotationkeystatus=nil, contenttype=nil, datasetscene=nil, cfsconfig=nil, scenetags=nil, numannotated=nil, annotationspecification=nil, annotationschemaconfigured=nil, creatornickname=nil, iscfsupdated=nil)
          @DatasetId = datasetid
          @DatasetName = datasetname
          @Creator = creator
          @DatasetVersion = datasetversion
          @DatasetType = datasettype
          @DatasetTags = datasettags
          @DatasetAnnotationTaskName = datasetannotationtaskname
          @DatasetAnnotationTaskId = datasetannotationtaskid
          @Process = process
          @DatasetStatus = datasetstatus
          @ErrorMsg = errormsg
          @CreateTime = createtime
          @UpdateTime = updatetime
          @ExternalTaskType = externaltasktype
          @DatasetSize = datasetsize
          @FileNum = filenum
          @StorageDataPath = storagedatapath
          @StorageLabelPath = storagelabelpath
          @AnnotationStatus = annotationstatus
          @AnnotationType = annotationtype
          @AnnotationFormat = annotationformat
          @DatasetScope = datasetscope
          @OcrScene = ocrscene
          @AnnotationKeyStatus = annotationkeystatus
          @ContentType = contenttype
          @DatasetScene = datasetscene
          @CFSConfig = cfsconfig
          @SceneTags = scenetags
          @NumAnnotated = numannotated
          @AnnotationSpecification = annotationspecification
          @AnnotationSchemaConfigured = annotationschemaconfigured
          @CreatorNickname = creatornickname
          @IsCfsUpdated = iscfsupdated
        end

        def deserialize(params)
          @DatasetId = params['DatasetId']
          @DatasetName = params['DatasetName']
          @Creator = params['Creator']
          @DatasetVersion = params['DatasetVersion']
          @DatasetType = params['DatasetType']
          unless params['DatasetTags'].nil?
            @DatasetTags = []
            params['DatasetTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @DatasetTags << tag_tmp
            end
          end
          @DatasetAnnotationTaskName = params['DatasetAnnotationTaskName']
          @DatasetAnnotationTaskId = params['DatasetAnnotationTaskId']
          @Process = params['Process']
          @DatasetStatus = params['DatasetStatus']
          @ErrorMsg = params['ErrorMsg']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @ExternalTaskType = params['ExternalTaskType']
          @DatasetSize = params['DatasetSize']
          @FileNum = params['FileNum']
          unless params['StorageDataPath'].nil?
            @StorageDataPath = CosPathInfo.new
            @StorageDataPath.deserialize(params['StorageDataPath'])
          end
          unless params['StorageLabelPath'].nil?
            @StorageLabelPath = CosPathInfo.new
            @StorageLabelPath.deserialize(params['StorageLabelPath'])
          end
          @AnnotationStatus = params['AnnotationStatus']
          @AnnotationType = params['AnnotationType']
          @AnnotationFormat = params['AnnotationFormat']
          @DatasetScope = params['DatasetScope']
          @OcrScene = params['OcrScene']
          @AnnotationKeyStatus = params['AnnotationKeyStatus']
          @ContentType = params['ContentType']
          @DatasetScene = params['DatasetScene']
          unless params['CFSConfig'].nil?
            @CFSConfig = CFSConfig.new
            @CFSConfig.deserialize(params['CFSConfig'])
          end
          @SceneTags = params['SceneTags']
          @NumAnnotated = params['NumAnnotated']
          @AnnotationSpecification = params['AnnotationSpecification']
          @AnnotationSchemaConfigured = params['AnnotationSchemaConfigured']
          @CreatorNickname = params['CreatorNickname']
          @IsCfsUpdated = params['IsCfsUpdated']
        end
      end

      # 默认内网调用信息
      class DefaultInnerCallInfo < TencentCloud::Common::AbstractModel
        # @param VpcIds: 可以进行调用的VPC-ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcIds: Array
        # @param InnerHttpAddr: 默认内网调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerHttpAddr: String

        attr_accessor :VpcIds, :InnerHttpAddr

        def initialize(vpcids=nil, innerhttpaddr=nil)
          @VpcIds = vpcids
          @InnerHttpAddr = innerhttpaddr
        end

        def deserialize(params)
          @VpcIds = params['VpcIds']
          @InnerHttpAddr = params['InnerHttpAddr']
        end
      end

      # 默认Nginx网关结构
      class DefaultNginxGatewayCallInfo < TencentCloud::Common::AbstractModel
        # @param Host: host
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Host: String

        attr_accessor :Host

        def initialize(host=nil)
          @Host = host
        end

        def deserialize(params)
          @Host = params['Host']
        end
      end

      # DeleteDataSource请求参数结构体
      class DeleteDataSourceRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Id: 数据源ID
        # @type Id: String

        attr_accessor :TiProjectId, :Id

        def initialize(tiprojectid=nil, id=nil)
          @TiProjectId = tiprojectid
          @Id = id
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Id = params['Id']
        end
      end

      # DeleteDataSource返回参数结构体
      class DeleteDataSourceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDataset请求参数结构体
      class DeleteDatasetRequest < TencentCloud::Common::AbstractModel
        # @param DatasetId: <p>数据集id</p>
        # @type DatasetId: String
        # @param DeleteLabelEnable: <p>是否删除cos标签文件</p>
        # @type DeleteLabelEnable: Boolean
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :DatasetId, :DeleteLabelEnable, :TiProjectId

        def initialize(datasetid=nil, deletelabelenable=nil, tiprojectid=nil)
          @DatasetId = datasetid
          @DeleteLabelEnable = deletelabelenable
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @DatasetId = params['DatasetId']
          @DeleteLabelEnable = params['DeleteLabelEnable']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DeleteDataset返回参数结构体
      class DeleteDatasetResponse < TencentCloud::Common::AbstractModel
        # @param DatasetId: <p>删除的datasetId</p>
        # @type DatasetId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DatasetId, :RequestId

        def initialize(datasetid=nil, requestid=nil)
          @DatasetId = datasetid
          @RequestId = requestid
        end

        def deserialize(params)
          @DatasetId = params['DatasetId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteExport请求参数结构体
      class DeleteExportRequest < TencentCloud::Common::AbstractModel
        # @param ExportId: 日志下载任务的ID
        # @type ExportId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :ExportId, :TiProjectId

        def initialize(exportid=nil, tiprojectid=nil)
          @ExportId = exportid
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @ExportId = params['ExportId']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DeleteExport返回参数结构体
      class DeleteExportResponse < TencentCloud::Common::AbstractModel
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

      # DeleteModelServiceAuthToken请求参数结构体
      class DeleteModelServiceAuthTokenRequest < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: <p>服务组 id</p>
        # @type ServiceGroupId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param AuthTokenValue: <p>token 值</p>
        # @type AuthTokenValue: String

        attr_accessor :ServiceGroupId, :TiProjectId, :AuthTokenValue

        def initialize(servicegroupid=nil, tiprojectid=nil, authtokenvalue=nil)
          @ServiceGroupId = servicegroupid
          @TiProjectId = tiprojectid
          @AuthTokenValue = authtokenvalue
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @TiProjectId = params['TiProjectId']
          @AuthTokenValue = params['AuthTokenValue']
        end
      end

      # DeleteModelServiceAuthToken返回参数结构体
      class DeleteModelServiceAuthTokenResponse < TencentCloud::Common::AbstractModel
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

      # DeleteModelServiceGroup请求参数结构体
      class DeleteModelServiceGroupRequest < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: 服务id
        # @type ServiceGroupId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :ServiceGroupId, :TiProjectId

        def initialize(servicegroupid=nil, tiprojectid=nil)
          @ServiceGroupId = servicegroupid
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DeleteModelServiceGroup返回参数结构体
      class DeleteModelServiceGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteModelService请求参数结构体
      class DeleteModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: 服务id
        # @type ServiceId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ServiceCategory: 服务分类
        # @type ServiceCategory: String

        attr_accessor :ServiceId, :TiProjectId, :ServiceCategory
        extend Gem::Deprecate
        deprecate :ServiceCategory, :none, 2026, 12
        deprecate :ServiceCategory=, :none, 2026, 12

        def initialize(serviceid=nil, tiprojectid=nil, servicecategory=nil)
          @ServiceId = serviceid
          @TiProjectId = tiprojectid
          @ServiceCategory = servicecategory
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @TiProjectId = params['TiProjectId']
          @ServiceCategory = params['ServiceCategory']
        end
      end

      # DeleteModelService返回参数结构体
      class DeleteModelServiceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteMountLimit请求参数结构体
      class DeleteMountLimitRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>仅用于“工作空间”白名单功能。如需使用，请联系TI管理员开通白名单。</p>
        # @type TiProjectId: String
        # @param Type: 数据源类型英文名
        # @type Type: String
        # @param StorageId: 存储实例ID
        # @type StorageId: String

        attr_accessor :TiProjectId, :Type, :StorageId

        def initialize(tiprojectid=nil, type=nil, storageid=nil)
          @TiProjectId = tiprojectid
          @Type = type
          @StorageId = storageid
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Type = params['Type']
          @StorageId = params['StorageId']
        end
      end

      # DeleteMountLimit返回参数结构体
      class DeleteMountLimitResponse < TencentCloud::Common::AbstractModel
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

      # DeleteNotebook请求参数结构体
      class DeleteNotebookRequest < TencentCloud::Common::AbstractModel
        # @param Id: notebook id
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Id, :TiProjectId

        def initialize(id=nil, tiprojectid=nil)
          @Id = id
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DeleteNotebook返回参数结构体
      class DeleteNotebookResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRole请求参数结构体
      class DeleteRoleRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param RoleId: <p>角色ID</p>
        # @type RoleId: String

        attr_accessor :TiProjectId, :RoleId

        def initialize(tiprojectid=nil, roleid=nil)
          @TiProjectId = tiprojectid
          @RoleId = roleid
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @RoleId = params['RoleId']
        end
      end

      # DeleteRole返回参数结构体
      class DeleteRoleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteTrainingModel请求参数结构体
      class DeleteTrainingModelRequest < TencentCloud::Common::AbstractModel
        # @param TrainingModelId: 模型ID
        # @type TrainingModelId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param EnableDeleteCos: 是否同步清理cos
        # @type EnableDeleteCos: Boolean
        # @param ModelVersionType: 删除模型类型，枚举值：NORMAL 普通，ACCELERATE 加速，不传则删除所有
        # @type ModelVersionType: String

        attr_accessor :TrainingModelId, :TiProjectId, :EnableDeleteCos, :ModelVersionType

        def initialize(trainingmodelid=nil, tiprojectid=nil, enabledeletecos=nil, modelversiontype=nil)
          @TrainingModelId = trainingmodelid
          @TiProjectId = tiprojectid
          @EnableDeleteCos = enabledeletecos
          @ModelVersionType = modelversiontype
        end

        def deserialize(params)
          @TrainingModelId = params['TrainingModelId']
          @TiProjectId = params['TiProjectId']
          @EnableDeleteCos = params['EnableDeleteCos']
          @ModelVersionType = params['ModelVersionType']
        end
      end

      # DeleteTrainingModel返回参数结构体
      class DeleteTrainingModelResponse < TencentCloud::Common::AbstractModel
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

      # DeleteTrainingModelVersion请求参数结构体
      class DeleteTrainingModelVersionRequest < TencentCloud::Common::AbstractModel
        # @param TrainingModelVersionId: 模型版本ID
        # @type TrainingModelVersionId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param EnableDeleteCos: 是否同步清理cos
        # @type EnableDeleteCos: Boolean

        attr_accessor :TrainingModelVersionId, :TiProjectId, :EnableDeleteCos

        def initialize(trainingmodelversionid=nil, tiprojectid=nil, enabledeletecos=nil)
          @TrainingModelVersionId = trainingmodelversionid
          @TiProjectId = tiprojectid
          @EnableDeleteCos = enabledeletecos
        end

        def deserialize(params)
          @TrainingModelVersionId = params['TrainingModelVersionId']
          @TiProjectId = params['TiProjectId']
          @EnableDeleteCos = params['EnableDeleteCos']
        end
      end

      # DeleteTrainingModelVersion返回参数结构体
      class DeleteTrainingModelVersionResponse < TencentCloud::Common::AbstractModel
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

      # DeleteTrainingTask请求参数结构体
      class DeleteTrainingTaskRequest < TencentCloud::Common::AbstractModel
        # @param Id: 训练任务ID
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Id, :TiProjectId

        def initialize(id=nil, tiprojectid=nil)
          @Id = id
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DeleteTrainingTask返回参数结构体
      class DeleteTrainingTaskResponse < TencentCloud::Common::AbstractModel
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

      # DescribeAccessRules请求参数结构体
      class DescribeAccessRulesRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :TiProjectId

        def initialize(tiprojectid=nil)
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeAccessRules返回参数结构体
      class DescribeAccessRulesResponse < TencentCloud::Common::AbstractModel
        # @param AccessRules: <p>当前用户有哪些权限</p>
        # @type AccessRules: Array
        # @param FullAccessRules: <p>权限点全量集合</p>
        # @type FullAccessRules: Array
        # @param GlobalRoles: <p>当前用户拥有的空间外角色</p>
        # @type GlobalRoles: Array
        # @param Workspaces: <p>当前用户可见的空间列表</p>
        # @type Workspaces: Array
        # @param OutsideAccessRules: <p>当前用户有哪些空间外权限</p>
        # @type OutsideAccessRules: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AccessRules, :FullAccessRules, :GlobalRoles, :Workspaces, :OutsideAccessRules, :RequestId

        def initialize(accessrules=nil, fullaccessrules=nil, globalroles=nil, workspaces=nil, outsideaccessrules=nil, requestid=nil)
          @AccessRules = accessrules
          @FullAccessRules = fullaccessrules
          @GlobalRoles = globalroles
          @Workspaces = workspaces
          @OutsideAccessRules = outsideaccessrules
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AccessRules'].nil?
            @AccessRules = []
            params['AccessRules'].each do |i|
              accessrule_tmp = AccessRule.new
              accessrule_tmp.deserialize(i)
              @AccessRules << accessrule_tmp
            end
          end
          unless params['FullAccessRules'].nil?
            @FullAccessRules = []
            params['FullAccessRules'].each do |i|
              accessrule_tmp = AccessRule.new
              accessrule_tmp.deserialize(i)
              @FullAccessRules << accessrule_tmp
            end
          end
          @GlobalRoles = params['GlobalRoles']
          unless params['Workspaces'].nil?
            @Workspaces = []
            params['Workspaces'].each do |i|
              workspace_tmp = Workspace.new
              workspace_tmp.deserialize(i)
              @Workspaces << workspace_tmp
            end
          end
          unless params['OutsideAccessRules'].nil?
            @OutsideAccessRules = []
            params['OutsideAccessRules'].each do |i|
              accessrule_tmp = AccessRule.new
              accessrule_tmp.deserialize(i)
              @OutsideAccessRules << accessrule_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAnnotatedTaskList请求参数结构体
      class DescribeAnnotatedTaskListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量，默认为0
        # @type Offset: Integer
        # @param Limit: 页面大小，默认为10
        # @type Limit: Integer
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: 过滤条件数组，支持数据集ID，标注场景、任务状态、数据集名称、人物名称的过滤，后面两个支持模糊查询
        # @type Filters: Array
        # @param TagFilters: 标签过滤条件
        # @type TagFilters: Array
        # @param Order: 排序方向：Asc Desc
        # @type Order: String
        # @param OrderField: 排序字段
        # @type OrderField: String

        attr_accessor :Offset, :Limit, :TiProjectId, :Filters, :TagFilters, :Order, :OrderField

        def initialize(offset=nil, limit=nil, tiprojectid=nil, filters=nil, tagfilters=nil, order=nil, orderfield=nil)
          @Offset = offset
          @Limit = limit
          @TiProjectId = tiprojectid
          @Filters = filters
          @TagFilters = tagfilters
          @Order = order
          @OrderField = orderfield
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          @Order = params['Order']
          @OrderField = params['OrderField']
        end
      end

      # DescribeAnnotatedTaskList返回参数结构体
      class DescribeAnnotatedTaskListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 任务列表总数量
        # @type TotalCount: Integer
        # @param TaskList: 标注任务详情列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TaskList, :RequestId

        def initialize(totalcount=nil, tasklist=nil, requestid=nil)
          @TotalCount = totalcount
          @TaskList = tasklist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['TaskList'].nil?
            @TaskList = []
            params['TaskList'].each do |i|
              annotationtaskinfo_tmp = AnnotationTaskInfo.new
              annotationtaskinfo_tmp.deserialize(i)
              @TaskList << annotationtaskinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBillingResourceGroupAttachedWorkspaces请求参数结构体
      class DescribeBillingResourceGroupAttachedWorkspacesRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: <p>资源组ID</p>
        # @type ResourceGroupId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :ResourceGroupId, :TiProjectId

        def initialize(resourcegroupid=nil, tiprojectid=nil)
          @ResourceGroupId = resourcegroupid
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeBillingResourceGroupAttachedWorkspaces返回参数结构体
      class DescribeBillingResourceGroupAttachedWorkspacesResponse < TencentCloud::Common::AbstractModel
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

      # DescribeBillingResourceGroup请求参数结构体
      class DescribeBillingResourceGroupRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: <p>资源组id, 取值为创建资源组接口(CreateBillingResourceGroup)响应中的ResourceGroupId</p>
        # @type ResourceGroupId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: <p>过滤条件<br>注意: </p><ol><li>Filter.Name 只支持以下枚举值:<br> InstanceId (资源组节点id)<br> InstanceStatus (资源组节点状态)</li><li>Filter.Values: 长度为1且Filter.Fuzzy=true时，支持模糊查询; 不为1时，精确查询</li><li>Filter.Negative: 是否取反，默认为false</li><li>Filter.Fuzzy: 是否模糊查询，默认为false</li><li>每次请求的Filters的上限为10，Filter.Values的上限为100</li></ol>
        # @type Filters: Array
        # @param Offset: <p>分页查询起始位置，如：Limit为10，第一页Offset为0，第二页Offset为10...即每页左边为闭区间; 默认0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页查询每页大小，默认20</p>
        # @type Limit: Integer
        # @param Order: <p>排序方向; 枚举值: ASC | DESC；默认DESC</p>
        # @type Order: String
        # @param OrderField: <p>排序字段; 枚举值: CreateTime (创建时间) ｜ ExpireTime (到期时间)；默认CreateTime</p>
        # @type OrderField: String

        attr_accessor :ResourceGroupId, :TiProjectId, :Filters, :Offset, :Limit, :Order, :OrderField

        def initialize(resourcegroupid=nil, tiprojectid=nil, filters=nil, offset=nil, limit=nil, order=nil, orderfield=nil)
          @ResourceGroupId = resourcegroupid
          @TiProjectId = tiprojectid
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @Order = order
          @OrderField = orderfield
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Order = params['Order']
          @OrderField = params['OrderField']
        end
      end

      # DescribeBillingResourceGroup返回参数结构体
      class DescribeBillingResourceGroupResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>资源组节点总数； 注意接口是分页拉取的，total是指资源组节点总数，不是本次返回中InstanceSet数组的大小</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param InstanceSet: <p>资源组节点信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceSet: Array
        # @param ResourceGroupSWType: <p>资源组纳管类型</p>
        # @type ResourceGroupSWType: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :InstanceSet, :ResourceGroupSWType, :RequestId

        def initialize(totalcount=nil, instanceset=nil, resourcegroupswtype=nil, requestid=nil)
          @TotalCount = totalcount
          @InstanceSet = instanceset
          @ResourceGroupSWType = resourcegroupswtype
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              instance_tmp = Instance.new
              instance_tmp.deserialize(i)
              @InstanceSet << instance_tmp
            end
          end
          @ResourceGroupSWType = params['ResourceGroupSWType']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBillingResourceGroups请求参数结构体
      class DescribeBillingResourceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>仅用于“工作空间”白名单功能。如需使用，请联系TI管理员开通白名单。</p>
        # @type TiProjectId: String
        # @param Filters: Filter.Name: 枚举值: ResourceGroupId (资源组id列表)                    ResourceGroupName (资源组名称列表)                    AvailableNodeCount（资源组中可用节点数量） Filter.Values: 长度为1且Filter.Fuzzy=true时，支持模糊查询; 不为1时，精确查询每次请求的Filters的上限为5，Filter.Values的上限为100
        # @type Filters: Array
        # @param TagFilters: 标签过滤
        # @type TagFilters: Array
        # @param Offset: 偏移量，默认为0；分页查询起始位置，如：Limit为100，第一页Offset为0，第二页OffSet为100....即每页左边为闭区间
        # @type Offset: Integer
        # @param Limit: 分页查询每页大小，默认20
        # @type Limit: Integer
        # @param SearchWord: 支持模糊查找资源组id和资源组名
        # @type SearchWord: String
        # @param DontShowInstanceSet: 是否不展示节点列表;
        # true: 不展示，false 展示；
        # 默认为false
        # @type DontShowInstanceSet: Boolean

        attr_accessor :TiProjectId, :Filters, :TagFilters, :Offset, :Limit, :SearchWord, :DontShowInstanceSet

        def initialize(tiprojectid=nil, filters=nil, tagfilters=nil, offset=nil, limit=nil, searchword=nil, dontshowinstanceset=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @TagFilters = tagfilters
          @Offset = offset
          @Limit = limit
          @SearchWord = searchword
          @DontShowInstanceSet = dontshowinstanceset
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @SearchWord = params['SearchWord']
          @DontShowInstanceSet = params['DontShowInstanceSet']
        end
      end

      # DescribeBillingResourceGroups返回参数结构体
      class DescribeBillingResourceGroupsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 资源组总数； 注意接口是分页拉取的，total是指资源组总数，不是本次返回中ResourceGroupSet数组的大小
        # @type TotalCount: Integer
        # @param ResourceGroupSet: 资源组详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ResourceGroupSet, :RequestId

        def initialize(totalcount=nil, resourcegroupset=nil, requestid=nil)
          @TotalCount = totalcount
          @ResourceGroupSet = resourcegroupset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ResourceGroupSet'].nil?
            @ResourceGroupSet = []
            params['ResourceGroupSet'].each do |i|
              resourcegroup_tmp = ResourceGroup.new
              resourcegroup_tmp.deserialize(i)
              @ResourceGroupSet << resourcegroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBillingResourceInstanceRunningJobs请求参数结构体
      class DescribeBillingResourceInstanceRunningJobsRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: 资源组id
        # @type ResourceGroupId: String
        # @param ResourceInstanceId: 资源组节点id
        # @type ResourceInstanceId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :ResourceGroupId, :ResourceInstanceId, :TiProjectId

        def initialize(resourcegroupid=nil, resourceinstanceid=nil, tiprojectid=nil)
          @ResourceGroupId = resourcegroupid
          @ResourceInstanceId = resourceinstanceid
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceInstanceId = params['ResourceInstanceId']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeBillingResourceInstanceRunningJobs返回参数结构体
      class DescribeBillingResourceInstanceRunningJobsResponse < TencentCloud::Common::AbstractModel
        # @param ResourceInstanceRunningJobInfos: 资源组节点运行中的任务信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceInstanceRunningJobInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceInstanceRunningJobInfos, :RequestId

        def initialize(resourceinstancerunningjobinfos=nil, requestid=nil)
          @ResourceInstanceRunningJobInfos = resourceinstancerunningjobinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResourceInstanceRunningJobInfos'].nil?
            @ResourceInstanceRunningJobInfos = []
            params['ResourceInstanceRunningJobInfos'].each do |i|
              resourceinstancerunningjobinfo_tmp = ResourceInstanceRunningJobInfo.new
              resourceinstancerunningjobinfo_tmp.deserialize(i)
              @ResourceInstanceRunningJobInfos << resourceinstancerunningjobinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBillingSpecsPrice请求参数结构体
      class DescribeBillingSpecsPriceRequest < TencentCloud::Common::AbstractModel
        # @param SpecsParam: 询价参数，支持批量询价
        # @type SpecsParam: Array
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :SpecsParam, :TiProjectId

        def initialize(specsparam=nil, tiprojectid=nil)
          @SpecsParam = specsparam
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          unless params['SpecsParam'].nil?
            @SpecsParam = []
            params['SpecsParam'].each do |i|
              specunit_tmp = SpecUnit.new
              specunit_tmp.deserialize(i)
              @SpecsParam << specunit_tmp
            end
          end
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeBillingSpecsPrice返回参数结构体
      class DescribeBillingSpecsPriceResponse < TencentCloud::Common::AbstractModel
        # @param SpecsPrice: 计费项价格，支持批量返回
        # @type SpecsPrice: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SpecsPrice, :RequestId

        def initialize(specsprice=nil, requestid=nil)
          @SpecsPrice = specsprice
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SpecsPrice'].nil?
            @SpecsPrice = []
            params['SpecsPrice'].each do |i|
              specprice_tmp = SpecPrice.new
              specprice_tmp.deserialize(i)
              @SpecsPrice << specprice_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBillingSpecs请求参数结构体
      class DescribeBillingSpecsRequest < TencentCloud::Common::AbstractModel
        # @param ChargeType: <p>付费模式：POSTPAID_BY_HOUR按量计费、PREPAID包年包月</p>
        # @type ChargeType: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param TaskType: <p>枚举值：空、TRAIN、NOTEBOOK、INFERENCE或EMS</p>
        # @type TaskType: String
        # @param ResourceType: <p>资源类型：[&quot;&quot;, &quot;CALC&quot;, &quot;CPU&quot;, &quot;GPU&quot;, &quot;GPU-SW&quot;]</p>
        # @type ResourceType: String

        attr_accessor :ChargeType, :TiProjectId, :TaskType, :ResourceType

        def initialize(chargetype=nil, tiprojectid=nil, tasktype=nil, resourcetype=nil)
          @ChargeType = chargetype
          @TiProjectId = tiprojectid
          @TaskType = tasktype
          @ResourceType = resourcetype
        end

        def deserialize(params)
          @ChargeType = params['ChargeType']
          @TiProjectId = params['TiProjectId']
          @TaskType = params['TaskType']
          @ResourceType = params['ResourceType']
        end
      end

      # DescribeBillingSpecs返回参数结构体
      class DescribeBillingSpecsResponse < TencentCloud::Common::AbstractModel
        # @param Specs: <p>计费项列表</p>
        # @type Specs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Specs, :RequestId

        def initialize(specs=nil, requestid=nil)
          @Specs = specs
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Specs'].nil?
            @Specs = []
            params['Specs'].each do |i|
              spec_tmp = Spec.new
              spec_tmp.deserialize(i)
              @Specs << spec_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeBuildInImages请求参数结构体
      class DescribeBuildInImagesRequest < TencentCloud::Common::AbstractModel
        # @param ImageFilters: 镜像过滤器
        # @type ImageFilters: Array

        attr_accessor :ImageFilters

        def initialize(imagefilters=nil)
          @ImageFilters = imagefilters
        end

        def deserialize(params)
          unless params['ImageFilters'].nil?
            @ImageFilters = []
            params['ImageFilters'].each do |i|
              imagefilter_tmp = ImageFIlter.new
              imagefilter_tmp.deserialize(i)
              @ImageFilters << imagefilter_tmp
            end
          end
        end
      end

      # DescribeBuildInImages返回参数结构体
      class DescribeBuildInImagesResponse < TencentCloud::Common::AbstractModel
        # @param BuildInImageInfos: 内置镜像详情列表
        # @type BuildInImageInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :BuildInImageInfos, :RequestId

        def initialize(buildinimageinfos=nil, requestid=nil)
          @BuildInImageInfos = buildinimageinfos
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['BuildInImageInfos'].nil?
            @BuildInImageInfos = []
            params['BuildInImageInfos'].each do |i|
              imageinfo_tmp = ImageInfo.new
              imageinfo_tmp.deserialize(i)
              @BuildInImageInfos << imageinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDataSource请求参数结构体
      class DescribeDataSourceRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Id: 数据源id
        # @type Id: String

        attr_accessor :TiProjectId, :Id

        def initialize(tiprojectid=nil, id=nil)
          @TiProjectId = tiprojectid
          @Id = id
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Id = params['Id']
        end
      end

      # DescribeDataSource返回参数结构体
      class DescribeDataSourceResponse < TencentCloud::Common::AbstractModel
        # @param DataSourceInfo: 数据源信息
        # @type DataSourceInfo: :class:`Tencentcloud::Tione.v20211111.models.DataSourceInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataSourceInfo, :RequestId

        def initialize(datasourceinfo=nil, requestid=nil)
          @DataSourceInfo = datasourceinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataSourceInfo'].nil?
            @DataSourceInfo = DataSourceInfo.new
            @DataSourceInfo.deserialize(params['DataSourceInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDataSources请求参数结构体
      class DescribeDataSourcesRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: 过滤条件
        # @type Filters: Array
        # @param TagFilters: 标签过滤条件
        # @type TagFilters: Array
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param OrderField: 排序的依据字段
        # @type OrderField: String
        # @param Order: 输出列表的排列顺序。取值范围：ASC：升序排列 DESC：降序排列
        # @type Order: String

        attr_accessor :TiProjectId, :Filters, :TagFilters, :Offset, :Limit, :OrderField, :Order

        def initialize(tiprojectid=nil, filters=nil, tagfilters=nil, offset=nil, limit=nil, orderfield=nil, order=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @TagFilters = tagfilters
          @Offset = offset
          @Limit = limit
          @OrderField = orderfield
          @Order = order
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderField = params['OrderField']
          @Order = params['Order']
        end
      end

      # DescribeDataSources返回参数结构体
      class DescribeDataSourcesResponse < TencentCloud::Common::AbstractModel
        # @param DataSourceInfos: 数据源列表
        # @type DataSourceInfos: Array
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataSourceInfos, :TotalCount, :RequestId

        def initialize(datasourceinfos=nil, totalcount=nil, requestid=nil)
          @DataSourceInfos = datasourceinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataSourceInfos'].nil?
            @DataSourceInfos = []
            params['DataSourceInfos'].each do |i|
              datasourceinfo_tmp = DataSourceInfo.new
              datasourceinfo_tmp.deserialize(i)
              @DataSourceInfos << datasourceinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDatasets请求参数结构体
      class DescribeDatasetsRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param DatasetIds: <p>数据集id列表</p>
        # @type DatasetIds: Array
        # @param Filters: <p>数据集查询过滤条件，多个Filter之间的关系为逻辑与（AND）关系，过滤字段Filter.Name，类型为String<br>DatasetName，数据集名称<br>DatasetScope，数据集范围，SCOPE_DATASET_PRIVATE或SCOPE_DATASET_PUBLIC</p>
        # @type Filters: Array
        # @param TagFilters: <p>标签过滤条件</p>
        # @type TagFilters: Array
        # @param Order: <p>排序值，支持Asc或Desc，默认Desc</p>
        # @type Order: String
        # @param OrderField: <p>排序字段，支持CreateTime或UpdateTime，默认CreateTime</p>
        # @type OrderField: String
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数据个数，默认20，最大支持200</p>
        # @type Limit: Integer
        # @param CFSChecking: <p>是否检查CFS。若开启，则在CFS挂载好之前，不会返回数据集列表。</p>
        # @type CFSChecking: Boolean
        # @param CFSDetail: <p>是否返回CFS详情。</p>
        # @type CFSDetail: Boolean

        attr_accessor :TiProjectId, :DatasetIds, :Filters, :TagFilters, :Order, :OrderField, :Offset, :Limit, :CFSChecking, :CFSDetail

        def initialize(tiprojectid=nil, datasetids=nil, filters=nil, tagfilters=nil, order=nil, orderfield=nil, offset=nil, limit=nil, cfschecking=nil, cfsdetail=nil)
          @TiProjectId = tiprojectid
          @DatasetIds = datasetids
          @Filters = filters
          @TagFilters = tagfilters
          @Order = order
          @OrderField = orderfield
          @Offset = offset
          @Limit = limit
          @CFSChecking = cfschecking
          @CFSDetail = cfsdetail
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @DatasetIds = params['DatasetIds']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          @Order = params['Order']
          @OrderField = params['OrderField']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @CFSChecking = params['CFSChecking']
          @CFSDetail = params['CFSDetail']
        end
      end

      # DescribeDatasets返回参数结构体
      class DescribeDatasetsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>数据集总量（名称维度）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param DatasetGroups: <p>数据集按照数据集名称聚合的分组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetGroups: Array
        # @param DatasetIdNums: <p>数据集ID总量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasetIdNums: Integer
        # @param CFSNotReady: <p>若开启了CFSChecking，则检查CFS是否准备完毕。若CFS未准备完毕，则返回true，并且TotalCount为0，DatasetGroups为空。</p>
        # @type CFSNotReady: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DatasetGroups, :DatasetIdNums, :CFSNotReady, :RequestId

        def initialize(totalcount=nil, datasetgroups=nil, datasetidnums=nil, cfsnotready=nil, requestid=nil)
          @TotalCount = totalcount
          @DatasetGroups = datasetgroups
          @DatasetIdNums = datasetidnums
          @CFSNotReady = cfsnotready
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DatasetGroups'].nil?
            @DatasetGroups = []
            params['DatasetGroups'].each do |i|
              datasetgroup_tmp = DatasetGroup.new
              datasetgroup_tmp.deserialize(i)
              @DatasetGroups << datasetgroup_tmp
            end
          end
          @DatasetIdNums = params['DatasetIdNums']
          @CFSNotReady = params['CFSNotReady']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEvents请求参数结构体
      class DescribeEventsRequest < TencentCloud::Common::AbstractModel
        # @param Service: <p>服务类型，TRAIN为任务式建模, NOTEBOOK为Notebook, INFER为在线服务, BATCH为批量预测<br>枚举值：</p><ul><li>TRAIN</li><li>NOTEBOOK</li><li>INFER</li><li>BATCH</li></ul>
        # @type Service: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ServiceId: <p>服务ID，和Service参数对应，不同Service的服务ID获取方式不同，具体如下：</p><ul><li>Service类型为TRAIN：<br>调用<a href="/document/product/851/75089">DescribeTrainingTask接口</a>查询训练任务详情，ServiceId为接口返回值中Response.TrainingTaskDetail.LatestInstanceId</li><li>Service类型为NOTEBOOK：<br>调用<a href="/document/product/851/95662">DescribeNotebook接口</a>查询Notebook详情，ServiceId为接口返回值中Response.NotebookDetail.PodName</li><li>Service类型为INFER：<br>调用<a href="/document/product/851/82285">DescribeModelServiceGroup接口</a>查询服务组详情，ServiceId为接口返回值中Response.ServiceGroup.Services.ServiceId</li><li>Service类型为BATCH：<br>调用<a href="/document/product/851/80180">DescribeBatchTask接口</a>查询跑批任务详情，ServiceId为接口返回值中Response.BatchTaskDetail.LatestInstanceId</li></ul>
        # @type ServiceId: String
        # @param StartTime: <p>查询事件最早发生的时间（RFC3339格式的时间字符串），默认值为当前时间的前一天</p>
        # @type StartTime: String
        # @param EndTime: <p>查询事件最晚发生的时间（RFC3339格式的时间字符串），默认值为当前时间</p>
        # @type EndTime: String
        # @param Limit: <p>分页Limit，默认值为100，最大值为100</p>
        # @type Limit: Integer
        # @param Offset: <p>分页Offset，默认值为0</p>
        # @type Offset: Integer
        # @param Order: <p>排列顺序（可选值为ASC, DESC ），默认为DESC</p>
        # @type Order: String
        # @param OrderField: <p>排序的依据字段（可选值为FirstTimestamp, LastTimestamp），默认值为LastTimestamp</p>
        # @type OrderField: String
        # @param Filters: <p>过滤条件<br>注意: </p><ol><li>Filter.Name：目前支持ResourceKind（按事件关联的资源类型过滤）；Type（按事件类型过滤）</li><li>Filter.Values：<br>对于Name为ResourceKind，Values的可选取值为Deployment, Replicaset, Pod等K8S资源类型；<br>对于Name为Type，Values的可选取值仅为Normal或者Warning；<br>Values为多个的时候表示同时满足</li><li>Filter. Negative和Filter. Fuzzy没有使用</li></ol>
        # @type Filters: Array

        attr_accessor :Service, :TiProjectId, :ServiceId, :StartTime, :EndTime, :Limit, :Offset, :Order, :OrderField, :Filters

        def initialize(service=nil, tiprojectid=nil, serviceid=nil, starttime=nil, endtime=nil, limit=nil, offset=nil, order=nil, orderfield=nil, filters=nil)
          @Service = service
          @TiProjectId = tiprojectid
          @ServiceId = serviceid
          @StartTime = starttime
          @EndTime = endtime
          @Limit = limit
          @Offset = offset
          @Order = order
          @OrderField = orderfield
          @Filters = filters
        end

        def deserialize(params)
          @Service = params['Service']
          @TiProjectId = params['TiProjectId']
          @ServiceId = params['ServiceId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Order = params['Order']
          @OrderField = params['OrderField']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
        end
      end

      # DescribeEvents返回参数结构体
      class DescribeEventsResponse < TencentCloud::Common::AbstractModel
        # @param Events: <p>事件的列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Events: Array
        # @param TotalCount: <p>此次查询的事件的个数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Events, :TotalCount, :RequestId

        def initialize(events=nil, totalcount=nil, requestid=nil)
          @Events = events
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Events'].nil?
            @Events = []
            params['Events'].each do |i|
              event_tmp = Event.new
              event_tmp.deserialize(i)
              @Events << event_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeExport请求参数结构体
      class DescribeExportRequest < TencentCloud::Common::AbstractModel
        # @param ExportId: <p>日志下载任务的ID</p>
        # @type ExportId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :ExportId, :TiProjectId

        def initialize(exportid=nil, tiprojectid=nil)
          @ExportId = exportid
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @ExportId = params['ExportId']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeExport返回参数结构体
      class DescribeExportResponse < TencentCloud::Common::AbstractModel
        # @param ExportId: <p>日志下载任务的ID</p>
        # @type ExportId: String
        # @param FileName: <p>日志下载文件名</p>
        # @type FileName: String
        # @param CosPath: <p>日志导出路径,有效期一个小时，请尽快使用该路径下载。</p>
        # @type CosPath: String
        # @param CreateTime: <p>下载任务创建时间</p>
        # @type CreateTime: String
        # @param FileSize: <p>日志文件大小</p>
        # @type FileSize: String
        # @param Status: <p>日志下载状态。Processing:导出正在进行中，Completed:导出完成，Failed:导出失败，Expired:日志导出已过期(三天有效期), Queuing 排队中</p>
        # @type Status: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ExportId, :FileName, :CosPath, :CreateTime, :FileSize, :Status, :RequestId

        def initialize(exportid=nil, filename=nil, cospath=nil, createtime=nil, filesize=nil, status=nil, requestid=nil)
          @ExportId = exportid
          @FileName = filename
          @CosPath = cospath
          @CreateTime = createtime
          @FileSize = filesize
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @ExportId = params['ExportId']
          @FileName = params['FileName']
          @CosPath = params['CosPath']
          @CreateTime = params['CreateTime']
          @FileSize = params['FileSize']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DescribeInferTemplates请求参数结构体
      class DescribeInferTemplatesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeInferTemplates返回参数结构体
      class DescribeInferTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param FrameworkTemplates: 模板列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkTemplates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FrameworkTemplates, :RequestId

        def initialize(frameworktemplates=nil, requestid=nil)
          @FrameworkTemplates = frameworktemplates
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['FrameworkTemplates'].nil?
            @FrameworkTemplates = []
            params['FrameworkTemplates'].each do |i|
              infertemplategroup_tmp = InferTemplateGroup.new
              infertemplategroup_tmp.deserialize(i)
              @FrameworkTemplates << infertemplategroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogs请求参数结构体
      class DescribeLogsRequest < TencentCloud::Common::AbstractModel
        # @param Service: <p>服务类型，TRAIN为任务式建模, NOTEBOOK为Notebook, INFER为在线服务, BATCH为批量预测<br>枚举值：</p><ul><li>TRAIN</li><li>NOTEBOOK</li><li>INFER</li><li>BATCH</li></ul>
        # @type Service: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param StartTime: <p>日志查询开始时间（RFC3339格式的时间字符串），默认值为当前时间的前一个小时</p>
        # @type StartTime: String
        # @param EndTime: <p>日志查询结束时间（RFC3339格式的时间字符串），默认值为当前时间</p>
        # @type EndTime: String
        # @param Limit: <p>日志查询条数，默认值100，最大值1000</p>
        # @type Limit: Integer
        # @param ServiceId: <p>服务ID，和Service参数对应，不同Service的服务ID获取方式不同，具体如下：</p><ul><li>Service类型为TRAIN：<br>调用<a href="/document/product/851/75089">DescribeTrainingTask接口</a>查询训练任务详情，ServiceId为接口返回值中Response.TrainingTaskDetail.LatestInstanceId</li><li>Service类型为NOTEBOOK：<br>调用<a href="/document/product/851/95662">DescribeNotebook接口</a>查询Notebook详情，ServiceId为接口返回值中Response.NotebookDetail.PodName</li><li>Service类型为INFER：<br>调用<a href="/document/product/851/82285">DescribeModelServiceGroup接口</a>查询服务组详情，ServiceId为接口返回值中Response.ServiceGroup.Services.ServiceId</li><li>Service类型为BATCH：<br>调用<a href="/document/product/851/80180">DescribeBatchTask接口</a>查询跑批任务详情，ServiceId为接口返回值中Response.BatchTaskDetail.LatestInstanceId</li></ul>
        # @type ServiceId: String
        # @param PodName: <p>Pod的名称，即需要查询服务对应的Pod，和Service参数对应，不同Service的PodName获取方式不同，具体如下：</p><ul><li>Service类型为TRAIN：<br>调用<a href="/document/product/851/75088">DescribeTrainingTaskPods接口</a>查询训练任务pod列表，PodName为接口返回值中Response.PodNames</li><li>Service类型为NOTEBOOK：<br>调用<a href="/document/product/851/95662">DescribeNotebook接口</a>查询Notebook详情，PodName为接口返回值中Response.NotebookDetail.PodName</li><li>Service类型为INFER：<br>调用<a href="/document/product/851/82287">DescribeModelService接口</a>查询单个服务详情，PodName为接口返回值中Response.Service.ServiceInfo.PodInfos</li><li>Service类型为BATCH：<br>调用<a href="/document/product/851/80180">DescribeBatchTask接口</a>查询跑批任务详情，PodName为接口返回值中Response.BatchTaskDetail. PodList<br>注：支持结尾通配符*</li></ul>
        # @type PodName: String
        # @param Order: <p>排序方向（可选值为ASC, DESC ），默认为DESC</p>
        # @type Order: String
        # @param OrderField: <p>按哪个字段排序（可选值为Timestamp），默认值为Timestamp</p>
        # @type OrderField: String
        # @param Context: <p>日志查询上下文，查询下一页的时候需要回传这个字段，该字段来自本接口的返回</p>
        # @type Context: String
        # @param Filters: <p>过滤条件<br>注意: </p><ol><li>Filter.Name：目前只支持Key（也就是按关键字过滤日志）</li><li>Filter.Values：表示过滤日志的关键字；Values为多个的时候表示同时满足</li><li>Filter. Negative和Filter. Fuzzy没有使用</li></ol>
        # @type Filters: Array
        # @param Offset: <p>使用OFFSET分页查询时，指定返回的数据偏移量，默认为0</p>
        # @type Offset: Integer
        # @param LogStream: <p>日志类别</p><p>枚举值：</p><ul><li>stdout： stdout</li><li>stderr： stderr</li></ul><p>默认值：&quot;&quot;</p>
        # @type LogStream: String

        attr_accessor :Service, :TiProjectId, :StartTime, :EndTime, :Limit, :ServiceId, :PodName, :Order, :OrderField, :Context, :Filters, :Offset, :LogStream

        def initialize(service=nil, tiprojectid=nil, starttime=nil, endtime=nil, limit=nil, serviceid=nil, podname=nil, order=nil, orderfield=nil, context=nil, filters=nil, offset=nil, logstream=nil)
          @Service = service
          @TiProjectId = tiprojectid
          @StartTime = starttime
          @EndTime = endtime
          @Limit = limit
          @ServiceId = serviceid
          @PodName = podname
          @Order = order
          @OrderField = orderfield
          @Context = context
          @Filters = filters
          @Offset = offset
          @LogStream = logstream
        end

        def deserialize(params)
          @Service = params['Service']
          @TiProjectId = params['TiProjectId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Limit = params['Limit']
          @ServiceId = params['ServiceId']
          @PodName = params['PodName']
          @Order = params['Order']
          @OrderField = params['OrderField']
          @Context = params['Context']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @LogStream = params['LogStream']
        end
      end

      # DescribeLogs返回参数结构体
      class DescribeLogsResponse < TencentCloud::Common::AbstractModel
        # @param Context: <p>分页的游标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Context: String
        # @param Content: <p>日志数组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Context, :Content, :RequestId

        def initialize(context=nil, content=nil, requestid=nil)
          @Context = context
          @Content = content
          @RequestId = requestid
        end

        def deserialize(params)
          @Context = params['Context']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              logidentity_tmp = LogIdentity.new
              logidentity_tmp.deserialize(i)
              @Content << logidentity_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelAccelerateTask请求参数结构体
      class DescribeModelAccelerateTaskRequest < TencentCloud::Common::AbstractModel
        # @param ModelAccTaskId: <p>模型加速任务ID</p>
        # @type ModelAccTaskId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :ModelAccTaskId, :TiProjectId

        def initialize(modelacctaskid=nil, tiprojectid=nil)
          @ModelAccTaskId = modelacctaskid
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @ModelAccTaskId = params['ModelAccTaskId']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeModelAccelerateTask返回参数结构体
      class DescribeModelAccelerateTaskResponse < TencentCloud::Common::AbstractModel
        # @param ModelAccelerateTask: <p>模型加速任务详情</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelAccelerateTask: :class:`Tencentcloud::Tione.v20211111.models.ModelAccelerateTask`
        # @param ModelAccRuntimeInSecond: <p>模型加速时长，单位s</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelAccRuntimeInSecond: Integer
        # @param ModelAccStartTime: <p>模型加速任务开始时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelAccStartTime: String
        # @param ModelAccEndTime: <p>模型加速任务结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelAccEndTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModelAccelerateTask, :ModelAccRuntimeInSecond, :ModelAccStartTime, :ModelAccEndTime, :RequestId

        def initialize(modelacceleratetask=nil, modelaccruntimeinsecond=nil, modelaccstarttime=nil, modelaccendtime=nil, requestid=nil)
          @ModelAccelerateTask = modelacceleratetask
          @ModelAccRuntimeInSecond = modelaccruntimeinsecond
          @ModelAccStartTime = modelaccstarttime
          @ModelAccEndTime = modelaccendtime
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ModelAccelerateTask'].nil?
            @ModelAccelerateTask = ModelAccelerateTask.new
            @ModelAccelerateTask.deserialize(params['ModelAccelerateTask'])
          end
          @ModelAccRuntimeInSecond = params['ModelAccRuntimeInSecond']
          @ModelAccStartTime = params['ModelAccStartTime']
          @ModelAccEndTime = params['ModelAccEndTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelAccelerateVersions请求参数结构体
      class DescribeModelAccelerateVersionsRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: 过滤条件
        #     Filter.Name: 枚举值: ModelJobName (任务名称)|TrainingModelVersionId (模型版本id)
        #     Filter.Values: 当长度为1时，支持模糊查询; 不为1时，精确查询
        # 每次请求的Filters的上限为10，Filter.Values的上限为100
        # @type Filters: Array
        # @param OrderField: 排序字段; 枚举值: CreateTime (创建时间) ；默认CreateTime
        # @type OrderField: String
        # @param Order: 排序方向; 枚举值: ASC | DESC；默认DESC
        # @type Order: String
        # @param Offset: 分页查询起始位置，如：Limit为100，第一页Offset为0，第二页Offset为100...即每页左边为闭区间; 默认0
        # @type Offset: Integer
        # @param Limit: 分页查询每页大小，最大20000; 默认10
        # @type Limit: Integer
        # @param TrainingModelId: 模型ID
        # @type TrainingModelId: String

        attr_accessor :TiProjectId, :Filters, :OrderField, :Order, :Offset, :Limit, :TrainingModelId

        def initialize(tiprojectid=nil, filters=nil, orderfield=nil, order=nil, offset=nil, limit=nil, trainingmodelid=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @OrderField = orderfield
          @Order = order
          @Offset = offset
          @Limit = limit
          @TrainingModelId = trainingmodelid
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @OrderField = params['OrderField']
          @Order = params['Order']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @TrainingModelId = params['TrainingModelId']
        end
      end

      # DescribeModelAccelerateVersions返回参数结构体
      class DescribeModelAccelerateVersionsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 优化模型总数； 注意接口是分页拉取的，total是指优化模型节点总数，不是本次返回中ModelAccelerateVersions数组的大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param ModelAccelerateVersions: 优化模型列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelAccelerateVersions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ModelAccelerateVersions, :RequestId

        def initialize(totalcount=nil, modelaccelerateversions=nil, requestid=nil)
          @TotalCount = totalcount
          @ModelAccelerateVersions = modelaccelerateversions
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ModelAccelerateVersions'].nil?
            @ModelAccelerateVersions = []
            params['ModelAccelerateVersions'].each do |i|
              modelaccelerateversion_tmp = ModelAccelerateVersion.new
              modelaccelerateversion_tmp.deserialize(i)
              @ModelAccelerateVersions << modelaccelerateversion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelServiceCallInfo请求参数结构体
      class DescribeModelServiceCallInfoRequest < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: 服务组id
        # @type ServiceGroupId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ServiceCategory: 服务分类
        # @type ServiceCategory: String

        attr_accessor :ServiceGroupId, :TiProjectId, :ServiceCategory
        extend Gem::Deprecate
        deprecate :ServiceCategory, :none, 2026, 12
        deprecate :ServiceCategory=, :none, 2026, 12

        def initialize(servicegroupid=nil, tiprojectid=nil, servicecategory=nil)
          @ServiceGroupId = servicegroupid
          @TiProjectId = tiprojectid
          @ServiceCategory = servicecategory
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @TiProjectId = params['TiProjectId']
          @ServiceCategory = params['ServiceCategory']
        end
      end

      # DescribeModelServiceCallInfo返回参数结构体
      class DescribeModelServiceCallInfoResponse < TencentCloud::Common::AbstractModel
        # @param ServiceCallInfo: 服务调用信息
        # @type ServiceCallInfo: :class:`Tencentcloud::Tione.v20211111.models.ServiceCallInfo`
        # @param InferGatewayCallInfo: 升级网关调用信息
        # @type InferGatewayCallInfo: :class:`Tencentcloud::Tione.v20211111.models.InferGatewayCallInfo`
        # @param DefaultNginxGatewayCallInfo: 默认nginx网关的调用信息
        # @type DefaultNginxGatewayCallInfo: :class:`Tencentcloud::Tione.v20211111.models.DefaultNginxGatewayCallInfo`
        # @param TJCallInfo: 太极服务的调用信息
        # @type TJCallInfo: :class:`Tencentcloud::Tione.v20211111.models.TJCallInfo`
        # @param IntranetCallInfo: 内网调用信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntranetCallInfo: :class:`Tencentcloud::Tione.v20211111.models.IntranetCallInfo`
        # @param ServiceCallInfoV2: 基于新网关的服务调用信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceCallInfoV2: :class:`Tencentcloud::Tione.v20211111.models.ServiceCallInfoV2`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ServiceCallInfo, :InferGatewayCallInfo, :DefaultNginxGatewayCallInfo, :TJCallInfo, :IntranetCallInfo, :ServiceCallInfoV2, :RequestId

        def initialize(servicecallinfo=nil, infergatewaycallinfo=nil, defaultnginxgatewaycallinfo=nil, tjcallinfo=nil, intranetcallinfo=nil, servicecallinfov2=nil, requestid=nil)
          @ServiceCallInfo = servicecallinfo
          @InferGatewayCallInfo = infergatewaycallinfo
          @DefaultNginxGatewayCallInfo = defaultnginxgatewaycallinfo
          @TJCallInfo = tjcallinfo
          @IntranetCallInfo = intranetcallinfo
          @ServiceCallInfoV2 = servicecallinfov2
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ServiceCallInfo'].nil?
            @ServiceCallInfo = ServiceCallInfo.new
            @ServiceCallInfo.deserialize(params['ServiceCallInfo'])
          end
          unless params['InferGatewayCallInfo'].nil?
            @InferGatewayCallInfo = InferGatewayCallInfo.new
            @InferGatewayCallInfo.deserialize(params['InferGatewayCallInfo'])
          end
          unless params['DefaultNginxGatewayCallInfo'].nil?
            @DefaultNginxGatewayCallInfo = DefaultNginxGatewayCallInfo.new
            @DefaultNginxGatewayCallInfo.deserialize(params['DefaultNginxGatewayCallInfo'])
          end
          unless params['TJCallInfo'].nil?
            @TJCallInfo = TJCallInfo.new
            @TJCallInfo.deserialize(params['TJCallInfo'])
          end
          unless params['IntranetCallInfo'].nil?
            @IntranetCallInfo = IntranetCallInfo.new
            @IntranetCallInfo.deserialize(params['IntranetCallInfo'])
          end
          unless params['ServiceCallInfoV2'].nil?
            @ServiceCallInfoV2 = ServiceCallInfoV2.new
            @ServiceCallInfoV2.deserialize(params['ServiceCallInfoV2'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelServiceGroup请求参数结构体
      class DescribeModelServiceGroupRequest < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: 服务组ID
        # @type ServiceGroupId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ServiceCategory: 服务分类
        # @type ServiceCategory: String

        attr_accessor :ServiceGroupId, :TiProjectId, :ServiceCategory
        extend Gem::Deprecate
        deprecate :ServiceCategory, :none, 2026, 12
        deprecate :ServiceCategory=, :none, 2026, 12

        def initialize(servicegroupid=nil, tiprojectid=nil, servicecategory=nil)
          @ServiceGroupId = servicegroupid
          @TiProjectId = tiprojectid
          @ServiceCategory = servicecategory
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @TiProjectId = params['TiProjectId']
          @ServiceCategory = params['ServiceCategory']
        end
      end

      # DescribeModelServiceGroup返回参数结构体
      class DescribeModelServiceGroupResponse < TencentCloud::Common::AbstractModel
        # @param ServiceGroup: 服务组信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceGroup: :class:`Tencentcloud::Tione.v20211111.models.ServiceGroup`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ServiceGroup, :RequestId

        def initialize(servicegroup=nil, requestid=nil)
          @ServiceGroup = servicegroup
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ServiceGroup'].nil?
            @ServiceGroup = ServiceGroup.new
            @ServiceGroup.deserialize(params['ServiceGroup'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelServiceGroups请求参数结构体
      class DescribeModelServiceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Offset: <p>偏移量，默认为0</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认为20，最大值为100</p>
        # @type Limit: Integer
        # @param Order: <p>输出列表的排列顺序。取值范围：ASC：升序排列 DESC：降序排列</p>
        # @type Order: String
        # @param OrderField: <p>排序的依据字段， 取值范围 &quot;CreateTime&quot; &quot;UpdateTime&quot;</p>
        # @type OrderField: String
        # @param Filters: <p>分页参数，支持的分页过滤Name包括：<br>[&quot;ClusterId&quot;, &quot;ServiceId&quot;, &quot;ServiceGroupName&quot;, &quot;ServiceGroupId&quot;,&quot;Status&quot;,&quot;CreatedBy&quot;,&quot;ModelVersionId&quot;]</p>
        # @type Filters: Array
        # @param TagFilters: <p>标签过滤参数</p>
        # @type TagFilters: Array
        # @param ServiceCategory: <p>服务分类</p>
        # @type ServiceCategory: String

        attr_accessor :TiProjectId, :Offset, :Limit, :Order, :OrderField, :Filters, :TagFilters, :ServiceCategory
        extend Gem::Deprecate
        deprecate :ServiceCategory, :none, 2026, 12
        deprecate :ServiceCategory=, :none, 2026, 12

        def initialize(tiprojectid=nil, offset=nil, limit=nil, order=nil, orderfield=nil, filters=nil, tagfilters=nil, servicecategory=nil)
          @TiProjectId = tiprojectid
          @Offset = offset
          @Limit = limit
          @Order = order
          @OrderField = orderfield
          @Filters = filters
          @TagFilters = tagfilters
          @ServiceCategory = servicecategory
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Order = params['Order']
          @OrderField = params['OrderField']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          @ServiceCategory = params['ServiceCategory']
        end
      end

      # DescribeModelServiceGroups返回参数结构体
      class DescribeModelServiceGroupsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>推理服务组数量。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param ServiceGroups: <p>服务组信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceGroups: Array
        # @param GlobalTotalCount: <p>当前uin和region下全量服务组数量</p>
        # @type GlobalTotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ServiceGroups, :GlobalTotalCount, :RequestId

        def initialize(totalcount=nil, servicegroups=nil, globaltotalcount=nil, requestid=nil)
          @TotalCount = totalcount
          @ServiceGroups = servicegroups
          @GlobalTotalCount = globaltotalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ServiceGroups'].nil?
            @ServiceGroups = []
            params['ServiceGroups'].each do |i|
              servicegroup_tmp = ServiceGroup.new
              servicegroup_tmp.deserialize(i)
              @ServiceGroups << servicegroup_tmp
            end
          end
          @GlobalTotalCount = params['GlobalTotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelServiceHotUpdated请求参数结构体
      class DescribeModelServiceHotUpdatedRequest < TencentCloud::Common::AbstractModel
        # @param ImageInfo: 镜像信息，配置服务运行所需的镜像地址等信息
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param ModelInfo: 模型信息，需要挂载模型时填写
        # @type ModelInfo: :class:`Tencentcloud::Tione.v20211111.models.ModelInfo`
        # @param VolumeMount: 挂载信息
        # @type VolumeMount: :class:`Tencentcloud::Tione.v20211111.models.VolumeMount`

        attr_accessor :ImageInfo, :ModelInfo, :VolumeMount

        def initialize(imageinfo=nil, modelinfo=nil, volumemount=nil)
          @ImageInfo = imageinfo
          @ModelInfo = modelinfo
          @VolumeMount = volumemount
        end

        def deserialize(params)
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          unless params['ModelInfo'].nil?
            @ModelInfo = ModelInfo.new
            @ModelInfo.deserialize(params['ModelInfo'])
          end
          unless params['VolumeMount'].nil?
            @VolumeMount = VolumeMount.new
            @VolumeMount.deserialize(params['VolumeMount'])
          end
        end
      end

      # DescribeModelServiceHotUpdated返回参数结构体
      class DescribeModelServiceHotUpdatedResponse < TencentCloud::Common::AbstractModel
        # @param ModelTurboFlag: 模型加速标志位.Allowed 允许模型加速. Forbidden 禁止模型加速
        # @type ModelTurboFlag: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModelTurboFlag, :RequestId

        def initialize(modelturboflag=nil, requestid=nil)
          @ModelTurboFlag = modelturboflag
          @RequestId = requestid
        end

        def deserialize(params)
          @ModelTurboFlag = params['ModelTurboFlag']
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelService请求参数结构体
      class DescribeModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: 服务id
        # @type ServiceId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ServiceCategory: 服务分类
        # @type ServiceCategory: String

        attr_accessor :ServiceId, :TiProjectId, :ServiceCategory
        extend Gem::Deprecate
        deprecate :ServiceCategory, :none, 2026, 12
        deprecate :ServiceCategory=, :none, 2026, 12

        def initialize(serviceid=nil, tiprojectid=nil, servicecategory=nil)
          @ServiceId = serviceid
          @TiProjectId = tiprojectid
          @ServiceCategory = servicecategory
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @TiProjectId = params['TiProjectId']
          @ServiceCategory = params['ServiceCategory']
        end
      end

      # DescribeModelService返回参数结构体
      class DescribeModelServiceResponse < TencentCloud::Common::AbstractModel
        # @param Service: 服务信息
        # @type Service: :class:`Tencentcloud::Tione.v20211111.models.Service`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Service, :RequestId

        def initialize(service=nil, requestid=nil)
          @Service = service
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Service'].nil?
            @Service = Service.new
            @Service.deserialize(params['Service'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMountInstance请求参数结构体
      class DescribeMountInstanceRequest < TencentCloud::Common::AbstractModel
        # @param Type: 数据源类型英文名
        # @type Type: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param StorageId: 存储实例ID
        # @type StorageId: String

        attr_accessor :Type, :TiProjectId, :StorageId

        def initialize(type=nil, tiprojectid=nil, storageid=nil)
          @Type = type
          @TiProjectId = tiprojectid
          @StorageId = storageid
        end

        def deserialize(params)
          @Type = params['Type']
          @TiProjectId = params['TiProjectId']
          @StorageId = params['StorageId']
        end
      end

      # DescribeMountInstance返回参数结构体
      class DescribeMountInstanceResponse < TencentCloud::Common::AbstractModel
        # @param MountInstance: 挂载的实例详情
        # @type MountInstance: :class:`Tencentcloud::Tione.v20211111.models.MountInstanceInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MountInstance, :RequestId

        def initialize(mountinstance=nil, requestid=nil)
          @MountInstance = mountinstance
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MountInstance'].nil?
            @MountInstance = MountInstanceInfo.new
            @MountInstance.deserialize(params['MountInstance'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMountInstances请求参数结构体
      class DescribeMountInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Type: 数据源类型英文名
        # @type Type: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer

        attr_accessor :Type, :TiProjectId, :Offset, :Limit

        def initialize(type=nil, tiprojectid=nil, offset=nil, limit=nil)
          @Type = type
          @TiProjectId = tiprojectid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @Type = params['Type']
          @TiProjectId = params['TiProjectId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeMountInstances返回参数结构体
      class DescribeMountInstancesResponse < TencentCloud::Common::AbstractModel
        # @param MountInstances: 挂载的实例列表
        # @type MountInstances: Array
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MountInstances, :TotalCount, :RequestId

        def initialize(mountinstances=nil, totalcount=nil, requestid=nil)
          @MountInstances = mountinstances
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MountInstances'].nil?
            @MountInstances = []
            params['MountInstances'].each do |i|
              mountinstanceinfo_tmp = MountInstanceInfo.new
              mountinstanceinfo_tmp.deserialize(i)
              @MountInstances << mountinstanceinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMountLimits请求参数结构体
      class DescribeMountLimitsRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: 过滤条件
        # @type Filters: Array
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 分页大小
        # @type Limit: Integer
        # @param Order: 输出列表的排列顺序。取值范围：ASC：升序排列 DESC：降序排列
        # @type Order: String
        # @param OrderField: 排序的依据字段
        # @type OrderField: String

        attr_accessor :TiProjectId, :Filters, :Offset, :Limit, :Order, :OrderField

        def initialize(tiprojectid=nil, filters=nil, offset=nil, limit=nil, order=nil, orderfield=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @Order = order
          @OrderField = orderfield
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Order = params['Order']
          @OrderField = params['OrderField']
        end
      end

      # DescribeMountLimits返回参数结构体
      class DescribeMountLimitsResponse < TencentCloud::Common::AbstractModel
        # @param MountLimits: 挂载限制列表
        # @type MountLimits: Array
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MountLimits, :TotalCount, :RequestId

        def initialize(mountlimits=nil, totalcount=nil, requestid=nil)
          @MountLimits = mountlimits
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MountLimits'].nil?
            @MountLimits = []
            params['MountLimits'].each do |i|
              mountlimitinfo_tmp = MountLimitInfo.new
              mountlimitinfo_tmp.deserialize(i)
              @MountLimits << mountlimitinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNotebook请求参数结构体
      class DescribeNotebookRequest < TencentCloud::Common::AbstractModel
        # @param Id: notebook id
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Id, :TiProjectId

        def initialize(id=nil, tiprojectid=nil)
          @Id = id
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeNotebook返回参数结构体
      class DescribeNotebookResponse < TencentCloud::Common::AbstractModel
        # @param NotebookDetail: 详情
        # @type NotebookDetail: :class:`Tencentcloud::Tione.v20211111.models.NotebookDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NotebookDetail, :RequestId

        def initialize(notebookdetail=nil, requestid=nil)
          @NotebookDetail = notebookdetail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NotebookDetail'].nil?
            @NotebookDetail = NotebookDetail.new
            @NotebookDetail.deserialize(params['NotebookDetail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNotebooks请求参数结构体
      class DescribeNotebooksRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Offset: <p>偏移量，默认为0</p>
        # @type Offset: Integer
        # @param Limit: <p>每页返回的实例数，默认为 10，最小值 0，最大值 100</p>
        # @type Limit: Integer
        # @param Order: <p>输出列表的排列顺序。取值范围：ASC：升序排列 DESC：降序排列。默认为DESC</p>
        # @type Order: String
        # @param OrderField: <p>根据哪个字段排序，如：CreateTime、UpdateTime，默认为UpdateTime</p>
        # @type OrderField: String
        # @param Filters: <p>过滤器，eg：[{ &quot;Name&quot;: &quot;Id&quot;, &quot;Values&quot;: [&quot;nb-123456789&quot;] }]</p><p>取值范围<br>Name（名称）：notebook1<br>Id（notebook ID）：nb-123456789<br>Status（状态）：Starting / Running / Stopped / Stopping / Failed / SubmitFailed<br>Creator（创建者 uin）：100014761913<br>ChargeType（计费类型）：PREPAID（预付费）/ POSTPAID_BY_HOUR（后付费）<br>ChargeStatus（计费状态）：NOT_BILLING（未开始计费）/ BILLING（计费中）/ BILLING_STORAGE（存储计费中）/ARREARS_STOP（欠费停止）<br>DefaultCodeRepoId（默认代码仓库ID）：cr-123456789<br>AdditionalCodeRepoId（关联代码仓库ID）：cr-123456789<br>LifecycleScriptId（生命周期ID）：ls-12312312311312</p>
        # @type Filters: Array
        # @param TagFilters: <p>标签过滤器，eg：[{ &quot;TagKey&quot;: &quot;TagKeyA&quot;, &quot;TagValue&quot;: [&quot;TagValueA&quot;] }]</p>
        # @type TagFilters: Array

        attr_accessor :TiProjectId, :Offset, :Limit, :Order, :OrderField, :Filters, :TagFilters

        def initialize(tiprojectid=nil, offset=nil, limit=nil, order=nil, orderfield=nil, filters=nil, tagfilters=nil)
          @TiProjectId = tiprojectid
          @Offset = offset
          @Limit = limit
          @Order = order
          @OrderField = orderfield
          @Filters = filters
          @TagFilters = tagfilters
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Order = params['Order']
          @OrderField = params['OrderField']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
        end
      end

      # DescribeNotebooks返回参数结构体
      class DescribeNotebooksResponse < TencentCloud::Common::AbstractModel
        # @param NotebookSet: <p>notebook详情</p>
        # @type NotebookSet: Array
        # @param TotalCount: <p>总条数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NotebookSet, :TotalCount, :RequestId

        def initialize(notebookset=nil, totalcount=nil, requestid=nil)
          @NotebookSet = notebookset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NotebookSet'].nil?
            @NotebookSet = []
            params['NotebookSet'].each do |i|
              notebooksetitem_tmp = NotebookSetItem.new
              notebooksetitem_tmp.deserialize(i)
              @NotebookSet << notebooksetitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribePlatformImages请求参数结构体
      class DescribePlatformImagesRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: 过滤器,  Name支持ImageId/ImageName/SupportDataPipeline/AllowSaveAllContent/ImageRange，其中ImageRange支持枚举值Train,Inference,Notebook
        # @type Filters: Array
        # @param Offset: 偏移信息
        # @type Offset: Integer
        # @param Limit: 返回数量, 默认100
        # @type Limit: Integer

        attr_accessor :TiProjectId, :Filters, :Offset, :Limit

        def initialize(tiprojectid=nil, filters=nil, offset=nil, limit=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribePlatformImages返回参数结构体
      class DescribePlatformImagesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 数量
        # @type TotalCount: Integer
        # @param PlatformImageInfos: 镜像列表
        # @type PlatformImageInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :PlatformImageInfos, :RequestId

        def initialize(totalcount=nil, platformimageinfos=nil, requestid=nil)
          @TotalCount = totalcount
          @PlatformImageInfos = platformimageinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['PlatformImageInfos'].nil?
            @PlatformImageInfos = []
            params['PlatformImageInfos'].each do |i|
              platformimageinfo_tmp = PlatformImageInfo.new
              platformimageinfo_tmp.deserialize(i)
              @PlatformImageInfos << platformimageinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePresetImageList请求参数结构体
      class DescribePresetImageListRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: <p>业务过滤表达式</p>
        # @type Filters: Array
        # @param Offset: <p>分页排序</p>
        # @type Offset: Integer
        # @param Limit: <p>单页大小</p>
        # @type Limit: Integer
        # @param OrderField: <p>排序字段</p>
        # @type OrderField: Array
        # @param Order: <p>对应字段的排序方式</p>
        # @type Order: Array

        attr_accessor :TiProjectId, :Filters, :Offset, :Limit, :OrderField, :Order

        def initialize(tiprojectid=nil, filters=nil, offset=nil, limit=nil, orderfield=nil, order=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @OrderField = orderfield
          @Order = order
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderField = params['OrderField']
          @Order = params['Order']
        end
      end

      # DescribePresetImageList返回参数结构体
      class DescribePresetImageListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>记录总数</p>
        # @type TotalCount: Integer
        # @param PresetImageList: <p>镜像列表</p>
        # @type PresetImageList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :PresetImageList, :RequestId

        def initialize(totalcount=nil, presetimagelist=nil, requestid=nil)
          @TotalCount = totalcount
          @PresetImageList = presetimagelist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['PresetImageList'].nil?
            @PresetImageList = []
            params['PresetImageList'].each do |i|
              presetimageinfo_tmp = PresetImageInfo.new
              presetimageinfo_tmp.deserialize(i)
              @PresetImageList << presetimageinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePublicAlgoVersionList请求参数结构体
      class DescribePublicAlgoVersionListRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: 过滤器
        # @type Filters: Array
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Limit: 返回记录条数，默认10
        # @type Limit: Integer
        # @param NeedsAggregate: 是否需要聚合
        # @type NeedsAggregate: Boolean

        attr_accessor :TiProjectId, :Filters, :Offset, :Limit, :NeedsAggregate

        def initialize(tiprojectid=nil, filters=nil, offset=nil, limit=nil, needsaggregate=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @NeedsAggregate = needsaggregate
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @NeedsAggregate = params['NeedsAggregate']
        end
      end

      # DescribePublicAlgoVersionList返回参数结构体
      class DescribePublicAlgoVersionListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 算法版本数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param PublicAlgoVersions: 公共算法版本列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicAlgoVersions: Array
        # @param AggregatePublicAlgoVersions: 聚合后的公共算法版本列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AggregatePublicAlgoVersions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :PublicAlgoVersions, :AggregatePublicAlgoVersions, :RequestId

        def initialize(totalcount=nil, publicalgoversions=nil, aggregatepublicalgoversions=nil, requestid=nil)
          @TotalCount = totalcount
          @PublicAlgoVersions = publicalgoversions
          @AggregatePublicAlgoVersions = aggregatepublicalgoversions
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['PublicAlgoVersions'].nil?
            @PublicAlgoVersions = []
            params['PublicAlgoVersions'].each do |i|
              publicalgoversion_tmp = PublicAlgoVersion.new
              publicalgoversion_tmp.deserialize(i)
              @PublicAlgoVersions << publicalgoversion_tmp
            end
          end
          unless params['AggregatePublicAlgoVersions'].nil?
            @AggregatePublicAlgoVersions = []
            params['AggregatePublicAlgoVersions'].each do |i|
              aggregatepublicalgoversion_tmp = AggregatePublicAlgoVersion.new
              aggregatepublicalgoversion_tmp.deserialize(i)
              @AggregatePublicAlgoVersions << aggregatepublicalgoversion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRole请求参数结构体
      class DescribeRoleRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param RoleId: <p>角色ID</p>
        # @type RoleId: String
        # @param ResourceType: <p>资源类型</p>
        # @type ResourceType: String
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param Limit: <p>分页数量</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件</p>
        # @type Filters: Array

        attr_accessor :TiProjectId, :RoleId, :ResourceType, :Offset, :Limit, :Filters

        def initialize(tiprojectid=nil, roleid=nil, resourcetype=nil, offset=nil, limit=nil, filters=nil)
          @TiProjectId = tiprojectid
          @RoleId = roleid
          @ResourceType = resourcetype
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @RoleId = params['RoleId']
          @ResourceType = params['ResourceType']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
        end
      end

      # DescribeRole返回参数结构体
      class DescribeRoleResponse < TencentCloud::Common::AbstractModel
        # @param RoleId: <p>角色ID</p>
        # @type RoleId: String
        # @param RoleName: <p>角色名称</p>
        # @type RoleName: String
        # @param RoleType: <p>角色类型</p>
        # @type RoleType: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param AccessRules: <p>权限规则列表</p>
        # @type AccessRules: Array
        # @param ResourcePermissions: <p>资源级权限列表</p>
        # @type ResourcePermissions: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RoleId, :RoleName, :RoleType, :Description, :CreateTime, :AccessRules, :ResourcePermissions, :TotalCount, :RequestId

        def initialize(roleid=nil, rolename=nil, roletype=nil, description=nil, createtime=nil, accessrules=nil, resourcepermissions=nil, totalcount=nil, requestid=nil)
          @RoleId = roleid
          @RoleName = rolename
          @RoleType = roletype
          @Description = description
          @CreateTime = createtime
          @AccessRules = accessrules
          @ResourcePermissions = resourcepermissions
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @RoleId = params['RoleId']
          @RoleName = params['RoleName']
          @RoleType = params['RoleType']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          unless params['AccessRules'].nil?
            @AccessRules = []
            params['AccessRules'].each do |i|
              accessrule_tmp = AccessRule.new
              accessrule_tmp.deserialize(i)
              @AccessRules << accessrule_tmp
            end
          end
          unless params['ResourcePermissions'].nil?
            @ResourcePermissions = []
            params['ResourcePermissions'].each do |i|
              resourcepermission_tmp = ResourcePermission.new
              resourcepermission_tmp.deserialize(i)
              @ResourcePermissions << resourcepermission_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRoleUsers请求参数结构体
      class DescribeRoleUsersRequest < TencentCloud::Common::AbstractModel
        # @param RoleId: <p>角色ID</p>
        # @type RoleId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :RoleId, :TiProjectId

        def initialize(roleid=nil, tiprojectid=nil)
          @RoleId = roleid
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @RoleId = params['RoleId']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeRoleUsers返回参数结构体
      class DescribeRoleUsersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合过滤条件的用户总数</p>
        # @type TotalCount: Integer
        # @param Users: <p>用户列表</p>
        # @type Users: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Users, :RequestId

        def initialize(totalcount=nil, users=nil, requestid=nil)
          @TotalCount = totalcount
          @Users = users
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Users'].nil?
            @Users = []
            params['Users'].each do |i|
              userroleinfo_tmp = UserRoleInfo.new
              userroleinfo_tmp.deserialize(i)
              @Users << userroleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRoles请求参数结构体
      class DescribeRolesRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: <p>过滤条件</p>
        # @type Filters: Array
        # @param Offset: <p>偏移值</p>
        # @type Offset: Integer
        # @param Limit: <p>分页数量</p>
        # @type Limit: Integer
        # @param Order: <p>排序方式</p>
        # @type Order: String
        # @param OrderField: <p>排序字段</p>
        # @type OrderField: String
        # @param WithUserCount: <p>是否返回绑定的用户数</p>
        # @type WithUserCount: Boolean

        attr_accessor :TiProjectId, :Filters, :Offset, :Limit, :Order, :OrderField, :WithUserCount

        def initialize(tiprojectid=nil, filters=nil, offset=nil, limit=nil, order=nil, orderfield=nil, withusercount=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @Order = order
          @OrderField = orderfield
          @WithUserCount = withusercount
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Order = params['Order']
          @OrderField = params['OrderField']
          @WithUserCount = params['WithUserCount']
        end
      end

      # DescribeRoles返回参数结构体
      class DescribeRolesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param Roles: <p>角色列表</p>
        # @type Roles: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Roles, :RequestId

        def initialize(totalcount=nil, roles=nil, requestid=nil)
          @TotalCount = totalcount
          @Roles = roles
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Roles'].nil?
            @Roles = []
            params['Roles'].each do |i|
              roleinfo_tmp = RoleInfo.new
              roleinfo_tmp.deserialize(i)
              @Roles << roleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSubAccountLinuxUserInfos请求参数结构体
      class DescribeSubAccountLinuxUserInfosRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Offset: 分页偏移量（0 表示全量）
        # @type Offset: Integer
        # @param Limit: 每页数量（0 表示全量）
        # @type Limit: Integer
        # @param Filters: 过滤条件
        # @type Filters: Array

        attr_accessor :TiProjectId, :Offset, :Limit, :Filters

        def initialize(tiprojectid=nil, offset=nil, limit=nil, filters=nil)
          @TiProjectId = tiprojectid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
        end
      end

      # DescribeSubAccountLinuxUserInfos返回参数结构体
      class DescribeSubAccountLinuxUserInfosResponse < TencentCloud::Common::AbstractModel
        # @param SubAccountList: 子账号信息列表
        # @type SubAccountList: Array
        # @param TotalCount: 总数（配合分页使用）
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SubAccountList, :TotalCount, :RequestId

        def initialize(subaccountlist=nil, totalcount=nil, requestid=nil)
          @SubAccountList = subaccountlist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SubAccountList'].nil?
            @SubAccountList = []
            params['SubAccountList'].each do |i|
              subaccountinfo_tmp = SubAccountInfo.new
              subaccountinfo_tmp.deserialize(i)
              @SubAccountList << subaccountinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTrainingModelVersion请求参数结构体
      class DescribeTrainingModelVersionRequest < TencentCloud::Common::AbstractModel
        # @param TrainingModelVersionId: <p>模型版本ID</p>
        # @type TrainingModelVersionId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :TrainingModelVersionId, :TiProjectId

        def initialize(trainingmodelversionid=nil, tiprojectid=nil)
          @TrainingModelVersionId = trainingmodelversionid
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @TrainingModelVersionId = params['TrainingModelVersionId']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeTrainingModelVersion返回参数结构体
      class DescribeTrainingModelVersionResponse < TencentCloud::Common::AbstractModel
        # @param TrainingModelVersion: <p>模型版本</p>
        # @type TrainingModelVersion: :class:`Tencentcloud::Tione.v20211111.models.TrainingModelVersionDTO`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TrainingModelVersion, :RequestId

        def initialize(trainingmodelversion=nil, requestid=nil)
          @TrainingModelVersion = trainingmodelversion
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TrainingModelVersion'].nil?
            @TrainingModelVersion = TrainingModelVersionDTO.new
            @TrainingModelVersion.deserialize(params['TrainingModelVersion'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTrainingModelVersions请求参数结构体
      class DescribeTrainingModelVersionsRequest < TencentCloud::Common::AbstractModel
        # @param TrainingModelId: <p>模型ID</p>
        # @type TrainingModelId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: <p>过滤条件<br>Filter.Name: 枚举值:<br>    TrainingModelVersionId (模型版本ID)<br>    ModelVersionType (模型版本类型) 其值支持: NORMAL(通用) ACCELERATE (加速)<br>    ModelFormat（模型格式）其值Filter.Values支持：<br>TORCH_SCRIPT/PYTORCH/DETECTRON2/SAVED_MODEL/FROZEN_GRAPH/PMML<br>    AlgorithmFramework (算法框架) 其值Filter.Values支持：TENSORFLOW/PYTORCH/DETECTRON2<br>Filter.Values: 当长度为1时，支持模糊查询; 不为1时，精确查询<br>每次请求的Filters的上限为10，Filter.Values的上限为100</p>
        # @type Filters: Array

        attr_accessor :TrainingModelId, :TiProjectId, :Filters

        def initialize(trainingmodelid=nil, tiprojectid=nil, filters=nil)
          @TrainingModelId = trainingmodelid
          @TiProjectId = tiprojectid
          @Filters = filters
        end

        def deserialize(params)
          @TrainingModelId = params['TrainingModelId']
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
        end
      end

      # DescribeTrainingModelVersions返回参数结构体
      class DescribeTrainingModelVersionsResponse < TencentCloud::Common::AbstractModel
        # @param TrainingModelVersions: <p>模型版本列表</p>
        # @type TrainingModelVersions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TrainingModelVersions, :RequestId

        def initialize(trainingmodelversions=nil, requestid=nil)
          @TrainingModelVersions = trainingmodelversions
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TrainingModelVersions'].nil?
            @TrainingModelVersions = []
            params['TrainingModelVersions'].each do |i|
              trainingmodelversiondto_tmp = TrainingModelVersionDTO.new
              trainingmodelversiondto_tmp.deserialize(i)
              @TrainingModelVersions << trainingmodelversiondto_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTrainingTaskPodUrl请求参数结构体
      class DescribeTrainingTaskPodUrlRequest < TencentCloud::Common::AbstractModel
        # @param PodName: 任务实例名
        # @type PodName: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :PodName, :TiProjectId

        def initialize(podname=nil, tiprojectid=nil)
          @PodName = podname
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @PodName = params['PodName']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeTrainingTaskPodUrl返回参数结构体
      class DescribeTrainingTaskPodUrlResponse < TencentCloud::Common::AbstractModel
        # @param PodUrl: Pod登录URL
        # @type PodUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PodUrl, :RequestId

        def initialize(podurl=nil, requestid=nil)
          @PodUrl = podurl
          @RequestId = requestid
        end

        def deserialize(params)
          @PodUrl = params['PodUrl']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTrainingTaskPods请求参数结构体
      class DescribeTrainingTaskPodsRequest < TencentCloud::Common::AbstractModel
        # @param Id: 训练任务ID
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Id, :TiProjectId

        def initialize(id=nil, tiprojectid=nil)
          @Id = id
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeTrainingTaskPods返回参数结构体
      class DescribeTrainingTaskPodsResponse < TencentCloud::Common::AbstractModel
        # @param PodNames: pod名称列表
        # @type PodNames: Array
        # @param TotalCount: 数量
        # @type TotalCount: Integer
        # @param PodInfoList: pod详细信息
        # @type PodInfoList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PodNames, :TotalCount, :PodInfoList, :RequestId

        def initialize(podnames=nil, totalcount=nil, podinfolist=nil, requestid=nil)
          @PodNames = podnames
          @TotalCount = totalcount
          @PodInfoList = podinfolist
          @RequestId = requestid
        end

        def deserialize(params)
          @PodNames = params['PodNames']
          @TotalCount = params['TotalCount']
          unless params['PodInfoList'].nil?
            @PodInfoList = []
            params['PodInfoList'].each do |i|
              podinfo_tmp = PodInfo.new
              podinfo_tmp.deserialize(i)
              @PodInfoList << podinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTrainingTask请求参数结构体
      class DescribeTrainingTaskRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>训练任务ID</p>
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param InstanceId: <p>训练任务实例ID</p>
        # @type InstanceId: String

        attr_accessor :Id, :TiProjectId, :InstanceId

        def initialize(id=nil, tiprojectid=nil, instanceid=nil)
          @Id = id
          @TiProjectId = tiprojectid
          @InstanceId = instanceid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeTrainingTask返回参数结构体
      class DescribeTrainingTaskResponse < TencentCloud::Common::AbstractModel
        # @param TrainingTaskDetail: <p>训练任务详情</p>
        # @type TrainingTaskDetail: :class:`Tencentcloud::Tione.v20211111.models.TrainingTaskDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TrainingTaskDetail, :RequestId

        def initialize(trainingtaskdetail=nil, requestid=nil)
          @TrainingTaskDetail = trainingtaskdetail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TrainingTaskDetail'].nil?
            @TrainingTaskDetail = TrainingTaskDetail.new
            @TrainingTaskDetail.deserialize(params['TrainingTaskDetail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTrainingTasks请求参数结构体
      class DescribeTrainingTasksRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: 过滤器，eg：[{ "Name": "Id", "Values": ["train-23091792777383936"] }]

        # 取值范围：
        # Name（名称）：task1
        # Id（task ID）：train-23091792777383936
        # Status（状态）：SUBMITTING/PENDING/STARTING / RUNNING / STOPPING / STOPPED / FAILED / SUCCEED / SUBMIT_FAILED
        # ResourceGroupId（资源组 Id）：trsg-kvvfrwl7
        # Creator（创建者 uin）：100014761913
        # ChargeType（计费类型）：PREPAID（预付费）/ POSTPAID_BY_HOUR（后付费）
        # CHARGE_STATUS（计费状态）：NOT_BILLING（未开始计费）/ BILLING（计费中）/ ARREARS_STOP（欠费停止）
        # @type Filters: Array
        # @param TagFilters: 标签过滤器，eg：[{ "TagKey": "TagKeyA", "TagValue": ["TagValueA"] }]
        # @type TagFilters: Array
        # @param Offset: 偏移量，默认为0
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为10，最大为50
        # @type Limit: Integer
        # @param Order: 输出列表的排列顺序。取值范围：ASC（升序排列）/ DESC（降序排列），默认为DESC
        # @type Order: String
        # @param OrderField: 排序的依据字段， 取值范围 "CreateTime" 、"UpdateTime"、"StartTime"，默认为UpdateTime
        # @type OrderField: String

        attr_accessor :TiProjectId, :Filters, :TagFilters, :Offset, :Limit, :Order, :OrderField

        def initialize(tiprojectid=nil, filters=nil, tagfilters=nil, offset=nil, limit=nil, order=nil, orderfield=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @TagFilters = tagfilters
          @Offset = offset
          @Limit = limit
          @Order = order
          @OrderField = orderfield
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Order = params['Order']
          @OrderField = params['OrderField']
        end
      end

      # DescribeTrainingTasks返回参数结构体
      class DescribeTrainingTasksResponse < TencentCloud::Common::AbstractModel
        # @param TrainingTaskSet: 训练任务集
        # @type TrainingTaskSet: Array
        # @param TotalCount: 数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TrainingTaskSet, :TotalCount, :RequestId

        def initialize(trainingtaskset=nil, totalcount=nil, requestid=nil)
          @TrainingTaskSet = trainingtaskset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TrainingTaskSet'].nil?
            @TrainingTaskSet = []
            params['TrainingTaskSet'].each do |i|
              trainingtasksetitem_tmp = TrainingTaskSetItem.new
              trainingtasksetitem_tmp.deserialize(i)
              @TrainingTaskSet << trainingtasksetitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeWorkspaceMembers请求参数结构体
      class DescribeWorkspaceMembersRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: <p>过滤条件</p>
        # @type Filters: Array
        # @param Offset: <p>偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>数量</p>
        # @type Limit: Integer
        # @param OrderField: <p>排序字段</p>
        # @type OrderField: String
        # @param Order: <p>排序方式</p>
        # @type Order: String
        # @param WithRoles: <p>是否包含角色信息</p>
        # @type WithRoles: Boolean

        attr_accessor :TiProjectId, :Filters, :Offset, :Limit, :OrderField, :Order, :WithRoles

        def initialize(tiprojectid=nil, filters=nil, offset=nil, limit=nil, orderfield=nil, order=nil, withroles=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @OrderField = orderfield
          @Order = order
          @WithRoles = withroles
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderField = params['OrderField']
          @Order = params['Order']
          @WithRoles = params['WithRoles']
        end
      end

      # DescribeWorkspaceMembers返回参数结构体
      class DescribeWorkspaceMembersResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param Members: <p>用户列表</p>
        # @type Members: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Members, :RequestId

        def initialize(totalcount=nil, members=nil, requestid=nil)
          @TotalCount = totalcount
          @Members = members
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Members'].nil?
            @Members = []
            params['Members'].each do |i|
              userroleinfo_tmp = UserRoleInfo.new
              userroleinfo_tmp.deserialize(i)
              @Members << userroleinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWorkspaceQuotaUsage请求参数结构体
      class DescribeWorkspaceQuotaUsageRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :TiProjectId

        def initialize(tiprojectid=nil)
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeWorkspaceQuotaUsage返回参数结构体
      class DescribeWorkspaceQuotaUsageResponse < TencentCloud::Common::AbstractModel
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

      # DescribeWorkspaceQuotas请求参数结构体
      class DescribeWorkspaceQuotasRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :TiProjectId

        def initialize(tiprojectid=nil)
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
        end
      end

      # DescribeWorkspaceQuotas返回参数结构体
      class DescribeWorkspaceQuotasResponse < TencentCloud::Common::AbstractModel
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

      # DescribeWorkspace请求参数结构体
      class DescribeWorkspaceRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param WithRunningTasks: <p>是否包含运行中的任务</p>
        # @type WithRunningTasks: Boolean
        # @param WithMembers: <p>是否包含有管理权限的人员信息</p>
        # @type WithMembers: Boolean

        attr_accessor :TiProjectId, :WithRunningTasks, :WithMembers

        def initialize(tiprojectid=nil, withrunningtasks=nil, withmembers=nil)
          @TiProjectId = tiprojectid
          @WithRunningTasks = withrunningtasks
          @WithMembers = withmembers
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @WithRunningTasks = params['WithRunningTasks']
          @WithMembers = params['WithMembers']
        end
      end

      # DescribeWorkspace返回参数结构体
      class DescribeWorkspaceResponse < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>项目ID</p>
        # @type TiProjectId: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param RunningTasks: <p>运行中的任务信息</p>
        # @type RunningTasks: Array
        # @param Creator: <p>空间创建人信息</p>
        # @type Creator: :class:`Tencentcloud::Tione.v20211111.models.UserBriefInfo`
        # @param OwnedRoles: <p>当前空间拥有的角色信息</p>
        # @type OwnedRoles: Array
        # @param MemberInfo: <p>空间成员信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MemberInfo: :class:`Tencentcloud::Tione.v20211111.models.MemberInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TiProjectId, :Name, :Description, :CreateTime, :RunningTasks, :Creator, :OwnedRoles, :MemberInfo, :RequestId

        def initialize(tiprojectid=nil, name=nil, description=nil, createtime=nil, runningtasks=nil, creator=nil, ownedroles=nil, memberinfo=nil, requestid=nil)
          @TiProjectId = tiprojectid
          @Name = name
          @Description = description
          @CreateTime = createtime
          @RunningTasks = runningtasks
          @Creator = creator
          @OwnedRoles = ownedroles
          @MemberInfo = memberinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Name = params['Name']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          unless params['RunningTasks'].nil?
            @RunningTasks = []
            params['RunningTasks'].each do |i|
              workspacetaskinfo_tmp = WorkspaceTaskInfo.new
              workspacetaskinfo_tmp.deserialize(i)
              @RunningTasks << workspacetaskinfo_tmp
            end
          end
          unless params['Creator'].nil?
            @Creator = UserBriefInfo.new
            @Creator.deserialize(params['Creator'])
          end
          unless params['OwnedRoles'].nil?
            @OwnedRoles = []
            params['OwnedRoles'].each do |i|
              rolebriefinfo_tmp = RoleBriefInfo.new
              rolebriefinfo_tmp.deserialize(i)
              @OwnedRoles << rolebriefinfo_tmp
            end
          end
          unless params['MemberInfo'].nil?
            @MemberInfo = MemberInfo.new
            @MemberInfo.deserialize(params['MemberInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWorkspaces请求参数结构体
      class DescribeWorkspacesRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Filters: <p>过滤条件</p>
        # @type Filters: Array
        # @param Offset: <p>偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>数量</p>
        # @type Limit: Integer
        # @param OrderField: <p>排序字段</p>
        # @type OrderField: String
        # @param Order: <p>排序方式</p>
        # @type Order: String

        attr_accessor :TiProjectId, :Filters, :Offset, :Limit, :OrderField, :Order

        def initialize(tiprojectid=nil, filters=nil, offset=nil, limit=nil, orderfield=nil, order=nil)
          @TiProjectId = tiprojectid
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @OrderField = orderfield
          @Order = order
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @OrderField = params['OrderField']
          @Order = params['Order']
        end
      end

      # DescribeWorkspaces返回参数结构体
      class DescribeWorkspacesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param Workspaces: <p>工作空间列表</p>
        # @type Workspaces: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Workspaces, :RequestId

        def initialize(totalcount=nil, workspaces=nil, requestid=nil)
          @TotalCount = totalcount
          @Workspaces = workspaces
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Workspaces'].nil?
            @Workspaces = []
            params['Workspaces'].each do |i|
              workspace_tmp = Workspace.new
              workspace_tmp.deserialize(i)
              @Workspaces << workspace_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 设备对应的镜像信息
      class DeviceImageInfo < TencentCloud::Common::AbstractModel
        # @param DeviceType: 设备类型, 支持GPU等
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeviceType: String
        # @param ImageInfo: 镜像信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`

        attr_accessor :DeviceType, :ImageInfo

        def initialize(devicetype=nil, imageinfo=nil)
          @DeviceType = devicetype
          @ImageInfo = imageinfo
        end

        def deserialize(params)
          @DeviceType = params['DeviceType']
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
        end
      end

      # 对应设备的物料信息
      class DeviceMaterialInfo < TencentCloud::Common::AbstractModel
        # @param DeviceType: 设备信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeviceType: String
        # @param MaterialInfo: 物料信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaterialInfo: :class:`Tencentcloud::Tione.v20211111.models.MaterialInfo`

        attr_accessor :DeviceType, :MaterialInfo

        def initialize(devicetype=nil, materialinfo=nil)
          @DeviceType = devicetype
          @MaterialInfo = materialinfo
        end

        def deserialize(params)
          @DeviceType = params['DeviceType']
          unless params['MaterialInfo'].nil?
            @MaterialInfo = MaterialInfo.new
            @MaterialInfo.deserialize(params['MaterialInfo'])
          end
        end
      end

      # EnableTrainingTaskClsConfig请求参数结构体
      class EnableTrainingTaskClsConfigRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 训练任务ID
        # @type TaskId: String
        # @param LogEnable: 是否开启CLS日志投递
        # @type LogEnable: Boolean
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param LogConfig: 日志配置
        # @type LogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`

        attr_accessor :TaskId, :LogEnable, :TiProjectId, :LogConfig

        def initialize(taskid=nil, logenable=nil, tiprojectid=nil, logconfig=nil)
          @TaskId = taskid
          @LogEnable = logenable
          @TiProjectId = tiprojectid
          @LogConfig = logconfig
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @LogEnable = params['LogEnable']
          @TiProjectId = params['TiProjectId']
          unless params['LogConfig'].nil?
            @LogConfig = LogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
        end
      end

      # EnableTrainingTaskClsConfig返回参数结构体
      class EnableTrainingTaskClsConfigResponse < TencentCloud::Common::AbstractModel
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

      # 编码后的启动命令信息
      class EncodedStartCmdInfo < TencentCloud::Common::AbstractModel
        # @param StartCmdInfo: 任务的启动命令，以base64格式输入，注意转换时需要完整输入{"StartCmd":"","PsStartCmd":"","WorkerStartCmd":""}
        # @type StartCmdInfo: String

        attr_accessor :StartCmdInfo

        def initialize(startcmdinfo=nil)
          @StartCmdInfo = startcmdinfo
        end

        def deserialize(params)
          @StartCmdInfo = params['StartCmdInfo']
        end
      end

      # 环境变量
      class EnvVar < TencentCloud::Common::AbstractModel
        # @param Name: <p>环境变量key</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Value: <p>环境变量value</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String
        # @param IsPrivate: <p>是否对外不可见,true 表示该环境变量的 Value 为敏感值.</p>
        # @type IsPrivate: Boolean

        attr_accessor :Name, :Value, :IsPrivate

        def initialize(name=nil, value=nil, isprivate=nil)
          @Name = name
          @Value = value
          @IsPrivate = isprivate
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          @IsPrivate = params['IsPrivate']
        end
      end

      # K8s的Event
      class Event < TencentCloud::Common::AbstractModel
        # @param Id: 事件的id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Message: 事件的具体信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String
        # @param FirstTimestamp: 事件第一次发生的时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FirstTimestamp: String
        # @param LastTimestamp: 事件最后一次发生的时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastTimestamp: String
        # @param Count: 事件发生的次数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer
        # @param Type: 事件的类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param ResourceKind: 事件关联的资源的类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceKind: String
        # @param ResourceName: 事件关联的资源的名字
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceName: String

        attr_accessor :Id, :Message, :FirstTimestamp, :LastTimestamp, :Count, :Type, :ResourceKind, :ResourceName

        def initialize(id=nil, message=nil, firsttimestamp=nil, lasttimestamp=nil, count=nil, type=nil, resourcekind=nil, resourcename=nil)
          @Id = id
          @Message = message
          @FirstTimestamp = firsttimestamp
          @LastTimestamp = lasttimestamp
          @Count = count
          @Type = type
          @ResourceKind = resourcekind
          @ResourceName = resourcename
        end

        def deserialize(params)
          @Id = params['Id']
          @Message = params['Message']
          @FirstTimestamp = params['FirstTimestamp']
          @LastTimestamp = params['LastTimestamp']
          @Count = params['Count']
          @Type = params['Type']
          @ResourceKind = params['ResourceKind']
          @ResourceName = params['ResourceName']
        end
      end

      # 执行命令探针检查行为
      class ExecAction < TencentCloud::Common::AbstractModel
        # @param Command: 执行命令列表
        # @type Command: Array

        attr_accessor :Command

        def initialize(command=nil)
          @Command = command
        end

        def deserialize(params)
          @Command = params['Command']
        end
      end

      # 暴露网络配置
      class ExposeNetworkConfig < TencentCloud::Common::AbstractModel
        # @param SSHConfig: ssh配置
        # @type SSHConfig: :class:`Tencentcloud::Tione.v20211111.models.SSHConfig`
        # @param ExposePortConfig: 容器端口暴露到公网配置
        # @type ExposePortConfig: :class:`Tencentcloud::Tione.v20211111.models.ExposePortConfig`

        attr_accessor :SSHConfig, :ExposePortConfig

        def initialize(sshconfig=nil, exposeportconfig=nil)
          @SSHConfig = sshconfig
          @ExposePortConfig = exposeportconfig
        end

        def deserialize(params)
          unless params['SSHConfig'].nil?
            @SSHConfig = SSHConfig.new
            @SSHConfig.deserialize(params['SSHConfig'])
          end
          unless params['ExposePortConfig'].nil?
            @ExposePortConfig = ExposePortConfig.new
            @ExposePortConfig.deserialize(params['ExposePortConfig'])
          end
        end
      end

      # 暴露端口信息
      class ExposePortConfig < TencentCloud::Common::AbstractModel
        # @param Enable: 是否开启暴露容器服务端口
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enable: Boolean
        # @param VpcId: vpc id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param ClbId: clb id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClbId: String
        # @param ClbHost: clb domain
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClbHost: String

        attr_accessor :Enable, :VpcId, :ClbId, :ClbHost

        def initialize(enable=nil, vpcid=nil, clbid=nil, clbhost=nil)
          @Enable = enable
          @VpcId = vpcid
          @ClbId = clbid
          @ClbHost = clbhost
        end

        def deserialize(params)
          @Enable = params['Enable']
          @VpcId = params['VpcId']
          @ClbId = params['ClbId']
          @ClbHost = params['ClbHost']
        end
      end

      # 过滤器
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤字段名称</p>
        # @type Name: String
        # @param Values: <p>过滤字段取值</p>
        # @type Values: Array
        # @param Negative: <p>是否开启反向查询</p>
        # @type Negative: Boolean
        # @param Fuzzy: <p>是否开启模糊匹配</p>
        # @type Fuzzy: Boolean

        attr_accessor :Name, :Values, :Negative, :Fuzzy

        def initialize(name=nil, values=nil, negative=nil, fuzzy=nil)
          @Name = name
          @Values = values
          @Negative = negative
          @Fuzzy = fuzzy
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
          @Negative = params['Negative']
          @Fuzzy = params['Fuzzy']
        end
      end

      # 描述网关相关配置
      class GatewayConfig < TencentCloud::Common::AbstractModel
        # @param GatewayType: 网关类型
        # @type GatewayType: String
        # @param SchedulingAlgorithm: 网关调度算法：轮询、一致性哈希等
        # @type SchedulingAlgorithm: String
        # @param HashHeaderKey: 一致性哈希使用的Header字段名
        # @type HashHeaderKey: String

        attr_accessor :GatewayType, :SchedulingAlgorithm, :HashHeaderKey

        def initialize(gatewaytype=nil, schedulingalgorithm=nil, hashheaderkey=nil)
          @GatewayType = gatewaytype
          @SchedulingAlgorithm = schedulingalgorithm
          @HashHeaderKey = hashheaderkey
        end

        def deserialize(params)
          @GatewayType = params['GatewayType']
          @SchedulingAlgorithm = params['SchedulingAlgorithm']
          @HashHeaderKey = params['HashHeaderKey']
        end
      end

      # 配置GooseFS参数
      class GooseFS < TencentCloud::Common::AbstractModel
        # @param Id: <p>goosefs实例id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Type: <p>GooseFS类型，包括GooseFS和GooseFSx</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Path: <p>GooseFSx实例需要挂载的路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param NameSpace: <p>GooseFS命名空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NameSpace: String
        # @param MountOptions: <p>客户端的挂载参数，逗号分隔的参数名</p>
        # @type MountOptions: String
        # @param FuseOptions: <p>GooseFS FUSE，支持用户自定义配置，输入格式为“空格”分隔的参数名</p>
        # @type FuseOptions: String

        attr_accessor :Id, :Type, :Path, :NameSpace, :MountOptions, :FuseOptions

        def initialize(id=nil, type=nil, path=nil, namespace=nil, mountoptions=nil, fuseoptions=nil)
          @Id = id
          @Type = type
          @Path = path
          @NameSpace = namespace
          @MountOptions = mountoptions
          @FuseOptions = fuseoptions
        end

        def deserialize(params)
          @Id = params['Id']
          @Type = params['Type']
          @Path = params['Path']
          @NameSpace = params['NameSpace']
          @MountOptions = params['MountOptions']
          @FuseOptions = params['FuseOptions']
        end
      end

      # GosseFSx的配置
      class GooseFSx < TencentCloud::Common::AbstractModel
        # @param Id: <p>goosefsx实例id</p>
        # @type Id: String
        # @param Path: <p>GooseFSx实例需要挂载的路径</p>
        # @type Path: String

        attr_accessor :Id, :Path

        def initialize(id=nil, path=nil)
          @Id = id
          @Path = path
        end

        def deserialize(params)
          @Id = params['Id']
          @Path = params['Path']
        end
      end

      # gpu 详情
      class GpuDetail < TencentCloud::Common::AbstractModel
        # @param Name: GPU 显卡类型；枚举值: V100 A100 T4
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Value: GPU 显卡数；单位为1/100卡，比如100代表1卡
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: Integer

        attr_accessor :Name, :Value

        def initialize(name=nil, value=nil)
          @Name = name
          @Value = value
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
        end
      end

      # 资源信息
      class GroupResource < TencentCloud::Common::AbstractModel
        # @param Cpu: CPU核数; 单位为1/1000核，比如100表示0.1核
        # @type Cpu: Integer
        # @param Memory: 内存；单位为MB
        # @type Memory: Integer
        # @param Gpu: 总卡数；GPUDetail 显卡数之和；单位为1/100卡，比如100代表1卡
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Gpu: Integer
        # @param GpuDetailSet: Gpu详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GpuDetailSet: Array

        attr_accessor :Cpu, :Memory, :Gpu, :GpuDetailSet

        def initialize(cpu=nil, memory=nil, gpu=nil, gpudetailset=nil)
          @Cpu = cpu
          @Memory = memory
          @Gpu = gpu
          @GpuDetailSet = gpudetailset
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Gpu = params['Gpu']
          unless params['GpuDetailSet'].nil?
            @GpuDetailSet = []
            params['GpuDetailSet'].each do |i|
              gpudetail_tmp = GpuDetail.new
              gpudetail_tmp.deserialize(i)
              @GpuDetailSet << gpudetail_tmp
            end
          end
        end
      end

      # HDFS的参数配置
      class HDFSConfig < TencentCloud::Common::AbstractModel
        # @param Id: 集群实例ID,实例ID形如: emr-xxxxxxxx
        # @type Id: String
        # @param Path: 路径
        # @type Path: String

        attr_accessor :Id, :Path

        def initialize(id=nil, path=nil)
          @Id = id
          @Path = path
        end

        def deserialize(params)
          @Id = params['Id']
          @Path = params['Path']
        end
      end

      # http get 行为
      class HTTPGetAction < TencentCloud::Common::AbstractModel
        # @param Path: http 路径
        # @type Path: String
        # @param Port: 调用端口
        # @type Port: Integer

        attr_accessor :Path, :Port

        def initialize(path=nil, port=nil)
          @Path = path
          @Port = port
        end

        def deserialize(params)
          @Path = params['Path']
          @Port = params['Port']
        end
      end

      # 健康探针
      class HealthProbe < TencentCloud::Common::AbstractModel
        # @param LivenessProbe: 存活探针
        # @type LivenessProbe: :class:`Tencentcloud::Tione.v20211111.models.Probe`
        # @param ReadinessProbe: 就绪探针
        # @type ReadinessProbe: :class:`Tencentcloud::Tione.v20211111.models.Probe`
        # @param StartupProbe: 启动探针
        # @type StartupProbe: :class:`Tencentcloud::Tione.v20211111.models.Probe`

        attr_accessor :LivenessProbe, :ReadinessProbe, :StartupProbe

        def initialize(livenessprobe=nil, readinessprobe=nil, startupprobe=nil)
          @LivenessProbe = livenessprobe
          @ReadinessProbe = readinessprobe
          @StartupProbe = startupprobe
        end

        def deserialize(params)
          unless params['LivenessProbe'].nil?
            @LivenessProbe = Probe.new
            @LivenessProbe.deserialize(params['LivenessProbe'])
          end
          unless params['ReadinessProbe'].nil?
            @ReadinessProbe = Probe.new
            @ReadinessProbe.deserialize(params['ReadinessProbe'])
          end
          unless params['StartupProbe'].nil?
            @StartupProbe = Probe.new
            @StartupProbe.deserialize(params['StartupProbe'])
          end
        end
      end

      # hpa的描述
      class HorizontalPodAutoscaler < TencentCloud::Common::AbstractModel
        # @param MinReplicas: 最小实例数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MinReplicas: Integer
        # @param MaxReplicas: 最大实例数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxReplicas: Integer
        # @param HpaMetrics: 支持：
        # "gpu-util": GPU利用率。范围{10, 100}      "cpu-util": CPU利用率。范围{10, 100}	      "memory-util": 内存利用率。范围{10, 100}      "service-qps": 单个实例QPS值。范围{1, 5000}
        # "concurrency-util":单个实例请求数量值。范围{1,100000}
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HpaMetrics: Array
        # @param ScaleUpStabilizationWindowSeconds: 扩容观察期，单位秒
        # @type ScaleUpStabilizationWindowSeconds: Integer
        # @param ScaleDownStabilizationWindowSeconds: 缩容观察期，单位秒
        # @type ScaleDownStabilizationWindowSeconds: Integer

        attr_accessor :MinReplicas, :MaxReplicas, :HpaMetrics, :ScaleUpStabilizationWindowSeconds, :ScaleDownStabilizationWindowSeconds

        def initialize(minreplicas=nil, maxreplicas=nil, hpametrics=nil, scaleupstabilizationwindowseconds=nil, scaledownstabilizationwindowseconds=nil)
          @MinReplicas = minreplicas
          @MaxReplicas = maxreplicas
          @HpaMetrics = hpametrics
          @ScaleUpStabilizationWindowSeconds = scaleupstabilizationwindowseconds
          @ScaleDownStabilizationWindowSeconds = scaledownstabilizationwindowseconds
        end

        def deserialize(params)
          @MinReplicas = params['MinReplicas']
          @MaxReplicas = params['MaxReplicas']
          unless params['HpaMetrics'].nil?
            @HpaMetrics = []
            params['HpaMetrics'].each do |i|
              option_tmp = Option.new
              option_tmp.deserialize(i)
              @HpaMetrics << option_tmp
            end
          end
          @ScaleUpStabilizationWindowSeconds = params['ScaleUpStabilizationWindowSeconds']
          @ScaleDownStabilizationWindowSeconds = params['ScaleDownStabilizationWindowSeconds']
        end
      end

      # 主机路径挂载配置
      class HostPath < TencentCloud::Common::AbstractModel
        # @param Path: 需要挂载的主机路径
        # @type Path: String

        attr_accessor :Path

        def initialize(path=nil)
          @Path = path
        end

        def deserialize(params)
          @Path = params['Path']
        end
      end

      # 模型专业参数
      class HyperParameter < TencentCloud::Common::AbstractModel
        # @param MaxNNZ: 最大nnz数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxNNZ: String
        # @param SlotNum: slot数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SlotNum: String
        # @param CpuCachePercentage: gpu cache 使用率
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CpuCachePercentage: String
        # @param GpuCachePercentage: cpu cache 使用率
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GpuCachePercentage: String
        # @param EnableDistributed: 是否开启分布式模式(true/false)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableDistributed: String
        # @param MinBlockSizePt: TORCH_SCRIPT、MMDETECTION、DETECTRON2、HUGGINGFACE格式在进行优化时切分子图的最小算子数目，一般无需进行改动，默认为3
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MinBlockSizePt: String
        # @param MinBlockSizeTf: FROZEN_GRAPH、SAVED_MODEL格式在进行优化时切分子图的最小算子数目，一般无需进行改动，默认为10
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MinBlockSizeTf: String
        # @param PipelineArgs: Stable Diffusion 模型优化参数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PipelineArgs: String
        # @param LoraScale: Stable Diffusion 模型优化参数，控制Lora模型的影响效果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LoraScale: String

        attr_accessor :MaxNNZ, :SlotNum, :CpuCachePercentage, :GpuCachePercentage, :EnableDistributed, :MinBlockSizePt, :MinBlockSizeTf, :PipelineArgs, :LoraScale

        def initialize(maxnnz=nil, slotnum=nil, cpucachepercentage=nil, gpucachepercentage=nil, enabledistributed=nil, minblocksizept=nil, minblocksizetf=nil, pipelineargs=nil, lorascale=nil)
          @MaxNNZ = maxnnz
          @SlotNum = slotnum
          @CpuCachePercentage = cpucachepercentage
          @GpuCachePercentage = gpucachepercentage
          @EnableDistributed = enabledistributed
          @MinBlockSizePt = minblocksizept
          @MinBlockSizeTf = minblocksizetf
          @PipelineArgs = pipelineargs
          @LoraScale = lorascale
        end

        def deserialize(params)
          @MaxNNZ = params['MaxNNZ']
          @SlotNum = params['SlotNum']
          @CpuCachePercentage = params['CpuCachePercentage']
          @GpuCachePercentage = params['GpuCachePercentage']
          @EnableDistributed = params['EnableDistributed']
          @MinBlockSizePt = params['MinBlockSizePt']
          @MinBlockSizeTf = params['MinBlockSizeTf']
          @PipelineArgs = params['PipelineArgs']
          @LoraScale = params['LoraScale']
        end
      end

      # 镜像列表过滤
      class ImageFIlter < TencentCloud::Common::AbstractModel
        # @param Name: 过滤字段名称
        # @type Name: String
        # @param Values: 过滤值
        # @type Values: Array
        # @param Negative: 是否反选
        # @type Negative: Boolean

        attr_accessor :Name, :Values, :Negative

        def initialize(name=nil, values=nil, negative=nil)
          @Name = name
          @Values = values
          @Negative = negative
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
          @Negative = params['Negative']
        end
      end

      # 镜像描述信息
      class ImageInfo < TencentCloud::Common::AbstractModel
        # @param ImageType: <p>镜像类型：TCR为腾讯云TCR镜像; CCR为腾讯云TCR个人版镜像，PreSet为平台预置镜像，CUSTOM为第三方自定义镜像</p>
        # @type ImageType: String
        # @param ImageUrl: <p>镜像地址</p>
        # @type ImageUrl: String
        # @param RegistryRegion: <p>TCR镜像对应的地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegistryRegion: String
        # @param RegistryId: <p>TCR镜像对应的实例id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegistryId: String
        # @param AllowSaveAllContent: <p>是否允许导出全部内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AllowSaveAllContent: Boolean
        # @param ImageName: <p>镜像名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageName: String
        # @param SupportDataPipeline: <p>是否支持数据构建</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportDataPipeline: Boolean
        # @param ImageSecret: <p>镜像仓库用户名密码信息(仅当ImageType为CUSTOM第三方镜像的时候需要)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageSecret: :class:`Tencentcloud::Tione.v20211111.models.ImageSecret`

        attr_accessor :ImageType, :ImageUrl, :RegistryRegion, :RegistryId, :AllowSaveAllContent, :ImageName, :SupportDataPipeline, :ImageSecret

        def initialize(imagetype=nil, imageurl=nil, registryregion=nil, registryid=nil, allowsaveallcontent=nil, imagename=nil, supportdatapipeline=nil, imagesecret=nil)
          @ImageType = imagetype
          @ImageUrl = imageurl
          @RegistryRegion = registryregion
          @RegistryId = registryid
          @AllowSaveAllContent = allowsaveallcontent
          @ImageName = imagename
          @SupportDataPipeline = supportdatapipeline
          @ImageSecret = imagesecret
        end

        def deserialize(params)
          @ImageType = params['ImageType']
          @ImageUrl = params['ImageUrl']
          @RegistryRegion = params['RegistryRegion']
          @RegistryId = params['RegistryId']
          @AllowSaveAllContent = params['AllowSaveAllContent']
          @ImageName = params['ImageName']
          @SupportDataPipeline = params['SupportDataPipeline']
          unless params['ImageSecret'].nil?
            @ImageSecret = ImageSecret.new
            @ImageSecret.deserialize(params['ImageSecret'])
          end
        end
      end

      # 自定义镜像仓库凭据
      class ImageSecret < TencentCloud::Common::AbstractModel
        # @param KeyId: 用于加密密码的KMS公钥ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KeyId: String
        # @param Username: 用户名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Username: String
        # @param Password: 密码,base64编码； 当keyId不为空时，密码是加密后的
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Password: String
        # @param SecretId: 用户凭据ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretId: String

        attr_accessor :KeyId, :Username, :Password, :SecretId

        def initialize(keyid=nil, username=nil, password=nil, secretid=nil)
          @KeyId = keyid
          @Username = username
          @Password = password
          @SecretId = secretid
        end

        def deserialize(params)
          @KeyId = params['KeyId']
          @Username = params['Username']
          @Password = params['Password']
          @SecretId = params['SecretId']
        end
      end

      # 多模态对话图片信息
      class ImageUrl < TencentCloud::Common::AbstractModel
        # @param Url: 图片url
        # @type Url: String

        attr_accessor :Url

        def initialize(url=nil)
          @Url = url
        end

        def deserialize(params)
          @Url = params['Url']
        end
      end

      # 推理代码的信息
      class InferCodeInfo < TencentCloud::Common::AbstractModel
        # @param CosPathInfo: 推理代码所在的cos详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosPathInfo: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`

        attr_accessor :CosPathInfo

        def initialize(cospathinfo=nil)
          @CosPathInfo = cospathinfo
        end

        def deserialize(params)
          unless params['CosPathInfo'].nil?
            @CosPathInfo = CosPathInfo.new
            @CosPathInfo.deserialize(params['CosPathInfo'])
          end
        end
      end

      # 服务的调用信息，服务组下唯一
      class InferGatewayCallInfo < TencentCloud::Common::AbstractModel
        # @param VpcHttpAddr: 内网http调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcHttpAddr: String
        # @param VpcHttpsAddr: 内网https调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcHttpsAddr: String
        # @param VpcGrpcTlsAddr: 内网grpc调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcGrpcTlsAddr: String
        # @param VpcId: 可访问的vpcid
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: 后端ip对应的子网
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String

        attr_accessor :VpcHttpAddr, :VpcHttpsAddr, :VpcGrpcTlsAddr, :VpcId, :SubnetId

        def initialize(vpchttpaddr=nil, vpchttpsaddr=nil, vpcgrpctlsaddr=nil, vpcid=nil, subnetid=nil)
          @VpcHttpAddr = vpchttpaddr
          @VpcHttpsAddr = vpchttpsaddr
          @VpcGrpcTlsAddr = vpcgrpctlsaddr
          @VpcId = vpcid
          @SubnetId = subnetid
        end

        def deserialize(params)
          @VpcHttpAddr = params['VpcHttpAddr']
          @VpcHttpsAddr = params['VpcHttpsAddr']
          @VpcGrpcTlsAddr = params['VpcGrpcTlsAddr']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
        end
      end

      # 推理镜像详情
      class InferTemplate < TencentCloud::Common::AbstractModel
        # @param InferTemplateId: 模板ID
        # @type InferTemplateId: String
        # @param InferTemplateImage: 模板镜像
        # @type InferTemplateImage: String

        attr_accessor :InferTemplateId, :InferTemplateImage

        def initialize(infertemplateid=nil, infertemplateimage=nil)
          @InferTemplateId = infertemplateid
          @InferTemplateImage = infertemplateimage
        end

        def deserialize(params)
          @InferTemplateId = params['InferTemplateId']
          @InferTemplateImage = params['InferTemplateImage']
        end
      end

      # 推理镜像组
      class InferTemplateGroup < TencentCloud::Common::AbstractModel
        # @param Framework: 算法框架
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Framework: String
        # @param FrameworkVersion: 版本号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkVersion: String
        # @param Groups: 支持的训练框架集合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Groups: Array
        # @param InferTemplates: 镜像模板参数列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InferTemplates: Array

        attr_accessor :Framework, :FrameworkVersion, :Groups, :InferTemplates

        def initialize(framework=nil, frameworkversion=nil, groups=nil, infertemplates=nil)
          @Framework = framework
          @FrameworkVersion = frameworkversion
          @Groups = groups
          @InferTemplates = infertemplates
        end

        def deserialize(params)
          @Framework = params['Framework']
          @FrameworkVersion = params['FrameworkVersion']
          @Groups = params['Groups']
          unless params['InferTemplates'].nil?
            @InferTemplates = []
            params['InferTemplates'].each do |i|
              infertemplate_tmp = InferTemplate.new
              infertemplate_tmp.deserialize(i)
              @InferTemplates << infertemplate_tmp
            end
          end
        end
      end

      # 私有连接通道信息
      class IngressPrivateLinkInfo < TencentCloud::Common::AbstractModel
        # @param VpcId: 用户VpcId
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: 用户子网ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param InnerHttpAddr: 内网http调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerHttpAddr: Array
        # @param InnerHttpsAddr: 内网https调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerHttpsAddr: Array
        # @param State: 私有连接状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String

        attr_accessor :VpcId, :SubnetId, :InnerHttpAddr, :InnerHttpsAddr, :State

        def initialize(vpcid=nil, subnetid=nil, innerhttpaddr=nil, innerhttpsaddr=nil, state=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @InnerHttpAddr = innerhttpaddr
          @InnerHttpsAddr = innerhttpsaddr
          @State = state
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @InnerHttpAddr = params['InnerHttpAddr']
          @InnerHttpsAddr = params['InnerHttpsAddr']
          @State = params['State']
        end
      end

      # 资源组节点信息
      class Instance < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>资源组节点id</p>
        # @type InstanceId: String
        # @param UsedResource: <p>节点已用资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsedResource: :class:`Tencentcloud::Tione.v20211111.models.ResourceInfo`
        # @param TotalResource: <p>节点总资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalResource: :class:`Tencentcloud::Tione.v20211111.models.ResourceInfo`
        # @param InstanceStatus: <p>节点状态<br>注意：此字段为枚举值<br>说明:<br>DEPLOYING: 部署中<br>RUNNING: 运行中<br>DEPLOY_FAILED: 部署失败<br>RELEASING 释放中<br>RELEASED：已释放<br>EXCEPTION：异常<br>DEBT_OR_EXPIRED: 欠费过期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceStatus: String
        # @param SubUin: <p>创建人</p>
        # @type SubUin: String
        # @param CreateTime: <p>创建时间:<br>注意：北京时间，比如: 2021-12-01 12:00:00</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param ExpireTime: <p>到期时间<br>注意：北京时间，比如：2021-12-11 12:00:00</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpireTime: String
        # @param AutoRenewFlag: <p>自动续费标识<br>注意：此字段为枚举值<br>说明：<br>NOTIFY_AND_MANUAL_RENEW：手动续费(取消自动续费)且到期通知<br>NOTIFY_AND_AUTO_RENEW：自动续费且到期通知<br>DISABLE_NOTIFY_AND_MANUAL_RENEW：手动续费(取消自动续费)且到期不通知</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoRenewFlag: String
        # @param SpecId: <p>计费项ID</p>
        # @type SpecId: String
        # @param SpecAlias: <p>计费项别名</p>
        # @type SpecAlias: String
        # @param SpecFeatures: <p>计费项特性列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecFeatures: Array
        # @param CvmInstanceId: <p>纳管cvmid</p>
        # @type CvmInstanceId: String
        # @param ErrCode: <p>部署失败错误码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrCode: String
        # @param ErrMsg: <p>部署失败错误信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrMsg: String
        # @param AvailableResource: <p>节点可用资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AvailableResource: :class:`Tencentcloud::Tione.v20211111.models.ResourceInfo`
        # @param InstanceIP: <p>资源组节点的IP</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceIP: String
        # @param InstanceName: <p>资源组节点的名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceName: String
        # @param CvmInstanceType: <p>cvm机型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CvmInstanceType: String
        # @param AutoRenew: <p>是否自动续买</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoRenew: Boolean
        # @param Isolated: <p>是否被隔离</p>
        # @type Isolated: Boolean
        # @param RepairTaskInfo: <p>维修任务信息</p>
        # @type RepairTaskInfo: :class:`Tencentcloud::Tione.v20211111.models.RepairTaskInfo`
        # @param ZoneName: <p>节点可用区名称</p>
        # @type ZoneName: String

        attr_accessor :InstanceId, :UsedResource, :TotalResource, :InstanceStatus, :SubUin, :CreateTime, :ExpireTime, :AutoRenewFlag, :SpecId, :SpecAlias, :SpecFeatures, :CvmInstanceId, :ErrCode, :ErrMsg, :AvailableResource, :InstanceIP, :InstanceName, :CvmInstanceType, :AutoRenew, :Isolated, :RepairTaskInfo, :ZoneName

        def initialize(instanceid=nil, usedresource=nil, totalresource=nil, instancestatus=nil, subuin=nil, createtime=nil, expiretime=nil, autorenewflag=nil, specid=nil, specalias=nil, specfeatures=nil, cvminstanceid=nil, errcode=nil, errmsg=nil, availableresource=nil, instanceip=nil, instancename=nil, cvminstancetype=nil, autorenew=nil, isolated=nil, repairtaskinfo=nil, zonename=nil)
          @InstanceId = instanceid
          @UsedResource = usedresource
          @TotalResource = totalresource
          @InstanceStatus = instancestatus
          @SubUin = subuin
          @CreateTime = createtime
          @ExpireTime = expiretime
          @AutoRenewFlag = autorenewflag
          @SpecId = specid
          @SpecAlias = specalias
          @SpecFeatures = specfeatures
          @CvmInstanceId = cvminstanceid
          @ErrCode = errcode
          @ErrMsg = errmsg
          @AvailableResource = availableresource
          @InstanceIP = instanceip
          @InstanceName = instancename
          @CvmInstanceType = cvminstancetype
          @AutoRenew = autorenew
          @Isolated = isolated
          @RepairTaskInfo = repairtaskinfo
          @ZoneName = zonename
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['UsedResource'].nil?
            @UsedResource = ResourceInfo.new
            @UsedResource.deserialize(params['UsedResource'])
          end
          unless params['TotalResource'].nil?
            @TotalResource = ResourceInfo.new
            @TotalResource.deserialize(params['TotalResource'])
          end
          @InstanceStatus = params['InstanceStatus']
          @SubUin = params['SubUin']
          @CreateTime = params['CreateTime']
          @ExpireTime = params['ExpireTime']
          @AutoRenewFlag = params['AutoRenewFlag']
          @SpecId = params['SpecId']
          @SpecAlias = params['SpecAlias']
          @SpecFeatures = params['SpecFeatures']
          @CvmInstanceId = params['CvmInstanceId']
          @ErrCode = params['ErrCode']
          @ErrMsg = params['ErrMsg']
          unless params['AvailableResource'].nil?
            @AvailableResource = ResourceInfo.new
            @AvailableResource.deserialize(params['AvailableResource'])
          end
          @InstanceIP = params['InstanceIP']
          @InstanceName = params['InstanceName']
          @CvmInstanceType = params['CvmInstanceType']
          @AutoRenew = params['AutoRenew']
          @Isolated = params['Isolated']
          unless params['RepairTaskInfo'].nil?
            @RepairTaskInfo = RepairTaskInfo.new
            @RepairTaskInfo.deserialize(params['RepairTaskInfo'])
          end
          @ZoneName = params['ZoneName']
        end
      end

      # 内网调用信息
      class IntranetCallInfo < TencentCloud::Common::AbstractModel
        # @param IngressPrivateLinkInfo: 私有连接通道信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IngressPrivateLinkInfo: :class:`Tencentcloud::Tione.v20211111.models.IngressPrivateLinkInfo`
        # @param ServiceEIPInfo: 共享弹性网卡信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceEIPInfo: Array
        # @param DefaultInnerCallInfos: 默认内网调用信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultInnerCallInfos: Array
        # @param PrivateLinkInfos: 私有连接信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrivateLinkInfos: Array
        # @param PrivateLinkInfosV2: 基于新网关的私有连接信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrivateLinkInfosV2: Array

        attr_accessor :IngressPrivateLinkInfo, :ServiceEIPInfo, :DefaultInnerCallInfos, :PrivateLinkInfos, :PrivateLinkInfosV2

        def initialize(ingressprivatelinkinfo=nil, serviceeipinfo=nil, defaultinnercallinfos=nil, privatelinkinfos=nil, privatelinkinfosv2=nil)
          @IngressPrivateLinkInfo = ingressprivatelinkinfo
          @ServiceEIPInfo = serviceeipinfo
          @DefaultInnerCallInfos = defaultinnercallinfos
          @PrivateLinkInfos = privatelinkinfos
          @PrivateLinkInfosV2 = privatelinkinfosv2
        end

        def deserialize(params)
          unless params['IngressPrivateLinkInfo'].nil?
            @IngressPrivateLinkInfo = IngressPrivateLinkInfo.new
            @IngressPrivateLinkInfo.deserialize(params['IngressPrivateLinkInfo'])
          end
          unless params['ServiceEIPInfo'].nil?
            @ServiceEIPInfo = []
            params['ServiceEIPInfo'].each do |i|
              serviceeipinfo_tmp = ServiceEIPInfo.new
              serviceeipinfo_tmp.deserialize(i)
              @ServiceEIPInfo << serviceeipinfo_tmp
            end
          end
          unless params['DefaultInnerCallInfos'].nil?
            @DefaultInnerCallInfos = []
            params['DefaultInnerCallInfos'].each do |i|
              defaultinnercallinfo_tmp = DefaultInnerCallInfo.new
              defaultinnercallinfo_tmp.deserialize(i)
              @DefaultInnerCallInfos << defaultinnercallinfo_tmp
            end
          end
          unless params['PrivateLinkInfos'].nil?
            @PrivateLinkInfos = []
            params['PrivateLinkInfos'].each do |i|
              privatelinkinfo_tmp = PrivateLinkInfo.new
              privatelinkinfo_tmp.deserialize(i)
              @PrivateLinkInfos << privatelinkinfo_tmp
            end
          end
          unless params['PrivateLinkInfosV2'].nil?
            @PrivateLinkInfosV2 = []
            params['PrivateLinkInfosV2'].each do |i|
              privatelinkinfo_tmp = PrivateLinkInfo.new
              privatelinkinfo_tmp.deserialize(i)
              @PrivateLinkInfosV2 << privatelinkinfo_tmp
            end
          end
        end
      end

      # 描述label详细信息
      class LabelValue < TencentCloud::Common::AbstractModel
        # @param LabelName: 标签名称
        # @type LabelName: String
        # @param LabelColor: 标签的颜色
        # @type LabelColor: String

        attr_accessor :LabelName, :LabelColor

        def initialize(labelname=nil, labelcolor=nil)
          @LabelName = labelname
          @LabelColor = labelcolor
        end

        def deserialize(params)
          @LabelName = params['LabelName']
          @LabelColor = params['LabelColor']
        end
      end

      # 本地磁盘信息
      class LocalDisk < TencentCloud::Common::AbstractModel
        # @param InstanceId: 节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param LocalPath: 本地路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LocalPath: String

        attr_accessor :InstanceId, :LocalPath

        def initialize(instanceid=nil, localpath=nil)
          @InstanceId = instanceid
          @LocalPath = localpath
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @LocalPath = params['LocalPath']
        end
      end

      # 日志配置
      class LogConfig < TencentCloud::Common::AbstractModel
        # @param LogsetId: 日志需要投递到cls的日志集
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogsetId: String
        # @param TopicId: 日志需要投递到cls的主题
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicId: String

        attr_accessor :LogsetId, :TopicId

        def initialize(logsetid=nil, topicid=nil)
          @LogsetId = logsetid
          @TopicId = topicid
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
        end
      end

      # 单条日志数据结构
      class LogIdentity < TencentCloud::Common::AbstractModel
        # @param Id: <p>单条日志的ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Message: <p>单条日志的内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String
        # @param PodName: <p>这条日志对应的Pod名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodName: String
        # @param Timestamp: <p>日志的时间戳（RFC3339格式的时间字符串）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: String
        # @param PkgId: <p>日志上报请求包的ID</p>
        # @type PkgId: String
        # @param PkgLogId: <p>请求包内日志的ID</p>
        # @type PkgLogId: String

        attr_accessor :Id, :Message, :PodName, :Timestamp, :PkgId, :PkgLogId

        def initialize(id=nil, message=nil, podname=nil, timestamp=nil, pkgid=nil, pkglogid=nil)
          @Id = id
          @Message = message
          @PodName = podname
          @Timestamp = timestamp
          @PkgId = pkgid
          @PkgLogId = pkglogid
        end

        def deserialize(params)
          @Id = params['Id']
          @Message = params['Message']
          @PodName = params['PodName']
          @Timestamp = params['Timestamp']
          @PkgId = params['PkgId']
          @PkgLogId = params['PkgLogId']
        end
      end

      # 物料信息
      class MaterialInfo < TencentCloud::Common::AbstractModel
        # @param StorageType: 存储类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: String
        # @param CosPathInfo: Cos存储信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosPathInfo: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param MaterialName: 物料名，支持Code、Model
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaterialName: String
        # @param MaterialType: 物料类型，支持PreSet(预置)、 Custom(自定义)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaterialType: String
        # @param MountPath: 训练任务挂载路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MountPath: String

        attr_accessor :StorageType, :CosPathInfo, :MaterialName, :MaterialType, :MountPath

        def initialize(storagetype=nil, cospathinfo=nil, materialname=nil, materialtype=nil, mountpath=nil)
          @StorageType = storagetype
          @CosPathInfo = cospathinfo
          @MaterialName = materialname
          @MaterialType = materialtype
          @MountPath = mountpath
        end

        def deserialize(params)
          @StorageType = params['StorageType']
          unless params['CosPathInfo'].nil?
            @CosPathInfo = CosPathInfo.new
            @CosPathInfo.deserialize(params['CosPathInfo'])
          end
          @MaterialName = params['MaterialName']
          @MaterialType = params['MaterialType']
          @MountPath = params['MountPath']
        end
      end

      # 空间成员信息
      class MemberInfo < TencentCloud::Common::AbstractModel
        # @param SuperAdmins: <p>超管成员列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SuperAdmins: Array
        # @param Admins: <p>空间内管理员列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Admins: Array

        attr_accessor :SuperAdmins, :Admins

        def initialize(superadmins=nil, admins=nil)
          @SuperAdmins = superadmins
          @Admins = admins
        end

        def deserialize(params)
          unless params['SuperAdmins'].nil?
            @SuperAdmins = []
            params['SuperAdmins'].each do |i|
              userbriefinfo_tmp = UserBriefInfo.new
              userbriefinfo_tmp.deserialize(i)
              @SuperAdmins << userbriefinfo_tmp
            end
          end
          unless params['Admins'].nil?
            @Admins = []
            params['Admins'].each do |i|
              userbriefinfo_tmp = UserBriefInfo.new
              userbriefinfo_tmp.deserialize(i)
              @Admins << userbriefinfo_tmp
            end
          end
        end
      end

      # 对话输入内容
      class Message < TencentCloud::Common::AbstractModel
        # @param Role: 角色名。支持三个角色：system、user、assistant，其中system仅开头可出现一次，也可忽略。
        # @type Role: String
        # @param Content: 对话输入内容。
        # @type Content: String
        # @param MultiModalContents: 多模态对话输入内容，Content与MultiModalContents两者只需要填写其中一个即可，当对话中包含多模态对话信息时，则填写本参数
        # @type MultiModalContents: Array

        attr_accessor :Role, :Content, :MultiModalContents

        def initialize(role=nil, content=nil, multimodalcontents=nil)
          @Role = role
          @Content = content
          @MultiModalContents = multimodalcontents
        end

        def deserialize(params)
          @Role = params['Role']
          @Content = params['Content']
          unless params['MultiModalContents'].nil?
            @MultiModalContents = []
            params['MultiModalContents'].each do |i|
              multimodalcontent_tmp = MultiModalContent.new
              multimodalcontent_tmp.deserialize(i)
              @MultiModalContents << multimodalcontent_tmp
            end
          end
        end
      end

      # 指标数据
      class MetricData < TencentCloud::Common::AbstractModel
        # @param TaskId: 训练任务id
        # @type TaskId: String
        # @param Timestamp: 时间戳.unix timestamp,单位为秒
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timestamp: Integer
        # @param Uin: 用户uin
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uin: String
        # @param Epoch: 本次上报数据所处的训练周期数。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Epoch: Integer
        # @param Step: 本次上报数据所处的训练迭代次数。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Step: Integer
        # @param TotalSteps: 训练停止所需的迭代总数。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalSteps: Integer
        # @param Points: 数据点。数组元素为不同指标的数据。数组长度不超过10。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Points: Array

        attr_accessor :TaskId, :Timestamp, :Uin, :Epoch, :Step, :TotalSteps, :Points

        def initialize(taskid=nil, timestamp=nil, uin=nil, epoch=nil, step=nil, totalsteps=nil, points=nil)
          @TaskId = taskid
          @Timestamp = timestamp
          @Uin = uin
          @Epoch = epoch
          @Step = step
          @TotalSteps = totalsteps
          @Points = points
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Timestamp = params['Timestamp']
          @Uin = params['Uin']
          @Epoch = params['Epoch']
          @Step = params['Step']
          @TotalSteps = params['TotalSteps']
          unless params['Points'].nil?
            @Points = []
            params['Points'].each do |i|
              datapoint_tmp = DataPoint.new
              datapoint_tmp.deserialize(i)
              @Points << datapoint_tmp
            end
          end
        end
      end

      # 模型加速任务
      class ModelAccelerateTask < TencentCloud::Common::AbstractModel
        # @param ModelAccTaskId: 模型加速任务ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelAccTaskId: String
        # @param ModelAccTaskName: 模型加速任务名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelAccTaskName: String
        # @param ModelId: 模型ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelId: String
        # @param ModelName: 模型名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelName: String
        # @param ModelVersion: 模型版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelVersion: String
        # @param ModelSource: 模型来源
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelSource: String
        # @param OptimizationLevel: 优化级别
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OptimizationLevel: String
        # @param TaskStatus: 任务状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskStatus: String
        # @param ModelInputNum: input节点个数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelInputNum: Integer
        # @param ModelInputInfos: input节点信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelInputInfos: Array
        # @param GPUType: GPU型号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GPUType: String
        # @param ChargeType: 计费模式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChargeType: String
        # @param Speedup: 加速比
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Speedup: String
        # @param ModelInputPath: 模型输入cos路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelInputPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param ModelOutputPath: 模型输出cos路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelOutputPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param ErrorMsg: 错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMsg: String
        # @param AlgorithmFramework: 算法框架
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlgorithmFramework: String
        # @param WaitNumber: 排队个数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WaitNumber: Integer
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param TaskProgress: 任务进度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskProgress: Integer
        # @param ModelFormat: 模型格式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelFormat: String
        # @param TensorInfos: 模型Tensor信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TensorInfos: Array
        # @param HyperParameter: 模型专业参数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HyperParameter: :class:`Tencentcloud::Tione.v20211111.models.HyperParameter`
        # @param AccEngineVersion: 加速引擎版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccEngineVersion: String
        # @param Tags: 标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param IsSaved: 优化模型是否已保存到模型仓库
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsSaved: Boolean
        # @param ModelSignature: SAVED_MODEL保存时配置的签名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelSignature: String
        # @param QATModel: 是否是QAT模型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QATModel: Boolean
        # @param FrameworkVersion: 加速引擎对应的框架版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkVersion: String
        # @param ModelVersionId: 模型版本ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelVersionId: String
        # @param ResourceGroupId: 资源组id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param ResourceGroupName: 资源组名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupName: String

        attr_accessor :ModelAccTaskId, :ModelAccTaskName, :ModelId, :ModelName, :ModelVersion, :ModelSource, :OptimizationLevel, :TaskStatus, :ModelInputNum, :ModelInputInfos, :GPUType, :ChargeType, :Speedup, :ModelInputPath, :ModelOutputPath, :ErrorMsg, :AlgorithmFramework, :WaitNumber, :CreateTime, :TaskProgress, :ModelFormat, :TensorInfos, :HyperParameter, :AccEngineVersion, :Tags, :IsSaved, :ModelSignature, :QATModel, :FrameworkVersion, :ModelVersionId, :ResourceGroupId, :ResourceGroupName

        def initialize(modelacctaskid=nil, modelacctaskname=nil, modelid=nil, modelname=nil, modelversion=nil, modelsource=nil, optimizationlevel=nil, taskstatus=nil, modelinputnum=nil, modelinputinfos=nil, gputype=nil, chargetype=nil, speedup=nil, modelinputpath=nil, modeloutputpath=nil, errormsg=nil, algorithmframework=nil, waitnumber=nil, createtime=nil, taskprogress=nil, modelformat=nil, tensorinfos=nil, hyperparameter=nil, accengineversion=nil, tags=nil, issaved=nil, modelsignature=nil, qatmodel=nil, frameworkversion=nil, modelversionid=nil, resourcegroupid=nil, resourcegroupname=nil)
          @ModelAccTaskId = modelacctaskid
          @ModelAccTaskName = modelacctaskname
          @ModelId = modelid
          @ModelName = modelname
          @ModelVersion = modelversion
          @ModelSource = modelsource
          @OptimizationLevel = optimizationlevel
          @TaskStatus = taskstatus
          @ModelInputNum = modelinputnum
          @ModelInputInfos = modelinputinfos
          @GPUType = gputype
          @ChargeType = chargetype
          @Speedup = speedup
          @ModelInputPath = modelinputpath
          @ModelOutputPath = modeloutputpath
          @ErrorMsg = errormsg
          @AlgorithmFramework = algorithmframework
          @WaitNumber = waitnumber
          @CreateTime = createtime
          @TaskProgress = taskprogress
          @ModelFormat = modelformat
          @TensorInfos = tensorinfos
          @HyperParameter = hyperparameter
          @AccEngineVersion = accengineversion
          @Tags = tags
          @IsSaved = issaved
          @ModelSignature = modelsignature
          @QATModel = qatmodel
          @FrameworkVersion = frameworkversion
          @ModelVersionId = modelversionid
          @ResourceGroupId = resourcegroupid
          @ResourceGroupName = resourcegroupname
        end

        def deserialize(params)
          @ModelAccTaskId = params['ModelAccTaskId']
          @ModelAccTaskName = params['ModelAccTaskName']
          @ModelId = params['ModelId']
          @ModelName = params['ModelName']
          @ModelVersion = params['ModelVersion']
          @ModelSource = params['ModelSource']
          @OptimizationLevel = params['OptimizationLevel']
          @TaskStatus = params['TaskStatus']
          @ModelInputNum = params['ModelInputNum']
          unless params['ModelInputInfos'].nil?
            @ModelInputInfos = []
            params['ModelInputInfos'].each do |i|
              modelinputinfo_tmp = ModelInputInfo.new
              modelinputinfo_tmp.deserialize(i)
              @ModelInputInfos << modelinputinfo_tmp
            end
          end
          @GPUType = params['GPUType']
          @ChargeType = params['ChargeType']
          @Speedup = params['Speedup']
          unless params['ModelInputPath'].nil?
            @ModelInputPath = CosPathInfo.new
            @ModelInputPath.deserialize(params['ModelInputPath'])
          end
          unless params['ModelOutputPath'].nil?
            @ModelOutputPath = CosPathInfo.new
            @ModelOutputPath.deserialize(params['ModelOutputPath'])
          end
          @ErrorMsg = params['ErrorMsg']
          @AlgorithmFramework = params['AlgorithmFramework']
          @WaitNumber = params['WaitNumber']
          @CreateTime = params['CreateTime']
          @TaskProgress = params['TaskProgress']
          @ModelFormat = params['ModelFormat']
          @TensorInfos = params['TensorInfos']
          unless params['HyperParameter'].nil?
            @HyperParameter = HyperParameter.new
            @HyperParameter.deserialize(params['HyperParameter'])
          end
          @AccEngineVersion = params['AccEngineVersion']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @IsSaved = params['IsSaved']
          @ModelSignature = params['ModelSignature']
          @QATModel = params['QATModel']
          @FrameworkVersion = params['FrameworkVersion']
          @ModelVersionId = params['ModelVersionId']
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceGroupName = params['ResourceGroupName']
        end
      end

      # 优化模型版本列表
      class ModelAccelerateVersion < TencentCloud::Common::AbstractModel
        # @param ModelId: 模型id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelId: String
        # @param ModelVersionId: 优化模型版本id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelVersionId: String
        # @param ModelJobId: 优化任务id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelJobId: String
        # @param ModelJobName: 优化任务名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelJobName: String
        # @param ModelVersion: 优化后模型版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelVersion: String
        # @param SpeedUp: 加速比
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpeedUp: String
        # @param ModelSource: 模型来源/任务名称/任务版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelSource: :class:`Tencentcloud::Tione.v20211111.models.ModelSource`
        # @param CosPathInfo: 模型cos路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosPathInfo: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param ModelFormat: 模型规范
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelFormat: String
        # @param Status: 状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param Progress: 进度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Progress: Integer
        # @param ErrorMsg: 错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMsg: String
        # @param GPUType: GPU类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GPUType: String
        # @param ModelCosPath: 模型cos路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelCosPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`

        attr_accessor :ModelId, :ModelVersionId, :ModelJobId, :ModelJobName, :ModelVersion, :SpeedUp, :ModelSource, :CosPathInfo, :CreateTime, :ModelFormat, :Status, :Progress, :ErrorMsg, :GPUType, :ModelCosPath

        def initialize(modelid=nil, modelversionid=nil, modeljobid=nil, modeljobname=nil, modelversion=nil, speedup=nil, modelsource=nil, cospathinfo=nil, createtime=nil, modelformat=nil, status=nil, progress=nil, errormsg=nil, gputype=nil, modelcospath=nil)
          @ModelId = modelid
          @ModelVersionId = modelversionid
          @ModelJobId = modeljobid
          @ModelJobName = modeljobname
          @ModelVersion = modelversion
          @SpeedUp = speedup
          @ModelSource = modelsource
          @CosPathInfo = cospathinfo
          @CreateTime = createtime
          @ModelFormat = modelformat
          @Status = status
          @Progress = progress
          @ErrorMsg = errormsg
          @GPUType = gputype
          @ModelCosPath = modelcospath
        end

        def deserialize(params)
          @ModelId = params['ModelId']
          @ModelVersionId = params['ModelVersionId']
          @ModelJobId = params['ModelJobId']
          @ModelJobName = params['ModelJobName']
          @ModelVersion = params['ModelVersion']
          @SpeedUp = params['SpeedUp']
          unless params['ModelSource'].nil?
            @ModelSource = ModelSource.new
            @ModelSource.deserialize(params['ModelSource'])
          end
          unless params['CosPathInfo'].nil?
            @CosPathInfo = CosPathInfo.new
            @CosPathInfo.deserialize(params['CosPathInfo'])
          end
          @CreateTime = params['CreateTime']
          @ModelFormat = params['ModelFormat']
          @Status = params['Status']
          @Progress = params['Progress']
          @ErrorMsg = params['ErrorMsg']
          @GPUType = params['GPUType']
          unless params['ModelCosPath'].nil?
            @ModelCosPath = CosPathInfo.new
            @ModelCosPath.deserialize(params['ModelCosPath'])
          end
        end
      end

      # 模型描述信息
      class ModelInfo < TencentCloud::Common::AbstractModel
        # @param ModelVersionId: <p>模型版本id, DescribeTrainingModelVersion查询模型接口时的id<br>自动学习类型的模型填写自动学习的任务id</p>
        # @type ModelVersionId: String
        # @param ModelId: <p>模型id</p>
        # @type ModelId: String
        # @param ModelName: <p>模型名</p>
        # @type ModelName: String
        # @param ModelVersion: <p>模型版本</p>
        # @type ModelVersion: String
        # @param ModelSource: <p>模型来源</p>
        # @type ModelSource: String
        # @param CosPathInfo: <p>cos路径信息</p>
        # @type CosPathInfo: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param GooseFSx: <p>GooseFSx的配置，ModelSource为GooseFSx时有效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GooseFSx: :class:`Tencentcloud::Tione.v20211111.models.GooseFSx`
        # @param AlgorithmFramework: <p>模型对应的算法框架，预留</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlgorithmFramework: String
        # @param ModelType: <p>默认为 NORMAL, 已加速模型: ACCELERATE, 自动学习模型 AUTO_ML</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelType: String
        # @param ModelFormat: <p>模型格式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelFormat: String
        # @param IsPrivateModel: <p>是否为私有化大模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsPrivateModel: Boolean
        # @param ModelCategory: <p>模型的类别 多模态MultiModal, 文本大模型 LLM</p>
        # @type ModelCategory: String
        # @param PublicDataSource: <p>数据源的配置</p>
        # @type PublicDataSource: :class:`Tencentcloud::Tione.v20211111.models.PublicDataSourceFS`

        attr_accessor :ModelVersionId, :ModelId, :ModelName, :ModelVersion, :ModelSource, :CosPathInfo, :GooseFSx, :AlgorithmFramework, :ModelType, :ModelFormat, :IsPrivateModel, :ModelCategory, :PublicDataSource

        def initialize(modelversionid=nil, modelid=nil, modelname=nil, modelversion=nil, modelsource=nil, cospathinfo=nil, goosefsx=nil, algorithmframework=nil, modeltype=nil, modelformat=nil, isprivatemodel=nil, modelcategory=nil, publicdatasource=nil)
          @ModelVersionId = modelversionid
          @ModelId = modelid
          @ModelName = modelname
          @ModelVersion = modelversion
          @ModelSource = modelsource
          @CosPathInfo = cospathinfo
          @GooseFSx = goosefsx
          @AlgorithmFramework = algorithmframework
          @ModelType = modeltype
          @ModelFormat = modelformat
          @IsPrivateModel = isprivatemodel
          @ModelCategory = modelcategory
          @PublicDataSource = publicdatasource
        end

        def deserialize(params)
          @ModelVersionId = params['ModelVersionId']
          @ModelId = params['ModelId']
          @ModelName = params['ModelName']
          @ModelVersion = params['ModelVersion']
          @ModelSource = params['ModelSource']
          unless params['CosPathInfo'].nil?
            @CosPathInfo = CosPathInfo.new
            @CosPathInfo.deserialize(params['CosPathInfo'])
          end
          unless params['GooseFSx'].nil?
            @GooseFSx = GooseFSx.new
            @GooseFSx.deserialize(params['GooseFSx'])
          end
          @AlgorithmFramework = params['AlgorithmFramework']
          @ModelType = params['ModelType']
          @ModelFormat = params['ModelFormat']
          @IsPrivateModel = params['IsPrivateModel']
          @ModelCategory = params['ModelCategory']
          unless params['PublicDataSource'].nil?
            @PublicDataSource = PublicDataSourceFS.new
            @PublicDataSource.deserialize(params['PublicDataSource'])
          end
        end
      end

      # 模型输入信息
      class ModelInputInfo < TencentCloud::Common::AbstractModel
        # @param ModelInputType: input数据类型
        # FIXED：固定
        # RANGE：浮动
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelInputType: String
        # @param ModelInputDimension: input数据尺寸
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelInputDimension: Array

        attr_accessor :ModelInputType, :ModelInputDimension

        def initialize(modelinputtype=nil, modelinputdimension=nil)
          @ModelInputType = modelinputtype
          @ModelInputDimension = modelinputdimension
        end

        def deserialize(params)
          @ModelInputType = params['ModelInputType']
          @ModelInputDimension = params['ModelInputDimension']
        end
      end

      # 模型来源
      class ModelSource < TencentCloud::Common::AbstractModel
        # @param Source: 来源
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Source: String
        # @param JobName: 来源任务名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobName: String
        # @param JobVersion: 来源任务版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobVersion: String
        # @param JobId: 来源任务id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobId: String
        # @param ModelName: 模型名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelName: String
        # @param AlgorithmFramework: 算法框架
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlgorithmFramework: String
        # @param TrainingPreference: 训练偏好
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainingPreference: String
        # @param ReasoningEnvironmentSource: 推理环境来源，SYSTEM/CUSTOM
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReasoningEnvironmentSource: String
        # @param ReasoningEnvironment: 推理环境
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReasoningEnvironment: String
        # @param ReasoningEnvironmentId: 推理环境id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReasoningEnvironmentId: String
        # @param ReasoningImageInfo: 自定义推理环境
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReasoningImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`

        attr_accessor :Source, :JobName, :JobVersion, :JobId, :ModelName, :AlgorithmFramework, :TrainingPreference, :ReasoningEnvironmentSource, :ReasoningEnvironment, :ReasoningEnvironmentId, :ReasoningImageInfo

        def initialize(source=nil, jobname=nil, jobversion=nil, jobid=nil, modelname=nil, algorithmframework=nil, trainingpreference=nil, reasoningenvironmentsource=nil, reasoningenvironment=nil, reasoningenvironmentid=nil, reasoningimageinfo=nil)
          @Source = source
          @JobName = jobname
          @JobVersion = jobversion
          @JobId = jobid
          @ModelName = modelname
          @AlgorithmFramework = algorithmframework
          @TrainingPreference = trainingpreference
          @ReasoningEnvironmentSource = reasoningenvironmentsource
          @ReasoningEnvironment = reasoningenvironment
          @ReasoningEnvironmentId = reasoningenvironmentid
          @ReasoningImageInfo = reasoningimageinfo
        end

        def deserialize(params)
          @Source = params['Source']
          @JobName = params['JobName']
          @JobVersion = params['JobVersion']
          @JobId = params['JobId']
          @ModelName = params['ModelName']
          @AlgorithmFramework = params['AlgorithmFramework']
          @TrainingPreference = params['TrainingPreference']
          @ReasoningEnvironmentSource = params['ReasoningEnvironmentSource']
          @ReasoningEnvironment = params['ReasoningEnvironment']
          @ReasoningEnvironmentId = params['ReasoningEnvironmentId']
          unless params['ReasoningImageInfo'].nil?
            @ReasoningImageInfo = ImageInfo.new
            @ReasoningImageInfo.deserialize(params['ReasoningImageInfo'])
          end
        end
      end

      # ModifyModelServiceAuthToken请求参数结构体
      class ModifyModelServiceAuthTokenRequest < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: <p>服务组 id</p>
        # @type ServiceGroupId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param NeedReset: <p>是否需要重置，如果为 true，重置 token 值</p>
        # @type NeedReset: Boolean
        # @param AuthToken: <p>AuthToken 数据</p>
        # @type AuthToken: :class:`Tencentcloud::Tione.v20211111.models.AuthToken`

        attr_accessor :ServiceGroupId, :TiProjectId, :NeedReset, :AuthToken

        def initialize(servicegroupid=nil, tiprojectid=nil, needreset=nil, authtoken=nil)
          @ServiceGroupId = servicegroupid
          @TiProjectId = tiprojectid
          @NeedReset = needreset
          @AuthToken = authtoken
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @TiProjectId = params['TiProjectId']
          @NeedReset = params['NeedReset']
          unless params['AuthToken'].nil?
            @AuthToken = AuthToken.new
            @AuthToken.deserialize(params['AuthToken'])
          end
        end
      end

      # ModifyModelServiceAuthToken返回参数结构体
      class ModifyModelServiceAuthTokenResponse < TencentCloud::Common::AbstractModel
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

      # ModifyModelServiceAuthorization请求参数结构体
      class ModifyModelServiceAuthorizationRequest < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: 服务组Id
        # @type ServiceGroupId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param AuthorizationEnable: 是否开启鉴权,true表示开启
        # @type AuthorizationEnable: Boolean

        attr_accessor :ServiceGroupId, :TiProjectId, :AuthorizationEnable

        def initialize(servicegroupid=nil, tiprojectid=nil, authorizationenable=nil)
          @ServiceGroupId = servicegroupid
          @TiProjectId = tiprojectid
          @AuthorizationEnable = authorizationenable
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @TiProjectId = params['TiProjectId']
          @AuthorizationEnable = params['AuthorizationEnable']
        end
      end

      # ModifyModelServiceAuthorization返回参数结构体
      class ModifyModelServiceAuthorizationResponse < TencentCloud::Common::AbstractModel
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

      # ModifyModelService请求参数结构体
      class ModifyModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param ServiceId: <p>服务id</p>
        # @type ServiceId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ModelInfo: <p>模型信息，需要挂载模型时填写</p>
        # @type ModelInfo: :class:`Tencentcloud::Tione.v20211111.models.ModelInfo`
        # @param ImageInfo: <p>镜像信息，配置服务运行所需的镜像地址等信息</p>
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param Env: <p>环境变量，可选参数，用于配置容器中的环境变量</p>
        # @type Env: Array
        # @param Resources: <p>资源描述，指定预付费模式下的cpu,mem,gpu等信息，后付费无需填写</p>
        # @type Resources: :class:`Tencentcloud::Tione.v20211111.models.ResourceInfo`
        # @param InstanceType: <p>使用DescribeBillingSpecs接口返回的规格列表中的值，或者参考实例列表:<br>TI.S.MEDIUM.POST    2C4G<br>TI.S.LARGE.POST    4C8G<br>TI.S.2XLARGE16.POST    8C16G<br>TI.S.2XLARGE32.POST    8C32G<br>TI.S.4XLARGE32.POST    16C32G<br>TI.S.4XLARGE64.POST    16C64G<br>TI.S.6XLARGE48.POST    24C48G<br>TI.S.6XLARGE96.POST    24C96G<br>TI.S.8XLARGE64.POST    32C64G<br>TI.S.8XLARGE128.POST 32C128G<br>TI.GN7.LARGE20.POST    4C20G T4<em>1/4<br>TI.GN7.2XLARGE40.POST    10C40G T4</em>1/2<br>TI.GN7.2XLARGE32.POST    8C32G T4<em>1<br>TI.GN7.5XLARGE80.POST    20C80G T4</em>1<br>TI.GN7.8XLARGE128.POST    32C128G T4<em>1<br>TI.GN7.10XLARGE160.POST    40C160G T4</em>2<br>TI.GN7.20XLARGE320.POST    80C320G T4*4</p>
        # @type InstanceType: String
        # @param ScaleMode: <p>扩缩容类型 支持：自动 - &quot;AUTO&quot;, 手动 - &quot;MANUAL&quot;</p>
        # @type ScaleMode: String
        # @param Replicas: <p>实例数量, 不同计费模式和调节模式下对应关系如下<br>PREPAID 和 POSTPAID_BY_HOUR:<br>手动调节模式下对应 实例数量<br>自动调节模式下对应 基于时间的默认策略的实例数量<br>HYBRID_PAID:<br>后付费实例手动调节模式下对应 实例数量<br>后付费实例自动调节模式下对应 时间策略的默认策略的实例数量</p>
        # @type Replicas: Integer
        # @param HorizontalPodAutoscaler: <p>自动伸缩信息</p>
        # @type HorizontalPodAutoscaler: :class:`Tencentcloud::Tione.v20211111.models.HorizontalPodAutoscaler`
        # @param LogEnable: <p>是否开启日志投递，开启后需填写配置投递到指定cls</p>
        # @type LogEnable: Boolean
        # @param LogConfig: <p>日志配置，需要投递服务日志到指定cls时填写</p>
        # @type LogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param ServiceAction: <p>特殊更新行为： &quot;STOP&quot;: 停止, &quot;RESUME&quot;: 重启, &quot;SCALE&quot;: 扩缩容, 存在这些特殊更新行为时，会忽略其他更新字段</p>
        # @type ServiceAction: String
        # @param ServiceDescription: <p>服务的描述</p>
        # @type ServiceDescription: String
        # @param ScaleStrategy: <p>自动伸缩策略</p>
        # @type ScaleStrategy: String
        # @param CronScaleJobs: <p>自动伸缩策略配置 HPA : 通过HPA进行弹性伸缩 CRON 通过定时任务进行伸缩</p>
        # @type CronScaleJobs: Array
        # @param HybridBillingPrepaidReplicas: <p>计费模式[HYBRID_PAID]时生效, 用于标识混合计费模式下的预付费实例数, 若不填则默认为1</p>
        # @type HybridBillingPrepaidReplicas: Integer
        # @param ModelHotUpdateEnable: <p>是否开启模型的热更新。默认不开启</p>
        # @type ModelHotUpdateEnable: Boolean
        # @param ScheduledAction: <p>定时停止配置</p>
        # @type ScheduledAction: :class:`Tencentcloud::Tione.v20211111.models.ScheduledAction`
        # @param ServiceLimit: <p>服务限速限流相关配置</p>
        # @type ServiceLimit: :class:`Tencentcloud::Tione.v20211111.models.ServiceLimit`
        # @param VolumeMount: <p>挂载配置，目前只支持CFS</p>
        # @type VolumeMount: :class:`Tencentcloud::Tione.v20211111.models.VolumeMount`
        # @param ModelTurboEnable: <p>是否开启模型的加速, 仅对StableDiffusion(动态加速)格式的模型有效。默认不开启</p>
        # @type ModelTurboEnable: Boolean
        # @param Command: <p>服务的启动命令，如遇特殊字符导致配置失败，可使用CommandBase64参数</p>
        # @type Command: String
        # @param ServiceEIP: <p>是否开启TIONE内网访问外部，此功能仅支持后付费机型与从TIONE平台购买的预付费机型；使用从CVM选择资源组时此配置不生效。</p>
        # @type ServiceEIP: :class:`Tencentcloud::Tione.v20211111.models.ServiceEIP`
        # @param CommandBase64: <p>服务的启动命令，以base64格式进行输入，与Command同时配置时，仅当前参数生效</p>
        # @type CommandBase64: String
        # @param ServicePort: <p>服务端口，仅在非内置镜像时生效，默认8501。不支持输入8501-8510,6006,9092</p>
        # @type ServicePort: Integer
        # @param InstancePerReplicas: <p>单副本下的实例数，仅在部署类型为DIST时生效，默认1</p>
        # @type InstancePerReplicas: Integer
        # @param TerminationGracePeriodSeconds: <p>服务的优雅退出时限。单位为秒，默认值为30，最小为1</p>
        # @type TerminationGracePeriodSeconds: Integer
        # @param PreStopCommand: <p>服务实例停止前执行的命令，执行完毕或执行时间超过优雅退出时限后实例结束</p>
        # @type PreStopCommand: Array
        # @param GrpcEnable: <p>是否启动grpc端口</p>
        # @type GrpcEnable: Boolean
        # @param HealthProbe: <p>健康探针</p>
        # @type HealthProbe: :class:`Tencentcloud::Tione.v20211111.models.HealthProbe`
        # @param RollingUpdate: <p>滚动更新策略</p>
        # @type RollingUpdate: :class:`Tencentcloud::Tione.v20211111.models.RollingUpdate`
        # @param Sidecar: <p>sidecar配置</p>
        # @type Sidecar: :class:`Tencentcloud::Tione.v20211111.models.SidecarSpec`
        # @param ResourceGroupId: <p>资源组 id</p>
        # @type ResourceGroupId: String
        # @param VolumeMounts: <p>数据盘批量挂载配置，当前仅支持CFS，仅针对“模型来源-腾讯云存储、模型来源-腾讯云容器镜像、模型来源-资源组、模型来源-数据源”。</p>
        # @type VolumeMounts: Array
        # @param SchedulingStrategy: <p>调度策略 [binpack] 优先占满整机，尽量避免碎卡（默认值）[spread] 优先分散在各个节点，确保服务高可用</p>
        # @type SchedulingStrategy: String
        # @param TargetProjectId: <p>目标工作空间，不为0则进行迁移，源服务只允许在默认空间</p>
        # @type TargetProjectId: Integer
        # @param InferTemplateId: <p>推理模板 ID，在内置大模型场景下使用</p>
        # @type InferTemplateId: String
        # @param Priority: <p>服务的优先级</p><p>取值范围：[0, 9]</p>
        # @type Priority: Integer

        attr_accessor :ServiceId, :TiProjectId, :ModelInfo, :ImageInfo, :Env, :Resources, :InstanceType, :ScaleMode, :Replicas, :HorizontalPodAutoscaler, :LogEnable, :LogConfig, :ServiceAction, :ServiceDescription, :ScaleStrategy, :CronScaleJobs, :HybridBillingPrepaidReplicas, :ModelHotUpdateEnable, :ScheduledAction, :ServiceLimit, :VolumeMount, :ModelTurboEnable, :Command, :ServiceEIP, :CommandBase64, :ServicePort, :InstancePerReplicas, :TerminationGracePeriodSeconds, :PreStopCommand, :GrpcEnable, :HealthProbe, :RollingUpdate, :Sidecar, :ResourceGroupId, :VolumeMounts, :SchedulingStrategy, :TargetProjectId, :InferTemplateId, :Priority

        def initialize(serviceid=nil, tiprojectid=nil, modelinfo=nil, imageinfo=nil, env=nil, resources=nil, instancetype=nil, scalemode=nil, replicas=nil, horizontalpodautoscaler=nil, logenable=nil, logconfig=nil, serviceaction=nil, servicedescription=nil, scalestrategy=nil, cronscalejobs=nil, hybridbillingprepaidreplicas=nil, modelhotupdateenable=nil, scheduledaction=nil, servicelimit=nil, volumemount=nil, modelturboenable=nil, command=nil, serviceeip=nil, commandbase64=nil, serviceport=nil, instanceperreplicas=nil, terminationgraceperiodseconds=nil, prestopcommand=nil, grpcenable=nil, healthprobe=nil, rollingupdate=nil, sidecar=nil, resourcegroupid=nil, volumemounts=nil, schedulingstrategy=nil, targetprojectid=nil, infertemplateid=nil, priority=nil)
          @ServiceId = serviceid
          @TiProjectId = tiprojectid
          @ModelInfo = modelinfo
          @ImageInfo = imageinfo
          @Env = env
          @Resources = resources
          @InstanceType = instancetype
          @ScaleMode = scalemode
          @Replicas = replicas
          @HorizontalPodAutoscaler = horizontalpodautoscaler
          @LogEnable = logenable
          @LogConfig = logconfig
          @ServiceAction = serviceaction
          @ServiceDescription = servicedescription
          @ScaleStrategy = scalestrategy
          @CronScaleJobs = cronscalejobs
          @HybridBillingPrepaidReplicas = hybridbillingprepaidreplicas
          @ModelHotUpdateEnable = modelhotupdateenable
          @ScheduledAction = scheduledaction
          @ServiceLimit = servicelimit
          @VolumeMount = volumemount
          @ModelTurboEnable = modelturboenable
          @Command = command
          @ServiceEIP = serviceeip
          @CommandBase64 = commandbase64
          @ServicePort = serviceport
          @InstancePerReplicas = instanceperreplicas
          @TerminationGracePeriodSeconds = terminationgraceperiodseconds
          @PreStopCommand = prestopcommand
          @GrpcEnable = grpcenable
          @HealthProbe = healthprobe
          @RollingUpdate = rollingupdate
          @Sidecar = sidecar
          @ResourceGroupId = resourcegroupid
          @VolumeMounts = volumemounts
          @SchedulingStrategy = schedulingstrategy
          @TargetProjectId = targetprojectid
          @InferTemplateId = infertemplateid
          @Priority = priority
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @TiProjectId = params['TiProjectId']
          unless params['ModelInfo'].nil?
            @ModelInfo = ModelInfo.new
            @ModelInfo.deserialize(params['ModelInfo'])
          end
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          unless params['Env'].nil?
            @Env = []
            params['Env'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @Env << envvar_tmp
            end
          end
          unless params['Resources'].nil?
            @Resources = ResourceInfo.new
            @Resources.deserialize(params['Resources'])
          end
          @InstanceType = params['InstanceType']
          @ScaleMode = params['ScaleMode']
          @Replicas = params['Replicas']
          unless params['HorizontalPodAutoscaler'].nil?
            @HorizontalPodAutoscaler = HorizontalPodAutoscaler.new
            @HorizontalPodAutoscaler.deserialize(params['HorizontalPodAutoscaler'])
          end
          @LogEnable = params['LogEnable']
          unless params['LogConfig'].nil?
            @LogConfig = LogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          @ServiceAction = params['ServiceAction']
          @ServiceDescription = params['ServiceDescription']
          @ScaleStrategy = params['ScaleStrategy']
          unless params['CronScaleJobs'].nil?
            @CronScaleJobs = []
            params['CronScaleJobs'].each do |i|
              cronscalejob_tmp = CronScaleJob.new
              cronscalejob_tmp.deserialize(i)
              @CronScaleJobs << cronscalejob_tmp
            end
          end
          @HybridBillingPrepaidReplicas = params['HybridBillingPrepaidReplicas']
          @ModelHotUpdateEnable = params['ModelHotUpdateEnable']
          unless params['ScheduledAction'].nil?
            @ScheduledAction = ScheduledAction.new
            @ScheduledAction.deserialize(params['ScheduledAction'])
          end
          unless params['ServiceLimit'].nil?
            @ServiceLimit = ServiceLimit.new
            @ServiceLimit.deserialize(params['ServiceLimit'])
          end
          unless params['VolumeMount'].nil?
            @VolumeMount = VolumeMount.new
            @VolumeMount.deserialize(params['VolumeMount'])
          end
          @ModelTurboEnable = params['ModelTurboEnable']
          @Command = params['Command']
          unless params['ServiceEIP'].nil?
            @ServiceEIP = ServiceEIP.new
            @ServiceEIP.deserialize(params['ServiceEIP'])
          end
          @CommandBase64 = params['CommandBase64']
          @ServicePort = params['ServicePort']
          @InstancePerReplicas = params['InstancePerReplicas']
          @TerminationGracePeriodSeconds = params['TerminationGracePeriodSeconds']
          @PreStopCommand = params['PreStopCommand']
          @GrpcEnable = params['GrpcEnable']
          unless params['HealthProbe'].nil?
            @HealthProbe = HealthProbe.new
            @HealthProbe.deserialize(params['HealthProbe'])
          end
          unless params['RollingUpdate'].nil?
            @RollingUpdate = RollingUpdate.new
            @RollingUpdate.deserialize(params['RollingUpdate'])
          end
          unless params['Sidecar'].nil?
            @Sidecar = SidecarSpec.new
            @Sidecar.deserialize(params['Sidecar'])
          end
          @ResourceGroupId = params['ResourceGroupId']
          unless params['VolumeMounts'].nil?
            @VolumeMounts = []
            params['VolumeMounts'].each do |i|
              volumemount_tmp = VolumeMount.new
              volumemount_tmp.deserialize(i)
              @VolumeMounts << volumemount_tmp
            end
          end
          @SchedulingStrategy = params['SchedulingStrategy']
          @TargetProjectId = params['TargetProjectId']
          @InferTemplateId = params['InferTemplateId']
          @Priority = params['Priority']
        end
      end

      # ModifyModelService返回参数结构体
      class ModifyModelServiceResponse < TencentCloud::Common::AbstractModel
        # @param Service: <p>生成的模型服务</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Service: :class:`Tencentcloud::Tione.v20211111.models.Service`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Service, :RequestId

        def initialize(service=nil, requestid=nil)
          @Service = service
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Service'].nil?
            @Service = Service.new
            @Service.deserialize(params['Service'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyNotebook请求参数结构体
      class ModifyNotebookRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>notebook id</p>
        # @type Id: String
        # @param Name: <p>名称。不超过60个字符，仅支持中英文、数字、下划线&quot;_&quot;、短横&quot;-&quot;，只能以中英文、数字开头</p>
        # @type Name: String
        # @param ChargeType: <p>（不允许修改）计算资源付费模式 ，可选值为：<br>PREPAID：预付费，即包年包月<br>POSTPAID_BY_HOUR：按小时后付费</p>
        # @type ChargeType: String
        # @param ResourceConf: <p>计算资源配置</p>
        # @type ResourceConf: :class:`Tencentcloud::Tione.v20211111.models.ResourceConf`
        # @param AutoStopping: <p>是否自动停止</p>
        # @type AutoStopping: Boolean
        # @param DirectInternetAccess: <p>是否访问公网</p>
        # @type DirectInternetAccess: Boolean
        # @param RootAccess: <p>是否ROOT权限</p>
        # @type RootAccess: Boolean
        # @param LogEnable: <p>是否上报日志</p>
        # @type LogEnable: Boolean
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param ResourceGroupId: <p>资源组ID(for预付费)</p>
        # @type ResourceGroupId: String
        # @param VpcId: <p>（不允许修改）Vpc-Id</p>
        # @type VpcId: String
        # @param SubnetId: <p>（不允许修改）子网Id</p>
        # @type SubnetId: String
        # @param VolumeSizeInGB: <p>存储卷大小，单位GB</p>
        # @type VolumeSizeInGB: Integer
        # @param VolumeSourceType: <p>（不允许修改）存储的类型。取值包含：<br>    FREE:    预付费的免费存储<br>    CLOUD_PREMIUM： 高性能云硬盘<br>    CLOUD_SSD： SSD云硬盘<br>    CFS:     CFS存储，包含NFS和turbo</p>
        # @type VolumeSourceType: String
        # @param VolumeSourceCFS: <p>（不允许修改）CFS存储的配置</p>
        # @type VolumeSourceCFS: :class:`Tencentcloud::Tione.v20211111.models.CFSConfig`
        # @param LogConfig: <p>日志配置</p>
        # @type LogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param LifecycleScriptId: <p>生命周期脚本的ID</p>
        # @type LifecycleScriptId: String
        # @param DefaultCodeRepoId: <p>默认GIT存储库的ID</p>
        # @type DefaultCodeRepoId: String
        # @param AdditionalCodeRepoIds: <p>其他GIT存储库的ID，最多3个</p>
        # @type AdditionalCodeRepoIds: Array
        # @param AutomaticStopTime: <p>自动停止时间，单位小时</p>
        # @type AutomaticStopTime: Integer
        # @param Tags: <p>标签配置</p>
        # @type Tags: Array
        # @param DataConfigs: <p>数据配置，只支持WEDATA_HDFS</p>
        # @type DataConfigs: Array
        # @param ImageInfo: <p>镜像信息</p>
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param ImageType: <p>镜像类型，包括SYSTEM、TCR、CCR</p>
        # @type ImageType: String
        # @param SSHConfig: <p>SSH配置</p>
        # @type SSHConfig: :class:`Tencentcloud::Tione.v20211111.models.SSHConfig`
        # @param Envs: <p>自定义环境变量</p>
        # @type Envs: Array
        # @param Description: <p>描述</p>
        # @type Description: String

        attr_accessor :Id, :Name, :ChargeType, :ResourceConf, :AutoStopping, :DirectInternetAccess, :RootAccess, :LogEnable, :TiProjectId, :ResourceGroupId, :VpcId, :SubnetId, :VolumeSizeInGB, :VolumeSourceType, :VolumeSourceCFS, :LogConfig, :LifecycleScriptId, :DefaultCodeRepoId, :AdditionalCodeRepoIds, :AutomaticStopTime, :Tags, :DataConfigs, :ImageInfo, :ImageType, :SSHConfig, :Envs, :Description

        def initialize(id=nil, name=nil, chargetype=nil, resourceconf=nil, autostopping=nil, directinternetaccess=nil, rootaccess=nil, logenable=nil, tiprojectid=nil, resourcegroupid=nil, vpcid=nil, subnetid=nil, volumesizeingb=nil, volumesourcetype=nil, volumesourcecfs=nil, logconfig=nil, lifecyclescriptid=nil, defaultcoderepoid=nil, additionalcoderepoids=nil, automaticstoptime=nil, tags=nil, dataconfigs=nil, imageinfo=nil, imagetype=nil, sshconfig=nil, envs=nil, description=nil)
          @Id = id
          @Name = name
          @ChargeType = chargetype
          @ResourceConf = resourceconf
          @AutoStopping = autostopping
          @DirectInternetAccess = directinternetaccess
          @RootAccess = rootaccess
          @LogEnable = logenable
          @TiProjectId = tiprojectid
          @ResourceGroupId = resourcegroupid
          @VpcId = vpcid
          @SubnetId = subnetid
          @VolumeSizeInGB = volumesizeingb
          @VolumeSourceType = volumesourcetype
          @VolumeSourceCFS = volumesourcecfs
          @LogConfig = logconfig
          @LifecycleScriptId = lifecyclescriptid
          @DefaultCodeRepoId = defaultcoderepoid
          @AdditionalCodeRepoIds = additionalcoderepoids
          @AutomaticStopTime = automaticstoptime
          @Tags = tags
          @DataConfigs = dataconfigs
          @ImageInfo = imageinfo
          @ImageType = imagetype
          @SSHConfig = sshconfig
          @Envs = envs
          @Description = description
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @ChargeType = params['ChargeType']
          unless params['ResourceConf'].nil?
            @ResourceConf = ResourceConf.new
            @ResourceConf.deserialize(params['ResourceConf'])
          end
          @AutoStopping = params['AutoStopping']
          @DirectInternetAccess = params['DirectInternetAccess']
          @RootAccess = params['RootAccess']
          @LogEnable = params['LogEnable']
          @TiProjectId = params['TiProjectId']
          @ResourceGroupId = params['ResourceGroupId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @VolumeSizeInGB = params['VolumeSizeInGB']
          @VolumeSourceType = params['VolumeSourceType']
          unless params['VolumeSourceCFS'].nil?
            @VolumeSourceCFS = CFSConfig.new
            @VolumeSourceCFS.deserialize(params['VolumeSourceCFS'])
          end
          unless params['LogConfig'].nil?
            @LogConfig = LogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          @LifecycleScriptId = params['LifecycleScriptId']
          @DefaultCodeRepoId = params['DefaultCodeRepoId']
          @AdditionalCodeRepoIds = params['AdditionalCodeRepoIds']
          @AutomaticStopTime = params['AutomaticStopTime']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['DataConfigs'].nil?
            @DataConfigs = []
            params['DataConfigs'].each do |i|
              dataconfig_tmp = DataConfig.new
              dataconfig_tmp.deserialize(i)
              @DataConfigs << dataconfig_tmp
            end
          end
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          @ImageType = params['ImageType']
          unless params['SSHConfig'].nil?
            @SSHConfig = SSHConfig.new
            @SSHConfig.deserialize(params['SSHConfig'])
          end
          unless params['Envs'].nil?
            @Envs = []
            params['Envs'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @Envs << envvar_tmp
            end
          end
          @Description = params['Description']
        end
      end

      # ModifyNotebook返回参数结构体
      class ModifyNotebookResponse < TencentCloud::Common::AbstractModel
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

      # ModifyNotebookTags请求参数结构体
      class ModifyNotebookTagsRequest < TencentCloud::Common::AbstractModel
        # @param Id: Notebook Id
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Tags: Notebook修改标签集合
        # @type Tags: Array

        attr_accessor :Id, :TiProjectId, :Tags

        def initialize(id=nil, tiprojectid=nil, tags=nil)
          @Id = id
          @TiProjectId = tiprojectid
          @Tags = tags
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # ModifyNotebookTags返回参数结构体
      class ModifyNotebookTagsResponse < TencentCloud::Common::AbstractModel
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

      # ModifyRoleAccessRules请求参数结构体
      class ModifyRoleAccessRulesRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ModifyRoleAccessRules返回参数结构体
      class ModifyRoleAccessRulesResponse < TencentCloud::Common::AbstractModel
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

      # ModifyRole请求参数结构体
      class ModifyRoleRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param RoleId: <p>角色ID</p>
        # @type RoleId: String
        # @param RoleName: <p>角色名称</p>
        # @type RoleName: String
        # @param Description: <p>描述</p>
        # @type Description: String

        attr_accessor :TiProjectId, :RoleId, :RoleName, :Description

        def initialize(tiprojectid=nil, roleid=nil, rolename=nil, description=nil)
          @TiProjectId = tiprojectid
          @RoleId = roleid
          @RoleName = rolename
          @Description = description
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @RoleId = params['RoleId']
          @RoleName = params['RoleName']
          @Description = params['Description']
        end
      end

      # ModifyRole返回参数结构体
      class ModifyRoleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyRoleUserGrant请求参数结构体
      class ModifyRoleUserGrantRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param RoleIds: <p>角色ID列表</p>
        # @type RoleIds: Array
        # @param SubUins: <p>用户UIN列表</p>
        # @type SubUins: Array
        # @param Grant: <p>授权方式</p>
        # @type Grant: String

        attr_accessor :TiProjectId, :RoleIds, :SubUins, :Grant

        def initialize(tiprojectid=nil, roleids=nil, subuins=nil, grant=nil)
          @TiProjectId = tiprojectid
          @RoleIds = roleids
          @SubUins = subuins
          @Grant = grant
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @RoleIds = params['RoleIds']
          @SubUins = params['SubUins']
          @Grant = params['Grant']
        end
      end

      # ModifyRoleUserGrant返回参数结构体
      class ModifyRoleUserGrantResponse < TencentCloud::Common::AbstractModel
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

      # ModifyServiceGroupWeights请求参数结构体
      class ModifyServiceGroupWeightsRequest < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: 服务组id
        # @type ServiceGroupId: String
        # @param Weights: 权重设置
        # @type Weights: Array
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :ServiceGroupId, :Weights, :TiProjectId

        def initialize(servicegroupid=nil, weights=nil, tiprojectid=nil)
          @ServiceGroupId = servicegroupid
          @Weights = weights
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          unless params['Weights'].nil?
            @Weights = []
            params['Weights'].each do |i|
              weightentry_tmp = WeightEntry.new
              weightentry_tmp.deserialize(i)
              @Weights << weightentry_tmp
            end
          end
          @TiProjectId = params['TiProjectId']
        end
      end

      # ModifyServiceGroupWeights返回参数结构体
      class ModifyServiceGroupWeightsResponse < TencentCloud::Common::AbstractModel
        # @param ServiceGroup: 更新权重后的服务组信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceGroup: :class:`Tencentcloud::Tione.v20211111.models.ServiceGroup`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ServiceGroup, :RequestId

        def initialize(servicegroup=nil, requestid=nil)
          @ServiceGroup = servicegroup
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ServiceGroup'].nil?
            @ServiceGroup = ServiceGroup.new
            @ServiceGroup.deserialize(params['ServiceGroup'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyTrainingTaskSchedulingPolicy请求参数结构体
      class ModifyTrainingTaskSchedulingPolicyRequest < TencentCloud::Common::AbstractModel
        # @param TrainingTaskId: <p>训练任务 id</p>
        # @type TrainingTaskId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param CrossResourceGroupScheduling: <p>是否开启跨资源组调度。缺省为 false，仅改优先级时若任务已开启需显式传 true，否则会被关闭。</p>
        # @type CrossResourceGroupScheduling: Boolean
        # @param SchedulePolicy: <p>调度策略</p>
        # @type SchedulePolicy: :class:`Tencentcloud::Tione.v20211111.models.SchedulePolicy`

        attr_accessor :TrainingTaskId, :TiProjectId, :CrossResourceGroupScheduling, :SchedulePolicy

        def initialize(trainingtaskid=nil, tiprojectid=nil, crossresourcegroupscheduling=nil, schedulepolicy=nil)
          @TrainingTaskId = trainingtaskid
          @TiProjectId = tiprojectid
          @CrossResourceGroupScheduling = crossresourcegroupscheduling
          @SchedulePolicy = schedulepolicy
        end

        def deserialize(params)
          @TrainingTaskId = params['TrainingTaskId']
          @TiProjectId = params['TiProjectId']
          @CrossResourceGroupScheduling = params['CrossResourceGroupScheduling']
          unless params['SchedulePolicy'].nil?
            @SchedulePolicy = SchedulePolicy.new
            @SchedulePolicy.deserialize(params['SchedulePolicy'])
          end
        end
      end

      # ModifyTrainingTaskSchedulingPolicy返回参数结构体
      class ModifyTrainingTaskSchedulingPolicyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyUserGrant请求参数结构体
      class ModifyUserGrantRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param SubUins: <p>用户列表</p>
        # @type SubUins: Array
        # @param RoleIds: <p>角色列表</p>
        # @type RoleIds: Array
        # @param Grant: <p>授权类型</p>
        # @type Grant: String

        attr_accessor :TiProjectId, :SubUins, :RoleIds, :Grant

        def initialize(tiprojectid=nil, subuins=nil, roleids=nil, grant=nil)
          @TiProjectId = tiprojectid
          @SubUins = subuins
          @RoleIds = roleids
          @Grant = grant
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @SubUins = params['SubUins']
          @RoleIds = params['RoleIds']
          @Grant = params['Grant']
        end
      end

      # ModifyUserGrant返回参数结构体
      class ModifyUserGrantResponse < TencentCloud::Common::AbstractModel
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

      # ModifyWorkspaceMembers请求参数结构体
      class ModifyWorkspaceMembersRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :TiProjectId

        def initialize(tiprojectid=nil)
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
        end
      end

      # ModifyWorkspaceMembers返回参数结构体
      class ModifyWorkspaceMembersResponse < TencentCloud::Common::AbstractModel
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

      # 数据源挂载配置
      class MountConfigureInfo < TencentCloud::Common::AbstractModel
        # @param WorkDir: <p>数据源的相对路径，支持&lt;@subaccount&gt;这样的占位符</p>
        # @type WorkDir: String

        attr_accessor :WorkDir

        def initialize(workdir=nil)
          @WorkDir = workdir
        end

        def deserialize(params)
          @WorkDir = params['WorkDir']
        end
      end

      # 挂载的实例列表
      class MountInstanceInfo < TencentCloud::Common::AbstractModel
        # @param Type: <p>类型英文名</p>
        # @type Type: String
        # @param StorageId: <p>存储实例ID</p>
        # @type StorageId: String
        # @param StorageName: <p>存储实例名称</p>
        # @type StorageName: String
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>0： 可挂载（正常）</li><li>1： 不可挂载（挂载限制）</li><li>2： 不可挂载（存储配置关闭）</li></ul>
        # @type Status: Integer
        # @param ExtraConf: <p>额外配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraConf: :class:`Tencentcloud::Tione.v20211111.models.StorageExtraConf`

        attr_accessor :Type, :StorageId, :StorageName, :Status, :ExtraConf

        def initialize(type=nil, storageid=nil, storagename=nil, status=nil, extraconf=nil)
          @Type = type
          @StorageId = storageid
          @StorageName = storagename
          @Status = status
          @ExtraConf = extraconf
        end

        def deserialize(params)
          @Type = params['Type']
          @StorageId = params['StorageId']
          @StorageName = params['StorageName']
          @Status = params['Status']
          unless params['ExtraConf'].nil?
            @ExtraConf = StorageExtraConf.new
            @ExtraConf.deserialize(params['ExtraConf'])
          end
        end
      end

      # 挂载限制
      class MountLimitInfo < TencentCloud::Common::AbstractModel
        # @param Type: <p>数据源类型英文名</p>
        # @type Type: String
        # @param StorageId: <p>数据源所属存储实例ID</p>
        # @type StorageId: String
        # @param StorageName: <p>数据源所属存储实例名称</p>
        # @type StorageName: String
        # @param LimitMount: <p>限制开关是否开启，只有开启时才有限制</p>
        # @type LimitMount: Boolean
        # @param Creator: <p>创建者uin</p>
        # @type Creator: String
        # @param CreatorName: <p>创建者名称</p>
        # @type CreatorName: String
        # @param CreateTime: <p>创建时间, 格式为yyyy-mm-ddThh:mm:ssZ</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间, 格式为yyyy-mm-ddThh:mm:ssZ</p>
        # @type UpdateTime: String
        # @param ExtraConf: <p>额外配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraConf: :class:`Tencentcloud::Tione.v20211111.models.StorageExtraConf`

        attr_accessor :Type, :StorageId, :StorageName, :LimitMount, :Creator, :CreatorName, :CreateTime, :UpdateTime, :ExtraConf

        def initialize(type=nil, storageid=nil, storagename=nil, limitmount=nil, creator=nil, creatorname=nil, createtime=nil, updatetime=nil, extraconf=nil)
          @Type = type
          @StorageId = storageid
          @StorageName = storagename
          @LimitMount = limitmount
          @Creator = creator
          @CreatorName = creatorname
          @CreateTime = createtime
          @UpdateTime = updatetime
          @ExtraConf = extraconf
        end

        def deserialize(params)
          @Type = params['Type']
          @StorageId = params['StorageId']
          @StorageName = params['StorageName']
          @LimitMount = params['LimitMount']
          @Creator = params['Creator']
          @CreatorName = params['CreatorName']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['ExtraConf'].nil?
            @ExtraConf = StorageExtraConf.new
            @ExtraConf.deserialize(params['ExtraConf'])
          end
        end
      end

      # 多模态对话内容,支持图片与文字信息
      class MultiModalContent < TencentCloud::Common::AbstractModel
        # @param Type: 对话类型，text表示文本对话内容，image_url表示图片对话内容
        # @type Type: String
        # @param Text: 文本对话内容，当Type为text时需要填写该值
        # @type Text: String
        # @param ImageUrl: 图片对话内容，当Type为image_url时需要填写该值
        # @type ImageUrl: :class:`Tencentcloud::Tione.v20211111.models.ImageUrl`

        attr_accessor :Type, :Text, :ImageUrl

        def initialize(type=nil, text=nil, imageurl=nil)
          @Type = type
          @Text = text
          @ImageUrl = imageurl
        end

        def deserialize(params)
          @Type = params['Type']
          @Text = params['Text']
          unless params['ImageUrl'].nil?
            @ImageUrl = ImageUrl.new
            @ImageUrl.deserialize(params['ImageUrl'])
          end
        end
      end

      # 类型NotebookDetail
      class NotebookDetail < TencentCloud::Common::AbstractModel
        # @param Id: <p>notebook  ID</p>
        # @type Id: String
        # @param Name: <p>notebook 名称</p>
        # @type Name: String
        # @param LifecycleScriptId: <p>生命周期脚本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LifecycleScriptId: String
        # @param PodName: <p>Pod-Name</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodName: String
        # @param UpdateTime: <p>Update-Time</p>
        # @type UpdateTime: String
        # @param DirectInternetAccess: <p>是否访问公网</p>
        # @type DirectInternetAccess: Boolean
        # @param ResourceGroupId: <p>预付费专用资源组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param Tags: <p>标签配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param AutoStopping: <p>是否自动停止</p>
        # @type AutoStopping: Boolean
        # @param AdditionalCodeRepoIds: <p>其他GIT存储库，最多3个，单个<br>长度不超过512字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdditionalCodeRepoIds: Array
        # @param AutomaticStopTime: <p>自动停止时间，单位小时</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutomaticStopTime: Integer
        # @param ResourceConf: <p>资源配置</p>
        # @type ResourceConf: :class:`Tencentcloud::Tione.v20211111.models.ResourceConf`
        # @param DefaultCodeRepoId: <p>默认GIT存储库，长度不超过512字符</p>
        # @type DefaultCodeRepoId: String
        # @param EndTime: <p>训练输出</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param LogEnable: <p>是否上报日志</p>
        # @type LogEnable: Boolean
        # @param LogConfig: <p>日志配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param VpcId: <p>VPC ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param Status: <p>任务状态</p>
        # @type Status: String
        # @param RuntimeInSeconds: <p>运行时长</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RuntimeInSeconds: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param StartTime: <p>训练开始时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param ChargeStatus: <p>计费状态，eg：BILLING计费中，ARREARS_STOP欠费停止，NOT_BILLING不在计费中</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChargeStatus: String
        # @param RootAccess: <p>是否ROOT权限</p>
        # @type RootAccess: Boolean
        # @param BillingInfos: <p>计贺金额信息，eg:2.00元/小时</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BillingInfos: Array
        # @param VolumeSizeInGB: <p>存储卷大小 （单位时GB，最小10GB，必须是10G的倍数）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeSizeInGB: Integer
        # @param FailureReason: <p>失败原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailureReason: String
        # @param ChargeType: <p>计算资源付费模式 (- PREPAID：预付费，即包年包月 - POSTPAID_BY_HOUR：按小时后付费)</p>
        # @type ChargeType: String
        # @param InstanceTypeAlias: <p>后付费资源规格说明</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceTypeAlias: String
        # @param ResourceGroupName: <p>预付费资源组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupName: String
        # @param VolumeSourceType: <p>存储的类型。取值包含：<br>    FREE:        预付费的免费存储<br>    CLOUD_PREMIUM： 高性能云硬盘<br>    CLOUD_SSD： SSD云硬盘<br>    CFS:     CFS存储，包含NFS和turbo</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeSourceType: String
        # @param VolumeSourceCFS: <p>CFS存储的配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeSourceCFS: :class:`Tencentcloud::Tione.v20211111.models.CFSConfig`
        # @param DataConfigs: <p>数据配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataConfigs: Array
        # @param Message: <p>notebook 信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String
        # @param DataSource: <p>数据源来源，eg：WeData_HDFS</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataSource: String
        # @param ImageInfo: <p>镜像信息</p>
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param ImageType: <p>镜像类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageType: String
        # @param SSHConfig: <p>SSH配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SSHConfig: :class:`Tencentcloud::Tione.v20211111.models.SSHConfig`
        # @param VolumeSourceGooseFS: <p>GooseFS存储配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeSourceGooseFS: :class:`Tencentcloud::Tione.v20211111.models.GooseFS`
        # @param SubUin: <p>子用户ID</p>
        # @type SubUin: String
        # @param ResourceGroupInstanceId: <p>调度节点ID</p>
        # @type ResourceGroupInstanceId: String
        # @param SubUinName: <p>子用户名称</p>
        # @type SubUinName: String
        # @param JobCreateTime: <p>任务实例创建时间</p>
        # @type JobCreateTime: String
        # @param AppId: <p>Appid</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: String
        # @param Description: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param LatestOperatorInfo: <p>最后操作者信息</p>
        # @type LatestOperatorInfo: :class:`Tencentcloud::Tione.v20211111.models.OperatorInfo`

        attr_accessor :Id, :Name, :LifecycleScriptId, :PodName, :UpdateTime, :DirectInternetAccess, :ResourceGroupId, :Tags, :AutoStopping, :AdditionalCodeRepoIds, :AutomaticStopTime, :ResourceConf, :DefaultCodeRepoId, :EndTime, :LogEnable, :LogConfig, :VpcId, :SubnetId, :Status, :RuntimeInSeconds, :CreateTime, :StartTime, :ChargeStatus, :RootAccess, :BillingInfos, :VolumeSizeInGB, :FailureReason, :ChargeType, :InstanceTypeAlias, :ResourceGroupName, :VolumeSourceType, :VolumeSourceCFS, :DataConfigs, :Message, :DataSource, :ImageInfo, :ImageType, :SSHConfig, :VolumeSourceGooseFS, :SubUin, :ResourceGroupInstanceId, :SubUinName, :JobCreateTime, :AppId, :Description, :LatestOperatorInfo

        def initialize(id=nil, name=nil, lifecyclescriptid=nil, podname=nil, updatetime=nil, directinternetaccess=nil, resourcegroupid=nil, tags=nil, autostopping=nil, additionalcoderepoids=nil, automaticstoptime=nil, resourceconf=nil, defaultcoderepoid=nil, endtime=nil, logenable=nil, logconfig=nil, vpcid=nil, subnetid=nil, status=nil, runtimeinseconds=nil, createtime=nil, starttime=nil, chargestatus=nil, rootaccess=nil, billinginfos=nil, volumesizeingb=nil, failurereason=nil, chargetype=nil, instancetypealias=nil, resourcegroupname=nil, volumesourcetype=nil, volumesourcecfs=nil, dataconfigs=nil, message=nil, datasource=nil, imageinfo=nil, imagetype=nil, sshconfig=nil, volumesourcegoosefs=nil, subuin=nil, resourcegroupinstanceid=nil, subuinname=nil, jobcreatetime=nil, appid=nil, description=nil, latestoperatorinfo=nil)
          @Id = id
          @Name = name
          @LifecycleScriptId = lifecyclescriptid
          @PodName = podname
          @UpdateTime = updatetime
          @DirectInternetAccess = directinternetaccess
          @ResourceGroupId = resourcegroupid
          @Tags = tags
          @AutoStopping = autostopping
          @AdditionalCodeRepoIds = additionalcoderepoids
          @AutomaticStopTime = automaticstoptime
          @ResourceConf = resourceconf
          @DefaultCodeRepoId = defaultcoderepoid
          @EndTime = endtime
          @LogEnable = logenable
          @LogConfig = logconfig
          @VpcId = vpcid
          @SubnetId = subnetid
          @Status = status
          @RuntimeInSeconds = runtimeinseconds
          @CreateTime = createtime
          @StartTime = starttime
          @ChargeStatus = chargestatus
          @RootAccess = rootaccess
          @BillingInfos = billinginfos
          @VolumeSizeInGB = volumesizeingb
          @FailureReason = failurereason
          @ChargeType = chargetype
          @InstanceTypeAlias = instancetypealias
          @ResourceGroupName = resourcegroupname
          @VolumeSourceType = volumesourcetype
          @VolumeSourceCFS = volumesourcecfs
          @DataConfigs = dataconfigs
          @Message = message
          @DataSource = datasource
          @ImageInfo = imageinfo
          @ImageType = imagetype
          @SSHConfig = sshconfig
          @VolumeSourceGooseFS = volumesourcegoosefs
          @SubUin = subuin
          @ResourceGroupInstanceId = resourcegroupinstanceid
          @SubUinName = subuinname
          @JobCreateTime = jobcreatetime
          @AppId = appid
          @Description = description
          @LatestOperatorInfo = latestoperatorinfo
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @LifecycleScriptId = params['LifecycleScriptId']
          @PodName = params['PodName']
          @UpdateTime = params['UpdateTime']
          @DirectInternetAccess = params['DirectInternetAccess']
          @ResourceGroupId = params['ResourceGroupId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @AutoStopping = params['AutoStopping']
          @AdditionalCodeRepoIds = params['AdditionalCodeRepoIds']
          @AutomaticStopTime = params['AutomaticStopTime']
          unless params['ResourceConf'].nil?
            @ResourceConf = ResourceConf.new
            @ResourceConf.deserialize(params['ResourceConf'])
          end
          @DefaultCodeRepoId = params['DefaultCodeRepoId']
          @EndTime = params['EndTime']
          @LogEnable = params['LogEnable']
          unless params['LogConfig'].nil?
            @LogConfig = LogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Status = params['Status']
          @RuntimeInSeconds = params['RuntimeInSeconds']
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @ChargeStatus = params['ChargeStatus']
          @RootAccess = params['RootAccess']
          @BillingInfos = params['BillingInfos']
          @VolumeSizeInGB = params['VolumeSizeInGB']
          @FailureReason = params['FailureReason']
          @ChargeType = params['ChargeType']
          @InstanceTypeAlias = params['InstanceTypeAlias']
          @ResourceGroupName = params['ResourceGroupName']
          @VolumeSourceType = params['VolumeSourceType']
          unless params['VolumeSourceCFS'].nil?
            @VolumeSourceCFS = CFSConfig.new
            @VolumeSourceCFS.deserialize(params['VolumeSourceCFS'])
          end
          unless params['DataConfigs'].nil?
            @DataConfigs = []
            params['DataConfigs'].each do |i|
              dataconfig_tmp = DataConfig.new
              dataconfig_tmp.deserialize(i)
              @DataConfigs << dataconfig_tmp
            end
          end
          @Message = params['Message']
          @DataSource = params['DataSource']
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          @ImageType = params['ImageType']
          unless params['SSHConfig'].nil?
            @SSHConfig = SSHConfig.new
            @SSHConfig.deserialize(params['SSHConfig'])
          end
          unless params['VolumeSourceGooseFS'].nil?
            @VolumeSourceGooseFS = GooseFS.new
            @VolumeSourceGooseFS.deserialize(params['VolumeSourceGooseFS'])
          end
          @SubUin = params['SubUin']
          @ResourceGroupInstanceId = params['ResourceGroupInstanceId']
          @SubUinName = params['SubUinName']
          @JobCreateTime = params['JobCreateTime']
          @AppId = params['AppId']
          @Description = params['Description']
          unless params['LatestOperatorInfo'].nil?
            @LatestOperatorInfo = OperatorInfo.new
            @LatestOperatorInfo.deserialize(params['LatestOperatorInfo'])
          end
        end
      end

      # Notebook列表元素
      class NotebookSetItem < TencentCloud::Common::AbstractModel
        # @param Id: <p>notebook ID</p>
        # @type Id: String
        # @param Name: <p>notebook 名称</p>
        # @type Name: String
        # @param ChargeType: <p>计费模式</p>
        # @type ChargeType: String
        # @param ResourceConf: <p>资源配置</p>
        # @type ResourceConf: :class:`Tencentcloud::Tione.v20211111.models.ResourceConf`
        # @param ResourceGroupId: <p>预付费资源组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param VolumeSizeInGB: <p>存储卷大小</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeSizeInGB: Integer
        # @param BillingInfos: <p>计费金额信息，eg：2.00元/小时 (for后付费)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BillingInfos: Array
        # @param Tags: <p>标签配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param StartTime: <p>启动时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param RuntimeInSeconds: <p>运行时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RuntimeInSeconds: Integer
        # @param ChargeStatus: <p>计费状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChargeStatus: String
        # @param Status: <p>状态</p>
        # @type Status: String
        # @param FailureReason: <p>错误原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailureReason: String
        # @param EndTime: <p>结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param PodName: <p>Pod名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodName: String
        # @param InstanceTypeAlias: <p>后付费资源规格名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceTypeAlias: String
        # @param ResourceGroupName: <p>预付费资源组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupName: String
        # @param AutoStopping: <p>是否自动终止</p>
        # @type AutoStopping: Boolean
        # @param AutomaticStopTime: <p>自动停止时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutomaticStopTime: Integer
        # @param VolumeSourceType: <p>存储的类型。取值包含：<br>    FREE:        预付费的免费存储<br>    CLOUD_PREMIUM： 高性能云硬盘<br>    CLOUD_SSD： SSD云硬盘<br>    CFS:     CFS存储，包含NFS和turbo</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeSourceType: String
        # @param VolumeSourceCFS: <p>CFS存储的配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeSourceCFS: :class:`Tencentcloud::Tione.v20211111.models.CFSConfig`
        # @param Message: <p>notebook 信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String
        # @param UserTypes: <p>notebook用户类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserTypes: Array
        # @param SSHConfig: <p>SSH配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SSHConfig: :class:`Tencentcloud::Tione.v20211111.models.SSHConfig`
        # @param VolumeSourceGooseFS: <p>GooseFS存储配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeSourceGooseFS: :class:`Tencentcloud::Tione.v20211111.models.GooseFS`
        # @param SubUin: <p>子用户ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubUin: String
        # @param SubUinName: <p>子用户名称</p>
        # @type SubUinName: String
        # @param AppId: <p>AppId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: String
        # @param ExposePortConfig: <p>容器服务暴露端口配置</p>
        # @type ExposePortConfig: :class:`Tencentcloud::Tione.v20211111.models.ExposePortConfig`
        # @param Description: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param LatestOperatorInfo: <p>操作者信息</p>
        # @type LatestOperatorInfo: :class:`Tencentcloud::Tione.v20211111.models.OperatorInfo`
        # @param ResourceGroupInstanceId: <p>预付费专用资源组</p>
        # @type ResourceGroupInstanceId: String

        attr_accessor :Id, :Name, :ChargeType, :ResourceConf, :ResourceGroupId, :VolumeSizeInGB, :BillingInfos, :Tags, :CreateTime, :StartTime, :UpdateTime, :RuntimeInSeconds, :ChargeStatus, :Status, :FailureReason, :EndTime, :PodName, :InstanceTypeAlias, :ResourceGroupName, :AutoStopping, :AutomaticStopTime, :VolumeSourceType, :VolumeSourceCFS, :Message, :UserTypes, :SSHConfig, :VolumeSourceGooseFS, :SubUin, :SubUinName, :AppId, :ExposePortConfig, :Description, :LatestOperatorInfo, :ResourceGroupInstanceId

        def initialize(id=nil, name=nil, chargetype=nil, resourceconf=nil, resourcegroupid=nil, volumesizeingb=nil, billinginfos=nil, tags=nil, createtime=nil, starttime=nil, updatetime=nil, runtimeinseconds=nil, chargestatus=nil, status=nil, failurereason=nil, endtime=nil, podname=nil, instancetypealias=nil, resourcegroupname=nil, autostopping=nil, automaticstoptime=nil, volumesourcetype=nil, volumesourcecfs=nil, message=nil, usertypes=nil, sshconfig=nil, volumesourcegoosefs=nil, subuin=nil, subuinname=nil, appid=nil, exposeportconfig=nil, description=nil, latestoperatorinfo=nil, resourcegroupinstanceid=nil)
          @Id = id
          @Name = name
          @ChargeType = chargetype
          @ResourceConf = resourceconf
          @ResourceGroupId = resourcegroupid
          @VolumeSizeInGB = volumesizeingb
          @BillingInfos = billinginfos
          @Tags = tags
          @CreateTime = createtime
          @StartTime = starttime
          @UpdateTime = updatetime
          @RuntimeInSeconds = runtimeinseconds
          @ChargeStatus = chargestatus
          @Status = status
          @FailureReason = failurereason
          @EndTime = endtime
          @PodName = podname
          @InstanceTypeAlias = instancetypealias
          @ResourceGroupName = resourcegroupname
          @AutoStopping = autostopping
          @AutomaticStopTime = automaticstoptime
          @VolumeSourceType = volumesourcetype
          @VolumeSourceCFS = volumesourcecfs
          @Message = message
          @UserTypes = usertypes
          @SSHConfig = sshconfig
          @VolumeSourceGooseFS = volumesourcegoosefs
          @SubUin = subuin
          @SubUinName = subuinname
          @AppId = appid
          @ExposePortConfig = exposeportconfig
          @Description = description
          @LatestOperatorInfo = latestoperatorinfo
          @ResourceGroupInstanceId = resourcegroupinstanceid
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @ChargeType = params['ChargeType']
          unless params['ResourceConf'].nil?
            @ResourceConf = ResourceConf.new
            @ResourceConf.deserialize(params['ResourceConf'])
          end
          @ResourceGroupId = params['ResourceGroupId']
          @VolumeSizeInGB = params['VolumeSizeInGB']
          @BillingInfos = params['BillingInfos']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @UpdateTime = params['UpdateTime']
          @RuntimeInSeconds = params['RuntimeInSeconds']
          @ChargeStatus = params['ChargeStatus']
          @Status = params['Status']
          @FailureReason = params['FailureReason']
          @EndTime = params['EndTime']
          @PodName = params['PodName']
          @InstanceTypeAlias = params['InstanceTypeAlias']
          @ResourceGroupName = params['ResourceGroupName']
          @AutoStopping = params['AutoStopping']
          @AutomaticStopTime = params['AutomaticStopTime']
          @VolumeSourceType = params['VolumeSourceType']
          unless params['VolumeSourceCFS'].nil?
            @VolumeSourceCFS = CFSConfig.new
            @VolumeSourceCFS.deserialize(params['VolumeSourceCFS'])
          end
          @Message = params['Message']
          @UserTypes = params['UserTypes']
          unless params['SSHConfig'].nil?
            @SSHConfig = SSHConfig.new
            @SSHConfig.deserialize(params['SSHConfig'])
          end
          unless params['VolumeSourceGooseFS'].nil?
            @VolumeSourceGooseFS = GooseFS.new
            @VolumeSourceGooseFS.deserialize(params['VolumeSourceGooseFS'])
          end
          @SubUin = params['SubUin']
          @SubUinName = params['SubUinName']
          @AppId = params['AppId']
          unless params['ExposePortConfig'].nil?
            @ExposePortConfig = ExposePortConfig.new
            @ExposePortConfig.deserialize(params['ExposePortConfig'])
          end
          @Description = params['Description']
          unless params['LatestOperatorInfo'].nil?
            @LatestOperatorInfo = OperatorInfo.new
            @LatestOperatorInfo.deserialize(params['LatestOperatorInfo'])
          end
          @ResourceGroupInstanceId = params['ResourceGroupInstanceId']
        end
      end

      # 用于表示百分比或数量
      class NumOrPercent < TencentCloud::Common::AbstractModel
        # @param Type: Num,Percent ,分别表示数量和百分比，默认为 Num
        # @type Type: String
        # @param Value: 数值
        # @type Value: Integer

        attr_accessor :Type, :Value

        def initialize(type=nil, value=nil)
          @Type = type
          @Value = value
        end

        def deserialize(params)
          @Type = params['Type']
          @Value = params['Value']
        end
      end

      # 操作者信息
      class OperatorInfo < TencentCloud::Common::AbstractModel
        # @param SubUin: <p>操作者子账号 UIN</p>
        # @type SubUin: String
        # @param SubUinName: <p>操作者子账号名称</p>
        # @type SubUinName: String
        # @param IsPlatformOperator: <p>是否为平台操作</p>
        # @type IsPlatformOperator: Boolean
        # @param OperationType: <p>操作类型</p>
        # @type OperationType: String

        attr_accessor :SubUin, :SubUinName, :IsPlatformOperator, :OperationType

        def initialize(subuin=nil, subuinname=nil, isplatformoperator=nil, operationtype=nil)
          @SubUin = subuin
          @SubUinName = subuinname
          @IsPlatformOperator = isplatformoperator
          @OperationType = operationtype
        end

        def deserialize(params)
          @SubUin = params['SubUin']
          @SubUinName = params['SubUinName']
          @IsPlatformOperator = params['IsPlatformOperator']
          @OperationType = params['OperationType']
        end
      end

      # 键值对
      class Option < TencentCloud::Common::AbstractModel
        # @param Name: <p>指标名</p>
        # @type Name: String
        # @param Value: <p>指标值</p>
        # @type Value: Integer

        attr_accessor :Name, :Value

        def initialize(name=nil, value=nil)
          @Name = name
          @Value = value
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
        end
      end

      # 平台镜像信息详情
      class PlatformImageInfo < TencentCloud::Common::AbstractModel
        # @param Framework: 框架名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Framework: String
        # @param ImageType: 镜像类型: ccr or tcr
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageType: String
        # @param ImageUrl: 镜像地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageUrl: String
        # @param RegistryRegion: TCR镜像示例所属地域
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegistryRegion: String
        # @param RegistryId: TCR镜像所属实例ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegistryId: String
        # @param ImageName: 镜像名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageName: String
        # @param ImageId: 镜像Id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageId: String
        # @param FrameworkVersion: 框架版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkVersion: String
        # @param SupportGpuList: 支持的gpu列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportGpuList: Array
        # @param Description: 描述信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param ExtraAttributes: 业务属性
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraAttributes: Array
        # @param ImageRange: 镜像适用场景Train/Inference/Notebook
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageRange: Array
        # @param SupportDistributedDeploy: 是否支持分布式部署
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportDistributedDeploy: Boolean
        # @param RegionScope: 支持的地域 all(所有地域)/autonomous(自动驾驶地域)/general(通用地域)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RegionScope: String

        attr_accessor :Framework, :ImageType, :ImageUrl, :RegistryRegion, :RegistryId, :ImageName, :ImageId, :FrameworkVersion, :SupportGpuList, :Description, :ExtraAttributes, :ImageRange, :SupportDistributedDeploy, :RegionScope

        def initialize(framework=nil, imagetype=nil, imageurl=nil, registryregion=nil, registryid=nil, imagename=nil, imageid=nil, frameworkversion=nil, supportgpulist=nil, description=nil, extraattributes=nil, imagerange=nil, supportdistributeddeploy=nil, regionscope=nil)
          @Framework = framework
          @ImageType = imagetype
          @ImageUrl = imageurl
          @RegistryRegion = registryregion
          @RegistryId = registryid
          @ImageName = imagename
          @ImageId = imageid
          @FrameworkVersion = frameworkversion
          @SupportGpuList = supportgpulist
          @Description = description
          @ExtraAttributes = extraattributes
          @ImageRange = imagerange
          @SupportDistributedDeploy = supportdistributeddeploy
          @RegionScope = regionscope
        end

        def deserialize(params)
          @Framework = params['Framework']
          @ImageType = params['ImageType']
          @ImageUrl = params['ImageUrl']
          @RegistryRegion = params['RegistryRegion']
          @RegistryId = params['RegistryId']
          @ImageName = params['ImageName']
          @ImageId = params['ImageId']
          @FrameworkVersion = params['FrameworkVersion']
          @SupportGpuList = params['SupportGpuList']
          @Description = params['Description']
          unless params['ExtraAttributes'].nil?
            @ExtraAttributes = []
            params['ExtraAttributes'].each do |i|
              attribute_tmp = Attribute.new
              attribute_tmp.deserialize(i)
              @ExtraAttributes << attribute_tmp
            end
          end
          @ImageRange = params['ImageRange']
          @SupportDistributedDeploy = params['SupportDistributedDeploy']
          @RegionScope = params['RegionScope']
        end
      end

      # Pod信息展示
      class Pod < TencentCloud::Common::AbstractModel
        # @param Name: <p>pod名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Uid: <p>pod的唯一id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uid: String
        # @param ChargeType: <p>服务付费模式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChargeType: String
        # @param Phase: <p>pod的状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Phase: String
        # @param IP: <p>pod的IP</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IP: String
        # @param CreateTime: <p>pod的创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param Containers: <p>容器列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Containers: :class:`Tencentcloud::Tione.v20211111.models.Container`
        # @param ContainerInfos: <p>容器列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContainerInfos: Array
        # @param CrossTenantENIInfo: <p>容器调用信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CrossTenantENIInfo: :class:`Tencentcloud::Tione.v20211111.models.CrossTenantENIInfo`
        # @param Status: <p>实例的状态信息</p>
        # @type Status: String
        # @param StartScheduleTime: <p>实例的开始调度时间</p>
        # @type StartScheduleTime: String
        # @param Message: <p>实例状态的补充信息</p>
        # @type Message: String
        # @param NodeIP: <p>当前实例所在的节点 IP</p>
        # @type NodeIP: String
        # @param NodeId: <p>当前实例所在节点id</p>
        # @type NodeId: String
        # @param ResourceGroupId: <p>当时实例所属资源组 id</p>
        # @type ResourceGroupId: String
        # @param ResourceGroupName: <p>资源组名称</p>
        # @type ResourceGroupName: String
        # @param ResourceInfo: <p>实例的资源占用信息</p>
        # @type ResourceInfo: :class:`Tencentcloud::Tione.v20211111.models.ResourceInfo`

        attr_accessor :Name, :Uid, :ChargeType, :Phase, :IP, :CreateTime, :Containers, :ContainerInfos, :CrossTenantENIInfo, :Status, :StartScheduleTime, :Message, :NodeIP, :NodeId, :ResourceGroupId, :ResourceGroupName, :ResourceInfo
        extend Gem::Deprecate
        deprecate :Containers, :none, 2026, 12
        deprecate :Containers=, :none, 2026, 12

        def initialize(name=nil, uid=nil, chargetype=nil, phase=nil, ip=nil, createtime=nil, containers=nil, containerinfos=nil, crosstenanteniinfo=nil, status=nil, startscheduletime=nil, message=nil, nodeip=nil, nodeid=nil, resourcegroupid=nil, resourcegroupname=nil, resourceinfo=nil)
          @Name = name
          @Uid = uid
          @ChargeType = chargetype
          @Phase = phase
          @IP = ip
          @CreateTime = createtime
          @Containers = containers
          @ContainerInfos = containerinfos
          @CrossTenantENIInfo = crosstenanteniinfo
          @Status = status
          @StartScheduleTime = startscheduletime
          @Message = message
          @NodeIP = nodeip
          @NodeId = nodeid
          @ResourceGroupId = resourcegroupid
          @ResourceGroupName = resourcegroupname
          @ResourceInfo = resourceinfo
        end

        def deserialize(params)
          @Name = params['Name']
          @Uid = params['Uid']
          @ChargeType = params['ChargeType']
          @Phase = params['Phase']
          @IP = params['IP']
          @CreateTime = params['CreateTime']
          unless params['Containers'].nil?
            @Containers = Container.new
            @Containers.deserialize(params['Containers'])
          end
          unless params['ContainerInfos'].nil?
            @ContainerInfos = []
            params['ContainerInfos'].each do |i|
              container_tmp = Container.new
              container_tmp.deserialize(i)
              @ContainerInfos << container_tmp
            end
          end
          unless params['CrossTenantENIInfo'].nil?
            @CrossTenantENIInfo = CrossTenantENIInfo.new
            @CrossTenantENIInfo.deserialize(params['CrossTenantENIInfo'])
          end
          @Status = params['Status']
          @StartScheduleTime = params['StartScheduleTime']
          @Message = params['Message']
          @NodeIP = params['NodeIP']
          @NodeId = params['NodeId']
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceGroupName = params['ResourceGroupName']
          unless params['ResourceInfo'].nil?
            @ResourceInfo = ResourceInfo.new
            @ResourceInfo.deserialize(params['ResourceInfo'])
          end
        end
      end

      # 任务建模Pod信息
      class PodInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>pod名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param IP: <p>pod的IP</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IP: String
        # @param Status: <p>pod状态</p><p>枚举值：</p><ul><li>PENDING： 排队中</li><li>RUNNING： 运行中</li><li>SUCCEEDED： 已完成</li><li>FAILED： 异常</li><li>TERMINATING： 停止中</li><li>TERMINATED： 已停止</li><li>UNKNOWN： 未知</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param StartTime: <p>pod启动时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>pod结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param ResourceConfigInfo: <p>pod资源配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceConfigInfo: :class:`Tencentcloud::Tione.v20211111.models.ResourceConfigInfo`
        # @param SubUin: <p>Pod所属任务的SubUin信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubUin: String

        attr_accessor :Name, :IP, :Status, :StartTime, :EndTime, :ResourceConfigInfo, :SubUin

        def initialize(name=nil, ip=nil, status=nil, starttime=nil, endtime=nil, resourceconfiginfo=nil, subuin=nil)
          @Name = name
          @IP = ip
          @Status = status
          @StartTime = starttime
          @EndTime = endtime
          @ResourceConfigInfo = resourceconfiginfo
          @SubUin = subuin
        end

        def deserialize(params)
          @Name = params['Name']
          @IP = params['IP']
          @Status = params['Status']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['ResourceConfigInfo'].nil?
            @ResourceConfigInfo = ResourceConfigInfo.new
            @ResourceConfigInfo.deserialize(params['ResourceConfigInfo'])
          end
          @SubUin = params['SubUin']
        end
      end

      # SSH pod访问信息
      class PodSSHInfo < TencentCloud::Common::AbstractModel
        # @param Host: pod访问ip
        # @type Host: String
        # @param Port: pod ssh访问端口
        # @type Port: Integer
        # @param LoginCommand: ssh访问命令
        # @type LoginCommand: String

        attr_accessor :Host, :Port, :LoginCommand

        def initialize(host=nil, port=nil, logincommand=nil)
          @Host = host
          @Port = port
          @LoginCommand = logincommand
        end

        def deserialize(params)
          @Host = params['Host']
          @Port = params['Port']
          @LoginCommand = params['LoginCommand']
        end
      end

      # 预制镜像详情
      class PresetImageInfo < TencentCloud::Common::AbstractModel
        # @param ImageId: <p>镜像id</p>
        # @type ImageId: String
        # @param ImageRepo: <p>镜像仓库名称</p>
        # @type ImageRepo: String
        # @param ImageTag: <p>镜像标签</p>
        # @type ImageTag: String
        # @param ImageUrl: <p>镜像url地址</p>
        # @type ImageUrl: String
        # @param ImageSize: <p>镜像的大小</p>
        # @type ImageSize: String
        # @param Description: <p>镜像描述</p>
        # @type Description: String
        # @param ApplicableModuleList: <p>适用模块</p>
        # @type ApplicableModuleList: Array
        # @param Scenario: <p>使用场景</p>
        # @type Scenario: String
        # @param Framework: <p>框架名称</p>
        # @type Framework: String
        # @param FrameworkVersion: <p>框架版本</p>
        # @type FrameworkVersion: String
        # @param ChipTypeList: <p>芯片类型</p>
        # @type ChipTypeList: Array
        # @param ComputeLibVersion: <p>运行库版本</p>
        # @type ComputeLibVersion: String
        # @param PythonVersion: <p>python版本</p>
        # @type PythonVersion: String
        # @param OS: <p>操作系统</p>
        # @type OS: String
        # @param RuntimeLibList: <p>运行库列表</p>
        # @type RuntimeLibList: Array
        # @param SupportGpuList: <p>支持的gpu列表</p>
        # @type SupportGpuList: Array
        # @param ExtraAttributeList: <p>扩展属性</p>
        # @type ExtraAttributeList: Array
        # @param SupportDistributedDeploy: <p>是否支持分布式部署</p>
        # @type SupportDistributedDeploy: Boolean
        # @param IsLatestStable: <p>是否最新稳定版本</p>
        # @type IsLatestStable: Boolean
        # @param ImageName: <p>镜像的名称</p>
        # @type ImageName: String
        # @param Version: <p>镜像版本号（内部）</p>
        # @type Version: Integer
        # @param CreateTime: <p>录入时间</p><p>参数格式：YYYY-MM-DDThh:mm:ssZ</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p><p>参数格式：YYYY-MM-DDThh:mm:ssZ</p>
        # @type UpdateTime: String
        # @param ImageType: <p>镜像类型</p><p>枚举值：</p><ul><li>TCR： TCR类型的镜像</li></ul>
        # @type ImageType: String

        attr_accessor :ImageId, :ImageRepo, :ImageTag, :ImageUrl, :ImageSize, :Description, :ApplicableModuleList, :Scenario, :Framework, :FrameworkVersion, :ChipTypeList, :ComputeLibVersion, :PythonVersion, :OS, :RuntimeLibList, :SupportGpuList, :ExtraAttributeList, :SupportDistributedDeploy, :IsLatestStable, :ImageName, :Version, :CreateTime, :UpdateTime, :ImageType

        def initialize(imageid=nil, imagerepo=nil, imagetag=nil, imageurl=nil, imagesize=nil, description=nil, applicablemodulelist=nil, scenario=nil, framework=nil, frameworkversion=nil, chiptypelist=nil, computelibversion=nil, pythonversion=nil, os=nil, runtimeliblist=nil, supportgpulist=nil, extraattributelist=nil, supportdistributeddeploy=nil, islateststable=nil, imagename=nil, version=nil, createtime=nil, updatetime=nil, imagetype=nil)
          @ImageId = imageid
          @ImageRepo = imagerepo
          @ImageTag = imagetag
          @ImageUrl = imageurl
          @ImageSize = imagesize
          @Description = description
          @ApplicableModuleList = applicablemodulelist
          @Scenario = scenario
          @Framework = framework
          @FrameworkVersion = frameworkversion
          @ChipTypeList = chiptypelist
          @ComputeLibVersion = computelibversion
          @PythonVersion = pythonversion
          @OS = os
          @RuntimeLibList = runtimeliblist
          @SupportGpuList = supportgpulist
          @ExtraAttributeList = extraattributelist
          @SupportDistributedDeploy = supportdistributeddeploy
          @IsLatestStable = islateststable
          @ImageName = imagename
          @Version = version
          @CreateTime = createtime
          @UpdateTime = updatetime
          @ImageType = imagetype
        end

        def deserialize(params)
          @ImageId = params['ImageId']
          @ImageRepo = params['ImageRepo']
          @ImageTag = params['ImageTag']
          @ImageUrl = params['ImageUrl']
          @ImageSize = params['ImageSize']
          @Description = params['Description']
          @ApplicableModuleList = params['ApplicableModuleList']
          @Scenario = params['Scenario']
          @Framework = params['Framework']
          @FrameworkVersion = params['FrameworkVersion']
          @ChipTypeList = params['ChipTypeList']
          @ComputeLibVersion = params['ComputeLibVersion']
          @PythonVersion = params['PythonVersion']
          @OS = params['OS']
          unless params['RuntimeLibList'].nil?
            @RuntimeLibList = []
            params['RuntimeLibList'].each do |i|
              runtimelib_tmp = RuntimeLib.new
              runtimelib_tmp.deserialize(i)
              @RuntimeLibList << runtimelib_tmp
            end
          end
          @SupportGpuList = params['SupportGpuList']
          unless params['ExtraAttributeList'].nil?
            @ExtraAttributeList = []
            params['ExtraAttributeList'].each do |i|
              attribute_tmp = Attribute.new
              attribute_tmp.deserialize(i)
              @ExtraAttributeList << attribute_tmp
            end
          end
          @SupportDistributedDeploy = params['SupportDistributedDeploy']
          @IsLatestStable = params['IsLatestStable']
          @ImageName = params['ImageName']
          @Version = params['Version']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @ImageType = params['ImageType']
        end
      end

      # 私有连接信息
      class PrivateLinkInfo < TencentCloud::Common::AbstractModel
        # @param VpcId: <p>私有连接所在的VPCID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: <p>私有连接所在的子网ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param InnerHttpAddr: <p>HTTP内网调用地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerHttpAddr: Array
        # @param InnerHttpsAddr: <p>HTTPS内网调用地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerHttpsAddr: Array
        # @param State: <p>私有连接状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String
        # @param InnerGrpcAddr: <p>grpc内网调用地址</p>
        # @type InnerGrpcAddr: Array
        # @param CreatedBy: <p>创建者 UIN</p>
        # @type CreatedBy: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param SubUinName: <p>子用户名称</p>
        # @type SubUinName: String

        attr_accessor :VpcId, :SubnetId, :InnerHttpAddr, :InnerHttpsAddr, :State, :InnerGrpcAddr, :CreatedBy, :CreateTime, :SubUinName

        def initialize(vpcid=nil, subnetid=nil, innerhttpaddr=nil, innerhttpsaddr=nil, state=nil, innergrpcaddr=nil, createdby=nil, createtime=nil, subuinname=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @InnerHttpAddr = innerhttpaddr
          @InnerHttpsAddr = innerhttpsaddr
          @State = state
          @InnerGrpcAddr = innergrpcaddr
          @CreatedBy = createdby
          @CreateTime = createtime
          @SubUinName = subuinname
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @InnerHttpAddr = params['InnerHttpAddr']
          @InnerHttpsAddr = params['InnerHttpsAddr']
          @State = params['State']
          @InnerGrpcAddr = params['InnerGrpcAddr']
          @CreatedBy = params['CreatedBy']
          @CreateTime = params['CreateTime']
          @SubUinName = params['SubUinName']
        end
      end

      # 探针结构信息
      class Probe < TencentCloud::Common::AbstractModel
        # @param ProbeAction: 探针行为
        # @type ProbeAction: :class:`Tencentcloud::Tione.v20211111.models.ProbeAction`
        # @param InitialDelaySeconds: 等待服务启动的延迟
        # @type InitialDelaySeconds: Integer
        # @param PeriodSeconds: 轮询检查时间间隔
        # @type PeriodSeconds: Integer
        # @param TimeoutSeconds: 检查超时时长
        # @type TimeoutSeconds: Integer
        # @param FailureThreshold: 检测失败认定次数
        # @type FailureThreshold: Integer
        # @param SuccessThreshold: 检测成功认定次数，就绪默认 3，存活/启动默认 1
        # @type SuccessThreshold: Integer

        attr_accessor :ProbeAction, :InitialDelaySeconds, :PeriodSeconds, :TimeoutSeconds, :FailureThreshold, :SuccessThreshold

        def initialize(probeaction=nil, initialdelayseconds=nil, periodseconds=nil, timeoutseconds=nil, failurethreshold=nil, successthreshold=nil)
          @ProbeAction = probeaction
          @InitialDelaySeconds = initialdelayseconds
          @PeriodSeconds = periodseconds
          @TimeoutSeconds = timeoutseconds
          @FailureThreshold = failurethreshold
          @SuccessThreshold = successthreshold
        end

        def deserialize(params)
          unless params['ProbeAction'].nil?
            @ProbeAction = ProbeAction.new
            @ProbeAction.deserialize(params['ProbeAction'])
          end
          @InitialDelaySeconds = params['InitialDelaySeconds']
          @PeriodSeconds = params['PeriodSeconds']
          @TimeoutSeconds = params['TimeoutSeconds']
          @FailureThreshold = params['FailureThreshold']
          @SuccessThreshold = params['SuccessThreshold']
        end
      end

      # 探针行为
      class ProbeAction < TencentCloud::Common::AbstractModel
        # @param HTTPGet: http get 行为
        # @type HTTPGet: :class:`Tencentcloud::Tione.v20211111.models.HTTPGetAction`
        # @param Exec: 执行命令检查 行为
        # @type Exec: :class:`Tencentcloud::Tione.v20211111.models.ExecAction`
        # @param TCPSocket: tcp socket 检查行为
        # @type TCPSocket: :class:`Tencentcloud::Tione.v20211111.models.TCPSocketAction`
        # @param ActionType: 探针类型，默认 HTTPGet，可选值：HTTPGet、Exec、TCPSocket
        # @type ActionType: String

        attr_accessor :HTTPGet, :Exec, :TCPSocket, :ActionType

        def initialize(httpget=nil, exec=nil, tcpsocket=nil, actiontype=nil)
          @HTTPGet = httpget
          @Exec = exec
          @TCPSocket = tcpsocket
          @ActionType = actiontype
        end

        def deserialize(params)
          unless params['HTTPGet'].nil?
            @HTTPGet = HTTPGetAction.new
            @HTTPGet.deserialize(params['HTTPGet'])
          end
          unless params['Exec'].nil?
            @Exec = ExecAction.new
            @Exec.deserialize(params['Exec'])
          end
          unless params['TCPSocket'].nil?
            @TCPSocket = TCPSocketAction.new
            @TCPSocket.deserialize(params['TCPSocket'])
          end
          @ActionType = params['ActionType']
        end
      end

      # 公共算法版本信息
      class PublicAlgoVersion < TencentCloud::Common::AbstractModel
        # @param PublicAlgoVersionId: 公共算法版本Id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicAlgoVersionId: String
        # @param PublicAlgoGroupId: 对应的公共算法组Id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicAlgoGroupId: String
        # @param Version: 版本号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param Introduction: 模型简介
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Introduction: String
        # @param PreviewInfo: 预览信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PreviewInfo: String
        # @param PresetTrainImageInfo: 预置训练镜像信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetTrainImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param PresetTrainCodeInfo: 预置训练代码信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetTrainCodeInfo: :class:`Tencentcloud::Tione.v20211111.models.MaterialInfo`
        # @param PresetModelInfo: 预置模型信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetModelInfo: :class:`Tencentcloud::Tione.v20211111.models.MaterialInfo`
        # @param IsImported: 是否已经被导入到我的算法
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsImported: Boolean
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param DefaultResourceSpec: 默认训练资源规格
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultResourceSpec: :class:`Tencentcloud::Tione.v20211111.models.ResourceSpec`
        # @param DefaultInferenceResourceSpec: 默认推理资源规格
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultInferenceResourceSpec: :class:`Tencentcloud::Tione.v20211111.models.ResourceSpec`
        # @param SupportDeploy: 是否支持直接部署推理服务
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportDeploy: Boolean
        # @param PresetTrainDataset: 内置训练数据集
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetTrainDataset: :class:`Tencentcloud::Tione.v20211111.models.MaterialInfo`
        # @param TrainCodeDownloadUrl: 训练代码包下载路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainCodeDownloadUrl: String
        # @param TrainDataDownloadUrl: 内置数据下载路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainDataDownloadUrl: String
        # @param TrainParams: 训练参数列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainParams: Array
        # @param PresetTrainCodeStartCmd: 训练启动命令
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetTrainCodeStartCmd: String
        # @param IsPrivateModel: 是否非公开模型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsPrivateModel: Boolean
        # @param PresetTrainImageInfoList: 各种设备下的训练镜像
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetTrainImageInfoList: Array
        # @param PresetInferenceImageInfoList: 各种设备下的推理镜像
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetInferenceImageInfoList: Array
        # @param PresetTrainCodeInfoList: 各种设备下的训练代码信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetTrainCodeInfoList: Array
        # @param PresetModelInfoList: 各种设备下的内置模型信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresetModelInfoList: Array
        # @param ModelCategory: 模型类别，比如LLM/MultiModal
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelCategory: String
        # @param PublicAlgoSeriesId: 公共算法Id
        # @type PublicAlgoSeriesId: String

        attr_accessor :PublicAlgoVersionId, :PublicAlgoGroupId, :Version, :Introduction, :PreviewInfo, :PresetTrainImageInfo, :PresetTrainCodeInfo, :PresetModelInfo, :IsImported, :CreateTime, :UpdateTime, :DefaultResourceSpec, :DefaultInferenceResourceSpec, :SupportDeploy, :PresetTrainDataset, :TrainCodeDownloadUrl, :TrainDataDownloadUrl, :TrainParams, :PresetTrainCodeStartCmd, :IsPrivateModel, :PresetTrainImageInfoList, :PresetInferenceImageInfoList, :PresetTrainCodeInfoList, :PresetModelInfoList, :ModelCategory, :PublicAlgoSeriesId

        def initialize(publicalgoversionid=nil, publicalgogroupid=nil, version=nil, introduction=nil, previewinfo=nil, presettrainimageinfo=nil, presettraincodeinfo=nil, presetmodelinfo=nil, isimported=nil, createtime=nil, updatetime=nil, defaultresourcespec=nil, defaultinferenceresourcespec=nil, supportdeploy=nil, presettraindataset=nil, traincodedownloadurl=nil, traindatadownloadurl=nil, trainparams=nil, presettraincodestartcmd=nil, isprivatemodel=nil, presettrainimageinfolist=nil, presetinferenceimageinfolist=nil, presettraincodeinfolist=nil, presetmodelinfolist=nil, modelcategory=nil, publicalgoseriesid=nil)
          @PublicAlgoVersionId = publicalgoversionid
          @PublicAlgoGroupId = publicalgogroupid
          @Version = version
          @Introduction = introduction
          @PreviewInfo = previewinfo
          @PresetTrainImageInfo = presettrainimageinfo
          @PresetTrainCodeInfo = presettraincodeinfo
          @PresetModelInfo = presetmodelinfo
          @IsImported = isimported
          @CreateTime = createtime
          @UpdateTime = updatetime
          @DefaultResourceSpec = defaultresourcespec
          @DefaultInferenceResourceSpec = defaultinferenceresourcespec
          @SupportDeploy = supportdeploy
          @PresetTrainDataset = presettraindataset
          @TrainCodeDownloadUrl = traincodedownloadurl
          @TrainDataDownloadUrl = traindatadownloadurl
          @TrainParams = trainparams
          @PresetTrainCodeStartCmd = presettraincodestartcmd
          @IsPrivateModel = isprivatemodel
          @PresetTrainImageInfoList = presettrainimageinfolist
          @PresetInferenceImageInfoList = presetinferenceimageinfolist
          @PresetTrainCodeInfoList = presettraincodeinfolist
          @PresetModelInfoList = presetmodelinfolist
          @ModelCategory = modelcategory
          @PublicAlgoSeriesId = publicalgoseriesid
        end

        def deserialize(params)
          @PublicAlgoVersionId = params['PublicAlgoVersionId']
          @PublicAlgoGroupId = params['PublicAlgoGroupId']
          @Version = params['Version']
          @Introduction = params['Introduction']
          @PreviewInfo = params['PreviewInfo']
          unless params['PresetTrainImageInfo'].nil?
            @PresetTrainImageInfo = ImageInfo.new
            @PresetTrainImageInfo.deserialize(params['PresetTrainImageInfo'])
          end
          unless params['PresetTrainCodeInfo'].nil?
            @PresetTrainCodeInfo = MaterialInfo.new
            @PresetTrainCodeInfo.deserialize(params['PresetTrainCodeInfo'])
          end
          unless params['PresetModelInfo'].nil?
            @PresetModelInfo = MaterialInfo.new
            @PresetModelInfo.deserialize(params['PresetModelInfo'])
          end
          @IsImported = params['IsImported']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['DefaultResourceSpec'].nil?
            @DefaultResourceSpec = ResourceSpec.new
            @DefaultResourceSpec.deserialize(params['DefaultResourceSpec'])
          end
          unless params['DefaultInferenceResourceSpec'].nil?
            @DefaultInferenceResourceSpec = ResourceSpec.new
            @DefaultInferenceResourceSpec.deserialize(params['DefaultInferenceResourceSpec'])
          end
          @SupportDeploy = params['SupportDeploy']
          unless params['PresetTrainDataset'].nil?
            @PresetTrainDataset = MaterialInfo.new
            @PresetTrainDataset.deserialize(params['PresetTrainDataset'])
          end
          @TrainCodeDownloadUrl = params['TrainCodeDownloadUrl']
          @TrainDataDownloadUrl = params['TrainDataDownloadUrl']
          unless params['TrainParams'].nil?
            @TrainParams = []
            params['TrainParams'].each do |i|
              trainparam_tmp = TrainParam.new
              trainparam_tmp.deserialize(i)
              @TrainParams << trainparam_tmp
            end
          end
          @PresetTrainCodeStartCmd = params['PresetTrainCodeStartCmd']
          @IsPrivateModel = params['IsPrivateModel']
          unless params['PresetTrainImageInfoList'].nil?
            @PresetTrainImageInfoList = []
            params['PresetTrainImageInfoList'].each do |i|
              deviceimageinfo_tmp = DeviceImageInfo.new
              deviceimageinfo_tmp.deserialize(i)
              @PresetTrainImageInfoList << deviceimageinfo_tmp
            end
          end
          unless params['PresetInferenceImageInfoList'].nil?
            @PresetInferenceImageInfoList = []
            params['PresetInferenceImageInfoList'].each do |i|
              deviceimageinfo_tmp = DeviceImageInfo.new
              deviceimageinfo_tmp.deserialize(i)
              @PresetInferenceImageInfoList << deviceimageinfo_tmp
            end
          end
          unless params['PresetTrainCodeInfoList'].nil?
            @PresetTrainCodeInfoList = []
            params['PresetTrainCodeInfoList'].each do |i|
              devicematerialinfo_tmp = DeviceMaterialInfo.new
              devicematerialinfo_tmp.deserialize(i)
              @PresetTrainCodeInfoList << devicematerialinfo_tmp
            end
          end
          unless params['PresetModelInfoList'].nil?
            @PresetModelInfoList = []
            params['PresetModelInfoList'].each do |i|
              devicematerialinfo_tmp = DeviceMaterialInfo.new
              devicematerialinfo_tmp.deserialize(i)
              @PresetModelInfoList << devicematerialinfo_tmp
            end
          end
          @ModelCategory = params['ModelCategory']
          @PublicAlgoSeriesId = params['PublicAlgoSeriesId']
        end
      end

      # 公有云数据源结构
      class PublicDataSourceFS < TencentCloud::Common::AbstractModel
        # @param DataSourceId: 数据源id
        # @type DataSourceId: String
        # @param SubPath: 相对数据源子路径
        # @type SubPath: String

        attr_accessor :DataSourceId, :SubPath

        def initialize(datasourceid=nil, subpath=nil)
          @DataSourceId = datasourceid
          @SubPath = subpath
        end

        def deserialize(params)
          @DataSourceId = params['DataSourceId']
          @SubPath = params['SubPath']
        end
      end

      # PushTrainingMetrics请求参数结构体
      class PushTrainingMetricsRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>仅用于“工作空间”白名单功能。如需使用，请联系TI管理员开通白名单。</p>
        # @type TiProjectId: String
        # @param Data: 指标数据
        # @type Data: Array

        attr_accessor :TiProjectId, :Data

        def initialize(tiprojectid=nil, data=nil)
          @TiProjectId = tiprojectid
          @Data = data
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              metricdata_tmp = MetricData.new
              metricdata_tmp.deserialize(i)
              @Data << metricdata_tmp
            end
          end
        end
      end

      # PushTrainingMetrics返回参数结构体
      class PushTrainingMetricsResponse < TencentCloud::Common::AbstractModel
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

      # RDMA配置
      class RDMAConfig < TencentCloud::Common::AbstractModel
        # @param Enable: 是否开启RDMA
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enable: Boolean

        attr_accessor :Enable

        def initialize(enable=nil)
          @Enable = enable
        end

        def deserialize(params)
          @Enable = params['Enable']
        end
      end

      # cvm维修任务信息
      class RepairTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>维修任务ID</p>
        # @type TaskId: String
        # @param TaskTypeId: <p>任务类型ID<br>// - <code>101</code>：实例运行隐患<br>    // - <code>102</code>：实例运行异常<br>    // - <code>103</code>：实例硬盘异常<br>    // - <code>104</code>：实例网络连接异常<br>    // - <code>105</code>：实例运行预警<br>    // - <code>106</code>：实例硬盘预警<br>    // - <code>107</code>：实例维护升级</p>
        # @type TaskTypeId: Integer
        # @param TaskTypeName: <p>任务类型中文名</p>
        # @type TaskTypeName: String
        # @param CreateTime: <p>任务创建时间</p>
        # @type CreateTime: String
        # @param TaskDetail: <p>任务详情</p>
        # @type TaskDetail: String
        # @param Product: <p>产品类型，支持取值：<br>    //<br>    // - <code>CVM</code>：云服务器<br>    // - <code>CDH</code>：专用宿主机<br>    // - <code>CPM2.0</code>：裸金属云服务器</p>
        # @type Product: String

        attr_accessor :TaskId, :TaskTypeId, :TaskTypeName, :CreateTime, :TaskDetail, :Product

        def initialize(taskid=nil, tasktypeid=nil, tasktypename=nil, createtime=nil, taskdetail=nil, product=nil)
          @TaskId = taskid
          @TaskTypeId = tasktypeid
          @TaskTypeName = tasktypename
          @CreateTime = createtime
          @TaskDetail = taskdetail
          @Product = product
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskTypeId = params['TaskTypeId']
          @TaskTypeName = params['TaskTypeName']
          @CreateTime = params['CreateTime']
          @TaskDetail = params['TaskDetail']
          @Product = params['Product']
        end
      end

      # Notebook资源参数
      class ResourceConf < TencentCloud::Common::AbstractModel
        # @param Cpu: cpu 处理器资源, 单位为1/1000核 (for预付费)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cpu: Integer
        # @param Memory: memory 内存资源, 单位为1M (for预付费)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Memory: Integer
        # @param Gpu: gpu Gpu卡资源，单位为1/100卡，例如GpuType=T4时，1 Gpu = 1/100 T4卡 (for预付费)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Gpu: Integer
        # @param GpuType: GpuType 卡类型，参考资源组上对应的卡类型。eg: H800,A800,A100,T4,P4,V100等 (for预付费)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GpuType: String
        # @param InstanceType: 计算规格 (for后付费)，可选值如下：
        # TI.S.LARGE.POST: 4C8G
        # TI.S.2XLARGE16.POST:  8C16G
        # TI.S.2XLARGE32.POST:  8C32G
        # TI.S.4XLARGE32.POST:  16C32G
        # TI.S.4XLARGE64.POST:  16C64G
        # TI.S.6XLARGE48.POST:  24C48G
        # TI.S.6XLARGE96.POST:  24C96G
        # TI.S.8XLARGE64.POST:  32C64G
        # TI.S.8XLARGE128.POST : 32C128G
        # TI.GN10.2XLARGE40.POST: 8C40G V100*1
        # TI.GN10.5XLARGE80.POST:  18C80G V100*2
        # TI.GN10.10XLARGE160.POST :  32C160G V100*4
        # TI.GN10.20XLARGE320.POST :  72C320G V100*8
        # TI.GN7.8XLARGE128.POST: 32C128G T4*1
        # TI.GN7.10XLARGE160.POST: 40C160G T4*2
        # TI.GN7.20XLARGE320.POST: 80C320G T4*4
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceType: String

        attr_accessor :Cpu, :Memory, :Gpu, :GpuType, :InstanceType

        def initialize(cpu=nil, memory=nil, gpu=nil, gputype=nil, instancetype=nil)
          @Cpu = cpu
          @Memory = memory
          @Gpu = gpu
          @GpuType = gputype
          @InstanceType = instancetype
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Gpu = params['Gpu']
          @GpuType = params['GpuType']
          @InstanceType = params['InstanceType']
        end
      end

      # 资源配置
      class ResourceConfigInfo < TencentCloud::Common::AbstractModel
        # @param Role: <p>角色，eg：PS、WORKER、DRIVER、EXECUTOR</p>
        # @type Role: String
        # @param Cpu: <p>cpu核数，使用资源组时需配置。单位：1/1000，即1000=1核</p>
        # @type Cpu: Integer
        # @param Memory: <p>内存，使用资源组时需配置。单位为MB</p>
        # @type Memory: Integer
        # @param GpuType: <p>gpu卡类型，使用资源组时需配置</p>
        # @type GpuType: String
        # @param Gpu: <p>gpu卡数，使用资源组时需配置。单位：1/100，即100=1卡</p>
        # @type Gpu: Integer
        # @param InstanceType: <p>算力规格ID<br>计算规格 (for后付费)，可选值如下：<br>TI.S.LARGE.POST: 4C8G<br>TI.S.2XLARGE16.POST:  8C16G<br>TI.S.2XLARGE32.POST:  8C32G<br>TI.S.4XLARGE32.POST:  16C32G<br>TI.S.4XLARGE64.POST:  16C64G<br>TI.S.6XLARGE48.POST:  24C48G<br>TI.S.6XLARGE96.POST:  24C96G<br>TI.S.8XLARGE64.POST:  32C64G<br>TI.S.8XLARGE128.POST : 32C128G<br>TI.GN10.2XLARGE40.POST: 8C40G V100<em>1<br>TI.GN10.5XLARGE80.POST:  18C80G V100</em>2<br>TI.GN10.10XLARGE160.POST :  32C160G V100<em>4<br>TI.GN10.20XLARGE320.POST :  72C320G V100</em>8<br>TI.GN7.8XLARGE128.POST: 32C128G T4<em>1<br>TI.GN7.10XLARGE160.POST: 40C160G T4</em>2<br>TI.GN7.20XLARGE320.POST: 80C32</p>
        # @type InstanceType: String
        # @param InstanceNum: <p>计算节点数</p>
        # @type InstanceNum: Integer
        # @param InstanceTypeAlias: <p>算力规格名称<br>计算规格 (for后付费)，可选值如下：<br>4C8G<br>8C16G<br>8C32G<br>16C32G<br>6C64G<br>24C48G<br>24C96G<br>32C64G<br>32C128G<br>8C40G V100<em>1<br>8C80G V100</em>2<br>32C160G V100<em>4<br>72C320G V100</em>8<br>32C128G T4<em>1<br>40C160G T4</em>2<br>80C32</p>
        # @type InstanceTypeAlias: String
        # @param RDMAConfig: <p>RDMA配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RDMAConfig: :class:`Tencentcloud::Tione.v20211111.models.RDMAConfig`

        attr_accessor :Role, :Cpu, :Memory, :GpuType, :Gpu, :InstanceType, :InstanceNum, :InstanceTypeAlias, :RDMAConfig

        def initialize(role=nil, cpu=nil, memory=nil, gputype=nil, gpu=nil, instancetype=nil, instancenum=nil, instancetypealias=nil, rdmaconfig=nil)
          @Role = role
          @Cpu = cpu
          @Memory = memory
          @GpuType = gputype
          @Gpu = gpu
          @InstanceType = instancetype
          @InstanceNum = instancenum
          @InstanceTypeAlias = instancetypealias
          @RDMAConfig = rdmaconfig
        end

        def deserialize(params)
          @Role = params['Role']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @GpuType = params['GpuType']
          @Gpu = params['Gpu']
          @InstanceType = params['InstanceType']
          @InstanceNum = params['InstanceNum']
          @InstanceTypeAlias = params['InstanceTypeAlias']
          unless params['RDMAConfig'].nil?
            @RDMAConfig = RDMAConfig.new
            @RDMAConfig.deserialize(params['RDMAConfig'])
          end
        end
      end

      # 资源组
      class ResourceGroup < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: <p>资源组id</p>
        # @type ResourceGroupId: String
        # @param ResourceGroupName: <p>资源组名称</p>
        # @type ResourceGroupName: String
        # @param FreeInstance: <p>可用节点个数(运行中的节点)</p>
        # @type FreeInstance: Integer
        # @param TotalInstance: <p>总节点个数(所有节点)</p>
        # @type TotalInstance: Integer
        # @param UsedResource: <p>资源组已用的资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsedResource: :class:`Tencentcloud::Tione.v20211111.models.GroupResource`
        # @param TotalResource: <p>资源组总资源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalResource: :class:`Tencentcloud::Tione.v20211111.models.GroupResource`
        # @param InstanceSet: <p>节点信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceSet: Array
        # @param TagSet: <p>标签列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagSet: Array

        attr_accessor :ResourceGroupId, :ResourceGroupName, :FreeInstance, :TotalInstance, :UsedResource, :TotalResource, :InstanceSet, :TagSet

        def initialize(resourcegroupid=nil, resourcegroupname=nil, freeinstance=nil, totalinstance=nil, usedresource=nil, totalresource=nil, instanceset=nil, tagset=nil)
          @ResourceGroupId = resourcegroupid
          @ResourceGroupName = resourcegroupname
          @FreeInstance = freeinstance
          @TotalInstance = totalinstance
          @UsedResource = usedresource
          @TotalResource = totalresource
          @InstanceSet = instanceset
          @TagSet = tagset
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceGroupName = params['ResourceGroupName']
          @FreeInstance = params['FreeInstance']
          @TotalInstance = params['TotalInstance']
          unless params['UsedResource'].nil?
            @UsedResource = GroupResource.new
            @UsedResource.deserialize(params['UsedResource'])
          end
          unless params['TotalResource'].nil?
            @TotalResource = GroupResource.new
            @TotalResource.deserialize(params['TotalResource'])
          end
          unless params['InstanceSet'].nil?
            @InstanceSet = []
            params['InstanceSet'].each do |i|
              instance_tmp = Instance.new
              instance_tmp.deserialize(i)
              @InstanceSet << instance_tmp
            end
          end
          unless params['TagSet'].nil?
            @TagSet = []
            params['TagSet'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagSet << tag_tmp
            end
          end
        end
      end

      # 工作空间绑定的资源组信息
      class ResourceGroupInWorkspace < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: <p>资源组ID</p>
        # @type ResourceGroupId: String
        # @param ResourceGroupName: <p>资源组名称</p>
        # @type ResourceGroupName: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param Occupied: <p>是否有运行中的任务/服务占用</p>
        # @type Occupied: Boolean

        attr_accessor :ResourceGroupId, :ResourceGroupName, :Region, :Occupied

        def initialize(resourcegroupid=nil, resourcegroupname=nil, region=nil, occupied=nil)
          @ResourceGroupId = resourcegroupid
          @ResourceGroupName = resourcegroupname
          @Region = region
          @Occupied = occupied
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceGroupName = params['ResourceGroupName']
          @Region = params['Region']
          @Occupied = params['Occupied']
        end
      end

      # 在线服务中服务的资源组简略信息结构
      class ResourceGroupInfo < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: 资源组 id
        # @type ResourceGroupId: String
        # @param ResourceGroupName: 资源组名称
        # @type ResourceGroupName: String

        attr_accessor :ResourceGroupId, :ResourceGroupName

        def initialize(resourcegroupid=nil, resourcegroupname=nil)
          @ResourceGroupId = resourcegroupid
          @ResourceGroupName = resourcegroupname
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceGroupName = params['ResourceGroupName']
        end
      end

      # 描述资源信息
      class ResourceInfo < TencentCloud::Common::AbstractModel
        # @param Cpu: <p>处理器资源, 单位为1/1000核</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Cpu: Integer
        # @param Memory: <p>内存资源, 单位为1M</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Memory: Integer
        # @param Gpu: <p>Gpu卡个数资源, 单位为0.01单位的GpuType.<br>Gpu=100表示使用了“一张”gpu卡, 但此处的“一张”卡有可能是虚拟化后的1/4卡, 也有可能是整张卡. 取决于实例的机型<br>例1 实例的机型带有1张虚拟gpu卡, 每张虚拟gpu卡对应1/4张实际T4卡, 则此时 GpuType=T4, Gpu=100, RealGpu=25.<br>例2 实例的机型带有4张gpu整卡, 每张卡对应1张实际T4卡, 则 此时 GpuType=T4, Gpu=400, RealGpu=400.</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Gpu: Integer
        # @param GpuType: <p>Gpu卡型号 T4或者V100。仅展示当前 GPU 卡型号，若存在多类型同时使用，则参考 RealGpuDetailSet 的值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GpuType: String
        # @param RealGpu: <p>创建或更新时无需填写，仅展示需要关注<br>后付费非整卡实例对应的实际的Gpu卡资源, 表示gpu资源对应实际的gpu卡个数.<br>RealGpu=100表示实际使用了一张gpu卡, 对应实际的实例机型, 有可能代表带有1/4卡的实例4个, 或者带有1/2卡的实例2个, 或者带有1卡的实力1个.</p>
        # @type RealGpu: Integer
        # @param RealGpuDetailSet: <p>创建或更新时无需填写，仅展示需要关注。详细的GPU使用信息。</p>
        # @type RealGpuDetailSet: Array
        # @param EnableRDMA: <p>是否开启rdma</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableRDMA: Boolean
        # @param RdmaNumber: <p>rdma number</p>
        # @type RdmaNumber: Integer
        # @param RootDisk: <p>root disk size(GB)</p>
        # @type RootDisk: Integer
        # @param DataDisk: <p>data disk size(GB)</p>
        # @type DataDisk: Integer
        # @param Rdma: <p>rdma</p><p>取值范围：[0, 99]</p>
        # @type Rdma: Integer

        attr_accessor :Cpu, :Memory, :Gpu, :GpuType, :RealGpu, :RealGpuDetailSet, :EnableRDMA, :RdmaNumber, :RootDisk, :DataDisk, :Rdma

        def initialize(cpu=nil, memory=nil, gpu=nil, gputype=nil, realgpu=nil, realgpudetailset=nil, enablerdma=nil, rdmanumber=nil, rootdisk=nil, datadisk=nil, rdma=nil)
          @Cpu = cpu
          @Memory = memory
          @Gpu = gpu
          @GpuType = gputype
          @RealGpu = realgpu
          @RealGpuDetailSet = realgpudetailset
          @EnableRDMA = enablerdma
          @RdmaNumber = rdmanumber
          @RootDisk = rootdisk
          @DataDisk = datadisk
          @Rdma = rdma
        end

        def deserialize(params)
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          @Gpu = params['Gpu']
          @GpuType = params['GpuType']
          @RealGpu = params['RealGpu']
          unless params['RealGpuDetailSet'].nil?
            @RealGpuDetailSet = []
            params['RealGpuDetailSet'].each do |i|
              gpudetail_tmp = GpuDetail.new
              gpudetail_tmp.deserialize(i)
              @RealGpuDetailSet << gpudetail_tmp
            end
          end
          @EnableRDMA = params['EnableRDMA']
          @RdmaNumber = params['RdmaNumber']
          @RootDisk = params['RootDisk']
          @DataDisk = params['DataDisk']
          @Rdma = params['Rdma']
        end
      end

      # 资源组节点运行任务信息
      class ResourceInstanceRunningJobInfo < TencentCloud::Common::AbstractModel
        # @param PodName: <p>pod名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodName: String
        # @param TaskType: <p>任务类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskType: String
        # @param TaskId: <p>任务id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskName: <p>任务自定义名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String

        attr_accessor :PodName, :TaskType, :TaskId, :TaskName

        def initialize(podname=nil, tasktype=nil, taskid=nil, taskname=nil)
          @PodName = podname
          @TaskType = tasktype
          @TaskId = taskid
          @TaskName = taskname
        end

        def deserialize(params)
          @PodName = params['PodName']
          @TaskType = params['TaskType']
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
        end
      end

      # 资源级权限记录
      class ResourcePermission < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>资源类型</p>
        # @type ResourceType: String
        # @param Id: <p>资源ID</p>
        # @type Id: String
        # @param Permission: <p>权限值</p>
        # @type Permission: String
        # @param Name: <p>资源名称</p>
        # @type Name: String
        # @param SubUin: <p>创建者子账号</p>
        # @type SubUin: String
        # @param SubUinName: <p>创建者昵称</p>
        # @type SubUinName: String
        # @param DataSourceBrief: <p>数据源简要信息</p>
        # @type DataSourceBrief: :class:`Tencentcloud::Tione.v20211111.models.DataSourceBrief`

        attr_accessor :ResourceType, :Id, :Permission, :Name, :SubUin, :SubUinName, :DataSourceBrief

        def initialize(resourcetype=nil, id=nil, permission=nil, name=nil, subuin=nil, subuinname=nil, datasourcebrief=nil)
          @ResourceType = resourcetype
          @Id = id
          @Permission = permission
          @Name = name
          @SubUin = subuin
          @SubUinName = subuinname
          @DataSourceBrief = datasourcebrief
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @Id = params['Id']
          @Permission = params['Permission']
          @Name = params['Name']
          @SubUin = params['SubUin']
          @SubUinName = params['SubUinName']
          unless params['DataSourceBrief'].nil?
            @DataSourceBrief = DataSourceBrief.new
            @DataSourceBrief.deserialize(params['DataSourceBrief'])
          end
        end
      end

      # TI资源规格
      class ResourceSpec < TencentCloud::Common::AbstractModel
        # @param SpecAlias: 规格简称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecAlias: String
        # @param SpecId: 规格Id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecId: String
        # @param SpecName: 规则名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecName: String

        attr_accessor :SpecAlias, :SpecId, :SpecName

        def initialize(specalias=nil, specid=nil, specname=nil)
          @SpecAlias = specalias
          @SpecId = specid
          @SpecName = specname
        end

        def deserialize(params)
          @SpecAlias = params['SpecAlias']
          @SpecId = params['SpecId']
          @SpecName = params['SpecName']
        end
      end

      # 资源供应属性
      class ResourceSupplyAttribute < TencentCloud::Common::AbstractModel
        # @param SupplyType: <p>资源供应类型。TIDE:潮汐;SPOT:竞价;空:常规按量后付费</p>
        # @type SupplyType: String
        # @param ClusterType: <p>集群类型</p><p>枚举值：</p><ul><li>DEFAULT： 默认集群</li><li>THIRD： 第三方集群</li></ul><p>默认值：DEFAULT</p>
        # @type ClusterType: String

        attr_accessor :SupplyType, :ClusterType

        def initialize(supplytype=nil, clustertype=nil)
          @SupplyType = supplytype
          @ClusterType = clustertype
        end

        def deserialize(params)
          @SupplyType = params['SupplyType']
          @ClusterType = params['ClusterType']
        end
      end

      # 角色简要信息
      class RoleBriefInfo < TencentCloud::Common::AbstractModel
        # @param RoleId: <p>角色id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RoleId: String
        # @param RoleName: <p>角色名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RoleName: String

        attr_accessor :RoleId, :RoleName

        def initialize(roleid=nil, rolename=nil)
          @RoleId = roleid
          @RoleName = rolename
        end

        def deserialize(params)
          @RoleId = params['RoleId']
          @RoleName = params['RoleName']
        end
      end

      # 角色信息
      class RoleInfo < TencentCloud::Common::AbstractModel
        # @param RoleId: <p>角色ID</p>
        # @type RoleId: String
        # @param RoleName: <p>名称</p>
        # @type RoleName: String
        # @param RoleType: <p>角色类型。&quot;SYSTEM&quot; 内置角色，&quot;CUSTOMER&quot; 自定义角色</p>
        # @type RoleType: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UserCount: <p>绑定的用户数</p>
        # @type UserCount: Integer

        attr_accessor :RoleId, :RoleName, :RoleType, :Description, :CreateTime, :UserCount

        def initialize(roleid=nil, rolename=nil, roletype=nil, description=nil, createtime=nil, usercount=nil)
          @RoleId = roleid
          @RoleName = rolename
          @RoleType = roletype
          @Description = description
          @CreateTime = createtime
          @UserCount = usercount
        end

        def deserialize(params)
          @RoleId = params['RoleId']
          @RoleName = params['RoleName']
          @RoleType = params['RoleType']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @UserCount = params['UserCount']
        end
      end

      # 滚动更新策略
      class RollingUpdate < TencentCloud::Common::AbstractModel
        # @param MaxUnavailable: 滚动更新的最大不可用
        # @type MaxUnavailable: :class:`Tencentcloud::Tione.v20211111.models.NumOrPercent`
        # @param MaxSurge: 滚动更新的最大新增实例
        # @type MaxSurge: :class:`Tencentcloud::Tione.v20211111.models.NumOrPercent`

        attr_accessor :MaxUnavailable, :MaxSurge

        def initialize(maxunavailable=nil, maxsurge=nil)
          @MaxUnavailable = maxunavailable
          @MaxSurge = maxsurge
        end

        def deserialize(params)
          unless params['MaxUnavailable'].nil?
            @MaxUnavailable = NumOrPercent.new
            @MaxUnavailable.deserialize(params['MaxUnavailable'])
          end
          unless params['MaxSurge'].nil?
            @MaxSurge = NumOrPercent.new
            @MaxSurge.deserialize(params['MaxSurge'])
          end
        end
      end

      # 预制镜像中的运行库详情
      class RuntimeLib < TencentCloud::Common::AbstractModel
        # @param Name: <p>运行库名称</p>
        # @type Name: String
        # @param Version: <p>运行库版本号</p>
        # @type Version: String

        attr_accessor :Name, :Version

        def initialize(name=nil, version=nil)
          @Name = name
          @Version = version
        end

        def deserialize(params)
          @Name = params['Name']
          @Version = params['Version']
        end
      end

      # notebook ssh端口配置
      class SSHConfig < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开启ssh</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enable: Boolean
        # @param PublicKey: <p>公钥信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicKey: String
        # @param Port: <p>端口号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Port: Integer
        # @param LoginCommand: <p>登录命令</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LoginCommand: String
        # @param IsAddressChanged: <p>登录地址是否改变</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsAddressChanged: Boolean
        # @param PodSSHInfo: <p>POD访问信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodSSHInfo: :class:`Tencentcloud::Tione.v20211111.models.PodSSHInfo`

        attr_accessor :Enable, :PublicKey, :Port, :LoginCommand, :IsAddressChanged, :PodSSHInfo

        def initialize(enable=nil, publickey=nil, port=nil, logincommand=nil, isaddresschanged=nil, podsshinfo=nil)
          @Enable = enable
          @PublicKey = publickey
          @Port = port
          @LoginCommand = logincommand
          @IsAddressChanged = isaddresschanged
          @PodSSHInfo = podsshinfo
        end

        def deserialize(params)
          @Enable = params['Enable']
          @PublicKey = params['PublicKey']
          @Port = params['Port']
          @LoginCommand = params['LoginCommand']
          @IsAddressChanged = params['IsAddressChanged']
          unless params['PodSSHInfo'].nil?
            @PodSSHInfo = PodSSHInfo.new
            @PodSSHInfo.deserialize(params['PodSSHInfo'])
          end
        end
      end

      # 任务调度策略
      class SchedulePolicy < TencentCloud::Common::AbstractModel
        # @param PriorityClass: <p>任务优先级，取值 p0~p9，p0 最高、p9 最低</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PriorityClass: String

        attr_accessor :PriorityClass

        def initialize(priorityclass=nil)
          @PriorityClass = priorityclass
        end

        def deserialize(params)
          @PriorityClass = params['PriorityClass']
        end
      end

      # 定时的事务和行为
      class ScheduledAction < TencentCloud::Common::AbstractModel
        # @param ScheduleStop: 是否要定时停止服务，true or false。true 则 ScheduleStopTime 必填， false 则 ScheduleStopTime 不生效
        # @type ScheduleStop: Boolean
        # @param ScheduleStopTime: 要执行定时停止的时间，格式：“2022-01-26T19:46:22+08:00”
        # @type ScheduleStopTime: String

        attr_accessor :ScheduleStop, :ScheduleStopTime

        def initialize(schedulestop=nil, schedulestoptime=nil)
          @ScheduleStop = schedulestop
          @ScheduleStopTime = schedulestoptime
        end

        def deserialize(params)
          @ScheduleStop = params['ScheduleStop']
          @ScheduleStopTime = params['ScheduleStopTime']
        end
      end

      # 服务的调度策略配置
      class SchedulingPolicy < TencentCloud::Common::AbstractModel
        # @param CrossResourceGroupScheduling: 是否启用了跨资源组调度开关
        # @type CrossResourceGroupScheduling: Boolean

        attr_accessor :CrossResourceGroupScheduling

        def initialize(crossresourcegroupscheduling=nil)
          @CrossResourceGroupScheduling = crossresourcegroupscheduling
        end

        def deserialize(params)
          @CrossResourceGroupScheduling = params['CrossResourceGroupScheduling']
        end
      end

      # 表格数据集表头信息
      class SchemaInfo < TencentCloud::Common::AbstractModel
        # @param Name: 长度30字符内
        # @type Name: String
        # @param Type: 数据类型
        # @type Type: String

        attr_accessor :Name, :Type

        def initialize(name=nil, type=nil)
          @Name = name
          @Type = type
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
        end
      end

      # 描述在线服务
      class Service < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: <p>服务组id</p>
        # @type ServiceGroupId: String
        # @param ServiceId: <p>服务id</p>
        # @type ServiceId: String
        # @param ServiceGroupName: <p>服务组名</p>
        # @type ServiceGroupName: String
        # @param ServiceDescription: <p>服务描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceDescription: String
        # @param ServiceInfo: <p>服务的详细信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceInfo: :class:`Tencentcloud::Tione.v20211111.models.ServiceInfo`
        # @param ClusterId: <p>集群id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param Region: <p>地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Region: String
        # @param Namespace: <p>命名空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespace: String
        # @param ChargeType: <p>付费类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChargeType: String
        # @param ResourceGroupId: <p>包年包月服务的资源组id，按量计费的服务为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param ResourceGroupName: <p>包年包月服务对应的资源组名字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupName: String
        # @param Tags: <p>服务的标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param IngressName: <p>服务所在的 ingress 的 name</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IngressName: String
        # @param CreatedBy: <p>创建者</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedBy: String
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param Uin: <p>主账号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uin: String
        # @param SubUin: <p>子账号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubUin: String
        # @param AppId: <p>app_id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: Integer
        # @param BusinessStatus: <p>服务的业务状态<br>CREATING 创建中<br>CREATE_FAILED 创建失败<br>CREATE_SUCCEED 创建成功<br>ARREARS_STOP 因欠费停止<br>WHITELIST_STOP 白名单额度不足<br>RELEASE_FAILED 资源释放失败<br>WHITELIST_RELEASE_FAILED 白名单资源释放失败<br>TIMEOUT_EXCEPTION 创建超时异常<br>BILLING 计费中<br>WHITELIST_USING 白名单试用中</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BusinessStatus: String
        # @param ServiceLimit: <p>已废弃,以ServiceInfo中的对应为准</p>
        # @type ServiceLimit: :class:`Tencentcloud::Tione.v20211111.models.ServiceLimit`
        # @param ScheduledAction: <p>已废弃,以ServiceInfo中的对应为准</p>
        # @type ScheduledAction: :class:`Tencentcloud::Tione.v20211111.models.ScheduledAction`
        # @param CreateFailedReason: <p>服务创建失败的原因，创建成功后该字段为默认值 CREATE_SUCCEED</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateFailedReason: String
        # @param Status: <p>服务状态<br>CREATING 创建中<br>CREATE_FAILED 创建失败<br>TIMEOUT_EXCEPTION 创建超时异常<br>Normal 正常运行中<br>Stopped 已停止<br>Stopping 停止中<br>Abnormal 异常<br>Pending 启动中<br>Waiting 就绪中</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param BillingInfo: <p>费用信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BillingInfo: String
        # @param Weight: <p>模型权重</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Weight: Integer
        # @param CreateSource: <p>服务的创建来源<br>AUTO_ML: 来自自动学习的一键发布<br>DEFAULT: 其他来源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateSource: String
        # @param Version: <p>版本号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param LatestVersion: <p>服务组下服务的最高版本号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestVersion: String
        # @param ResourceGroupSWType: <p>资源组类别 托管 NORMAL，纳管 SW</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupSWType: String
        # @param ArchiveStatus: <p>服务的归档状态  Waiting 等待归档中，Archived 已归档</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ArchiveStatus: String
        # @param DeployType: <p>服务的部署类型 [STANDARD 标准部署，DIST 分布式多机部署] 默认STANDARD</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeployType: String
        # @param InstancePerReplicas: <p>单副本下的实例数，仅在部署类型为DIST时生效，默认1</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstancePerReplicas: String
        # @param MonitorSource: <p>用于监控查询的Source<br>枚举值，部分情况下与CreateSource不同，通过该字段兼容</p>
        # @type MonitorSource: String
        # @param SubUinName: <p>服务创建者的子账号名称</p>
        # @type SubUinName: String
        # @param SchedulingPolicy: <p>服务的调度策略</p>
        # @type SchedulingPolicy: :class:`Tencentcloud::Tione.v20211111.models.SchedulingPolicy`
        # @param ExternalResourceGroups: <p>外部的资源组信息，表示借调了哪些资源组的资源</p>
        # @type ExternalResourceGroups: Array
        # @param ProjectId: <p>服务所属的项目 id,0表示默认空间</p>
        # @type ProjectId: String
        # @param Changer: <p>变更服务的子账户</p>
        # @type Changer: String
        # @param ChangerName: <p>变更服务的子账户名称</p>
        # @type ChangerName: String
        # @param ResourceSupplyAttribute: <p>资源供应属性(潮汐/竞价等供应模式);空表示常规按量后付费</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceSupplyAttribute: :class:`Tencentcloud::Tione.v20211111.models.ResourceSupplyAttribute`

        attr_accessor :ServiceGroupId, :ServiceId, :ServiceGroupName, :ServiceDescription, :ServiceInfo, :ClusterId, :Region, :Namespace, :ChargeType, :ResourceGroupId, :ResourceGroupName, :Tags, :IngressName, :CreatedBy, :CreateTime, :UpdateTime, :Uin, :SubUin, :AppId, :BusinessStatus, :ServiceLimit, :ScheduledAction, :CreateFailedReason, :Status, :BillingInfo, :Weight, :CreateSource, :Version, :LatestVersion, :ResourceGroupSWType, :ArchiveStatus, :DeployType, :InstancePerReplicas, :MonitorSource, :SubUinName, :SchedulingPolicy, :ExternalResourceGroups, :ProjectId, :Changer, :ChangerName, :ResourceSupplyAttribute
        extend Gem::Deprecate
        deprecate :ServiceLimit, :none, 2026, 12
        deprecate :ServiceLimit=, :none, 2026, 12
        deprecate :ScheduledAction, :none, 2026, 12
        deprecate :ScheduledAction=, :none, 2026, 12

        def initialize(servicegroupid=nil, serviceid=nil, servicegroupname=nil, servicedescription=nil, serviceinfo=nil, clusterid=nil, region=nil, namespace=nil, chargetype=nil, resourcegroupid=nil, resourcegroupname=nil, tags=nil, ingressname=nil, createdby=nil, createtime=nil, updatetime=nil, uin=nil, subuin=nil, appid=nil, businessstatus=nil, servicelimit=nil, scheduledaction=nil, createfailedreason=nil, status=nil, billinginfo=nil, weight=nil, createsource=nil, version=nil, latestversion=nil, resourcegroupswtype=nil, archivestatus=nil, deploytype=nil, instanceperreplicas=nil, monitorsource=nil, subuinname=nil, schedulingpolicy=nil, externalresourcegroups=nil, projectid=nil, changer=nil, changername=nil, resourcesupplyattribute=nil)
          @ServiceGroupId = servicegroupid
          @ServiceId = serviceid
          @ServiceGroupName = servicegroupname
          @ServiceDescription = servicedescription
          @ServiceInfo = serviceinfo
          @ClusterId = clusterid
          @Region = region
          @Namespace = namespace
          @ChargeType = chargetype
          @ResourceGroupId = resourcegroupid
          @ResourceGroupName = resourcegroupname
          @Tags = tags
          @IngressName = ingressname
          @CreatedBy = createdby
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Uin = uin
          @SubUin = subuin
          @AppId = appid
          @BusinessStatus = businessstatus
          @ServiceLimit = servicelimit
          @ScheduledAction = scheduledaction
          @CreateFailedReason = createfailedreason
          @Status = status
          @BillingInfo = billinginfo
          @Weight = weight
          @CreateSource = createsource
          @Version = version
          @LatestVersion = latestversion
          @ResourceGroupSWType = resourcegroupswtype
          @ArchiveStatus = archivestatus
          @DeployType = deploytype
          @InstancePerReplicas = instanceperreplicas
          @MonitorSource = monitorsource
          @SubUinName = subuinname
          @SchedulingPolicy = schedulingpolicy
          @ExternalResourceGroups = externalresourcegroups
          @ProjectId = projectid
          @Changer = changer
          @ChangerName = changername
          @ResourceSupplyAttribute = resourcesupplyattribute
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @ServiceId = params['ServiceId']
          @ServiceGroupName = params['ServiceGroupName']
          @ServiceDescription = params['ServiceDescription']
          unless params['ServiceInfo'].nil?
            @ServiceInfo = ServiceInfo.new
            @ServiceInfo.deserialize(params['ServiceInfo'])
          end
          @ClusterId = params['ClusterId']
          @Region = params['Region']
          @Namespace = params['Namespace']
          @ChargeType = params['ChargeType']
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceGroupName = params['ResourceGroupName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @IngressName = params['IngressName']
          @CreatedBy = params['CreatedBy']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @AppId = params['AppId']
          @BusinessStatus = params['BusinessStatus']
          unless params['ServiceLimit'].nil?
            @ServiceLimit = ServiceLimit.new
            @ServiceLimit.deserialize(params['ServiceLimit'])
          end
          unless params['ScheduledAction'].nil?
            @ScheduledAction = ScheduledAction.new
            @ScheduledAction.deserialize(params['ScheduledAction'])
          end
          @CreateFailedReason = params['CreateFailedReason']
          @Status = params['Status']
          @BillingInfo = params['BillingInfo']
          @Weight = params['Weight']
          @CreateSource = params['CreateSource']
          @Version = params['Version']
          @LatestVersion = params['LatestVersion']
          @ResourceGroupSWType = params['ResourceGroupSWType']
          @ArchiveStatus = params['ArchiveStatus']
          @DeployType = params['DeployType']
          @InstancePerReplicas = params['InstancePerReplicas']
          @MonitorSource = params['MonitorSource']
          @SubUinName = params['SubUinName']
          unless params['SchedulingPolicy'].nil?
            @SchedulingPolicy = SchedulingPolicy.new
            @SchedulingPolicy.deserialize(params['SchedulingPolicy'])
          end
          unless params['ExternalResourceGroups'].nil?
            @ExternalResourceGroups = []
            params['ExternalResourceGroups'].each do |i|
              resourcegroupinfo_tmp = ResourceGroupInfo.new
              resourcegroupinfo_tmp.deserialize(i)
              @ExternalResourceGroups << resourcegroupinfo_tmp
            end
          end
          @ProjectId = params['ProjectId']
          @Changer = params['Changer']
          @ChangerName = params['ChangerName']
          unless params['ResourceSupplyAttribute'].nil?
            @ResourceSupplyAttribute = ResourceSupplyAttribute.new
            @ResourceSupplyAttribute.deserialize(params['ResourceSupplyAttribute'])
          end
        end
      end

      # 服务的调用信息，服务组下唯一
      class ServiceCallInfo < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: 服务组id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceGroupId: String
        # @param InnerHttpAddr: 内网http调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerHttpAddr: String
        # @param InnerHttpsAddr: 内网https调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerHttpsAddr: String
        # @param OuterHttpAddr: 内网http调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OuterHttpAddr: String
        # @param OuterHttpsAddr: 内网https调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OuterHttpsAddr: String
        # @param AppKey: 调用key
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppKey: String
        # @param AppSecret: 调用secret
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppSecret: String
        # @param AuthorizationEnable: 鉴权是否开启
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthorizationEnable: Boolean

        attr_accessor :ServiceGroupId, :InnerHttpAddr, :InnerHttpsAddr, :OuterHttpAddr, :OuterHttpsAddr, :AppKey, :AppSecret, :AuthorizationEnable

        def initialize(servicegroupid=nil, innerhttpaddr=nil, innerhttpsaddr=nil, outerhttpaddr=nil, outerhttpsaddr=nil, appkey=nil, appsecret=nil, authorizationenable=nil)
          @ServiceGroupId = servicegroupid
          @InnerHttpAddr = innerhttpaddr
          @InnerHttpsAddr = innerhttpsaddr
          @OuterHttpAddr = outerhttpaddr
          @OuterHttpsAddr = outerhttpsaddr
          @AppKey = appkey
          @AppSecret = appsecret
          @AuthorizationEnable = authorizationenable
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @InnerHttpAddr = params['InnerHttpAddr']
          @InnerHttpsAddr = params['InnerHttpsAddr']
          @OuterHttpAddr = params['OuterHttpAddr']
          @OuterHttpsAddr = params['OuterHttpsAddr']
          @AppKey = params['AppKey']
          @AppSecret = params['AppSecret']
          @AuthorizationEnable = params['AuthorizationEnable']
        end
      end

      # V2版本的服务调用信息
      class ServiceCallInfoV2 < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: 服务组id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceGroupId: String
        # @param InternetEndpoint: 服务的公网调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InternetEndpoint: String
        # @param AuthorizationEnable: 鉴权是否开启
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthorizationEnable: Boolean
        # @param AuthToken: 鉴权token，仅当AuthorizationEnable为true时有效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthToken: String
        # @param AuthTokens: LLM token 列表
        # @type AuthTokens: Array
        # @param EnableLimit: 是否开启限流
        # @type EnableLimit: Boolean
        # @param GrpcHost: 访问grpc时需携带的虚拟Host
        # @type GrpcHost: String
        # @param GatewayConfig: 网关相关配置
        # @type GatewayConfig: :class:`Tencentcloud::Tione.v20211111.models.GatewayConfig`

        attr_accessor :ServiceGroupId, :InternetEndpoint, :AuthorizationEnable, :AuthToken, :AuthTokens, :EnableLimit, :GrpcHost, :GatewayConfig

        def initialize(servicegroupid=nil, internetendpoint=nil, authorizationenable=nil, authtoken=nil, authtokens=nil, enablelimit=nil, grpchost=nil, gatewayconfig=nil)
          @ServiceGroupId = servicegroupid
          @InternetEndpoint = internetendpoint
          @AuthorizationEnable = authorizationenable
          @AuthToken = authtoken
          @AuthTokens = authtokens
          @EnableLimit = enablelimit
          @GrpcHost = grpchost
          @GatewayConfig = gatewayconfig
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @InternetEndpoint = params['InternetEndpoint']
          @AuthorizationEnable = params['AuthorizationEnable']
          @AuthToken = params['AuthToken']
          unless params['AuthTokens'].nil?
            @AuthTokens = []
            params['AuthTokens'].each do |i|
              authtoken_tmp = AuthToken.new
              authtoken_tmp.deserialize(i)
              @AuthTokens << authtoken_tmp
            end
          end
          @EnableLimit = params['EnableLimit']
          @GrpcHost = params['GrpcHost']
          unless params['GatewayConfig'].nil?
            @GatewayConfig = GatewayConfig.new
            @GatewayConfig.deserialize(params['GatewayConfig'])
          end
        end
      end

      # 服务共享弹性网卡设置
      class ServiceEIP < TencentCloud::Common::AbstractModel
        # @param EnableEIP: 是否开启TIONE内网到外部的访问
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableEIP: Boolean
        # @param VpcId: 用户VpcId
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: 用户subnetId
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String

        attr_accessor :EnableEIP, :VpcId, :SubnetId

        def initialize(enableeip=nil, vpcid=nil, subnetid=nil)
          @EnableEIP = enableeip
          @VpcId = vpcid
          @SubnetId = subnetid
        end

        def deserialize(params)
          @EnableEIP = params['EnableEIP']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
        end
      end

      # 共享弹性网卡信息
      class ServiceEIPInfo < TencentCloud::Common::AbstractModel
        # @param ServiceId: 服务ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceId: String
        # @param VpcId: 用户VpcId
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: 用户子网Id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String

        attr_accessor :ServiceId, :VpcId, :SubnetId

        def initialize(serviceid=nil, vpcid=nil, subnetid=nil)
          @ServiceId = serviceid
          @VpcId = vpcid
          @SubnetId = subnetid
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
        end
      end

      # 在线服务一个服务组的信息
      class ServiceGroup < TencentCloud::Common::AbstractModel
        # @param ServiceGroupId: <p>服务组id</p>
        # @type ServiceGroupId: String
        # @param ServiceGroupName: <p>服务组名</p>
        # @type ServiceGroupName: String
        # @param CreatedBy: <p>创建者</p>
        # @type CreatedBy: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Uin: <p>主账号</p>
        # @type Uin: String
        # @param ServiceCount: <p>服务组下服务总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceCount: Integer
        # @param RunningServiceCount: <p>服务组下在运行的服务数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunningServiceCount: Integer
        # @param Services: <p>服务描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Services: Array
        # @param Status: <p>服务组状态，与服务一致<br> CREATING 创建中<br>     CREATE_FAILED 创建失败<br>     Normal    正常运行中<br>     Stopped  已停止<br>     Stopping 停止中<br>     Abnormal 异常<br>     Pending 启动中<br>     Waiting 就绪中</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param Tags: <p>服务组标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param LatestVersion: <p>服务组下最高版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestVersion: String
        # @param BusinessStatus: <p>服务的业务状态<br>CREATING 创建中<br>     CREATE_FAILED 创建失败<br>     ARREARS_STOP 因欠费被强制停止<br>     BILLING 计费中<br>     WHITELIST_USING 白名单试用中<br>     WHITELIST_STOP 白名单额度不足</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BusinessStatus: String
        # @param BillingInfo: <p>服务的计费信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BillingInfo: String
        # @param CreateSource: <p>服务的创建来源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateSource: String
        # @param WeightUpdateStatus: <p>服务组的权重更新状态<br>UPDATING 更新中<br>     UPDATED 更新成功<br>     UPDATE_FAILED 更新失败</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WeightUpdateStatus: String
        # @param ReplicasCount: <p>服务组下运行的pod数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReplicasCount: Integer
        # @param AvailableReplicasCount: <p>服务组下期望的pod数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AvailableReplicasCount: Integer
        # @param SubUin: <p>服务组的subuin</p>
        # @type SubUin: String
        # @param AppId: <p>服务组的app_id</p>
        # @type AppId: Integer
        # @param AuthorizationEnable: <p>是否开启鉴权</p>
        # @type AuthorizationEnable: Boolean
        # @param AuthTokens: <p>限流鉴权 token 列表</p>
        # @type AuthTokens: Array
        # @param MonitorSource: <p>用于监控的创建来源字段</p>
        # @type MonitorSource: String
        # @param SubUinName: <p>子用户的 nickname</p>
        # @type SubUinName: String
        # @param GatewayLogConfig: <p>网关日志投递相关配置</p>
        # @type GatewayLogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param GatewayConfig: <p>网关路由相关配置</p>
        # @type GatewayConfig: :class:`Tencentcloud::Tione.v20211111.models.GatewayConfig`
        # @param Changer: <p>变更服务的子账户</p>
        # @type Changer: String
        # @param ChangerName: <p>变更服务的子账户名称</p>
        # @type ChangerName: String
        # @param SmartRouter: <p>智能路由（SmartRouter）配置与运行时状态。未开启时该字段为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SmartRouter: :class:`Tencentcloud::Tione.v20211111.models.SmartRouter`

        attr_accessor :ServiceGroupId, :ServiceGroupName, :CreatedBy, :CreateTime, :UpdateTime, :Uin, :ServiceCount, :RunningServiceCount, :Services, :Status, :Tags, :LatestVersion, :BusinessStatus, :BillingInfo, :CreateSource, :WeightUpdateStatus, :ReplicasCount, :AvailableReplicasCount, :SubUin, :AppId, :AuthorizationEnable, :AuthTokens, :MonitorSource, :SubUinName, :GatewayLogConfig, :GatewayConfig, :Changer, :ChangerName, :SmartRouter

        def initialize(servicegroupid=nil, servicegroupname=nil, createdby=nil, createtime=nil, updatetime=nil, uin=nil, servicecount=nil, runningservicecount=nil, services=nil, status=nil, tags=nil, latestversion=nil, businessstatus=nil, billinginfo=nil, createsource=nil, weightupdatestatus=nil, replicascount=nil, availablereplicascount=nil, subuin=nil, appid=nil, authorizationenable=nil, authtokens=nil, monitorsource=nil, subuinname=nil, gatewaylogconfig=nil, gatewayconfig=nil, changer=nil, changername=nil, smartrouter=nil)
          @ServiceGroupId = servicegroupid
          @ServiceGroupName = servicegroupname
          @CreatedBy = createdby
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Uin = uin
          @ServiceCount = servicecount
          @RunningServiceCount = runningservicecount
          @Services = services
          @Status = status
          @Tags = tags
          @LatestVersion = latestversion
          @BusinessStatus = businessstatus
          @BillingInfo = billinginfo
          @CreateSource = createsource
          @WeightUpdateStatus = weightupdatestatus
          @ReplicasCount = replicascount
          @AvailableReplicasCount = availablereplicascount
          @SubUin = subuin
          @AppId = appid
          @AuthorizationEnable = authorizationenable
          @AuthTokens = authtokens
          @MonitorSource = monitorsource
          @SubUinName = subuinname
          @GatewayLogConfig = gatewaylogconfig
          @GatewayConfig = gatewayconfig
          @Changer = changer
          @ChangerName = changername
          @SmartRouter = smartrouter
        end

        def deserialize(params)
          @ServiceGroupId = params['ServiceGroupId']
          @ServiceGroupName = params['ServiceGroupName']
          @CreatedBy = params['CreatedBy']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Uin = params['Uin']
          @ServiceCount = params['ServiceCount']
          @RunningServiceCount = params['RunningServiceCount']
          unless params['Services'].nil?
            @Services = []
            params['Services'].each do |i|
              service_tmp = Service.new
              service_tmp.deserialize(i)
              @Services << service_tmp
            end
          end
          @Status = params['Status']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @LatestVersion = params['LatestVersion']
          @BusinessStatus = params['BusinessStatus']
          @BillingInfo = params['BillingInfo']
          @CreateSource = params['CreateSource']
          @WeightUpdateStatus = params['WeightUpdateStatus']
          @ReplicasCount = params['ReplicasCount']
          @AvailableReplicasCount = params['AvailableReplicasCount']
          @SubUin = params['SubUin']
          @AppId = params['AppId']
          @AuthorizationEnable = params['AuthorizationEnable']
          unless params['AuthTokens'].nil?
            @AuthTokens = []
            params['AuthTokens'].each do |i|
              authtoken_tmp = AuthToken.new
              authtoken_tmp.deserialize(i)
              @AuthTokens << authtoken_tmp
            end
          end
          @MonitorSource = params['MonitorSource']
          @SubUinName = params['SubUinName']
          unless params['GatewayLogConfig'].nil?
            @GatewayLogConfig = LogConfig.new
            @GatewayLogConfig.deserialize(params['GatewayLogConfig'])
          end
          unless params['GatewayConfig'].nil?
            @GatewayConfig = GatewayConfig.new
            @GatewayConfig.deserialize(params['GatewayConfig'])
          end
          @Changer = params['Changer']
          @ChangerName = params['ChangerName']
          unless params['SmartRouter'].nil?
            @SmartRouter = SmartRouter.new
            @SmartRouter.deserialize(params['SmartRouter'])
          end
        end
      end

      # 推理服务在集群中的信息
      class ServiceInfo < TencentCloud::Common::AbstractModel
        # @param Replicas: <p>期望运行的Pod数量，停止状态是0<br>不同计费模式和调节模式下对应关系如下<br>PREPAID 和 POSTPAID_BY_HOUR:<br>手动调节模式下对应 实例数量<br>自动调节模式下对应 基于时间的默认策略的实例数量<br>HYBRID_PAID:<br>后付费实例手动调节模式下对应 实例数量<br>后付费实例自动调节模式下对应 时间策略的默认策略的实例数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Replicas: Integer
        # @param ImageInfo: <p>镜像信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param Env: <p>环境变量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Env: Array
        # @param Resources: <p>资源信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Resources: :class:`Tencentcloud::Tione.v20211111.models.ResourceInfo`
        # @param InstanceType: <p>后付费实例对应的机型规格</p>
        # @type InstanceType: String
        # @param ModelInfo: <p>模型信息</p>
        # @type ModelInfo: :class:`Tencentcloud::Tione.v20211111.models.ModelInfo`
        # @param LogEnable: <p>是否启用日志</p>
        # @type LogEnable: Boolean
        # @param LogConfig: <p>日志配置</p>
        # @type LogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param AuthorizationEnable: <p>是否开启鉴权</p>
        # @type AuthorizationEnable: Boolean
        # @param HorizontalPodAutoscaler: <p>hpa配置</p>
        # @type HorizontalPodAutoscaler: :class:`Tencentcloud::Tione.v20211111.models.HorizontalPodAutoscaler`
        # @param Status: <p>服务的状态描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: :class:`Tencentcloud::Tione.v20211111.models.WorkloadStatus`
        # @param Weight: <p>权重</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Weight: Integer
        # @param ResourceTotal: <p>资源总量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceTotal: :class:`Tencentcloud::Tione.v20211111.models.ResourceInfo`
        # @param OldReplicas: <p>历史实例数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OldReplicas: Integer
        # @param HybridBillingPrepaidReplicas: <p>计费模式[HYBRID_PAID]时生效, 用于标识混合计费模式下的预付费实例数, 若不填则默认为1</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HybridBillingPrepaidReplicas: Integer
        # @param OldHybridBillingPrepaidReplicas: <p>历史 HYBRID_PAID 时的实例数，用户恢复服务</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OldHybridBillingPrepaidReplicas: Integer
        # @param ModelHotUpdateEnable: <p>是否开启模型的热更新。默认不开启</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelHotUpdateEnable: Boolean
        # @param InstanceAlias: <p>服务的规格别名</p>
        # @type InstanceAlias: String
        # @param ScaleMode: <p>实例数量调节方式,默认为手动<br>支持：自动 - &quot;AUTO&quot;, 手动 - &quot;MANUAL&quot;</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScaleMode: String
        # @param CronScaleJobs: <p>定时伸缩任务</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CronScaleJobs: Array
        # @param ScaleStrategy: <p>定时伸缩策略</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScaleStrategy: String
        # @param ScheduledAction: <p>定时停止的配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScheduledAction: :class:`Tencentcloud::Tione.v20211111.models.ScheduledAction`
        # @param PodList: <p>实例列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodList: Array
        # @param Pods: <p>Pod列表信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Pods: :class:`Tencentcloud::Tione.v20211111.models.Pod`
        # @param PodInfos: <p>Pod列表信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodInfos: Array
        # @param ServiceLimit: <p>服务限速限流相关配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceLimit: :class:`Tencentcloud::Tione.v20211111.models.ServiceLimit`
        # @param ModelTurboEnable: <p>是否开启模型的加速, 仅对StableDiffusion(动态加速)格式的模型有效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelTurboEnable: Boolean
        # @param VolumeMount: <p>挂载</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VolumeMount: :class:`Tencentcloud::Tione.v20211111.models.VolumeMount`
        # @param InferCodeInfo: <p>推理代码信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InferCodeInfo: :class:`Tencentcloud::Tione.v20211111.models.InferCodeInfo`
        # @param Command: <p>服务的启动命令</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Command: String
        # @param ServiceEIP: <p>开启TIONE内网访问外部设置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceEIP: :class:`Tencentcloud::Tione.v20211111.models.ServiceEIP`
        # @param ServicePort: <p>服务端口，默认为8501</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServicePort: Integer
        # @param TerminationGracePeriodSeconds: <p>服务的优雅退出时限。单位为秒，默认值为30，最小为1</p>
        # @type TerminationGracePeriodSeconds: Integer
        # @param PreStopCommand: <p>服务实例停止前执行的命令，执行完毕或执行时间超过优雅退出时限后实例结束</p>
        # @type PreStopCommand: Array
        # @param GrpcEnable: <p>是否启用grpc端口</p>
        # @type GrpcEnable: Boolean
        # @param HealthProbe: <p>健康探针</p>
        # @type HealthProbe: :class:`Tencentcloud::Tione.v20211111.models.HealthProbe`
        # @param RollingUpdate: <p>滚动更新配置</p>
        # @type RollingUpdate: :class:`Tencentcloud::Tione.v20211111.models.RollingUpdate`
        # @param InstancePerReplicas: <p>单副本下的实例数，仅在部署类型为DIST、ROLE时生效，默认1</p>
        # @type InstancePerReplicas: Integer
        # @param VolumeMounts: <p>批量数据盘挂载配置</p>
        # @type VolumeMounts: Array
        # @param SchedulingStrategy: <p>调度策略 [binpack] 优先占满整机，尽量避免碎卡（默认值）[spread] 优先分散在各个节点，确保服务高可用</p>
        # @type SchedulingStrategy: String
        # @param NodeCount: <p>服务实际运行的节点数</p>
        # @type NodeCount: Integer
        # @param InferTemplateId: <p>推理模板Id</p><p>参数格式：推理模板 ID</p>
        # @type InferTemplateId: String

        attr_accessor :Replicas, :ImageInfo, :Env, :Resources, :InstanceType, :ModelInfo, :LogEnable, :LogConfig, :AuthorizationEnable, :HorizontalPodAutoscaler, :Status, :Weight, :ResourceTotal, :OldReplicas, :HybridBillingPrepaidReplicas, :OldHybridBillingPrepaidReplicas, :ModelHotUpdateEnable, :InstanceAlias, :ScaleMode, :CronScaleJobs, :ScaleStrategy, :ScheduledAction, :PodList, :Pods, :PodInfos, :ServiceLimit, :ModelTurboEnable, :VolumeMount, :InferCodeInfo, :Command, :ServiceEIP, :ServicePort, :TerminationGracePeriodSeconds, :PreStopCommand, :GrpcEnable, :HealthProbe, :RollingUpdate, :InstancePerReplicas, :VolumeMounts, :SchedulingStrategy, :NodeCount, :InferTemplateId
        extend Gem::Deprecate
        deprecate :PodList, :none, 2026, 12
        deprecate :PodList=, :none, 2026, 12
        deprecate :Pods, :none, 2026, 12
        deprecate :Pods=, :none, 2026, 12

        def initialize(replicas=nil, imageinfo=nil, env=nil, resources=nil, instancetype=nil, modelinfo=nil, logenable=nil, logconfig=nil, authorizationenable=nil, horizontalpodautoscaler=nil, status=nil, weight=nil, resourcetotal=nil, oldreplicas=nil, hybridbillingprepaidreplicas=nil, oldhybridbillingprepaidreplicas=nil, modelhotupdateenable=nil, instancealias=nil, scalemode=nil, cronscalejobs=nil, scalestrategy=nil, scheduledaction=nil, podlist=nil, pods=nil, podinfos=nil, servicelimit=nil, modelturboenable=nil, volumemount=nil, infercodeinfo=nil, command=nil, serviceeip=nil, serviceport=nil, terminationgraceperiodseconds=nil, prestopcommand=nil, grpcenable=nil, healthprobe=nil, rollingupdate=nil, instanceperreplicas=nil, volumemounts=nil, schedulingstrategy=nil, nodecount=nil, infertemplateid=nil)
          @Replicas = replicas
          @ImageInfo = imageinfo
          @Env = env
          @Resources = resources
          @InstanceType = instancetype
          @ModelInfo = modelinfo
          @LogEnable = logenable
          @LogConfig = logconfig
          @AuthorizationEnable = authorizationenable
          @HorizontalPodAutoscaler = horizontalpodautoscaler
          @Status = status
          @Weight = weight
          @ResourceTotal = resourcetotal
          @OldReplicas = oldreplicas
          @HybridBillingPrepaidReplicas = hybridbillingprepaidreplicas
          @OldHybridBillingPrepaidReplicas = oldhybridbillingprepaidreplicas
          @ModelHotUpdateEnable = modelhotupdateenable
          @InstanceAlias = instancealias
          @ScaleMode = scalemode
          @CronScaleJobs = cronscalejobs
          @ScaleStrategy = scalestrategy
          @ScheduledAction = scheduledaction
          @PodList = podlist
          @Pods = pods
          @PodInfos = podinfos
          @ServiceLimit = servicelimit
          @ModelTurboEnable = modelturboenable
          @VolumeMount = volumemount
          @InferCodeInfo = infercodeinfo
          @Command = command
          @ServiceEIP = serviceeip
          @ServicePort = serviceport
          @TerminationGracePeriodSeconds = terminationgraceperiodseconds
          @PreStopCommand = prestopcommand
          @GrpcEnable = grpcenable
          @HealthProbe = healthprobe
          @RollingUpdate = rollingupdate
          @InstancePerReplicas = instanceperreplicas
          @VolumeMounts = volumemounts
          @SchedulingStrategy = schedulingstrategy
          @NodeCount = nodecount
          @InferTemplateId = infertemplateid
        end

        def deserialize(params)
          @Replicas = params['Replicas']
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          unless params['Env'].nil?
            @Env = []
            params['Env'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @Env << envvar_tmp
            end
          end
          unless params['Resources'].nil?
            @Resources = ResourceInfo.new
            @Resources.deserialize(params['Resources'])
          end
          @InstanceType = params['InstanceType']
          unless params['ModelInfo'].nil?
            @ModelInfo = ModelInfo.new
            @ModelInfo.deserialize(params['ModelInfo'])
          end
          @LogEnable = params['LogEnable']
          unless params['LogConfig'].nil?
            @LogConfig = LogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          @AuthorizationEnable = params['AuthorizationEnable']
          unless params['HorizontalPodAutoscaler'].nil?
            @HorizontalPodAutoscaler = HorizontalPodAutoscaler.new
            @HorizontalPodAutoscaler.deserialize(params['HorizontalPodAutoscaler'])
          end
          unless params['Status'].nil?
            @Status = WorkloadStatus.new
            @Status.deserialize(params['Status'])
          end
          @Weight = params['Weight']
          unless params['ResourceTotal'].nil?
            @ResourceTotal = ResourceInfo.new
            @ResourceTotal.deserialize(params['ResourceTotal'])
          end
          @OldReplicas = params['OldReplicas']
          @HybridBillingPrepaidReplicas = params['HybridBillingPrepaidReplicas']
          @OldHybridBillingPrepaidReplicas = params['OldHybridBillingPrepaidReplicas']
          @ModelHotUpdateEnable = params['ModelHotUpdateEnable']
          @InstanceAlias = params['InstanceAlias']
          @ScaleMode = params['ScaleMode']
          unless params['CronScaleJobs'].nil?
            @CronScaleJobs = []
            params['CronScaleJobs'].each do |i|
              cronscalejob_tmp = CronScaleJob.new
              cronscalejob_tmp.deserialize(i)
              @CronScaleJobs << cronscalejob_tmp
            end
          end
          @ScaleStrategy = params['ScaleStrategy']
          unless params['ScheduledAction'].nil?
            @ScheduledAction = ScheduledAction.new
            @ScheduledAction.deserialize(params['ScheduledAction'])
          end
          @PodList = params['PodList']
          unless params['Pods'].nil?
            @Pods = Pod.new
            @Pods.deserialize(params['Pods'])
          end
          unless params['PodInfos'].nil?
            @PodInfos = []
            params['PodInfos'].each do |i|
              pod_tmp = Pod.new
              pod_tmp.deserialize(i)
              @PodInfos << pod_tmp
            end
          end
          unless params['ServiceLimit'].nil?
            @ServiceLimit = ServiceLimit.new
            @ServiceLimit.deserialize(params['ServiceLimit'])
          end
          @ModelTurboEnable = params['ModelTurboEnable']
          unless params['VolumeMount'].nil?
            @VolumeMount = VolumeMount.new
            @VolumeMount.deserialize(params['VolumeMount'])
          end
          unless params['InferCodeInfo'].nil?
            @InferCodeInfo = InferCodeInfo.new
            @InferCodeInfo.deserialize(params['InferCodeInfo'])
          end
          @Command = params['Command']
          unless params['ServiceEIP'].nil?
            @ServiceEIP = ServiceEIP.new
            @ServiceEIP.deserialize(params['ServiceEIP'])
          end
          @ServicePort = params['ServicePort']
          @TerminationGracePeriodSeconds = params['TerminationGracePeriodSeconds']
          @PreStopCommand = params['PreStopCommand']
          @GrpcEnable = params['GrpcEnable']
          unless params['HealthProbe'].nil?
            @HealthProbe = HealthProbe.new
            @HealthProbe.deserialize(params['HealthProbe'])
          end
          unless params['RollingUpdate'].nil?
            @RollingUpdate = RollingUpdate.new
            @RollingUpdate.deserialize(params['RollingUpdate'])
          end
          @InstancePerReplicas = params['InstancePerReplicas']
          unless params['VolumeMounts'].nil?
            @VolumeMounts = []
            params['VolumeMounts'].each do |i|
              volumemount_tmp = VolumeMount.new
              volumemount_tmp.deserialize(i)
              @VolumeMounts << volumemount_tmp
            end
          end
          @SchedulingStrategy = params['SchedulingStrategy']
          @NodeCount = params['NodeCount']
          @InferTemplateId = params['InferTemplateId']
        end
      end

      # 服务的限流限速等配置
      class ServiceLimit < TencentCloud::Common::AbstractModel
        # @param EnableInstanceRpsLimit: 是否开启实例层面限流限速，true or false。true 则 InstanceRpsLimit 必填， false 则 InstanceRpsLimit 不生效
        # @type EnableInstanceRpsLimit: Boolean
        # @param InstanceRpsLimit: 每个服务实例的 request per second 限速, 0 为不限流
        # @type InstanceRpsLimit: Integer
        # @param EnableInstanceReqLimit: 是否开启单实例最大并发数限制，true or false。true 则 InstanceReqLimit 必填， false 则 InstanceReqLimit 不生效
        # @type EnableInstanceReqLimit: Boolean
        # @param InstanceReqLimit: 每个服务实例的最大并发
        # @type InstanceReqLimit: Integer

        attr_accessor :EnableInstanceRpsLimit, :InstanceRpsLimit, :EnableInstanceReqLimit, :InstanceReqLimit

        def initialize(enableinstancerpslimit=nil, instancerpslimit=nil, enableinstancereqlimit=nil, instancereqlimit=nil)
          @EnableInstanceRpsLimit = enableinstancerpslimit
          @InstanceRpsLimit = instancerpslimit
          @EnableInstanceReqLimit = enableinstancereqlimit
          @InstanceReqLimit = instancereqlimit
        end

        def deserialize(params)
          @EnableInstanceRpsLimit = params['EnableInstanceRpsLimit']
          @InstanceRpsLimit = params['InstanceRpsLimit']
          @EnableInstanceReqLimit = params['EnableInstanceReqLimit']
          @InstanceReqLimit = params['InstanceReqLimit']
        end
      end

      # sidecar容器配置
      class SidecarSpec < TencentCloud::Common::AbstractModel
        # @param ImageInfo: 镜像配置
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`

        attr_accessor :ImageInfo

        def initialize(imageinfo=nil)
          @ImageInfo = imageinfo
        end

        def deserialize(params)
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
        end
      end

      # 智能路由完整对象（挂在 ServiceGroup 的 44 号）
      class SmartRouter < TencentCloud::Common::AbstractModel
        # @param Enabled: 智能路由开关状态（true=已开启，false=未开启/已停止）
        # @type Enabled: Boolean
        # @param ServiceGroupId: 绑定的服务组 ID（一对一）
        # @type ServiceGroupId: String
        # @param ComponentList: 组件列表（gateway + scheduler；repeated 为未来扩展预留）
        # @type ComponentList: Array
        # @param Creator: 创建人
        # @type Creator: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String

        attr_accessor :Enabled, :ServiceGroupId, :ComponentList, :Creator, :CreateTime, :UpdateTime

        def initialize(enabled=nil, servicegroupid=nil, componentlist=nil, creator=nil, createtime=nil, updatetime=nil)
          @Enabled = enabled
          @ServiceGroupId = servicegroupid
          @ComponentList = componentlist
          @Creator = creator
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @ServiceGroupId = params['ServiceGroupId']
          unless params['ComponentList'].nil?
            @ComponentList = []
            params['ComponentList'].each do |i|
              smartroutercomponent_tmp = SmartRouterComponent.new
              smartroutercomponent_tmp.deserialize(i)
              @ComponentList << smartroutercomponent_tmp
            end
          end
          @Creator = params['Creator']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 智能路由组件（运行时视图，对齐 ModelService.RoleSpec + ServiceInfo.Status）
      class SmartRouterComponent < TencentCloud::Common::AbstractModel
        # @param Name: <p>组件名称：{ServiceGroupId}-gateway / {ServiceGroupId}-scheduler</p>
        # @type Name: String
        # @param Type: <p>组件类型：&quot;Gateway&quot; / &quot;Scheduler&quot;</p>
        # @type Type: String
        # @param ImageInfo: <p>组件镜像（从 K8s Deployment 实时查询）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param ResourceConfig: <p>期望配置（Replicas/Cpu/Memory/Env）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceConfig: :class:`Tencentcloud::Tione.v20211111.models.SmartRouterResourceConfig`
        # @param Status: <p>组件状态：CREATING 创建中 / CREATE_FAILED 创建失败 / Normal 正常运行中 / Stopped 已停止 / Stopping 停止中 / Abnormal 异常 / Pending 启动中 / Waiting 就绪中</p>
        # @type Status: String
        # @param ResourceSpec: <p>资源规格（查询时回显用户创建/修改时的资源选择）。公有云场景展示：ChargeType / Zone / ResourceSupplyAttribute / ResourceGroupSWType；内网版场景展示：QueueId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceSpec: :class:`Tencentcloud::Tione.v20211111.models.SmartRouterResourceSpec`
        # @param BusinessStatus: <p>业务状态（组件级计费状态，Gateway/Scheduler 独立判定）：Billing 计费中 / Normal 正常（未计费或已停止计费）/ WhitelistUsing 白名单使用中（免计费）</p>
        # @type BusinessStatus: String
        # @param BillingInfo: <p>费用信息（组件级计费明细 JSON 字符串，格式与 Service.BillingInfo 一致，前端可复用同一渲染逻辑）</p>
        # @type BillingInfo: String

        attr_accessor :Name, :Type, :ImageInfo, :ResourceConfig, :Status, :ResourceSpec, :BusinessStatus, :BillingInfo

        def initialize(name=nil, type=nil, imageinfo=nil, resourceconfig=nil, status=nil, resourcespec=nil, businessstatus=nil, billinginfo=nil)
          @Name = name
          @Type = type
          @ImageInfo = imageinfo
          @ResourceConfig = resourceconfig
          @Status = status
          @ResourceSpec = resourcespec
          @BusinessStatus = businessstatus
          @BillingInfo = billinginfo
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          unless params['ResourceConfig'].nil?
            @ResourceConfig = SmartRouterResourceConfig.new
            @ResourceConfig.deserialize(params['ResourceConfig'])
          end
          @Status = params['Status']
          unless params['ResourceSpec'].nil?
            @ResourceSpec = SmartRouterResourceSpec.new
            @ResourceSpec.deserialize(params['ResourceSpec'])
          end
          @BusinessStatus = params['BusinessStatus']
          @BillingInfo = params['BillingInfo']
        end
      end

      # Gateway（Envoy）与 Scheduler（EPP）资源配置（字段完全一致，合并为统一类型）
      class SmartRouterResourceConfig < TencentCloud::Common::AbstractModel
        # @param Replicas: <p>副本数，最小 1，建议 &gt;=2 以确保高可用；Scheduler（EPP）默认 2（保障 EPP 高可用与 Gossip 同步）</p>
        # @type Replicas: Integer
        # @param Cpu: <p>处理器资源，单位为 1/1000 核（milliCPU），与 EMS 一致</p>
        # @type Cpu: Integer
        # @param Memory: <p>内存资源，单位为 1MB，与 EMS 一致</p>
        # @type Memory: Integer
        # @param Env: <p>自定义环境变量，用于覆盖 Deployment 内置默认环境变量。Gateway 典型用途：覆盖 BACKEND_SERVICE_HOST 等；Scheduler 典型用途：覆盖 LRU_CAPACITY、BLOCK_SIZE_TOKENS 等</p>
        # @type Env: Array
        # @param InstanceType: <p>实例类型/规格，用于指定组件运行的机器规格</p>
        # @type InstanceType: String
        # @param Sidecar: <p>sidecar 容器配置，复用推理服务同款 SidecarSpec；未设置或 ImageInfo.ImageUrl 为空时不创建 sidecar 容器。sidecar 容器环境变量与组件主容器保持一致，不单独下发</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sidecar: :class:`Tencentcloud::Tione.v20211111.models.SidecarSpec`

        attr_accessor :Replicas, :Cpu, :Memory, :Env, :InstanceType, :Sidecar

        def initialize(replicas=nil, cpu=nil, memory=nil, env=nil, instancetype=nil, sidecar=nil)
          @Replicas = replicas
          @Cpu = cpu
          @Memory = memory
          @Env = env
          @InstanceType = instancetype
          @Sidecar = sidecar
        end

        def deserialize(params)
          @Replicas = params['Replicas']
          @Cpu = params['Cpu']
          @Memory = params['Memory']
          unless params['Env'].nil?
            @Env = []
            params['Env'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @Env << envvar_tmp
            end
          end
          @InstanceType = params['InstanceType']
          unless params['Sidecar'].nil?
            @Sidecar = SidecarSpec.new
            @Sidecar.deserialize(params['Sidecar'])
          end
        end
      end

      # 智能路由资源规格（整个智能路由实例共享，Gateway/Scheduler 两个组件使用同一套资源池）。对应推理服务 CreateModelServiceRequest 顶层的 ChargeType/Zone/QueueId 等字段语义。
      class SmartRouterResourceSpec < TencentCloud::Common::AbstractModel
        # @param ChargeType: <p>付费模式：PREPAID（预付费）/ POSTPAID_BY_HOUR（后付费）。不传则默认 POSTPAID_BY_HOUR</p>
        # @type ChargeType: String
        # @param ResourceGroupId: <p>预付费资源组 ID（ChargeType=PREPAID 时必填）</p>
        # @type ResourceGroupId: String
        # @param ResourceGroupName: <p>预付费资源组名称（output only，ChargeType=PREPAID 时有值，查询时回显）</p>
        # @type ResourceGroupName: String
        # @param Zone: <p>可用区（如 ap-guangzhou-3），公有云场景用于指定机器来源</p>
        # @type Zone: String
        # @param QueueId: <p>资源队列 ID（内网版使用，标识任务所属的调度队列）</p>
        # @type QueueId: String
        # @param Priority: <p>服务的优先级，可选范围 [0,9]，默认 0（内网版/私有化使用）</p>
        # @type Priority: Integer
        # @param ResourceSupplyAttribute: <p>资源供应属性（潮汐/竞价等供应模式），公有云场景用于指定机器来源类型。仅区分供应来源，计费/部署/伸缩仍按后付费处理（ChargeType 恒为 POSTPAID_BY_HOUR）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceSupplyAttribute: :class:`Tencentcloud::Tione.v20211111.models.ResourceSupplyAttribute`
        # @param ResourceGroupSWType: <p>资源组类型（output only，查询时回显供前端区分资源组表单）。枚举值：NORMAL（托管资源组）/ SW（纳管资源组）。按量计费（ChargeType=POSTPAID_BY_HOUR）时为空；写入时仍以查询到的资源组实际类型为准，调用方无需传入</p>
        # @type ResourceGroupSWType: String

        attr_accessor :ChargeType, :ResourceGroupId, :ResourceGroupName, :Zone, :QueueId, :Priority, :ResourceSupplyAttribute, :ResourceGroupSWType

        def initialize(chargetype=nil, resourcegroupid=nil, resourcegroupname=nil, zone=nil, queueid=nil, priority=nil, resourcesupplyattribute=nil, resourcegroupswtype=nil)
          @ChargeType = chargetype
          @ResourceGroupId = resourcegroupid
          @ResourceGroupName = resourcegroupname
          @Zone = zone
          @QueueId = queueid
          @Priority = priority
          @ResourceSupplyAttribute = resourcesupplyattribute
          @ResourceGroupSWType = resourcegroupswtype
        end

        def deserialize(params)
          @ChargeType = params['ChargeType']
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceGroupName = params['ResourceGroupName']
          @Zone = params['Zone']
          @QueueId = params['QueueId']
          @Priority = params['Priority']
          unless params['ResourceSupplyAttribute'].nil?
            @ResourceSupplyAttribute = ResourceSupplyAttribute.new
            @ResourceSupplyAttribute.deserialize(params['ResourceSupplyAttribute'])
          end
          @ResourceGroupSWType = params['ResourceGroupSWType']
        end
      end

      # 计费项内容
      class Spec < TencentCloud::Common::AbstractModel
        # @param SpecId: <p>计费项标签</p>
        # @type SpecId: String
        # @param SpecName: <p>计费项名称</p>
        # @type SpecName: String
        # @param SpecAlias: <p>计费项显示名称</p>
        # @type SpecAlias: String
        # @param Available: <p>是否售罄</p>
        # @type Available: Boolean
        # @param AvailableRegion: <p>当前资源售罄时，可用的区域有哪些</p>
        # @type AvailableRegion: Array
        # @param SpecFeatures: <p>当前计费项支持的特性</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecFeatures: Array
        # @param SpecType: <p>计费项类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecType: String
        # @param GpuType: <p>GPU类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GpuType: String
        # @param CategoryId: <p>计费项CategoryId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CategoryId: String

        attr_accessor :SpecId, :SpecName, :SpecAlias, :Available, :AvailableRegion, :SpecFeatures, :SpecType, :GpuType, :CategoryId

        def initialize(specid=nil, specname=nil, specalias=nil, available=nil, availableregion=nil, specfeatures=nil, spectype=nil, gputype=nil, categoryid=nil)
          @SpecId = specid
          @SpecName = specname
          @SpecAlias = specalias
          @Available = available
          @AvailableRegion = availableregion
          @SpecFeatures = specfeatures
          @SpecType = spectype
          @GpuType = gputype
          @CategoryId = categoryid
        end

        def deserialize(params)
          @SpecId = params['SpecId']
          @SpecName = params['SpecName']
          @SpecAlias = params['SpecAlias']
          @Available = params['Available']
          @AvailableRegion = params['AvailableRegion']
          @SpecFeatures = params['SpecFeatures']
          @SpecType = params['SpecType']
          @GpuType = params['GpuType']
          @CategoryId = params['CategoryId']
        end
      end

      # 计费项询价结果
      class SpecPrice < TencentCloud::Common::AbstractModel
        # @param SpecName: 计费项名称
        # @type SpecName: String
        # @param TotalCost: 原价，单位：分。最大值42亿，超过则返回0
        # @type TotalCost: Integer
        # @param RealTotalCost: 优惠后的价格，单位：分
        # @type RealTotalCost: Integer
        # @param SpecCount: 计费项数量
        # @type SpecCount: Integer

        attr_accessor :SpecName, :TotalCost, :RealTotalCost, :SpecCount

        def initialize(specname=nil, totalcost=nil, realtotalcost=nil, speccount=nil)
          @SpecName = specname
          @TotalCost = totalcost
          @RealTotalCost = realtotalcost
          @SpecCount = speccount
        end

        def deserialize(params)
          @SpecName = params['SpecName']
          @TotalCost = params['TotalCost']
          @RealTotalCost = params['RealTotalCost']
          @SpecCount = params['SpecCount']
        end
      end

      # 计费项询价单元
      class SpecUnit < TencentCloud::Common::AbstractModel
        # @param SpecName: 计费项名称
        # @type SpecName: String
        # @param SpecCount: 计费项数量,建议不超过100万
        # @type SpecCount: Integer

        attr_accessor :SpecName, :SpecCount

        def initialize(specname=nil, speccount=nil)
          @SpecName = specname
          @SpecCount = speccount
        end

        def deserialize(params)
          @SpecName = params['SpecName']
          @SpecCount = params['SpecCount']
        end
      end

      # 启动命令信息
      class StartCmdInfo < TencentCloud::Common::AbstractModel
        # @param StartCmd: 启动命令
        # @type StartCmd: String
        # @param PsStartCmd: ps启动命令
        # @type PsStartCmd: String
        # @param WorkerStartCmd: worker启动命令
        # @type WorkerStartCmd: String

        attr_accessor :StartCmd, :PsStartCmd, :WorkerStartCmd

        def initialize(startcmd=nil, psstartcmd=nil, workerstartcmd=nil)
          @StartCmd = startcmd
          @PsStartCmd = psstartcmd
          @WorkerStartCmd = workerstartcmd
        end

        def deserialize(params)
          @StartCmd = params['StartCmd']
          @PsStartCmd = params['PsStartCmd']
          @WorkerStartCmd = params['WorkerStartCmd']
        end
      end

      # StartNotebook请求参数结构体
      class StartNotebookRequest < TencentCloud::Common::AbstractModel
        # @param Id: notebook id
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Id, :TiProjectId

        def initialize(id=nil, tiprojectid=nil)
          @Id = id
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
        end
      end

      # StartNotebook返回参数结构体
      class StartNotebookResponse < TencentCloud::Common::AbstractModel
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

      # StartTrainingTask请求参数结构体
      class StartTrainingTaskRequest < TencentCloud::Common::AbstractModel
        # @param Id: 训练任务ID
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Id, :TiProjectId

        def initialize(id=nil, tiprojectid=nil)
          @Id = id
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
        end
      end

      # StartTrainingTask返回参数结构体
      class StartTrainingTaskResponse < TencentCloud::Common::AbstractModel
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

      # 实例状况
      class StatefulSetCondition < TencentCloud::Common::AbstractModel
        # @param Message: 信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String
        # @param Reason: 原因
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Reason: String
        # @param Status: Status of the condition, one of True, False, Unknown.
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param Type: 类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param LastTransitionTime: 上次更新的时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastTransitionTime: String
        # @param LastUpdateTime: 上次更新的时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastUpdateTime: String

        attr_accessor :Message, :Reason, :Status, :Type, :LastTransitionTime, :LastUpdateTime

        def initialize(message=nil, reason=nil, status=nil, type=nil, lasttransitiontime=nil, lastupdatetime=nil)
          @Message = message
          @Reason = reason
          @Status = status
          @Type = type
          @LastTransitionTime = lasttransitiontime
          @LastUpdateTime = lastupdatetime
        end

        def deserialize(params)
          @Message = params['Message']
          @Reason = params['Reason']
          @Status = params['Status']
          @Type = params['Type']
          @LastTransitionTime = params['LastTransitionTime']
          @LastUpdateTime = params['LastUpdateTime']
        end
      end

      # StopModelAccelerateTask请求参数结构体
      class StopModelAccelerateTaskRequest < TencentCloud::Common::AbstractModel
        # @param ModelAccTaskId: <p>模型加速任务ID</p>
        # @type ModelAccTaskId: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :ModelAccTaskId, :TiProjectId

        def initialize(modelacctaskid=nil, tiprojectid=nil)
          @ModelAccTaskId = modelacctaskid
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @ModelAccTaskId = params['ModelAccTaskId']
          @TiProjectId = params['TiProjectId']
        end
      end

      # StopModelAccelerateTask返回参数结构体
      class StopModelAccelerateTaskResponse < TencentCloud::Common::AbstractModel
        # @param ModelAccTaskId: <p>模型加速任务ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelAccTaskId: String
        # @param AsyncTaskId: <p>异步任务ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AsyncTaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModelAccTaskId, :AsyncTaskId, :RequestId

        def initialize(modelacctaskid=nil, asynctaskid=nil, requestid=nil)
          @ModelAccTaskId = modelacctaskid
          @AsyncTaskId = asynctaskid
          @RequestId = requestid
        end

        def deserialize(params)
          @ModelAccTaskId = params['ModelAccTaskId']
          @AsyncTaskId = params['AsyncTaskId']
          @RequestId = params['RequestId']
        end
      end

      # StopNotebook请求参数结构体
      class StopNotebookRequest < TencentCloud::Common::AbstractModel
        # @param Id: notebook id
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Id, :TiProjectId

        def initialize(id=nil, tiprojectid=nil)
          @Id = id
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
        end
      end

      # StopNotebook返回参数结构体
      class StopNotebookResponse < TencentCloud::Common::AbstractModel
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

      # StopTrainingTask请求参数结构体
      class StopTrainingTaskRequest < TencentCloud::Common::AbstractModel
        # @param Id: 训练任务ID
        # @type Id: String
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Id, :TiProjectId

        def initialize(id=nil, tiprojectid=nil)
          @Id = id
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Id = params['Id']
          @TiProjectId = params['TiProjectId']
        end
      end

      # StopTrainingTask返回参数结构体
      class StopTrainingTaskResponse < TencentCloud::Common::AbstractModel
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

      # 存储额外配置
      class StorageExtraConf < TencentCloud::Common::AbstractModel
        # @param CFSStorageType: <p>cfs的存储类型<br>  // HP:通用性能型<br>  // SD:通用标准型<br>  // TP:turbo性能型<br>  // TB:turbo标准型<br>  // THP:吞吐型</p>
        # @type CFSStorageType: String
        # @param CFSProtocol: <p>cfs的协议</p>
        # @type CFSProtocol: String

        attr_accessor :CFSStorageType, :CFSProtocol

        def initialize(cfsstoragetype=nil, cfsprotocol=nil)
          @CFSStorageType = cfsstoragetype
          @CFSProtocol = cfsprotocol
        end

        def deserialize(params)
          @CFSStorageType = params['CFSStorageType']
          @CFSProtocol = params['CFSProtocol']
        end
      end

      # 子账号信息
      class SubAccountInfo < TencentCloud::Common::AbstractModel
        # @param Uin: 腾讯云主账号UIN
        # @type Uin: String
        # @param SubUin: 腾讯云子账号UIN
        # @type SubUin: String
        # @param SubUinName: 子账号名称
        # @type SubUinName: String
        # @param LinuxUid: 子账号在Linux下的UID
        # @type LinuxUid: Integer
        # @param LinuxGid: 子账号在Linux下的GID
        # @type LinuxGid: Integer
        # @param LinuxUserName: 子账号在Linux下的用户名
        # @type LinuxUserName: String
        # @param EnableRootLogin: 是否开启 root 登录
        # @type EnableRootLogin: Boolean
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String

        attr_accessor :Uin, :SubUin, :SubUinName, :LinuxUid, :LinuxGid, :LinuxUserName, :EnableRootLogin, :UpdateTime

        def initialize(uin=nil, subuin=nil, subuinname=nil, linuxuid=nil, linuxgid=nil, linuxusername=nil, enablerootlogin=nil, updatetime=nil)
          @Uin = uin
          @SubUin = subuin
          @SubUinName = subuinname
          @LinuxUid = linuxuid
          @LinuxGid = linuxgid
          @LinuxUserName = linuxusername
          @EnableRootLogin = enablerootlogin
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @SubUinName = params['SubUinName']
          @LinuxUid = params['LinuxUid']
          @LinuxGid = params['LinuxGid']
          @LinuxUserName = params['LinuxUserName']
          @EnableRootLogin = params['EnableRootLogin']
          @UpdateTime = params['UpdateTime']
        end
      end

      # tcp socket 健康探针检查行为
      class TCPSocketAction < TencentCloud::Common::AbstractModel
        # @param Port: 调用端口
        # @type Port: Integer

        attr_accessor :Port

        def initialize(port=nil)
          @Port = port
        end

        def deserialize(params)
          @Port = params['Port']
        end
      end

      # 太极服务的调用信息
      class TJCallInfo < TencentCloud::Common::AbstractModel
        # @param HttpAddr: 调用地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HttpAddr: String
        # @param Token: token
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Token: String
        # @param CallExample: 调用示例
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CallExample: String

        attr_accessor :HttpAddr, :Token, :CallExample

        def initialize(httpaddr=nil, token=nil, callexample=nil)
          @HttpAddr = httpaddr
          @Token = token
          @CallExample = callexample
        end

        def deserialize(params)
          @HttpAddr = params['HttpAddr']
          @Token = params['Token']
          @CallExample = params['CallExample']
        end
      end

      # 描述腾讯云标签
      class Tag < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签键
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagKey: String
        # @param TagValue: 标签值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagValue: String

        attr_accessor :TagKey, :TagValue

        def initialize(tagkey=nil, tagvalue=nil)
          @TagKey = tagkey
          @TagValue = tagvalue
        end

        def deserialize(params)
          @TagKey = params['TagKey']
          @TagValue = params['TagValue']
        end
      end

      # Tag过滤参数
      class TagFilter < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签键
        # @type TagKey: String
        # @param TagValues: 多个标签值
        # @type TagValues: Array

        attr_accessor :TagKey, :TagValues

        def initialize(tagkey=nil, tagvalues=nil)
          @TagKey = tagkey
          @TagValues = tagvalues
        end

        def deserialize(params)
          @TagKey = params['TagKey']
          @TagValues = params['TagValues']
        end
      end

      # 训练超参
      class TrainParam < TencentCloud::Common::AbstractModel
        # @param Name: 参数名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param DefaultValue: 默认参数值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultValue: String
        # @param Comment: 参数注释
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param Type: 参数类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Required: 是否必选
        # @type Required: Boolean
        # @param Value: 参数值
        # @type Value: String
        # @param Range: 参数范围
        # @type Range: Array
        # @param Enum: 参数选项
        # @type Enum: Array

        attr_accessor :Name, :DefaultValue, :Comment, :Type, :Required, :Value, :Range, :Enum

        def initialize(name=nil, defaultvalue=nil, comment=nil, type=nil, required=nil, value=nil, range=nil, enum=nil)
          @Name = name
          @DefaultValue = defaultvalue
          @Comment = comment
          @Type = type
          @Required = required
          @Value = value
          @Range = range
          @Enum = enum
        end

        def deserialize(params)
          @Name = params['Name']
          @DefaultValue = params['DefaultValue']
          @Comment = params['Comment']
          @Type = params['Type']
          @Required = params['Required']
          @Value = params['Value']
          @Range = params['Range']
          @Enum = params['Enum']
        end
      end

      # 训练诊断工具配置
      class TrainToolConfig < TencentCloud::Common::AbstractModel
        # @param EnableHangMonitor: <p>是否开启 Hang 检测</p><p>默认值：false</p>
        # @type EnableHangMonitor: Boolean
        # @param HangMonitorNodes: <p>Hang 检测的节点列表</p>
        # @type HangMonitorNodes: Array
        # @param LogHangTimeoutInMinute: <p>Hang 超时时间</p><p>取值范围：[1, 14400]</p><p>单位：分</p>
        # @type LogHangTimeoutInMinute: Integer

        attr_accessor :EnableHangMonitor, :HangMonitorNodes, :LogHangTimeoutInMinute

        def initialize(enablehangmonitor=nil, hangmonitornodes=nil, loghangtimeoutinminute=nil)
          @EnableHangMonitor = enablehangmonitor
          @HangMonitorNodes = hangmonitornodes
          @LogHangTimeoutInMinute = loghangtimeoutinminute
        end

        def deserialize(params)
          @EnableHangMonitor = params['EnableHangMonitor']
          @HangMonitorNodes = params['HangMonitorNodes']
          @LogHangTimeoutInMinute = params['LogHangTimeoutInMinute']
        end
      end

      # 模型版本列表
      class TrainingModelVersionDTO < TencentCloud::Common::AbstractModel
        # @param TrainingModelId: 模型id
        # @type TrainingModelId: String
        # @param TrainingModelVersionId: 模型版本id
        # @type TrainingModelVersionId: String
        # @param TrainingModelVersion: 模型版本
        # @type TrainingModelVersion: String
        # @param TrainingModelSource: 模型来源
        # @type TrainingModelSource: String
        # @param TrainingModelCreateTime: 创建时间
        # @type TrainingModelCreateTime: String
        # @param TrainingModelCreator: 创建人uin
        # @type TrainingModelCreator: String
        # @param AlgorithmFramework: 算法框架
        # @type AlgorithmFramework: String
        # @param ReasoningEnvironment: 推理环境
        # @type ReasoningEnvironment: String
        # @param ReasoningEnvironmentSource: 推理环境来源
        # @type ReasoningEnvironmentSource: String
        # @param TrainingModelIndex: 模型指标
        # @type TrainingModelIndex: String
        # @param TrainingJobName: 训练任务名称
        # @type TrainingJobName: String
        # @param TrainingModelCosPath: 模型cos路径
        # @type TrainingModelCosPath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param TrainingModelName: 模型名称
        # @type TrainingModelName: String
        # @param TrainingJobId: 训练任务id
        # @type TrainingJobId: String
        # @param ReasoningImageInfo: 自定义推理环境
        # @type ReasoningImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param CreateTime: 模型版本创建时间
        # @type CreateTime: String
        # @param TrainingModelStatus: 模型处理状态
        # STATUS_SUCCESS：导入成功，STATUS_FAILED：导入失败 ，STATUS_RUNNING：导入中
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainingModelStatus: String
        # @param TrainingModelProgress: 模型处理进度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainingModelProgress: Integer
        # @param TrainingModelErrorMsg: 模型错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainingModelErrorMsg: String
        # @param TrainingModelFormat: 模型格式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainingModelFormat: String
        # @param VersionType: 模型版本类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionType: String
        # @param GPUType: GPU类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GPUType: String
        # @param AutoClean: 模型自动清理开关
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoClean: String
        # @param ModelCleanPeriod: 模型清理周期
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelCleanPeriod: Integer
        # @param MaxReservedModels: 模型数量保留上限
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxReservedModels: Integer
        # @param ModelHotUpdatePath: 模型热更新目录
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelHotUpdatePath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param ReasoningEnvironmentId: 推理环境id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReasoningEnvironmentId: String
        # @param TrainingJobVersion: 训练任务版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainingJobVersion: String
        # @param TrainingPreference: 训练偏好
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainingPreference: String
        # @param AutoMLTaskId: 自动学习任务id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoMLTaskId: String
        # @param IsQAT: 是否QAT模型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsQAT: Boolean

        attr_accessor :TrainingModelId, :TrainingModelVersionId, :TrainingModelVersion, :TrainingModelSource, :TrainingModelCreateTime, :TrainingModelCreator, :AlgorithmFramework, :ReasoningEnvironment, :ReasoningEnvironmentSource, :TrainingModelIndex, :TrainingJobName, :TrainingModelCosPath, :TrainingModelName, :TrainingJobId, :ReasoningImageInfo, :CreateTime, :TrainingModelStatus, :TrainingModelProgress, :TrainingModelErrorMsg, :TrainingModelFormat, :VersionType, :GPUType, :AutoClean, :ModelCleanPeriod, :MaxReservedModels, :ModelHotUpdatePath, :ReasoningEnvironmentId, :TrainingJobVersion, :TrainingPreference, :AutoMLTaskId, :IsQAT

        def initialize(trainingmodelid=nil, trainingmodelversionid=nil, trainingmodelversion=nil, trainingmodelsource=nil, trainingmodelcreatetime=nil, trainingmodelcreator=nil, algorithmframework=nil, reasoningenvironment=nil, reasoningenvironmentsource=nil, trainingmodelindex=nil, trainingjobname=nil, trainingmodelcospath=nil, trainingmodelname=nil, trainingjobid=nil, reasoningimageinfo=nil, createtime=nil, trainingmodelstatus=nil, trainingmodelprogress=nil, trainingmodelerrormsg=nil, trainingmodelformat=nil, versiontype=nil, gputype=nil, autoclean=nil, modelcleanperiod=nil, maxreservedmodels=nil, modelhotupdatepath=nil, reasoningenvironmentid=nil, trainingjobversion=nil, trainingpreference=nil, automltaskid=nil, isqat=nil)
          @TrainingModelId = trainingmodelid
          @TrainingModelVersionId = trainingmodelversionid
          @TrainingModelVersion = trainingmodelversion
          @TrainingModelSource = trainingmodelsource
          @TrainingModelCreateTime = trainingmodelcreatetime
          @TrainingModelCreator = trainingmodelcreator
          @AlgorithmFramework = algorithmframework
          @ReasoningEnvironment = reasoningenvironment
          @ReasoningEnvironmentSource = reasoningenvironmentsource
          @TrainingModelIndex = trainingmodelindex
          @TrainingJobName = trainingjobname
          @TrainingModelCosPath = trainingmodelcospath
          @TrainingModelName = trainingmodelname
          @TrainingJobId = trainingjobid
          @ReasoningImageInfo = reasoningimageinfo
          @CreateTime = createtime
          @TrainingModelStatus = trainingmodelstatus
          @TrainingModelProgress = trainingmodelprogress
          @TrainingModelErrorMsg = trainingmodelerrormsg
          @TrainingModelFormat = trainingmodelformat
          @VersionType = versiontype
          @GPUType = gputype
          @AutoClean = autoclean
          @ModelCleanPeriod = modelcleanperiod
          @MaxReservedModels = maxreservedmodels
          @ModelHotUpdatePath = modelhotupdatepath
          @ReasoningEnvironmentId = reasoningenvironmentid
          @TrainingJobVersion = trainingjobversion
          @TrainingPreference = trainingpreference
          @AutoMLTaskId = automltaskid
          @IsQAT = isqat
        end

        def deserialize(params)
          @TrainingModelId = params['TrainingModelId']
          @TrainingModelVersionId = params['TrainingModelVersionId']
          @TrainingModelVersion = params['TrainingModelVersion']
          @TrainingModelSource = params['TrainingModelSource']
          @TrainingModelCreateTime = params['TrainingModelCreateTime']
          @TrainingModelCreator = params['TrainingModelCreator']
          @AlgorithmFramework = params['AlgorithmFramework']
          @ReasoningEnvironment = params['ReasoningEnvironment']
          @ReasoningEnvironmentSource = params['ReasoningEnvironmentSource']
          @TrainingModelIndex = params['TrainingModelIndex']
          @TrainingJobName = params['TrainingJobName']
          unless params['TrainingModelCosPath'].nil?
            @TrainingModelCosPath = CosPathInfo.new
            @TrainingModelCosPath.deserialize(params['TrainingModelCosPath'])
          end
          @TrainingModelName = params['TrainingModelName']
          @TrainingJobId = params['TrainingJobId']
          unless params['ReasoningImageInfo'].nil?
            @ReasoningImageInfo = ImageInfo.new
            @ReasoningImageInfo.deserialize(params['ReasoningImageInfo'])
          end
          @CreateTime = params['CreateTime']
          @TrainingModelStatus = params['TrainingModelStatus']
          @TrainingModelProgress = params['TrainingModelProgress']
          @TrainingModelErrorMsg = params['TrainingModelErrorMsg']
          @TrainingModelFormat = params['TrainingModelFormat']
          @VersionType = params['VersionType']
          @GPUType = params['GPUType']
          @AutoClean = params['AutoClean']
          @ModelCleanPeriod = params['ModelCleanPeriod']
          @MaxReservedModels = params['MaxReservedModels']
          unless params['ModelHotUpdatePath'].nil?
            @ModelHotUpdatePath = CosPathInfo.new
            @ModelHotUpdatePath.deserialize(params['ModelHotUpdatePath'])
          end
          @ReasoningEnvironmentId = params['ReasoningEnvironmentId']
          @TrainingJobVersion = params['TrainingJobVersion']
          @TrainingPreference = params['TrainingPreference']
          @AutoMLTaskId = params['AutoMLTaskId']
          @IsQAT = params['IsQAT']
        end
      end

      # 训练任务详情
      class TrainingTaskDetail < TencentCloud::Common::AbstractModel
        # @param Id: <p>训练任务ID</p>
        # @type Id: String
        # @param Name: <p>训练任务名称</p>
        # @type Name: String
        # @param Uin: <p>主账号uin</p>
        # @type Uin: String
        # @param SubUin: <p>子账号uin</p>
        # @type SubUin: String
        # @param SubUinName: <p>创建者名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubUinName: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param FrameworkName: <p>训练框架名称，eg：SPARK、PYSPARK、TENSORFLOW、PYTORCH</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkName: String
        # @param FrameworkVersion: <p>训练框架版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkVersion: String
        # @param FrameworkEnvironment: <p>框架运行环境</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkEnvironment: String
        # @param ChargeType: <p>计费模式</p>
        # @type ChargeType: String
        # @param ResourceGroupId: <p>预付费专用资源组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param ResourceConfigInfos: <p>资源配置</p>
        # @type ResourceConfigInfos: Array
        # @param Tags: <p>标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param TrainingMode: <p>训练模式，eg：PS_WORKER、DDP、MPI、HOROVOD</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainingMode: String
        # @param CodePackagePath: <p>代码包</p>
        # @type CodePackagePath: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param StartCmdInfo: <p>启动命令信息</p>
        # @type StartCmdInfo: :class:`Tencentcloud::Tione.v20211111.models.StartCmdInfo`
        # @param DataSource: <p>数据来源，eg：DATASET、COS</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataSource: String
        # @param DataConfigs: <p>数据配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataConfigs: Array
        # @param TuningParameters: <p>调优参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TuningParameters: String
        # @param Output: <p>训练输出</p>
        # @type Output: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param LogEnable: <p>是否上报日志</p>
        # @type LogEnable: Boolean
        # @param LogConfig: <p>日志配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogConfig: :class:`Tencentcloud::Tione.v20211111.models.LogConfig`
        # @param VpcId: <p>VPC ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: <p>子网ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param ImageInfo: <p>自定义镜像信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param RuntimeInSeconds: <p>运行时长</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RuntimeInSeconds: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param StartTime: <p>训练开始时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param ChargeStatus: <p>计费状态，eg：BILLING计费中，ARREARS_STOP欠费停止，NOT_BILLING不在计费中</p>
        # @type ChargeStatus: String
        # @param LatestInstanceId: <p>最近一次实例ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestInstanceId: String
        # @param TensorBoardId: <p>TensorBoard ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TensorBoardId: String
        # @param Remark: <p>备注</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param FailureReason: <p>失败原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailureReason: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param EndTime: <p>训练结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param BillingInfo: <p>计费金额信息，eg：2.00元/小时 (按量计费)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BillingInfo: String
        # @param ResourceGroupName: <p>预付费专用资源组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupName: String
        # @param Message: <p>任务信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String
        # @param Status: <p>任务状态</p><p>枚举值：</p><ul><li>SUBMITTING： 提交中</li><li>PENDING： 排队中</li><li>STARTING： 启动中</li><li>RUNNING： 运行中</li><li>STOPPING： 停止中</li><li>STOPPED： 已停止</li><li>SUCCEED： 已完成</li><li>FAILED： 异常</li><li>SUBMIT_FAILED： 提交失败</li></ul>
        # @type Status: String
        # @param CallbackUrl: <p>回调地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CallbackUrl: String
        # @param CodeRepos: <p>任务关联的代码仓库配置</p>
        # @type CodeRepos: Array
        # @param ExposeNetworkConfig: <p>暴露网络配置</p>
        # @type ExposeNetworkConfig: :class:`Tencentcloud::Tione.v20211111.models.ExposeNetworkConfig`
        # @param OperatorInfo: <p>操作者信息</p>
        # @type OperatorInfo: :class:`Tencentcloud::Tione.v20211111.models.OperatorInfo`

        attr_accessor :Id, :Name, :Uin, :SubUin, :SubUinName, :Region, :FrameworkName, :FrameworkVersion, :FrameworkEnvironment, :ChargeType, :ResourceGroupId, :ResourceConfigInfos, :Tags, :TrainingMode, :CodePackagePath, :StartCmdInfo, :DataSource, :DataConfigs, :TuningParameters, :Output, :LogEnable, :LogConfig, :VpcId, :SubnetId, :ImageInfo, :RuntimeInSeconds, :CreateTime, :StartTime, :ChargeStatus, :LatestInstanceId, :TensorBoardId, :Remark, :FailureReason, :UpdateTime, :EndTime, :BillingInfo, :ResourceGroupName, :Message, :Status, :CallbackUrl, :CodeRepos, :ExposeNetworkConfig, :OperatorInfo

        def initialize(id=nil, name=nil, uin=nil, subuin=nil, subuinname=nil, region=nil, frameworkname=nil, frameworkversion=nil, frameworkenvironment=nil, chargetype=nil, resourcegroupid=nil, resourceconfiginfos=nil, tags=nil, trainingmode=nil, codepackagepath=nil, startcmdinfo=nil, datasource=nil, dataconfigs=nil, tuningparameters=nil, output=nil, logenable=nil, logconfig=nil, vpcid=nil, subnetid=nil, imageinfo=nil, runtimeinseconds=nil, createtime=nil, starttime=nil, chargestatus=nil, latestinstanceid=nil, tensorboardid=nil, remark=nil, failurereason=nil, updatetime=nil, endtime=nil, billinginfo=nil, resourcegroupname=nil, message=nil, status=nil, callbackurl=nil, coderepos=nil, exposenetworkconfig=nil, operatorinfo=nil)
          @Id = id
          @Name = name
          @Uin = uin
          @SubUin = subuin
          @SubUinName = subuinname
          @Region = region
          @FrameworkName = frameworkname
          @FrameworkVersion = frameworkversion
          @FrameworkEnvironment = frameworkenvironment
          @ChargeType = chargetype
          @ResourceGroupId = resourcegroupid
          @ResourceConfigInfos = resourceconfiginfos
          @Tags = tags
          @TrainingMode = trainingmode
          @CodePackagePath = codepackagepath
          @StartCmdInfo = startcmdinfo
          @DataSource = datasource
          @DataConfigs = dataconfigs
          @TuningParameters = tuningparameters
          @Output = output
          @LogEnable = logenable
          @LogConfig = logconfig
          @VpcId = vpcid
          @SubnetId = subnetid
          @ImageInfo = imageinfo
          @RuntimeInSeconds = runtimeinseconds
          @CreateTime = createtime
          @StartTime = starttime
          @ChargeStatus = chargestatus
          @LatestInstanceId = latestinstanceid
          @TensorBoardId = tensorboardid
          @Remark = remark
          @FailureReason = failurereason
          @UpdateTime = updatetime
          @EndTime = endtime
          @BillingInfo = billinginfo
          @ResourceGroupName = resourcegroupname
          @Message = message
          @Status = status
          @CallbackUrl = callbackurl
          @CodeRepos = coderepos
          @ExposeNetworkConfig = exposenetworkconfig
          @OperatorInfo = operatorinfo
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @SubUinName = params['SubUinName']
          @Region = params['Region']
          @FrameworkName = params['FrameworkName']
          @FrameworkVersion = params['FrameworkVersion']
          @FrameworkEnvironment = params['FrameworkEnvironment']
          @ChargeType = params['ChargeType']
          @ResourceGroupId = params['ResourceGroupId']
          unless params['ResourceConfigInfos'].nil?
            @ResourceConfigInfos = []
            params['ResourceConfigInfos'].each do |i|
              resourceconfiginfo_tmp = ResourceConfigInfo.new
              resourceconfiginfo_tmp.deserialize(i)
              @ResourceConfigInfos << resourceconfiginfo_tmp
            end
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @TrainingMode = params['TrainingMode']
          unless params['CodePackagePath'].nil?
            @CodePackagePath = CosPathInfo.new
            @CodePackagePath.deserialize(params['CodePackagePath'])
          end
          unless params['StartCmdInfo'].nil?
            @StartCmdInfo = StartCmdInfo.new
            @StartCmdInfo.deserialize(params['StartCmdInfo'])
          end
          @DataSource = params['DataSource']
          unless params['DataConfigs'].nil?
            @DataConfigs = []
            params['DataConfigs'].each do |i|
              dataconfig_tmp = DataConfig.new
              dataconfig_tmp.deserialize(i)
              @DataConfigs << dataconfig_tmp
            end
          end
          @TuningParameters = params['TuningParameters']
          unless params['Output'].nil?
            @Output = CosPathInfo.new
            @Output.deserialize(params['Output'])
          end
          @LogEnable = params['LogEnable']
          unless params['LogConfig'].nil?
            @LogConfig = LogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          @RuntimeInSeconds = params['RuntimeInSeconds']
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @ChargeStatus = params['ChargeStatus']
          @LatestInstanceId = params['LatestInstanceId']
          @TensorBoardId = params['TensorBoardId']
          @Remark = params['Remark']
          @FailureReason = params['FailureReason']
          @UpdateTime = params['UpdateTime']
          @EndTime = params['EndTime']
          @BillingInfo = params['BillingInfo']
          @ResourceGroupName = params['ResourceGroupName']
          @Message = params['Message']
          @Status = params['Status']
          @CallbackUrl = params['CallbackUrl']
          unless params['CodeRepos'].nil?
            @CodeRepos = []
            params['CodeRepos'].each do |i|
              coderepoconfig_tmp = CodeRepoConfig.new
              coderepoconfig_tmp.deserialize(i)
              @CodeRepos << coderepoconfig_tmp
            end
          end
          unless params['ExposeNetworkConfig'].nil?
            @ExposeNetworkConfig = ExposeNetworkConfig.new
            @ExposeNetworkConfig.deserialize(params['ExposeNetworkConfig'])
          end
          unless params['OperatorInfo'].nil?
            @OperatorInfo = OperatorInfo.new
            @OperatorInfo.deserialize(params['OperatorInfo'])
          end
        end
      end

      # 出参类型
      class TrainingTaskSetItem < TencentCloud::Common::AbstractModel
        # @param Id: <p>训练任务ID</p>
        # @type Id: String
        # @param Name: <p>训练任务名称</p>
        # @type Name: String
        # @param FrameworkName: <p>框架名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkName: String
        # @param FrameworkVersion: <p>训练框架版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkVersion: String
        # @param FrameworkEnvironment: <p>框架运行环境</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrameworkEnvironment: String
        # @param ChargeType: <p>计费模式</p>
        # @type ChargeType: String
        # @param ChargeStatus: <p>计费状态，eg：BILLING计费中，ARREARS_STOP欠费停止，NOT_BILLING不在计费中</p>
        # @type ChargeStatus: String
        # @param ResourceGroupId: <p>预付费专用资源组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param ResourceConfigInfos: <p>资源配置</p>
        # @type ResourceConfigInfos: Array
        # @param TrainingMode: <p>训练模式eg：PS_WORKER、DDP、MPI、HOROVOD</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrainingMode: String
        # @param Status: <p>任务状态</p><p>枚举值：</p><ul><li>SUBMITTING： 提交中</li><li>PENDING： 排队中</li><li>STARTING： 启动中</li><li>RUNNING： 运行中</li><li>STOPPING： 停止中</li><li>STOPPED： 已停止</li><li>FAILED： 异常</li><li>SUCCEED： 已完成</li><li>SUBMIT_FAILED： 提交失败</li></ul>
        # @type Status: String
        # @param RuntimeInSeconds: <p>运行时长</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RuntimeInSeconds: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param StartTime: <p>训练开始时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>训练结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param Output: <p>训练输出</p>
        # @type Output: :class:`Tencentcloud::Tione.v20211111.models.CosPathInfo`
        # @param FailureReason: <p>失败原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailureReason: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param BillingInfo: <p>计费金额信息，eg：2.00元/小时 (按量计费)</p>
        # @type BillingInfo: String
        # @param ResourceGroupName: <p>预付费专用资源组名称</p>
        # @type ResourceGroupName: String
        # @param ImageInfo: <p>自定义镜像信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImageInfo: :class:`Tencentcloud::Tione.v20211111.models.ImageInfo`
        # @param Message: <p>任务信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String
        # @param Tags: <p>标签配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param CallbackUrl: <p>回调地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CallbackUrl: String
        # @param SubUin: <p>任务subUin信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubUin: String
        # @param SubUinName: <p>任务创建者名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubUinName: String
        # @param AppId: <p>任务AppId</p>
        # @type AppId: String
        # @param Envs: <p>环境变量</p>
        # @type Envs: Array
        # @param LatestOperatorInfo: <p>操作者信息</p>
        # @type LatestOperatorInfo: :class:`Tencentcloud::Tione.v20211111.models.OperatorInfo`

        attr_accessor :Id, :Name, :FrameworkName, :FrameworkVersion, :FrameworkEnvironment, :ChargeType, :ChargeStatus, :ResourceGroupId, :ResourceConfigInfos, :TrainingMode, :Status, :RuntimeInSeconds, :CreateTime, :StartTime, :EndTime, :Output, :FailureReason, :UpdateTime, :BillingInfo, :ResourceGroupName, :ImageInfo, :Message, :Tags, :CallbackUrl, :SubUin, :SubUinName, :AppId, :Envs, :LatestOperatorInfo

        def initialize(id=nil, name=nil, frameworkname=nil, frameworkversion=nil, frameworkenvironment=nil, chargetype=nil, chargestatus=nil, resourcegroupid=nil, resourceconfiginfos=nil, trainingmode=nil, status=nil, runtimeinseconds=nil, createtime=nil, starttime=nil, endtime=nil, output=nil, failurereason=nil, updatetime=nil, billinginfo=nil, resourcegroupname=nil, imageinfo=nil, message=nil, tags=nil, callbackurl=nil, subuin=nil, subuinname=nil, appid=nil, envs=nil, latestoperatorinfo=nil)
          @Id = id
          @Name = name
          @FrameworkName = frameworkname
          @FrameworkVersion = frameworkversion
          @FrameworkEnvironment = frameworkenvironment
          @ChargeType = chargetype
          @ChargeStatus = chargestatus
          @ResourceGroupId = resourcegroupid
          @ResourceConfigInfos = resourceconfiginfos
          @TrainingMode = trainingmode
          @Status = status
          @RuntimeInSeconds = runtimeinseconds
          @CreateTime = createtime
          @StartTime = starttime
          @EndTime = endtime
          @Output = output
          @FailureReason = failurereason
          @UpdateTime = updatetime
          @BillingInfo = billinginfo
          @ResourceGroupName = resourcegroupname
          @ImageInfo = imageinfo
          @Message = message
          @Tags = tags
          @CallbackUrl = callbackurl
          @SubUin = subuin
          @SubUinName = subuinname
          @AppId = appid
          @Envs = envs
          @LatestOperatorInfo = latestoperatorinfo
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @FrameworkName = params['FrameworkName']
          @FrameworkVersion = params['FrameworkVersion']
          @FrameworkEnvironment = params['FrameworkEnvironment']
          @ChargeType = params['ChargeType']
          @ChargeStatus = params['ChargeStatus']
          @ResourceGroupId = params['ResourceGroupId']
          unless params['ResourceConfigInfos'].nil?
            @ResourceConfigInfos = []
            params['ResourceConfigInfos'].each do |i|
              resourceconfiginfo_tmp = ResourceConfigInfo.new
              resourceconfiginfo_tmp.deserialize(i)
              @ResourceConfigInfos << resourceconfiginfo_tmp
            end
          end
          @TrainingMode = params['TrainingMode']
          @Status = params['Status']
          @RuntimeInSeconds = params['RuntimeInSeconds']
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['Output'].nil?
            @Output = CosPathInfo.new
            @Output.deserialize(params['Output'])
          end
          @FailureReason = params['FailureReason']
          @UpdateTime = params['UpdateTime']
          @BillingInfo = params['BillingInfo']
          @ResourceGroupName = params['ResourceGroupName']
          unless params['ImageInfo'].nil?
            @ImageInfo = ImageInfo.new
            @ImageInfo.deserialize(params['ImageInfo'])
          end
          @Message = params['Message']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @CallbackUrl = params['CallbackUrl']
          @SubUin = params['SubUin']
          @SubUinName = params['SubUinName']
          @AppId = params['AppId']
          unless params['Envs'].nil?
            @Envs = []
            params['Envs'].each do |i|
              envvar_tmp = EnvVar.new
              envvar_tmp.deserialize(i)
              @Envs << envvar_tmp
            end
          end
          unless params['LatestOperatorInfo'].nil?
            @LatestOperatorInfo = OperatorInfo.new
            @LatestOperatorInfo.deserialize(params['LatestOperatorInfo'])
          end
        end
      end

      # UpdateDataSource请求参数结构体
      class UpdateDataSourceRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param Id: <p>数据源ID</p>
        # @type Id: String
        # @param Name: <p>数据源名称</p>
        # @type Name: String
        # @param Permission: <p>数据源权限，取值有RW RO</p>
        # @type Permission: String
        # @param MountConfigure: <p>数据源挂载配置</p>
        # @type MountConfigure: :class:`Tencentcloud::Tione.v20211111.models.MountConfigureInfo`
        # @param ContainerPath: <p>挂载数据源时默认填充的容器内路径</p>
        # @type ContainerPath: String

        attr_accessor :TiProjectId, :Id, :Name, :Permission, :MountConfigure, :ContainerPath

        def initialize(tiprojectid=nil, id=nil, name=nil, permission=nil, mountconfigure=nil, containerpath=nil)
          @TiProjectId = tiprojectid
          @Id = id
          @Name = name
          @Permission = permission
          @MountConfigure = mountconfigure
          @ContainerPath = containerpath
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Id = params['Id']
          @Name = params['Name']
          @Permission = params['Permission']
          unless params['MountConfigure'].nil?
            @MountConfigure = MountConfigureInfo.new
            @MountConfigure.deserialize(params['MountConfigure'])
          end
          @ContainerPath = params['ContainerPath']
        end
      end

      # UpdateDataSource返回参数结构体
      class UpdateDataSourceResponse < TencentCloud::Common::AbstractModel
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

      # UpdateMountLimit请求参数结构体
      class UpdateMountLimitRequest < TencentCloud::Common::AbstractModel
        # @param Type: 数据源类型英文名
        # @type Type: String
        # @param StorageId: 存储实例ID
        # @type StorageId: String
        # @param LimitMount: 限制开关是否开启，只有开启时才有限制，默认关闭
        # @type LimitMount: Boolean
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String

        attr_accessor :Type, :StorageId, :LimitMount, :TiProjectId

        def initialize(type=nil, storageid=nil, limitmount=nil, tiprojectid=nil)
          @Type = type
          @StorageId = storageid
          @LimitMount = limitmount
          @TiProjectId = tiprojectid
        end

        def deserialize(params)
          @Type = params['Type']
          @StorageId = params['StorageId']
          @LimitMount = params['LimitMount']
          @TiProjectId = params['TiProjectId']
        end
      end

      # UpdateMountLimit返回参数结构体
      class UpdateMountLimitResponse < TencentCloud::Common::AbstractModel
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

      # UpdateSubAccountLinuxUserInfo请求参数结构体
      class UpdateSubAccountLinuxUserInfoRequest < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>TI工作空间ID</p><p>使用非默认空间必须填写工作空间ID，使用默认空间无需填写工作空间ID。</p>
        # @type TiProjectId: String
        # @param SubAccountList: 子账号信息列表
        # @type SubAccountList: Array

        attr_accessor :TiProjectId, :SubAccountList

        def initialize(tiprojectid=nil, subaccountlist=nil)
          @TiProjectId = tiprojectid
          @SubAccountList = subaccountlist
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          unless params['SubAccountList'].nil?
            @SubAccountList = []
            params['SubAccountList'].each do |i|
              subaccountinfo_tmp = SubAccountInfo.new
              subaccountinfo_tmp.deserialize(i)
              @SubAccountList << subaccountinfo_tmp
            end
          end
        end
      end

      # UpdateSubAccountLinuxUserInfo返回参数结构体
      class UpdateSubAccountLinuxUserInfoResponse < TencentCloud::Common::AbstractModel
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

      # 大模型生成Token统计
      class Usage < TencentCloud::Common::AbstractModel
        # @param CompletionTokens: 生成的token数目
        # @type CompletionTokens: Integer
        # @param PromptTokens: 输入的token数目
        # @type PromptTokens: Integer
        # @param TotalTokens: 总共token数目
        # @type TotalTokens: Integer

        attr_accessor :CompletionTokens, :PromptTokens, :TotalTokens

        def initialize(completiontokens=nil, prompttokens=nil, totaltokens=nil)
          @CompletionTokens = completiontokens
          @PromptTokens = prompttokens
          @TotalTokens = totaltokens
        end

        def deserialize(params)
          @CompletionTokens = params['CompletionTokens']
          @PromptTokens = params['PromptTokens']
          @TotalTokens = params['TotalTokens']
        end
      end

      # 用户简要信息
      class UserBriefInfo < TencentCloud::Common::AbstractModel
        # @param SubUin: <p>子用户uin</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubUin: String
        # @param SubUinName: <p>子用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubUinName: String

        attr_accessor :SubUin, :SubUinName

        def initialize(subuin=nil, subuinname=nil)
          @SubUin = subuin
          @SubUinName = subuinname
        end

        def deserialize(params)
          @SubUin = params['SubUin']
          @SubUinName = params['SubUinName']
        end
      end

      # 用户+角色信息
      class UserRoleInfo < TencentCloud::Common::AbstractModel
        # @param SubUin: <p>子账号</p>
        # @type SubUin: String
        # @param NickName: <p>名称</p>
        # @type NickName: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param Roles: <p>角色列表</p>
        # @type Roles: Array

        attr_accessor :SubUin, :NickName, :CreateTime, :Roles

        def initialize(subuin=nil, nickname=nil, createtime=nil, roles=nil)
          @SubUin = subuin
          @NickName = nickname
          @CreateTime = createtime
          @Roles = roles
        end

        def deserialize(params)
          @SubUin = params['SubUin']
          @NickName = params['NickName']
          @CreateTime = params['CreateTime']
          unless params['Roles'].nil?
            @Roles = []
            params['Roles'].each do |i|
              roleinfo_tmp = RoleInfo.new
              roleinfo_tmp.deserialize(i)
              @Roles << roleinfo_tmp
            end
          end
        end
      end

      # 外部挂载信息
      class VolumeMount < TencentCloud::Common::AbstractModel
        # @param CFSConfig: <p>cfs的配置信息</p>
        # @type CFSConfig: :class:`Tencentcloud::Tione.v20211111.models.CFSConfig`
        # @param VolumeSourceType: <p>挂载源类型，CFS、COS、PUBLIC_DATA_SOURCE，默认为CFS</p>
        # @type VolumeSourceType: String
        # @param MountPath: <p>自定义容器内挂载路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MountPath: String
        # @param PublicDataSource: <p>挂载数据源时的配置信息</p>
        # @type PublicDataSource: :class:`Tencentcloud::Tione.v20211111.models.PublicDataSourceFS`

        attr_accessor :CFSConfig, :VolumeSourceType, :MountPath, :PublicDataSource

        def initialize(cfsconfig=nil, volumesourcetype=nil, mountpath=nil, publicdatasource=nil)
          @CFSConfig = cfsconfig
          @VolumeSourceType = volumesourcetype
          @MountPath = mountpath
          @PublicDataSource = publicdatasource
        end

        def deserialize(params)
          unless params['CFSConfig'].nil?
            @CFSConfig = CFSConfig.new
            @CFSConfig.deserialize(params['CFSConfig'])
          end
          @VolumeSourceType = params['VolumeSourceType']
          @MountPath = params['MountPath']
          unless params['PublicDataSource'].nil?
            @PublicDataSource = PublicDataSourceFS.new
            @PublicDataSource.deserialize(params['PublicDataSource'])
          end
        end
      end

      # 服务的权重
      class WeightEntry < TencentCloud::Common::AbstractModel
        # @param ServiceId: 服务id
        # @type ServiceId: String
        # @param Weight: 流量权重值，ServiceGroup 下，不同服务版本根据权重比例分配流量
        # @type Weight: Integer

        attr_accessor :ServiceId, :Weight

        def initialize(serviceid=nil, weight=nil)
          @ServiceId = serviceid
          @Weight = weight
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
          @Weight = params['Weight']
        end
      end

      # 工作负载的状态
      class WorkloadStatus < TencentCloud::Common::AbstractModel
        # @param Replicas: 当前实例数
        # @type Replicas: Integer
        # @param UpdatedReplicas: 更新的实例数
        # @type UpdatedReplicas: Integer
        # @param ReadyReplicas: 就绪的实例数
        # @type ReadyReplicas: Integer
        # @param AvailableReplicas: 可用的实例数
        # @type AvailableReplicas: Integer
        # @param UnavailableReplicas: 不可用的实例数
        # @type UnavailableReplicas: Integer
        # @param Status: Normal	正常运行中
        # Abnormal	服务异常，例如容器启动失败等
        # Waiting	服务等待中，例如容器下载镜像过程等
        # Stopped   已停止
        # Pending 启动中
        # Stopping 停止中
        # @type Status: String
        # @param StatefulSetCondition: 工作负载的状况信息
        # @type StatefulSetCondition: Array
        # @param Conditions: 工作负载历史的状况信息
        # @type Conditions: Array
        # @param Reason: 状态异常时，展示原因
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Reason: String

        attr_accessor :Replicas, :UpdatedReplicas, :ReadyReplicas, :AvailableReplicas, :UnavailableReplicas, :Status, :StatefulSetCondition, :Conditions, :Reason
        extend Gem::Deprecate
        deprecate :StatefulSetCondition, :none, 2026, 12
        deprecate :StatefulSetCondition=, :none, 2026, 12

        def initialize(replicas=nil, updatedreplicas=nil, readyreplicas=nil, availablereplicas=nil, unavailablereplicas=nil, status=nil, statefulsetcondition=nil, conditions=nil, reason=nil)
          @Replicas = replicas
          @UpdatedReplicas = updatedreplicas
          @ReadyReplicas = readyreplicas
          @AvailableReplicas = availablereplicas
          @UnavailableReplicas = unavailablereplicas
          @Status = status
          @StatefulSetCondition = statefulsetcondition
          @Conditions = conditions
          @Reason = reason
        end

        def deserialize(params)
          @Replicas = params['Replicas']
          @UpdatedReplicas = params['UpdatedReplicas']
          @ReadyReplicas = params['ReadyReplicas']
          @AvailableReplicas = params['AvailableReplicas']
          @UnavailableReplicas = params['UnavailableReplicas']
          @Status = params['Status']
          unless params['StatefulSetCondition'].nil?
            @StatefulSetCondition = []
            params['StatefulSetCondition'].each do |i|
              statefulsetcondition_tmp = StatefulSetCondition.new
              statefulsetcondition_tmp.deserialize(i)
              @StatefulSetCondition << statefulsetcondition_tmp
            end
          end
          unless params['Conditions'].nil?
            @Conditions = []
            params['Conditions'].each do |i|
              statefulsetcondition_tmp = StatefulSetCondition.new
              statefulsetcondition_tmp.deserialize(i)
              @Conditions << statefulsetcondition_tmp
            end
          end
          @Reason = params['Reason']
        end
      end

      # 工作空间
      class Workspace < TencentCloud::Common::AbstractModel
        # @param TiProjectId: <p>项目ID</p>
        # @type TiProjectId: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param ResourceGroups: <p>绑定的资源组信息</p>
        # @type ResourceGroups: Array
        # @param ActionType: <p>当前用户对此空间拥有的权限</p>
        # @type ActionType: Array
        # @param Status: <p>工作空间状态</p>
        # @type Status: String

        attr_accessor :TiProjectId, :Name, :Description, :CreateTime, :ResourceGroups, :ActionType, :Status
        extend Gem::Deprecate
        deprecate :ResourceGroups, :none, 2026, 12
        deprecate :ResourceGroups=, :none, 2026, 12

        def initialize(tiprojectid=nil, name=nil, description=nil, createtime=nil, resourcegroups=nil, actiontype=nil, status=nil)
          @TiProjectId = tiprojectid
          @Name = name
          @Description = description
          @CreateTime = createtime
          @ResourceGroups = resourcegroups
          @ActionType = actiontype
          @Status = status
        end

        def deserialize(params)
          @TiProjectId = params['TiProjectId']
          @Name = params['Name']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          unless params['ResourceGroups'].nil?
            @ResourceGroups = []
            params['ResourceGroups'].each do |i|
              resourcegroupinworkspace_tmp = ResourceGroupInWorkspace.new
              resourcegroupinworkspace_tmp.deserialize(i)
              @ResourceGroups << resourcegroupinworkspace_tmp
            end
          end
          @ActionType = params['ActionType']
          @Status = params['Status']
        end
      end

      # 工作空间任务信息
      class WorkspaceTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String
        # @param TaskName: <p>任务名称</p>
        # @type TaskName: String
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param ResourceTaskType: <p>任务类型</p>
        # @type ResourceTaskType: String
        # @param ResourceGroupId: <p>任务所属资源组</p>
        # @type ResourceGroupId: String

        attr_accessor :TaskId, :TaskName, :Region, :ResourceTaskType, :ResourceGroupId

        def initialize(taskid=nil, taskname=nil, region=nil, resourcetasktype=nil, resourcegroupid=nil)
          @TaskId = taskid
          @TaskName = taskname
          @Region = region
          @ResourceTaskType = resourcetasktype
          @ResourceGroupId = resourcegroupid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @Region = params['Region']
          @ResourceTaskType = params['ResourceTaskType']
          @ResourceGroupId = params['ResourceGroupId']
        end
      end

    end
  end
end

