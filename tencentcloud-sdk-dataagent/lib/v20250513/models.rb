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
  module Dataagent
    module V20250513
      # AddChunk请求参数结构体
      class AddChunkRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param FileId: 文件ID
        # @type FileId: String
        # @param BeforeChunkId: 新增chunk的后面一个ChunkID。如果是空就是插到队尾。插入位置的下一个 chunkId。如果插到最前面，传入原切片的第一个。
        # @type BeforeChunkId: String
        # @param InsertPos: 显式指定的位置,实际的位置。从 0 开始计算。0 代表插到最前面，chunk total 代表插到最后面。
        # @type InsertPos: Integer
        # @param Content: chunk内容
        # @type Content: String
        # @param AfterChunkId: 新 Chunk 插入到目标 Chunk ​之后的位置。插入位置的上一个 chunkId
        # @type AfterChunkId: String
        # @param KnowledgeBaseId: 知识库id
        # @type KnowledgeBaseId: String

        attr_accessor :InstanceId, :FileId, :BeforeChunkId, :InsertPos, :Content, :AfterChunkId, :KnowledgeBaseId

        def initialize(instanceid=nil, fileid=nil, beforechunkid=nil, insertpos=nil, content=nil, afterchunkid=nil, knowledgebaseid=nil)
          @InstanceId = instanceid
          @FileId = fileid
          @BeforeChunkId = beforechunkid
          @InsertPos = insertpos
          @Content = content
          @AfterChunkId = afterchunkid
          @KnowledgeBaseId = knowledgebaseid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FileId = params['FileId']
          @BeforeChunkId = params['BeforeChunkId']
          @InsertPos = params['InsertPos']
          @Content = params['Content']
          @AfterChunkId = params['AfterChunkId']
          @KnowledgeBaseId = params['KnowledgeBaseId']
        end
      end

      # AddChunk返回参数结构体
      class AddChunkResponse < TencentCloud::Common::AbstractModel
        # @param ChunkId: 新增的ChunkId
        # @type ChunkId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChunkId, :RequestId

        def initialize(chunkid=nil, requestid=nil)
          @ChunkId = chunkid
          @RequestId = requestid
        end

        def deserialize(params)
          @ChunkId = params['ChunkId']
          @RequestId = params['RequestId']
        end
      end

      # 追加文件
      class AppendDocument < TencentCloud::Common::AbstractModel
        # @param FileName: <p>文件名称</p>
        # @type FileName: String
        # @param FileId: <p>文件id</p>
        # @type FileId: String
        # @param FileUrl: <p>文件url</p>
        # @type FileUrl: String
        # @param FileSize: <p>文件大小</p>
        # @type FileSize: Float

        attr_accessor :FileName, :FileId, :FileUrl, :FileSize

        def initialize(filename=nil, fileid=nil, fileurl=nil, filesize=nil)
          @FileName = filename
          @FileId = fileid
          @FileUrl = fileurl
          @FileSize = filesize
        end

        def deserialize(params)
          @FileName = params['FileName']
          @FileId = params['FileId']
          @FileUrl = params['FileUrl']
          @FileSize = params['FileSize']
        end
      end

      # AppendKnowledgeTask请求参数结构体
      class AppendKnowledgeTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param KnowledgeBaseId: <p>知识库id</p>
        # @type KnowledgeBaseId: String
        # @param FileId: <p>文件id</p>
        # @type FileId: String
        # @param Documents: <p>追加的文档列表</p>
        # @type Documents: Array

        attr_accessor :InstanceId, :KnowledgeBaseId, :FileId, :Documents

        def initialize(instanceid=nil, knowledgebaseid=nil, fileid=nil, documents=nil)
          @InstanceId = instanceid
          @KnowledgeBaseId = knowledgebaseid
          @FileId = fileid
          @Documents = documents
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @KnowledgeBaseId = params['KnowledgeBaseId']
          @FileId = params['FileId']
          unless params['Documents'].nil?
            @Documents = []
            params['Documents'].each do |i|
              appenddocument_tmp = AppendDocument.new
              appenddocument_tmp.deserialize(i)
              @Documents << appenddocument_tmp
            end
          end
        end
      end

      # AppendKnowledgeTask返回参数结构体
      class AppendKnowledgeTaskResponse < TencentCloud::Common::AbstractModel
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

      # ChatAI请求参数结构体
      class ChatAIRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话ID</p>
        # @type SessionId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Question: <p>问题内容</p>
        # @type Question: String
        # @param Context: <p>上下文</p>
        # @type Context: String
        # @param Model: <p>模型</p>
        # @type Model: String
        # @param DeepThinking: <p>是否深度思考</p>
        # @type DeepThinking: Boolean
        # @param DataSourceIds: <p>数据源id</p>
        # @type DataSourceIds: Array
        # @param AgentType: <p>agent类型</p>
        # @type AgentType: String
        # @param OldRecordId: <p>需要重新生成答案的记录ID</p>
        # @type OldRecordId: String
        # @param KnowledgeBaseIds: <p>知识库id列表</p>
        # @type KnowledgeBaseIds: Array
        # @param ArchVersion: <p>版本信息</p>
        # @type ArchVersion: String
        # @param ClientRequestId: <p>新增。提交幂等键：前端生成并持久化，断线重试必须保持原值；不填时后台自动生成，但重试将无法命中幂等（可能重复提交）。冲突时后台返回 409</p>
        # @type ClientRequestId: String
        # @param Operation: <p>队列操作</p><p>枚举值：</p><ul><li>submit： 默认，发消息/运行中自动入队</li><li>run_now： 立即执行排队消息</li></ul>
        # @type Operation: String
        # @param QueueId: <p>目标排队消息 ID，run_now 必填</p>
        # @type QueueId: String
        # @param CommandId: <p>立即执行幂等键，重试保持不变，run_now 必填</p>
        # @type CommandId: String

        attr_accessor :SessionId, :InstanceId, :Question, :Context, :Model, :DeepThinking, :DataSourceIds, :AgentType, :OldRecordId, :KnowledgeBaseIds, :ArchVersion, :ClientRequestId, :Operation, :QueueId, :CommandId

        def initialize(sessionid=nil, instanceid=nil, question=nil, context=nil, model=nil, deepthinking=nil, datasourceids=nil, agenttype=nil, oldrecordid=nil, knowledgebaseids=nil, archversion=nil, clientrequestid=nil, operation=nil, queueid=nil, commandid=nil)
          @SessionId = sessionid
          @InstanceId = instanceid
          @Question = question
          @Context = context
          @Model = model
          @DeepThinking = deepthinking
          @DataSourceIds = datasourceids
          @AgentType = agenttype
          @OldRecordId = oldrecordid
          @KnowledgeBaseIds = knowledgebaseids
          @ArchVersion = archversion
          @ClientRequestId = clientrequestid
          @Operation = operation
          @QueueId = queueid
          @CommandId = commandid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @InstanceId = params['InstanceId']
          @Question = params['Question']
          @Context = params['Context']
          @Model = params['Model']
          @DeepThinking = params['DeepThinking']
          @DataSourceIds = params['DataSourceIds']
          @AgentType = params['AgentType']
          @OldRecordId = params['OldRecordId']
          @KnowledgeBaseIds = params['KnowledgeBaseIds']
          @ArchVersion = params['ArchVersion']
          @ClientRequestId = params['ClientRequestId']
          @Operation = params['Operation']
          @QueueId = params['QueueId']
          @CommandId = params['CommandId']
        end
      end

      # ChatAI返回参数结构体
      class ChatAIResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。本接口为流式响应接口，当请求成功时，RequestId 会被放在 HTTP 响应的 Header "X-TC-RequestId" 中。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 文件分片
      class Chunk < TencentCloud::Common::AbstractModel
        # @param Id: <p>切片ID</p>
        # @type Id: String
        # @param Content: <p>切片内容</p>
        # @type Content: String
        # @param Size: <p>切片的字数</p>
        # @type Size: Integer
        # @param Summary: <p>切片概要</p>
        # @type Summary: String
        # @param ChunkSource: <p>分段类型</p><p>枚举值：</p><ul><li>0： 自动分段</li><li>1： 新建分段</li></ul>
        # @type ChunkSource: Integer

        attr_accessor :Id, :Content, :Size, :Summary, :ChunkSource

        def initialize(id=nil, content=nil, size=nil, summary=nil, chunksource=nil)
          @Id = id
          @Content = content
          @Size = size
          @Summary = summary
          @ChunkSource = chunksource
        end

        def deserialize(params)
          @Id = params['Id']
          @Content = params['Content']
          @Size = params['Size']
          @Summary = params['Summary']
          @ChunkSource = params['ChunkSource']
        end
      end

      # 知识库文档表列信息
      class ColumnInfo < TencentCloud::Common::AbstractModel
        # @param Name: 列名称
        # @type Name: String
        # @param Type: 列类型：int, bigint, double, date, datetime, string，decimal
        # @type Type: String
        # @param Description: 列名称描述
        # @type Description: String
        # @param Index: 列索引
        # @type Index: Integer
        # @param OriginalName: 原始字段名称
        # @type OriginalName: String

        attr_accessor :Name, :Type, :Description, :Index, :OriginalName

        def initialize(name=nil, type=nil, description=nil, index=nil, originalname=nil)
          @Name = name
          @Type = type
          @Description = description
          @Index = index
          @OriginalName = originalname
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Description = params['Description']
          @Index = params['Index']
          @OriginalName = params['OriginalName']
        end
      end

      # cos 文件信息
      class CosFileInfo < TencentCloud::Common::AbstractModel
        # @param FileName: 文件名称，包含后缀
        # @type FileName: String
        # @param FileType: 文件类型，"PDF", "DOC", "DOCX", "XLS", "XLSX", "PPT", "PPTX", "MD", "TXT", "PNG", "JPG", "JPEG", "CSV"
        # @type FileType: String
        # @param UserCosUrl: 用户文件的cosurl
        # @type UserCosUrl: String

        attr_accessor :FileName, :FileType, :UserCosUrl

        def initialize(filename=nil, filetype=nil, usercosurl=nil)
          @FileName = filename
          @FileType = filetype
          @UserCosUrl = usercosurl
        end

        def deserialize(params)
          @FileName = params['FileName']
          @FileType = params['FileType']
          @UserCosUrl = params['UserCosUrl']
        end
      end

      # CreateDataAgentSession请求参数结构体
      class CreateDataAgentSessionRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # CreateDataAgentSession返回参数结构体
      class CreateDataAgentSessionResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话
        # @type SessionId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionId, :RequestId

        def initialize(sessionid=nil, requestid=nil)
          @SessionId = sessionid
          @RequestId = requestid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @RequestId = params['RequestId']
        end
      end

      # DeleteChunk请求参数结构体
      class DeleteChunkRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param FileId: 文件ID
        # @type FileId: String
        # @param ChunkIds: 切片ID
        # @type ChunkIds: Array
        # @param KnowledgeBaseId: 知识库id
        # @type KnowledgeBaseId: String

        attr_accessor :InstanceId, :FileId, :ChunkIds, :KnowledgeBaseId

        def initialize(instanceid=nil, fileid=nil, chunkids=nil, knowledgebaseid=nil)
          @InstanceId = instanceid
          @FileId = fileid
          @ChunkIds = chunkids
          @KnowledgeBaseId = knowledgebaseid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FileId = params['FileId']
          @ChunkIds = params['ChunkIds']
          @KnowledgeBaseId = params['KnowledgeBaseId']
        end
      end

      # DeleteChunk返回参数结构体
      class DeleteChunkResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDataAgentSession请求参数结构体
      class DeleteDataAgentSessionRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param SessionId: <p>会话ID</p>
        # @type SessionId: String
        # @param SessionIds: <p>批量删除 会话id 列表</p>
        # @type SessionIds: Array
        # @param SurfaceContext: <p>上下文</p>
        # @type SurfaceContext: :class:`Tencentcloud::Dataagent.v20250513.models.SurfaceContext`

        attr_accessor :InstanceId, :SessionId, :SessionIds, :SurfaceContext

        def initialize(instanceid=nil, sessionid=nil, sessionids=nil, surfacecontext=nil)
          @InstanceId = instanceid
          @SessionId = sessionid
          @SessionIds = sessionids
          @SurfaceContext = surfacecontext
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @SessionId = params['SessionId']
          @SessionIds = params['SessionIds']
          unless params['SurfaceContext'].nil?
            @SurfaceContext = SurfaceContext.new
            @SurfaceContext.deserialize(params['SurfaceContext'])
          end
        end
      end

      # DeleteDataAgentSession返回参数结构体
      class DeleteDataAgentSessionResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>删除的会话ID</p>
        # @type SessionId: String
        # @param SessionIds: <p>删除的会话ID列表</p>
        # @type SessionIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionId, :SessionIds, :RequestId

        def initialize(sessionid=nil, sessionids=nil, requestid=nil)
          @SessionId = sessionid
          @SessionIds = sessionids
          @RequestId = requestid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @SessionIds = params['SessionIds']
          @RequestId = params['RequestId']
        end
      end

      # ExecuteAgentApi请求参数结构体
      class ExecuteAgentApiRequest < TencentCloud::Common::AbstractModel
        # @param RequestPath: <p>参数路径</p>
        # @type RequestPath: String
        # @param RequestData: <p>参数值</p>
        # @type RequestData: String
        # @param RequestType: <p>post还是get</p><p>枚举值：</p><ul><li>post： post请求</li><li>get： get请求</li></ul>
        # @type RequestType: String

        attr_accessor :RequestPath, :RequestData, :RequestType

        def initialize(requestpath=nil, requestdata=nil, requesttype=nil)
          @RequestPath = requestpath
          @RequestData = requestdata
          @RequestType = requesttype
        end

        def deserialize(params)
          @RequestPath = params['RequestPath']
          @RequestData = params['RequestData']
          @RequestType = params['RequestType']
        end
      end

      # ExecuteAgentApi返回参数结构体
      class ExecuteAgentApiResponse < TencentCloud::Common::AbstractModel
        # @param RequestPath: <p>请求路径</p>
        # @type RequestPath: String
        # @param AgentData: <p>返回的具体指</p>
        # @type AgentData: String
        # @param ErrorMsg: <p>错误码信息</p>
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestPath, :AgentData, :ErrorMsg, :RequestId

        def initialize(requestpath=nil, agentdata=nil, errormsg=nil, requestid=nil)
          @RequestPath = requestpath
          @AgentData = agentdata
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestPath = params['RequestPath']
          @AgentData = params['AgentData']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # ExecuteAgentApiV1请求参数结构体
      class ExecuteAgentApiV1Request < TencentCloud::Common::AbstractModel
        # @param RequestPath: <p>参数路径</p>
        # @type RequestPath: String
        # @param RequestType: <p>post还是get</p><p>枚举值：</p><ul><li>post： post请求</li><li>get： get请求</li></ul>
        # @type RequestType: String

        attr_accessor :RequestPath, :RequestType

        def initialize(requestpath=nil, requesttype=nil)
          @RequestPath = requestpath
          @RequestType = requesttype
        end

        def deserialize(params)
          @RequestPath = params['RequestPath']
          @RequestType = params['RequestType']
        end
      end

      # ExecuteAgentApiV1返回参数结构体
      class ExecuteAgentApiV1Response < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。本接口为流式响应接口，当请求成功时，RequestId 会被放在 HTTP 响应的 Header "X-TC-RequestId" 中。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 知识库文件信息
      class FileInfo < TencentCloud::Common::AbstractModel
        # @param FileName: <p>文件名称</p>
        # @type FileName: String
        # @param FileSize: <p>文件大小，字节</p>
        # @type FileSize: Float
        # @param Type: <p>文件类型,0=文本,1=表格，默认0</p>
        # @type Type: Integer
        # @param FileId: <p>文件ID</p>
        # @type FileId: String
        # @param Status: <p>状态，0：数据处理中  1：可用 -1：错误</p>
        # @type Status: Integer
        # @param CreateUser: <p>操作者</p>
        # @type CreateUser: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param ChunkConfig: <p>分片策略</p>
        # @type ChunkConfig: :class:`Tencentcloud::Dataagent.v20250513.models.KnowledgeTaskConfig`
        # @param Source: <p>文件来源0=unknow,1=user_cos,2=local</p>
        # @type Source: Integer
        # @param FileUrl: <p>文件url</p>
        # @type FileUrl: String
        # @param IsShowCase: <p>是否官方示例，0=否，1=是</p>
        # @type IsShowCase: Integer
        # @param DocumentSummary: <p>文档摘要</p>
        # @type DocumentSummary: String
        # @param WebUrl: <p>网页地址</p>
        # @type WebUrl: String
        # @param Capabilities: <p>文件能力标识列表</p>
        # @type Capabilities: Array
        # @param EnableGraphBuild: <p>0:关闭 1:开启图谱构建（入库时构建图谱），默认0</p>
        # @type EnableGraphBuild: Integer
        # @param EnableTreeBuild: <p>0:关闭 1:开启树构建（入库时构建树），默认0</p>
        # @type EnableTreeBuild: Integer
        # @param GraphBuildStatus: <p>图谱构建状态：null=未启用图谱; 0=待入库; 1=入库中; 2=入库成功; -1=入库失败（仅 EnableGraphBuild=1 时有意义）</p>
        # @type GraphBuildStatus: Integer
        # @param TreeBuildStatus: <p>图谱构建状态：null=未启用图谱; 0=待入库; 1=入库中; 2=入库成功; -1=入库失败（仅 EnableGraphBuild=1 时有意义）</p>
        # @type TreeBuildStatus: Integer

        attr_accessor :FileName, :FileSize, :Type, :FileId, :Status, :CreateUser, :CreateTime, :UpdateTime, :ChunkConfig, :Source, :FileUrl, :IsShowCase, :DocumentSummary, :WebUrl, :Capabilities, :EnableGraphBuild, :EnableTreeBuild, :GraphBuildStatus, :TreeBuildStatus

        def initialize(filename=nil, filesize=nil, type=nil, fileid=nil, status=nil, createuser=nil, createtime=nil, updatetime=nil, chunkconfig=nil, source=nil, fileurl=nil, isshowcase=nil, documentsummary=nil, weburl=nil, capabilities=nil, enablegraphbuild=nil, enabletreebuild=nil, graphbuildstatus=nil, treebuildstatus=nil)
          @FileName = filename
          @FileSize = filesize
          @Type = type
          @FileId = fileid
          @Status = status
          @CreateUser = createuser
          @CreateTime = createtime
          @UpdateTime = updatetime
          @ChunkConfig = chunkconfig
          @Source = source
          @FileUrl = fileurl
          @IsShowCase = isshowcase
          @DocumentSummary = documentsummary
          @WebUrl = weburl
          @Capabilities = capabilities
          @EnableGraphBuild = enablegraphbuild
          @EnableTreeBuild = enabletreebuild
          @GraphBuildStatus = graphbuildstatus
          @TreeBuildStatus = treebuildstatus
        end

        def deserialize(params)
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @Type = params['Type']
          @FileId = params['FileId']
          @Status = params['Status']
          @CreateUser = params['CreateUser']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['ChunkConfig'].nil?
            @ChunkConfig = KnowledgeTaskConfig.new
            @ChunkConfig.deserialize(params['ChunkConfig'])
          end
          @Source = params['Source']
          @FileUrl = params['FileUrl']
          @IsShowCase = params['IsShowCase']
          @DocumentSummary = params['DocumentSummary']
          @WebUrl = params['WebUrl']
          @Capabilities = params['Capabilities']
          @EnableGraphBuild = params['EnableGraphBuild']
          @EnableTreeBuild = params['EnableTreeBuild']
          @GraphBuildStatus = params['GraphBuildStatus']
          @TreeBuildStatus = params['TreeBuildStatus']
        end
      end

      # 文件任务状态
      class FileTaskStatus < TencentCloud::Common::AbstractModel
        # @param FileId: <p>文件id</p>
        # @type FileId: String
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>0： 处理中</li><li>1： 可用</li><li>-1： 错误</li></ul>
        # @type Status: Integer
        # @param IsTerminated: <p>是否已拉取过状态</p><p>枚举值：</p><ul><li>0： 未被拉取过状态</li><li>1： 已被拉取过状态</li></ul>
        # @type IsTerminated: Integer
        # @param ErrorMsg: <p>错误信息，状态-1时不为空</p>
        # @type ErrorMsg: String

        attr_accessor :FileId, :Status, :IsTerminated, :ErrorMsg

        def initialize(fileid=nil, status=nil, isterminated=nil, errormsg=nil)
          @FileId = fileid
          @Status = status
          @IsTerminated = isterminated
          @ErrorMsg = errormsg
        end

        def deserialize(params)
          @FileId = params['FileId']
          @Status = params['Status']
          @IsTerminated = params['IsTerminated']
          @ErrorMsg = params['ErrorMsg']
        end
      end

      # GetJobsByKnowledgeBaseId请求参数结构体
      class GetJobsByKnowledgeBaseIdRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param KnowledgeBaseId: 知识库id
        # @type KnowledgeBaseId: String

        attr_accessor :InstanceId, :KnowledgeBaseId

        def initialize(instanceid=nil, knowledgebaseid=nil)
          @InstanceId = instanceid
          @KnowledgeBaseId = knowledgebaseid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @KnowledgeBaseId = params['KnowledgeBaseId']
        end
      end

      # GetJobsByKnowledgeBaseId返回参数结构体
      class GetJobsByKnowledgeBaseIdResponse < TencentCloud::Common::AbstractModel
        # @param Jobs: 任务列表详情
        # @type Jobs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Jobs, :RequestId

        def initialize(jobs=nil, requestid=nil)
          @Jobs = jobs
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Jobs'].nil?
            @Jobs = []
            params['Jobs'].each do |i|
              uploadjob_tmp = UploadJob.new
              uploadjob_tmp.deserialize(i)
              @Jobs << uploadjob_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # GetKnowledgeBaseFileList请求参数结构体
      class GetKnowledgeBaseFileListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param Page: 默认 1 表示第一页，可以不填
        # @type Page: Integer
        # @param PageSize: 默认 10 一页展示 10 条，可以不填
        # @type PageSize: Integer
        # @param KnowledgeBaseId: 知识库id
        # @type KnowledgeBaseId: String

        attr_accessor :InstanceId, :Page, :PageSize, :KnowledgeBaseId

        def initialize(instanceid=nil, page=nil, pagesize=nil, knowledgebaseid=nil)
          @InstanceId = instanceid
          @Page = page
          @PageSize = pagesize
          @KnowledgeBaseId = knowledgebaseid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Page = params['Page']
          @PageSize = params['PageSize']
          @KnowledgeBaseId = params['KnowledgeBaseId']
        end
      end

      # GetKnowledgeBaseFileList返回参数结构体
      class GetKnowledgeBaseFileListResponse < TencentCloud::Common::AbstractModel
        # @param FileList: 文件信息列表
        # @type FileList: Array
        # @param Total: 文件信息总数
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FileList, :Total, :RequestId

        def initialize(filelist=nil, total=nil, requestid=nil)
          @FileList = filelist
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['FileList'].nil?
            @FileList = []
            params['FileList'].each do |i|
              fileinfo_tmp = FileInfo.new
              fileinfo_tmp.deserialize(i)
              @FileList << fileinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # GetKnowledgeBaseList请求参数结构体
      class GetKnowledgeBaseListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # GetKnowledgeBaseList返回参数结构体
      class GetKnowledgeBaseListResponse < TencentCloud::Common::AbstractModel
        # @param KnowledgeBaseList: 用户实例所有知识库列表
        # @type KnowledgeBaseList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KnowledgeBaseList, :RequestId

        def initialize(knowledgebaselist=nil, requestid=nil)
          @KnowledgeBaseList = knowledgebaselist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['KnowledgeBaseList'].nil?
            @KnowledgeBaseList = []
            params['KnowledgeBaseList'].each do |i|
              knowledgebase_tmp = KnowledgeBase.new
              knowledgebase_tmp.deserialize(i)
              @KnowledgeBaseList << knowledgebase_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # GetUploadJobDetails请求参数结构体
      class GetUploadJobDetailsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param JobId: 任务id
        # @type JobId: String

        attr_accessor :InstanceId, :JobId

        def initialize(instanceid=nil, jobid=nil)
          @InstanceId = instanceid
          @JobId = jobid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @JobId = params['JobId']
        end
      end

      # GetUploadJobDetails返回参数结构体
      class GetUploadJobDetailsResponse < TencentCloud::Common::AbstractModel
        # @param Job: 任务详情
        # @type Job: :class:`Tencentcloud::Dataagent.v20250513.models.UploadJob`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Job, :RequestId

        def initialize(job=nil, requestid=nil)
          @Job = job
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Job'].nil?
            @Job = UploadJob.new
            @Job.deserialize(params['Job'])
          end
          @RequestId = params['RequestId']
        end
      end

      # GetUserInstanceList请求参数结构体
      class GetUserInstanceListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # GetUserInstanceList返回参数结构体
      class GetUserInstanceListResponse < TencentCloud::Common::AbstractModel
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

      # 知识库信息
      class KnowledgeBase < TencentCloud::Common::AbstractModel
        # @param KnowledgeBaseId: <p>知识库id</p>
        # @type KnowledgeBaseId: String
        # @param KnowledgeBaseName: <p>知识库名称</p>
        # @type KnowledgeBaseName: String
        # @param KnowledgeBaseDesc: <p>知识库描述</p>
        # @type KnowledgeBaseDesc: String
        # @param Creator: <p>创建者subuin</p>
        # @type Creator: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param FileNum: <p>文件数量</p>
        # @type FileNum: Integer
        # @param DatasourceIds: <p>知识库关联的数据库列表，目前是只绑定一个数据源，数组预留拓展</p>
        # @type DatasourceIds: Array
        # @param Config: <p>知识库任务配置</p>
        # @type Config: :class:`Tencentcloud::Dataagent.v20250513.models.KnowledgeTaskConfig`

        attr_accessor :KnowledgeBaseId, :KnowledgeBaseName, :KnowledgeBaseDesc, :Creator, :CreateTime, :FileNum, :DatasourceIds, :Config

        def initialize(knowledgebaseid=nil, knowledgebasename=nil, knowledgebasedesc=nil, creator=nil, createtime=nil, filenum=nil, datasourceids=nil, config=nil)
          @KnowledgeBaseId = knowledgebaseid
          @KnowledgeBaseName = knowledgebasename
          @KnowledgeBaseDesc = knowledgebasedesc
          @Creator = creator
          @CreateTime = createtime
          @FileNum = filenum
          @DatasourceIds = datasourceids
          @Config = config
        end

        def deserialize(params)
          @KnowledgeBaseId = params['KnowledgeBaseId']
          @KnowledgeBaseName = params['KnowledgeBaseName']
          @KnowledgeBaseDesc = params['KnowledgeBaseDesc']
          @Creator = params['Creator']
          @CreateTime = params['CreateTime']
          @FileNum = params['FileNum']
          @DatasourceIds = params['DatasourceIds']
          unless params['Config'].nil?
            @Config = KnowledgeTaskConfig.new
            @Config.deserialize(params['Config'])
          end
        end
      end

      # 任务配置
      class KnowledgeTaskConfig < TencentCloud::Common::AbstractModel
        # @param ChunkType: <p>切片类型  0:自定义切片，1：智能切片</p>
        # @type ChunkType: Integer
        # @param MaxChunkSize: <p>/智能切片：最小值 1000，默认 4800 自定义切片：正整数即可,默认值 1000</p>
        # @type MaxChunkSize: Integer
        # @param Delimiters: <p>切片分隔符,自定义切片使用：默认值为：[&quot;\n\n&quot;, &quot;\n&quot;, &quot;。&quot;, &quot;！&quot;, &quot;？&quot;, &quot;，&quot;, &quot;&quot;]</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Delimiters: Array
        # @param ChunkOverlap: <p>自定义切片使用:默认0 可重叠字符长度</p>
        # @type ChunkOverlap: Integer
        # @param Columns: <p>表格类文档解析</p>
        # @type Columns: Array
        # @param Indexes: <p>带检索的索引列表</p>
        # @type Indexes: Array
        # @param GenDocSummary: <p>0：不生成文档摘要，1：生成文档概要。默认0，当取1时，GenParaSummary必须也为1</p>
        # @type GenDocSummary: Integer
        # @param GenParaSummary: <p>0：不生成段落摘要，1：生成段落概要。默认0</p>
        # @type GenParaSummary: Integer
        # @param EnableImageUnderstanding: <p>0：不开启图片理解，1：开启图片理解。默认1</p><p>取值范围：[1, 10000]</p><p>默认值：1</p>
        # @type EnableImageUnderstanding: Integer
        # @param EnableExtractDb: <p>是否开启表格结构化提取</p><p>枚举值：</p><ul><li>0： 不开启表格提取</li><li>1： 开启表格提取</li></ul><p>默认值：1</p>
        # @type EnableExtractDb: Integer
        # @param EnableGraphBuild: <p>0:关闭 1:开启图谱构建（入库时），默认0</p>
        # @type EnableGraphBuild: Integer
        # @param EnableTreeBuild: <p>0:关闭 1:开启树构建（入库时），默认0</p>
        # @type EnableTreeBuild: Integer

        attr_accessor :ChunkType, :MaxChunkSize, :Delimiters, :ChunkOverlap, :Columns, :Indexes, :GenDocSummary, :GenParaSummary, :EnableImageUnderstanding, :EnableExtractDb, :EnableGraphBuild, :EnableTreeBuild

        def initialize(chunktype=nil, maxchunksize=nil, delimiters=nil, chunkoverlap=nil, columns=nil, indexes=nil, gendocsummary=nil, genparasummary=nil, enableimageunderstanding=nil, enableextractdb=nil, enablegraphbuild=nil, enabletreebuild=nil)
          @ChunkType = chunktype
          @MaxChunkSize = maxchunksize
          @Delimiters = delimiters
          @ChunkOverlap = chunkoverlap
          @Columns = columns
          @Indexes = indexes
          @GenDocSummary = gendocsummary
          @GenParaSummary = genparasummary
          @EnableImageUnderstanding = enableimageunderstanding
          @EnableExtractDb = enableextractdb
          @EnableGraphBuild = enablegraphbuild
          @EnableTreeBuild = enabletreebuild
        end

        def deserialize(params)
          @ChunkType = params['ChunkType']
          @MaxChunkSize = params['MaxChunkSize']
          @Delimiters = params['Delimiters']
          @ChunkOverlap = params['ChunkOverlap']
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              columninfo_tmp = ColumnInfo.new
              columninfo_tmp.deserialize(i)
              @Columns << columninfo_tmp
            end
          end
          @Indexes = params['Indexes']
          @GenDocSummary = params['GenDocSummary']
          @GenParaSummary = params['GenParaSummary']
          @EnableImageUnderstanding = params['EnableImageUnderstanding']
          @EnableExtractDb = params['EnableExtractDb']
          @EnableGraphBuild = params['EnableGraphBuild']
          @EnableTreeBuild = params['EnableTreeBuild']
        end
      end

      # 模型详情
      class ModelList < TencentCloud::Common::AbstractModel
        # @param Model: <p>模型版本名称</p>
        # @type Model: String
        # @param Vendor: <p>模型厂商</p>
        # @type Vendor: String
        # @param DisplayName: <p>展示名称</p>
        # @type DisplayName: String
        # @param Description: <p>模型描述</p>
        # @type Description: String
        # @param ContextWindow: <p>上下文窗口大小，单位 token</p>
        # @type ContextWindow: Integer
        # @param IconUrl: <p>模型图标 URL</p>
        # @type IconUrl: String
        # @param CreditMultiplier: <p>计费倍率</p>
        # @type CreditMultiplier: Float
        # @param Thinking: <p>思考配置</p>
        # @type Thinking: :class:`Tencentcloud::Dataagent.v20250513.models.Thinking`

        attr_accessor :Model, :Vendor, :DisplayName, :Description, :ContextWindow, :IconUrl, :CreditMultiplier, :Thinking

        def initialize(model=nil, vendor=nil, displayname=nil, description=nil, contextwindow=nil, iconurl=nil, creditmultiplier=nil, thinking=nil)
          @Model = model
          @Vendor = vendor
          @DisplayName = displayname
          @Description = description
          @ContextWindow = contextwindow
          @IconUrl = iconurl
          @CreditMultiplier = creditmultiplier
          @Thinking = thinking
        end

        def deserialize(params)
          @Model = params['Model']
          @Vendor = params['Vendor']
          @DisplayName = params['DisplayName']
          @Description = params['Description']
          @ContextWindow = params['ContextWindow']
          @IconUrl = params['IconUrl']
          @CreditMultiplier = params['CreditMultiplier']
          unless params['Thinking'].nil?
            @Thinking = Thinking.new
            @Thinking.deserialize(params['Thinking'])
          end
        end
      end

      # 用户对象的权限
      class ModelUserAuthority < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param Module: 模块，分为知识库knowledge、数据源datasource、自定义场景scene
        # @type Module: String
        # @param CreatorUin: 对象创建者
        # @type CreatorUin: String
        # @param ObjectId: 对象id,分为知识库id、数据源id、场景id
        # @type ObjectId: String
        # @param UseScope: 作用范围：1仅自己使用，2指定用户，0全员
        # @type UseScope: Integer
        # @param AuthorityUins: 可使用的用户列表
        # @type AuthorityUins: Array
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String

        attr_accessor :InstanceId, :Module, :CreatorUin, :ObjectId, :UseScope, :AuthorityUins, :CreateTime, :UpdateTime

        def initialize(instanceid=nil, _module=nil, creatoruin=nil, objectid=nil, usescope=nil, authorityuins=nil, createtime=nil, updatetime=nil)
          @InstanceId = instanceid
          @Module = _module
          @CreatorUin = creatoruin
          @ObjectId = objectid
          @UseScope = usescope
          @AuthorityUins = authorityuins
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Module = params['Module']
          @CreatorUin = params['CreatorUin']
          @ObjectId = params['ObjectId']
          @UseScope = params['UseScope']
          @AuthorityUins = params['AuthorityUins']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # ModifyChunk请求参数结构体
      class ModifyChunkRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param FileId: <p>文件ID</p>
        # @type FileId: String
        # @param ChunkId: <p>切片ID</p>
        # @type ChunkId: String
        # @param Content: <p>编辑后的文本</p>
        # @type Content: String
        # @param Summary: <p>分段概要</p>
        # @type Summary: String
        # @param KnowledgeBaseId: <p>知识库id</p>
        # @type KnowledgeBaseId: String

        attr_accessor :InstanceId, :FileId, :ChunkId, :Content, :Summary, :KnowledgeBaseId

        def initialize(instanceid=nil, fileid=nil, chunkid=nil, content=nil, summary=nil, knowledgebaseid=nil)
          @InstanceId = instanceid
          @FileId = fileid
          @ChunkId = chunkid
          @Content = content
          @Summary = summary
          @KnowledgeBaseId = knowledgebaseid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @FileId = params['FileId']
          @ChunkId = params['ChunkId']
          @Content = params['Content']
          @Summary = params['Summary']
          @KnowledgeBaseId = params['KnowledgeBaseId']
        end
      end

      # ModifyChunk返回参数结构体
      class ModifyChunkResponse < TencentCloud::Common::AbstractModel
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

      # ModifyKnowledgeBase请求参数结构体
      class ModifyKnowledgeBaseRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param OperateType: <p>操作类型：Create，Update，Delete</p>
        # @type OperateType: String
        # @param KnowledgeBaseId: <p>知识库id，update和delete时必填</p>
        # @type KnowledgeBaseId: String
        # @param KnowledgeBaseName: <p>知识库名称，create和update时必填。只允许字母、数字、汉字、下划线</p>
        # @type KnowledgeBaseName: String
        # @param KnowledgeBaseDesc: <p>知识库描述，create和update时必填</p>
        # @type KnowledgeBaseDesc: String
        # @param UseScope: <p>1仅自己使用，2指定用户，0全员</p>
        # @type UseScope: Integer
        # @param AuthorityUins: <p>可使用用户列表</p>
        # @type AuthorityUins: Array
        # @param Config: <p>知识库任务配置</p>
        # @type Config: :class:`Tencentcloud::Dataagent.v20250513.models.KnowledgeTaskConfig`

        attr_accessor :InstanceId, :OperateType, :KnowledgeBaseId, :KnowledgeBaseName, :KnowledgeBaseDesc, :UseScope, :AuthorityUins, :Config

        def initialize(instanceid=nil, operatetype=nil, knowledgebaseid=nil, knowledgebasename=nil, knowledgebasedesc=nil, usescope=nil, authorityuins=nil, config=nil)
          @InstanceId = instanceid
          @OperateType = operatetype
          @KnowledgeBaseId = knowledgebaseid
          @KnowledgeBaseName = knowledgebasename
          @KnowledgeBaseDesc = knowledgebasedesc
          @UseScope = usescope
          @AuthorityUins = authorityuins
          @Config = config
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @OperateType = params['OperateType']
          @KnowledgeBaseId = params['KnowledgeBaseId']
          @KnowledgeBaseName = params['KnowledgeBaseName']
          @KnowledgeBaseDesc = params['KnowledgeBaseDesc']
          @UseScope = params['UseScope']
          @AuthorityUins = params['AuthorityUins']
          unless params['Config'].nil?
            @Config = KnowledgeTaskConfig.new
            @Config.deserialize(params['Config'])
          end
        end
      end

      # ModifyKnowledgeBase返回参数结构体
      class ModifyKnowledgeBaseResponse < TencentCloud::Common::AbstractModel
        # @param KnowledgeBaseId: <p>知识库id</p>
        # @type KnowledgeBaseId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KnowledgeBaseId, :RequestId

        def initialize(knowledgebaseid=nil, requestid=nil)
          @KnowledgeBaseId = knowledgebaseid
          @RequestId = requestid
        end

        def deserialize(params)
          @KnowledgeBaseId = params['KnowledgeBaseId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyUserAuthority请求参数结构体
      class ModifyUserAuthorityRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Module: 分为知识库knowledge、数据源datasource、自定义场景scene
        # @type Module: String
        # @param ObjectId: 对象id,分为知识库id、数据源id、场景id
        # @type ObjectId: String
        # @param UseScope: 作用范围：1仅自己使用，2指定用户，0全员
        # @type UseScope: Integer
        # @param AuthorityUins: 可使用的用户列表，UseScope=0/1,取值为[]
        # @type AuthorityUins: Array

        attr_accessor :InstanceId, :Module, :ObjectId, :UseScope, :AuthorityUins

        def initialize(instanceid=nil, _module=nil, objectid=nil, usescope=nil, authorityuins=nil)
          @InstanceId = instanceid
          @Module = _module
          @ObjectId = objectid
          @UseScope = usescope
          @AuthorityUins = authorityuins
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Module = params['Module']
          @ObjectId = params['ObjectId']
          @UseScope = params['UseScope']
          @AuthorityUins = params['AuthorityUins']
        end
      end

      # ModifyUserAuthority返回参数结构体
      class ModifyUserAuthorityResponse < TencentCloud::Common::AbstractModel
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

      # QueryChunkList请求参数结构体
      class QueryChunkListRequest < TencentCloud::Common::AbstractModel
        # @param Page: <p>表示第一页</p>
        # @type Page: Integer
        # @param PageSize: <p>默认一页展示 10 条</p>
        # @type PageSize: Integer
        # @param KnowledgeBaseId: <p>知识库id</p>
        # @type KnowledgeBaseId: String

        attr_accessor :Page, :PageSize, :KnowledgeBaseId

        def initialize(page=nil, pagesize=nil, knowledgebaseid=nil)
          @Page = page
          @PageSize = pagesize
          @KnowledgeBaseId = knowledgebaseid
        end

        def deserialize(params)
          @Page = params['Page']
          @PageSize = params['PageSize']
          @KnowledgeBaseId = params['KnowledgeBaseId']
        end
      end

      # QueryChunkList返回参数结构体
      class QueryChunkListResponse < TencentCloud::Common::AbstractModel
        # @param Total: <p>总数</p>
        # @type Total: Integer
        # @param AutoTotal: <p>文档的自动分段数</p>
        # @type AutoTotal: Integer
        # @param ManualTotal: <p>文档的手动新建分段数</p>
        # @type ManualTotal: Integer
        # @param Chunks: <p>分片信息</p>
        # @type Chunks: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :AutoTotal, :ManualTotal, :Chunks, :RequestId

        def initialize(total=nil, autototal=nil, manualtotal=nil, chunks=nil, requestid=nil)
          @Total = total
          @AutoTotal = autototal
          @ManualTotal = manualtotal
          @Chunks = chunks
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          @AutoTotal = params['AutoTotal']
          @ManualTotal = params['ManualTotal']
          unless params['Chunks'].nil?
            @Chunks = []
            params['Chunks'].each do |i|
              chunk_tmp = Chunk.new
              chunk_tmp.deserialize(i)
              @Chunks << chunk_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # QueryKnowledgeTask请求参数结构体
      class QueryKnowledgeTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param KnowledgeBaseId: <p>知识库id</p>
        # @type KnowledgeBaseId: String
        # @param FileIds: <p>文件id列表</p>
        # @type FileIds: Array

        attr_accessor :InstanceId, :KnowledgeBaseId, :FileIds

        def initialize(instanceid=nil, knowledgebaseid=nil, fileids=nil)
          @InstanceId = instanceid
          @KnowledgeBaseId = knowledgebaseid
          @FileIds = fileids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @KnowledgeBaseId = params['KnowledgeBaseId']
          @FileIds = params['FileIds']
        end
      end

      # QueryKnowledgeTask返回参数结构体
      class QueryKnowledgeTaskResponse < TencentCloud::Common::AbstractModel
        # @param FileList: <p>文档任务详情对象</p>
        # @type FileList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FileList, :RequestId

        def initialize(filelist=nil, requestid=nil)
          @FileList = filelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['FileList'].nil?
            @FileList = []
            params['FileList'].each do |i|
              filetaskstatus_tmp = FileTaskStatus.new
              filetaskstatus_tmp.deserialize(i)
              @FileList << filetaskstatus_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # QueryModels请求参数结构体
      class QueryModelsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # QueryModels返回参数结构体
      class QueryModelsResponse < TencentCloud::Common::AbstractModel
        # @param Models: <p>模型列表</p>
        # @type Models: Array
        # @param Status: <p>200成功，500失败</p>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Models, :Status, :RequestId

        def initialize(models=nil, status=nil, requestid=nil)
          @Models = models
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Models'].nil?
            @Models = []
            params['Models'].each do |i|
              modellist_tmp = ModelList.new
              modellist_tmp.deserialize(i)
              @Models << modellist_tmp
            end
          end
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # QueryUserAuthority请求参数结构体
      class QueryUserAuthorityRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Module: 分为知识库knowledge、数据源datasource、自定义场景scene
        # @type Module: String
        # @param ObjectId: 对象id,分为知识库id、数据源id、场景id
        # @type ObjectId: String

        attr_accessor :InstanceId, :Module, :ObjectId

        def initialize(instanceid=nil, _module=nil, objectid=nil)
          @InstanceId = instanceid
          @Module = _module
          @ObjectId = objectid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Module = params['Module']
          @ObjectId = params['ObjectId']
        end
      end

      # QueryUserAuthority返回参数结构体
      class QueryUserAuthorityResponse < TencentCloud::Common::AbstractModel
        # @param ModelUserAuthority: 对象权限信息
        # @type ModelUserAuthority: :class:`Tencentcloud::Dataagent.v20250513.models.ModelUserAuthority`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModelUserAuthority, :RequestId

        def initialize(modeluserauthority=nil, requestid=nil)
          @ModelUserAuthority = modeluserauthority
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ModelUserAuthority'].nil?
            @ModelUserAuthority = ModelUserAuthority.new
            @ModelUserAuthority.deserialize(params['ModelUserAuthority'])
          end
          @RequestId = params['RequestId']
        end
      end

      # QueryUserSessionDetail请求参数结构体
      class QueryUserSessionDetailRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话id</p>
        # @type SessionId: String
        # @param Limit: <p>分页参数</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量</p>
        # @type Offset: Integer
        # @param InstanceId: <p>实例id</p>
        # @type InstanceId: String
        # @param SurfaceContext: <p>上下文</p>
        # @type SurfaceContext: :class:`Tencentcloud::Dataagent.v20250513.models.SurfaceContext`

        attr_accessor :SessionId, :Limit, :Offset, :InstanceId, :SurfaceContext

        def initialize(sessionid=nil, limit=nil, offset=nil, instanceid=nil, surfacecontext=nil)
          @SessionId = sessionid
          @Limit = limit
          @Offset = offset
          @InstanceId = instanceid
          @SurfaceContext = surfacecontext
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @InstanceId = params['InstanceId']
          unless params['SurfaceContext'].nil?
            @SurfaceContext = SurfaceContext.new
            @SurfaceContext.deserialize(params['SurfaceContext'])
          end
        end
      end

      # QueryUserSessionDetail返回参数结构体
      class QueryUserSessionDetailResponse < TencentCloud::Common::AbstractModel
        # @param SubAccountUin: <p>用户 Id</p>
        # @type SubAccountUin: String
        # @param SessionId: <p>会话id</p>
        # @type SessionId: String
        # @param RecordList: <p>会话详情数组</p>
        # @type RecordList: Array
        # @param TotalCount: <p>记录总数</p>
        # @type TotalCount: Integer
        # @param RunRecord: <p>运行中的聊天请求, 返回为json字符串</p>
        # @type RunRecord: String
        # @param SessionTargetInfo: <p>会话归属信息</p>
        # @type SessionTargetInfo: :class:`Tencentcloud::Dataagent.v20250513.models.SessionTargetInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SubAccountUin, :SessionId, :RecordList, :TotalCount, :RunRecord, :SessionTargetInfo, :RequestId

        def initialize(subaccountuin=nil, sessionid=nil, recordlist=nil, totalcount=nil, runrecord=nil, sessiontargetinfo=nil, requestid=nil)
          @SubAccountUin = subaccountuin
          @SessionId = sessionid
          @RecordList = recordlist
          @TotalCount = totalcount
          @RunRecord = runrecord
          @SessionTargetInfo = sessiontargetinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @SubAccountUin = params['SubAccountUin']
          @SessionId = params['SessionId']
          unless params['RecordList'].nil?
            @RecordList = []
            params['RecordList'].each do |i|
              recordlist_tmp = RecordList.new
              recordlist_tmp.deserialize(i)
              @RecordList << recordlist_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RunRecord = params['RunRecord']
          unless params['SessionTargetInfo'].nil?
            @SessionTargetInfo = SessionTargetInfo.new
            @SessionTargetInfo.deserialize(params['SessionTargetInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 记录列表
      class RecordList < TencentCloud::Common::AbstractModel
        # @param Context: <p>会话上下文</p>
        # @type Context: String
        # @param RecordId: <p>记录id</p>
        # @type RecordId: String
        # @param TraceId: <p>追踪id</p>
        # @type TraceId: String
        # @param SessionId: <p>会话id</p>
        # @type SessionId: String
        # @param Question: <p>问题</p>
        # @type Question: String
        # @param Answer: <p>回答</p>
        # @type Answer: String
        # @param Feedback: <p>0-否定反馈, 1-肯定反馈</p>
        # @type Feedback: Integer
        # @param ErrorContext: <p>错误信息</p>
        # @type ErrorContext: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Model: <p>模型信息</p>
        # @type Model: String

        attr_accessor :Context, :RecordId, :TraceId, :SessionId, :Question, :Answer, :Feedback, :ErrorContext, :CreateTime, :UpdateTime, :Model

        def initialize(context=nil, recordid=nil, traceid=nil, sessionid=nil, question=nil, answer=nil, feedback=nil, errorcontext=nil, createtime=nil, updatetime=nil, model=nil)
          @Context = context
          @RecordId = recordid
          @TraceId = traceid
          @SessionId = sessionid
          @Question = question
          @Answer = answer
          @Feedback = feedback
          @ErrorContext = errorcontext
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Model = model
        end

        def deserialize(params)
          @Context = params['Context']
          @RecordId = params['RecordId']
          @TraceId = params['TraceId']
          @SessionId = params['SessionId']
          @Question = params['Question']
          @Answer = params['Answer']
          @Feedback = params['Feedback']
          @ErrorContext = params['ErrorContext']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Model = params['Model']
        end
      end

      # 会话的归属与保存状态
      class SessionTargetInfo < TencentCloud::Common::AbstractModel
        # @param TargetId: <p>targetID</p>
        # @type TargetId: String
        # @param TargetType: <p>targetType</p>
        # @type TargetType: String
        # @param TargetName: <p>target名称</p>
        # @type TargetName: String
        # @param Source: <p>资源名称</p>
        # @type Source: String
        # @param LastInteractionTime: <p>最后活跃时间</p><p>参数格式：2026-11-05 14:30:00</p>
        # @type LastInteractionTime: String
        # @param SurfaceContext: <p>上下文</p>
        # @type SurfaceContext: :class:`Tencentcloud::Dataagent.v20250513.models.SurfaceContext`
        # @param Saved: <p>是否保存</p>
        # @type Saved: Boolean
        # @param SavedAt: <p>保存时间</p>
        # @type SavedAt: String
        # @param Deleted: <p>是否删除</p>
        # @type Deleted: Boolean

        attr_accessor :TargetId, :TargetType, :TargetName, :Source, :LastInteractionTime, :SurfaceContext, :Saved, :SavedAt, :Deleted

        def initialize(targetid=nil, targettype=nil, targetname=nil, source=nil, lastinteractiontime=nil, surfacecontext=nil, saved=nil, savedat=nil, deleted=nil)
          @TargetId = targetid
          @TargetType = targettype
          @TargetName = targetname
          @Source = source
          @LastInteractionTime = lastinteractiontime
          @SurfaceContext = surfacecontext
          @Saved = saved
          @SavedAt = savedat
          @Deleted = deleted
        end

        def deserialize(params)
          @TargetId = params['TargetId']
          @TargetType = params['TargetType']
          @TargetName = params['TargetName']
          @Source = params['Source']
          @LastInteractionTime = params['LastInteractionTime']
          unless params['SurfaceContext'].nil?
            @SurfaceContext = SurfaceContext.new
            @SurfaceContext.deserialize(params['SurfaceContext'])
          end
          @Saved = params['Saved']
          @SavedAt = params['SavedAt']
          @Deleted = params['Deleted']
        end
      end

      # StopChatAI请求参数结构体
      class StopChatAIRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话ID</p>
        # @type SessionId: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param ProjectId: <p>项目id</p>
        # @type ProjectId: String
        # @param RunId: <p>指定停止某个 Run；省略时停止当前活动 Run</p>
        # @type RunId: String

        attr_accessor :SessionId, :InstanceId, :ProjectId, :RunId

        def initialize(sessionid=nil, instanceid=nil, projectid=nil, runid=nil)
          @SessionId = sessionid
          @InstanceId = instanceid
          @ProjectId = projectid
          @RunId = runid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @InstanceId = params['InstanceId']
          @ProjectId = params['ProjectId']
          @RunId = params['RunId']
        end
      end

      # StopChatAI返回参数结构体
      class StopChatAIResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话</p>
        # @type SessionId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionId, :RequestId

        def initialize(sessionid=nil, requestid=nil)
          @SessionId = sessionid
          @RequestId = requestid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @RequestId = params['RequestId']
        end
      end

      # 前端宿主环境上下文
      class SurfaceContext < TencentCloud::Common::AbstractModel
        # @param Region: <p>地域</p>
        # @type Region: String

        attr_accessor :Region

        def initialize(region=nil)
          @Region = region
        end

        def deserialize(params)
          @Region = params['Region']
        end
      end

      # 模型思考强度
      class Thinking < TencentCloud::Common::AbstractModel
        # @param Mode: <p>模式</p><p>枚举值：</p><ul><li>toggle： 可开关</li><li>always_on： 固定开启</li><li>always_off： 固定关闭</li><li>unconfigured： 未配置</li></ul>
        # @type Mode: String
        # @param DefaultEnabled: <p>默认是否开启思考</p>
        # @type DefaultEnabled: Boolean
        # @param EffortOptions: <p>思考强度可选项，如 [&quot;high&quot;,&quot;max&quot;]</p>
        # @type EffortOptions: Array
        # @param DefaultEffort: <p>默认思考强度</p>
        # @type DefaultEffort: String

        attr_accessor :Mode, :DefaultEnabled, :EffortOptions, :DefaultEffort

        def initialize(mode=nil, defaultenabled=nil, effortoptions=nil, defaulteffort=nil)
          @Mode = mode
          @DefaultEnabled = defaultenabled
          @EffortOptions = effortoptions
          @DefaultEffort = defaulteffort
        end

        def deserialize(params)
          @Mode = params['Mode']
          @DefaultEnabled = params['DefaultEnabled']
          @EffortOptions = params['EffortOptions']
          @DefaultEffort = params['DefaultEffort']
        end
      end

      # UploadAndCommitFile请求参数结构体
      class UploadAndCommitFileRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param CosFiles: 上传文件列表
        # @type CosFiles: Array
        # @param KnowledgeBaseId: 知识库id
        # @type KnowledgeBaseId: String

        attr_accessor :InstanceId, :CosFiles, :KnowledgeBaseId

        def initialize(instanceid=nil, cosfiles=nil, knowledgebaseid=nil)
          @InstanceId = instanceid
          @CosFiles = cosfiles
          @KnowledgeBaseId = knowledgebaseid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['CosFiles'].nil?
            @CosFiles = []
            params['CosFiles'].each do |i|
              cosfileinfo_tmp = CosFileInfo.new
              cosfileinfo_tmp.deserialize(i)
              @CosFiles << cosfileinfo_tmp
            end
          end
          @KnowledgeBaseId = params['KnowledgeBaseId']
        end
      end

      # UploadAndCommitFile返回参数结构体
      class UploadAndCommitFileResponse < TencentCloud::Common::AbstractModel
        # @param JobId: 上传任务
        # @type JobId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :JobId, :RequestId

        def initialize(jobid=nil, requestid=nil)
          @JobId = jobid
          @RequestId = requestid
        end

        def deserialize(params)
          @JobId = params['JobId']
          @RequestId = params['RequestId']
        end
      end

      # 上传任务
      class UploadJob < TencentCloud::Common::AbstractModel
        # @param Id: id
        # @type Id: Integer
        # @param JobId: 任务id
        # @type JobId: String
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param KnowledgeBaseId: 知识库id
        # @type KnowledgeBaseId: String
        # @param Uin: uin
        # @type Uin: String
        # @param SubUin: subuin
        # @type SubUin: String
        # @param Status: Pending、FileUploading、
        # FileParsing、
        # Success、
        # Failed

        # @type Status: String
        # @param CreateTime: 任务创建时间
        # @type CreateTime: String
        # @param UpdateTime: 任务更新时间
        # @type UpdateTime: String
        # @param Message: 错误信息
        # @type Message: String

        attr_accessor :Id, :JobId, :InstanceId, :KnowledgeBaseId, :Uin, :SubUin, :Status, :CreateTime, :UpdateTime, :Message

        def initialize(id=nil, jobid=nil, instanceid=nil, knowledgebaseid=nil, uin=nil, subuin=nil, status=nil, createtime=nil, updatetime=nil, message=nil)
          @Id = id
          @JobId = jobid
          @InstanceId = instanceid
          @KnowledgeBaseId = knowledgebaseid
          @Uin = uin
          @SubUin = subuin
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Message = message
        end

        def deserialize(params)
          @Id = params['Id']
          @JobId = params['JobId']
          @InstanceId = params['InstanceId']
          @KnowledgeBaseId = params['KnowledgeBaseId']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Message = params['Message']
        end
      end

    end
  end
end

